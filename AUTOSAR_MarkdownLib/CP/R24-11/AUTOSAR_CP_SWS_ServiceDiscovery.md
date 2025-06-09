**Document Title** Specification of Service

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

**Document Identification No** 616

Discovery

**Document Change History**

• Enable/Disable ACL at runtime

• Configuration parameter with Max number of IP addresses in ACL

• Change the Callback from SD to SoAd

• Minor bugfixes and editorial changes

• Minor bugfixes and editorial changes

• Minor bugfixes and editorial changes

• Consideration of the connection status of a security associations for clients and

• Introduced optional functionality to subscribe to a multicast address pre-defined by a ClientService

• Harmonization of *Specification of Service Discovery* and *Service Discovery Protocol specification*: **–** removal of duplicate specification

**–** moving of specification items from *Specification of Service Discovery* to 5

• Added Secure SOME/IP-ACL

• TTL for FindService enteries

servers was added

items

5

1 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

4

*Service Discovery Protocol*

• Minor bugfixes and editorial changes

• Service activation depending on PNCs

• Retry mechanism in combination with

• EventGroup subscription updates from

SubscribeEventgroupNack handling

• Major improvement (SoAd interaction)

• Debugging support marked as obsolete

• Fixed Service Migration support at client

• Support for more efficient SoAd interface

• Optimized StopSubscribe/Subscribe

• Retry subscription feature added

• Load Balancing Option added

• Changed Document Status from Final to

• Alignments with Service Discovery

*specification*

Protocol specification

• Several minor bugfixes

• Editorial changes

Cyclic Offers

• Clarification of

published

• Minor bugfixes

• Editorial changes

• Several bugfixes

• Editorial changes

• Clarifications

• Minor bugfixes

side

load

5

2 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• Several minor bugfixes

different servers

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

4

3 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• Editorial changes

• Editorial changes

documentation

• Initial Release

• More detailed endpoint handling

• More detailed message building

• Removed chapter(s) on change

• No major changes have been made

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms, Abbreviations and Definitions](#page-10-0) 11

[3 Related documentation](#page-12-0) 13

[4 Constraints and assumptions](#page-13-0) 14

[5 Dependencies to other modules](#page-14-0) 15

[6 Requirements Tracing](#page-16-0) 17

[7 Functional specification](#page-21-0) 22

5 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[7.1 Background & Rationale](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2 Requirements](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.1 General requirements](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.2 Ethernet Communication](#page-26-0) . . . . . . . . . . . . . . . . . . . . 27 [7.2.3 State Handling](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2.4 Interaction with Socket Adaptor](#page-28-0) . . . . . . . . . . . . . . . . . 29 [7.2.5 Subscribe Eventgroup retry handling](#page-30-0) . . . . . . . . . . . . . . 31 [7.3 Message format](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.3.1 Request ID](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.3.2 Protocol Version field](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . 35 [7.3.3 Interface Version field](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . 35 [7.3.4 Message Type field](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . 35 [7.3.5 Return Code field](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.3.6 Flags field](#page-34-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.3.7 Reserved field](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.3.8 Entries Array](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.3.8.1 Entry Format Type 1](#page-36-2) . . . . . . . . . . . . . . . . . . 37 [7.3.8.2 Entry Format Type 2](#page-37-0) . . . . . . . . . . . . . . . . . . 38

[5.1 AUTOSAR BSW Scheduler](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.2 AUTOSAR BSW Mode Manager](#page-14-2) . . . . . . . . . . . . . . . . . . . . . 15 [5.3 AUTOSAR Socked Adaptor](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.4 AUTOSAR Default Error Tracer](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . 15 [5.5 AUTOSAR Diagnostic Event Manager](#page-15-0) . . . . . . . . . . . . . . . . . . 16 [5.6 AUTOSAR Non Volatile Memory](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . 16 [5.7 File structure](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.7.1 Code file structure](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.7.2 Header file structure](#page-15-4) . . . . . . . . . . . . . . . . . . . . . . . 16

[3.1 Input documents & related standards and norms](#page-12-1) . . . . . . . . . . . . 13 [3.2 Related specification](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Limitations for communication with Adaptive Platform](#page-13-2) . . . . . . . . . . 14 [4.3 Applicability to car domains](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[7.3.9 Options Array](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.3.9.1 Configuration Option](#page-39-0) . . . . . . . . . . . . . . . . . . 40 [7.3.9.2 IPv4 Endpoint Option](#page-40-0) . . . . . . . . . . . . . . . . . . 41 [7.3.9.3 IPv6 Endpoint Option](#page-41-0) . . . . . . . . . . . . . . . . . . 42 [7.3.9.4 IPv4 Multicast Option](#page-42-0) . . . . . . . . . . . . . . . . . . 43 [7.3.9.5 IPv6 Multicast Option](#page-42-1) . . . . . . . . . . . . . . . . . . 43 [7.3.9.6 IPv4 SD Endpoint Option](#page-43-0) . . . . . . . . . . . . . . . 44 [7.3.9.7 IPv6 SD Endpoint Option](#page-44-0) . . . . . . . . . . . . . . . 45 [7.3.9.8 Handling missing, redundant, and conflicting Options](#page-44-1) 45 [7.3.9.9 Security considerations for Options](#page-45-0) . . . . . . . . . . 46 [7.3.10 Entries referencing Options](#page-45-1) . . . . . . . . . . . . . . . . . . . 46 [7.4 Service Discovery Entry Types](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [7.4.1 Entries for Services \(common requirements\)](#page-47-1) . . . . . . . . . 48 [7.4.2 FindService entry](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.4.3 OfferService entry](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.4.4 Building OfferService entries](#page-50-0) . . . . . . . . . . . . . . . . . . 51 [7.4.5 StopOfferService entry](#page-51-0) . . . . . . . . . . . . . . . . . . . . . 52 [7.4.6 Eventgroup Entries \(Common requirements\)](#page-51-1) . . . . . . . . . 52 [7.4.7 SubscribeEventgroup entry](#page-52-0) . . . . . . . . . . . . . . . . . . . 53 [7.4.8 StopSubscribeEventgroup entry](#page-53-0) . . . . . . . . . . . . . . . . 54 [7.4.9 SubscribeEventgroupAck entry](#page-53-1) . . . . . . . . . . . . . . . . . 54 [7.4.10 SubscribeEventgroupNack entry](#page-53-2) . . . . . . . . . . . . . . . . 54 [7.4.11 Building SubscribeEventgroup entries](#page-54-0) . . . . . . . . . . . . . 55 [7.5 Sending and Receiving of Messages](#page-55-0) . . . . . . . . . . . . . . . . . . . 56 [7.5.1 Sequence for message transmission](#page-56-0) . . . . . . . . . . . . . . 57 [7.5.2 Sequence for message reception](#page-57-0) . . . . . . . . . . . . . . . 58 [7.5.3 Receiving Entries](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.5.3.1 Answering behaviour, if receiving Service Discovery](#page-60-0)

[Entries via Multicast address](#page-60-0) . . . . . . . . . . . . . 61

[7.6 Timings and repetitions for Server Service and Event Handlers](#page-61-0) . . . . 62 [7.6.1 Initial Wait Phase for Server Services](#page-62-0) . . . . . . . . . . . . . 63 [7.6.2 Repetition Phase for Server Services](#page-65-0) . . . . . . . . . . . . . 66 [7.6.3 Main Phase for Server Services](#page-68-0) . . . . . . . . . . . . . . . . 69 [7.6.4 Fan out control](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [7.6.5 Sharing of SdServerTimer](#page-76-0) . . . . . . . . . . . . . . . . . . . 77 [7.7 Timings and repetitions for Client Service and Consumed Eventgroups](#page-76-1) 77 [7.7.1 Down Phase for Client Services](#page-77-0) . . . . . . . . . . . . . . . . 78 [7.7.2 Initial Wait Phase for Client Services](#page-78-0) . . . . . . . . . . . . . . 79 [7.7.3 Repetition Phase for Client Services](#page-80-0) . . . . . . . . . . . . . . 81 [7.7.4 Main Phase for Client Services](#page-82-0) . . . . . . . . . . . . . . . . . 83 [7.7.5 Fan in control](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [7.7.6 Sharing of SdClientTimer](#page-92-0) . . . . . . . . . . . . . . . . . . . . 93 [7.8 Handling of SdServiceGroupS](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . 93 [7.8.1 SdServiceGroup definitions](#page-92-2) . . . . . . . . . . . . . . . . . . . 93 [7.8.1.1 Initialization of SdServiceGroupS](#page-93-0) . . . . . . . . . . . 94 [7.8.1.2 Starting of SdServiceGroupS](#page-93-1) . . . . . . . . . . . . . 94

6 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[7.8.1.3 Stopping of SdServiceGroupS](#page-94-0) . . . . . . . . . . . . . 95

[7.9 SOME/IP-ACL](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [7.9.1 ACL Configuration](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . 96 [7.9.1.1 ACL update](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . 97 [7.9.2 ACL Policy Check](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . 99 [7.9.2.1 Client ACL](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . 99 [7.9.2.2 Server ACL](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . 100

[7.10 Security Events](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [7.11 Error Classification](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [7.11.1 Development Errors](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . 104 [7.11.2 Runtime Errors](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [7.11.3 Production Errors](#page-104-1) . . . . . . . . . . . . . . . . . . . . . . . . 105 [7.11.4 Extended Production Errors](#page-104-2) . . . . . . . . . . . . . . . . . . . 105 [7.11.4.1 SD\\_E\\_OUT\\_OF\\_RES](#page-104-3) . . . . . . . . . . . . . . . . . 105 [7.11.4.2 SD\\_E\\_MALFORMED\\_MSG](#page-105-0) . . . . . . . . . . . . . . 106 [7.11.4.3 SD\\_E\\_SUBSCR\\_NACK\\_RECV](#page-105-1) . . . . . . . . . . . 106

[8 API specification](#page-106-0) 107

7 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[8.1 Imported types](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [8.2 Type definitions](#page-106-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [8.2.1 Sd\\_ConfigType](#page-106-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [8.2.2 Sd\\_ServerServiceSetStateType](#page-107-0) . . . . . . . . . . . . . . . . 108 [8.2.3 Sd\\_ClientServiceSetStateType](#page-107-1) . . . . . . . . . . . . . . . . . 108 [8.2.4 Sd\\_ConsumedEventGroupSetStateType](#page-107-2) . . . . . . . . . . . 108 [8.2.5 Sd\\_ClientServiceCurrentStateType](#page-108-0) . . . . . . . . . . . . . . 109 [8.2.6 Sd\\_ConsumedEventGroupCurrentStateType](#page-108-1) . . . . . . . . . 109 [8.2.7 Sd\\_EventHandlerCurrentStateType](#page-109-0) . . . . . . . . . . . . . . 110 [8.2.8 Sd\\_ConfigOptionStringType](#page-109-1) . . . . . . . . . . . . . . . . . . 110 [8.2.9 Sd\\_ServiceGroupIdType](#page-109-2) . . . . . . . . . . . . . . . . . . . . 110 [8.2.10 Sd\\_ServiceAclUpdateType](#page-110-0) . . . . . . . . . . . . . . . . . . . 111 [8.3 Function definitions](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.3.1 Sd\\_Init](#page-110-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.3.2 Sd\\_GetVersionInfo](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . 112 [8.3.3 Sd\\_ServerServiceSetState](#page-112-0) . . . . . . . . . . . . . . . . . . . 113 [8.3.4 Sd\\_ClientServiceSetState](#page-113-0) . . . . . . . . . . . . . . . . . . . 114 [8.3.5 Sd\\_ConsumedEventGroupSetState](#page-114-0) . . . . . . . . . . . . . . 115 [8.3.6 Sd\\_LocalIpAddrAssignmentChg](#page-116-0) . . . . . . . . . . . . . . . . 117 [8.3.7 Sd\\_SoConModeChg](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . 118 [8.3.8 Sd\\_ServiceGroupStart](#page-117-1) . . . . . . . . . . . . . . . . . . . . . 118 [8.3.9 Sd\\_ServiceGroupStop](#page-118-0) . . . . . . . . . . . . . . . . . . . . . 119 [8.3.10 Sd\\_AclUpdate](#page-118-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [8.3.11 Sd\\_RequestRoutingGroupEnable](#page-119-0) . . . . . . . . . . . . . . . 120 [8.3.12 Sd\\_AclCheckEnable](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . 121 [8.4 Callback notifications](#page-120-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [8.4.1 Sd\\_RxIndication](#page-120-2) . . . . . . . . . . . . . . . . . . . . . . . . . 121 [8.5 Scheduled functions](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122

[8.5.1 Sd\\_MainFunction](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . 123 [8.6 Expected interfaces](#page-122-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [8.6.1 Mandatory Interfaces](#page-122-2) . . . . . . . . . . . . . . . . . . . . . . 123 [8.6.2 Optional Interfaces](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . 124 [8.6.3 Configurable Interfaces](#page-125-0) . . . . . . . . . . . . . . . . . . . . . 126 [8.6.3.1 Sd\\_CapabilityRecordMatchCallout](#page-125-1) . . . . . . . . . . 126

[9 Sequence diagrams](#page-126-0) 127

[10 Configuration specification](#page-137-0) 138

8 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[10.1 How to read this chapter](#page-137-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [10.2 Containers and configuration parameters](#page-138-0) . . . . . . . . . . . . . . . . . 139 [10.2.1 Sd](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 139 [10.2.2 SdGeneral](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 141 [10.2.3 SdConfig](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [10.2.4 SdCapabilityRecordMatchCallout](#page-149-0) . . . . . . . . . . . . . . . 150 [10.2.5 SdServiceGroup](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . 151 [10.2.6 SdInstance](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [10.2.7 SdClientService](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . . . 154 [10.2.8 SdBlocklistedVersions](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . 164 [10.2.9 SdClientCapabilityRecord](#page-164-0) . . . . . . . . . . . . . . . . . . . . 165 [10.2.10 SdConsumedEventGroup](#page-165-0) . . . . . . . . . . . . . . . . . . . . 166 [10.2.11 SdConsumedMethods](#page-170-0) . . . . . . . . . . . . . . . . . . . . . . 171 [10.2.12 SdClientTimer](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [10.2.13 SdInstanceDemEventParameterRefs](#page-177-0) . . . . . . . . . . . . . 178 [10.2.14 SdInstanceMulticastRxPdu](#page-179-0) . . . . . . . . . . . . . . . . . . . 180 [10.2.15 SdInstanceTxPdu](#page-180-0) . . . . . . . . . . . . . . . . . . . . . . . . 181 [10.2.16 SdInstanceUnicastRxPdu](#page-181-0) . . . . . . . . . . . . . . . . . . . . 182 [10.2.17 SdServerService](#page-182-0) . . . . . . . . . . . . . . . . . . . . . . . . . 183 [10.2.18 SdEventHandler](#page-191-0) . . . . . . . . . . . . . . . . . . . . . . . . . 192 [10.2.19 SdEventHandlerMulticast](#page-195-0) . . . . . . . . . . . . . . . . . . . . 196 [10.2.20 SdEventHandlerTcp](#page-197-0) . . . . . . . . . . . . . . . . . . . . . . . 198 [10.2.21 SdEventHandlerUdp](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . . 199 [10.2.22 SdProvidedMethods](#page-199-0) . . . . . . . . . . . . . . . . . . . . . . . 200

[9.1 CLIENT / SERVER: Sd\\_RxIndication](#page-126-1) . . . . . . . . . . . . . . . . . . . 127 [9.2 SERVER: Response Behavior](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . 128 [9.3 CLIENT: Response Behavior](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . 129 [9.4 SERVER: buildOfferServiceEntry](#page-129-0) . . . . . . . . . . . . . . . . . . . . . 130 [9.5 CLIENT: buildSubscribeEventgroupEntry](#page-130-0) . . . . . . . . . . . . . . . . . 131 [9.6 SERVER: buildSubscribeEventgroupAckEntry](#page-131-0) . . . . . . . . . . . . . . 132 [9.7 CLIENT / SERVER: TransmitSdMessage](#page-131-1) . . . . . . . . . . . . . . . . . 132 [9.8 SERVER: AddClientToFanOut](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . 133 [9.9 SERVER: Start](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [9.10 CLIENT: Start](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [9.11 ACL: Service Offer](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [9.12 ACL: SubscribeEventgroup](#page-135-1) . . . . . . . . . . . . . . . . . . . . . . . . 136 [9.13 ACL: Method call request](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . . . 137

[10.2.23 SdServerCapabilityRecord](#page-199-1) . . . . . . . . . . . . . . . . . . . 200 [10.2.24 SdServerTimer](#page-201-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 202 [10.2.25 SdServerServciceAllowedConsumers](#page-205-0) . . . . . . . . . . . . . 206 [10.2.26 SdClientServciceAllowedProvider](#page-206-0) . . . . . . . . . . . . . . . 207 [10.3 Published Information](#page-208-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 209

[lease R24-11](#page-209-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 210 [A.1.1 Added Specification Items in R24-11](#page-209-2) . . . . . . . . . . . . . . 210 [A.1.2 Changed Specification Items in R24-11](#page-209-3) . . . . . . . . . . . . 210 [A.1.3 Deleted Specification Items in R24-11](#page-210-0) . . . . . . . . . . . . . 211

[A Change history of AUTOSAR traceable items](#page-209-0) 210

9 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-209-1)

<span id="page-9-0"></span>**1 Introduction and functional overview**

use of the IP Multicast and so called SOME/IP-SD messages.

The AUTOSAR Service Discovery module offers functionality to detect and offer available services - i.e. functional entities - within the vehicle network. To do so, it makes

The Service Discovery module (Sd) is located between the AUTOSAR BSW Mode

**Figure 1.1: - Interaction of the AUTOSAR Service Discovery module**

10 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Manager module (BswM) and the AUTOSAR Socket Adaptor module (SoAd).

Instance to an ECU using this Service Instance.

ECU which host an SdServerService. The unicast endpoint is provided by a particular SdClientService which has subscribed to this SdServerService within the Endpoint Option referenced by a SubscribeEventgroup entry (see

ECU which host an SdServerService. A multicast endpoint

Eventhandler multicast endpoint) and SdClientService (see

Consumed Eventgroup unicast endpoint)

could be provided by the SdServerService (see

Consumed Eventgroup multicast endpoint).

<span id="page-10-0"></span>**2 Acronyms, Abbreviations and Definitions**

covery module that are not included in the [\[1,](#page-12-3) AUTOSAR glossary].

Sd Service Discovery Module in AUTOSAR

SOME/IP Scalable service-Oriented MiddlwarE over IP

Service A functional entity that offers an interface

Offer A message entry that offers a Service Instance Stop Offer A message that stops offering a Service Instance Find A message entry used to find a Service Instance Event A message sent by an ECU implementing a Service

Eventgroup A logical grouping of 1 or more events. An Eventgroup is

Endpoint Option Endpoint Options are used to announce a tuple of unicast

Multicast Option Multicast Options are used to announce a tuple of multicast

Unicast event Events which are transmitted to a unicast endpoint by the

Multicast event Events which are transmitted to a multicast endpoint by the

5

11 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

part of a Service.

address and port

address and port

**Abbreviation / Acronym: Description:**

SoAd Socket Adaptor

**Term: Description:**

Server Service Provide a service Client Service Consumes a service

SOME/IP-SD SOME/IP Service Discovery

Service Instance A single instance of the Service

Server A ECU which host ServerServices Client A ECU which host ClientServices

BswM Basis software manager ECU Electronic Control Unit DEM Diagnostic Event Manager DET Default Error Tracer SD Service Discovery

The glossary below includes acronyms and abbreviations relevant to the Service Dis-

which is pre-configured for a SdServerService per Eventhandler. If the threshold for subscribed Clients with different endpoint information has been reached, then the

pre-configured multicast address and port. The Eventhandler multicast endpoint is announced via a **Multicast option** referenced by a SubscribeEventgroupAck entry

which is pre-configured for a SdClientService per Consumed Eventgroup. A SdClientService which subscribes with this unicast address and port, indicates the SdServer to which endpoint, the cooresponding events shall be sent. The Consumed Eventgroup unicast endpoint is announced via a **Endpoint option** referenced by a SubscribeEventgroup or

which is pre-configured for a SdClientService per Consumed Eventgroup. A SdClientService which subscribe with this multicast address and port, indicates the SdServer to which endpoint the corresponding events shall be sent. The Consumed Eventgroup multicast endpoint is announced via a **Multicast option** referenced by a SubscribeEventgroup or

connection if a SdServerService provides the Multicast events via the configured Eventhandler multicast endpoint

connection if a SdClientService receives the events via a

connection if a SdClientService receives the events via a

Consumed Eventgroup unicast endpoint

Consumed Eventgroup multicast endpoint

Server sends the corresponding events to this

StopSubscribeEventgroup entry

StopSubscribeEventgroup

4

Eventhandler multicast endpoint Term to describe the tuple of multicast address and port,

Consumed Eventgroup unicast endpoint Term to describe the tuple of unicast address and port,

Consumed Eventgroup multicast endpoint Term to describe the tuple of multicast address and port,

Eventhandler multicast connection Term to describe the usage of an established socket

Consumed Eventgroup unicast connection Term to describe the usage of an established socket

Consumed Eventgroup multicast connection Term to describe the usage of an established socket

12 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Term: Description:**

<span id="page-12-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-12-6"></span>[4] Layered Software Architecture

<span id="page-12-10"></span>[8] Specification of Socket Adaptor

<span id="page-12-2"></span>**3.2 Related specification**

<span id="page-12-4"></span>[2] General Specification of Basic Software Modules

<span id="page-12-5"></span>[3] General Requirements on Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-12-7"></span>[5] Requirements on SOME/IP Service Discovery Protocol AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-12-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

[\[2,](#page-12-4) SWS BSW General] [\[3,](#page-12-5) SRS General] [\[4,](#page-12-6) EXP Layered Software Architecture] [\[5,](#page-12-7) RS SOME/IP Service Discovery Protocol] [\[6,](#page-12-8) PRS SOME/IP Service Discovery Proto-

13 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

col] [\[7,](#page-12-9) SWS Basic Software Mode Manager] [\[8,](#page-12-10) SWS Socket Adaptor]

<span id="page-12-8"></span>[6] SOME/IP Service Discovery Protocol Specification

<span id="page-12-9"></span>[7] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

AUTOSAR\_CP\_SWS\_SocketAdaptor

General], which is also valid for Service Discovery.

quired specification for Service Discovery.

<span id="page-12-3"></span>[1] Glossary

<span id="page-12-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-13-0"></span>**4 Constraints and assumptions**

Services. However, the Client does not evaluate these fields.

[PRS\_SOMEIPSD\_00276], [PRS\_SOMEIPSD\_00544]).

Although the AUTOSAR SD is able to respond to wildcard requests (ANY) for Service ID, Instance ID, Major Version, and Minor Version, this module is only able to send

This document does not yet contain trace links to the SRS Ethernet, therefore, the

Load Balancing Option (Priority field and Weight field) can be configured for the Offer

The specification does not support setting the Discardable flag of a SOME/IP entry option to 1 and reacting to the reception of an (unknown/unsupported) option with the Discardable flag set to 1 (see [PRS\_SOMEIPSD\_00273], [PRS\_SOMEIPSD\_00275],

The specification does not support that IPv4/IPv6 SD endpoint options are included in any SOME/IP-SD entry of a transmitted SOME/IP-SD message (see [PRS\_- SOMEIPSD\_00547] - [PRS\_SOMEIPSD\_00552], [PRS\_SOMEIPSD\_00554] - [PRS\_- SOMEIPSD\_00559], [PRS\_SOMEIPSD\_00650], [PRS\_SOMEIPSD\_00651], [PRS\_-

SOME/IP-ACL contents will be the IP addresses of the allowed communication partners, so this feature will not be applicable in case of dynamic IP via DHCP is used.

The following limitations regarding the SOME/IP SD functionality described in SOME/IP

14 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• Configuration options (see [PRS\_SOMEIPSD\_00276] - [PRS\_SOMEIPSD\_-

Capability records that are received from CP side will not be evaluated on AP

<span id="page-13-2"></span>**4.2 Limitations for communication with Adaptive Platform**

Service Discovery Protocol Specification and System Template apply:

<span id="page-13-1"></span>**4.1 Limitations**

trace table is empty.

SOMEIPSD\_00654]).

00287])

<span id="page-13-3"></span>**4.3 Applicability to car domains**

side.

N/A

wildcard finds for Minor Version.

<span id="page-14-0"></span>**5 Dependencies to other modules**

is necessary for the cyclic processes of the Service Discovery.

The BSW Scheduler calls the main functions of the Service Discovery module, which

The BswM module provides the link between the generic mode requests and the ser-

The Socked Adaptor hands over service requests between the Ethernet Stack and the

The Service Discovery module shall be able to activate and de-activate the PDU routing from and to TCP/IP-sockets and trigger the initial transport of events (triggered

The SoAds Socket Connection Table needs to be pre-configured to receive the unicast and multicast messages sent by Service Discovery modules of other ECUs. As the ECU might be connected to multiple (virtual) networks, there can exist multiple Service Discovery Instances, which may have multiple Socket Connection Table entries. The triples of Unicast Rx, Multicast Rx, and Tx PduIDs for each (virtual) interface need to

Additionally the Service Discovery module updates endpoint information (IP address and port number) in socket connections (SoAdSocketConnection), which the Service

For robustness reasons these UDP Sockets should only be used for SD messages and

In order to be able to report development errors, the Service Discovery module has to

15 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

the option SoAdSocketUdpStrictHeaderLenCheckEnabledshould be turned on.

be configured in the SoAd and known to the Service Discovery module.

Discovery module extracts from received Service Discovery messages.

<span id="page-14-1"></span>**5.1 AUTOSAR BSW Scheduler**

<span id="page-14-2"></span>**5.2 AUTOSAR BSW Mode Manager**

<span id="page-14-3"></span>**5.3 AUTOSAR Socked Adaptor**

<span id="page-14-4"></span>**5.4 AUTOSAR Default Error Tracer**

have access to the error hook of the Default Error Tracer.

Service Discovery Module.

vice requests.

transmit).

<span id="page-15-0"></span>**5.5 AUTOSAR Diagnostic Event Manager**

have access to the Diagnostic Event Manager.

<span id="page-15-1"></span>**5.6 AUTOSAR Non Volatile Memory**

shall have access to Non Volatile Memory NVM.

<span id="page-15-2"></span>**5.7 File structure**

<span id="page-15-6"></span>**[SWS\_Sd\_00001]**

named:

<span id="page-15-3"></span>**5.7.1 Code file structure**

<span id="page-15-4"></span>**5.7.2 Header file structure**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00380](#page-16-5)

<span id="page-15-5"></span>**[SWS\_Sd\_00003]**

<span id="page-15-7"></span>**[SWS\_Sd\_00762]**

In order to be able to report production errors the Service Discovery module has to

In order to save the updated ACL (Access Control List), the Service Discovery module

dThe code file structure shall not be defined within this specification completely. At this point it shall be pointed out that the code-file structure shall include the following files

These files shall contain all link time and post-build time configurable parameters.c

dThe module shall include the Dem.h file. By this inclusion, the APIs to report errors

dThe module shall include the header file NvM.h if the ACL check is configured.c

16 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

*Upstream requirements:* [SRS\\_BSW\\_00396,](#page-16-1) [SRS\\_BSW\\_00344,](#page-16-2) [SRS\\_BSW\\_00404](#page-16-3)

• Sd\_Lcfg.c - for link time configurable parameters and

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-16-4) [SRS\\_BSW\\_00458](#page-17-0)

as well as the required Event Id symbols are included.c

• Sd\_PBcfg.c - for post build time configurable parameters.

<span id="page-16-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[5\]](#page-12-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

[\[SWS\\_Sd\\_00135\]](#page-137-2)

[\[SWS\\_Sd\\_00136\]](#page-137-3)

[\[SWS\\_Sd\\_00003\]](#page-15-5)

[\[SWS\\_Sd\\_00109\]](#page-103-3)

[\[SWS\\_Sd\\_00474\]](#page-121-1)

[\[SWS\\_Sd\\_00762\]](#page-15-7)

[\[SWS\\_Sd\\_00108\]](#page-103-4)

[\[SWS\\_Sd\\_00001\]](#page-15-6)

[\[SWS\\_Sd\\_00125\]](#page-112-2)

[\[SWS\\_Sd\\_00001\]](#page-15-6)

[\[SWS\\_Sd\\_00400\]](#page-23-3)

5

17 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[\[SWS\\_Sd\\_00013\]](#page-26-1) [\[SWS\\_Sd\\_00017\]](#page-26-2)

[\[SWS\\_Sd\\_00411\]](#page-114-1) [\[SWS\\_Sd\\_00470\]](#page-115-0) [\[SWS\\_Sd\\_00472\]](#page-116-1) [\[SWS\\_Sd\\_00474\]](#page-121-1) [\[SWS\\_Sd\\_00475\]](#page-121-2) [\[SWS\\_Sd\\_00497\]](#page-112-1) [\[SWS\\_Sd\\_00607\]](#page-113-2) [\[SWS\\_Sd\\_00608\]](#page-114-2) [\[SWS\\_Sd\\_00609\]](#page-115-1) [\[SWS\\_Sd\\_00610\]](#page-116-2)

[\[SWS\\_Sd\\_00001\]](#page-15-6) [\[SWS\\_Sd\\_00019\]](#page-27-1)

[\[SWS\\_Sd\\_00004\]](#page-23-2) [\[SWS\\_Sd\\_00131\]](#page-122-3)

ment this means that this requirement is not fulfilled by this document.

<span id="page-16-8"></span>**Requirement Description Satisfied by [RS\_Ids\_00810]** Basic SW security events [\[SWS\\_Sd\\_00114\]](#page-102-1)

Software shall support a tool based

Modules shall provide configuration rules and constraints to enable

Modules shall allow the enabling/ disabling of detection and reporting of

Modules shall not return specific development error codes via the API

AUTOSAR Basic Software Module shall be named according the defined

stored in memory shall be placed into

configuration and conditions for

<span id="page-16-15"></span>**[SRS\_BSW\_00393]** Parameters shall have a range [\[SWS\\_Sd\\_00136\]](#page-137-3)

specifications shall specify the supported configuration classes for changing values and multiplicities for

each parameter/container

post-build configuration

development errors.

<span id="page-16-11"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Sd\\_00110\]](#page-103-2) [\[SWS\\_Sd\\_00408\]](#page-113-1)

<span id="page-16-14"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-16-16"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

configuration

<span id="page-16-4"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-16-2"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-16-10"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-16-13"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-16-7"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

separate c-files

detecting an error

<span id="page-16-5"></span>**[SRS\_BSW\_00380]** Configuration parameters being

<span id="page-16-9"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-16-1"></span>**[SRS\_BSW\_00396]** The Basic Software Module

<span id="page-16-3"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-16-12"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-16-6"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

plausibility checks

[\[SWS\\_Sd\\_00410\]](#page-114-3) [\[SWS\\_Sd\\_00469\]](#page-115-2) [\[SWS\\_Sd\\_00471\]](#page-116-3) [\[SWS\\_Sd\\_00473\]](#page-121-3)

[\[SWS\\_Sd\\_00034\]](#page-34-5) [\[SWS\\_Sd\\_00120\]](#page-111-2)

[\[SWS\\_Sd\\_00475\]](#page-121-2) [\[SWS\\_Sd\\_00497\]](#page-112-1)

[\[SWS\\_Sd\\_00407\]](#page-113-3) [\[SWS\\_Sd\\_00410\]](#page-114-3) [\[SWS\\_Sd\\_00469\]](#page-115-2) [\[SWS\\_Sd\\_00471\]](#page-116-3)

[\[SWS\\_Sd\\_00040\]](#page-55-1) [\[SWS\\_Sd\\_00317\]](#page-63-0) [\[SWS\\_Sd\\_00321\]](#page-63-1) [\[SWS\\_Sd\\_00480\]](#page-56-1) [\[SWS\\_Sd\\_00606\]](#page-65-1) [\[SWS\\_Sd\\_00651\]](#page-56-2)

[\[SWS\\_Sd\\_00480\]](#page-56-1) [\[SWS\\_Sd\\_00651\]](#page-56-2)

[\[SWS\\_Sd\\_00024\]](#page-28-1) [\[SWS\\_Sd\\_00026\]](#page-28-2) [\[SWS\\_Sd\\_00029\]](#page-29-0) [\[SWS\\_Sd\\_00040\]](#page-55-1) [\[SWS\\_Sd\\_00481\]](#page-30-1) [\[SWS\\_Sd\\_00482\]](#page-57-1) [\[SWS\\_Sd\\_00696\]](#page-57-2) [\[SWS\\_Sd\\_00698\]](#page-53-3) [\[SWS\\_Sd\\_00699\]](#page-28-3) [\[SWS\\_Sd\\_00700\]](#page-29-1) [\[SWS\\_Sd\\_00709\]](#page-29-2) [\[SWS\\_Sd\\_00723\]](#page-26-3)

[\[SWS\\_Sd\\_00380\]](#page-87-0) [\[SWS\\_Sd\\_00731\]](#page-87-1)

[\[SWS\\_Sd\\_00348\]](#page-71-1) [\[SWS\\_Sd\\_00354\]](#page-80-1) [\[SWS\\_Sd\\_00380\]](#page-87-0) [\[SWS\\_Sd\\_00731\]](#page-87-1)

[\[SWS\\_Sd\\_00402\]](#page-28-4) [\[SWS\\_Sd\\_00448\]](#page-35-0) [\[SWS\\_Sd\\_00697\]](#page-26-4) [\[SWS\\_Sd\\_00755\]](#page-41-1) [\[SWS\\_Sd\\_00761\]](#page-77-2) [\[SWS\\_Sd\\_00799\]](#page-43-1)

[\[SWS\\_Sd\\_00454\]](#page-73-0) [\[SWS\\_Sd\\_00478\]](#page-50-1) [\[SWS\\_Sd\\_00703\]](#page-90-0) [\[SWS\\_Sd\\_00753\]](#page-73-1)

[\[SWS\\_Sd\\_00748\]](#page-93-2)

[\[SWS\\_Sd\\_00126\]](#page-112-3)

[\[SWS\\_Sd\\_00126\]](#page-112-3)

[\[SWS\\_Sd\\_00462\]](#page-77-1)

[\[SWS\\_Sd\\_00131\]](#page-122-3)

[\[SWS\\_Sd\\_00473\]](#page-121-3)

[\[SWS\\_Sd\\_00723\]](#page-26-3)

[\[SWS\\_Sd\\_00732\]](#page-68-1)

[\[SWS\\_Sd\\_00733\]](#page-70-0)

[\[SWS\\_Sd\\_00733\]](#page-70-0)

[\[SWS\\_Sd\\_00805\]](#page-35-1)

[\[SWS\\_Sd\\_00697\]](#page-26-4)

[\[SWS\\_Sd\\_00478\]](#page-50-1)

5

18 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

4

<span id="page-17-12"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Sd\\_00122\]](#page-111-1) [\[SWS\\_Sd\\_00407\]](#page-113-3)

**Requirement Description Satisfied by**

function to read out the version information of a dedicated module

initialized shall be configurable

<span id="page-17-0"></span>**[SRS\_BSW\_00458]** Classification of production errors [\[SWS\\_Sd\\_00003\]](#page-15-5)

Modules shall apply a naming rule for enabling/disabling the existence of

processing functions for read/receive and write/transmit data path

able to establish all TCP connections

method of acquisition shall be a

<span id="page-17-5"></span>**[SRS\_Eth\_00005]** Both UDP or TCP shall be usable [\[SWS\\_Sd\\_00700\]](#page-29-1)

immediately try to re-establish any TCP connection if it is lost

shall close all open TCP connections

<span id="page-17-13"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-17-14"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-17-17"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-17-6"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-17-15"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-17-16"></span>**[SRS\_BSW\_00487]** Errors for module initialization shall

<span id="page-17-4"></span>**[SRS\_Eth\_00001]** The initialization the SoAd shall be

<span id="page-17-9"></span>**[SRS\_Eth\_00002]** The IP addresses as well as the

<span id="page-17-3"></span>**[SRS\_Eth\_00004]** The SoAd shall support a local

<span id="page-17-11"></span>**[SRS\_Eth\_00008]** The Socket Adaptor shall

<span id="page-17-10"></span>**[SRS\_Eth\_00009]** Upon Shutdown the Socket Adaptor

<span id="page-17-1"></span>**[SRS\_Eth\_00014]** IPv4 shall be implemented according to IETF RFC 791

<span id="page-17-2"></span>**[SRS\_Eth\_00015]** ARP shall be implemented according to IETF RFC 826

<span id="page-17-7"></span>**[SRS\_Eth\_00017]** TCP shall be implemented according to IETF RFC 793

<span id="page-17-8"></span>**[SRS\_Eth\_00018]** UDP shall be implemented according to IETF RFC 768

follow a naming rule

configurable item.

multi-homed host

implementation

[\[SWS\\_Sd\\_00325\]](#page-64-0) [\[SWS\\_Sd\\_00340\]](#page-67-0) [\[SWS\\_Sd\\_00347\]](#page-70-1) [\[SWS\\_Sd\\_00357\]](#page-80-2) [\[SWS\\_Sd\\_00373\]](#page-82-1) [\[SWS\\_Sd\\_00720\]](#page-45-2) [\[SWS\\_Sd\\_00755\]](#page-41-1) [\[SWS\\_Sd\\_00799\]](#page-43-1)

[\[SWS\\_Sd\\_00318\]](#page-63-2) [\[SWS\\_Sd\\_00330\]](#page-63-3)

[\[SWS\\_Sd\\_00020\]](#page-27-2) [\[SWS\\_Sd\\_00021\]](#page-27-3) [\[SWS\\_Sd\\_00121\]](#page-111-3) [\[SWS\\_Sd\\_00400\]](#page-23-3)

[\[SWS\\_Sd\\_00382\]](#page-89-1) [\[SWS\\_Sd\\_00482\]](#page-57-1) [\[SWS\\_Sd\\_00704\]](#page-90-1) [\[SWS\\_Sd\\_00706\]](#page-91-0) [\[SWS\\_Sd\\_00730\]](#page-82-2) [\[SWS\\_Sd\\_00734\]](#page-91-1)

[\[SWS\\_Sd\\_00402\]](#page-28-4) [\[SWS\\_Sd\\_00448\]](#page-35-0) [\[SWS\\_Sd\\_00756\]](#page-41-2) [\[SWS\\_Sd\\_00800\]](#page-44-2)

[\[SWS\\_Sd\\_00459\]](#page-137-4) [\[SWS\\_Sd\\_00460\]](#page-137-5)

[\[SWS\\_Sd\\_00381\]](#page-88-0) [\[SWS\\_Sd\\_00702\]](#page-90-2)

[\[SWS\\_Sd\\_00701\]](#page-54-1) [\[SWS\\_Sd\\_00721\]](#page-83-0)

[\[SWS\\_Sd\\_00453\]](#page-72-0) [\[SWS\\_Sd\\_00787\]](#page-99-1)

[\[SWS\\_Sd\\_00024\]](#page-28-1) [\[SWS\\_Sd\\_00026\]](#page-28-2) [\[SWS\\_Sd\\_00029\]](#page-29-0) [\[SWS\\_Sd\\_00453\]](#page-72-0) [\[SWS\\_Sd\\_00481\]](#page-30-1) [\[SWS\\_Sd\\_00698\]](#page-53-3) [\[SWS\\_Sd\\_00699\]](#page-28-3) [\[SWS\\_Sd\\_00700\]](#page-29-1)

[\[SWS\\_Sd\\_00756\]](#page-41-2) [\[SWS\\_Sd\\_00800\]](#page-44-2)

[\[SWS\\_Sd\\_00756\]](#page-41-2) [\[SWS\\_Sd\\_00800\]](#page-44-2)

[\[SWS\\_Sd\\_00007\]](#page-24-0) [\[SWS\\_Sd\\_00605\]](#page-62-1)

[\[SWS\\_Sd\\_00330\]](#page-63-3)

[\[SWS\\_Sd\\_00330\]](#page-63-3)

[\[SWS\\_Sd\\_00504\]](#page-49-1)

[\[SWS\\_Sd\\_00805\]](#page-35-1)

[\[SWS\\_Sd\\_00749\]](#page-94-2)

[\[SWS\\_Sd\\_00806\]](#page-83-1)

[\[SWS\\_Sd\\_00709\]](#page-29-2)

[\[SWS\\_Sd\\_00005\]](#page-23-4)

5

19 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

4

**Requirement Description Satisfied by**

hardware configuration and

hardware configuration and

provide hardware configuration and

a mechanism to share multiple PDUs from/to the same or different upper

a mechanism to activate or deactivate an upper layer using a routing group

module shall support any protocol

implemented as independent

upper layer PDU interface to the

shall be implemented according to

shall be implemented according to

support a controlled link shutdown

requested modes for Ethernet hardware with wake-up capability even if the requested mode has already been reached.

<span id="page-18-0"></span>**[SRS\_Eth\_00053]** SWS shall specify configuration [\[SWS\\_Sd\\_00013\]](#page-26-1) [\[SWS\\_Sd\\_00019\]](#page-27-1)

link-local addresses as specified in IETF RFC 3927 shall be implemented

<span id="page-18-5"></span>**[SRS\_Eth\_00022]** The dynamic configuration of IPv4

<span id="page-18-10"></span>**[SRS\_Eth\_00032]** The Ethernet Interface shall provide

<span id="page-18-11"></span>**[SRS\_Eth\_00036]** The Ethernet Driver shall provide

initialization.

initialization.

initialization.

<span id="page-18-12"></span>**[SRS\_Eth\_00039]** The Ethernet Transceiver Driver shall

<span id="page-18-9"></span>**[SRS\_Eth\_00058]** SoAd shall support generic upper layers

<span id="page-18-3"></span>**[SRS\_Eth\_00059]** IPv6 shall be implemented according to IETF RFC 2460

<span id="page-18-15"></span>**[SRS\_Eth\_00069]** The Socket Adaptor shall implement

modules

<span id="page-18-14"></span>**[SRS\_Eth\_00071]** The Socket Adaptor shall implement

<span id="page-18-8"></span>**[SRS\_Eth\_00076]** The APIs of the Service Discovery

<span id="page-18-4"></span>**[SRS\_Eth\_00078]** The SoAd module shall be the sole

<span id="page-18-6"></span>**[SRS\_Eth\_00092]** The IPv6 Addressing Architecture

<span id="page-18-7"></span>**[SRS\_Eth\_00093]** The Transmission of IPv6 Packets

<span id="page-18-2"></span>**[SRS\_Eth\_00151]** The Ethernet Transceiver Driver shall

<span id="page-18-1"></span>**[SRS\_Eth\_00157]** The Ethernet Interface shall trigger

sub-modules.

TCP/IP stack

IETF RFC 4291

IETF RFC 2464

(sleep request)

<span id="page-18-13"></span>**[SRS\_Eth\_00077]** The TCP/IP stack shall be

4

5

20 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[\[SWS\\_Sd\\_00005\]](#page-23-4)

[\[SWS\\_Sd\\_00020\]](#page-27-2) [\[SWS\\_Sd\\_00021\]](#page-27-3) [\[SWS\\_Sd\\_00039\]](#page-55-2) [\[SWS\\_Sd\\_00040\]](#page-55-1) [\[SWS\\_Sd\\_00173\]](#page-36-3) [\[SWS\\_Sd\\_00175\]](#page-36-4) [\[SWS\\_Sd\\_00178\]](#page-37-1) [\[SWS\\_Sd\\_00180\]](#page-37-2) [\[SWS\\_Sd\\_00182\]](#page-37-3) [\[SWS\\_Sd\\_00193\]](#page-37-4) [\[SWS\\_Sd\\_00195\]](#page-38-1) [\[SWS\\_Sd\\_00198\]](#page-38-2) [\[SWS\\_Sd\\_00200\]](#page-38-3) [\[SWS\\_Sd\\_00204\]](#page-38-4) [\[SWS\\_Sd\\_00267\]](#page-48-1) [\[SWS\\_Sd\\_00292\]](#page-39-1) [\[SWS\\_Sd\\_00295\]](#page-47-2) [\[SWS\\_Sd\\_00296\]](#page-47-3) [\[SWS\\_Sd\\_00297\]](#page-47-4) [\[SWS\\_Sd\\_00298\]](#page-47-5) [\[SWS\\_Sd\\_00299\]](#page-48-2) [\[SWS\\_Sd\\_00317\]](#page-63-0) [\[SWS\\_Sd\\_00318\]](#page-63-2) [\[SWS\\_Sd\\_00320\]](#page-63-4) [\[SWS\\_Sd\\_00329\]](#page-65-2) [\[SWS\\_Sd\\_00331\]](#page-65-3) [\[SWS\\_Sd\\_00336\]](#page-65-4) [\[SWS\\_Sd\\_00338\]](#page-67-1) [\[SWS\\_Sd\\_00341\]](#page-68-2) [\[SWS\\_Sd\\_00342\]](#page-68-3) [\[SWS\\_Sd\\_00343\]](#page-69-0) [\[SWS\\_Sd\\_00348\]](#page-71-1) [\[SWS\\_Sd\\_00349\]](#page-71-2) [\[SWS\\_Sd\\_00350\]](#page-78-1) [\[SWS\\_Sd\\_00351\]](#page-79-0) [\[SWS\\_Sd\\_00352\]](#page-79-1) [\[SWS\\_Sd\\_00353\]](#page-79-2) [\[SWS\\_Sd\\_00355\]](#page-79-3) [\[SWS\\_Sd\\_00358\]](#page-80-3) [\[SWS\\_Sd\\_00363\]](#page-80-4) [\[SWS\\_Sd\\_00365\]](#page-81-0) [\[SWS\\_Sd\\_00367\]](#page-86-0) [\[SWS\\_Sd\\_00369\]](#page-82-3) [\[SWS\\_Sd\\_00371\]](#page-82-4) [\[SWS\\_Sd\\_00375\]](#page-82-5) [\[SWS\\_Sd\\_00381\]](#page-88-0) [\[SWS\\_Sd\\_00382\]](#page-89-1) [\[SWS\\_Sd\\_00402\]](#page-28-4) [\[SWS\\_Sd\\_00437\]](#page-25-1) [\[SWS\\_Sd\\_00438\]](#page-25-2) [\[SWS\\_Sd\\_00439\]](#page-25-3) [\[SWS\\_Sd\\_00442\]](#page-28-5) [\[SWS\\_Sd\\_00443\]](#page-28-6) [\[SWS\\_Sd\\_00449\]](#page-69-1) [\[SWS\\_Sd\\_00450\]](#page-69-2) [\[SWS\\_Sd\\_00451\]](#page-69-3) [\[SWS\\_Sd\\_00456\]](#page-80-5) [\[SWS\\_Sd\\_00457\]](#page-80-6) [\[SWS\\_Sd\\_00461\]](#page-40-1) [\[SWS\\_Sd\\_00463\]](#page-78-2) [\[SWS\\_Sd\\_00464\]](#page-78-3) [\[SWS\\_Sd\\_00465\]](#page-85-0) [\[SWS\\_Sd\\_00466\]](#page-40-2) [\[SWS\\_Sd\\_00467\]](#page-40-3) [\[SWS\\_Sd\\_00468\]](#page-40-4) [\[SWS\\_Sd\\_00476\]](#page-38-5) [\[SWS\\_Sd\\_00478\]](#page-50-1) [\[SWS\\_Sd\\_00479\]](#page-55-3) [\[SWS\\_Sd\\_00488\]](#page-58-1) [\[SWS\\_Sd\\_00489\]](#page-58-2) [\[SWS\\_Sd\\_00491\]](#page-60-1) [\[SWS\\_Sd\\_00492\]](#page-60-2) [\[SWS\\_Sd\\_00493\]](#page-61-1) [\[SWS\\_Sd\\_00494\]](#page-61-2) [\[SWS\\_Sd\\_00495\]](#page-61-3) [\[SWS\\_Sd\\_00503\]](#page-48-3) [\[SWS\\_Sd\\_00600\]](#page-89-2) [\[SWS\\_Sd\\_00611\]](#page-49-2) [\[SWS\\_Sd\\_00612\]](#page-49-3) [\[SWS\\_Sd\\_00663\]](#page-45-3) [\[SWS\\_Sd\\_00702\]](#page-90-2) [\[SWS\\_Sd\\_00703\]](#page-90-0) [\[SWS\\_Sd\\_00704\]](#page-90-1) [\[SWS\\_Sd\\_00708\]](#page-56-3) [\[SWS\\_Sd\\_00712\]](#page-87-2) [\[SWS\\_Sd\\_00716\]](#page-59-0) [\[SWS\\_Sd\\_00717\]](#page-59-1) [\[SWS\\_Sd\\_00718\]](#page-59-2) [\[SWS\\_Sd\\_00719\]](#page-60-3) [\[SWS\\_Sd\\_00722\]](#page-84-0) [\[SWS\\_Sd\\_00724\]](#page-61-4) [\[SWS\\_Sd\\_00725\]](#page-61-5) [\[SWS\\_Sd\\_00732\]](#page-68-1) [\[SWS\\_Sd\\_00743\]](#page-76-2) [\[SWS\\_Sd\\_00744\]](#page-92-3) [\[SWS\\_Sd\\_00745\]](#page-92-4) [\[SWS\\_Sd\\_00746\]](#page-93-3) [\[SWS\\_Sd\\_00747\]](#page-93-4) [\[SWS\\_Sd\\_00749\]](#page-94-2) [\[SWS\\_Sd\\_00750\]](#page-94-3) [\[SWS\\_Sd\\_00751\]](#page-81-1) [\[SWS\\_Sd\\_00752\]](#page-48-4) [\[SWS\\_Sd\\_00764\]](#page-95-1) [\[SWS\\_Sd\\_00765\]](#page-95-2) [\[SWS\\_Sd\\_00766\]](#page-95-3) [\[SWS\\_Sd\\_00767\]](#page-95-4) [\[SWS\\_Sd\\_00785\]](#page-98-2) [\[SWS\\_Sd\\_00786\]](#page-98-3) [\[SWS\\_Sd\\_00787\]](#page-99-1) [\[SWS\\_Sd\\_00798\]](#page-102-2) [\[SWS\\_Sd\\_01503\]](#page-59-3) [\[SWS\\_Sd\\_04089\]](#page-58-3) [\[SWS\\_Sd\\_07016\]](#page-59-4) [\[SWS\\_Sd\\_10503\]](#page-48-5)

**Requirement Description Satisfied by**

trigger requested modes for Ethernet hardware with wake-up capability even if the requested mode has already been reached.

<span id="page-19-1"></span>**[SRS\_Eth\_00161]** Service Provider Check [\[SWS\\_Sd\\_00005\]](#page-23-4) [\[SWS\\_Sd\\_00011\]](#page-25-0)

<span id="page-19-0"></span>**[SRS\_Eth\_00158]** The Ethernet state manager shall

[\[SWS\\_Sd\\_00178\]](#page-37-1) [\[SWS\\_Sd\\_00180\]](#page-37-2) [\[SWS\\_Sd\\_00182\]](#page-37-3) [\[SWS\\_Sd\\_00193\]](#page-37-4) [\[SWS\\_Sd\\_00195\]](#page-38-1) [\[SWS\\_Sd\\_00198\]](#page-38-2) [\[SWS\\_Sd\\_00200\]](#page-38-3) [\[SWS\\_Sd\\_00204\]](#page-38-4) [\[SWS\\_Sd\\_00267\]](#page-48-1) [\[SWS\\_Sd\\_00289\]](#page-51-2) [\[SWS\\_Sd\\_00291\]](#page-51-3) [\[SWS\\_Sd\\_00292\]](#page-39-1) [\[SWS\\_Sd\\_00295\]](#page-47-2) [\[SWS\\_Sd\\_00296\]](#page-47-3) [\[SWS\\_Sd\\_00297\]](#page-47-4) [\[SWS\\_Sd\\_00298\]](#page-47-5) [\[SWS\\_Sd\\_00299\]](#page-48-2) [\[SWS\\_Sd\\_00301\]](#page-51-4) [\[SWS\\_Sd\\_00304\]](#page-52-1) [\[SWS\\_Sd\\_00307\]](#page-52-2) [\[SWS\\_Sd\\_00323\]](#page-64-1) [\[SWS\\_Sd\\_00333\]](#page-66-0) [\[SWS\\_Sd\\_00334\]](#page-67-2) [\[SWS\\_Sd\\_00344\]](#page-69-4) [\[SWS\\_Sd\\_00345\]](#page-70-2) [\[SWS\\_Sd\\_00377\]](#page-85-1) [\[SWS\\_Sd\\_00403\]](#page-71-3) [\[SWS\\_Sd\\_00440\]](#page-27-4) [\[SWS\\_Sd\\_00442\]](#page-28-5) [\[SWS\\_Sd\\_00443\]](#page-28-6) [\[SWS\\_Sd\\_00452\]](#page-72-1) [\[SWS\\_Sd\\_00453\]](#page-72-0) [\[SWS\\_Sd\\_00454\]](#page-73-0) [\[SWS\\_Sd\\_00455\]](#page-75-0) [\[SWS\\_Sd\\_00458\]](#page-67-3) [\[SWS\\_Sd\\_00461\]](#page-40-1) [\[SWS\\_Sd\\_00465\]](#page-85-0) [\[SWS\\_Sd\\_00466\]](#page-40-2) [\[SWS\\_Sd\\_00467\]](#page-40-3) [\[SWS\\_Sd\\_00468\]](#page-40-4) [\[SWS\\_Sd\\_00476\]](#page-38-5) [\[SWS\\_Sd\\_00488\]](#page-58-1) [\[SWS\\_Sd\\_00489\]](#page-58-2) [\[SWS\\_Sd\\_00491\]](#page-60-1) [\[SWS\\_Sd\\_00492\]](#page-60-2) [\[SWS\\_Sd\\_00493\]](#page-61-1) [\[SWS\\_Sd\\_00494\]](#page-61-2) [\[SWS\\_Sd\\_00495\]](#page-61-3) [\[SWS\\_Sd\\_00503\]](#page-48-3) [\[SWS\\_Sd\\_00601\]](#page-89-3) [\[SWS\\_Sd\\_00611\]](#page-49-2) [\[SWS\\_Sd\\_00612\]](#page-49-3) [\[SWS\\_Sd\\_00663\]](#page-45-3) [\[SWS\\_Sd\\_00693\]](#page-52-3) [\[SWS\\_Sd\\_00695\]](#page-84-1) [\[SWS\\_Sd\\_00698\]](#page-53-3) [\[SWS\\_Sd\\_00701\]](#page-54-1) [\[SWS\\_Sd\\_00702\]](#page-90-2) [\[SWS\\_Sd\\_00703\]](#page-90-0) [\[SWS\\_Sd\\_00711\]](#page-91-2) [\[SWS\\_Sd\\_00712\]](#page-87-2) [\[SWS\\_Sd\\_00713\]](#page-88-1) [\[SWS\\_Sd\\_00716\]](#page-59-0) [\[SWS\\_Sd\\_00717\]](#page-59-1) [\[SWS\\_Sd\\_00718\]](#page-59-2) [\[SWS\\_Sd\\_00719\]](#page-60-3) [\[SWS\\_Sd\\_00724\]](#page-61-4) [\[SWS\\_Sd\\_00725\]](#page-61-5) [\[SWS\\_Sd\\_00735\]](#page-30-2) [\[SWS\\_Sd\\_00736\]](#page-31-0) [\[SWS\\_Sd\\_00737\]](#page-31-1) [\[SWS\\_Sd\\_00738\]](#page-31-2) [\[SWS\\_Sd\\_00739\]](#page-31-3) [\[SWS\\_Sd\\_00740\]](#page-32-0) [\[SWS\\_Sd\\_00741\]](#page-86-1) [\[SWS\\_Sd\\_00752\]](#page-48-4) [\[SWS\\_Sd\\_00753\]](#page-73-1) [\[SWS\\_Sd\\_00754\]](#page-74-0) [\[SWS\\_Sd\\_00757\]](#page-52-4) [\[SWS\\_Sd\\_00758\]](#page-53-4) [\[SWS\\_Sd\\_00759\]](#page-33-2) [\[SWS\\_Sd\\_00760\]](#page-62-2) [\[SWS\\_Sd\\_00761\]](#page-77-2) [\[SWS\\_Sd\\_00789\]](#page-99-2) [\[SWS\\_Sd\\_00790\]](#page-99-3) [\[SWS\\_Sd\\_00791\]](#page-100-0) [\[SWS\\_Sd\\_01503\]](#page-59-3) [\[SWS\\_Sd\\_04089\]](#page-58-3) [\[SWS\\_Sd\\_07016\]](#page-59-4) [\[SWS\\_Sd\\_10503\]](#page-48-5)

[\[SWS\\_Sd\\_00795\]](#page-101-1) [\[SWS\\_Sd\\_00796\]](#page-101-2)

[\[SWS\\_Sd\\_00765\]](#page-95-2) [\[SWS\\_Sd\\_00766\]](#page-95-3) [\[SWS\\_Sd\\_00767\]](#page-95-4) [\[SWS\\_Sd\\_00785\]](#page-98-2) [\[SWS\\_Sd\\_00786\]](#page-98-3) [\[SWS\\_Sd\\_00788\]](#page-99-4)

[\[SWS\\_Sd\\_00780\]](#page-97-0) [\[SWS\\_Sd\\_00781\]](#page-97-1) [\[SWS\\_Sd\\_00782\]](#page-97-2) [\[SWS\\_Sd\\_00783\]](#page-97-3) [\[SWS\\_Sd\\_00784\]](#page-97-4) [\[SWS\\_Sd\\_00801\]](#page-96-3) [\[SWS\\_Sd\\_00802\]](#page-96-4) [\[SWS\\_Sd\\_00803\]](#page-96-5) [\[SWS\\_Sd\\_00804\]](#page-96-6) [\[SWS\\_Sd\\_91009\]](#page-110-3) [\[SWS\\_Sd\\_91010\]](#page-118-2) [\[SWS\\_Sd\\_91012\]](#page-120-3)

[\[SWS\\_Sd\\_91011\]](#page-119-1)

4

<span id="page-20-0"></span>**[SRS\_Eth\_00162]** Event Subscriber Check [\[SWS\\_Sd\\_00173\]](#page-36-3) [\[SWS\\_Sd\\_00175\]](#page-36-4)

<span id="page-20-3"></span>**[SRS\_Eth\_00163]** Method Call Request Check [\[SWS\\_Sd\\_00793\]](#page-100-1) [\[SWS\\_Sd\\_00794\]](#page-101-0)

<span id="page-20-1"></span>**[SRS\_Eth\_00164]** ACL Policy Configuration [\[SWS\\_Sd\\_00763\]](#page-95-5) [\[SWS\\_Sd\\_00764\]](#page-95-1)

<span id="page-20-2"></span>**[SRS\_Eth\_00165]** ACL Update [\[SWS\\_Sd\\_00768\]](#page-96-1) [\[SWS\\_Sd\\_00769\]](#page-96-2)

**Table 6.1: Requirements Tracing**

21 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-20-4"></span>**[SRS\_Eth\_00166]** Security Alerts Raising [\[SWS\\_Sd\\_00797\]](#page-102-3)

**Requirement Description Satisfied by**

<span id="page-21-0"></span>**7 Functional specification**

The main tasks of the Service Discovery Module are managing the availability of functional entities called services in the in-vehicle communication as well as controlling the send behavior of event messages. This allows sending only event messages to receivers requiring them (Publish/Subscribe). The solution described here is also known as SOME/IP-SD (Scalable service-Oriented MiddlewarE over IP - Service Discovery).

With Service Discovery different ECUs can offer Service Instances and find available Service Instances within the vehicle network. An ECU can stop offering a Service Instance it was offering before. Later finds to such a service instance will remain unanswered. Service Instances are single implementations of a service that is defined by its service interface. In the AUTOSAR context, a find is an operation to identify available

In addition to the status of Service Instances, the Service Discovery is able to control sending special messages called events. These events are grouped into Eventgroups, which the Service Discovery can turn on/off in a Publish/Subscribe manner; thus, turn-

[Figure](#page-22-0) [7.1](#page-22-0) shows the interaction between Services and Eventgroups. On the abstract level, the service can contain zero to many Eventgroups. However, when creating the overall system, this information has to be configured into different ECUs with different roles (clients and servers). When instancing the Services and the contained Eventgroups, the ServerServices and ClientServices as well as the EventHandlers and Con-

• Server Services - The local ECU **offers** Server Service Instances (i.e. located locally) to the rest of the vehicle and can be considered the server for this Service

• Client Services - The local ECU **may use** Server Service Instances offered by another ECU inside the vehicle and can be considered a client to this Service

• Offer the local service, when it is available; i.e. the SWC(s) offering the service

• Take back the offer of the local service (stop offer), when the service is no longer

22 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

For Server Services the local ECUs Service Discovery module has to (server role):

are ready and the service is available in the current state of the ECU.

ing the sending and receiving of the events of this Eventgroup on/off.

For the remainder of this document, the definitions listed in Chapter [2](#page-10-0) apply.

sumedEventgroups are instantiated from the Services and Eventgroups.

A local ECU needs to deal with two different kinds of services:

• Answer and respond to finds of other ECUs.

<span id="page-21-1"></span>**7.1 Background & Rationale**

Service Instances and their locations.

Instance.

Instance.

available.

For Client Services the local ECUs Service Discovery module has to (client role):

• Send finds depending on the state of the current ECU and its SWCs.

ing to) another ECU (Publish/Subscribe Server with EventHandler).

and a multicast enpoint which could be pre-configured on Client side:

volatile memory.

volatile memory.

some event or time-out.

formation has been reached

(multicast address and port)

• Listen for offers and finds depending of the configuration store this information in

• Listen for stop offers and depending of the configuration store this information in

Service Discovery can be used to manage Publish/Subscribe relationships as well. In the Service Discovery based Publish/Subscribe use-case one ECU (Publish/Subscribe Client with ConsumedEventgroup) is interested in receiving some data from (subscrib-

While the Subscribe is defined explicitly in the SD message, the Publish is based on the availability of the service Instance itself (OfferService entry). Based on the offered Service Instance the Publish/Subscribe Client may subscribe via SubscribeEventgroup entries. The Publish/Subscribe Server will now use this subscription to register the Publish/Subscribe Client as an interested party in some information specified by the subscription and start sending that information to the Publish/Subscribe Client pending

As optimization, the SD supports sending event messages to multiple clients using multicast messages instead of a unicast message per client. Please note, it has to be differed between a multicast endpoint which could be pre-configured on Server side

1. If an SdServerService has a pre-configured multicast address and port per Eventhandler, then the SdServerService switches to this multicast address and port (so-called "Eventhandler multicast endpoint"), if the threshold (SdEventHandler-MulticastThreshold) for subscribed SdClientServices with different endpoint in-

2. If an SdClientService has subcribed with a multicast address and port (so-called "Consumed Eventgroup multicast endpoint"), then the SdServerService sends its events upon a subscription to the Consumed Eventgroup multicast endpoint

<span id="page-22-0"></span>**Figure 7.1: - Overview of Services and Eventgroups**

23 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-23-0"></span>**7.2 Requirements**

<span id="page-23-3"></span>**[SWS\_Sd\_00400]**

<span id="page-23-2"></span>**[SWS\_Sd\_00004]**

<span id="page-23-4"></span>**[SWS\_Sd\_00005]**

viceGroup

c

**Note:**

M module:

ServiceGroupStop(), respectively:

• SD\_SERVER\_SERVICE\_DOWN

• SD\_SERVER\_SERVICE\_AVAILABLE

<span id="page-23-1"></span>**7.2.1 General requirements**

*Upstream requirements:* [SRS\\_BSW\\_00373](#page-16-7)

vided via the BswM by calling the following APIs:

*Upstream requirements:* [SRS\\_Eth\\_00053,](#page-18-0) [SRS\\_BSW\\_00405](#page-16-6)

dIt shall be possible to configure the Service Discovery module as an optional

dThe Service Discovery shall implement a main function, which shall be called cycli-

dThe Service Discovery module shall store the ServiceModeRequest, which is pro-

• Sd\_ServerServiceSetState() and Sd\_ClientServiceSetState(), respectively, If the SdServerService and SdClientSerivce, respectively, is NOT referencing a SdSer-

• Sd\_ServiceGroupStart and SdServiceGroupStop, if the SdServerService and Sd

• Sd\_ConsumedEventGroupSetState(), if dedicated SdEventGroupS are requested by a SdClientService. (**Note:** This API call is allowed independ of a

• Sd\_EventHandlerSetState() does currently not exist, since this state is directly

Based on the interaction with SWCs, the following modes can be requested by the Bsw

Server SWCs via Sd\_ServerServiceSetState() or, Sd\_ServiceGroupStart() and Sd\_

24 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

deduced from the state of a Server Service by the Service Discovery.

AUTOSAR BSW Module. Please refer to the SystemTemplate for configuration.c

cally according to configuration parameter SdMainFunctionCycleTime.c

*Upstream requirements:* [SRS\\_Eth\\_00157,](#page-18-1) [SRS\\_Eth\\_00158,](#page-19-0) [SRS\\_Eth\\_00161](#page-19-1)

ClientService, respectively is referencing a SdServiceGroup

reference to a SdServiceGroup of a SdClientService )

Client SWCs via Sd\_ClientServiceSetState() or, Sd\_ServiceGroupStart() and Sd\_Ser-

"SD\_SERVER\_SERVICE\_DOWN" implies that the local SWC(s) offering this Service

"SD\_SERVER\_SERVICE\_AVAILABLE" implies that the local SWC(s) offering this Ser-

"SD\_CLIENT\_SERVICE\_RELEASED" implies that the local SWC(s) using this Service

"SD\_CLIENT\_SERVICE\_REQUESTED" implies that the local SWC(s) using this service is ready to communicate with this Service Instance and needs this Service In-

"SD\_CONSUMED\_EVENTGROUP\_RELEASED" implies that the local SWC(s) using this Consumed Eventgroup do not need the events of this Consumed Eventgroup,

"SD\_CONSUMED\_EVENTGROUP\_REQUESTED" implies that the local SWC(s) us-

dThe following CurrentStates shall be available for reporting to BswM module via Bsw M\_Sd\_ClientServiceCurrentState(), BswM\_Sd\_ConsumedEventGroupCurrentState(),

25 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

ing this Consumed Eventgroup need the events of this Consumed Eventgroup.

viceGroupStop(), respectively:

• SD\_CLIENT\_SERVICE\_RELEASED

Instance are not ready to communicate,

vice Instance are ready to communicate,

*Upstream requirements:* [SRS\\_Eth\\_00151](#page-18-2)

- SD\_CLIENT\_SERVICE\_DOWN

- SD\_CLIENT\_SERVICE\_AVAILABLE

- SD\_EVENT\_HANDLER\_RELEASED

- SD\_EVENT\_HANDLER\_REQUESTEDc

- SD\_CONSUMED\_EVENTGROUP\_DOWN

- SD\_CONSUMED\_EVENTGROUP\_AVAILABLE

and BswM\_Sd\_EventHandlerCurrentState() respectively:

stance,

**Note:**

<span id="page-24-0"></span>**[SWS\_Sd\_00007]**

• SD\_CLIENT\_SERVICE\_REQUESTED

Client SWCs via Sd\_ConsumedEventGroupSetState()

• SD\_CONSUMED\_EVENTGROUP\_RELEASED

• SD\_CONSUMED\_EVENTGROUP\_REQUESTED

Instance do not need to communicate with this Service Instance,

"SD\_CLIENT\_SERVICE\_DOWN" tells the local SWC(s) that this Service Instance is

"SD\_CLIENT\_SERVICE\_AVAILABLE" tells the local SWC(s) that this Service Instance

"SD\_CONSUMED\_EVENTGROUP\_DOWN" tells the local SWC(s) that this Con-

"SD\_CONSUMED\_EVENTGROUP\_AVAILABLE" tells the local SWC(s) that this Con-

"SD\_EVENT\_HANDLER\_RELEASED" tells the local SWC(s) that no client is currently

"SD\_EVENT\_HANDLER\_REQUESTED" tells the local SWC(s) that at least one client

dEvery configured Server Service Instance shall have an ECU wide, unique SdServer

dEvery configured Client Service Instance shall have an ECU wide, unique SdClient

dEvery configured Consumed Event Group shall have an ECU wide, unique SdCon-

dEvery configured Event Handler shall have an ECU wide, unique SdEventHandler

The IDs defined by the above requirements are needed in order to identify the Service

This is even valid for Instances or Eventgroups with the same Service ID and/or the

26 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

sumed Eventgroup is currently subscribed (i.e. events are received),

not available,

is available,

sumed Eventgroup is not currently subscribed,

is currently subscribed to this Eventgroup.

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

**Note for** [\[SWS\\_Sd\\_00011\]](#page-25-0), \_00437, \_00438, and \_00439:

Instances and Eventgroups in the control API between Sd and BswM.

sumedEventGroupHandleId.c

same Service Instance ID.

subscribed to this Eventgroup,

<span id="page-25-0"></span>**[SWS\_Sd\_00011]**

ServiceHandleId.c

<span id="page-25-1"></span>**[SWS\_Sd\_00437]**

ServiceHandleId.c

<span id="page-25-2"></span>**[SWS\_Sd\_00438]**

<span id="page-25-3"></span>**[SWS\_Sd\_00439]**

HandleId.c

<span id="page-26-0"></span>**7.2.2 Ethernet Communication**

*Upstream requirements:* [SRS\\_Eth\\_00053,](#page-18-0) [SRS\\_BSW\\_00405](#page-16-6)

Pdu, and SdInstanceMulticastRxPdu respectively).c

*Upstream requirements:* [SRS\\_Eth\\_00014,](#page-17-1) [SRS\\_Eth\\_00015](#page-17-2)

*Upstream requirements:* [SRS\\_Eth\\_00004,](#page-17-3) [SRS\\_Eth\\_00001](#page-17-4)

*Upstream requirements:* [SRS\\_BSW\\_00405](#page-16-6)

dEvery Service Discovery Configuration Instance (see configuration container SdInstance) shall have at least one TxPdu ID, one RxPdu ID for Unicast, and one RxPdu ID for Multicast (see configuration parameter SdInstanceTxPdu, SdInstanceUnicastRx

dFor different links, separate Service Discovery instance containers shall be config-

dA SD Instance does only support a single Address Family (i.e. IPv4 or IPv6). This address family shall be learned by means of the SoAd configuration of SdInstanceTx Pdu, SdInstanceUnicastRxPdu, and SdInstanceMulticastRxPdu (local address).c

dDuring initialization of the SD module, the API SoAd\_OpenSoCon() shall be called for all Socket Connections associated with SdInstanceTxPdu, SdInstanceUnicastRxPdu

An implementer has to guarantee that SoAd\_SetUniqueRemoteAddr(), SoAd\_GetLocalAddr(), and SoAd\_SetRemoteAddr() can never return errors by validating the source code and configuration of Service Discovery and Socket Adaptor. Failures of SoAd\_ SetUniqueRemoteAddr(), SoAd\_GetLocalAddr(), and SoAd\_SetRemoteAddr() cannot

27 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

The SoAd module needs to be initialized before the SD module is initialized.

Links in this regards also includes different virtual links using Ethernet VLANs.

<span id="page-26-1"></span>**[SWS\_Sd\_00013]**

<span id="page-26-2"></span>**[SWS\_Sd\_00017]**

<span id="page-26-4"></span>**[SWS\_Sd\_00697]**

<span id="page-26-3"></span>**[SWS\_Sd\_00723]**

be recovered from.

and SdInstanceMulticastRxPdu.c

ured.c

**Note:**

**Note:**

**Note:**

<span id="page-27-0"></span>**7.2.3 State Handling**

*Upstream requirements:* [SRS\\_BSW\\_00344,](#page-16-2) [SRS\\_Eth\\_00053](#page-18-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00053](#page-18-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00053](#page-18-0)

Instances and Eventgroups separately.c

are NOT referencing a SdServiceGroup.

NOT referencing a SdServiceGroup.

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

dThe Service Discovery module shall store the status of all statically configured Service

dAfter initialization of the Service Discovery module by the call of the API Sd\_Init(), all configured Server Service Instances shall have the state "SD\_SERVER\_SERVICE\_ DOWN", unless a Server Service Instance has SdServerServiceAutoAvailable set to

SdServerServiceAutoAvailable set to true, is only allowed for Server Services which

dAfter initialization of the Service Discovery module by calling of the API Sd\_Init(), all configured Client Service Instances shall have the state "SD\_CLIENT\_SERVICE\_ RELEASED", unless a Client Service Instance has SdClientServiceAutoRequired set

SdClientServiceAutoRequire set to true, is only allowed for Client Services which are

dAfter initialization of the Service Discovery module by calling of the API Sd\_Init(), all configured Eventgroups shall have the state "SD\_CONSUMED\_EVENTGROUP\_ RELEASED", unless a Consumed Eventgroup has "SdConsumedEventGroupAutoRequired" set to true, then the state shall be set to "SD\_CONSUMED\_EVENTGROUP\_

28 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

REQUESTED" as soon as the associated Client Service Instance is requested.c

to true, then the state shall be set to "SD\_CLIENT\_SERVICE\_REQUESTED".c

true, then the state shall be set to "SD\_SERVER\_SERVICE\_AVAILABLE".c

<span id="page-27-1"></span>**[SWS\_Sd\_00019]**

<span id="page-27-2"></span>**[SWS\_Sd\_00020]**

<span id="page-27-3"></span>**[SWS\_Sd\_00021]**

<span id="page-27-4"></span>**[SWS\_Sd\_00440]**

**Note:**

**Note:**

<span id="page-28-4"></span>**[SWS\_Sd\_00402]**

<span id="page-28-5"></span>**[SWS\_Sd\_00442]**

<span id="page-28-6"></span>**[SWS\_Sd\_00443]**

<span id="page-28-1"></span>**[SWS\_Sd\_00024]**

<span id="page-28-3"></span>**[SWS\_Sd\_00699]**

<span id="page-28-2"></span>**[SWS\_Sd\_00026]**

by server and client Service Instances.c

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

SERVICE\_RELEASED) E\_NO\_OK shall be returned.c

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00078,](#page-18-4) [SRS\\_Eth\\_00004](#page-17-3)

*Upstream requirements:* [SRS\\_Eth\\_00078,](#page-18-4) [SRS\\_Eth\\_00004](#page-17-3)

using the API SoAd\_IfSpecificRoutingGroupTransmit().c

*Upstream requirements:* [SRS\\_Eth\\_00078,](#page-18-4) [SRS\\_Eth\\_00004](#page-17-3)

Instance/Eventgroup. See the following configuration parameters:

• SdClientServiceActivationRef (in SdConsumedMethods)

SpecificRouting() for Server-and Client Service Instances.c

SUMED\_EVENTGROUP\_RELEASED first.c

<span id="page-28-0"></span>**7.2.4 Interaction with Socket Adaptor**

*Upstream requirements:* [SRS\\_Eth\\_00059,](#page-18-3) [SRS\\_Eth\\_00014,](#page-17-1) [SRS\\_Eth\\_00161](#page-19-1)

dThe Service Discovery module shall store all IP address assignment states referenced

dIf Sd\_ConsumedEventGroupSetState is called with SD\_CONSUMED\_EVENT-GROUP\_REQUESTED while its Client Service Instance is still released (SD\_CLIENT\_

dIf a SdClientService is set to SD\_CLIENT\_SERVICE\_RELEASED (via Sd\_ClientServiceSetState() or Sd\_ServiceGroupStop()) while one or more of its Eventgroups are still requested (SD\_CONSUMED\_EVENTGROUP\_REQUESTED) the Service Discovery shall interpret this the same way as these Eventgroups were called with SD\_CON-

dThe Service Discovery module shall be able to enable/disable routing groups within the SoAd module using the APIs SoAd\_EnableSpecificRouting(), and SoAd\_Disable

dThe Service Discovery module shall be able to trigger the sending of initial Events

dThe Service Discovery module shall be able to reference RoutingGroup(s) per Service

29 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• SdConsumedEventGroupMulticastActivationRef

• SdServerServiceActivationRef (in SdProvidedMethods)

• SdEventActivationRef (in SdEventHandlerMulticast)

• SdEventActivationRef (in SdEventHandlerTcp)

• SdEventTriggeringRef (in SdEventHandlerTcp)

• SdEventActivationRef (in SdEventHandlerUdp)

• SdEventTriggeringRef (in SdEventHandlerUdp)

*Upstream requirements:* [SRS\\_Eth\\_00078,](#page-18-4) [SRS\\_Eth\\_00004,](#page-17-3) [SRS\\_Eth\\_00005](#page-17-5)

• SdClientServiceTcpRef (Service Instance and Eventgroups)

• SdClientServiceUdpRef (Service Instance and Eventgroups)

• SdServerServiceTcpRef (Service Instance and Eventgroups)

• SdServerServiceUdpRef (Service Instance and Eventgroups)

*Upstream requirements:* [SRS\\_Eth\\_00078,](#page-18-4) [SRS\\_Eth\\_00004](#page-17-3)

*Upstream requirements:* [SRS\\_Eth\\_00078,](#page-18-4) [SRS\\_Eth\\_00004](#page-17-3)

dIgnore, if SoAd\_IfTransmit() returns E\_NOT\_OK.c

TCPIP\_IPADDR\_STATE\_ASSIGNED.c

• SdMulticastEventSoConRef in SdEventHandlerMulticast (Eventgroup)

dThe Service Discovery module shall only call SoAd\_IfTransmit() if an IP address is assigned; i.e.: Sd\_LocalIpAddrAssignmentChg() has been called with the current state

30 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• SdConsumedEventGroupMulticastGroupRef (Eventgroup)

dThe Service Discovery module shall be able to reference SocketConnections and SocketConnectionGroups per Service Instance/Eventgroup. See the following config-

c

c

<span id="page-29-1"></span>**[SWS\_Sd\_00700]**

uration parameters:

<span id="page-29-0"></span>**[SWS\_Sd\_00029]**

<span id="page-29-2"></span>**[SWS\_Sd\_00709]**

• SdConsumedEventGroupTcpActivationRef

• SdConsumedEventGroupUdpActivationRef

<span id="page-30-1"></span>**[SWS\_Sd\_00481]**

c

discovery.

Ack was received.

<span id="page-30-2"></span>**[SWS\_Sd\_00735]**

c

a ServerService where

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

• SdSubscribeEventgroupRetryMax is greater than 0,

• and only if SdSubscribeEventgroupRetryEnable is set to TRUE.

*Upstream requirements:* [SRS\\_Eth\\_00078,](#page-18-4) [SRS\\_Eth\\_00004](#page-17-3)

moteAddr() if all of the following conditions apply:

dlerMulticastThreshold was reached.

<span id="page-30-0"></span>**7.2.5 Subscribe Eventgroup retry handling**

dEvery wildcard socket connection shall be reset to wildcard using SoAd\_ReleaseRe-

• The socket connection is not used by a ClientService anymore. I.e. no Offer was

• The socket connection is not used by an Eventhandler anymore. I.e. the client has unsubscribed all Eventgroups using this socket connection. The socket connection shall not be reset if the routings get disabled because the SdEventHan-

**Note:** This requirement does not apply to the socket connections used for service

The Subscribe Eventgroup retry mechanism is an optional feature for ClientServices. This could be used to speed up the recovery if a SOME/IP-SD message is lost (e.g. SubscribeEventGroupAck) and the interval between cycle offers are to large to get a fast recovery, or to speed up subscriptions if an Eventgroup is requested somewhere between two cyclic offers. The timing behavior of Subscribe Eventgroup retry mechanism could be configured per ClientService and has to match to the timing behavior of the corresponding ServerService (see TPS SysT constr\_5095). For ServerServices which have their TLL (SdServerTimerTTL) set to 0xFFFFFF and their interval between cyclic offers in the main phase (SdServerTimerOfferCyclicDelay) set to 0, it's possible to set the Subscribe Eventgroup retry to 0xFF (see TPS SysT constr\_5096). This would mean to retry the subscription to an EventGroup as along as the EventGroup is set to SD\_CONSUMED\_EVENTGROUP\_REQUESTED and no SubscribeEventGroup

dThe subscribe Eventgroup retry handling shall only be processed for Eventgroups of

31 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• The remote address of a socket connection has been set by SD.

received, a Stop Offer was received or the TTL has expired.

<span id="page-31-0"></span>**[SWS\_Sd\_00736]**

<span id="page-31-1"></span>**[SWS\_Sd\_00737]**

<span id="page-31-2"></span>**[SWS\_Sd\_00738]**

ing conditions:

be done:

c

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

OF\_RETRY\_SUBSCRIPTION\_EXCEEDED".c

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

requested Eventgroup.

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

the following conditions are fulfilled:

Eventgroup.

LEASED".

<span id="page-31-3"></span>**[SWS\_Sd\_00739]**

c

dIf SdSubscribeEventgroupRetryEnable is set to TRUE and SdSubscribeEventgroup RetryMax is set to a value greater than 0, every time a Consumed Eventgroup transit to the state SD\_CONSUMED\_EVENTGROUP\_REQUESTED, the following actions shall

• the corresponding client service subscription retry delay timer shall be started and set to SdSubscribeEventgroupRetryDelay, if the timer is not already running

dIf the client service subscription retry delay timer elapsed and the counts of retries of subscription (SdSubscribeEventgroupRetryMax) did not exceed for a configured Eventgroup, client service subscription retry delay timer shall be re-intialized and the subscription for the Eventgroup shall be re-triggered by sending a combination of StopSubscribeEventgroup/SubscribeEventgroup, and the retry counter shall be incremented. If the counts of retries of subscription (SdSubscribeEventgroupRetryMax) exceeds, the ServiceDiscovery module shall raise the runtime error "SD\_E\_COUNT\_

dThe retry of a subscription for a requested Eventgroup shall be stopped for the follow-

• If a SubscribeEventGroupAck or SubscribeEventGroupNack was received for the

• If the count of retries exceeds SdEventgroupSubscribeRetryMax of the requested

• If the requested Eventgroup is set to "SD\_CONSUMED\_EVENTGROUP\_RE-

dIf SdSubscribeEventgroupRetryEnable is set to TRUE and SubscribeEventgroup RetryMax is set to 0xFF, the retries of subscription shall continue as long as all of

32 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• the Eventgroup subscription retry counter shall be initialized with 1

• the corresponding Eventgroup is set to "SD\_CONSUMED\_EVENTGROUP\_RE-

• no SubscribeEventGroupAck or no SubscribeEventGroupNack was received

dThe client service subscription retry delay timer shall be cancelled, if the retry is fin-

When the client does not receive initial events before the next OfferService is received, it should stop requesting the eventgroup, i.e. trigger StopSubscribeEventgroup, and resume requesting the eventgroup, i.e. trigger SubscribeEventgroup when the next

This procedure can be triggered on application level and corresponds functionally to a StopSubscribeEventgroup/SubscribeEventgroup combination after a loss of a SubscribeEventgroupAck. This might imply notifying the SD-Module about reception of the

If the procedures, described in the previous to paragraphs cannot be implemented by the application, the retry-mechanism should be out-sourced to the BswM in a rule that initiates re-sending of Initial Events via triggering a StopSubscribeEventgroup/- SubscribeEventgroup SD message upon detecting that a security association is established, to increase at least the robustness for a security association based communa-

Since the set-up of an security association is asynchronous, the BswM rule (BswM-ModeRequestSource/BswMTimer) should thereby delay sending StopSubscribeEventgroup/SubscribeEventgroup by an appropriate time that allows both peers to finish es-

If the Subscribe Eventgroup Ack entry does not arrive before the next Subscribe Eventgroup entry is sent (see [PRS\_SOMEIPSD\_00463]) or if the client does not receive initial events before the next OfferService is received, this should not lead to reestablishing security association connections, if the current connection is being set-up

For events that are transported using a security association the client has to make sure that the security association is established and that it is ready to receive messages before sending the SubscribeEventgroup entry (see [\[SWS\\_Sd\\_00761\]](#page-77-2)). The server, on the other hand, has to make sure that the security association is established and that it is able to send messages before sending the SubscribeEventgroupAck entry

33 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

ished for all Eventgroups of a ClientService according to [\[SWS\\_Sd\\_00738\]](#page-31-2).c

Initial Event of each and every Field, or other appropriate means.

QUESTED"

<span id="page-32-0"></span>**[SWS\_Sd\_00740]**

OfferService is received.

tablishing the security association.

or is already set-up.

(see [\[SWS\\_Sd\\_00760\]](#page-62-2)).

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

c

tion.

<span id="page-33-2"></span>**[SWS\_Sd\_00759]**

<span id="page-33-0"></span>**7.3 Message format**

[PRS\_SOMEIP\_00369].

<span id="page-33-1"></span>**7.3.1 Request ID**

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

dIf a SubscribeEventgroup entry is received, for which a security association is required, and the security association not yet established, this entry shall be answered

Most of the requirements are handled in the PRS [5.1.2 SomeIp SD message format]

<span id="page-33-3"></span>**Figure 7.2: - Overview of the Service Discovery message format**

**Note:** All Service Discovery messages are in Network Byte Order (i.e. Big Endian Byte Order), see [PRS\_SOMEIPSD\_00853]. This is ensured for SOME/IP header fields by [PRS\_SOMEIP\_00368] and needs to be configured for SOMEIP Payload according to

This chapter describes the requirements related to the Request ID field. The Request ID is made up of Client ID and Session ID. While the Client ID is not used for Service Discovery, the Session ID is used to detect the reboot or restart of other Service Dis-

34 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

with a SubscribeEventgroupNack entry (see [\[SWS\\_Sd\\_00760\]](#page-62-2)).c

and only the Classic Plattform related is defined in this chapter.

covery instances in the vehicle in order to repair the local state of the Service Discovery

dAfter initialization of the Service Discovery Module, the Session ID for messages sent

**Note to** [\[SWS\\_Sd\\_00034\]](#page-34-5): This means that the first SD message sent out has Session ID set to 0x0001. According to [PRS\_SOMEIPSD\_00160] the Service Discovery module has to handle the session ID per communication partner. Thus, the first SD message sent out to the multicast endpoint as well as the first SD message sent out to

The Protocol Version field is used to describe the current version of SOME/IP.

The Interface Version field is used to describe the current version of the SOME/IP

The Message Type field is used to differentiate the types of SOME/IP messages.

The Return Code is used to signal whether a request was successfully been processed. This is not applicable for SOME/IP-SD; therefore, the return code will be

With the Flags field the SOME/IP-SD header starts. It is used to signal global Service Discovery information, which includes currently the state of the last reboot as well as

35 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SOME/IP-SD uses only event messages; thus, it always uses the same type.

module.

<span id="page-34-5"></span>**[SWS\_Sd\_00034]**

*Upstream requirements:* [SRS\\_BSW\\_00416](#page-17-6)

any unicast endpoint has the Session ID set to 0x0001.

service; i.e. the current version of SOME/IP-SD itself.

by the local ECU shall be 0x0001.c

<span id="page-34-0"></span>**7.3.2 Protocol Version field**

<span id="page-34-1"></span>**7.3.3 Interface Version field**

<span id="page-34-2"></span>**7.3.4 Message Type field**

<span id="page-34-3"></span>**7.3.5 Return Code field**

statically set to 0x00.

<span id="page-34-4"></span>**7.3.6 Flags field**

the capability of receiving unicast messages.

**Reboot Detection**

<span id="page-35-0"></span>**[SWS\_Sd\_00448]**

shall be performed:

Furthermore

c

flag) set.

<span id="page-35-1"></span>**[SWS\_Sd\_00805] Implement reboot detection**

*Upstream requirements:* [SRS\\_Eth\\_00014,](#page-17-1) [SRS\\_Eth\\_00059](#page-18-3)

*Upstream requirements:* [SRS\\_Eth\\_00014,](#page-17-1) [SRS\\_Eth\\_00059](#page-18-3)

also [\[SWS\\_Sd\\_00367\]](#page-86-0) for further details). Furthermore

with parameter "abort" set to TRUE.

dThe service discovery shall implement the reboot detection according to [PRS\_- SOMEIPSD\_00254], [PRS\_SOMEIPSD\_00255], [PRS\_SOMEIPSD\_00256], [PRS\_- SOMEIPSD\_00631], [PRS\_SOMEIPSD\_00258], and [PRS\_SOMEIPSD\_00503].c

dIf a server or client detects a reboot by evaluating the Session ID and Reboot Flag of a received SOME/IP-SD message which was send by a communication partner, then the local state of the affected communication partner shall expire and the following actions

• In case a client detects a reboot of a server and the client uses a service of this server, the client shall handle the reboot as if a StopOffer entry was received (see

**–** This Offer entry shall be processed according to [\[SWS\\_Sd\\_00721\]](#page-83-0).

TCP connection again by calling SoAd\_OpenSoCon().

**Note:** A call of SoAd\_CloseSoCon() with parameter "abort" set to TRUE will terminate immediately the TcpIp connection by sending an TCP package with reset flag (RST

36 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[\[SWS\\_Sd\\_00343\]](#page-69-0) or [\[SWS\\_Sd\\_00344\]](#page-69-4).

**–** If SdClientServiceTcpRef is configured for this service, the active Client shall close the corresponding TCP connection by calling SoAd\_CloseSoCon()

**–** In case a server detects a reboot of a client and the client uses a service of this server, the server shall handle the reboot as if a StopSubscribeEventgroup entry was received (see also [\[SWS\\_Sd\\_00345\]](#page-70-2) for further details).

∗ If SdServerServiceTcpRef is configured for this service, the active Server shall close the corresponding TCP connection by calling SoAd\_ CloseSoCon() with parameter "abort" set to TRUE , and re-establish the

∗ Afterwards this message shall be processed according to

This Reserved field is not currently used and left empty for further enhancements of

When SOME/IP-SD find or offers Service Instances or handles subscriptions this is done by so called entries, which are transported in the entry array of the SOME/IP-SD

Two types of Entries exist: Type 1 Entries for Services and Type 2 Entries for Event-

For further details on the Entry Format Type 1 , see [\[6,](#page-12-8) PRS SOME/IP Service Discov-

**Figure 7.3: - Layout of Type 1 Entries (Entries for Services)**

dThe Service ID field of the Type 1 Entry format layout shall carry the Service ID of the service, statically configured using the parameter SdServerServiceID and SdClient ServiceID, depending on being a server or client entry. See also [[\[ECUC\\_SD\\_00009\]](#page-184-0)]

dThe Instance ID field of the Type 1 Entry format layout shall carry the Instance ID of the service, statically configured using the parameter SdServerServiceInstanceID and SdClientServiceInstanceID, depending on being a server or client entry. See also

37 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-36-0"></span>**7.3.7 Reserved field**

<span id="page-36-1"></span>**7.3.8 Entries Array**

groups.

<span id="page-36-3"></span>**[SWS\_Sd\_00173]**

<span id="page-36-4"></span>**[SWS\_Sd\_00175]**

and [[\[ECUC\\_SD\\_00020\]](#page-155-0)].c

the SOME/IP-SD protocol.

message (see [Figure](#page-33-3) [7.2\)](#page-33-3).

<span id="page-36-2"></span>**7.3.8.1 Entry Format Type 1**

ery Protocol] Chapter 4.1.2.3 Entry Format

The Type 1 Entries shall have the following layout:

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

[[\[ECUC\\_SD\\_00011\]](#page-185-0)] and [[\[ECUC\\_SD\\_00022\]](#page-155-1)].c

<span id="page-37-1"></span>**[SWS\_Sd\_00178]**

<span id="page-37-2"></span>**[SWS\_Sd\_00180]**

the server service.c

<span id="page-37-3"></span>**[SWS\_Sd\_00182]**

<span id="page-37-4"></span>**[SWS\_Sd\_00193]**

and [[\[ECUC\\_SD\\_00071\]](#page-156-1)].c

<span id="page-37-0"></span>**7.3.8.2 Entry Format Type 2**

ery Protocol] Chapter 4.1.2.3 Entry Format

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

The Type 2 Entries format shall be used for Eventgroups.

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

[[\[ECUC\\_SD\\_00037\]](#page-205-1)] and [[\[ECUC\\_SD\\_00075\]](#page-175-0)].

dThe Major Version field of the Type 1 Entry format layout shall carry the SdServer ServiceMajorVersion and SdClientServiceMajorVersion, depending on being a server

dThe TTL field of the Type 1 Entry format layout defines the lifetime of the entry for Servers in seconds configured using the parameter SdServerTimerTTL and SdClientTimerTTL, except for Stop-Entries, which have a TTL of 0. See also

**Note:** For Clients the TTL value is not used for Type 1 Entries and shall be ignored by

dThe Minor Version field of the Type 1 Entry format layout shall carry the SdServerServiceMinorVersion and SdClientServiceMinorVersion. See also [[\[ECUC\\_SD\\_00069\]](#page-186-1)]

For further details on the Entry Format Type 2 , see [\[6,](#page-12-8) PRS SOME/IP Service Discov-

**Figure 7.4: - Layout of Type 2 Entries (Entries for Eventgroups)**

dThe Service ID field of the Type 2 Entry format layout shall carry the Service ID of the eventgroups service, statically configured using the parameter SdServerSer-

38 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

or client entry. See also [[\[ECUC\\_SD\\_00068\]](#page-186-0)] and [[\[ECUC\\_SD\\_00070\]](#page-156-0)].c

viceID and SdClientServiceID, depending on being a server or client entry. See also

dThe Instance ID field of the Type 2 Entry format layout shall carry the Instance ID of the eventgroups service statically configured using the parameter SdServerService InstanceID and SdClientServiceInstanceID, depending on being a server or client entry.

dThe Major Version field of the Type 2 Entry format layout shall carry the SdServer ServiceMajorVersion and SdClientServiceMajorVersion, depending on being a server

dThe TTL field of the Type 2 Entry format layout defines the lifetime of the entry in seconds configured using the parameter SdServerTimerTTL and SdClientTimerTTL, except for Stop- or Nack-Entries, which use a TTL of 0. See also [[\[ECUC\\_SD\\_00037\]](#page-205-1)]

dThe Eventgroup ID field of the Type 2 Entry format layout shall carry the ID of an Eventgroup, configured using the parameter SdConsumedEventGroupID. See also

dType 2 Entries (Entries for Eventgroups) shall not use "any values" as Service ID (i.e. 0xFFFF), Instance ID (i.e. 0xFFFF), Eventgroup ID (i.e. 0xFFFF), and/or Major Version

The Option array is the last part of the Service Discovery Message (see [Figure](#page-33-3) [7.2\)](#page-33-3).

39 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

or client entry. See also [[\[ECUC\\_SD\\_00068\]](#page-186-0)] and [[\[ECUC\\_SD\\_00070\]](#page-156-0)].c

[[\[ECUC\\_SD\\_00009\]](#page-184-0)] and [[\[ECUC\\_SD\\_00020\]](#page-155-0)].c

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

See also [[\[ECUC\\_SD\\_00011\]](#page-185-0)] and [[\[ECUC\\_SD\\_00022\]](#page-155-1)].c

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

The options in the options array carry additional information.

<span id="page-38-1"></span>**[SWS\_Sd\_00195]**

<span id="page-38-2"></span>**[SWS\_Sd\_00198]**

<span id="page-38-3"></span>**[SWS\_Sd\_00200]**

<span id="page-38-4"></span>**[SWS\_Sd\_00204]**

[[\[ECUC\\_SD\\_00057\]](#page-167-0)].c

<span id="page-38-0"></span>**7.3.9 Options Array**

<span id="page-38-5"></span>**[SWS\_Sd\_00476]**

(i.e. 0xFF).c

and [[\[ECUC\\_SD\\_00075\]](#page-175-0)].c

For further details on theConfiguration Option, see [\[6,](#page-12-8) PRS SOME/IP Service Discov-

The Configuration Option transports additional attributes of entries in the Service Discovery messages. Between 0 and n configuration items can be transported using the Configuration Option. These configuration items can include for example the name of

**Figure 7.5: - Configuration Option**

dThe Configuration String shall be constructed as follows from the SdServerCapability Record and SdClientCapabilityRecord (Eventgroups of Services with ID 0xFFFE shall

• For every SdServerCapabilityRecordKey/ SdServerCapabilityRecordValue or Sd ClientServiceCapabilityRecordKey/ SdClientServiceCapabilityRecordValue pair:

**–** A config\_item\_string is constructed of the concatenation of key, "=", and

**–** The length of this config\_item\_string is written as uint8 to the configuration

• Append a 0x00 uint8 at the end. This means no further config\_item\_string fol-

40 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**–** The config\_item\_string is appended to the configuration string.

See also [PRS\_SOMEIPSD\_00276] and [PRS\_SOMEIPSD\_00278].c

ery Protocol] Chapter 4.1.2.4 Options Format

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

include the Services CapabilityRecord):

value.

string.

Example for Configuration Option:

lows.

<span id="page-39-0"></span>**7.3.9.1 Configuration Option**

the host or the Service.

<span id="page-39-1"></span>**[SWS\_Sd\_00292]**

**Figure 7.6: - Example for Configuration Option**

dSdServerCapabilityRecordValue and SdClientServiceCapabilityRecordValue are al-

dReceiving a config\_item\_string without an "=" sign shall be interpreted as key present

dMultiple config\_item\_string with the same key in a single configuration option shall be

dIf SdInstanceHostname exists, a key "hostname" with the value set to the string of this

This chapter describes the fields and values of the IPv4 Endpoint Option, which transports unicast IP Address, Layer 4 Protocols (e.g. UDP or TCP), and Port Number; thus,

When receiving a Service Discovery message offering a service and transporting an IPv4 Endpoint Option, ECUs receiving this message can dynamically configure the

41 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Socket Adaptor for using this service by updating a Socket Connection.

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

the information needed to communicate with a service.

configuration item shall be added to the Configuration Option.c

This means that after "=" the next length uint8 or "0" follows.c

<span id="page-40-1"></span>**[SWS\_Sd\_00461]**

lowed to be empty.

<span id="page-40-2"></span>**[SWS\_Sd\_00466]**

without value.c

supported.c

<span id="page-40-3"></span>**[SWS\_Sd\_00467]**

<span id="page-40-4"></span>**[SWS\_Sd\_00468]**

<span id="page-40-0"></span>**7.3.9.2 IPv4 Endpoint Option**

**Figure 7.7: - IPv4 Endpoint Option format**

*Upstream requirements:* [SRS\\_Eth\\_00014,](#page-17-1) [SRS\\_Eth\\_00022](#page-18-5)

LINE state for at the dedicated socket connection.

neither be sent secure ports nor received.c

<span id="page-41-0"></span>**7.3.9.3 IPv6 Endpoint Option**

Addresses.

<span id="page-41-2"></span>**[SWS\_Sd\_00756]**

dThe ports shall be used for the events and notification events as well.

• When using UDP the server uses the announced port as source port.

• With TCP the client shall check the status of the socket connection by calling SoAd\_GetSoConMode(). Calling this API has to provide SOAD\_SOCON\_ON-

In addition, if a secure port was selected, an security association needs to be established before sending the subscription. Otherwise events and notification events can

This chapter describes the fields and values of the IPv6 Endpoint Option, which is the same as the IPv4 Endpoint Option except that it transport IPv6 Addresses instead IPv4

**Figure 7.8: - IPv6 Endpoint Option format**

*Upstream requirements:* [SRS\\_Eth\\_00059,](#page-18-3) [SRS\\_Eth\\_00092,](#page-18-6) [SRS\\_Eth\\_00093](#page-18-7)

dThe ports shall be used for the events and notification events as well.

• When using UDP the server uses the announced port as source port.

42 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-41-1"></span>**[SWS\_Sd\_00755]**

• With TCP the client shall check the status of the socket connection by calling SoAd\_GetSoConMode(). Calling this API has to provide SOAD\_SOCON\_ON-

In addition, if a secure port was selected, an security association needs to be established before sending the subscription. Otherwise events and notification events can

The IPv4 Multicast option is either used by an SdServerService to announce its configured Eventhandler multicast endpoint or by a SdClientService to announce its con-

• If it is used as Eventhandler multicast endpoint, then an SdServerService announces the IPv4 multicast address, the transport layer protocol (ISO/OSI layer 4) and the port number, to where the multicast-events and multicast-notification-

• If it is used as Consumed Eventgroup multicast endpoint, then an SdClientService indicates the IPv4 multicast address, the transport layer protocol (ISO/OSI layer 4) and the port number, where the SdClient expects events to be received.

**Figure 7.9: - IPv4 Multicast Option format**

The IPv6 Multicast option is either used by an SdServerService to announce its configured Eventhandler multicast endpoint or by an SdClientService to announce its con-

• If it is used as Eventhandler multicast endpoint, then an SdServerService announces the IPv6 multicast address, the transport layer protocol (ISO/OSI layer 4) and the port number, to where the multicast-events and multicast-notification-

43 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

LINE state for at the dedicated socket connection.

neither be sent secure ports nor received.

figured Consumed Eventgroup multicast endpoint:

As transport layer protocol, only UDP is supported.

figured Consumed Eventgroup multicast endpoint:

<span id="page-42-0"></span>**7.3.9.4 IPv4 Multicast Option**

events are sent to.

<span id="page-42-1"></span>**7.3.9.5 IPv6 Multicast Option**

events are sent to.

c

• If it is used as Consumed Eventgroup multicast endpoint, then an SdClientService indicates the IPv6 multicast address, the transport layer protocol (ISO/OSI layer 4) and the port number, where the SdClient expects events to be received.

**Figure 7.10: - IPv6 Multicast Option format**

The IPv4 SD Endpoint Option transports the endpoint (i.e. IP-Address and Port) of the senders SD implementation. This is used to identify the SOME/IP-SD Instance in

**Figure 7.11: - IPv4 SD Endpoint Option**

[PRS\_SOMEIPSD\_00547], [PRS\_SOMEIPSD\_00650], [PRS\_SOMEIPSD\_00651], [PRS\_SOMEIPSD\_00548], [PRS\_SOMEIPSD\_00549], [PRS\_SOMEIPSD\_00550], [PRS\_SOMEIPSD\_00551], [PRS\_SOMEIPSD\_00552], [PRS\_SOMEIPSD\_00856],

Note: The sending of the SD Endpoint Options is currently out of scope of AUTOSAR.

44 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

cases in which the IP-Address and/or Port Number cannot be used.

<span id="page-43-1"></span>**[SWS\_Sd\_00799] IPv4 Service Discovery Endpoint Options**

*Upstream requirements:* [SRS\\_Eth\\_00014,](#page-17-1) [SRS\\_Eth\\_00022](#page-18-5)

[PRS\_SOMEIPSD\_00857], [PRS\_SOMEIPSD\_00854].

dThe SOME/IP-SD implementation shall support

c

As transport layer protocol, only UDP is supported.

<span id="page-43-0"></span>**7.3.9.6 IPv4 SD Endpoint Option**

<span id="page-44-0"></span>**7.3.9.7 IPv6 SD Endpoint Option**

The IPv6 SD Endpoint Option transports the endpoint (i.e. IP-Address and Port) of the senders SD implementation. This is used to identify the SOME/IP-SD Instance in

**Figure 7.12: - IPv6 SD Endpoint Option**

[PRS\_SOMEIPSD\_00554], [PRS\_SOMEIPSD\_00654], [PRS\_SOMEIPSD\_00555], [PRS\_SOMEIPSD\_00556], [PRS\_SOMEIPSD\_00557], [PRS\_SOMEIPSD\_00558], [PRS\_SOMEIPSD\_00559], [PRS\_SOMEIPSD\_00837], [PRS\_SOMEIPSD\_00859],

Note: The sending of the SD Endpoint Options is currently out of scope of AUTOSAR.

**Note:** Serveral entry types are used in combination with different option types:

corresponding Client Service refer to SdClientServiceMulticastRef

• Offer and StopOffer entries use an IPv4 or IPv6 Endpoint Option. The Endpoint Option content (IP address, port and L4-protocol) are indentified via SdSer-

• Subscribe and StopSubscribe entries use an IPv4 or IPv6 Endpoint Option, if the corresponding Client Service refer to SdClientServiceTcpRef or SdClientSer-

• Subscribe and StopSubscribe entries use an IPv4 or IPv6 Multicast Option, if the

45 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

cases in which the IP-Address and/or Port Number cannot be used.

<span id="page-44-2"></span>**[SWS\_Sd\_00800] IPv6 Service Discovery Endpoint Options**

dThe SOME/IP-SD implementation shall support

c

viceUdpRef

[PRS\_SOMEIPSD\_00860], [PRS\_SOMEIPSD\_00855].

*Upstream requirements:* [SRS\\_Eth\\_00059,](#page-18-3) [SRS\\_Eth\\_00092,](#page-18-6) [SRS\\_Eth\\_00093](#page-18-7)

<span id="page-44-1"></span>**7.3.9.8 Handling missing, redundant, and conflicting Options**

This section describes the error handling of received options.

verServiceTcpRef and SdServerServiceUdpRef

• SubscribeEventGroupAck entries use an IPv4 or IPv6 Multicast Option. The Endpoint Option content (multicast IP address and port) are identified via SdMulticas-

For further details on Handling missing, redundant, and conflicting Options, see [\[6,](#page-12-8)

dSubscribeEventgroup entries shall be answered with SubscribeEventgroupNack, if the SubscribeEventgroup entry reference two or more options that are in conflict or the

For Service Endpoints Options see SdClientServiceTcpRef and SdClientServiceUdp Ref. For Eventgroup Endpoint Options see SdEventActivationRef at SdEventHandler

dFor checking if endpoints are topological correct, the value of [\[ECUC\\_SD\\_00128\]](#page-152-0) shall be used in order to determine on how many leading bits shall be compared to check if an IP address is qualified as local. If not present, the value of the locally

This chapter describes how Entries can reference two runs of Options with zero to

**Note:** Entries support two option runs to allow referencing the same Options by different Entries. With a single option run, sharing Endpoint Options while having different

**Note:** [Figure](#page-46-0) [7.13](#page-46-0) shows an SD message example, which has an entry referencing

46 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

PRS SOME/IP Service Discovery Protocol] 4.1.4.6 Error Handling

See also [PRS\_SOMEIPSD\_00231] and [PRS\_SOMEIPSD\_00361].

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

Udp/SdEventHandlerTcp/SdEventHandlerMulticast.

<span id="page-45-0"></span>**7.3.9.9 Security considerations for Options**

configured netmask for the IP address shall be used.c

fifteen options each in order to reference additional information.

Configuration Options per Entry would not have work efficiently.

*Upstream requirements:* [SRS\\_Eth\\_00022](#page-18-5)

<span id="page-45-1"></span>**7.3.10 Entries referencing Options**

two options in the first run:

tEventSoConRef

<span id="page-45-3"></span>**[SWS\_Sd\_00663]**

<span id="page-45-2"></span>**[SWS\_Sd\_00720]**

**Note:**

option type is unknown.c

<span id="page-46-0"></span>**Figure 7.13: - Example with Entries referencing Options**

The following table shows which Option is allowed to be carried by different Entries (all

47 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

other combinations shall not be used):

<span id="page-47-0"></span>**7.4 Service Discovery Entry Types**

Type 0x00, 0x01, 0x02, and 0x03.

cation.

<span id="page-47-2"></span>**[SWS\_Sd\_00295]**

<span id="page-47-3"></span>**[SWS\_Sd\_00296]**

<span id="page-47-4"></span>**[SWS\_Sd\_00297]**

<span id="page-47-5"></span>**[SWS\_Sd\_00298]**

<span id="page-47-1"></span>**7.4.1 Entries for Services (common requirements)**

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

ServiceMajorVersion, and SdClientServiceMinorVersion.c

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

configuration is only kept for backward compatibility.c

OfferService and StopOfferService entries.c

ECUs shall distribute available Service Instances and Service Instances needed as well as the Eventgroups of these Service Instances. For this purpose, they exchange entries using Service Discovery messages. This chapter describes how these entries are encoded to offer and find services as well as find and subscribe Eventgroups.

These requirements are valid for all Entries concerning Services including Entries of

**Note:** Currently only Service Entries of type 0x00 and 0x01 are defined in this specifi-

dAn Instance ID of 0xFFFF shall mean any possible instances and are not allowed for

dFindService entries shall carry Service ID, Service Instance ID, Major Version, and Minor Version as configured in SdClientServiceID, SdClientServiceInstanceID, SdClient

dOfferService and StopOfferService shall carry Service ID, Service Instance ID, Major Version, Minor Version, and as configured in SdServerServiceID, SdServerService

**Note:**The TTL value for FindService shall be ignored by the server service, and the

48 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

InstanceID, SdServerServiceMajorVersion, and SdServerServiceMinorVersion.c

dFindService entries shall carry the TTL as configured in SdClientTimerTTL.

<span id="page-48-2"></span>**[SWS\_Sd\_00299]**

<span id="page-48-1"></span>**[SWS\_Sd\_00267]**

**Note:** see also chapter [7.3.9.6.](#page-43-0)

tocol] Chapter 4.1.2.5 Service Entries

<span id="page-48-0"></span>**7.4.2 FindService entry**

<span id="page-48-3"></span>**[SWS\_Sd\_00503]**

<span id="page-48-4"></span>**[SWS\_Sd\_00752]**

each other.

<span id="page-48-5"></span>**[SWS\_Sd\_10503]**

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

shall carry - i.e. reference - the options as configured.c

FindService entries allow finding Service Instances.

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

points shall be considered by the Service Discovery module:

services with this specific minor version shall only be returned.c

means that services with any minor version shall be returnedc

dOfferService entries shall carry the TTL as configured in SdServerTimerTTL.c

dAll entries concerning Services (FindService, OfferService and StopOfferService

For further details on FindService entry, see [\[6,](#page-12-8) PRS SOME/IP Service Discovery Pro-

dIf SdVersionDrivenFindBehavior is set to EXACT\_OR\_ANY\_MINOR\_VERSION, the Service Discovery shall use exact minor version for the FindService entry, which means

dIf SdVersionDrivenFindBehavior is set to EXACT\_OR\_ANY\_MINOR\_VERSION the Service Discovery shall use 0xFFFF FFFF (ANY) for the FindService entry, which

**Note to** [\[SWS\\_Sd\\_00503\]](#page-48-3) and [\[SWS\\_Sd\\_00752\]](#page-48-4): It is expected that the Minor Version on client side is configured to 0xFFFF FFFF in normal operation since the client should accept all different Minor Versions. Different Minor Versions shall be compatible to

dIf SdVersionDrivenFindBehavior is set to MINIMUM\_MINOR\_VERSION the following

49 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• the Minor Version shall be set to the minimum acceptable required minor version

• Service Discovery shall use 0xFFFF FFFF (ANY) for the FindService entry, which

**Note:** This described behavior of [\[SWS\\_Sd\\_10503\]](#page-48-5) is differend from [PRS\_-

**Note:** Handling of received services entries, where the SdVersionDrivenFindBehavior is set to MINIMUM\_MINOR\_VERSION is specified in requirement [\[SWS\\_Sd\\_04089\]](#page-58-3)

For further details on OfferService entry, see [\[6,](#page-12-8) PRS SOME/IP Service Discovery

dIf the Load Balancing Option is used, the Weight field shall be set to the configured

dIf the Load Balancing Option is used, the Priority field shall be set to the configured

50 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

means that services with any minor version shall will be returned

in the configuration

of chapter 7.5.3 Receiving Entries

*Upstream requirements:* [SRS\\_Eth\\_00053](#page-18-0)

Protocol] Chapter 4.1.2.5 Service Entries

dTTL shall be set according to the configuration.c

To offer Service Instances, the OfferService entry shall be used.

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

value of SdServerServiceLoadBalancingWeight.c

value of SdServerServiceLoadBalancingPriority.c

SOMEIPSD\_00825]

<span id="page-49-1"></span>**[SWS\_Sd\_00504]**

<span id="page-49-3"></span>**[SWS\_Sd\_00612]**

<span id="page-49-2"></span>**[SWS\_Sd\_00611]**

<span id="page-49-0"></span>**7.4.3 OfferService entry**

c

<span id="page-50-0"></span>**7.4.4 Building OfferService entries**

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00017,](#page-17-7) [SRS\\_Eth\\_00018](#page-17-8)

• Container SdServerService: SdServerServiceId

• Container SdServerTimer: SdServerTimerTTL

• Container SdInstance: SdInstanceHostname

number needed for the Endpoint Option.

number needed for the Endpoint Option.

same as in LocalAddr) .

same as in LocalAddr) .

bilityRecord and SdInstanceHostname).

5. Build OfferService Entry as described above.

configuration parameter SdServerServiceTcpRef

configuration parameter SdServerServiceUdpRef

1. Derive all static data from the configuration container. These are e.g:

• Container SdServerService: SdServerServiceInstanceId

• Container SdServerService: SdServerServiceMajorVersion

• Container SdServerService: SdServerServiceMinorVersion

2. If TCP is configured for this service (configuration item SdServerServiceTcpRef

• The generator derives a SoConID out of the SoConGroup referenced by the

• Call the Socket Adaptor's API SoAd\_GetLocalAddr() with the derived So ConID to get back the IP Address, Transport protocol (Layer 4), and the port

• Build the relevant Endpoint Option with L4-Protocol set to TCP (shall be

• The generator derives a SoConID out of the SoConGroup referenced by the

• Call the Socket Adaptor's API SoAd\_GetLocalAddr() with the derived So ConID to get back the IP Address, Transport protocol (Layer 4), and the port

• Build the relevant Endpoint Option with L4-Protocol set to TCP (shall be

4. Build Configuration Option if configured (see configuration item SdServerCapa-

51 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

3. If UDP is configured for this service (configuration item SdServerServiceUdpRef

dThis chapter describes how to derive all necessary data to assemble an OfferService

<span id="page-50-1"></span>**[SWS\_Sd\_00478]**

exists):

exists):

c

Message:

<span id="page-51-0"></span>**7.4.5 StopOfferService entry**

ification.

c

<span id="page-51-2"></span>**[SWS\_Sd\_00289]**

<span id="page-51-3"></span>**[SWS\_Sd\_00291]**

<span id="page-51-4"></span>**[SWS\_Sd\_00301]**

Protocol] Chapter 4.1.2.5 Service Entries.

Entries of Type 0x04, 0x05, 0x06, and 0x07.

Protocol] Chapter 4.1.3.1 Eventgroup Entry

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

**Note:** Eventgroup ID 0x0000 is reserved.

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

dEventgroups entries include:

<span id="page-51-1"></span>**7.4.6 Eventgroup Entries (Common requirements)**

• SubscribeEventgroup and StopSubscribeEventgroup

• SubscribeEventgroupAck and SubscribeEventgroupNack

To stop offering Service Instances, the StopOfferService entry shall be used.

For further details on StopOfferService entry, see [\[6,](#page-12-8) PRS SOME/IP Service Discovery

The following requirements are valid for all Entries concerning Eventgroups including

**Note:** Currently only Eventgroup Entry of Type 0x06 and 0x07 are defined in this spec-

For further details on Eventgroup Entries, see [\[6,](#page-12-8) PRS SOME/IP Service Discovery

dEventgroup entries shall set the Eventgroup ID to the ID of the Eventgroup (configuration parameters SdConsumedEventGroupId and SdEventHandlerEventGroupId).c

dSubscribeEventgroup, and StopSubscribeEventgroup entries shall set the Service IDs, Service Instance IDs, and Eventgroup IDs based on the configuration (configu-

52 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

ration parameters SdClientServiceId and SdClientServiceInstanceId).c

<span id="page-52-1"></span>**[SWS\_Sd\_00304]**

it acknowledges.c

<span id="page-52-2"></span>**[SWS\_Sd\_00307]**

<span id="page-52-3"></span>**[SWS\_Sd\_00693]**

<span id="page-52-4"></span>**[SWS\_Sd\_00757]**

**Note:**

c

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

<span id="page-52-0"></span>**7.4.7 SubscribeEventgroup entry**

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

tion is not established (see [\[SWS\\_Sd\\_00761\]](#page-77-2)).

dEventgroup entries shall carry the options as configured.c

Discovery Protocol] Chapter 4.1.3.1 Eventgroup Entry

Counter can be determined by the implementation.c

by the Server to the Subscribe Eventgroup Ack and Nack entries.

To subscribe to Eventgroups, the SubscribeEventgroup entry shall be used.

For further details on SubscribeEventgroup Entries, see [\[6,](#page-12-8) PRS SOME/IP Service

dThe Counter field in the Type 2 Entry format is used to differentiate different Subscribe Eventgroups to otherwise identical Eventgroups (i.e. same Service ID, same Instance ID, same Eventgroup ID, and same Major Version). The Counter field shall be reflected

If identical Consumed Eventgroups are configured with different Endpoints, then the SD shall use the Counter to differentiate the different Subscriptions. The value of the

A width of 4 bits limits this to 16 different Subscriptions to the same Eventgroup.

dIn case network security protocols are in use clients shall be holding back their SubscribeEventgroup, as long as the security association that enables secure communica-

53 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

dSubscribeEventgroup entries shall have the TTL field set to the configured value (configuration parameter SdClientTimerTTL of SdConsumedEventGroup) and the SubscribeEventgroupAck entry shall use the TTL value of the SubscribeEventgroup entry

<span id="page-53-0"></span>**7.4.8 StopSubscribeEventgroup entry**

<span id="page-53-1"></span>**7.4.9 SubscribeEventgroupAck entry**

<span id="page-53-2"></span>**7.4.10 SubscribeEventgroupNack entry**

Discovery Protocol] Chapter 4.1.3.1 Eventgroup Entry

Discovery Protocol] Chapter 4.1.3.1 Eventgroup Entry

vice Discovery Protocol] Chapter 4.1.3.1 Eventgroup Entry

*Upstream requirements:* [SRS\\_Eth\\_00004,](#page-17-3) [SRS\\_Eth\\_00078,](#page-18-4) [SRS\\_Eth\\_00162](#page-20-0)

used.

try it stops.

<span id="page-53-3"></span>**[SWS\_Sd\_00698]**

<span id="page-53-4"></span>**[SWS\_Sd\_00758]**

like different IP or Port number.c

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

protocol, if not yet started (see [\[SWS\\_Sd\\_00465\]](#page-85-0)).c

To stop subscribing to an Eventgroup, the StopSubscribeEventgroup entry shall be

For further details on StopSubscribeEventgroup Entries, see [\[6,](#page-12-8) PRS SOME/IP Service

To acknowledge a SubscribeEventgroup entry, the SubscribeEventgroupAck entry shall be used and shall be used with the values as in the SubscribeEventgroup en-

For further details on SubscribeEventgroupAck Entries, see [\[6,](#page-12-8) PRS SOME/IP Service

For further details on SubscribeEventgroupNack Entries, see [\[6,](#page-12-8) PRS SOME/IP Ser-

dIf a SubscribeEventgroup entry referencing two conflicting Endpoint Options (UDP or TCP) is received then a SubscribeEventgroupNack shall be generated. Endpoint options are considered conflicting if they are of the same type but hold different values,

dWhen the client receives a SubscribeEventgroupNack as response to a SubscribeEventgroup for which a security association is required, the client shall check the state of the security protocol (see [\[SWS\\_Sd\\_00761\]](#page-77-2)) and shall restart the security

54 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-54-0"></span>**7.4.11 Building SubscribeEventgroup entries**

*Upstream requirements:* [SRS\\_Eth\\_00076,](#page-18-8) [SRS\\_Eth\\_00162](#page-20-0)

dThis requirement describes how to derive all necessary data to assemble a Subscribe

• Container SdConsumedEventGroupTimerRef - SdClientTimer: SdClient

• Find the relevant SocketConnection based on the SdClientServiceTcpRef (finding SoConGroup) and the Endpoint Option of the OfferService entry

• Call the Socket Adaptor's API SoAd\_GetLocalAddr() with the derived So ConID to get back the IP Address, Transport protocol (Layer 4), and the port

• Build the relevant Endpoint Option with L4-Protocol set to TCP (shall be

• Find the relevant SocketConnection based on the SdClientServiceUdpRef (finding SoConGroup) and the Endpoint Option of the OfferService entry

• Call the Socket Adaptor's API SoAd\_GetLocalAddr() with the derived SoCon ID to get back the unicast IP Address, Transport protocol (Layer 4), and the

• Build the relevant Endpoint Option with L4-Protocol set to UDP (shall be

4. If UDP is configured for this service and used as Consumed Eventgroup multicast

55 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

endpoint (configuration item SdClientServiceMulticastRef exists):

3. If UDP is configured for this service and used as Consumed Eventgroup unicast

2. If TCP is configured for this service (configuration item SdClientServiceTcpRef

1. Derive all static data from the configuration container. These are e.g:

• Container SdClientService: SdClientServiceInstanceId

• Container SdClientService: SdClientServiceMajorVersion

• Container SdClientService: SdClientServiceMinorVersion

• Container SdClientService: SdClientServiceId

• Container SdInstance: SdInstanceHostname

number needed for the Endpoint Option.

endpoint (configuration item SdClientServiceUdpRef exists):

port number needed for the Endpoint Option.

<span id="page-54-1"></span>**[SWS\_Sd\_00701]**

Eventgroup Message:

TimerTTL

(finding SoCon within).

same as in LocalAddr).

(finding SoCon within).

same as in LocalAddr).

exists):

• Find the relevant SocketConnection based on the SdClientServiceMulticastRef (finding SoConGroup) and the Endpoint Option of the OfferService en-

• Call the Socket Adaptor's API SoAd\_GetLocalAddr() with the derived So-ConID to get back the multicast IP Address, Transport protocol (Layer 4),

• Build the relevant Multicast Option with L4-Protocol set to UDP (shall be

5. Build Configuration Option if configured (see configuration item SdClientCapabil-

This chapter describes how messages are transmitted and received using the Socket

dThe Service Discovery module sends Service Discovery messages (Offer, StopOffer, Find,.. ) using the SoAd\_IfTransmit() API carrying the referenced TxPdu (see configu-

dThe Service Discovery module receives Service Discovery messages via the API Sd\_ SoAdIfRxIndication() and the configuration items SdInstanceUnicastRxPdu and SdInstanceMulticastRxPdu. The received remote address must be saved in the call context

dWhen receiving Service Discovery messages the values of all reserved fields shall be

56 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00004,](#page-17-3) [SRS\\_Eth\\_00001](#page-17-4)

and the port number needed for the Multicast Option.

try (finding SoCon within).

same as in LocalAddr).

c

Adaptor module.

<span id="page-55-2"></span>**[SWS\_Sd\_00039]**

<span id="page-55-1"></span>**[SWS\_Sd\_00040]**

<span id="page-55-3"></span>**[SWS\_Sd\_00479]**

ignored.c

of the Sd\_RxIndication.c

ityRecord and SdInstanceHostname).

<span id="page-55-0"></span>**7.5 Sending and Receiving of Messages**

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

ration parameter SdInstanceTxPdu).c

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

6. Build SubscribeEventgroup Entry as described above.

<span id="page-56-3"></span>**[SWS\_Sd\_00708]**

array).

<span id="page-56-1"></span>**[SWS\_Sd\_00480]**

Discovery messages:

Chapter 9.c

<span id="page-56-2"></span>**[SWS\_Sd\_00651]**

**Note:**

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

• Check that entries reference existing options.

*Upstream requirements:* [SRS\\_Eth\\_00001,](#page-17-4) [SRS\\_Eth\\_00002](#page-17-9)

2. In case the message shall be sent via unicast:

3. In case the message shall be sent via multicast:

*Upstream requirements:* [SRS\\_Eth\\_00001,](#page-17-4) [SRS\\_Eth\\_00002](#page-17-9)

1. Precondition: Service Discovery message is assembled

- Call the Socket Adaptor's API SoAd\_SetRemoteAddr

4. Call SoAd\_IfTransmit() to send the message on the bus

- Call the API SoAd\_SetRemoteAddr to set the destination

E\_MALFORMED\_MSG shall be reported.c

<span id="page-56-0"></span>**7.5.1 Sequence for message transmission**

dEvery time the Service Discovery module receives a SOME/IP-SD message, the con-

In case a malformed message has been received, the extended production error SD\_

dThis chapter describes the interaction with the Socket Adaptor module to send Service

Please also refer to the sequence "CLIENT/SERVER: TransmitSdMessage" shown in

This can be achieved for example by checking the status of all Service Instances and Eventgroups cyclically and afterwards assembling the Service Discovery Messages.

dThe amount of separate Service Discovery messages shall be reduced, i.e.: Combine as much information as possible into one Service Discovery message before calling the Socket Adaptor's transmit API. This means that when a entry is sent after waiting the

57 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• Validating that the SOME/IP-SD message is long enough to fit the entries and options arrays (total length = 12 + length of entries array + length of options

sistency of this message has to be checked. This includes but is not limited to:

appropriate delay (i.e. based on Request-Response-Delay) all other entries for this communication partner may be packed into the Service Discovery message as well.c

dThis chapter describes the interaction with the Socket Adaptor on how Service Dis-

1. When the SocketAdaptor receives a Service Discovery message, the API Sd\_Rx

2. Using the indicated RxPduId, the associated SoConId for this SD Instance has to

5. Reset the SoCon back to Wildcard using SoAd\_ReleaseRemoteAddr()

Please also refer to the sequence "CLIENT/SERVER: Sd\_RxIndication" shown in

For deriving the SoConId, the SoAdSocketRoute corresponding to this RxPduId should refer either to a SoAdSocketConnection or to a SoAdSocketConnectionGroup contain-

dIf the entries of a single Service Discovery Message would lead to closing and opening the same Socket Connection in the Socket Adaptor, the Service Discovery shall not

**Note:** Closing and opening Socket Connections (especially with TCP), conflicts with

58 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

the behavior of the Service Discovery and leads to suboptimal reaction times.

6. The entries shall be processed exactly in the order they arrived.

<span id="page-57-0"></span>**7.5.2 Sequence for message reception**

*Upstream requirements:* [SRS\\_Eth\\_00058,](#page-18-9) [SRS\\_Eth\\_00004](#page-17-3)

3. Call API SoAd\_GetRemoteAddr() with this SoConId.

4. Store address and message for further processing.

<span id="page-57-1"></span>**[SWS\_Sd\_00482]**

covery messages are received:

Indication() is called.

ing a single SoAdSocketConnection.

*Upstream requirements:* [SRS\\_Eth\\_00004](#page-17-3)

close the Socket Connection first.c

be determined.

Chapter 9.c

<span id="page-57-2"></span>**[SWS\_Sd\_00696]**

**Note:**

When receiving entries the relevant Service Instance or Eventgroups have to be iden-

dIf SdClientServiceMinorVersion is set to 0xFFFFFFFF and SdVersionDrivenFindBehavior is set to EXACT\_OR\_ANY\_MINOR\_VERSION, the Minor Version in a received OfferService or StopOfferService entry is not checked for identifying Service Instances

dIf SdClientServiceMinorVersion is set to any value except 0xFFFFFFFF and SdVersionDrivenFindBehavior is set to EXACT\_OR\_ANY\_MINOR\_VERSION, the Minor Version in a received OfferService or StopOfferService shall be checked for identifying Service Instances and its associated Eventgroups. The Service Discovery module shall process a OfferService or StopOfferService where the minor version of the received entry match exact the configured minor version of the corresponding SdClient

We call each configured service instance fulfilling the SWS items [\[SWS\\_Sd\\_00488\]](#page-58-1)

dIf SdVersionDrivenFindBehavior is set to MINIMUM\_MINOR\_VERSION, the Minor

identifying Service Instances and its associated Eventgroups. The Service Discovery

module shall process a OfferServices or StopOfferServices where the minor version

**Note:** This described behavior of [\[SWS\\_Sd\\_04089\]](#page-58-3) is differend from [PRS\_-

59 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

of the received entry are equal or greater than the configured minor version of the

Version in a received OfferService or StopOfferService shall be checked for

<span id="page-58-0"></span>**7.5.3 Receiving Entries**

<span id="page-58-1"></span>**[SWS\_Sd\_00488]**

<span id="page-58-2"></span>**[SWS\_Sd\_00489]**

Service.c

<span id="page-58-3"></span>**[SWS\_Sd\_04089]**

corresponding SdClientService.c

SOMEIPSD\_00825]

**Note:**

tified, which is explained in this section.

and its associated Eventgroups.c

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

and [\[SWS\\_Sd\\_00489\]](#page-58-2) a service instance match candidate.

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

<span id="page-59-4"></span>**[SWS\_Sd\_07016]**

<span id="page-59-3"></span>**[SWS\_Sd\_01503]**

<span id="page-59-0"></span>**[SWS\_Sd\_00716]**

<span id="page-59-1"></span>**[SWS\_Sd\_00717]**

<span id="page-59-2"></span>**[SWS\_Sd\_00718]**

scribeEventgroupNack entry).c

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

cluding the configured capability records.c

shall be invoked by the SD implementation.c

dIf a service match candidate is detected for a ClientService where

SdVersionDrivenFindBehavior is set to MINIMUM\_MINOR\_VERSION and the

ClientService has already triggered a subsription to another ServerService, the

Service Discovery module shall silently discard this service match candidate.c

blocklist of the corresponding SdClientService (see SdBlocklistedVersions).c

dThe Service Discovery module shall ignore all received service entries of a Client Service, where the minor version of the received entry is specified within a version

dIf either the received Type 1 SD entry references a configuration option or a service match candidate has capability records configured (i.e., SdServerCapabilityRecord in case of a received FindService entry or SdClientCapabilityRecord in case of a Offer Service or a StopOfferService entry), the configured SdCapabilityRecordMatchCallout

dA received Type 2 SD entry with Service ID 0xFFFE (Non-SOMEIP) shall be matched accordingly to [\[SWS\\_Sd\\_00716\]](#page-59-0) with the capability records of the Service (SdServer CapabilityRecord in case of a received SubscribeEventgroup or StopSubscribeEventgroup entry or SdClientCapabilityRecord in case of SubscribeEventgroupAck or Sub-

dIf the invoked SdCapabilityRecordMatchCallout returns true, the respective service instance match candidate actually provides a match for the received SD message in-

60 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-60-3"></span>**[SWS\_Sd\_00719]**

this section.

c

c

<span id="page-60-1"></span>**[SWS\_Sd\_00491]**

configuration items:

<span id="page-60-2"></span>**[SWS\_Sd\_00492]**

• For ServerServices:

• For ConsumedEventgroups:

enced by the Service container:

• SdServerService

**cast address**

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

**–** SdServerTimerRequestResponseMinDelay

**–** SdServerTimerRequestResponseMaxDelay

**–** SdClientTimerRequestResponseMinDelay

**–** SdClientTimerRequestResponseMaxDelay

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

dIf the invoked SdCapabilityRecordMatchCallout returns false, the respective service instance match candidate actually does not provide a match for the received SD mes-

<span id="page-60-0"></span>**7.5.3.1 Answering behaviour, if receiving Service Discovery Entries via Multi-**

When receiving Service Discovery messages using multicast, these messages may be received by multiple ECUs at once and multiple ECUs may answer to such a message in parallel. This could lead to overload situations of the ECU which sent the Service Discovery messge via multicast, if all receiving ECUs answer in a similar point in time. In order to avoid a high workload on ECU which sent the Service Discovery message via multicast, the answers of the receiving ECUs could delay answer as described in

dAnswers to Entries received via multicast shall be delayed based on the appropriate

dThe configuration parameters for delaying OfferService entries as response to Find Service entries received by multicast shall be taken from the Timer containers refer-

61 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

sage due to the mismatch with respect to the configured capability records.c

<span id="page-61-1"></span>**[SWS\_Sd\_00493]**

<span id="page-61-2"></span>**[SWS\_Sd\_00494]**

<span id="page-61-4"></span>**[SWS\_Sd\_00724]**

<span id="page-61-5"></span>**[SWS\_Sd\_00725]**

<span id="page-61-3"></span>**[SWS\_Sd\_00495]**

c

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

MaxDelay are set to 0, no delay shall be introduced.c

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

MaxDelay are set to 0, no delay shall be introduced.c

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

influence other timers (e.g. for handling the Repetition Phase).c

fore answering to an Entry received via multicast.c

referenced by the Eventgroup containers:

• SdConsumedEventGroup

dThe configuration parameters for delaying SubscribeEventgroup entries as response to OfferService entries received by multicast shall be taken from the Timer containers

dThere shall be a random delay between the appropriate MinDelay and MaxDelay be-

dIf SdServerTimerRequestResponseMinDelay and SdServerTimerRequestResponse

If SdServerTimerRequestResponseMinDelay and SdServerTimerRequestResponse

dIf SdClientTimerRequestResponseMinDelay and SdClientTimerRequestResponse

If SdClientTimerRequestResponseMinDelay and SdClientTimerRequestResponse

dDelayed answering Entries received via multicast (as in [\[SWS\\_Sd\\_00494\]](#page-61-2)) shall no

<span id="page-61-0"></span>**7.6 Timings and repetitions for Server Service and Event Handlers**

Especially after starting multiple ECUs, the multicast messages of the Service Discovery come with the risk of overflowing ECUs with too many messages. Therefore, the

62 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Service Discovery can be configured with a suitable message sending behavior.

MaxDelay are set to the same value, this value shall be used as delay.

MaxDelay are set to the same value, this value shall be used as delay.

For every Server Service Instance different phases are defined as shown in [Figure](#page-62-3)

<span id="page-62-3"></span>**Figure 7.14: - Communication phases Server**

dWhen the Down Phase is entered (coming from states other than init), the API SoAd\_ CloseSoCon() shall be called for all Socket Connections associated with this Server

dIf a Sd server receives a SubscribeEventgroup entry and client end point is assigned to a socket connection, the server shall call SoAd\_IsConnectionReady() for this socket

• If the function returns TCPIP\_E\_OK, the server shall respond with Sub-

• For all other return values the server shall discard the entry and respond with

This chapter describes the behavior of the Service Discovery in regard of a Server

63 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[7.14:](#page-62-3)

• Down

• Available

<span id="page-62-1"></span>**[SWS\_Sd\_00605]**

Service Instance.c

<span id="page-62-2"></span>**[SWS\_Sd\_00760]**

c

**–** Initial Wait Phase

**–** Repetition Phase

*Upstream requirements:* [SRS\\_Eth\\_00151](#page-18-2)

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

connection and client endpoint:

scribeEventgroupAck.

SubscribeEventgroupNack.

<span id="page-62-0"></span>**7.6.1 Initial Wait Phase for Server Services**

Service Instance in the Initial Wait Phase.

**–** Main Phase

<span id="page-63-0"></span>**[SWS\_Sd\_00317]**

TxPdu.

<span id="page-63-3"></span>**[SWS\_Sd\_00330]**

<span id="page-63-2"></span>**[SWS\_Sd\_00318]**

<span id="page-63-4"></span>**[SWS\_Sd\_00320]**

tion [7.6.4.](#page-71-0)

d

<span id="page-63-1"></span>**[SWS\_Sd\_00321]**

TimerInitialOfferDelayMax.c

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00001](#page-17-4)

c

vice Instance shall be entered:

• Sd\_Init() has been called

the control path and data path simultaneously.

*Upstream requirements:* [SRS\\_Eth\\_00032,](#page-18-10) [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00001,](#page-17-4) [SRS\\_Eth\\_00161](#page-19-1)

ServerServiceSetState() or Sd\_ServiceGroupStart())

*Upstream requirements:* [SRS\\_Eth\\_00032,](#page-18-10) [SRS\\_Eth\\_00036,](#page-18-11) [SRS\\_Eth\\_00039](#page-18-12)

dIf the following conditions apply, the Initial Wait Phase for this configured Server Ser-

• SdServerService state was set to SD\_SERVER\_SERVICE\_AVAILABLE (via Sd\_

• Sd\_LocalIpAddrAssignmentChg() with state "TCPIP\_IPADDR\_STATE\_AS-SIGNED" has been called for the first IpAddrId associated with the SdInstance

**Note:** Service Discovery expects that the IP address of the data/control path to be always the same. This means that a call of Sd\_LocalIpAddrAssignmentChg() affects

dWhen the Initial Wait Phase is entered, the routing of the Server Service shall be

dWhen entering the Initial Wait Phase, a random timer shall be started, using a random value within the configured range of SdServerTimerInitialOfferDelayMin and SdServer

dIf a SubscribeEventgroup Entry or StopSubscribeEventgroup Entry are received within the Initial Wait Phase (or other phases) for an Event Handler of this Server

**Note to** [\[SWS\\_Sd\\_00320\]](#page-63-4): Please refer to the according sequence diagrams and sec-

64 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Service Instance, it shall only be processed within the Service Discovery.c

disabled.See SdServerServiceActivationRef of this Server Service Instance.c

When the calculated random timer based on the min and max values SdServer-TimerInitialOfferDelayMin and SdServerTimerInitialOfferDelayMax expires and SoAd\_ GetSoConMode() provides SOAD\_SOCON\_ONLINE or SOAD\_SOCON\_RECON-NECT state for at least one of the associated socket connection of this service ( con-

• If the SdServerTimerInitialOfferRepetitionsMax >0, enter the Repetition Phase

1. Init Wait Phase could be extended depends upon the out parameter of type SoAd\_

2. In some case SoAd may need more time to change the socket connection state from SOAD\_SOCON\_OFFLINE to SOAD\_SOCON\_RECONNECT or SOAD\_SOCON\_ON-LINE. E.G. Socket Connection will not change to SOAD\_SOCON\_RECONNECT or SOAD\_SOCON\_ONLINE only if InitWaitPhase of Service is configured as 0 or SoAd

dIf SdServerService is set to a state other than SD\_SERVER\_SERVICE\_AVAILABLE ( via Sd\_ServerServiceSetState() or Sd\_ServiceGroupStop() ) while being in Initial Wait

• Set all associated EventHandler to SD\_EVENT\_HANDLER\_RELEASED and report it to the BswM by calling the API BswM\_Sd\_EventHandlerCurrentState.

dIf Sd\_LocalIpAddrAssignmentChg() is called with a state other than "TCPIP\_ IPADDR\_STATE\_ASSIGNED" while being in Initial Wait Phase, this phase shall be

65 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• Cancle all relevant timers for service instance (see [\[SWS\\_Sd\\_00318\]](#page-63-2)).

• If the SdServerTimerInitialOfferRepetitionsMax =0, enter the Main Phase.

figured in SdServerServiceTcpRef or SdServerServiceUdpRef ) :

SoConModeType provided by SoAd\_GetSoConMode() API.

main function period is greater then Sd main function period.

• OfferService Entry shall be sent.

c

**Note:**

<span id="page-64-1"></span>**[SWS\_Sd\_00323]**

<span id="page-64-0"></span>**[SWS\_Sd\_00325]**

Phase:

c

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00022](#page-18-5)

left and the Down Phase shall be entered.c

• Enter the Down Phase.

<span id="page-65-1"></span>**[SWS\_Sd\_00606]**

reset to the random value.

<span id="page-65-2"></span>**[SWS\_Sd\_00329]**

<span id="page-65-4"></span>**[SWS\_Sd\_00336]**

Service messages.

<span id="page-65-3"></span>**[SWS\_Sd\_00331]**

tered.c

**Note:**

*Upstream requirements:* [SRS\\_Eth\\_00001](#page-17-4)

<span id="page-65-0"></span>**7.6.2 Repetition Phase for Server Services**

Service Instances in the Repetition Phase.

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

**Note:** Example config and resulting behavior:

SdServerTimerInitialOfferRepetitionsMax=3

SdServerTimerInitialOfferRepetitionBaseDelay=30

dWhen the Initial Wait Phase is entered, the API SoAd\_OpenSoCon() shall be called

**Note:** As soon as an IP address is assigned again and no SD\_SERVER\_SERVICE\_ DOWN was received, the Initial Wait Phase shall be reentered with the random timer

This chapter describes the timing behavior of the Service Discovery in regard of Server

dIf the Repetition Phase is entered, the Service Discovery shall wait SdServerTimer

dAfter the amount of cyclically sent OfferServices within the Repetition Phase equals the amount of SdServerTimerInitialOfferRepetitionsMax, the Main Phase shall be en-

Additionally sent OfferService messages which have been triggered by received Find Service messages shall have no influence on the counter value of the cyclically Offer

dIn the Repetition Phase up to SdServerTimerInitialOfferRepetitionsMax OfferService Entries shall be sent with doubling intervals (BaseDelay, first OfferService Entries, 2x BaseDelay, second OfferService Entries, 4x BaseDelay, third OfferService Entries).c

66 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

InitialOfferRepetitionBaseDelay and send an OfferService Entry.c

for all Socket Connections associated with this Server Service Instance.c

*[Initial Wait Phase starts]*

*[Initial Wait Phase ends]*

*[Repetition Phase starts]*

Wait 30ms (=30ms \* 20).

Wait 60ms (=30ms \* 21).

Wait 120ms (=30ms \* 22).

*[Repetition Phase ends]*

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

step(s) shall be performed in the following order:

the current running repetition timer.

<span id="page-66-0"></span>**[SWS\_Sd\_00333]**

Entry.

**Note to:** [\[SWS\\_Sd\\_00333\]](#page-66-0):

c

Send entry.

Send entry.

Send entry.

Send entry.

Wait Initial Wait Delay based on Configured Min and Max

**Note:** Currently this specification does not allow sending "FindService Entries" using

dIf the Service Discovery Module receives a "SubscribeEventgroup" entry, the following

• Send a SubscribeEventgroupAck / Nack entry using Unicast considering the appropriate delay without changing the current counter value and without influencing

• Call the BswM with the API BswM\_Sd\_EventHandlerCurrentState() with state SD\_EVENT\_HANDLER\_REQUESTED only if the state for this EventHandler

• Start the TTL timer according to the value received via the SubscribeEventgroup

• For more details on sending a SubscribeEventgroupAck / Nack entry using Uni-

67 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

changed (i.e. has not been SD\_EVENT\_HANDLER\_REQUESTED)

cast considering the appropriate delay, see Chapter [7.5.3\)](#page-58-0)

unicast. For compatibility reasons receiving such entries shall be supported.

<span id="page-67-2"></span>**[SWS\_Sd\_00334]**

• Update State

<span id="page-67-3"></span>**[SWS\_Sd\_00458]**

<span id="page-67-1"></span>**[SWS\_Sd\_00338]**

<span id="page-67-0"></span>**[SWS\_Sd\_00340]**

c

c

c

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

• Stop the TTL timer for this client

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

• Sent a StopOfferService.

*Upstream requirements:* [SRS\\_Eth\\_00022](#page-18-5)

Down Phase shall be entered.c

viceGroupStop() ) while being in Repetition Phase:

• Leave this phase and enter the Down Phase.

be performed in the following order:

lowing step(s) shall be performed in the following order:

dIf the Service Discovery Module receives a StopSubscribeEventgroup Entry, the fol-

• If this has been the last subscribed client, report "SD\_EVENT\_HANDLER\_RE-LEASED" to the BswM by calling the API BswM\_Sd\_EventHandlerCurrentState().

dIf the TTL of a received SubscribeEventgroup Entry expires, the following step shall

dIf a ServerService is set to a state other than SD\_SERVER\_SERVICE\_AVAILABLE (i.e. SD\_SERVER\_SERVICE\_DOWN ) (via Sd\_ServerServiceSetState() or Sd\_Ser-

• All associated EventHandler which state is not SD\_EVENT\_HANDLER\_RE-LEASED shall be changed to SD\_EVENT\_HANDLER\_RELEASED and indicated

to the BswM by calling the API BswM\_Sd\_EventHandlerCurrentState().

dIf Sd\_LocalIpAddrAssignmentChg()is called with a state other than "TCPIP\_IPADDR\_ STATE\_ASSIGNED" while being in Repetition Phase, this phase shall be left and the

68 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

and update the state within the Service Discovery Module

• If this has been the last subscribed client, report "SD\_EVENT\_HANDLER\_RE-LEASED" to the BswM by calling the API BswM\_Sd\_EventHandlerCurrentState()

<span id="page-68-1"></span>**[SWS\_Sd\_00732]**

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00004](#page-17-3)

the Service Discovery Module shall call:

• SoAd\_DisableSpecificRouting()

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

<span id="page-68-0"></span>**7.6.3 Main Phase for Server Services**

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

Service as long as the following conditions apply:

• SoAd\_ReleaseRemoteAddr()

• SoAd\_CloseSoCon()

• SoAd\_OpenSoCon()

<span id="page-68-2"></span>**[SWS\_Sd\_00341]**

vice Instance.c

<span id="page-68-3"></span>**[SWS\_Sd\_00342]**

c

dIf the Service Discovery Module is in Repetition Phase and a TCP-based socket connection has been lost (i.e. Socket connection is other than SOAD\_SOCON\_ONLINE),

• delete all internally stored subscriptions belonging to that connection.

dWhen the state SD\_SERVER\_SERVICE\_DOWN is set by Sd\_ServerServiceSet State() or Sd\_ServiceGroupStop() in Repetition Phase, the routing of this Server Service Instance shall be disabled. See SdServerServiceActivationRef of this Server Ser-

dThe Service Discovery Module shall stay in the Main Phase for the configured Server

a call of Sd\_ServerServiceSetState() or Sd\_ServiceGroupStart())

has been called with status TCPIP\_IPADDR\_STATE\_ASSIGNED)

• Server Service is in state "SD\_SERVER\_SERVICE\_AVAILABLE" ( indicated by

• IP address is assigned and can be used (i.e. Sd\_LocalIpAddrAssignmentChg

69 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

The Service Discovery Module shall stay in the Repetition Phase.c

<span id="page-69-1"></span>**[SWS\_Sd\_00449]**

<span id="page-69-2"></span>**[SWS\_Sd\_00450]**

the Main Phase.c

<span id="page-69-3"></span>**[SWS\_Sd\_00451]**

<span id="page-69-0"></span>**[SWS\_Sd\_00343]**

<span id="page-69-4"></span>**[SWS\_Sd\_00344]**

group".

be performed:

c

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

Phase for this Server Service Instance.c

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

sidering the appropriate delay, see Chapter [7.5.3\)](#page-58-0)

step(s) shall be performed in the following order:

BswM\_Sd\_EventHandlerCurrentState().

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

ServerTimerOfferCyclicDelay.c

dIf SdServerTimerOfferCyclicDelay is greater than 0, in the Main Phase an OfferService entry shall be sent cyclically with an interval defined by configuration item Sd

dThe first OfferService is sent SdServerTimerOfferCyclicDelay after the beginning of

dIf SdServerTimerOfferCyclicDelay is 0, no OfferService entries shall be sent in Main

dIf the Service Discovery Module receives a FindService Entry the following step shall

**Note:** Currently this specification does not allow sending "FindService Entries" using

**Note to** [\[SWS\\_Sd\\_00343\]](#page-69-0): For more details on sending an "OfferService Entry" con-

dIf the Service Discovery Module receives a "SubscribeEventgroup", the following

propriate delay without influencing the current running main phase timer.

• Send a SubscribeEventgroupAck / Nack entry using Unicast considering the ap-

• Report to the BswM SD\_EVENT\_HANDLER\_REQUESTED by calling the API

• Start the TTL timer according to the value received via the "SubscribeEvent-

70 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• Send an "OfferService Entry" considering the appropriate delay.

unicast. For compatibility reasons receiving such entries shall be supported.

**Note:** Currently this specification does not allow sending "SubscribeEventgroup Entries" using multicast. For compatibility reasons receiving such entries shall be sup-

**Note to** [\[SWS\\_Sd\\_00344\]](#page-69-4): For more details on sending a SubscribeEventgroupAck /

dIf the Service Discovery Module receives a "StopSubscribeEventgroup", the following

• If no other client is subscribed to this Eventgroup anymore, enter the State "SD\_ EVENT\_HANDLER\_RELEASED" and report it to the BswM by calling the API BswM\_Sd\_EventHandlerCurrentState () with state "SD\_EVENT\_HANDLER\_RE-

dIf the API LocalIpAddrAssignmentChg has been called with a state other than TCPIP\_

• The Service Discovery Module shall leave the Main Phase and enter the DOWN

• All EventHandler which are not in state SD\_EVENT\_HANDLER\_RELEASED shall be set to SD\_EVENT\_HANDLER\_RELEASED and be indicated to the Bsw

dIf a TCP-based socket connection has been lost (i.e. Socket connection is other than

71 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

M module by calling the API BswM\_Sd\_EventHandlerCurrentState

*Upstream requirements:* [SRS\\_Eth\\_00009,](#page-17-10) [SRS\\_Eth\\_00008](#page-17-11)

SOAD\_SOCON\_ONLINE), the Service Discovery Module shall call:

Nack entry using Unicast considering the appropriate delay, see Chapter [7.5.3\)](#page-58-0)

c

ported.

<span id="page-70-2"></span>**[SWS\_Sd\_00345]**

LEASED".

<span id="page-70-1"></span>**[SWS\_Sd\_00347]**

Phase

<span id="page-70-0"></span>**[SWS\_Sd\_00733]**

c

c

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00022](#page-18-5)

• SoAd\_ReleaseRemoteAddr()

• SoAd\_CloseSoCon()

• SoAd\_DisableSpecificRouting()

IPADDR\_STATE\_ASSIGNED,

step(s) shall be performed in the following order:

• Stop the TTL timer and remove it from the notification list

• delete all internally stored subscriptions belonging to that connection.

dIf a SdServerService is set to state "SD\_SERVER\_SERVICE\_DOWN" (indicated by a call of Sd\_ServerServiceSetState() or Sd\_ServiceGroupStop()) while the IP address is still assigned (i.e. Sd\_LocalIpAddrAssignmentChg has been called with state TCPIP\_

• all subscriptions of the eventgroup(s) of this service instance shall be deleted

dWhen the Main Phase is left, the routing of this Server Service Instance shall be

dWhen the TTL timer (contained in TTL field find or Subscribe entry) expires in state

enter the state SD\_EVENT\_HANDLER\_RELEASED and report it to the BswM by call-

This chapter describes the interaction between Service Discovery and Socket Adaptor (SoAd) in order to configure the TX path for sending out events (fan out). It has to be considered, that a SdClientService could either subscribe with an Consumed Eventgroup unicast endpoint (transferred within a Endpoint Option) or with a Consumed

72 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Eventgroup multicast endpoint (transferred within a Multicast Option).

disabled. See SdServerServiceActivationRef of this Server Service Instance.c

and SD\_EVENT\_HANDLER\_RELEASED and reported to BswM using the API

The Service Discovery Module shall stay in the Main Phase.c

IPADDR\_STATE\_ASSIGNED), the Service Discovery module shall

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00009](#page-17-10)

BswM\_Sd\_EventHandlerCurrentState

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

"SD\_EVENT\_HANDLER\_REQUESTED",

ing the BswM\_Sd\_EventHandlerCurrentState().c

• SoAd\_OpenSoCon()

• send a StopOfferService

• enter the DOWN Phase

<span id="page-71-1"></span>**[SWS\_Sd\_00348]**

<span id="page-71-2"></span>**[SWS\_Sd\_00349]**

<span id="page-71-3"></span>**[SWS\_Sd\_00403]**

<span id="page-71-0"></span>**7.6.4 Fan out control**

c

<span id="page-72-1"></span>**[SWS\_Sd\_00452]**

port) of the client.

<span id="page-72-0"></span>**[SWS\_Sd\_00453]**

following shall be done:

actions:

entry.

the Socket Connection.

Ref and the Socket Connection.

73 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

try

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

thandler multicast endpointc

dThe Service Discovery shall keep track of the subscribed clients per Event Handler and remove clients from the fan out, if the last SubscribeEventgroup entry was longer ago than the time specified in its TTL field of that SubscribeEventgroup entry.This shall be handled independently if the client subscribed with a Consumed Eventgroup unicast endpoint, Consumed Eventgroup multicast endpoint or if the Event Handler has set SdEventHandlerMulticastThreshold to 1 (Events are transmitted exclusively via Even-

**Note:** Service Discovery has to maintain the TTL time per subscribed Client Service Instance independent if the client subscribed with a Consumed Eventgroup unicast endpoint or Consumed Eventgroup multicast endpoint or if the affected SdServerService transmit its Events via the Evenhandler multicast endpoint according to the configuration of SdEventHandlerMulticastThreshold. In any case the Server Service Instance must know its subscribed clients with respect to the unicast remote address (IP and

dIf SdEventHandlerTCP is configured: For every SubscribeEventgroup entry of this Event Handler and the SubscribeEventgroup entry reference an Endpoint Option, the

• The relevant TCP Socket Connection of this client shall be identified using the Address/Port of Endpoint Option (TCP) referenced in the SubscribeEventgroup entry and the SdServerServiceTcpRef, or shall be set up, if not existed before.

**–** If the return mode is SOAD\_SOCON\_ONLINE, then perform the following

∗ Answer this SubscribeEventgroup by using SubscribeEventgroupAck

∗ If the client was not subscribed before receiving the aforementioned en-

· call SoAd\_EnableSpecificRouting with SdEventActivationRef and

· call SoAd\_IfSpecificRoutingGroupTransmit with SdEventTriggering

• The relevant Routing Groups shall be identified by SdEventHandlerTcp.

• Check state of incoming TCP connection using SoAd\_GetSoConMode:

*Upstream requirements:* [SRS\\_Eth\\_00162,](#page-20-0) [SRS\\_Eth\\_00077,](#page-18-13) [SRS\\_Eth\\_00078](#page-18-4)

**–** If the returned mode is other than SOAD\_SOCON\_ONLINE, then this shall be handled according to [\[SWS\\_Sd\\_00732\]](#page-68-1) or [\[SWS\\_Sd\\_00733\]](#page-70-0) (depending on current service state) and answer this SubscribeEventgroup by using

If SdEventHandlerUdp is configured: For every SubscribeEventgroup entry of this Eventhandler and if the SubscribeEventgroup entry references a Unicast Endpoint Op-

• If the relevant UDP Socket Connection of this client shall be identified using the Eventgroup unicast endpoint (Address/Port) of Endpoint Option (UDP) referenced in the SubscribeEventgroup entry and the SdServerServiceUdpRef, or

**–** If no Wildcard Socket Connection is left, SD\_E\_OUT\_OF\_RES shall be re-

**–** SoAd\_EnableSpecificRouting with SdEventActivationRef and the Socket Connection depending on current number of subscribed clients with different

**–** SoAd\_IfSpecificRoutingGroupTransmit with SdEventTriggeringRef and the

endpoint information and the SdEventHandlerMulticastThreshold.

dIf SdEventHandlerUdp is configured: For every SubscribeEventgroup entry of this Eventhandler and if the SubscribeEventgroup entry references a Multicast Option, the

• The relevant UDP Socket Connection of this client shall be identified using the Eventgroup multicast endpoint (Address/Port) of the Multicast Option referenced in the SubscribeEventgroup entry and the SdServerServiceUdpRef, or shall be

74 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• The relevant Routing Groups shall be identified by SdEventHandlerUdp.

set up (SoAd\_SetUniqueRemoteAddr()), if not existed before.

• The relevant Routing Groups shall be identified by SdEventHandlerUdp.

shall be set up (SoAd\_SetUniqueRemoteAddr()), if not existed before.

• Only if the client was not subscribed before receiving this entry:

SubscribeEventgroupNack.

*Upstream requirements:* [SRS\\_Eth\\_00162,](#page-20-0) [SRS\\_Eth\\_00018](#page-17-8)

c

d

c

<span id="page-73-1"></span>**[SWS\_Sd\_00753]**

following shall be done:

<span id="page-73-0"></span>**[SWS\_Sd\_00454]**

tion, the following shall be done:

ported.

Socket Connection.

*Upstream requirements:* [SRS\\_Eth\\_00162,](#page-20-0) [SRS\\_Eth\\_00018](#page-17-8)

**–** If no Wildcard Socket Connection is left, SD\_E\_OUT\_OF\_RES shall be re-

**–** Call SoAd\_EnableSpecificRouting with SdEventActivationRef and the corresponding Socket Connection. The corresponding Socket Connection shall be the configured Socket Connection referenced by SdMulticastEventSo-ConRef, if the number of subscribed clients with different endpoint information has reached SdEventHandlerMulticastThreshold. Otherwise the identi-

**–** SoAd\_IfSpecificRoutingGroupTransmit with SdEventTriggeringRef and the

• SdClientServices which subscribe with the same Consumed Eventgroup multicast endpoint, share the same SoAdSocketConnection on SdServerService side

• A SdServiceService could send the same event at the same time to a Consumed Eventgroup unicast endpoint or Consumed Eventgroup multicast endpoint. This is announced within the SubscriptionEventgroup entry which could reference either a IPv4/IPv6 Endpoint option (unicast endpoint) or via IPv4/IPv6 Multicast

• Transmission of initial Events (SdEventTriggeringRef is configured) in combinantion with a subscription using a Consumed Eventgroup multicast endpoint has to be used carefully. This has to be ensured by the network communication design. Rational: every subscription to the same Consumed Eventgroup multicast endpoint would trigger a transmission of an initial Event, which is received by all currently subscribed Clients. This could cause misbehavior for communication

for example which use sequence counters (e.g. E2E communication).

dEach Eventhandler shall qualify based on the configured SdEventHandlerMulticast-Threshold and the number of clients with different endpoint information (either received as Eventgroup unicast endpoint or as Eventgroup multicast endpoint), if the threshold has been reached to transmit the Events via the configured Evenhandler multicast end-

75 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• The following action shall be performed, if no other client has already subscribed

with the same Comsumed Eventgroup Multicast endpoint information:

fied Socket Connection (described in the previous point)

• Only if the client was not subscribed before receiving this entry:

ported.

Socket Connection.

option (multicast endpoint).

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

point (see SdMulticastEventSoConRef).c

<span id="page-74-0"></span>**[SWS\_Sd\_00754]**

c

**Note:**

<span id="page-75-0"></span>**[SWS\_Sd\_00455]**

ways disabled).

always disabled).

tion:

c

Example:

• Precondition

Threshold = 3

endpoint\_A

castThreshold,

• If SdEventHandlerMulticastThreshold > 1:

used for transmission.

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

dThe number of subscribed clients with different endpoint information shall be used to control when to enable/disable Consumed Eventgroup unicast or Consumed Eventgroup multicast connention, or when to enable/disable Evenhandler Multicast connec-

• If SdEventHandlerMulticastThreshold = 0: Setup a Consumed Eventgroup unicast connection or a Consumed Eventgroup multicast connection connection to every subscribed client (please note: Eventhandler Multicast connection is al-

• If SdEventHandlerMulticastThreshold = 1: Setup a Eventhandler Multicast connection if one or more clients are subscribed (please note: Consumed Eventgroup unicast connections and Consumed Eventgroup multicast connections are

**–** Setup a Consumed Evengroup unicast connection or a Consumed Eventgroup multicast connection for all subscribed clients if the number of subscribed clients with different endpoint information < SdEventHandlerMulti-

**–** else setup a Eventhandler Multicast connection and switch automatically based on the number of subscribed clients with different endpoint informa-

connection shall be used for transmission.

**–** All Clients subscribe to ServerService\_A.Eventgroup\_A

∗ If the number of subscribed clients with different endpoint information is larger or equal than the threshold, then the Eventhandler multicast

∗ If the number of subscribed clients with different endpoint information is smaller than the threshold, the individual Consumed Eventgroup unicast connections and Consumed Eventgroup multicast connections shall be

**–** Server\_Service\_A contain Eventgroup\_A with SdEventHandlerMulticast-

**–** Server\_Service\_A.Evengroup\_A has Multicast endpoint configured to EMc\_

76 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

tion by calling SoAd\_EnableSpecificRouting and SoAd\_DisableSpecificRouting:

• Example 1:

• Example 2:

**–** Result:

<span id="page-76-2"></span>**[SWS\_Sd\_00743]**

Client\_C

<span id="page-76-0"></span>**7.6.5 Sharing of SdServerTimer**

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

**Eventgroups**

**–** Result:

**–** Client\_A subscribe with unicast endpoint

same multicast endpoint

**–** Client A subscribe with unicast endpoint A

**–** Client B subscribe with unicast endpoint B

**–** Client C subscribe with multicast endpoint C

∗ SdEventHandlerMulticastThreshold has reached

dIf several ServerServices refer to the same SdServerTimer, they shall share a common timer (and therefore a common random offset), if they either refer to the same SdServiceGroup and do not refer to any other (additional) SdServiceGroup or, if Sd

<span id="page-76-1"></span>**7.7 Timings and repetitions for Client Service and Consumed**

The Service Discovery phases allow minimizing the number of Service Discovery mes-

77 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

ServerServiceAutoAvailable of all ServerServices are set to TRUE.c

sages sent while allowing for very fast synchronization upon ECU start.

This de-emphasis is realized by the following Phases:

**–** Client\_B and Client\_C subscribe with the same multicast endpoint

∗ Correspondings Events of ServerService\_A.Evengroup\_A transmitted to Client\_A via unicast endpoint and to Client\_B and Client\_C via the

∗ Corresponding Events of ServerService A.Eventgroup\_A are transmitted via Multicast endpoint EMc\_endpoint\_A to Client\_A, Client\_B,

∗ SdEventHandlerMulticastThreshold has NOT reached

• Down

• Requested

<span id="page-77-2"></span>**[SWS\_Sd\_00761]**

calling a method ).

<span id="page-77-1"></span>**[SWS\_Sd\_00462]**

c

**–** Initial Wait Phase

**–** Repetition Phase

*Upstream requirements:* [SRS\\_Eth\\_00162,](#page-20-0) [SRS\\_Eth\\_00014](#page-17-1)

• For all other values SD shall apply [\[SWS\\_Sd\\_00787\]](#page-99-1).

<span id="page-77-0"></span>**7.7.1 Down Phase for Client Services**

*Upstream requirements:* [SRS\\_BSW\\_00416](#page-17-6)

send FindService Entry entries.c

**Figure 7.15: - Communication phases Client**

dA client shall check the socket connection by calling SoAd\_IsConnectionReady() to ensure that the connection is ready for communication (i.e., ARP has finished, TCP connection established, security association established etc. before subscribing or

• If the function returns TCPIP\_E\_OK, then the connection is ready for communication, thus the client can send a SubscribeEventgroup entry or call methods.

• If the function returns TCPIP\_E\_PENDING, then SD shall repeat the call in next

Sd\_MainFunction() in accordance with the respective OfferService entry.

dAs long as a service is not requested by the BswM, the Service Discovery shall not

78 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**–** Main Phase

<span id="page-78-2"></span>**[SWS\_Sd\_00463]**

timer).

<span id="page-78-3"></span>**[SWS\_Sd\_00464]**

<span id="page-78-1"></span>**[SWS\_Sd\_00350]**

c

c

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

instance is considered Available.

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

dIf an OfferService Entry is received during Down Phase,

**–** The Initial Wait Phase shall be entered,

**–** The Main Phase shall be entered.

<span id="page-78-0"></span>**7.7.2 Initial Wait Phase for Client Services**

ClientServiceAutoRequired = TRUE)

Service Instance in the Initial Wait Phase.

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

vice Instance shall be entered:

• Sd\_Init() has been called.

• The Service Discovery shall store the state of this Service instance.

• A timer shall be set/reset to the TTL value of the received OfferService entry (TTL

• Until the TTL Timer expires or a StopOfferService entry is received, the Service

dIf a SdClientService is set to state SD\_CLIENT\_SERVICE\_REQUESTED (by call of Sd\_ClientServiceSetState() or Sd\_ServiceGroupStart()) while being in Down Phase:

• If no OfferService entry was received before or its TTL timer expired already:

∗ Further processing shall be done according to [\[SWS\\_Sd\\_00721\]](#page-83-0).

This chapter describes the behavior of the Service Discovery in regard of a Client

dIf the following conditions apply, the Initial Wait Phase for this configured Client Ser-

• SdClientService was set to state SD\_CLIENT\_SERVICE\_REQUESTED (indicated by a call of Sd\_ClientServiceSetState() or Sd\_ServiceGroupStart() or Sd

79 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• If an OfferService entry was received and its TTL timer did not expire yet:

• Sd\_LocalIpAddrAssignmentChg() with state "TCPIP\_IPADDR\_STATE\_AS-SIGNED" has been called for the first IpAddrId associated with the SdInstance

dThis Client Service Instance shall stay in the Initial Wait Phase for a time within the configured range of SdClientTimerInitialFindDelayMin and SdClientTimerInitialFindDelayMax unless an OfferService entry for this Client Service Instance is received or this

dIf an OfferService Entry for this Client Service Instance is received within the Initial

**–** Further processing shall be done according to [\[SWS\\_Sd\\_00721\]](#page-83-0).

dWhen the calculated random timer based on the parameters SdClientTimerInitial FindDelayMin and SdClientTimerInitialFindDelayMax expires (i.e. no OfferService has been received within this timespan), the following shall be done in the following order:

• If the SdClientTimerInitialFindRepetitionsMax>0, enter the Repetition Phase

dIf a SdClientService it set to state SD\_CLIENT\_SERVICE\_RELEASED (by call of Sd\_ ClientServiceSetState() or Sd\_ServiceGroupStop()) while being in Initial Wait Phase,

80 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

this phase shall be left and the Service shall enter Down Phase.c

• If the SdClientTimerInitialFindRepetitionsMax=0, enter the Main Phase

• The calculated random timer, which has been started when entering the Initial

TxPdu.

<span id="page-79-0"></span>**[SWS\_Sd\_00351]**

random timer expires.c

<span id="page-79-1"></span>**[SWS\_Sd\_00352]**

<span id="page-79-2"></span>**[SWS\_Sd\_00353]**

<span id="page-79-3"></span>**[SWS\_Sd\_00355]**

Wait Phase,

c

c

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

Wait Phase, shall be canceled.

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

• FindService Entry shall be sent.

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

• Leave the Initial Wait Phase and enter the Main Phase.

c

<span id="page-80-5"></span>**[SWS\_Sd\_00456]**

<span id="page-80-2"></span>**[SWS\_Sd\_00357]**

<span id="page-80-1"></span>**[SWS\_Sd\_00354]**

<span id="page-80-3"></span>**[SWS\_Sd\_00358]**

<span id="page-80-6"></span>**[SWS\_Sd\_00457]**

<span id="page-80-4"></span>**[SWS\_Sd\_00363]**

ple):

be entered.c

be entered.c

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00022](#page-18-5)

*Upstream requirements:* [SRS\\_Eth\\_00009](#page-17-10)

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

<span id="page-80-0"></span>**7.7.3 Repetition Phase for Client Services**

timer SdClientTimerInitialFindRepetitionsBaseDelayc

Repetition Phase, a FindOffer Message shall be sent.c

SdClientTimerInitialFindRepetitionBaseDelay=30

dIf for any reasons the Initial Wait Phase is left, the calculated random timer (of the

dIf Sd\_LocalIpAddrAssignmentChg() is called with a state other than "TCPIP\_ IPADDR\_STATE\_ASSIGNED" while being in Initial Wait Phase, the Down Phase shall

dIf the API Sd\_Init() is called while being in Initial Wait Phase, the Down Phase shall

dWhen the Repetition Phase is entered, the Service Discovery Module shall start the

dWhen the timer SdClientTimerInitialFindRepetitionsBaseDelay expires within the

dIn the Repetition Phase up to SdClientTimerInitialFindRepetitionsMax FindServer entries shall be sent with doubling intervals (BaseDelay, first FindService Entry, 2x Base

**Note:** Example config and resulting behavior (no OfferService received during exam-

81 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Delay, second FindService Entry, 4x BaseDelay, third FindService Entry,... ).c

Initial Wait Phase) for this Service Instance shall be stopped.c

SdClientTimerInitialFindRepetitionMax=3

Wait Initial Wait Delay based on Configured Min and Max

[Initial Wait Phase starts]

[Initial Wait Phase ends]

[Repetition Phase starts]

Wait 30ms (=30ms \* 20).

Wait 60ms (=30ms \* 21).

Wait 120ms (=30ms \* 22).

[Repetition Phase ends]

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

• Cancel the repetition timer.

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

• Cancel the repetition timer.

lowing step(s) shall be performed in the following order:

dIf the Service Discovery Module receives an OfferService Entry in the Repetition Phase while the current state SD\_CLIENT\_SERVICE\_REQUESTED is for this Client

Service Instance, the following step(s) shall be performed in the following order:

• Leave the Repetition Phase immediately and enter the Main Phase.

• Leave the Repetition Phase immediately and enter the Main Phase.

**–** Further processing shall be done according to [\[SWS\\_Sd\\_00721\]](#page-83-0).

dIf the Service Discovery Module receives an StopOfferService Entry while the current state SD\_CLIENT\_SERVICE\_REQUESTED is for this Client Service Instance, the fol-

82 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-81-0"></span>**[SWS\_Sd\_00365]**

<span id="page-81-1"></span>**[SWS\_Sd\_00751]**

Send entry.

Send entry.

Send entry.

Send entry.

c

c

<span id="page-82-3"></span>**[SWS\_Sd\_00369]**

<span id="page-82-4"></span>**[SWS\_Sd\_00371]**

<span id="page-82-1"></span>**[SWS\_Sd\_00373]**

<span id="page-82-2"></span>**[SWS\_Sd\_00730]**

<span id="page-82-5"></span>**[SWS\_Sd\_00375]**

conditions apply:

c

stances and EventGroups.c

be entered.c

Phase shall be entered.c

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00022](#page-18-5)

*Upstream requirements:* [SRS\\_Eth\\_00058](#page-18-9)

<span id="page-82-0"></span>**7.7.4 Main Phase for Client Services**

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

dAfter sending the maximum amount of repetitions (defined by SdClientTimerInitialFind RepetitionsMax) of FindService entries, the Repetition Phase shall be left and the Main

dIf SdClientService it set to state SD\_CLIENT\_SERVICE\_RELEASED (by call of Sd\_ ClientServiceSetState() or Sd\_ServiceGroupStop()) while being in Repetition Phase,

dIf Sd\_LocalIpAddrAssignmentChg() is called with a state other than "TCPIP\_ IPADDR\_STATE\_ASSIGNED" while being in Repetition Phase the Down Phase shall

dIf the TCP/IP connection has been lost (Socket connection is other than SOAD\_SO-CON\_ONLINE), the Service Discovery Module shall leave the Repetition Phase, enter the Initial Wait Phase, and stop the TTL timers of the associated Client Service In-

dThe Service Discovery Module shall stay in the Main Phase as long as the following

• Client Service was set to state "SD\_CLIENT\_SERVICE\_REQUESTED" (indicated by a call of Sd\_ClientServiceSetState() or Sd\_ServiceGroupStart())

• IP address assigned and can be used (i.e. Sd\_LocalIpAddrAssignmentChg has

83 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

been called with status TCPIP\_IPADDR\_STATE\_ASSIGNED).

this phase shall be left and the service instance shall enter Down Phase.c

<span id="page-83-0"></span>**[SWS\_Sd\_00721]**

following order:

ABLE:

c

*Upstream requirements:* [SRS\\_Eth\\_00076](#page-18-8)

[OUT\\_OF\\_RES](#page-178-0).

cording to [\[SWS\\_Sd\\_00761\]](#page-77-2).

apply [\[SWS\\_Sd\\_00798\]](#page-102-2).

<span id="page-83-1"></span>**[SWS\_Sd\_00806] Eventgroup Requested**

*Upstream requirements:* [SRS\\_Eth\\_00076](#page-18-8)

according to [\[SWS\\_Sd\\_00761\]](#page-77-2).

dIf the Service Discovery Module receives an OfferService Entry and [\[SWS\\_Sd\\_00375\]](#page-82-5) applies, then the following step(s) shall be performed in the

• Update the TTL timer of the service with the received value considering the ser-

• If the client service current state is indicated as SD\_CLIENT\_SERVICE\_DOWN:

**–** A UDP/TCP connection shall be opened with API SoAd\_OpenSoCon() if [SdClientServiceUdpRef](#page-160-0) / [SdClientServiceTcpRef](#page-159-0) is configured.

**–** SoAd\_SetUniqueRemoteAddr() shall be called with Address and Port of the Endpoint Option referenced in the Offer entry of this service to request a socket connection. If the call returns E\_NOT\_OK, SD shall report [SD\\_E\\_-](#page-178-0)

**–** The socket connection shall be checked to be ready for communication ac-

**–** Methods shall be enabled for this service by calling SoAd\_Enable-SpecificRouting() with [SdClientServiceActivationRef](#page-171-1) of Sd-

**–** BswM\_Sd\_ClientServiceCurrentState() shall be called with SD\_ CLIENT\_SERVICE\_AVAILABLE to indicate that the service is available.

**–** Check that the socket connection is matching the Address and Port of the Endpoint Option referenced in the OfferService entry. If it does not match,

**–** The socket connection shall be rechecked to be still ready for communication

**–** Event groups shall be resubscribed according to [\[SWS\\_Sd\\_00806\]](#page-83-1).

dUnder consideration of [\[SWS\\_Sd\\_00721\]](#page-83-0): For each Consumed Eventgroup which is either set to state SD\_CONSUMED\_EVENTGROUP\_REQUESTED or automatically requested on startup if [SdConsumedEventGroupAutoRequire](#page-166-0) is configured to true and the corresponding client service which is part of the received offer is in current

84 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**–** Event groups shall be subscribed according to [\[SWS\\_Sd\\_00806\]](#page-83-1).

• If the client service current state is indicated as SD\_CLIENT\_SERVICE\_AVAIL-

vice instance's lifetime defined in [PRS\_SOMEIPSD\_00356].

ConsumedMethods and the socket connection.

state SD\_CLIENT\_SERVICE\_AVAILABLE then the following shall be done in exactly

• StopSubscribeEventgroup entry shall be sent out, if the last SubscribeEventgroup entry was sent as reaction to an OfferService entry received via Multicast, it was never answered with a SubscribeEventgroupAck, and the current OfferService

• SD shall send out a SubscribeEventgroup entry. If SdSubscribeEventgroupRetry Enable is set to TRUE and if SdSubscribeEventgroupRetryMax is greater 0, the

Refer to [\[SWS\\_Sd\\_00702\]](#page-90-2), [\[SWS\\_Sd\\_00703\]](#page-90-0) and [\[SWS\\_Sd\\_00704\]](#page-90-1) for the enabling of routing groups. The transmission of a response to an Offer received via multicast shall be delayed with the configured delay. When the request response delay elapses before the associated Socket Connections are in state SOAD\_SOCON\_ONLINE, the StopSubscribeEventgroup and SubscribeEventgroup shall be delayed until the Socket Connections are online and shall not be considered as reaction to an OfferService entry received via Multicast. When the request response delay elapses while the Client Service is in state RELEASED, there shall be no response to this Offer entry. The amount of separate Service Discovery messages shall be reduced, i.e.: Combine as much information as possible into one Service Discovery message before calling the

dWhen the Client Service is reported as SD\_CLIENT\_SERVICE\_DOWN to the BswM

dIf a StopSubscribeEventgroup and SubscribeEventgroup for the same Eventgroup (i.e. same Service ID, Instance ID, Eventgroup ID, Counter, and Major Version) have to be sent out, these entries have to be directly after each other in the same SD message

85 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• the API SoAd\_DisableSpecificRouting() shall be called with SdClientServiceActivationRef (see SdConsumedMethods) and the relevant Socket Connections for

Eventgroup subscription retry counter shall be reset to 1.

this order:

c

**Note:**

entry was received via Multicast.

Socket Adaptor's transmit API.

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

this Client Service Instance.

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

by calling the API BswM\_Sd\_ClientServiceCurrentState()

<span id="page-84-0"></span>**[SWS\_Sd\_00722]**

<span id="page-84-1"></span>**[SWS\_Sd\_00695]**

(no entry between them).c

c

<span id="page-85-1"></span>**[SWS\_Sd\_00377]**

the following order:

ment().

kept.

reported.

reported.

datapath was set up successfully.

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

GroupID .

c

<span id="page-85-0"></span>**[SWS\_Sd\_00465]**

do the following:

EventGroupMulticastActivationRef.

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

dIf the Service Discovery Module receives a SubscribeEventgroupAck fitting a Consumed Eventgroup that is not yet available, the following steps shall be performed in

**–** The relevant Socket Connection Group shall be identified using SdConsumedEventGroupMulticastGroupRef with the local Address and Port of the Multicast Endpoint Option or set one up using SoAd\_RequestIpAddrAssign-

**–** If SdSetRemAddrOfClientRxMulticastSoCon is set to TRUE, the relevant Socket Connection of this service shall be identified using the Address and Port of the Endpoint Option referenced in the Offer entry of this service or

shall be set up (SoAd\_SetUniqueRemoteAddr()), if not existed before.

∗ If no Wildcard Socket Connection is left, SD\_E\_OUT\_OF\_RES shall be

∗ If no Wildcard Socket Connection is left, SD\_E\_OUT\_OF\_RES shall be

**–** The relevant Routing Group shall be identified by following SdConsumed

**–** Call SoAd\_EnableSpecificRouting() with the SocketID and the Routing

• Call BswM\_Sd\_ConsumedEventGroupCurrentState with SD\_CONSUMED\_

• Setup the TTL timer with the TTL of the SubscribeEventgroupAck entry if the

dIf a Service Discovery Message contains only a SubscribeEventgroupNack entry but no SubscribeEventgroupAck entry for the same Eventgroup, Service Discovery shall

• Report the DEM error SD\_E\_SUBSCR\_NACK\_RECV (see [\[ECUC\\_SD\\_00123\]](#page-179-1))

86 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

EVENTGROUP\_AVAILABLE if the datapath was set up successfully.

**–** If SdSetRemAddrOfClientRxMulticastSoCon is set to FALSE, a Wildcard Socket Connection of this service shall be used without updating the according remote Address, i.e. Wildcard of this Socket Connection shall be

• If the SubscribeEventgroupAck references a Multicast Endpointoption

• If SdClientServiceTcpRef is configured for this service, or if SoAd\_IsConnection-Ready() returned a different value than TCPIP\_E\_OK, determine the used SoCon and call the API SoAd\_CloseSoCon() with the SoConID and parameter abort set

• If SdClientServiceTcpRef is configured for this service, or if SoAd\_IsConnection-Ready() returned a different value than TCPIP\_E\_OK, determine the used So

dIf the Service Discovery Module receives a StopOfferService Entry, the following

• Stop the TTL timers of this Client Service Instance and all related Consumed

• Report this Client Service as DOWN if it was reported AVAILABLE before (call BswM\_Sd\_ClientServiceCurrentState with SD\_CLIENT\_SERVICE\_DOWN and

• Report all Consumed Eventgroups as DOWN that were reported AVAILABLE before (call BswM\_Sd\_ConsumedEventGroupCurrentState with SD\_CONSUMED\_

• If SdSubscribeEventgroupRetryEnable is set to TRUE and if SdSubscribeEventgroupRetryMax is greater 0, cancel the corresponding client service subscription retry delay timer and reset subscription retry counter of all corresponding Event-

• Close all Socket Connections associated with this Client Service Instance that

dIf a Consumed Eventgroup switches to the state SD\_CONSUMED\_EVENTGROUP\_ REQUESTED while the corresponding state of the requested Service Instance was already set to SD\_CLIENT\_SERVICE\_AVAILABLE (due to an already received Offer

87 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

EVENTGROUP\_DOWN and the Consumed Eventgroup's handle ID).

• Stay in Main Phase and do not send FindService entries.

Service) then a SubscribeEventgroup entry shall be sent out.c

Con and call the API SoAd\_OpenSoCon() with the SoConID.

to TRUE

<span id="page-86-0"></span>**[SWS\_Sd\_00367]**

Eventgroups.

groups to 0.

<span id="page-86-1"></span>**[SWS\_Sd\_00741]**

c

**Note:**

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

the Client Service's handle ID).

have been opened before.

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

step(s) shall be performed in the following order:

c

Requirement [[\[SWS\\_Sd\\_00741\]](#page-86-1)] ensures that a Client can still subscribe to Eventgroups at any point in time when it is needed, even though cyclic Offers of the corresponding ServerService are not present in the main phase (SdServerTimerOfferCyclic Delay set to 0). In this case, no cyclic Offer is needed for triggering the transmissions

dIf Sd\_LocalIpAddrAssignmentChg() is called with a state other than "TCPIP\_

• "SD\_CLIENT\_SERVICE\_DOWN" shall be indicated to the BswM module by calling the API BswM\_Sd\_ClientServiceCurrentState(), if the present state is SD\_

• "SD\_CONSUMED\_EVENTGROUP\_DOWN" shall be indicated to the BswM module by calling the API BswM\_Sd\_ConsumedEventGroupCurrentState() for all associated ConsumedEventgroups, if the present state is SD\_CONSUMED\_

• If SdSubscribeEventgroupRetryEnable is set to TRUE and if SdSubscribeEventgroupRetryMax is greater 0, cancel the corresponding client service subscription retry delay timer and reset subscription retry counter of all corresponding Event-

dIf the TCP/IP connection has been lost (Socket connection is other than SOAD\_SO-CON\_ONLINE), the Service Discovery Module shall leave the Main Phase, enter the Initial Wait Phase, and stop the TTL timers of the associated Client Service Instances

dThe Service Discovery Module shall leave the Main Phase and enter the state SD\_CLIENT\_SERVICE\_DOWN if at least one of the listed conditions described in

88 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

of SubscribeEventgroup entries.

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00009,](#page-17-10) [SRS\\_Eth\\_00008](#page-17-11)

*Upstream requirements:* [SRS\\_Eth\\_00009,](#page-17-10) [SRS\\_Eth\\_00008](#page-17-11)

[\[SWS\\_Sd\\_00375\]](#page-82-5) does not apply any more.c

• The Down Phase shall be entered.

CLIENT\_SERVICE\_AVAILABLE.

EVENTGROUP\_AVAILABLE.

groups to 0.

<span id="page-87-1"></span>**[SWS\_Sd\_00731]**

and EventGroups.c

<span id="page-87-0"></span>**[SWS\_Sd\_00380]**

c

IPADDR\_STATE\_ASSIGNED" while being in Main Phase:

<span id="page-87-2"></span>**[SWS\_Sd\_00712]**

<span id="page-88-0"></span>**[SWS\_Sd\_00381]**

form the following steps:

State().

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

• A StopSubscribeEventgroup shall be sent.

groups to 0.

<span id="page-88-1"></span>**[SWS\_Sd\_00713]**

sumed event group:

groups to 0.

c

c

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00071](#page-18-14)

• For all subscribed eventgroups of this Client Service,

**–** a StopSubscribeEventgroup shall be sent

dIf a SdClientService is set to state "SD\_CLIENT\_SERVICE\_RELEASED" (indicated by a call of Sd\_ClientServiceSetState() or Sd\_ServiceGroupStop()) while all other conditions listed in [\[SWS\\_Sd\\_00375\]](#page-82-5) still apply, the Service Discovery module shall per-

• Enter the Down Phase and indicate the state SD\_CLIENT\_SERVICE\_DOWN to

**–** the status shall be set to SD\_CONSUMED\_EVENTGROUP\_DOWN and reported to BswM by calling the API BswM\_Sd\_ConsumedEventGroupCurrent

• If SdSubscribeEventgroupRetryEnable is set to TRUE and if SdSubscribeEventgroupRetryMax is greater 0, cancel the corresponding client service subscription retry delay timer and reset subscription retry counter of all corresponding Event-

dIf the Consumed Event Group is not requested anymore as indicated by a call of Sd\_ConsumedEventGroupSetState with state SD\_CONSUMED\_EVENTGROUP\_RE-LEASED, the Service Discovery module shall perform the following steps for the con-

• The status shall be set to SD\_CONSUMED\_EVENTGROUP\_DOWN and be reported to the BswM by calling the API BswM\_Sd\_ConsumedEventGroupCurrent State(), if the status is not currently SD\_CONSUMED\_EVENTGROUP\_DOWN.

• If SdSubscribeEventgroupRetryEnable is set to TRUE and if SdSubscribeEventgroupRetryMax is greater 0, cancel the corresponding client service subscription retry delay timer and reset subscription retry counter of all corresponding Event-

89 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

the BswM by calling the API BswM\_Sd\_ClientServiceCurrentState ().

<span id="page-89-2"></span>**[SWS\_Sd\_00600]**

<span id="page-89-3"></span>**[SWS\_Sd\_00601]**

State().

<span id="page-89-1"></span>**[SWS\_Sd\_00382]**

<span id="page-89-0"></span>**7.7.5 Fan in control**

dWhen the Main Phase is left,

have been opened before.

form the following step(s):

c

c

c

form the following steps:

[\[SWS\\_Sd\\_00601\]](#page-89-3).

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00058](#page-18-9)

(SoAd) to configure the RX path for receiving events (fan in).

dIf the TTL Timer of a Client Service expires, the Service Discovery module shall per-

• Enter the Initial Wait Phase and indicate the state SD\_CLIENT\_SERVICE\_ DOWN to the BswM by calling the API BswM\_Sd\_ClientServiceCurrentState ().

• All subscribed Eventgroups of this Client Service shall expired in this instance (stop TTL timer) and the expiration shall be handled as describe in

dIf the TTL Timer of an Eventgroup expires, the Service Discovery module shall per-

• the status shall be set to SD\_CONSUMED\_EVENTGROUP\_DOWN and reported to BswM by calling the API BswM\_Sd\_ConsumedEventGroupCurrent

• The API SoAd\_DisableSpecificRouting()shall be called for all Socket Connections

• Close all Socket Connections associated with this Client Service Instance that

This section describes the interaction between Service Discovery and Socket Adaptor

90 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

associated with this Client Service ID that have been opened before.

<span id="page-90-2"></span>**[SWS\_Sd\_00702]**

Ref.

<span id="page-90-0"></span>**[SWS\_Sd\_00703]**

Ref.

<span id="page-90-1"></span>**[SWS\_Sd\_00704]**

c

c

GroupTcpActivationRef.

GroupUdpActivationRef.

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00162,](#page-20-0) [SRS\\_Eth\\_00071](#page-18-14)

Eventgroup entries for this Eventgroup, the following shall be done:

• Only if this client is currently not subscribed yet:

• Only if this client is currently not subscribed yet:

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00058](#page-18-9)

GroupMulticastActivationRef.

dIf SdConsumedEventGroupTcpActivationRef is configured: When sending Subscribe

• The relevant Routing Group shall be identified by following SdConsumedEvent

• The relevant TCP Socket Connection shall be identified by SdClientServiceTcp

• A TCP Endpoint option shall be constructed with these parameters.

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00018,](#page-17-8) [SRS\\_Eth\\_00162](#page-20-0)

Eventgroup entries for this Eventgroup, the following shall be done:

**–** SoAd\_EnableSpecificRouting with the two parameters above.

dIf SdConsumedEventGroupUdpActivationRef is configured: When sending Subscribe

• The relevant Routing Group shall be identified by following SdConsumedEvent

• The relevant TCP Socket Connection shall be identified by SdClientServiceUdp

• A UDP Endpoint option shall be constructed with these parameters.

**–** SoAd\_EnableSpecificRouting with the two parameters above.

dIf SdConsumedEventGroupMulticastActivationRef is configured: When receiving SubscribeEventgroupAck entries for this Eventgroup and with a referenced Multicast

• The relevant Routing Group shall be identified by following SdConsumedEvent

91 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Option, the following shall be done if this client is currently not subscribed yet:

• The relevant UDP Socket Connection shall be identified:

**–** Find the relevant Socket Connection Group using SdConsumedEventGroup MulticastGroupRef with the local Address and Port of the Multicast Option

**–** Find the relevant Socket Connection in this Socket Connection Group by finding the Address and Port of this Services Endpoint or set one up.

dRouting Groups of EventGroups (see SdConsumedEventGroupTcpActivationRef, Sd ConsumedEventGroupUdpActivationRef, and SdConsumedEventGroupMulticastActi-

shall be deactivated, if they are not needed anymore (Main phase was left, StopOffer

dEvery wildcard socket connection shall be reset to wildcard using ReleaseSoAd\_Re-

• No Eventgroup Subscription for this socket connection is used anymore.

dEvery wildcard socket connection group shall be reset to wildcard using SoAd\_Re-

• All socket connections of this socket connection group have been released.

92 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• Local address of the socket connection group has been set by SD according to

leaseIpAddrAssignment() if all of the following conditions apply:

• The remote address of the socket connection has been set by SD according to

• SoAd\_EnableSpecificRouting with the two parameters above.

or set one up.

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

*Upstream requirements:* [SRS\\_Eth\\_00058](#page-18-9)

*Upstream requirements:* [SRS\\_Eth\\_00058](#page-18-9)

[\[SWS\\_Sd\\_00377\]](#page-85-1).

[\[SWS\\_Sd\\_00377\]](#page-85-1).

received or ConsumedEventgroup was released).c

moteAddr() if all of the following conditions apply:

c

c

c

<span id="page-91-2"></span>**[SWS\_Sd\_00711]**

<span id="page-91-0"></span>**[SWS\_Sd\_00706]**

<span id="page-91-1"></span>**[SWS\_Sd\_00734]**

vationRef)

<span id="page-92-0"></span>**7.7.6 Sharing of SdClientTimer**

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

<span id="page-92-1"></span>**7.8 Handling of SdServiceGroupS**

For a SdServiceGroup the following rules apply:

<span id="page-92-2"></span>**7.8.1 SdServiceGroup definitions**

the same SdServiceGroup

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

viceGroup.

**Note:**

**Note:**

<span id="page-92-4"></span>**[SWS\_Sd\_00745]**

ServiceGroupStop().

ServiceAutoRequire of all ClientServices are set to TRUE.c

ServiceSetState() explictly (see [\[SWS\\_Sd\\_00746\]](#page-93-3)).

Rules 1 and 3 are supported by the ServiceDiscovery configuration.

spectively, if at least one SdServiceGroup is started it refers to.c

dIf several ClientServices refer to the same SdClientTimer, they shall share a common timer (and therefore a common random offset), if they either refer to the same Sd ServiceGroup and do not refer to any other (additional) SdServiceGroup or, if SdClient

1. A SdClientService and SdServerService, respectively, can belong to any SdSer-

2. A SdClientService and SdServerService, respectively, is requested and available, respectively, if it belong to a started SdServiceGroup (see [\[SWS\\_Sd\\_00745\]](#page-92-4)). If a SdClientService and SdServerService, respectively, does not belong to any SdServiceGroup, the SdClientService and SdServerService, respectively, has to be requested and set to available via Sd\_ServerServiceSetState() or Sd\_Client

3. SdClientServices and SdServerServices of different SdInstances could reference

dA SdClientService and SdServerService, respectively, is requested and available, re-

It is expected that the complete state handling of SdServiceGroup is done outside of the AUTOSAR ServiceDiscovery module, e.g. within the Basic Software Mode Manager. In case of a state change, the module that managing the SdServiceGroup states consistently starts or stops the SdServiceGroup via Sd\_ServiceGroupStart() and Sd\_

93 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-92-3"></span>**[SWS\_Sd\_00744]**

The state of SdClientServiceS and SdServerServiceS that are NOT reference any Sd ServiceGroup can be changed only via a direct call of Sd\_ClientServiceSetState and

dThe state of a SdClientService and a SdServerService, respectively, which refer to at least one SdServiceGroup shall only be changed via Sd\_ServiceGroupStart and Sd\_ ServiceGroupStop, respectively. The state of a SdClientService and SdServerService, respectively, which do NOT reference any SdServiceGroup, shall only be changed via

dThe AUTOSAR ServiceDiscovery module shall keep track of requests and availabilities per SdClientServiceS and SdServerServiceS, respectively, which reference at least one SdServiceGroup. Therefore each affected SdClientService and SdServer Service shall have a client request counter and server availability counter, respectively. Each time Sd\_ServiceGroupStart() is called, the client request counter shall be incremented for all affected SdClientServices and the server availability counter shall be incremented for all affected SdServerServices. Each time Sd\_ServiceGroupStop() is called the client request counter shall be decremented for all affected SdClientServices, and the server availability counter shall be decremented for all affected SdServer

dBy default, all SdServiceGroupS shall be in the state stopped and they shall not be

By default all SdServiceGroupS are stopped, see [\[SWS\\_Sd\\_00748\]](#page-93-2). A call to Sd\_

94 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

ServiceGroupStart() starts a SdServiceGroup if it was previously stopped.

Sd\_ClientServiceSetState() and Sd\_ServerServiceSetState(), respectively.c

Sd\_ServerServiceSetState, respectively.

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

<span id="page-93-0"></span>**7.8.1.1 Initialization of SdServiceGroupS**

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-17-12)

started automatically by a call to Sd\_Init.c

<span id="page-93-1"></span>**7.8.1.2 Starting of SdServiceGroupS**

<span id="page-93-3"></span>**[SWS\_Sd\_00746]**

<span id="page-93-4"></span>**[SWS\_Sd\_00747]**

Services.c

<span id="page-93-2"></span>**[SWS\_Sd\_00748]**

<span id="page-94-2"></span>**[SWS\_Sd\_00749]**

AVAILABLE.c

<span id="page-94-3"></span>**[SWS\_Sd\_00750]**

has reached 0.c

state.

<span id="page-94-1"></span>**7.9 SOME/IP-ACL**

has been established.

*Upstream requirements:* [SRS\\_Eth\\_00071,](#page-18-14) [SRS\\_Eth\\_00161](#page-19-1)

<span id="page-94-0"></span>**7.8.1.3 Stopping of SdServiceGroupS**

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

This can be reached by following steps:

dIf an SdServiceGroup is started by Sd\_ServiceGroupStart(), the AUTOSAR Service Discovery module shall set all SdClientServiceS which are referencing the affected SdServiceGroup to SD\_CLIENT\_SERVICE\_REQUESTED and all SdServerService S which are referencing the affected SdServiceGroup to SD\_SERVER\_SERVICE\_

A call to Sd\_ServiceGroupStop() stops an SdServiceGroup, if it was previously started.

dIf an SdServiceGroup is stopped by Sd\_ServiceGroupStop(), the AUTOSAR Service Discovery module shall set all SdClientServiceS, which are referencing the affected SdServiceGroup to SD\_CLIENT\_SERVICE\_RELEASED where the corresponding client request counter (see [\[SWS\\_Sd\\_00747\]](#page-93-4)) has reached 0, and all SdServerServices which are referencing the affected SdServiceGroup to SD\_SERVER\_SERVICE\_ DOWN where the corresponding server availability counter (see [\[SWS\\_Sd\\_00747\]](#page-93-4))

The ACL "Access Control List" introduces the possibility of limiting service access to listed authenticated communication partners. It is an effective way to minimize the damage if one of the communication partners is hacked because this communication partner cannot go beyond the services he could provide or consume in his healthy

Authentication: This is a pre-condition and not the scope of this chapter, the identity of the communication partner shall be authenticated by e.g. TCAM rules Port-based authentication, IPsec, or MACsec. In the case of IPsec or MACsec, Function SoAd\_ IsConnectionReady shall be used to make sure that the configured security association

Authorization: This is the main focus of this chapter, it is about allowing or blocking providing or consuming services based on an access control list (ACL) containing the

95 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

IP addresses of the allowed service providers and consumers.

<span id="page-95-0"></span>**7.9.1 ACL Configuration**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00164](#page-20-1)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00164](#page-20-1)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00164](#page-20-1)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00164](#page-20-1)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00164](#page-20-1)

ured, the ACL check shall be disabled for this ServerService.c

ured, the ACL check shall be disabled for this ClientService.c

dIn case of ([SdEnableAclPolicyCheck](#page-141-0) is TRUE), SD shall activate the ACL fea-

dIn ClientService, the ACL [SdClientServiceAllowedProvider](#page-206-1) shall be config-

dIn ClientService, if the ACL [SdClientServiceAllowedProvider](#page-206-1) is not config-

dIn ServerService, the ACL [SdServerServiceAllowedConsumers](#page-206-2) shall be configured with the allowed service consumers' IP addresses to enable the ACL check.c

dIn ServerService, if the ACL [SdServerServiceAllowedConsumers](#page-206-2) is not config-

**Note:** The ACL contents will be the IP addresses of the allowed communication partners, so this concept will not be applicable in case of dynamic IP via DHCP is used.

96 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

ured with the allowed service provider's IP address to enable the ACL check.c

<span id="page-95-5"></span>**[SWS\_Sd\_00763]**

<span id="page-95-1"></span>**[SWS\_Sd\_00764]**

<span id="page-95-2"></span>**[SWS\_Sd\_00765]**

<span id="page-95-3"></span>**[SWS\_Sd\_00766]**

<span id="page-95-4"></span>**[SWS\_Sd\_00767]**

ture.c

<span id="page-96-0"></span>**7.9.1.1 ACL update**

<span id="page-96-3"></span>**[SWS\_Sd\_00801] Enable Acl** *Status:* DRAFT

<span id="page-96-4"></span>**[SWS\_Sd\_00802] Disable ACL** *Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

required action RequestType.c

*Status:* DRAFT

<span id="page-96-1"></span>**[SWS\_Sd\_00768]**

<span id="page-96-2"></span>**[SWS\_Sd\_00769]**

check shall be enabled.c

check shall be disabled.c

*Upstream requirements:* [SRS\\_Eth\\_00165](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00165](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00165](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00165](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00165](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00165](#page-20-2)

<span id="page-96-5"></span>**[SWS\_Sd\_00803] Maximum IP Addresses**

dIf function Sd\_AclCheckEnable is called with EnableAcl equal TRUE, The ACL policy

dIf function Sd\_AclCheckEnable is called with EnableAcl equal FALSE, The ACL policy

dIf Sd\_AclUpdate is called to add a new IP address to an ACL, while the maximum allowed number of IP addresses in this ACL SdMaxNumOfIpAddressesInAcl has been

dIf the ACL is enabled for a service instance and this parameter SdMaxNumOfIpAddressesInAcl is not configured, the number of the allowed IP addresses in this service instance's ACL shall be based on the size of the referenced NVM block by the ACL.c

dThe ACL contents shall be updatable via function Sd\_AclUpdate call with parameters Service ID SdServiceId, ServiceInstanceId, the IP address RemoteAddrPtr and the

dIf function Sd\_AclUpdate is called with RequestType SD\_ACL\_ADD\_PROVIDER and the SD has a ClientService with service ID equals SdServiceId and service Instance ID

97 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

reached, Sd\_AclUpdate shall do nothing and return E\_NOT\_OK.c

<span id="page-96-6"></span>**[SWS\_Sd\_00804] Maximum IP Addresses not configured**

equals ServiceInstanceId, SD shall update the IP address in [SdClientServiceAl-](#page-206-1)

dIf function Sd\_AclUpdate is called with RequestType SD\_ACL\_ADD\_CONSUMER and the SD has a ServerService with service ID equals SdServiceId and service Instance ID equals ServiceInstanceId, SD shall add the IP address in RemoteAddrPtr to

dIf function Sd\_AclUpdate is called with RequestType SD\_ACL\_REMOVE\_PROVIDER and the SD has a ClientService with service ID equals SdServiceId and service Instance ID equals ServiceInstanceId and the IP address in RemoteAddrPtr equals the IP address in [SdClientServiceAllowedProvider](#page-206-1), SD shall remove this IP ad-

dIf function Sd\_AclUpdate is called with RequestType SD\_ACL\_REMOVE\_CON-SUMER and the SD has a ServerService with service ID equals SdServiceId and service Instance ID equals ServiceInstanceId, SD shall remove the IP address in RemoteAddrPtr from this ServerService ACL [SdServerServiceAllowedConsumers](#page-206-2).c

dIf function Sd\_AclUpdate is called with wrong parameters e.g. RequestType SD\_ ACL\_REMOVE\_PROVIDER while this IP address is not equal to the IP address in this ClientService ACL [SdClientServiceAllowedProvider](#page-206-1) or there is no ClientService with this SdServiceId or this ServiceInstanceId, function shall return E\_NOT\_OK.c

dSD shall save the updated ACL and SdEnableAclPolicyCheck in the NVM block refer-

98 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

dress from this ClientService ACL [SdClientServiceAllowedProvider](#page-206-1).c

[lowedProvider](#page-206-1) of this ClientService with the IP address in RemoteAddrPtr.c

this ServerService ACL SdServerServiceAllowedConsumers.c

<span id="page-97-0"></span>**[SWS\_Sd\_00780]**

<span id="page-97-1"></span>**[SWS\_Sd\_00781]**

<span id="page-97-2"></span>**[SWS\_Sd\_00782]**

<span id="page-97-3"></span>**[SWS\_Sd\_00783]**

<span id="page-97-4"></span>**[SWS\_Sd\_00784]**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00165](#page-20-2)

enced by this ACL SdAclCheckBlockDescriptorRef.c

*Upstream requirements:* [SRS\\_Eth\\_00165](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00165](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00165](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00165](#page-20-2)

Note: In case of ACL updated by a successful function Sd\_AclUpdate call,it is recommended to perform a reset immediately before the updated ACL is used by the SD.

dSD shall check the provided IP address in the Endpoint option of this OfferService

• If the IP address in the Endpoint option of this OfferService entry is not on this ClientService ACL [SdClientServiceAllowedProvider](#page-206-1), SD shall ignore the offer. If security event reporting is enabled ([SdEnableSecurityEventRe](#page-141-1)[porting](#page-141-1) = true), SD shall log a security event SEV\_SOME\_IP\_ACL\_CHECK\_

• If the IP address in the Endpoint option of this OfferService entry is on this ClientService ACL [SdClientServiceAllowedProvider](#page-206-1), SD shall call function SoAd\_SetUniqueRemoteAddr with remote address equal to the Endpoint

dIf the ACL check passes, SD shall call the function SoAd\_IsConnectionReady with the parameters SoConId and RemoteAddr to check if the connection is ready and if a security association is configured that a secured connection is already established

99 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

entry against this ClientService ACL [SdClientServiceAllowedProvider](#page-206-1).

This chapter describes the ACL policy decision and Enforcement.

<span id="page-98-0"></span>**7.9.2 ACL Policy Check**

<span id="page-98-1"></span>**7.9.2.1 Client ACL**

On the ClientService side:

**7.9.2.1.1 Offer Service**

*Status:* DRAFT

FAILED\_OFFER.

*Status:* DRAFT

before enabling the routing.c

<span id="page-98-3"></span>**[SWS\_Sd\_00786]**

c

option of this OfferService entry.

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00164](#page-20-1)

<span id="page-98-2"></span>**[SWS\_Sd\_00785]**

When Client Service receives an OfferService:

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00164](#page-20-1)

<span id="page-99-1"></span>**[SWS\_Sd\_00787]**

<span id="page-99-4"></span>**[SWS\_Sd\_00788]**

SpecificRouting.c

<span id="page-99-0"></span>**7.9.2.2 Server ACL**

<span id="page-99-2"></span>**[SWS\_Sd\_00789]**

<span id="page-99-3"></span>**[SWS\_Sd\_00790]**

subscription request.c

In the Server Service side:

**7.9.2.2.1 SubscribeEventgroup**

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

sent this SubscribeEventgroup request.c

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

offer.c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00164](#page-20-1)

*Upstream requirements:* [SRS\\_Eth\\_00161,](#page-19-1) [SRS\\_Eth\\_00077](#page-18-13)

See Figure 9.11: ACL Check Sequence for Service Offer.

When Server Service receives a SubscribeEventgroup request:

dIf function SoAd\_IsConnectionReady return TCPIP\_E\_NOT\_OK, SD shall ignore the

dIf the ACL check passes and the connection is ready, SD shall enable the routing of the needed methods and events from this service by calling function SoAd\_Enable-

dSD shall call the function SoAd\_IsConnectionReady with the parameters SoConId and RemoteAddr to check if the connection is ready and if a security association is configured that a secured connection is already established with the client, who has

dIf function SoAd\_IsConnectionReady return TCPIP\_E\_NOT\_OK, SD shall ignore the

100 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-100-0"></span>**[SWS\_Sd\_00791]**

c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00162](#page-20-0)

EVENT\_SUBSCRIPTION.

**7.9.2.2.2 Method Request**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00163](#page-20-3)

<span id="page-100-1"></span>**[SWS\_Sd\_00793]**

dIf the connection is ready, SD shall check if the remote IP address of this client and the IP address in this SubscribeEventgroup endpoint option are on this EventHandler's

• If the remote IP address of this client or the IP address in this SubscribeEventgroup endpoint option is not on this EventHandler's ServerService ACL [SdSer](#page-206-2)[verServiceAllowedConsumers](#page-206-2), SD shall ignore the subscription request. If security event reporting is enabled ([SdEnableSecurityEventReporting](#page-141-1) = true), SD shall log a security event SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_

• If the remote IP address of this client and the IP address in this SubscribeEventgroup endpoint option are on this EventHandler's ServerService ACL [SdSer](#page-206-2)[verServiceAllowedConsumers](#page-206-2), SD shall call function SoAd\_EnableSpecifi-

cRouting to enable the routing of event updates AddClientToFanOut.

dIf function Sd\_RequestRoutingGroupEnable() is called by SoAd,SD shall trigger ACL policy check if configured for this SdProvidedMethods' ServerService.In case ACL policy check is not configured for this SdProvidedMethods' ServerService, SD shall call function SoAd\_EnableSpecificRouting() to enable the requested method routing for future method requests and Sd\_RequestRoutingGroupEnable() shall return E\_OK.c

Note: In SoAd, if the routing of the received method call request is not enabled for the selected socket route, SoAd will call the function Sd\_RequestRoutingGroupEnable() to

101 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

See Figure 9.12: ACL Check Sequence for SubscribeEventgroup.

When Server Service receive a Method call request:

inform Sd that a client wants to use a server method.

ServerService ACL [SdServerServiceAllowedConsumers](#page-206-2).

<span id="page-101-0"></span>**[SWS\_Sd\_00794]**

<span id="page-101-1"></span>**[SWS\_Sd\_00795]**

<span id="page-101-2"></span>**[SWS\_Sd\_00796]**

NOT\_OK.c

c

*Status:* DRAFT

sent this Method call request.c

*Status:* DRAFT

*Status:* DRAFT

METHOD\_REQUEST.

GroupEnable() shall return E\_OK.

See Figure 9.13: ACL Check Sequence for Method Call Request.

*Upstream requirements:* [SRS\\_Eth\\_00163](#page-20-3)

*Upstream requirements:* [SRS\\_Eth\\_00163](#page-20-3)

*Upstream requirements:* [SRS\\_Eth\\_00163](#page-20-3)

dSD shall call the function SoAd\_IsConnectionReady with the parameters SoConId and RemoteAddr to check if the connection is ready and if a security association is configured that a secured connection is already established with the client, who has

dIf function SoAd\_IsConnectionReady return TCPIP\_E\_NOT\_OK, SD shall ignore the Method call request and function Sd\_RequestRoutingGroupEnable() shall return E\_

dIf the connection is ready, SD shall check if the remote IP address of this client is on

• If the remote IP address of this client is not on this Method's ServerService ACL [SdServerServiceAllowedConsumers](#page-206-2), SD shall ignore the Method call request and function Sd\_RequestRoutingGroupEnable() shall return E\_NOT\_OK. If security event reporting is enabled ([SdEnableSecurityEventReporting](#page-141-1) = true), SD shall log a security event SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_

• If the remote IP address of this client is on this Method's ServerService ACL [SdServerServiceAllowedConsumers](#page-206-2), SD shall call function SoAd\_Enable-SpecificRouting to enable the Method routing and function Sd\_RequestRouting-

102 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

this Method's ServerService ACL [SdServerServiceAllowedConsumers](#page-206-2).

<span id="page-102-0"></span>**7.10 Security Events**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00166](#page-20-4)

*Upstream requirements:* [SRS\\_Eth\\_00161](#page-19-1)

and report SEV\_SOME\_IP\_SD\_DUPLICATE\_OFFER.c

<span id="page-102-1"></span>**[SWS\_Sd\_00114] Security events for Service Discovery (Sd)**

dIf security event reporting has been enabled for the SD module ([SdEnableSecuri](#page-141-1)[tyEventReporting](#page-141-1) = true) the respective security events shall be reported to the

dA SdClientService shall only connect to one offered service instance of the same service at the same time. When a client is already connected to a service instance it shall ignore all Offer Service entries for the same service instance with different endpoint as long as the already connected service instance is considered available

Note: Service not considered available with e.g. StopOffer received, TTL expired or

Note: To ensure that this scenario cannot be exploited, SOME/IP-ACL can be used.

*Name Description ID* SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_OFFER ACL check for a service offer failed. 84

**Note:** Context data (Remote IP address of communication partner, Service ID) should

103 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SEV\_SOME\_IP\_SD\_DUPLICATE\_OFFER SD rejected Offer for a ServiceInstance which is already

ACL check for a subscribe event group request failed. 85

ACL check for a method request failed. 86

88

offered by a different endpoint and TTL still valid.

IdsM via the interfaces defined in AUTOSAR\_SWS\_BSWGeneral [\[2\]](#page-12-4).c

<span id="page-102-3"></span>**[SWS\_Sd\_00797]**

<span id="page-102-2"></span>**[SWS\_Sd\_00798]**

reboot detected.

d

c

*Status:* DRAFT

SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_

SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_

be saved to those security events.

EVENT\_SUBSCRIPTION

METHOD\_REQUEST

*Upstream requirements:* [RS\\_Ids\\_00810](#page-16-8)

<span id="page-103-0"></span>**7.11 Error Classification**

which may occur in BSW modules.

the respective subsections below.

<span id="page-103-1"></span>**7.11.1 Development Errors**

c

<span id="page-103-4"></span>**[SWS\_Sd\_00108]**

<span id="page-103-3"></span>**[SWS\_Sd\_00109]**

<span id="page-103-2"></span>**[SWS\_Sd\_00110]**

chapter 10).c

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-16-9)

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-16-10)

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-16-11)

detection of all development errors.c

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[2,](#page-12-4) SWS BSW General] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* SD has not been initialized SD\_E\_UNINIT 0x01 Null pointer has been passed as an argument SD\_E\_PARAM\_POINTER 0x02 Invalid mode request SD\_E\_INV\_MODE 0x03 Invalid Id SD\_E\_INV\_ID 0x04 Initialization failed SD\_E\_INIT\_FAILED 0x05

dThe detection of development errors shall be configurable (ON / OFF) at pre-compile time. The switch SdDevErrorDetect (see chapter 9) shall activate or deactivate the

dIf the SdDevErrorDetect switch is enabled API parameter checking is enabled.c

dDetected development errors shall be reported to the Det\_ReportError service of the Default Error Tracer (DET) if the pre-processor switch SdDevErrorDetect is set (see

104 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Note: The detection of production code errors cannot be switched off.

**[SWS\_Sd\_00107] Definiton of development errors in module Sd** d

<span id="page-104-0"></span>**7.11.2 Runtime Errors**

<span id="page-104-1"></span>**7.11.3 Production Errors**

There are no Production Errors.

<span id="page-104-3"></span>**7.11.4.1 SD\_E\_OUT\_OF\_RES**

Recommended DTC: N/A

Time Required: N/A Monitor Frequency Continuous MIL illumination: N/A

Detection Criteria:

<span id="page-104-2"></span>**7.11.4 Extended Production Errors**

Error Name: SD\_E\_OUT\_OF\_RES Short Description: SD out of resources

c

**[SWS\_Sd\_00742] Definiton of runtime errors in module Sd** d

Retry was not successful SD\_E\_COUNT\_OF\_RETRY\_SUBSCRIPTION\_

*Type of error Related error code Error value*

EXCEEDED

Long Description: SD Instance does not have SoAd socket resources left to add client to Fan-Out.

Secondary Parameters: Local IP-Address and Port Number of Socket Connection Group that has not enough Wildcard Socket Connections left

105 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

FAIL Every time when a Socket connection

occurred.

PASS After first startup until first error

has to be opened but no Wildcard Socket Connection is available.

AUTOSAR CP R24-11

0x06

message has been received

<span id="page-105-0"></span>**7.11.4.2 SD\_E\_MALFORMED\_MSG**

Recommended DTC: N/A

Time Required: N/A Monitor Frequency Continuous MIL illumination: N/A

Recommended DTC: N/A

Time Required: N/A Monitor Frequency Continuous MIL illumination: N/A

<span id="page-105-1"></span>**7.11.4.3 SD\_E\_SUBSCR\_NACK\_RECV**

Error Name: SD\_E\_SUBSCR\_NACK\_RECV

Short Description: SD received SubscribeEventgroupNack entry

Secondary Parameters: IP Address of Sender (Source IP Address)

is not expected.

Detection Criteria:

Error Name: SD\_E\_MALFORMED\_MSG

Short Description: SD received malformed SOME/IP-SD message

Secondary Parameters: IP Address of Sender (Source IP Address)

This includes:

Long Description: The Service Discovery module received an inconsistent SOME/IP-SD message.

• Inconsistent length field of option

Long Description: The Service Discovery module received a SubscribeEventgroupNack entry, which

106 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Detection Criteria: FAIL Every time a NACK is received.

• Illegal values of fields (e.g. IP Addresses and Ports).

• Inconsistent combination of SOME/IP length, entries length, and options length

FAIL Every time a malformed SOME/IP-SD

occurred.

PASS After first startup until first error

PASS After first startup until first error

occurred.

<span id="page-106-0"></span>**8 API specification**

<span id="page-106-5"></span>**[SWS\_Sd\_00117] Definition of imported datatypes of module Sd** d

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Rte\_Dem\_Type.h Dem\_EventStatusType SoAd.h SoAd\_RoutingGroupIdType SoAd.h SoAd\_SoConIdType

SoAd.h SoAd\_SoConModeType

TcpIp.h TcpIp\_IpAddrAssignmentType TcpIp.h TcpIp\_IpAddrStateType TcpIp.h TcpIp\_ReturnType

*Comment* The content of the configuration data structure is implementation

specific.

107 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Std\_Types.h Std\_VersionInfoType TcpIp.h TcpIp\_DomainType

TcpIp.h TcpIp\_SockAddrType

*Module Header File Imported Type*

Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

**[SWS\_Sd\_00690] Definition of datatype Sd\_ConfigType** d

<span id="page-106-4"></span>implementation specific *Type* –

*Description* Configuration data structure of Sd module.

<span id="page-106-1"></span>**8.1 Imported types**

<span id="page-106-2"></span>**8.2 Type definitions**

*Name* Sd\_ConfigType *Kind* Structure

<span id="page-106-3"></span>**8.2.1 Sd\_ConfigType**

*Available via* Sd.h

*Elements*

c

Comtype

SoAd

TcpIp

c

<span id="page-107-0"></span>**8.2.2 Sd\_ServerServiceSetStateType**

*Name* Sd\_ServerServiceSetStateType

DOWN

<span id="page-107-1"></span>**8.2.3 Sd\_ClientServiceSetStateType**

*Name* Sd\_ClientServiceSetStateType

RELEASED

REQUESTED

ServiceSetState.

<span id="page-107-2"></span>**8.2.4 Sd\_ConsumedEventGroupSetStateType**

*Name* Sd\_ConsumedEventGroupSetStateType

EVENTGROUP\_ RELEASED

SD\_CLIENT\_SERVICE\_

SD\_CLIENT\_SERVICE\_

*Range* 0x00 –

*Kind* Enumeration

*Available via* Sd.h

*Kind* Enumeration *Range* SD\_CONSUMED\_

AVAILABLE

ServiceSetState.

SD\_SERVER\_SERVICE\_

SD\_SERVER\_SERVICE\_

*Range* 0x00 –

*Kind* Enumeration

*Available via* Sd.h

c

c

d

**[SWS\_Sd\_00118] Definition of datatype Sd\_ServerServiceSetStateType** d

<span id="page-107-3"></span>0x01 –

<span id="page-107-4"></span>0x01 –

*Description* This type defines the Client states that are reported to the BswM using the expected API Sd\_Client

**[SWS\_Sd\_00550] Definition of datatype Sd\_ConsumedEventGroupSetStateType**

5

108 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-107-5"></span>0x00 –

*Description* This type defines the Server states that are reported to the SD using the expected API Sd\_Server

**[SWS\_Sd\_00405] Definition of datatype Sd\_ClientServiceSetStateType** d

4

*Description* This type defines the subscription policy by consumed EventGroup for the Client Service.

**[SWS\_Sd\_00551] Definition of datatype Sd\_ClientServiceCurrentStateType** d

*Description* This type defines the modes to indicate the current mode request of a Client Service.

**[SWS\_Sd\_00552] Definition of datatype Sd\_ConsumedEventGroupCurrentState**

*Description* This type defines the subscription policy by consumed EventGroup for the Client Service.

109 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

0x01 –

0x01 –

0x01 –

SD\_CONSUMED\_ EVENTGROUP\_ REQUESTED

<span id="page-108-0"></span>**8.2.5 Sd\_ClientServiceCurrentStateType**

*Name* Sd\_ClientServiceCurrentStateType

DOWN

AVAILABLE

SD\_CLIENT\_SERVICE\_

SD\_CLIENT\_SERVICE\_

<span id="page-108-1"></span>**8.2.6 Sd\_ConsumedEventGroupCurrentStateType**

*Name* Sd\_ConsumedEventGroupCurrentStateType

SD\_CONSUMED\_ EVENTGROUP\_DOWN *Range* 0x00 –

> SD\_CONSUMED\_ EVENTGROUP\_ AVAILABLE

*Range* 0x00 –

*Kind* Enumeration

*Kind* Enumeration

*Available via* Sd.h

*Available via* Sd.h

*Available via* Sd.h

c

c

**Type** d

c

<span id="page-109-0"></span>**8.2.7 Sd\_EventHandlerCurrentStateType**

*Name* Sd\_EventHandlerCurrentStateType

RELEASED

REQUESTED

<span id="page-109-1"></span>**8.2.8 Sd\_ConfigOptionStringType**

*Name* Sd\_ConfigOptionStringType

*Kind* Const Pointer *Type* const uint8\*

<span id="page-109-2"></span>**8.2.9 Sd\_ServiceGroupIdType**

<span id="page-109-3"></span>*Name* Sd\_ServiceGroupIdType

*Available via* Sd.h

*Kind* Type *Derived from* uint16

*Available via* Sd.h

SD\_EVENT\_HANDLER\_

SD\_EVENT\_HANDLER\_

*Range* 0x00 –

*Kind* Enumeration

*Available via* Sd.h

c

c

c

**[SWS\_Sd\_00553] Definition of datatype Sd\_EventHandlerCurrentStateType** d

*Description* This type defines the subscription policy by EventHandler for the Server Service.

**[SWS\_Sd\_91002] Definition of datatype Sd\_ConfigOptionStringType** d

**[SWS\_Sd\_91008] Definition of datatype Sd\_ServiceGroupIdType** d

*Description* The AUTOSAR ServiceDiscovery module's SdServiceGroup object identifier.

*Range* 0..65535 – Zero-based integer number

110 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

*Description* Type for a zero-terminated string of configuration options.

<span id="page-109-4"></span>0x01 –

<span id="page-110-0"></span>**8.2.10 Sd\_ServiceAclUpdateType**

*Upstream requirements:* [SRS\\_Eth\\_00165](#page-20-2)

*Name* Sd\_AclUpdateType (draft)

SD\_ACL\_ADD\_ CONSUMER

SD\_ACL\_REMOVE\_ PROVIDER

SD\_ACL\_REMOVE\_ CONSUMER

*Description* This type defines the required ACL update action. **Tags:** atp.Status=draft

This is a list of functions provided for upper layer modules.

**[SWS\_Sd\_00119] Definition of API function Sd\_Init** d

[const Sd\\_ConfigType\\*](#page-106-4) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to a selected configuration structure.

5

111 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

*Status:* DRAFT

*Kind* Enumeration

*Available via* Sd.h

<span id="page-110-2"></span>**8.3.1 Sd\_Init**

<span id="page-110-1"></span>**8.3 Function definitions**

*Service Name* Sd\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Sd\_Init (

)

*Description* Initializes the Service Discovery.

d

c

*Range*

<span id="page-110-3"></span>**[SWS\_Sd\_91009] Definition of datatype Sd\_AclUpdateType**

SD\_ACL\_ADD\_PROVIDER 0x00 Add this IP address to providers ACL sdClient

ServiceAllowedProviders

ServerServiceAllowedConsumers

sdServerServiceAllowedConsumers

<span id="page-110-4"></span>0x01 Add this IP address to consumers ACL sd

0x02 Remove this IP address from providers ACL sdClientServiceAllowedProviders

0x03 Remove this IP address from consumers ACL

4

dThe Sd\_Init function shall initialize the state machines for all Service Instances ac-

dThe Sd\_Init function shall internally store the configuration data address to enable

dThe Sd\_Init function shall remember internally the successful initialization for other

*Available via* Sd.h

*Upstream requirements:* [SRS\\_BSW\\_00416](#page-17-6)

*Upstream requirements:* [SRS\\_Eth\\_00053](#page-18-0)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-17-12)

cording to SWS\_SD\_00020 and SWS\_SD\_00021.c

subsequent API calls to access the configuration data.c

API functions to check for proper module initialization.c

**[SWS\_Sd\_00124] Definition of API function Sd\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

112 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-111-2"></span>**[SWS\_Sd\_00120]**

<span id="page-111-3"></span>**[SWS\_Sd\_00121]**

<span id="page-111-1"></span>**[SWS\_Sd\_00122]**

<span id="page-111-0"></span>**8.3.2 Sd\_GetVersionInfo**

*Service ID [hex]* 0x02

*Return value* None

*Available via* Sd.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Sd\_GetVersionInfo

*Syntax* void Sd\_GetVersionInfo (

)

*Description* Returns the version information of this module.

c

<span id="page-112-2"></span>**[SWS\_Sd\_00125]**

<span id="page-112-3"></span>**[SWS\_Sd\_00126]**

<span id="page-112-1"></span>**[SWS\_Sd\_00497]**

return.c

- Module Id

- Vendor Id

*Upstream requirements:* [SRS\\_BSW\\_00402](#page-16-12)

The version information includes:

- Vendor specific version numbersc

<span id="page-112-0"></span>**8.3.3 Sd\_ServerServiceSetState**

*Service Name* Sd\_ServerServiceSetState

)

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-17-13) [SRS\\_BSW\\_00411](#page-17-14)

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-16-11) [SRS\\_BSW\\_00480](#page-17-15)

*Syntax* Std\_ReturnType Sd\_ServerServiceSetState (

*Return value* Std\_ReturnType E\_OK: State accepted

urable On/Off by the configuration parameter: SdVersionInfoApic

dThe Sd\_GetVersionInfo function shall return the version information of this module.

dConfiguration of Sd\_GetVersionInfo: This function shall be pre compile time config-

dIf development error detection for the Service Discovery module is enabled, then the function Sd\_GetVersionInfo shall check whether the parameter VersioninfoPtr is a NULL pointer (NULL\_PTR). If VersioninfoPtr is a NULL pointer, then the function Sd\_GetVersionInfo shall raise the development error SD\_E\_PARAM\_POINTER and

**[SWS\_Sd\_00496] Definition of API function Sd\_ServerServiceSetState** d

uint16 SdServerServiceHandleId,

*Parameters (in)* SdServerServiceHandleId ID to identify the Server Service Instance.

*Description* This API function is used by the BswM to set the Server Service Instance state.

5

113 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[Sd\\_ServerServiceSetStateType](#page-107-3) ServerServiceState

ServerServiceState The state the Server Service Instance shall be set to.

E\_NOT\_OK: State not accepted

4

dIf development error detection is enabled and the Service Discovery module has not been initialized using Sd\_Init(), the Sd\_ServerServiceSetState function shall raise the development error code SD\_E\_UNINIT and the Sd\_ServerServiceSetState function

dIf the parameter ServerServiceState has an undefined value, the Service Discovery

In case development error detection is enabled, the Service Discovery module shall

dIf the parameter SdServerServiceHandleId has an invalid value, the Service Discovery Module shall not store the requested mode and return E\_NOT\_OK. In case development error detection is enabled, the Service Discovery module shall additionally

**[SWS\_Sd\_00409] Definition of API function Sd\_ClientServiceSetState** d

[Sd\\_ClientServiceSetStateType](#page-107-4) ClientServiceState

5

114 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

ClientServiceState The state the Client Service Instance shall be set to.

uint16 ClientServiceHandleId,

*Parameters (in)* ClientServiceHandleId ID to identify the Client Service Instance.

*Syntax* Std\_ReturnType Sd\_ClientServiceSetState (

module shall not store the requested mode and return E\_NOT\_OK.

additionally raise the development error code SD\_E\_INV\_MODE.c

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-17-12) [SRS\\_BSW\\_00487](#page-17-16)

*Available via* Sd.h

shall return E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-16-11)

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-16-11)

<span id="page-113-0"></span>**8.3.4 Sd\_ClientServiceSetState**

*Service Name* Sd\_ClientServiceSetState

*Service ID [hex]* 0x08

*Sync/Async* Asynchronous *Reentrancy* Reentrant

)

raise the development error code SD\_E\_INV\_ID.c

<span id="page-113-3"></span>**[SWS\_Sd\_00407]**

<span id="page-113-1"></span>**[SWS\_Sd\_00408]**

<span id="page-113-2"></span>**[SWS\_Sd\_00607]**

c

4

dIf development error detection is enabled and the Service Discovery module has not been initialized using Sd\_Init(), the Sd\_ClientServiceSetState function shall raise the development error code SD\_E\_UNINIT and the Sd\_ClientServiceSetState function

dIf the parameter ClientServiceState has an undefined value, the Service Discovery

In case development error detection is enabled, the Service Discovery module shall

dIf the parameter ClientServiceHandleId has an invalid value, the Service Discovery module shall not store the requested mode and return E\_NOT\_OK. In case development error detection is enabled, the Service Discovery module shall additionally raise

**[SWS\_Sd\_00560] Definition of API function Sd\_ConsumedEventGroupSetState** d

5

115 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[Sd\\_ConsumedEventGroupSetStateType](#page-107-5) ConsumedEventGroupState

uint16 SdConsumedEventGroupHandleId,

module shall not store the requested mode and return E\_NOT\_OK.

additionally raise the development error code SD\_E\_INV\_MODE.c

*Description* This API function is used by the BswM to set the Client Service Instance state.

E\_NOT\_OK: State not accepted

*Return value* Std\_ReturnType E\_OK: State accepted

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-17-12) [SRS\\_BSW\\_00487](#page-17-16)

*Parameters (inout)* None *Parameters (out)* None

*Available via* Sd.h

shall return E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-16-11)

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-16-11)

the development error code SD\_E\_INV\_ID.c

<span id="page-114-0"></span>**8.3.5 Sd\_ConsumedEventGroupSetState**

*Service Name* Sd\_ConsumedEventGroupSetState

)

*Syntax* Std\_ReturnType Sd\_ConsumedEventGroupSetState (

<span id="page-114-3"></span>**[SWS\_Sd\_00410]**

<span id="page-114-1"></span>**[SWS\_Sd\_00411]**

<span id="page-114-2"></span>**[SWS\_Sd\_00608]**

c

4

*Description* This API function is used by the BswM to set the requested state of the EventGroupStatus.

dIf development error detection is enabled and the Service Discovery module has not been initialized using Sd\_Init(), the Sd\_ConsumedEventGroupSetState function shall raise the development error code SD\_E\_UNINIT and the Sd\_ConsumedEventGroup

dIf ConsumedEventGroupSetState has an undefined value, the Service Discovery

In case development error detection is enabled, the Service Discovery module shall

dIf the parameter SdConsumedEventGroupHandleId has an invalid value, the Service Discovery module shall not store the requested mode and return E\_NOT\_OK. In case development error detection is enabled, the Service Discovery module shall addition-

116 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

module shall not store the requested mode and return E\_NOT\_OK.

additionally raise the development error code SD\_E\_INV\_MODE.c

The state the EventGroup shall be set to.

E\_NOT\_OK: State not accepted

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* Sd.h

<span id="page-115-2"></span>**[SWS\_Sd\_00469]**

<span id="page-115-0"></span>**[SWS\_Sd\_00470]**

<span id="page-115-1"></span>**[SWS\_Sd\_00609]**

c

*Sync/Async* Asynchronous *Reentrancy* Reentrant

SdConsumedEventGroup

ConsumedEventGroup

*Return value* Std\_ReturnType E\_OK: State accepted

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-17-12) [SRS\\_BSW\\_00487](#page-17-16)

SetState function shall return E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-16-11)

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-16-11)

ally raise the development error code SD\_E\_INV\_ID.c

*Parameters (in)* ID to identify the Consumed Eventgroup

HandleId

State

<span id="page-116-0"></span>**8.3.6 Sd\_LocalIpAddrAssignmentChg**

*Service Name* Sd\_LocalIpAddrAssignmentChg

)

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Sd.h

<span id="page-116-3"></span>**[SWS\_Sd\_00471]**

<span id="page-116-1"></span>**[SWS\_Sd\_00472]**

<span id="page-116-2"></span>**[SWS\_Sd\_00610]**

E\_INV\_ID.c

*Parameters (in)*

c

*Sync/Async* Synchronous

*Syntax* void Sd\_LocalIpAddrAssignmentChg (

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-17-12) [SRS\\_BSW\\_00487](#page-17-16)

function shall return without further action.c

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-16-11)

not store the requested mode and return.

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-16-11)

SoAd\_SoConIdType SoConId, TcpIp\_IpAddrStateType State

*Reentrancy* Reentrant for different SoConIds. Non Reentrant for the same SoConId.

**[SWS\_Sd\_00412] Definition of API function Sd\_LocalIpAddrAssignmentChg** d

State state of IP address assignment.

dIf development error detection is enabled and the Service Discovery module has not been initialized using Sd\_Init(), the Sd\_LocalIpAddrAssignmentChg function shall raise the development error code SD\_E\_UNINIT and the Sd\_LocalIpAddrAssignmentChg

dIf the parameter State has an undefined value, the Service Discovery module shall

In case development error detection is enabled, the Service Discovery module shall

dIf the parameter SoConId has an invalid value, the Service Discovery module shall not store the requested mode and return. In case development error detection is enabled, the Service Discovery module shall additionally raise the development error code SD\_

117 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

additionally raise the development error code SD\_E\_INV\_MODE.c

*Description* This function gets called by the SoAd if an IP address assignment related to a socket

SoConId socket connection index specifying the socket connection where the IP address assigment has changed.

connection changes (i.e. new address assigned or assigned address becomes invalid).

<span id="page-117-0"></span>**8.3.7 Sd\_SoConModeChg**

*Service ID [hex]* 0x43

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Sd.h

<span id="page-117-1"></span>**8.3.8 Sd\_ServiceGroupStart**

*Service ID [hex]* 0x44

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Sd.h

*Sync/Async* Synchronous

*Service Name* Sd\_ServiceGroupStart

*Syntax* void Sd\_ServiceGroupStart (

requested yet.

)

*Parameters (in)*

c

c

*Sync/Async* Synchronous

*Service Name* Sd\_SoConModeChg

*Syntax* void Sd\_SoConModeChg (

)

**[SWS\_Sd\_91003] Definition of callback function Sd\_SoConModeChg** d

SoAd\_SoConIdType SoConId, SoAd\_SoConModeType Mode

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

Mode new mode

**[SWS\_Sd\_91006] Definition of API function Sd\_ServiceGroupStart** d

*Parameters (in)* ServiceGroupId Id of SdServiceGroup to be started

[Sd\\_ServiceGroupIdType](#page-109-3) ServiceGroupId

*Reentrancy* Reentrant for different SdServiceGroupS. Non reentrant for the same SdServiceGroup.

*Description* Starts a preconfigured SdServiceGroup. For example, OfferService entries will be sent out after

118 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

the call of Sd\_ServiceGroupStart() for all ServerServives of a SdServiceGroup, which are not

SoConId socket connection index specifying the socket connection with the

mode change.

*Description* Notification about a SoAd socket connection state change, e.g. socket connection gets online

<span id="page-118-0"></span>**8.3.9 Sd\_ServiceGroupStop**

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Sd.h

<span id="page-118-1"></span>**8.3.10 Sd\_AclUpdate**

*Status:* DRAFT

*Service ID [hex]* 0x46

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

*Upstream requirements:* [SRS\\_Eth\\_00165](#page-20-2)

*Service Name* Sd\_AclUpdate (draft)

*Syntax* Std\_ReturnType Sd\_AclUpdate (

)

c

d

*Sync/Async* Synchronous

*Service Name* Sd\_ServiceGroupStop

*Syntax* void Sd\_ServiceGroupStop (

)

**[SWS\_Sd\_91007] Definition of API function Sd\_ServiceGroupStop** d

*Parameters (in)* ServiceGroupId Id of SdServiceGroup to be stopped

not requested by another SdServiceGroup.

<span id="page-118-2"></span>**[SWS\_Sd\_91010] Definition of API function Sd\_AclUpdate**

uint16 SdServiceId, uint16 ServiceInstanceId,

[Sd\\_AclUpdateType](#page-110-4) RequestType

*Reentrancy* Reentrant for different ServiceIds. Non reentrant for the same ServiceId. SdServiceId The service ID.

ServiceInstanceId The service instance ID.

const TcpIp\_SockAddrType\* RemoteAddrPtr,

[Sd\\_ServiceGroupIdType](#page-109-3) ServiceGroupId

*Reentrancy* Reentrant for different SdServiceGroupS. Non reentrant for the same SdServiceGroup.

*Description* Stops a preconfigured SdServiceGroup. For example, StopOfferService entries will be sent out

after the call of Sd\_ServiceGroupStop() for all ServerServices of a SdServiceGroup, which are

RemoteAddrPtr The IP address to be added to or removed from this service ACL.

RequestType The type of the update request (add or remove from providers or

consumers ACL).

5

119 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

4

*Description* Update Service ACL SdClientServiceAllowedProviders or SdServerServiceAllowedConsumers

<span id="page-119-1"></span>**[SWS\_Sd\_91011] Definition of API function Sd\_RequestRoutingGroupEnable**

SoAd\_RoutingGroupIdType RoutingGroupId

RoutingGroupId routing group identifier

*Description* Callback function, which will be provided to SoAd to be able to trigger the ACL policy check or explicitly grant access on the received Method call request

120 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

PduHeaderID a combination of service ID and method ID

SoConId socket connection index specifying the socket connection on which the PDUs has been received

E\_NOT\_OK: Request denied

depending on Client or Server service by adding or removing this IP address.

E\_NOT\_OK: ACL update failed

*Return value* Std\_ReturnType E\_OK: ACL has been updated.

**Tags:** atp.Status=draft

<span id="page-119-0"></span>**8.3.11 Sd\_RequestRoutingGroupEnable**

*Service Name* Sd\_RequestRoutingGroupEnable (draft)

)

*Syntax* Std\_ReturnType Sd\_RequestRoutingGroupEnable ( uint32 PduHeaderID, SoAd\_SoConIdType SoConId,

*Return value* Std\_ReturnType E\_OK: Request accepted

**Tags:** atp.Status=draft

*Available via* Sd.h

*Status:* DRAFT

*Service ID [hex]* 0x47

*Parameters (inout)* None *Parameters (out)* None

*Available via* Sd.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Upstream requirements:* [SRS\\_Eth\\_00163](#page-20-3)

c

d

c

<span id="page-120-0"></span>**8.3.12 Sd\_AclCheckEnable**

d

c

*Upstream requirements:* [SRS\\_Eth\\_00165](#page-20-2)

*Service Name* Sd\_AclCheckEnable

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None

*Available via* Sd.h

<span id="page-120-2"></span>**8.4.1 Sd\_RxIndication**

*Service ID [hex]* 0x42

*Sync/Async* Synchronous

<span id="page-120-1"></span>**8.4 Callback notifications**

*Service Name* Sd\_RxIndication

*Syntax* void Sd\_RxIndication (

)

This is a list of functions provided for other modules.

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* Std\_ReturnType Sd\_AclCheckEnable (

boolean EnableAcl

<span id="page-120-3"></span>**[SWS\_Sd\_91012] Definition of API function Sd\_AclCheckEnable**

*Return value* Std\_ReturnType E\_OK: ACL is Enabled/Disabled correctly.

**[SWS\_Sd\_00129] Definition of callback function Sd\_RxIndication** d

const PduInfoType\* PduInfoPtr

5

121 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

*Description* Enabling or Disabling ACL policy check for all service instance

*Parameters (in)* EnableAcl TRUE: Enable ACL policy check. FALSE: Disable ACL policy check.

E\_NOT\_OK: Enabling/Disabling ACL failed

to a buffer (SduDataPtr) containing the PDU, and the MetaData

4

dIf development error detection is enabled and the Service Discovery module has not been initialized using Sd\_Init(), the Sd\_RxIndication function shall raise the development error code SD\_E\_UNINIT and the Sd\_RxIndication function shall return without

dIf RxPduId has an undefined value, the Service Discovery module shall discard the

In case development error detection is enabled, the Service Discovery module shall

dIf development error detection is enabled: The function shall check parameter Pdu InfoPtr for being a null pointer. In this case, the function shall raise the development

The following functions are called directly by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non-

122 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

*Description* Indication of a received PDU from a lower layer communication interface module.

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-17-12) [SRS\\_BSW\\_00487](#page-17-16)

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-16-11) [SRS\\_BSW\\_00369](#page-16-13)

additionally raise the development error code SD\_E\_INV\_ID.c

error SD\_E\_PARAM\_POINTER and return without further action.c

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-16-11) [SRS\\_BSW\\_00480](#page-17-15)

message and return without further action.

<span id="page-121-0"></span>**8.5 Scheduled functions**

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Sd.h

<span id="page-121-3"></span>**[SWS\_Sd\_00473]**

further action.c

<span id="page-121-1"></span>**[SWS\_Sd\_00474]**

<span id="page-121-2"></span>**[SWS\_Sd\_00475]**

reentrant.

c

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

related to the RoutingGroup specified by parameter id only on the socket connection identified by SoCon

<span id="page-122-0"></span>**8.5.1 Sd\_MainFunction**

*Service ID [hex]* 0x06 *Description* –

<span id="page-122-3"></span>**[SWS\_Sd\_00131]**

c

*Available via* SchM\_Sd.h

prozess the Rx and Tx data path.c

<span id="page-122-1"></span>**8.6 Expected interfaces**

<span id="page-122-2"></span>**8.6.1 Mandatory Interfaces**

the module.

*Service Name* Sd\_MainFunction

*Syntax* void Sd\_MainFunction (

void )

*Upstream requirements:* [SRS\\_BSW\\_00373,](#page-16-7) [SRS\\_BSW\\_00432](#page-17-17)

In this chapter, all interfaces required from other modules are listed.

*API Function Header File Description*

**[SWS\_Sd\_00130] Definition of scheduled function Sd\_MainFunction** d

dThe Sd\_MainFunction shall update all counters, timers, states and phases and

This chapter defines all interfaces, which are required to fulfill the core functionality of

<span id="page-122-4"></span>**[SWS\_Sd\_00133] Definition of mandatory interfaces required by module Sd** d

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

SoAd\_DisableSpecificRouting SoAd.h Disables routing of a group of PDUs in the SoAd

5

123 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Id.

related to the RoutingGroup specified by parameter id only on the socket connection identified by SoCon

actually used for the SoAd socket connection specified by SoConId, the netmask and default

controller used by the SoAd socket connection

actually used for the SoAd socket connection

by the parameter id on the socket connection specified by SoConId after requesting the data from

socket connection is possible for a dedicated remote address. It includes that the socket connection is bound to a socket, a physical address is available for the requested remote address and if a security association is configured that a secured connection

and port) of the specified socket connection shall be released, i.e. set back to the configured remote

and port) of the specified socket connection shall be

4

Id.

router

specified by SoConId.

specified by SoConId

specified by SoConId.

the related upper layer.

is already established.

address setting.

set.

SoAd\_EnableSpecificRouting SoAd.h Enables routing of a group of PDUs in the SoAd

SoAd\_GetLocalAddr SoAd.h Retrieves the local address (IP address and port)

SoAd\_GetPhysAddr SoAd.h Retrieves the physical source address of the EthIf

SoAd\_GetRemoteAddr SoAd.h Retrieves the remote address (IP address and port)

SoAd\_IfSpecificRoutingGroupTransmit SoAd.h Triggers the transmission of all If-TxPDUs identified

SoAd\_IsConnectionReady SoAd.h API allows to check if a communication over this

SoAd\_ReleaseRemoteAddr SoAd.h By this API service the remote address (IP address

SoAd\_SetRemoteAddr SoAd.h By this API service the remote address (IP address

This chapter defines all interfaces, which are required to fulfill an optional functionality

124 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SoAd\_GetSoConMode SoAd.h Returns current state of the socket connection

SoAd\_IfTransmit SoAd.h Requests transmission of a PDU.

c

<span id="page-123-0"></span>**8.6.2 Optional Interfaces**

of the module.

*API Function Header File Description*

current state of the Client Service (available/down).

current status of the Consumed Eventgroup

current status of the EventHandler (requested/

by the parameter id after requesting the data from

used for the socket connection specified by SoConId

which shall be used for the socket connection

connection index of the SoAdSocketConnection Group where the specified remote address (IP address and port) is set or assign the remote address to an unused socket connection from the

specified by SoConId is initiated.

same SoAdSocketConnectionGroup.

BswM\_Sd.h Function called by Service Discovery to indicate

(available/down).

released).

by SoConId.

by SoConId.

is released.

specified TxPduId.

the related upper layer.

<span id="page-124-0"></span>**[SWS\_Sd\_00134] Definition of optional interfaces requested by module Sd** d

BswM\_Sd\_ClientServiceCurrentState BswM\_Sd.h Function called by Service Discovery to indicate

BswM\_Sd\_EventHandlerCurrentState BswM\_Sd.h Function called by Service Discovery to indicate

SoAd\_CloseSoCon SoAd.h This service closes the socket connection specified

SoAd\_IfRoutingGroupTransmit SoAd.h Triggers the transmission of all If-TxPDUs identified

SoAd\_OpenSoCon SoAd.h This service opens the socket connection specified

SoAd\_ReleaseIpAddrAssignment SoAd.h By this API service the local IP address assignment

SoAd\_RequestIpAddrAssignment SoAd.h By this API service the local IP address assignment

125 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SoAd\_SetUniqueRemoteAddr SoAd.h This API service shall either return the socket

SoAd\_GetSoConId SoAd.h Returns socket connection index related to the

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

BswM\_Sd\_ConsumedEventGroup

CurrentState

c

<span id="page-125-0"></span>**8.6.3 Configurable Interfaces**

**out>** d

<span id="page-125-1"></span>**8.6.3.1 Sd\_CapabilityRecordMatchCallout**

*Service Name* <SdCapabilityRecordMatchCallout>

)

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* Sd\_Externals.h

configuration element.

c

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* boolean <SdCapabilityRecordMatchCallout> ( PduIdType pduID, uint8 type, uint16 serviceID, uint16 instanceID, uint8 majorVersion, uint32 minorVersion,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

receivedConfigOptionPtr

configuredConfigOption

Array

PtrArray

**[SWS\_Sd\_91001] Definition of callout function <SdCapabilityRecordMatchCall-**

[const Sd\\_ConfigOptionStringType\\*](#page-109-4) receivedConfigOptionPtrArray, [const Sd\\_ConfigOptionStringType\\*](#page-109-4) configuredConfigOptionPtrArray

pduID ID of the received I-PDU (used to to distinguish between different

type Content of the Type field of the received entry (see section 7.3.8) serviceID Content of the Service ID field of the received entry (see section

instanceID Content of the Instance ID field of the received entry (see section

NULL\_PTR terminated array of pointers to zero-terminated configuration strings received in the incoming entry, i.e. received

NULL\_PTR terminated array of pointers to zero-terminated configuration strings configured in the local SD configuration (see

FALSE: The received configuration options do not match the

SD message (see Figure 6 - Configuration Option)

majorVersion Content of the Major Version field of the received entry (see

minorVersion Content of the Minor Version field of the received entry (see

Figure 6 - Configuration Option)

SD message match the ones configured in the local SD configuration (i.e., SdServerCapability

SD instances)

section 7.3.8)

section 7.3.8)

7.3.8)

7.3.8)

*Return value* boolean TRUE: The received configuration options match the configured ones.

*Description* This callout is invoked to determine whether the configuration options contained in a received

This callout must be configured in the SdCapabilityRecordMatchCallout container. The name of the callout functions is given by the SdCapabilityRecordMatchCalloutName

126 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Record or SdClientCapabilityRecord).

configured ones.

<span id="page-126-0"></span>**9 Sequence diagrams**

<span id="page-126-1"></span>**9.1 CLIENT / SERVER: Sd\_RxIndication**

**Figure 9.1: Sequence CLIENT / SERVER: Sd\_RxIndication**

127 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

«module» SoAd

<span id="page-127-0"></span>**9.2 SERVER: Response Behavior**

«module» Sd

alt over received entries [entry==FindService]

[entry==SubscribeEventgroup]

[entry==StopSubscribeEventgroup]

opt if client is subscribed

removeClientFromFanOut()

**Figure 9.2: Sequence SERVER: Response Behavior**

128 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

sendTime="now")

buildSubscribeAckEntry()

addClientToFanOut()

addToSendQueue(dest, entry, options,

addToSendQueue(dest, entry, options, sendTime="now"+delay)

SdServerTimerRequestResponseMaxDelay)

determineRequestResponseDelay(SdServerTimerRequestResponseMinDelay,

disassembleIncomingMessage(): entries, options

[else]

opt if entry is in Main Phase and entry is available

buildOfferServiceEntry()

opt if eventgroup entry is available

-- 

 - - --

 

 


 -

 

«module» SoAd

<span id="page-128-0"></span>**9.3 CLIENT: Response Behavior**

opt Service contains TCP and SoCon not set up yet

updateState()

opt Service contains UDP and SoCon not set up yet

loop over all active Eventgroups of this service instance

SdServerTimerRequestResponseMaxDelay)

buildSubscribeEventgroupEntry()

DisableRoutingForServiceAndEventgroups

updateStateOfServiceAndRelatedEventgroups()

determineRequestResponseDelay(SdServerTimerRequestResponseMinDelay,

SoAd\_EnableSpecificRouting(SdConsumedEventGroupMulticastActivationRef, SoConId)

**Figure 9.3: Sequence CLIENT: Response Behavior**

129 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SoAd\_RequestIpAddrAssignment(SoConId)

SoAd\_EnableSpecificRouting(SdClientServiceActivationRef, TcpSoConId)

SoAd\_SetUniqueRemoteAddr(SdClientServiceUdpRef, IpAddrPtr, UdpSoConId)

addToSendQueue(dest, entry, options, sendTime="Now"+delay)

SoAd\_SetUniqueRemoteAddr(SdClientServiceTcpRef, IpAddrPtr, TcpSoConId)

disassembleIncomingMessage(entries, options)

SoAd\_OpenSoCon(SdClientServiceTcpRef)

SoAd\_EnableSpecificRouting(SdClientServiceActivationRef, TcpSoConId)

opt Service contains Multicast and SoCon not set up yet

DEM\_reportError()

cleanUpSoCons()

()

«module» Sd

loop over received entries [entry==OfferService]

[entry==StopOfferService]

[entry==SubscribeEventgroupAck]

[entry==SubscribeEventgroupNack]

[else]

«module» SoAd

<span id="page-129-0"></span>**9.4 SERVER: buildOfferServiceEntry**

opt SdServerServiceUdpRef exists

opt SdServerServiceTcpRef exists

opt SdServerCapability and/or SdInstanceHostname exists

buildConfigurationOption()

buildEndpointOptionTcp(LocalAddrPtr)

buildEndpointOptionUdp(LocalAddrPtr)

--

buildOfferServiceEntry()

 

 


 -

SoAd\_GetLocalAddr(Std\_ReturnType, SoAd\_SoConIdType, TcpIp\_SockAddrType\*, uint8\*, TcpIp\_SockAddrType\*)

SoAd\_GetLocalAddr(Std\_ReturnType, SoAd\_SoConIdType, TcpIp\_SockAddrType\*, uint8\*, TcpIp\_SockAddrType\*)

 

 --

**Figure 9.4: Sequence SERVER: buildOfferServiceEntry**

130 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

 

«module» Sd

 -
-

 

<span id="page-130-0"></span>**9.5 CLIENT: buildSubscribeEventgroupEntry**

SoAd\_GetLocalAddr(UdpSoConId)

SoAd\_EnableSpecificRouting(SdConsumedEventGroupUdpActivationRef, UdpSoConId)

SoAd\_GetLocalAddr(TcpSoConId)

SoAd\_EnableSpecificRouting(SdConsumedEventGroupTcpActivationRef, TcpSoConId)

**Figure 9.5: Sequence CLIENT: buildSubscribeEventgroupEntry**

131 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

buildEndpointOptionTcp(LocalAddrPtr)

buildEndpointOptionUdp(LocalAddrPtr)

«module» SoAd

> --

- 
-

-

-

  - 

-

 -
-

 - 

 

 

«module» Sd

opt Routing not active

opt Routing not active

opt SdConsumedEventGroupUdpActivationRef exists

opt SdConsumedEventGroupTcpActivationRef exists

opt SdClientCapability and/or SdInstanceHostname exists

buildSubscribeEventgroupEntry()

buildConfigurationOption()

AUTOSAR CP R24-11

  - 

 

<span id="page-131-0"></span>**9.6 SERVER: buildSubscribeEventgroupAckEntry**

SoAd\_Info::SoAd\_GetRemoteAddr(return, SoConId, IpAddrPtr)

«module» SoAd

**Figure 9.6: Sequence CLIENT: buildSubscribeEventgroupAckEntry**

«module» SoAd

> - - -

-

 - -

 -

 --

 - - - - - 

 

-

 

 -

 

 - 

 -

 -

---

--

 -

 

 -

  ---

 

«module» Sd

opt SdEventHandlerMulticast exists

opt SdServerCapabilityRecord exists

«module» Sd

[multicast entries]

alt [unicast entries] buildMulticastOption()

buildConfigurationOption()

buildSubscribeEventgroupAckEntry()

<span id="page-131-1"></span>**9.7 CLIENT / SERVER: TransmitSdMessage**

SoAd\_SetRemoteAddr(unicastAddress)

SoAd\_SetRemoteAddr(destination)

SoAd\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

**Figure 9.7: Sequence CLIENT / SERVER: TransmitSdMessage**

132 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SoAd\_GetLocalAddr(multicastSoConId): destination

combineEntriesAndOptionsToSdMessage(entries, options)

<span id="page-132-0"></span>**9.8 SERVER: AddClientToFanOut**

«module» BswM

SWC (Server)

opt [numOfSubs==0]

-

 

«module» Sd

loop Find SoConId in SoCons

alt if SoCon not found

addToSendQueue()

buildSubscribeNackEntry()

exit()

rememberSoConId()

checkIfAddrMatches()

TcpIp\_SockAddrType\*)

numOfSubs++()

[TCP]

[UDP]

alt

BswM\_Sd\_EventHandlerCurrentState( )

opt if no SoConId is known for client and eventgroup (first for TCP, then for UDP)

SoAd\_GetRemoteAddr(Std\_ReturnType, SoAd\_SoConIdType,

SD\_EVENTGROUP\_REQUESTED\_AND\_AVAILABLE

[MulticastThreshhold==0 || numOfSubs<MulticastThreshhold]

loop over all subscribed clients (new client needs only Activate)

>SdEventActivationRef, SoConId)

**Figure 9.8: Sequence SERVER: AddClientToFanOut**

133 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

>SdEventTriggeringRef, UdpSoConId)

SdEventHandlerMulticast->SdMulticastEventSoConRef)

SoAd\_EnableSpecificRouting(SdEventHandlerMulticast->SdEventActivationRef,

SoAd\_IfSpecificRoutingGroupTransmit(SdEventHandlerUdp-

SoAd\_DisableSpecificRouting(SdEventHandlerUdp--

SoAd\_EnableSpecificRouting(SdEventHandlerUdp->SdEventActivationRef, SoConId)

SoAd\_IfSpecificRoutingGroupTransmit(SdEventHandlerTcp->SdEventTriggeringRef, TcpSoConId)

SoAd\_SetUniqueRemoteAddr( )

SoAd\_EnableSpecificRouting(SdEventHandlerTcp->SdEventActivationRef, TcpSoConId)

[numOfSubs==MulticastThreshhold]

AUTOSAR CP R24-11

«module» SoAd

> --

- 
 -

 

> --

> --

 - 

 

-

 

 

 

 

<span id="page-133-0"></span>**9.9 SERVER: Start**

Server == DOWN

 

 

!

"

#

\$%

'\*

\$% ##-

' !)

' !(

"

loop Send cyclic Offer Messages -

-

-

###-

 & ##-

> ' " ###-

> > "

##-

& ##-

& ##-

Server == AVAILABLE

SWC (Server) «module»

"Available"()

BswM

«module» Sd

SD\_SERVER\_SERVICE\_DOWN

SD\_SERVER\_SERVICE\_AVAILABLE seq Initial Wait Phase

seq DOWN

Sd\_ServerServiceSetState(SdServerServiceHandleId, SD\_SERVER\_SERVICE\_AVAILABLE)

opt LocalIPAddrAssignment==TCPIP\_IPADDR\_STATE\_ASSIGNED

SdServerTimerInitialOfferDelayMax)

calculateInitialWaitTimer(SdServerTimerInitialOfferDelayMin,

SoAd\_OpenSoCon(SoConId)

check HandleID()

update State()

critical : Send combined with other entries and options

addToSendQueue(dest, entry, options, sendTime)

buildOfferServiceEntry()

initialWaitTimerExpired()

startTimer(initialWait)

critical : Send combined with other entries and options

buildOptionsAndEntries()

**Figure 9.9: Sequence configuration variants SERVER: Start**

134 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

buildOfferServiceEntryAndOptions()

addToSendQueue(dest, entry, options, sendTime)

addToSendQueue(dest, entry, options, sendTime)

opt SdServerTimerInitialOfferRepetitionMax > 0

seq Repetition Phase loop e.g. 30ms, 60ms, 120ms

seq Main Phase

AUTOSAR CP R24-11

 

Sd\_RxIndication(PduIdType, const PduInfoType\*)

 

addToSendQueue(dest, entry, options, sendTime)

Sd\_RxIndication(PduIdType, const PduInfoType\*)

Sd\_RxIndication(PduIdType, const PduInfoType\*)

addToSendQueue(dest, entry, options, sendTime)

<span id="page-134-0"></span>**9.10 CLIENT: Start**

-

 

-

-

-

-

 -

#  ./

ModeSwitch(AVAILABLE)

) -

) -

SWC (Client) «module»

"Requested"()

BswM

Client == RELEASED SD\_CLIENT\_SERVICE\_RELEASED

Client == REQUESTED SD\_CLIENT\_SERVICE\_REQUESTED

 !

& !%'

( -

" # %

" # \*\$

!

" #\$

" #\$%

 

 !

«module» Sd

Sd\_ClientServiceSetState(ClientServiceHandleId, SD\_CLIENT\_SERVICE\_REQUESTED)

seq Initial Wait Phase

update State()

startTimer(InitialWait)

check HandleID()

seq Repetition Phase

seq Main Phase [Offer NOT received]

SD\_CLIENT\_SERVICE\_REQUESTED\_AND\_AVAILABLE

**Figure 9.10: Sequence CLIENT: Start**

135 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

BswM\_Sd\_ClientServiceCurrentState(SdClientServiceHandleId,

SD\_CLIENT\_SERVICE\_AVAILABLE)

loop e.g. 30ms, 60ms, 120ms

[Offer received]  +, -

buildFindEventgroupEntry()

buildFindEventgroupEntry()

timeExpired(InitialWait)

AUTOSAR CP R24-11

<span id="page-135-0"></span>**9.11 ACL: Service Offer**

SOME/IP-ACL check()

<span id="page-135-1"></span>**9.12 ACL: SubscribeEventgroup**

SOME/IP-ACL check()

«module» Sd

SoAd\_EnableSpecificRouting(SdClientServiceActivationRef, TcpSoConId)

SoAd\_EnableSpecificRouting(SdConsumedEventGroupTcpActivationRef, TcpSoConId)

**Figure 9.11: ACL check Sequence for Service Offer**

SoAd\_EnableSpecificRouting(SdEventHandlerTcp->SdEventTriggeringRef, TcpSoConId)

**Figure 9.12: ACL check Sequence for SubscribeEventgroup**

136 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SoAd\_EnableSpecificRouting(SdEventHandlerTcp->SdEventActivationRef, TcpSoConId)

Sd\_RxIndication: [entry==SubscribeEventgroup]()

SoAd\_IsConnectionReady(SoConId, RemoteAddrPtr)

SoAd\_IsConnectionReady(SoConId, RemoteAddrPtr)

SoAd\_SetUniqueRemoteAddr(SdClientServiceTcpRef, IpAddPtr, TcpSoConId)

Sd\_RxIndication[entry==OfferService]()

«module» Sd

AUTOSAR CP R24-11

«module» SoAd

<span id="page-136-0"></span>**9.13 ACL: Method call request**

SOME/IP-ACL check()

Sd\_RequestRoutingGroupEnable(PduHeaderID, SoConId, RoutingGroupId)

SoAd\_IsConnectionReady(SoConId, RemoteAddrPtr)

SoAd\_EnableSpecificRouting(SdServerServiceActivationRef, TcpSoConId)

**Figure 9.13: ACL check Sequence for Method Call Request**

137 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

«module» Sd

AUTOSAR CP R24-11

<span id="page-137-0"></span>**10 Configuration specification**

*Upstream requirements:* [SRS\\_BSW\\_00159](#page-16-14)

*Upstream requirements:* [SRS\\_Eth\\_00069](#page-18-15)

*Upstream requirements:* [SRS\\_Eth\\_00069](#page-18-15)

<span id="page-137-1"></span>**10.1 How to read this chapter**

SD.

<span id="page-137-2"></span>**[SWS\_Sd\_00135]**

<span id="page-137-3"></span>**[SWS\_Sd\_00136]**

<span id="page-137-4"></span>**[SWS\_Sd\_00459]**

<span id="page-137-5"></span>**[SWS\_Sd\_00460]**

by Socket Adaptor.c

SWS\_BSWGeneral.

system configuration time.c

mode shall be activated.c

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-137-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-138-0) specifies the structure (containers) and the parameters of the module

dThe configuration tool shall check the consistency of the configuration parameters at

dFor all SD messages sent and received via the Socket Adaptor module, the header

dFor all SD messages sent and received via the Socket Adaptor module, the *SoAdTx-PduHeaderId* and the *SoAdRxPduHeaderId* shall be set to 0xFFFF8100 respectively

**Note:** This ensures that the SoAd creates the first part of the SOME/IP header (32bit Message ID followed by a 32bit Length field) as needed for SOME/IP-SD. The remain-

For details refer to the chapter 10.1 "Introduction to configuration specification" in

138 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

der of the SD messages is created by this module (see chapter [7.3\)](#page-33-0).

intend to leave Chapter [10.1](#page-137-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-208-0) specifies published information of the module SD.

*Upstream requirements:* [SRS\\_BSW\\_00393,](#page-16-15) [SRS\\_BSW\\_00167](#page-16-16)

dThe Service Discovery module shall support tool based configuration.c

<span id="page-138-0"></span>**10.2 Containers and configuration parameters**

**[ECUC\_SD\_00001] Definition of EcucModuleDef Sd** d

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the Service Discovery module.

**Module Name** Sd

**Post-Build Variant Support** true

<span id="page-138-1"></span>**10.2.1 Sd**

**Included Containers**

c

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation specific.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[SdConfig](#page-148-0) 1 This container contains the configuration parameters and sub

[SdGeneral](#page-140-1) 1 This container lists the general configuration parameters for the

139 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Service Discovery module.

<span id="page-138-2"></span>containers of the AUTOSAR Service Discovery module.

Pdu: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

+destination +destination

SdRxPduId: EcucIntegerParamDef min = 0 max = 65535

SdTxPduRef: EcucReferenceDef

SdRxPduRef: EcucReferenceDef

SdRxPduRef: EcucReferenceDef

SdRxPduId: EcucIntegerParamDef min = 0 max = 65535

SdClientService: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdInstanceLocalAdressCheckLength: EcucIntegerParamDef

SD\_E\_MALFORMED\_MSG: EcucReferenceDef

SD\_E\_SUBSCR\_NACK\_RECV: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

+destination

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true SD\_E\_OUT\_OF\_RES: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

min = 0 max = 128 lowerMultiplicity = 0 upperMultiplicity = 1

SdConfig: EcucParamConfContainerDef

Sd: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

SdInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+container

SdServerService: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdInstanceUnicastRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

SdInstanceMulticastRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

SdInstanceTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

SdServiceGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

+parameter

+subContainer

+subContainer

SdServerTimer: EcucParamConfContainerDef lowerMultiplicity = 0

> SdInstanceHostname: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

SdInstanceDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

DemEventId: EcucIntegerParamDef max = 65535 min = 1

symbolicNameValue = true

**Figure 10.1: Sd Container**

140 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

upperMultiplicity = \* SdClientTimer:

+reference

+reference

+reference

+parameter

+subContainer

+subContainer

+reference

+reference

+parameter

+parameter

+reference

+parameter

AUTOSAR CP R24-11

+destination

the security events that the SD module shall report to the IdsM in case the coresponding security related event occurs (and if Sd

standardized security events in this container can be extended

EnableSecurityEventReporting is set to "true"). The

by vendor-specific security events.

<span id="page-140-0"></span>**10.2.2 SdGeneral**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Container Name** SdGeneral **Parent Container** [Sd](#page-138-2)

**[ECUC\_SD\_00002] Definition of EcucParamConfContainerDef SdGeneral** d

**Description** This container lists the general configuration parameters for the Service Discovery

[SdSecurityEventRefs](#page-143-4) 1 Container for the references to IdsMEvent elements representing

<span id="page-140-3"></span>**[ECUC\_SD\_00006] Definition of EcucBooleanParamDef SdDevErrorDetect** d

<span id="page-140-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

141 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

<span id="page-140-1"></span>module.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** SdDevErrorDetect **Parent Container** [SdGeneral](#page-140-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name Multiplicity ECUC ID**

[SdDevErrorDetect](#page-140-2) 1 [\[ECUC\\_SD\\_00006\]](#page-140-3) [SdEnableAclPolicyCheck](#page-141-0) 1 [\[ECUC\\_Sd\\_00146\]](#page-141-2) [SdEnableSecurityEventReporting](#page-141-1) 1 [\[ECUC\\_Sd\\_00157\]](#page-141-3) [SdMainFunctionCycleTime](#page-142-0) 1 [\[ECUC\\_SD\\_00008\]](#page-142-1) [SdSetRemAddrOfClientRxMulticastSoCon](#page-142-2) 1 [\[ECUC\\_SD\\_00139\]](#page-142-3) [SdSubscribeEventgroupRetryEnable](#page-143-0) 1 [\[ECUC\\_SD\\_00131\]](#page-143-1) [SdVersionInfoApi](#page-143-2) 1 [\[ECUC\\_SD\\_00007\]](#page-143-3)

<span id="page-141-2"></span>**[ECUC\_Sd\_00146] Definition of EcucBooleanParamDef SdEnableAclPolicyCheck**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-141-3"></span>**[ECUC\_Sd\_00157] Definition of EcucBooleanParamDef SdEnableSecurityEvent**

**Pre-compile time** X All Variants

*Status:* DRAFT

**Parameter Name** SdEnableAclPolicyCheck

**Type** EcucBooleanParamDef

**Description** Switches the Sd AclPolicy check:

**Parameter Name** SdEnableSecurityEventReporting

**Type** EcucBooleanParamDef

**Description** Switches the reporting of security events to the IdsM:

<span id="page-141-1"></span>• true: reporting is enabled. • false: reporting is disabled.

**Link time** –

**Post-build time** –

142 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-141-0"></span>• true: feature is enabled. • false: feature is disabled. **Tags:** atp.Status=draft

**Parent Container** [SdGeneral](#page-140-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [SdGeneral](#page-140-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

d

c

c

**Reporting** d

<span id="page-142-1"></span>**[ECUC\_SD\_00008] Definition of EcucFloatParamDef SdMainFunctionCycleTime**

**Description** This parameter defines the cycle time in seconds of the periodic calling of Sd main

**Link time** –

**Post-build time** –

<span id="page-142-3"></span>**[ECUC\_SD\_00139] Definition of EcucBooleanParamDef SdSetRemAddrOfClient**

**Description** If SdSetRemAddrOfClientRxMulticastSoCon is set to TRUE, the Service Discovery

<span id="page-142-2"></span>module shall choose an multicast socket connection which match to the received Endpoint option of the corresponding OfferService. If no particular socket connection exist, then an unused socket connection with its remote address set to wildcard shall be used and the remote address shall be updated accordingly. If SdSetRemAddrOfClient RxMulticastSoCon is set to FALSE, the Service Discovery shall choose an unused socket connection with its remote address set to wildcard and skip to update the

Note: setting SdSetRemAddrOfClientRxMulticastSoCon to FALSE supports the re-use of a multicast socket connection for multiple ClientServices which are located on the same ECU and subscribed to ServerServices which are located on different ECUs. The configuration of the ECU where the ClientServices are located, could be simplified by only configuring one socket connection within the multicast socket connection group.

dependency: If SdSetRemAddrOfClientRxMulticastSoCon is set to FALSE, then all affected Socket Connections shall set SoAdSocketMsgAcceptanceFilterEnabled to FALSE. Please note, a socket connection with SoAdSocketMsgAcceptanceFilter Enabled set to FALSE, accept all received events without checking the remote source

remote address, i.e. the wildcard for the remote address is kept.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

143 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

address.

**Pre-compile time** X All Variants

**Parameter Name** SdMainFunctionCycleTime

**Type** EcucFloatParamDef

<span id="page-142-0"></span>function.

**Parameter Name** SdSetRemAddrOfClientRxMulticastSoCon

**Parent Container** [SdGeneral](#page-140-1)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [SdGeneral](#page-140-1)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**RxMulticastSoCon** d

d

c

<span id="page-143-1"></span>**[ECUC\_SD\_00131] Definition of EcucBooleanParamDef SdSubscribeEventgroup**

**Description** Switch to enable or disable the retry functionality to subscribe to Eventgroups of Server

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-143-0"></span>Services with TTL set to 0xFFFFFF.

**Link time** –

<span id="page-143-2"></span>**Post-build time** –

<span id="page-143-3"></span>**[ECUC\_SD\_00007] Definition of EcucBooleanParamDef SdVersionInfoApi** d

**Link time** –

**Post-build time** –

<span id="page-143-5"></span>**[ECUC\_Sd\_00150] Definition of EcucParamConfContainerDef SdSecurityEvent**

**Description** Container for the references to IdsMEvent elements representing the security events

144 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

security events.

<span id="page-143-4"></span>that the SD module shall report to the IdsM in case the coresponding security related

event occurs (and if SdEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

**Parameter Name** SdSubscribeEventgroupRetryEnable

**Parent Container** [SdGeneral](#page-140-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Refs** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** SdVersionInfoApi **Parent Container** [SdGeneral](#page-140-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** SdSecurityEventRefs

**Parent Container** [SdGeneral](#page-140-1)

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Description** Enables and disables the version info API.

**RetryEnable** d

0..1 [\[ECUC\\_Sd\\_00152\]](#page-144-1)

<span id="page-144-0"></span>0..1 [\[ECUC\\_Sd\\_00153\]](#page-144-3)

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

[RIPTION](#page-144-0)

[EST](#page-144-2)

c

d

c

d

[SEV\\_SOME\\_IP\\_ACL\\_CHECK\\_FAILED\\_EVENT\\_SUBSC](#page-144-0)

[SEV\\_SOME\\_IP\\_ACL\\_CHECK\\_FAILED\\_METHOD\\_REQU](#page-144-2)

**CHECK\_FAILED\_EVENT\_SUBSCRIPTION**

**Parent Container** [SdSecurityEventRefs](#page-143-4)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**CHECK\_FAILED\_METHOD\_REQUEST**

**Parent Container** [SdSecurityEventRefs](#page-143-4)

**Description** ACL check for a method request failed.

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Parameter Name Multiplicity ECUC ID**

[SEV\\_SOME\\_IP\\_ACL\\_CHECK\\_FAILED\\_OFFER](#page-145-0) 0..1 [\[ECUC\\_Sd\\_00151\]](#page-145-1) [SEV\\_SOME\\_IP\\_SD\\_DUPLICATE\\_OFFER](#page-146-0) 0..1 [\[ECUC\\_Sd\\_00156\]](#page-146-1)

**Parameter Name** SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_EVENT\_SUBSCRIPTION

**Description** ACL check for a subscribe event group request failed. **Tags:** atp.Status=draft

**Type** Symbolic name reference to IdsMEvent

<span id="page-144-1"></span>**[ECUC\_Sd\_00152] Definition of EcucReferenceDef SEV\_SOME\_IP\_ACL\_**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_METHOD\_REQUEST

**Tags:** atp.Status=draft

<span id="page-144-3"></span>**[ECUC\_Sd\_00153] Definition of EcucReferenceDef SEV\_SOME\_IP\_ACL\_**

<span id="page-144-2"></span>5

145 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-145-1"></span>**[ECUC\_Sd\_00151] Definition of EcucReferenceDef SEV\_SOME\_IP\_ACL\_**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

146 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [SdSecurityEventRefs](#page-143-4)

**Description** ACL check for a service offer failed.

**Type** Symbolic name reference to IdsMEvent

**Multiplicity Configuration Class**

**CHECK\_FAILED\_OFFER**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Value Configuration Class**

c

d

c

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_OFFER

<span id="page-145-0"></span>**Tags:** atp.Status=draft

<span id="page-146-1"></span>**[ECUC\_Sd\_00156] Definition of EcucReferenceDef SEV\_SOME\_IP\_SD\_DUPLI-**

**Description** SD rejected Offer for a ServiceInstance which is already offered by a different endpoint

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

147 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Parameter Name** SEV\_SOME\_IP\_SD\_DUPLICATE\_OFFER

**Type** Symbolic name reference to IdsMEvent

<span id="page-146-0"></span>and TTL still valid. **Tags:** atp.Status=draft

**Parent Container** [SdSecurityEventRefs](#page-143-4)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**CATE\_OFFER** *Status:* DRAFT

d

c

SdEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

+destination

+destination

+destination

SdGeneral: EcucParamConfContainerDef

SdSecurityEventRefs: EcucParamConfContainerDef

+subContainer

<span id="page-147-0"></span>**10.2.3 SdConfig**

SdDevErrorDetect: EcucBooleanParamDef defaultValue = false SdVersionInfoApi: EcucBooleanParamDef defaultValue = false SdMainFunctionCycleTime: EcucFloatParamDef

min = 0 max = INF

+parameter

+parameter

+parameter

+parameter

SdSetRemAddrOfClientRxMulticastSoCon: EcucBooleanParamDef

+parameter

SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_OFFER: EcucReferenceDef

SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_EVENT\_SUBSCRIPTION: EcucReferenceDef

+reference +destination

SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_METHOD\_REQUEST: EcucReferenceDef

SEV\_SOME\_IP\_SD\_DUPLICATE\_OFFER: EcucReferenceDef

**Figure 10.2: SdGeneral Container**

**[ECUC\_SD\_00003] Definition of EcucParamConfContainerDef SdConfig** d

148 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SdSubscribeEventgroupRetryEnable: EcucBooleanParamDef defaultValue = false

defaultValue = true

SdEnableAclPolicyCheck: EcucBooleanParamDef defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+parameter

+parameter

AUTOSAR CP R24-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

whether the configuration options contained in the entries of a received SD message match the capability record elements configured in SdServerCapabilityRecord or SdClientCapability

<span id="page-148-0"></span>**Container Name** SdConfig **Parent Container** [Sd](#page-138-2)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Ref**

d

c

*Status:* DRAFT

**Description** This container contains the configuration parameters and sub containers of the AUTOSAR Service Discovery module.

[SdCapabilityRecordMatchCallout](#page-149-1) 0..\* Callout that is invoked by the Sd implementation to determine

Record. [SdInstance](#page-151-1) 0..\* This container represents an instance of the SD; i.e. the SD

[SdServiceGroup](#page-150-1) 0..\* This container represents a group of ClientServices and Server

<span id="page-148-2"></span>**[ECUC\_Sd\_00154] Definition of EcucReferenceDef SdAclCheckBlockDescriptor**

**Description** Reference to the Nvm block description in the Nvm module configuration in which the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

149 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

configuration for a certain link.

Services, respectively.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** SdAclCheckBlockDescriptorRef

<span id="page-148-1"></span>Acl will be stored. **Tags:** atp.Status=draft

**Type** Symbolic name reference to NvMBlockDescriptor

**Parent Container** [SdConfig](#page-148-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

[SdAclCheckBlockDescriptorRef](#page-148-1) 0..1 [\[ECUC\\_Sd\\_00154\]](#page-148-2)

<span id="page-149-0"></span>**10.2.4 SdCapabilityRecordMatchCallout**

**Container Name** SdCapabilityRecordMatchCallout

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** SdCapabilityRecordMatchCalloutName **Parent Container** [SdCapabilityRecordMatchCallout](#page-149-1)

**Type** EcucFunctionNameDef

[SdCapabilityRecordMatchCalloutName](#page-149-2) 1 [\[ECUC\\_SD\\_00125\]](#page-149-3)

**RecordMatchCallout** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**MatchCalloutName** d

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Parent Container** [SdConfig](#page-148-0)

**Post-Build Variant Multiplicity** false

**[ECUC\_SD\_00124] Definition of EcucParamConfContainerDef SdCapability**

**Description** Callout that is invoked by the Sd implementation to determine whether the configuration

<span id="page-149-3"></span>**[ECUC\_SD\_00125] Definition of EcucFunctionNameDef SdCapabilityRecord**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-149-2"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Description** Function name (i.e., C-identifier) of the SdCapabilityRecordMatchCallout.

**Post-build time** –

**Post-build time** –

150 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-149-1"></span>options contained in the entries of a received SD message match the capability record elements configured in SdServerCapabilityRecord or SdClientCapabilityRecord.

SdCapabilityRecordMatchCalloutName: EcucFunctionNameDef

+parameter

**Figure 10.3: SdCapabilityRecordMatchCallout Container**

**[ECUC\_SD\_00134] Definition of EcucParamConfContainerDef SdServiceGroup** d

**Description** Contains the configuration parameters of the AUTOSAR SD module's SdServiceGroup

<span id="page-150-3"></span>**[ECUC\_SD\_00135] Definition of EcucIntegerParamDef SdServiceGroupHandleId**

**Description** The numerical value used as the ID of this SdServiceGroup. The SdServiceHandleId is

<span id="page-150-2"></span>5

151 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

required by the API calls to start and stop SdServiceGroupS.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

SdConfig: EcucParamConfContainerDef

SdCapabilityRecordMatchCallout: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-150-1"></span>S.

**Parameter Name Multiplicity ECUC ID**

[SdServiceGroupHandleId](#page-150-2) 1 [\[ECUC\\_SD\\_00135\]](#page-150-3)

+subContainer

<span id="page-150-0"></span>**10.2.5 SdServiceGroup**

**Container Name** SdServiceGroup **Parent Container** [SdConfig](#page-148-0)

**Parameter Name** SdServiceGroupHandleId

**Parent Container** [SdServiceGroup](#page-150-1)

**Multiplicity** 1

**Range** 0 .. 65535

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

4

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

+parameter

**Figure 10.4: SdServiceGroup Container**

**[ECUC\_SD\_00084] Definition of EcucParamConfContainerDef SdInstance** d

**Description** This container represents an instance of the SD; i.e. the SD configuration for a certain

[SdClientService](#page-153-1) 0..\* This container specifies all parameters used by Client services. [SdClientTimer](#page-171-2) 0..\* This container specifies all timers used by the Service Discovery

5

152 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

module for Client Services.

0..1 Container for the references to DemEventParameter elements

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

SdServiceGroupHandleId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

SdServiceGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-151-1"></span>link.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name Multiplicity ECUC ID**

[SdInstanceHostname](#page-152-1) 0..1 [\[ECUC\\_SD\\_00012\]](#page-152-2) [SdInstanceLocalAdressCheckLength](#page-152-3) 0..1 [\[ECUC\\_SD\\_00128\]](#page-152-0)

[SdInstanceMulticastRxPdu](#page-179-2) 1 This container specifies the received PDU. [SdInstanceTxPdu](#page-180-1) 1 This container specifies the transmitted PDU. [SdInstanceUnicastRxPdu](#page-181-1) 1 This container specifies the received PDU.

**Value Configuration Class**

<span id="page-151-0"></span>**10.2.6 SdInstance**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Refs](#page-177-1)

[SdInstanceDemEventParameter](#page-177-1)

**Container Name** SdInstance **Parent Container** [SdConfig](#page-148-0)

c

4

[SdServerService](#page-182-1) 0..\* This container specifies all parameters used by Server services. [SdServerTimer](#page-201-1) 0..\* This container specifies all timers used by the Service Discovery

<span id="page-152-2"></span>**[ECUC\_SD\_00012] Definition of EcucStringParamDef SdInstanceHostname** d

<span id="page-152-1"></span>module for Server Services.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-152-3"></span>determine, if a remote address is acceptable to be used. This shall support IPv4 (0..32) and IPv6 (0..128). If this item is not present, the security checks use the configured netmask instead. "0" meaning not to check at all. For example "8" means that the first 8

bits of a remote address must be equal to the local address to be considered

<span id="page-152-0"></span>**[ECUC\_SD\_00128] Definition of EcucIntegerParamDef SdInstanceLocalAdress**

**Description** This item describes on how many bits of the addresses shall be compared to

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

153 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration parameter to specify the Hostname.

**Parameter Name** SdInstanceHostname

**Type** EcucStringParamDef

**Parent Container** [SdInstance](#page-151-1)

**Scope / Dependency** scope: local

**Parent Container** [SdInstance](#page-151-1)

**Multiplicity** 0..1

**Range** 0 .. 128 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Type** EcucIntegerParamDef

**Parameter Name** SdInstanceLocalAdressCheckLength

acceptable.

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**CheckLength** d

**Included Containers**

c

c

4

<span id="page-153-2"></span>**[ECUC\_SD\_00005] Definition of EcucParamConfContainerDef SdClientService** d

154 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** This container specifies all parameters used by Client services.

**Parameter Name Multiplicity ECUC ID**

[SdClientServiceAutoRequire](#page-154-0) 1 [\[ECUC\\_SD\\_00143\]](#page-154-1) [SdClientServiceHandleId](#page-154-2) 1 [\[ECUC\\_SD\\_00079\]](#page-154-3) [SdClientServiceId](#page-155-2) 1 [\[ECUC\\_SD\\_00020\]](#page-155-0) [SdClientServiceInstanceId](#page-155-3) 1 [\[ECUC\\_SD\\_00022\]](#page-155-1) [SdClientServiceMajorVersion](#page-156-2) 1 [\[ECUC\\_SD\\_00070\]](#page-156-0) [SdClientServiceMinorVersion](#page-156-3) 1 [\[ECUC\\_SD\\_00071\]](#page-156-1) [SdMaxNumOfIpAddressesInAcl](#page-156-4) 0..1 [\[ECUC\\_Sd\\_00158\]](#page-156-5) [SdVersionDrivenFindBehavior](#page-157-0) 0..1 [\[ECUC\\_SD\\_00140\]](#page-157-1) [SdClientCapabilityRecordMatchCalloutRef](#page-158-0) 0..1 [\[ECUC\\_SD\\_00127\]](#page-158-1) [SdClientServiceMulticastRef](#page-158-2) 0..1 [\[ECUC\\_Sd\\_00145\]](#page-158-3) [SdClientServiceTcpRef](#page-159-0) 0..1 [\[ECUC\\_SD\\_00100\]](#page-159-1) [SdClientServiceTimerRef](#page-159-2) 1 [\[ECUC\\_SD\\_00103\]](#page-159-3) [SdClientServiceUdpRef](#page-160-0) 0..1 [\[ECUC\\_SD\\_00101\]](#page-160-1) [SdServiceGroupRef](#page-160-2) 0..\* [\[ECUC\\_SD\\_00137\]](#page-160-3)

**Value Configuration Class**

<span id="page-153-0"></span>**10.2.7 SdClientService**

**Configuration Parameters**

**Included Parameters**

c

**Scope / Dependency** scope: ECU

**Container Name** SdClientService **Parent Container** [SdInstance](#page-151-1)

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-153-1"></span>**Post-build time** X VARIANT-POST-BUILD

conveying additional information about the named service. The following use cases are supported: 1) Key present, with no value (e.g. "passreq" -- password required for this service) 2) Key present, with empty value (e.g. "PlugIns=" server supports plugins, but none are presently installed) 3) Key present, with non-empty value (e.g. "Plug

**Included Containers**

c

c

d

**quire** d

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** SdClientServiceAutoRequire

**Type** EcucBooleanParamDef

**Parameter Name** SdClientServiceHandleId

**Parent Container** [SdClientService](#page-153-1)

**Multiplicity** 1

**Parent Container** [SdClientService](#page-153-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

[SdBlocklistedVersions](#page-163-1) 0..1 Collection of blocklisted versions.

**Tags:** atp.Status=draft

Ins=JPEG,MPEG2,MPEG4")

**Tags:** atp.Status=draft

<span id="page-154-0"></span>the server methods.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: SdClientServiceAutoRequire could only be set to true, if the SdClient

[SdClientCapabilityRecord](#page-164-1) 0..\* Sd uses capability records to store arbitrary name/value pairs

[SdClientServiceAllowedProvider](#page-206-1) 0..\* The container defines the allowed providers for this Client

[SdConsumedEventGroup](#page-165-1) 0..\* This container specifies all parameters for consumed event groups. [SdConsumedMethods](#page-170-1) 0..1 Container element for representing the data path for accessing

<span id="page-154-1"></span>**[ECUC\_SD\_00143] Definition of EcucBooleanParamDef SdClientServiceAutoRe-**

Service is NOT referencing a SdServiceGroup

<span id="page-154-3"></span>**[ECUC\_SD\_00079] Definition of EcucIntegerParamDef SdClientServiceHandleId**

<span id="page-154-2"></span>5

155 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** The HandleId by which the BswM can identify this Client Service Instance.

**Description** If existing and set to true, this Service will be set to "required" on start.

Service.

4

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-155-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-155-1"></span>**[ECUC\_SD\_00022] Definition of EcucIntegerParamDef SdClientServiceInstance**

**Description** Configuration parameter to specify Instance Id of the service as used in SD entries.

156 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-155-0"></span>**[ECUC\_SD\_00020] Definition of EcucIntegerParamDef SdClientServiceId** d

**Description** Id to identify the service. This is unique for the service interface.

<span id="page-155-2"></span>withAuto = true

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** SdClientServiceId **Parent Container** [SdClientService](#page-153-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: local

**Parameter Name** SdClientServiceInstanceId

**Type** EcucIntegerParamDef

**Parent Container** [SdClientService](#page-153-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: local

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**Id** d

c

<span id="page-156-0"></span>**[ECUC\_SD\_00070] Definition of EcucIntegerParamDef SdClientServiceMajorVer-**

<span id="page-156-1"></span>**[ECUC\_SD\_00071] Definition of EcucIntegerParamDef SdClientServiceMinorVer-**

**Description** Minor version number of the Service as used in the SD Service Entries. If configured to 0xffffffff (any), SD will accept all Minor Versions.

<span id="page-156-5"></span>**[ECUC\_Sd\_00158] Definition of EcucIntegerParamDef SdMaxNumOfIpAddresses**

<span id="page-156-4"></span>5

157 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** The maximum number of IP addresses to be saved in the ACL.

<span id="page-156-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-156-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Major version number of the Service as used in the SD entries.

**Parameter Name** SdClientServiceMajorVersion

**Parameter Name** SdClientServiceMinorVersion

**Parent Container** [SdClientService](#page-153-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 1 .. 255 **Default value** –

**Parameter Name** SdMaxNumOfIpAddressesInAcl **Parent Container** [SdClientService,](#page-153-1) [SdServerService](#page-182-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Parent Container** [SdClientService](#page-153-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**sion** d

c

c

**InAcl** d

**sion** d

<span id="page-157-0"></span>Search for ANY or specific minor version service instance and select either ALL returned service instances (in case of ANY) or exactly the specific minor version service instances defined in Sd

and select only those service instances which have an equal or greater minor version than given in SdClientServiceMinorVersion.

VARIANT-POST-BUILD

ClientServiceMinorVersion.

MINIMUM\_MINOR\_VERSION Search for ANY minor version service instance

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defined the possible acceptance kinds for required service instances.

EXACT\_OR\_ANY\_MINOR\_

**Post-build time** –

158 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Tags:** atp.Status=draft

<span id="page-157-2"></span>VERSION

**Default value** [EXACT\\_OR\\_ANY\\_MINOR\\_VERSION](#page-157-2)

<span id="page-157-1"></span>**[ECUC\_SD\_00140] Definition of EcucEnumerationParamDef SdVersionDriven**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** SdVersionDrivenFindBehavior

**Type** EcucEnumerationParamDef

**Parent Container** [SdClientService](#page-153-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**FindBehavior** *Status:* DRAFT

c

d

**Range**

c

<span id="page-158-1"></span>**[ECUC\_SD\_00127] Definition of EcucReferenceDef SdClientCapabilityRecord**

**Description** Reference to a SdCapabilityRecordMatchCallout, The referenced SdCapabilityRecord

<span id="page-158-3"></span>**[ECUC\_Sd\_00145] Definition of EcucReferenceDef SdClientServiceMulticastRef**

**Description** Reference to the SoAdSocketConnection representing the data path (UDP) for

endpoint (see SdClientServiceUdpRef).

<span id="page-158-0"></span>MatchCallout is invoked to determine whether the configuration options contained in the entries of a received SD message match the client's configured SdClientCapability

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-158-2"></span>communication with the server. This element is also used to set the remote address of

This is used, if a ClientService subscribes with a Consumed Eventgroup multicast endpoint. This is an alternative to subscribe with a Consumed Eventgroup unicast

Please note: usage of this reference is mutually exclusive to SdClientServiceUdpRef.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

159 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

dependency: This parameter is only valid if SdClientServiceUdpRef is NOT configured.

**Parameter Name** SdClientCapabilityRecordMatchCalloutRef

Record elements.

**Type** Reference to [SdCapabilityRecordMatchCallout](#page-149-1)

**Parent Container** [SdClientService](#page-153-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** SdClientServiceMulticastRef

the server.

**Type** Reference to SoAdSocketConnectionGroup

**Parent Container** [SdClientService](#page-153-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

**MatchCalloutRef** d

<span id="page-159-1"></span>**[ECUC\_SD\_00100] Definition of EcucReferenceDef SdClientServiceTcpRef** d

**Description** Reference to the SoAdSocketConnection representing the data path (TCP) for

This element is also used to set the remote address of the server and to open the TCP

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-159-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-159-3"></span>**[ECUC\_SD\_00103] Definition of EcucReferenceDef SdClientServiceTimerRef** d

160 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** The reference of the SdClientTimer container for this service.

<span id="page-159-0"></span>communication with methods.

connection.

**Type** Reference to SoAdSocketConnectionGroup

**Parameter Name** SdClientServiceTcpRef **Parent Container** [SdClientService](#page-153-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** SdClientServiceTimerRef

**Type** Reference to [SdClientTimer](#page-171-2)

**Parent Container** [SdClientService](#page-153-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-160-1"></span>**[ECUC\_SD\_00101] Definition of EcucReferenceDef SdClientServiceUdpRef** d

**Description** Reference to the SoAdSocketConnection representing the data path (UDP) for

endpoint. (see SdClientServiceMulticastRef).

This element is also used to set the remote address of the server.

This is used, if a ClientService subscribes with a Consumed Eventgroup unicast endpoint. This is an alternative to subscribe with a Consumed Eventgroup multicast

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

161 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

dependency: This parameter is only valid if SdClientServiceMulticastRef is NOT

Please note: usage of this reference is mutually exclusive to SdClientServiceMulticast

<span id="page-160-0"></span>communication with methods.

**Parameter Name** SdClientServiceUdpRef **Parent Container** [SdClientService](#page-153-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** SdServiceGroupRef **Parent Container** [SdClientService](#page-153-1)

**Type** Reference to [SdServiceGroup](#page-150-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

Ref.

**Type** Reference to SoAdSocketConnectionGroup

<span id="page-160-2"></span>configured.

<span id="page-160-3"></span>**[ECUC\_SD\_00137] Definition of EcucReferenceDef SdServiceGroupRef** d

**Description** Reference to the SdServiceGroupS this SdClientService belongs to.

SdClientServiceMajorVersion: EcucIntegerParamDef

SdClientServiceMinorVersion: EcucIntegerParamDef

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from SoAd)

+destination

+destination

+reference

+destination

+parameter

+parameter

+destination

+parameter

+parameter

+parameter

min = 0 max = 254

min = 0 max = 4294967295

SdClientTimer: EcucParamConfContainerDef

SdClientServiceActivationRef: EcucReferenceDef

(from SoAd)

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdClientServiceCapabilityRecordKey: EcucStringParamDef

SdClientServiceCapabilityRecordValue: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination

lowerMultiplicity = 0 upperMultiplicity = 1

SdClientService: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> SdClientServiceId: EcucIntegerParamDef

SdClientServiceHandleId: EcucIntegerParamDef

SdClientServiceInstanceId: EcucIntegerParamDef

SdClientServiceUdpRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

SdClientServiceMulticastRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

SdClientServiceTcpRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

SdClientCapabilityRecord: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.5: SdClientService Container**

162 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SdClientServiceTimerRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

SdConsumedMethods: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SoAdRoutingGroupId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true (from SoAd)

+reference

+reference

+reference

+subContainer

+reference

+subContainer

min = 0 max = 65534

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+parameter

+parameter

min = 0 max = 65534

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+destination

SdBlocklistedMinorVersions: EcucIntegerParamDef

SdServiceGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdCapabilityRecordMatchCallout: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdMaxNumOfIpAddressesInAcl: EcucIntegerParamDef

min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+literal

+destination

+literal

MINIMUM\_MINOR\_VERSION: EcucEnumerationLiteralDef

EXACT\_OR\_ANY\_MINOR\_VERSION: EcucEnumerationLiteralDef

SdClientService: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdClientServiceAllowedProvider: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

SdConsumedEventGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdBlocklistedVersions: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SdClientServiceAutoRequire: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

SdServiceGroupRef: EcucReferenceDef

SdClientCapabilityRecordMatchCalloutRef: EcucReferenceDef

SdVersionDrivenFindBehavior: EcucEnumerationParamDef defaultValue = EXACT\_OR\_ANY\_MINOR\_VERSION

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+parameter

+subContainer

+reference

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

SdIpAddress: EcucStringParamDef

+parameter

+parameter

SdIpAddressType:

**Figure 10.6: SdClientService Container**

163 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

EcucEnumerationParamDef SD\_AF\_INET:

+literal

+literal

EcucEnumerationLiteralDef

SD\_AF\_INET6: EcucEnumerationLiteralDef

<span id="page-163-0"></span>**10.2.8 SdBlocklistedVersions**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Container Name** SdBlocklistedVersions **Parent Container** [SdClientService](#page-153-1)

**Description** Collection of blocklisted versions.

**Parameter Name** SdBlocklistedMinorVersions **Parent Container** [SdBlocklistedVersions](#page-163-1) **Description** Blocklisted MinorVersions.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..\*

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

<span id="page-163-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

<span id="page-163-2"></span>**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

164 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[SdBlocklistedMinorVersions](#page-163-2) 0..\* [\[ECUC\\_SD\\_00142\]](#page-163-3)

<span id="page-163-3"></span>**[ECUC\_SD\_00142] Definition of EcucIntegerParamDef SdBlocklistedMinorVer-**

**sions**

d

c

d

**sions**

*Status:* DRAFT

**[ECUC\_SD\_00141] Definition of EcucParamConfContainerDef SdBlocklistedVer-**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

4

<span id="page-164-4"></span>**[ECUC\_SD\_00072] Definition of EcucParamConfContainerDef SdClientCapability**

**Description** Sd uses capability records to store arbitrary name/value pairs conveying additional information about the named service.

password required for this service)

presently installed)

**Parameter Name Multiplicity ECUC ID**

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-164-2"></span>5

165 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Parameter Name** SdClientServiceCapabilityRecordKey

**Parent Container** [SdClientCapabilityRecord](#page-164-1) **Description** Defines a CapabilityRecord key.

**Type** EcucStringParamDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

[SdClientServiceCapabilityRecordKey](#page-164-2) 1 [\[ECUC\\_SD\\_00073\]](#page-164-3) [SdClientServiceCapabilityRecordValue](#page-165-2) 0..1 [\[ECUC\\_SD\\_00074\]](#page-165-3)

<span id="page-164-3"></span>**[ECUC\_SD\_00073] Definition of EcucStringParamDef SdClientServiceCapability**

**Scope / Dependency** scope: local

<span id="page-164-0"></span>**10.2.9 SdClientCapabilityRecord**

**Container Name** SdClientCapabilityRecord

**Parent Container** [SdClientService](#page-153-1)

c

**Record** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**RecordKey** d

c

**Post-build time** X VARIANT-POST-BUILD

<span id="page-164-1"></span>The following use cases are supported: 1) Key present, with no value (e.g. "passreq" --

2) Key present, with empty value (e.g. "PlugIns=" server supports plugins, but none are

3) Key present, with non-empty value (e.g. "PlugIns=JPEG,MPEG2,MPEG4")

<span id="page-165-2"></span>4

<span id="page-165-3"></span>**[ECUC\_SD\_00074] Definition of EcucStringParamDef SdClientServiceCapability**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_SD\_00056] Definition of EcucParamConfContainerDef SdConsumed**

**Description** A Service may have event groups which can be consumed. A service consumer has to

166 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

takes the role of a server and the event provider that of a client.

<span id="page-165-1"></span>subscribe to the corresponding event-group. After the subscription the event consumer

**Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

<span id="page-165-0"></span>**10.2.10 SdConsumedEventGroup**

**Container Name** SdConsumedEventGroup

**Parent Container** [SdClientService](#page-153-1)

**Value Configuration Class**

**EventGroup** d

**Configuration Parameters**

**Parameter Name** SdClientServiceCapabilityRecordValue

**Description** Defines the corresponding CapabilityRecord value.

**Parent Container** [SdClientCapabilityRecord](#page-164-1)

**Type** EcucStringParamDef

c

c

**RecordValue** d

**Included Parameters**

**No Included Containers**

**GroupAutoRequire** d

**Value Configuration Class**

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

c

c

**HandleId** d

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** SdConsumedEventGroupAutoRequire

**Parameter Name** SdConsumedEventGroupHandleId

**Description** The HandleId by which the BswM can identify this EventGroup.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-166-2"></span>5

167 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Parent Container** [SdConsumedEventGroup](#page-165-1)

**Parent Container** [SdConsumedEventGroup](#page-165-1)

**Type** EcucBooleanParamDef

[SdConsumedEventGroupAutoRequire](#page-166-0) 1 [\[ECUC\\_SD\\_00144\]](#page-166-1) [SdConsumedEventGroupHandleId](#page-166-2) 1 [\[ECUC\\_SD\\_00116\]](#page-166-3) [SdConsumedEventGroupId](#page-167-1) 1 [\[ECUC\\_SD\\_00057\]](#page-167-0) [SdConsumedEventGroupMulticastActivationRef](#page-167-2) 0..1 [\[ECUC\\_SD\\_00106\]](#page-167-3) [SdConsumedEventGroupMulticastGroupRef](#page-168-0) 0..\* [\[ECUC\\_SD\\_00119\]](#page-168-1) [SdConsumedEventGroupTcpActivationRef](#page-168-2) 0..1 [\[ECUC\\_SD\\_00105\]](#page-168-3) [SdConsumedEventGroupTimerRef](#page-169-0) 1 [\[ECUC\\_SD\\_00107\]](#page-169-1) [SdConsumedEventGroupUdpActivationRef](#page-169-2) 0..1 [\[ECUC\\_SD\\_00104\]](#page-169-3)

<span id="page-166-1"></span>**[ECUC\_SD\_00144] Definition of EcucBooleanParamDef SdConsumedEvent**

<span id="page-166-3"></span>**[ECUC\_SD\_00116] Definition of EcucIntegerParamDef SdConsumedEventGroup**

**Pre-compile time** X All Variants

<span id="page-166-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** If existing and set to true, this EventGroup will be set to "required" on start.

4

<span id="page-167-0"></span>**[ECUC\_SD\_00057] Definition of EcucIntegerParamDef SdConsumedEventGroup**

**Description** The Eventgroup Id of this eventGroup as a unique identifier of the eventgroup in this

**Pre-compile time** X All Variants

Eventgroup ID 0x0000 is reserved.

**Link time** –

**Post-build time** –

**Parameter Name** SdConsumedEventGroupMulticastActivationRef

**Type** Symbolic name reference to SoAdRoutingGroup

**Parent Container** [SdConsumedEventGroup](#page-165-1)

<span id="page-167-3"></span>**[ECUC\_SD\_00106] Definition of EcucReferenceDef SdConsumedEventGroup**

**Description** The reference of a Routing Group in order to activate and setup the Socket Connection

Endpoint option of the Subscribe EventGroup entry.

5

168 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Multicast Option is setup by SoAd\_RequestIpAddrAssignment.

This is usually equal to the SdConsumedEventGroupUdpActivationRef.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-167-2"></span>for Multicast Events of this EventGroup. The Multicast address from the received

The local address is the same as for the unicast events; thus, it was sent in the UDP

<span id="page-167-1"></span>service. This identifier is used for EventGroup entries as well. Please note, that the

withAuto = true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**MulticastActivationRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: local

**Parameter Name** SdConsumedEventGroupId **Parent Container** [SdConsumedEventGroup](#page-165-1)

**Type** EcucIntegerParamDef

c

**Id** d

c

<span id="page-168-0"></span>4

<span id="page-168-1"></span>**[ECUC\_SD\_00119] Definition of EcucReferenceDef SdConsumedEventGroup**

**Description** Reference to the SoAdSocketConnectionGroup representing the multicast data path

<span id="page-168-3"></span>**[ECUC\_SD\_00105] Definition of EcucReferenceDef SdConsumedEventGroupTcp**

**Description** The reference of the Routing Group for activation of the data path for receiving TCP

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

169 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

the TCP endpoint option for the Subscribe EventGroup entry.

connection will be shared and must be opened only once.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This element is also being used for getting the IP address and port number for building

If no TCP methods are used in the service, this element is also being used for setting the remote address (TCP Endpoint option referenced by the Offer Service entry) and opening the TCP connection to the server before sending the Subscribe EventGroup entry. If multiple EventGroups of the same Service Instance are subscribed the TCP

**Scope / Dependency** scope: local

**Parameter Name** SdConsumedEventGroupMulticastGroupRef

(UDP).

**Type** Reference to SoAdSocketConnectionGroup

**Parameter Name** SdConsumedEventGroupTcpActivationRef

<span id="page-168-2"></span>events.

**Type** Symbolic name reference to SoAdRoutingGroup

**Parent Container** [SdConsumedEventGroup](#page-165-1)

**Parent Container** [SdConsumedEventGroup](#page-165-1)

**MulticastGroupRef** d

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**ActivationRef** d

c

c

<span id="page-169-0"></span>4

<span id="page-169-1"></span>**[ECUC\_SD\_00107] Definition of EcucReferenceDef SdConsumedEventGroup**

<span id="page-169-3"></span>**[ECUC\_SD\_00104] Definition of EcucReferenceDef SdConsumedEventGroup**

**Description** The reference of the Routing Group for activation of the data path for receiving UDP

Connection will be shared and must be set only once.

170 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** The reference of the SdClientTimer container for this eventGroup.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**UdpActivationRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Parameter Name** SdConsumedEventGroupTimerRef

**Parameter Name** SdConsumedEventGroupUdpActivationRef

<span id="page-169-2"></span>events.

entry.

**Type** Symbolic name reference to SoAdRoutingGroup

**Parent Container** [SdConsumedEventGroup](#page-165-1)

**Parent Container** [SdConsumedEventGroup](#page-165-1)

**Type** Reference to [SdClientTimer](#page-171-2)

c

c

**TimerRef** d

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This element is also being used for getting the IP address and port number for building the UDP Endpoint option or Consumed Multicast option for the Subscribe EventGroup

If no UDP methods are used in the service, this element is also being used for setting the remote address (UDP Endpoint option referenced by the Offer Service entry). If multiple EventGroups of the same Service Instance are subscribed the UDP Socket

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

SdConsumedEventGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdConsumedEventGroupId: EcucIntegerParamDef

SdConsumedEventGroupUdpActivationRef: EcucReferenceDef

SdConsumedEventGroupMulticastActivationRef: EcucReferenceDef

SdConsumedEventGroupTimerRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

SdConsumedEventGroupMulticastGroupRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+reference

+reference

+reference

+parameter

+parameter

+parameter

<span id="page-170-0"></span>**10.2.11 SdConsumedMethods**

**Container Name** SdConsumedMethods **Parent Container** [SdClientService](#page-153-1)

**Methods** d

**Configuration Parameters**

+reference

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true SdConsumedEventGroupTcpActivationRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

SdConsumedEventGroupAutoRequire: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-170-1"></span>**Figure 10.7: SdConsumedEventGroup Container**

**[ECUC\_SD\_00099] Definition of EcucParamConfContainerDef SdConsumed**

**Description** Container element for representing the data path for accessing the server methods.

171 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SdConsumedEventGroupHandleId: EcucIntegerParamDef

min = 0 max = 65534

min = 0 max = 65535 withAuto = true symbolicNameValue = true

> SdClientTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

+destination

AUTOSAR CP R24-11

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdRoutingGroupId: EcucIntegerParamDef

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** SdClientTimer **Parent Container** [SdInstance](#page-151-1)

**Value Configuration Class**

<span id="page-171-0"></span>**10.2.12 SdClientTimer**

**Configuration Parameters**

**Included Parameters**

c

c

**Ref** d

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** SdClientServiceActivationRef **Parent Container** [SdConsumedMethods](#page-170-1)

<span id="page-171-1"></span>methods.

**Type** Symbolic name reference to SoAdRoutingGroup

<span id="page-171-2"></span>Services.

**Parameter Name Multiplicity ECUC ID**

[SdClientTimerInitialFindDelayMax](#page-172-0) 0..1 [\[ECUC\\_SD\\_00063\]](#page-172-1) [SdClientTimerInitialFindDelayMin](#page-172-2) 0..1 [\[ECUC\\_SD\\_00044\]](#page-172-3) [SdClientTimerInitialFindRepetitionsBaseDelay](#page-173-0) 0..1 [\[ECUC\\_SD\\_00047\]](#page-173-1) [SdClientTimerInitialFindRepetitionsMax](#page-173-2) 0..1 [\[ECUC\\_SD\\_00046\]](#page-173-3) [SdClientTimerRequestResponseMaxDelay](#page-174-0) 0..1 [\[ECUC\\_SD\\_00036\]](#page-174-1) [SdClientTimerRequestResponseMinDelay](#page-174-2) 0..1 [\[ECUC\\_SD\\_00064\]](#page-174-3) [SdClientTimerTTL](#page-175-1) 1 [\[ECUC\\_SD\\_00075\]](#page-175-0) [SdSubscribeEventgroupRetryDelay](#page-175-2) 0..1 [\[ECUC\\_SD\\_00133\]](#page-175-3) [SdSubscribeEventgroupRetryMax](#page-176-0) 0..1 [\[ECUC\\_SD\\_00132\]](#page-176-1)

[SdClientServiceActivationRef](#page-171-1) 1 [\[ECUC\\_SD\\_00102\]](#page-171-3)

<span id="page-171-3"></span>**[ECUC\_SD\_00102] Definition of EcucReferenceDef SdClientServiceActivation**

**Description** Reference to a SoAdRoutingGroupRef to activate/deactivate the data path for the

**[ECUC\_SD\_00043] Definition of EcucParamConfContainerDef SdClientTimer** d

**Description** This container specifies all timers used by the Service Discovery module for Client

172 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-172-1"></span>**[ECUC\_SD\_00063] Definition of EcucFloatParamDef SdClientTimerInitialFindDe-**

**Description** Max value in [s] to delay randomly the transmission of a find message. This parameter

<span id="page-172-3"></span>**[ECUC\_SD\_00044] Definition of EcucFloatParamDef SdClientTimerInitialFindDe-**

**Description** Min value in [s] to delay randomly the transmission of a find message. This parameter

5

173 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-172-2"></span>is mandatory for ClientService.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-172-0"></span>is mandatory for ClientService.

**Parameter Name** SdClientTimerInitialFindDelayMax

**Parent Container** [SdClientTimer](#page-171-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [SdClientTimer](#page-171-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parameter Name** SdClientTimerInitialFindDelayMin

**No Included Containers**

c

c

**layMin** d

**layMax** d

<span id="page-173-0"></span>4

<span id="page-173-1"></span>**[ECUC\_SD\_00047] Definition of EcucFloatParamDef SdClientTimerInitialFind**

**Description** The base delay in [s] for find repetitions. Successive finds have an exponential back off

<span id="page-173-3"></span>**[ECUC\_SD\_00046] Definition of EcucIntegerParamDef SdClientTimerInitialFind**

**Description** Configuration for the maximum number of find repetitions. This parameter is mandatory

5

174 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

delay (1x base delay, 2x base delay, 4x base delay, ...). This parameter is mandatory

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: ECU

**Parent Container** [SdClientTimer](#page-171-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**RepetitionsMax** d

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [SdClientTimer](#page-171-2)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 10 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SdClientTimerInitialFindRepetitionsMax

<span id="page-173-2"></span>for ClientService.

**Parameter Name** SdClientTimerInitialFindRepetitionsBaseDelay

for ClientService.

**RepetitionsBaseDelay** d

c

c

<span id="page-174-0"></span>4

<span id="page-174-1"></span>**[ECUC\_SD\_00036] Definition of EcucFloatParamDef SdClientTimerRequestRe-**

**Description** Maximum allowable response delay to entries received by multicast in seconds. This parameter is mandatory for ConsumedEventGroups.

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

> **Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-174-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-174-3"></span>**[ECUC\_SD\_00064] Definition of EcucFloatParamDef SdClientTimerRequestRe-**

**Description** Minimum allowable response delay to the find message in seconds. This parameter is mandatory for ConsumedEventGroups.

5

175 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Scope / Dependency** scope: ECU

**Parent Container** [SdClientTimer](#page-171-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**sponseMinDelay** d

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [SdClientTimer](#page-171-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parameter Name** SdClientTimerRequestResponseMaxDelay

**Parameter Name** SdClientTimerRequestResponseMinDelay

**sponseMaxDelay** d

c

c

4

<span id="page-175-0"></span>**[ECUC\_SD\_00075] Definition of EcucIntegerParamDef SdClientTimerTTL** d

compatibility

**Description** Time to live for find and subscribe messages. Note! The TTL value for find messages

<span id="page-175-3"></span>**[ECUC\_SD\_00133] Definition of EcucFloatParamDef SdSubscribeEventgroup**

**Description** Time in seconds when a subscription to an event group shall be retriggered, if no

<span id="page-175-1"></span>shall be ignored by the server service and the configuration is only kept for backward

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-175-2"></span>SubscribeEventGroupAck or SubscribeEventGroupNack was received.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

176 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

dependency: SdSubscribeEventgroupRetryDelay is only applicable if SdSubscribe EventgroupRetryEnable is set to TRUE and SdSubscribeEventgroupRetryMax > 0.

**Scope / Dependency** scope: ECU

**Parameter Name** SdClientTimerTTL **Parent Container** [SdClientTimer](#page-171-2)

**Type** EcucIntegerParamDef

**Range** 1 .. 16777215

**Scope / Dependency** scope: ECU

**Parent Container** [SdClientTimer](#page-171-2)

**Scope / Dependency** scope: local

**Type** EcucFloatParamDef **Range** [0.001 .. 50] **Default value** 0.01 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SdSubscribeEventgroupRetryDelay

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

c

**RetryDelay** d

<span id="page-176-1"></span>**[ECUC\_SD\_00132] Definition of EcucIntegerParamDef SdSubscribeEventgroup**

<span id="page-176-0"></span>acknowledged by SubscribeEventGroupAck or SubscribeEventGroupNack. 0x0=no

retry, 0xFF=retry forever (as long as the event group is requested)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: SdSubscribeEventgroupRetryMax is only applicable if SdSubscribe

**Description** Maximum count of retry a subscription, if a subscription to an event group is not

EventgroupRetryEnable is set to TRUE

177 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Parameter Name** SdSubscribeEventgroupRetryMax

**Parent Container** [SdClientTimer](#page-171-2)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**RetryMax** d

EcucFloatParamDef

SdClientTimerInitialFindRepetitionsMax: EcucIntegerParamDef

SdClientTimerRequestResponseMinDelay: EcucFloatParamDef

min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 10 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0

SdSubscribeEventgroupRetryMax: EcucIntegerParamDef

SdClientTimerInitialFindDelayMin: EcucFloatParamDef

SdClientTimerInitialFindRepetitionsBaseDelay: EcucFloatParamDef

SdClientTimerTTL: EcucIntegerParamDef

EcucFloatParamDef

upperMultiplicity = 1 SdClientTimerInitialFindDelayMax:

+parameter

+parameter

+parameter

upperMultiplicity = 1 SdClientTimerRequestResponseMaxDelay:

min = 0 lowerMultiplicity = 0

+parameter

+parameter

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 16777215

SdSubscribeEventgroupRetryDelay: EcucFloatParamDef

**Figure 10.8: SdClientTimer Container**

**[ECUC\_SD\_00120] Definition of EcucParamConfContainerDef SdInstanceDem**

**Description** Container for the references to DemEventParameter elements which shall be invoked

178 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

vendor-specific error references.

<span id="page-177-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

SdClientTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> min = 0.001 max = 50.0 defaultValue = 0.010 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-177-0"></span>**10.2.13 SdInstanceDemEventParameterRefs**

**Container Name** SdInstanceDemEventParameterRefs

**EventParameterRefs** d

**Configuration Parameters**

**Parent Container** [SdInstance](#page-151-1)

+parameter

+parameter

+parameter

**Included Parameters**

**No Included Containers**

c

c

c

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** SD\_E\_MALFORMED\_MSG

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SD\_E\_OUT\_OF\_RES

**Parent Container** [SdInstanceDemEventParameterRefs](#page-177-1)

**Type** Symbolic name reference to DemEventParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [SdInstanceDemEventParameterRefs](#page-177-1)

**Type** Symbolic name reference to DemEventParameter

[SD\\_E\\_MALFORMED\\_MSG](#page-178-1) 0..1 [\[ECUC\\_SD\\_00121\]](#page-178-2) [SD\\_E\\_OUT\\_OF\\_RES](#page-178-0) 0..1 [\[ECUC\\_SD\\_00122\]](#page-178-3) [SD\\_E\\_SUBSCR\\_NACK\\_RECV](#page-179-3) 0..1 [\[ECUC\\_SD\\_00123\]](#page-179-1)

<span id="page-178-2"></span>**[ECUC\_SD\_00121] Definition of EcucReferenceDef SD\_E\_MALFORMED\_MSG** d

**Description** Reference to the DemEventParameter which shall be issued when the SD Instance

**Link time** –

**Post-build time** –

<span id="page-178-3"></span>**[ECUC\_SD\_00122] Definition of EcucReferenceDef SD\_E\_OUT\_OF\_RES** d

**Link time** –

**Post-build time** –

179 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** Reference to the DemEventParameter which shall be issued when the SD Instance does not have enough resources to handle client.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-178-0"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-178-1"></span>received malformed messsage.

<span id="page-179-1"></span>**[ECUC\_SD\_00123] Definition of EcucReferenceDef SD\_E\_SUBSCR\_NACK\_**

**Description** Reference to the DemEventParameter which shall be issued when receiving Subscribe

**Link time** –

**Post-build time** –

**[ECUC\_SD\_00081] Definition of EcucParamConfContainerDef SdInstanceMulti-**

180 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-179-2"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-179-3"></span>EventgroupNack entry.

**Type** Symbolic name reference to DemEventParameter

**Parameter Name** SD\_E\_SUBSCR\_NACK\_RECV **Parent Container** [SdInstanceDemEventParameterRefs](#page-177-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-179-0"></span>**10.2.14 SdInstanceMulticastRxPdu**

**Parent Container** [SdInstance](#page-151-1)

**Container Name** SdInstanceMulticastRxPdu

**Description** This container specifies the received PDU.

**Parameter Name Multiplicity ECUC ID**

[SdRxPduId](#page-180-2) 1 [\[ECUC\\_SD\\_00028\]](#page-180-3) [SdRxPduRef](#page-180-4) 1 [\[ECUC\\_SD\\_00029\]](#page-180-5)

**Multiplicity Configuration Class**

**Value Configuration Class**

**RECV** d

c

**castRxPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-180-3"></span>**[ECUC\_SD\_00028] Definition of EcucIntegerParamDef SdRxPduId** d

**Description** ID of the PDU that will be received via the API Sd\_SoAdIfRxIndication().

<span id="page-180-5"></span>**[ECUC\_SD\_00029] Definition of EcucReferenceDef SdRxPduRef** d

<span id="page-180-4"></span>COM-Stack.

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**[ECUC\_SD\_00030] Definition of EcucParamConfContainerDef SdInstanceTxPdu**

181 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-180-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-180-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** SdRxPduId

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** SdRxPduRef

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Container Name** SdInstanceTxPdu **Parent Container** [SdInstance](#page-151-1)

**Description** This container specifies the transmitted PDU.

**Parameter Name Multiplicity ECUC ID**

[SdTxPduRef](#page-181-2) 1 [\[ECUC\\_SD\\_00109\]](#page-181-3)

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-180-0"></span>**10.2.15 SdInstanceTxPdu**

**Configuration Parameters**

**Included Parameters**

**Value Configuration Class**

**Parent Container** [SdInstanceMulticastRxPdu](#page-179-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

d

**Parent Container** [SdInstanceMulticastRxPdu](#page-179-2)

**Type** EcucIntegerParamDef

**No Included Containers**

**Parameter Name** SdTxPduRef **Parent Container** [SdInstanceTxPdu](#page-180-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-181-0"></span>**10.2.16 SdInstanceUnicastRxPdu**

**Parent Container** [SdInstance](#page-151-1)

**Container Name** SdInstanceUnicastRxPdu

**Description** This container specifies the received PDU.

**Parameter Name Multiplicity ECUC ID**

[SdRxPduId](#page-182-2) 1 [\[ECUC\\_SD\\_00082\]](#page-182-3) [SdRxPduRef](#page-182-4) 1 [\[ECUC\\_SD\\_00083\]](#page-182-5)

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-181-3"></span>**[ECUC\_SD\_00109] Definition of EcucReferenceDef SdTxPduRef** d

<span id="page-181-2"></span>COM-Stack.

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**[ECUC\_SD\_00027] Definition of EcucParamConfContainerDef SdInstanceUni-**

182 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-181-1"></span>**Post-build time** X VARIANT-POST-BUILD

c

c

**castRxPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-182-3"></span>**[ECUC\_SD\_00082] Definition of EcucIntegerParamDef SdRxPduId** d

**Description** ID of the PDU that will be received via the API Sd\_SoAdIfRxIndication().

<span id="page-182-5"></span>**[ECUC\_SD\_00083] Definition of EcucReferenceDef SdRxPduRef** d

<span id="page-182-4"></span>COM-Stack.

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

<span id="page-182-6"></span>**[ECUC\_SD\_00004] Definition of EcucParamConfContainerDef SdServerService** d

183 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** This container specifies all parameters used by Server services.

<span id="page-182-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-182-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** SdRxPduId

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** SdRxPduRef

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Container Name** SdServerService **Parent Container** [SdInstance](#page-151-1)

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-182-0"></span>**10.2.17 SdServerService**

**Configuration Parameters**

**Value Configuration Class**

**Parent Container** [SdInstanceUnicastRxPdu](#page-181-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

**Parent Container** [SdInstanceUnicastRxPdu](#page-181-1)

**Type** EcucIntegerParamDef

**Included Parameters**

**Included Containers**

[SdServerServiceAllowed](#page-206-2)

below container [SdClientService.](#page-153-1)

**Parameter Name** SdServerServiceAutoAvailable

**Parent Container** [SdServerService](#page-182-1)

**Multiplicity** 1

[Consumers](#page-206-2)

**Available** d

c

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[SdEventHandler](#page-191-1) 0..\* Container Element for representing an EventGroup as part of the

[SdProvidedMethods](#page-199-2) 0..1 Container element for representing the needed elements of the

[SdServerCapabilityRecord](#page-200-0) 0..\* Sd uses capability records to store arbitrary name/value pairs

<span id="page-183-0"></span>For parameter table [\[ECUC\\_Sd\\_00158\]](#page-156-5) [SdMaxNumOfIpAddressesInAcl,](#page-156-4) see definition

<span id="page-183-2"></span>**[ECUC\_SD\_00138] Definition of EcucBooleanParamDef SdServerServiceAuto**

<span id="page-183-1"></span>5

184 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** If existing and set to true, this Service will be set to "Available" on start.

Service Instance.

Ins=JPEG,MPEG2,MPEG4")

access this SdServerService. **Tags:** atp.Status=draft

0..\* This container defines a list of consumers that are allowed to

data path for the methods provided by the service.

conveying additional information about the named service. The following use cases are supported: 1) Key present, with no value (e.g. "passreq" -- password required for this service) 2) Key present, with empty value (e.g. "PlugIns=" server supports plugins, but none are presently installed) 3) Key present, with non-empty value (e.g. "Plug

[SdMaxNumOfIpAddressesInAcl](#page-183-0) 0..1 [\[ECUC\\_Sd\\_00158\]](#page-156-5) [SdServerServiceAutoAvailable](#page-183-1) 1 [\[ECUC\\_SD\\_00138\]](#page-183-2) [SdServerServiceHandleId](#page-184-1) 1 [\[ECUC\\_SD\\_00110\]](#page-184-2) [SdServerServiceId](#page-184-3) 1 [\[ECUC\\_SD\\_00009\]](#page-184-0) [SdServerServiceInstanceId](#page-185-1) 1 [\[ECUC\\_SD\\_00011\]](#page-185-0) [SdServerServiceLoadBalancingPriority](#page-185-2) 0..1 [\[ECUC\\_SD\\_00129\]](#page-185-3) [SdServerServiceLoadBalancingWeight](#page-185-4) 0..1 [\[ECUC\\_SD\\_00130\]](#page-185-5) [SdServerServiceMajorVersion](#page-186-2) 1 [\[ECUC\\_SD\\_00068\]](#page-186-0) [SdServerServiceMinorVersion](#page-186-3) 1 [\[ECUC\\_SD\\_00069\]](#page-186-1) [SdServerCapabilityRecordMatchCalloutRef](#page-187-0) 0..1 [\[ECUC\\_SD\\_00126\]](#page-187-1) [SdServerServiceTcpRef](#page-187-2) 0..1 [\[ECUC\\_SD\\_00088\]](#page-187-3) [SdServerServiceTimerRef](#page-188-0) 1 [\[ECUC\\_SD\\_00086\]](#page-188-1) [SdServerServiceUdpRef](#page-188-2) 0..1 [\[ECUC\\_SD\\_00089\]](#page-188-3) [SdServiceGroupRef](#page-188-4) 0..\* [\[ECUC\\_SD\\_00136\]](#page-188-5)

4

<span id="page-184-1"></span>Service is NOT referencing a SdServiceGroup

<span id="page-184-2"></span>**[ECUC\_SD\_00110] Definition of EcucIntegerParamDef SdServerServiceHandleId**

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

185 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** The HandleId by which the BswM can identify this Server Service Instance.

**Link time** –

**Post-build time** –

<span id="page-184-0"></span>**[ECUC\_SD\_00009] Definition of EcucIntegerParamDef SdServerServiceId** d

**Description** Id to identify the service. This is unique for the service interface.

<span id="page-184-3"></span>withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: SdServerServiceAutoAvailable could only be set to true, if the SdServer

**Type** EcucBooleanParamDef

**Parameter Name** SdServerServiceHandleId

**Parent Container** [SdServerService](#page-182-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** SdServerServiceId **Parent Container** [SdServerService](#page-182-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: local

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

d

c

c

<span id="page-185-0"></span>**[ECUC\_SD\_00011] Definition of EcucIntegerParamDef SdServerServiceInstance**

**Description** Configuration parameter to specify Instance Id of the Service implemented by the

<span id="page-185-3"></span>**[ECUC\_SD\_00129] Definition of EcucIntegerParamDef SdServerServiceLoadBal-**

**Description** Defines the value to be used for load balancing priority in the service offer. Lower value

<span id="page-185-5"></span>**[ECUC\_SD\_00130] Definition of EcucIntegerParamDef SdServerServiceLoadBal-**

**Description** Defines the value to be used for load balancing weight in the service offer. Higher value

<span id="page-185-4"></span>5

186 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

means higher probability to be chosen.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-185-1"></span>Server Service.

**Parameter Name** SdServerServiceInstanceId

**Parent Container** [SdServerService](#page-182-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**ancingPriority** d

**Range** 0 .. 65534

**Scope / Dependency** scope: local

**Parent Container** [SdServerService](#page-182-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**ancingWeight** d

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [SdServerService](#page-182-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Parameter Name** SdServerServiceLoadBalancingPriority

**Parameter Name** SdServerServiceLoadBalancingWeight

<span id="page-185-2"></span>means higher priority.

**Id** d

c

c

4

<span id="page-186-0"></span>**[ECUC\_SD\_00068] Definition of EcucIntegerParamDef SdServerServiceMajor**

<span id="page-186-1"></span>**[ECUC\_SD\_00069] Definition of EcucIntegerParamDef SdServerServiceMinor**

187 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** Minor version number of the Service as used e.g. in Offer Service entries.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-186-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-186-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** SdServerServiceMajorVersion

**Parameter Name** SdServerServiceMinorVersion

**Parent Container** [SdServerService](#page-182-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967294

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Major version number of the Service as used in SD Entries.

**Parent Container** [SdServerService](#page-182-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

c

**Version** d

**Version** d

<span id="page-187-1"></span>**[ECUC\_SD\_00126] Definition of EcucReferenceDef SdServerCapabilityRecord**

**Description** Reference to a SdCapabilityRecordMatchCallout, The referenced SdCapabilityRecord

<span id="page-187-3"></span>**[ECUC\_SD\_00088] Definition of EcucReferenceDef SdServerServiceTcpRef** d

**Description** Reference to SoAdSocketConnectionGroup used for methods.

offers of this service.

**Type** Reference to SoAdSocketConnectionGroup

CapabilityRecord elements.

<span id="page-187-0"></span>MatchCallout is invoked to determine whether the configuration options contained in the entries of a received SD message match the server's configured SdServer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-187-2"></span>This is used to access the local IP address and port for building the endpoint option for

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

188 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Parameter Name** SdServerCapabilityRecordMatchCalloutRef

**Type** Reference to [SdCapabilityRecordMatchCallout](#page-149-1)

**Parent Container** [SdServerService](#page-182-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SdServerServiceTcpRef **Parent Container** [SdServerService](#page-182-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**MatchCalloutRef** d

<span id="page-188-1"></span>**[ECUC\_SD\_00086] Definition of EcucReferenceDef SdServerServiceTimerRef** d

<span id="page-188-3"></span>**[ECUC\_SD\_00089] Definition of EcucReferenceDef SdServerServiceUdpRef** d

<span id="page-188-5"></span>**[ECUC\_SD\_00136] Definition of EcucReferenceDef SdServiceGroupRef** d

**Description** Reference to the SdServiceGroupS this SdServerService belongs to.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

189 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-188-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-188-2"></span>This is used to access the local IP address and port for building the endpoint option for

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-188-4"></span>**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Description** The reference of the SdServerTimer container for this service.

**Description** Reference to SoAdSocketConnectionGroup used for methods.

offers of this service.

**Type** Reference to SoAdSocketConnectionGroup

**Parameter Name** SdServerServiceTimerRef

**Type** Reference to [SdServerTimer](#page-201-1)

**Parameter Name** SdServerServiceUdpRef **Parent Container** [SdServerService](#page-182-1)

**Parent Container** [SdServerService](#page-182-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** SdServiceGroupRef **Parent Container** [SdServerService](#page-182-1)

**Type** Reference to [SdServiceGroup](#page-150-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

c

4

190 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Value Configuration Class**

c

**Scope / Dependency** scope: local

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

SdServiceGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

SdServerServiceInstanceId: EcucIntegerParamDef

SdServerServiceMinorVersion: EcucIntegerParamDef

SdServerServiceAutoAvailable: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

SdServerCapabilityRecordKey: EcucStringParamDef SdServerCapabilityRecordValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

> SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdServerServiceLoadBalancingWeight: EcucIntegerParamDef

SdServiceGroupRef: EcucReferenceDef

SdServerServiceActivationRef: EcucReferenceDef

+destination

SdCapabilityRecordMatchCallout: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination

SdServerTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65534

+reference

+parameter

+destination

+reference

+destination

+parameter

+destination

+parameter

+parameter

+parameter

+parameter

min = 0 max = 4294967294

SdServerService: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> SdServerServiceId: EcucIntegerParamDef

SdServerServiceMajorVersion: EcucIntegerParamDef

SdServerServiceHandleId: EcucIntegerParamDef

SdServerCapabilityRecord: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdEventHandler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdServerServiceLoadBalancingPriority: EcucIntegerParamDef

SdServerServiceUdpRef: EcucReferenceDef

SdProvidedMethods: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SdServerCapabilityRecordMatchCalloutRef: EcucReferenceDef

**Figure 10.9: SdServerService Container**

191 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

lowerMultiplicity = 0 upperMultiplicity = 1

SdServerServiceTcpRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+parameter

+reference

+reference

+reference

+reference

+subContainer

SdServerServiceTimerRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65534

min = 0 max = 254

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+parameter

+parameter

EcucEnumerationLiteralDef

SD\_AF\_INET6: EcucEnumerationLiteralDef

SdIpAddress: EcucStringParamDef

<span id="page-191-1"></span>**Figure 10.10: SdServerService Container2**

**[ECUC\_SD\_00055] Definition of EcucParamConfContainerDef SdEventHandler** d

**Description** Container Element for representing an EventGroup as part of the Service Instance.

[SdEventHandlerMulticast](#page-196-0) 0..1 The subcontainer including the Routing Group for Activation of

5

192 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Events sent over Multicast.

Group Ack entry.

The activation ref is also being used for identification of the related Socket Connection in order to find the Multicast Address used in the Multicast Option referenced by the Subscribe Event

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[SdEventHandlerEventGroupId](#page-192-0) 1 [\[ECUC\\_SD\\_00061\]](#page-192-1) [SdEventHandlerHandleId](#page-192-2) 1 [\[ECUC\\_SD\\_00112\]](#page-192-3) [SdEventHandlerMulticastThreshold](#page-193-0) 1 [\[ECUC\\_SD\\_00097\]](#page-193-1) [SdEventHandlerTimerRef](#page-193-2) 0..1 [\[ECUC\\_SD\\_00113\]](#page-193-3)

+parameter

+parameter

+parameter

min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

SdIpAddressType:

SdMaxNumOfIpAddressesInAcl: EcucIntegerParamDef

EcucEnumerationParamDef SD\_AF\_INET:

+literal

+literal

SdServerService: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdServerServiceAllowedConsumers: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-191-0"></span>**10.2.18 SdEventHandler**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Container Name** SdEventHandler **Parent Container** [SdServerService](#page-182-1)

4

[SdEventHandlerTcp](#page-197-1) 0..1 The subcontainer including the Routing Groups for Activation

[SdEventHandlerUdp](#page-198-1) 0..1 The subcontainer including the Routing Groups for Activation

<span id="page-192-1"></span>**[ECUC\_SD\_00061] Definition of EcucIntegerParamDef SdEventHandlerEvent**

**Description** The EventGroup Id of this EventGroup as a unique identifier of the EventGroup in this

**Pre-compile time** X All Variants

Eventgroup ID 0x0000 is reserved.

**Link time** –

**Post-build time** –

**Description** The HandleId by which the BswM can identify this EventGroup.

<span id="page-192-3"></span>**[ECUC\_SD\_00112] Definition of EcucIntegerParamDef SdEventHandlerHandleId**

<span id="page-192-2"></span>5

193 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

subscription).

<span id="page-192-0"></span>before subscription).

and Trigger Transmit for Events sent over TCP.

and Trigger Transmit for Events sent over UDP.

service. This identifier is used for EventGroup entries as well. Please note, that the

The activation ref (or triggering ref if no activation ref exists) is also being used for identification of the related socket connections in order to find the related client by iterating the Sd EventHandlerTcp elements (remote address statically configured or automatically set by opening TCP connection before

The activation ref (or triggering ref if no activation ref exists) is also being used for identification of the related socket connections in order to set the remote address (either unicast address or multicast address) of the client or find the related client by iterating the SdEventHandlerUdp elements (remote address statically configured or automatically set by method call

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** SdEventHandlerEventGroupId

**Parent Container** [SdEventHandler](#page-191-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: local

**Parameter Name** SdEventHandlerHandleId

**Parent Container** [SdEventHandler](#page-191-1)

**Multiplicity** 1

**Included Containers**

c

c

d

**GroupId** d

4

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-193-1"></span>**[ECUC\_SD\_00097] Definition of EcucIntegerParamDef SdEventHandlerMulticast**

**Description** Specifies the number of subscribed clients with different endpoint information (see

Eventgroup multicast connections will be used.

Eventhandler Multicast connection.

<span id="page-193-0"></span>SWS\_SD\_00754) that triggers the Server to change the transmission of events via the

If configured to 1 the first client and all further subscribed clients will be served via the Eventhandler Multicast connection as configured in SdMulticastEventSoConRef. If configured to n up to n-1 clients with different endpoint information will be served via Consumed Evengroup unicast connections and Consumed Eventgroup multicast connections. As soon as the number of subscribed clients with different endpoint information reaches n, then all subscribed clients are served via the Eventhandler

If configured to 0 only Consumed Evengroup unicast connections and Consumed

Multicast connection as configured in SdMulticastEventSoConRef.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This does not influence the handling of initial events.

<span id="page-193-3"></span>**[ECUC\_SD\_00113] Definition of EcucReferenceDef SdEventHandlerTimerRef** d

<span id="page-193-2"></span>5

194 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** The reference of the SdServerTimer container for this EventGroup.

withAuto = true

**Parameter Name** SdEventHandlerMulticastThreshold

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [SdEventHandler](#page-191-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** SdEventHandlerTimerRef

**Parent Container** [SdEventHandler](#page-191-1)

**Multiplicity** 0..1

**Type** EcucIntegerParamDef

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

**Threshold** d

4

195 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** Reference to [SdServerTimer](#page-201-1)

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

SdEventTriggeringRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

SdEventActivationRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+reference

+reference

+reference

+destination

SdMulticastEventSoConRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

SdEventHandler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> SdServerTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+destination

SoAdSocketId: EcucIntegerParamDef

SoAdSocketConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SdEventHandlerEventGroupId: EcucIntegerParamDef

SdEventHandlerTimerRef: EcucReferenceDef

**Figure 10.11: SdEventHandler Container**

**[ECUC\_SD\_00094] Definition of EcucParamConfContainerDef SdEventHandler**

196 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

lowerMultiplicity = 0 upperMultiplicity = 1

SdEventHandlerHandleId: EcucIntegerParamDef

SdEventHandlerMulticastThreshold: EcucIntegerParamDef

SdEventHandlerMulticast: EcucParamConfContainerDef

SdEventHandlerTcp: EcucParamConfContainerDef

+parameter

SdEventHandlerUdp: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

SoAdRoutingGroupId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+subContainer

+subContainer

+subContainer

+parameter

+parameter

+parameter

+reference

<span id="page-195-0"></span>**10.2.19 SdEventHandlerMulticast**

**Multicast** d

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65534

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535

**Container Name** SdEventHandlerMulticast

**Parameter Name** SdEventActivationRef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Parameter Name** SdMulticastEventSoConRef **Parent Container** [SdEventHandlerMulticast](#page-196-0)

path (UDP).

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-196-0"></span>Multicast.

**Description** The subcontainer including the Routing Group for Activation of Events sent over

Subscribe EventGroup Ack entry.

[SdEventActivationRef](#page-196-1) 0..1 [\[ECUC\\_SD\\_00096\]](#page-196-2) [SdMulticastEventSoConRef](#page-196-3) 1 [\[ECUC\\_SD\\_00118\]](#page-196-4)

<span id="page-196-2"></span>**[ECUC\_SD\_00096] Definition of EcucReferenceDef SdEventActivationRef** d

**Description** Reference to a SoAdRoutingGroup for activation of the data path for a subscribed

ActivationRef referenced by SdEventHandlerUdp

<span id="page-196-4"></span>**[ECUC\_SD\_00118] Definition of EcucReferenceDef SdMulticastEventSoConRef**

**Description** Reference to the SoAdSocketConnection representing the Eventhandler Multicast data

<span id="page-196-3"></span>5

197 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Parent Container** [SdEventHandlerMulticast,](#page-196-0) [SdEventHandlerTcp,](#page-197-1) [SdEventHandlerUdp](#page-198-1)

**Type** Symbolic name reference to SoAdRoutingGroup

**Parameter Name Multiplicity ECUC ID**

The activation ref is also being used for identification of the related Socket Connection in order to find the Multicast Address used in the Multicast Option referenced by the

<span id="page-196-1"></span>client (start sending events after subscribe). This is usually equal to the SdEvent

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [SdEventHandler](#page-191-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

d

4

**[ECUC\_SD\_00093] Definition of EcucParamConfContainerDef SdEventHandler**

**Description** The subcontainer including the Routing Groups for Activation and Trigger Transmit for

<span id="page-197-2"></span>For parameter table [\[ECUC\\_SD\\_00096\]](#page-196-2) [SdEventActivationRef,](#page-196-1) see definition below

198 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

The activation ref (or triggering ref if no activation ref exists) is also being used for identification of the related socket connections in order to find the related client by iterating the SdEventHandlerTcp elements (remote address statically configured or

automatically set by opening TCP connection before subscription).

<span id="page-197-1"></span>Events sent over TCP.

**Parameter Name Multiplicity ECUC ID**

[SdEventActivationRef](#page-197-2) 0..1 [\[ECUC\\_SD\\_00096\]](#page-196-2) [SdEventTriggeringRef](#page-198-2) 0..1 [\[ECUC\\_SD\\_00095\]](#page-198-3)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** Symbolic name reference to SoAdSocketConnection

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-197-0"></span>**10.2.20 SdEventHandlerTcp**

**Container Name** SdEventHandlerTcp **Parent Container** [SdEventHandler](#page-191-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

container [SdEventHandlerMulticast.](#page-196-0)

c

c

**Tcp** d

<span id="page-198-3"></span>**[ECUC\_SD\_00095] Definition of EcucReferenceDef SdEventTriggeringRef** d

**Description** Reference to a SoAdRoutingGroup that is used for triggered transmit. Triggering is

<span id="page-198-2"></span>needed to sent out initial events on the server side after a client got subscribed.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_SD\_00092] Definition of EcucParamConfContainerDef SdEventHandler**

**Description** The subcontainer including the Routing Groups for Activation and Trigger Transmit for

automatically set by method call before subscription).

<span id="page-198-4"></span>For parameter table [\[ECUC\\_SD\\_00096\]](#page-196-2) [SdEventActivationRef,](#page-196-1) see definition below

199 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

The activation ref (or triggering ref if no activation ref exists) is also being used for identification of the related socket connections in order to set the remote address (either unicast address or multicast address) of the client or find the related client by iterating the SdEventHandlerUdp elements (remote address statically configured or

<span id="page-198-1"></span>Events sent over UDP.

**Parameter Name Multiplicity ECUC ID**

[SdEventActivationRef](#page-198-4) 0..1 [\[ECUC\\_SD\\_00096\]](#page-196-2) [SdEventTriggeringRef](#page-199-3) 0..1 [\[ECUC\\_SD\\_00095\]](#page-198-3)

**Parameter Name** SdEventTriggeringRef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-198-0"></span>**10.2.21 SdEventHandlerUdp**

**Container Name** SdEventHandlerUdp **Parent Container** [SdEventHandler](#page-191-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

container [SdEventHandlerMulticast.](#page-196-0)

c

c

**Udp** d

**Parent Container** [SdEventHandlerTcp,](#page-197-1) [SdEventHandlerUdp](#page-198-1)

**Type** Symbolic name reference to SoAdRoutingGroup

<span id="page-199-3"></span>For parameter table [\[ECUC\\_SD\\_00095\]](#page-198-3) [SdEventTriggeringRef,](#page-198-2) see definition below

**[ECUC\_SD\_00087] Definition of EcucParamConfContainerDef SdProvidedMeth-**

**Description** Container element for representing the needed elements of the data path for the methods provided by the service.

<span id="page-199-5"></span>**[ECUC\_SD\_00090] Definition of EcucReferenceDef SdServerServiceActivation**

<span id="page-199-6"></span>**[ECUC\_SD\_00032] Definition of EcucParamConfContainerDef SdServerCapabil-**

200 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Reference to a SoAdRoutingGroup to activated and deactivate the data path for

<span id="page-199-4"></span>methods of the service.

**Type** Symbolic name reference to SoAdRoutingGroup

**Parameter Name Multiplicity ECUC ID**

[SdServerServiceActivationRef](#page-199-4) 1 [\[ECUC\\_SD\\_00090\]](#page-199-5)

container [SdEventHandlerTcp.](#page-197-1)

<span id="page-199-0"></span>**10.2.22 SdProvidedMethods**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

<span id="page-199-2"></span>**Container Name** SdProvidedMethods **Parent Container** [SdServerService](#page-182-1)

**Parameter Name** SdServerServiceActivationRef

**Parent Container** [SdProvidedMethods](#page-199-2)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

<span id="page-199-1"></span>**10.2.23 SdServerCapabilityRecord**

**Value Configuration Class**

**ods** d

c

c

**ityRecord** d

**Ref** d

**Container Name** SdServerCapabilityRecord

**Parameter Name** SdServerCapabilityRecordKey **Parent Container** [SdServerCapabilityRecord](#page-200-0) **Description** Defines a CapabilityRecord key.

**Parameter Name** SdServerCapabilityRecordValue **Parent Container** [SdServerCapabilityRecord](#page-200-0)

**Type** EcucStringParamDef

**Description** Defines the corresponding CapabilityRecord value.

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Description** Sd uses capability records to store arbitrary name/value pairs conveying additional information about the named service.

password required for this service)

presently installed)

**Parameter Name Multiplicity ECUC ID**

[SdServerCapabilityRecordKey](#page-200-1) 1 [\[ECUC\\_SD\\_00033\]](#page-200-2) [SdServerCapabilityRecordValue](#page-200-3) 0..1 [\[ECUC\\_SD\\_00034\]](#page-200-4)

<span id="page-200-2"></span>**[ECUC\_SD\_00033] Definition of EcucStringParamDef SdServerCapabilityRecord**

<span id="page-200-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-200-4"></span>**[ECUC\_SD\_00034] Definition of EcucStringParamDef SdServerCapabilityRecord**

<span id="page-200-3"></span>5

201 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-200-0"></span>The following use cases are supported: 1) Key present, with no value (e.g. "passreq" --

2) Key present, with empty value (e.g. "PlugIns=" server supports plugins, but none are

3) Key present, with non-empty value (e.g. "PlugIns=JPEG,MPEG2,MPEG4")

**Parent Container** [SdServerService](#page-182-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**Value** d

**Key** d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_SD\_00035] Definition of EcucParamConfContainerDef SdServerTimer** d

**Description** This container specifies all timers used by the Service Discovery module for Server

202 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

<span id="page-201-0"></span>**10.2.24 SdServerTimer**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Scope / Dependency** scope: local

**Container Name** SdServerTimer **Parent Container** [SdInstance](#page-151-1)

<span id="page-201-1"></span>Services.

**Parameter Name Multiplicity ECUC ID**

[SdServerTimerInitialOfferDelayMax](#page-202-0) 0..1 [\[ECUC\\_SD\\_00039\]](#page-202-1) [SdServerTimerInitialOfferDelayMin](#page-202-2) 0..1 [\[ECUC\\_SD\\_00038\]](#page-202-3) [SdServerTimerInitialOfferRepetitionBaseDelay](#page-203-0) 0..1 [\[ECUC\\_SD\\_00041\]](#page-203-1) [SdServerTimerInitialOfferRepetitionsMax](#page-203-2) 0..1 [\[ECUC\\_SD\\_00040\]](#page-203-3) [SdServerTimerOfferCyclicDelay](#page-204-0) 0..1 [\[ECUC\\_SD\\_00076\]](#page-204-1) [SdServerTimerRequestResponseMaxDelay](#page-204-2) 1 [\[ECUC\\_SD\\_00114\]](#page-204-3) [SdServerTimerRequestResponseMinDelay](#page-205-2) 1 [\[ECUC\\_SD\\_00115\]](#page-205-3) [SdServerTimerTTL](#page-205-4) 1 [\[ECUC\\_SD\\_00037\]](#page-205-1)

**Value Configuration Class**

c

<span id="page-202-1"></span>**[ECUC\_SD\_00039] Definition of EcucFloatParamDef SdServerTimerInitialOffer**

**Description** Max value in [s] to delay randomly the first offer. This parameter is mandatory for

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-202-3"></span>**[ECUC\_SD\_00038] Definition of EcucFloatParamDef SdServerTimerInitialOffer**

**Description** Min value in [s] to delay randomly the first offer. This parameter is mandatory for Server

203 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Parameter Name** SdServerTimerInitialOfferDelayMax

<span id="page-202-0"></span>ServerService.

**Parent Container** [SdServerTimer](#page-201-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**DelayMin** d

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [SdServerTimer](#page-201-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** SdServerTimerInitialOfferDelayMin

<span id="page-202-2"></span>Service.

**DelayMax** d

<span id="page-203-1"></span>**[ECUC\_SD\_00041] Definition of EcucFloatParamDef SdServerTimerInitialOffer**

**Description** The base delay in [s] for offer repetitions. Successive offers have an exponential back

mandatory for ServerService.

<span id="page-203-0"></span>off delay (1x base delay, 2x base delay, 4x base delay, ...). This parameter is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

204 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-203-3"></span>**[ECUC\_SD\_00040] Definition of EcucIntegerParamDef SdServerTimerInitialOffer**

**Description** Configure the maximum amount of offer repetition. This parameter is mandatory for

**Parameter Name** SdServerTimerInitialOfferRepetitionBaseDelay

**RepetitionBaseDelay** d

**Parent Container** [SdServerTimer](#page-201-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**RepetitionsMax** d

c

c

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [SdServerTimer](#page-201-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 10 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SdServerTimerInitialOfferRepetitionsMax

<span id="page-203-2"></span>ServerService.

<span id="page-204-1"></span>**[ECUC\_SD\_00076] Definition of EcucFloatParamDef SdServerTimerOfferCyclic**

**Description** Interval between cyclic offers in the main phase. This parameter is mandatory for

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-204-2"></span>dependency: SdServerTimerTTL > SdServerTimerOfferCyclicDelay

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-204-3"></span>**[ECUC\_SD\_00114] Definition of EcucFloatParamDef SdServerTimerRequestRe-**

205 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** Maximum allowable response delay to entries received by multicast in seconds.

**Parameter Name** SdServerTimerOfferCyclicDelay

<span id="page-204-0"></span>ServerService.

**Parameter Name** SdServerTimerRequestResponseMaxDelay

**Parent Container** [SdServerTimer](#page-201-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**sponseMaxDelay** d

**Value Configuration Class**

c

c

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [SdServerTimer](#page-201-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Delay** d

<span id="page-205-3"></span>**[ECUC\_SD\_00115] Definition of EcucFloatParamDef SdServerTimerRequestRe-**

<span id="page-205-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-205-4"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: SdServerTimerTTL > SdServerTimerOfferCyclic

**[ECUC\_Sd\_00155] Definition of EcucParamConfContainerDef SdServerService**

206 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** Minimum allowable response delay to entries received by multicast in seconds.

<span id="page-205-1"></span>**[ECUC\_SD\_00037] Definition of EcucIntegerParamDef SdServerTimerTTL** d

**Parameter Name** SdServerTimerRequestResponseMinDelay

**Parent Container** [SdServerTimer](#page-201-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** SdServerTimerTTL **Parent Container** [SdServerTimer](#page-201-1)

**Type** EcucIntegerParamDef

**Range** 1 .. 16777215

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**AllowedConsumers**

*Status:* DRAFT

**Description** Time to live for offer service.

<span id="page-205-0"></span>**10.2.25 SdServerServciceAllowedConsumers**

**sponseMinDelay** d

**Value Configuration Class**

c

c

d

**Container Name** SdServerServiceAllowedConsumers

<span id="page-206-2"></span>Service.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[SdIpAddress](#page-206-3) 1 [\[ECUC\\_Sd\\_00148\]](#page-207-0) [SdIpAddressType](#page-206-4) 1 [\[ECUC\\_Sd\\_00149\]](#page-207-1)

<span id="page-206-3"></span>For parameter table [\[ECUC\\_Sd\\_00148\]](#page-207-0) [SdIpAddress,](#page-207-2) see definition below container

<span id="page-206-4"></span>For parameter table [\[ECUC\\_Sd\\_00149\]](#page-207-1) [SdIpAddressType,](#page-207-3) see definition below con-

<span id="page-206-5"></span>**[ECUC\_Sd\_00147] Definition of EcucParamConfContainerDef SdClientServiceAl-**

207 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-206-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** The container defines the allowed providers for this ClientService. **Tags:** atp.Status=draft

**Description** This container defines a list of consumers that are allowed to access this SdServer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [SdServerService](#page-182-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**lowedProvider** *Status:* DRAFT

[SdClientServiceAllowedProvider.](#page-206-1)

tainer [SdClientServiceAllowedProvider.](#page-206-1)

<span id="page-206-0"></span>**10.2.26 SdClientServciceAllowedProvider**

**Container Name** SdClientServiceAllowedProvider

**Parent Container** [SdClientService](#page-153-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

c

d

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** SdIpAddress

**Scope / Dependency** scope: ECU

**Parameter Name** SdIpAddressType

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Type** EcucStringParamDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

*Status:* DRAFT

c

d

c

d

**Range**

**Parameter Name Multiplicity ECUC ID**

[SdIpAddress](#page-207-2) 1 [\[ECUC\\_Sd\\_00148\]](#page-207-0) [SdIpAddressType](#page-207-3) 1 [\[ECUC\\_Sd\\_00149\]](#page-207-1)

<span id="page-207-0"></span>**[ECUC\_Sd\_00148] Definition of EcucStringParamDef SdIpAddress**

**Parent Container** [SdClientServiceAllowedProvider,](#page-206-1) [SdServerServiceAllowedConsumers](#page-206-2) **Description** This parameter defines the IP Address of the remote communication partner.

**Link time** –

**Post-build time** –

<span id="page-207-1"></span>**[ECUC\_Sd\_00149] Definition of EcucEnumerationParamDef SdIpAddressType**

**Description** This parameter defines the IP version that is used for communication with the remote

SD\_AF\_INET IPv4 address

SD\_AF\_INET6 IPv6 address

5

208 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Parent Container** [SdClientServiceAllowedProvider,](#page-206-1) [SdServerServiceAllowedConsumers](#page-206-2)

<span id="page-207-3"></span>communication partner. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

<span id="page-207-2"></span>**Tags:** atp.Status=draft

SdServerTimerTTL: EcucIntegerParamDef

SdServerTimerRequestResponseMaxDelay: EcucFloatParamDef

EcucFloatParamDef

SdServerTimerInitialOfferRepetitionsMax: EcucIntegerParamDef

min = 1 max = 16777215

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 10 lowerMultiplicity = 0 upperMultiplicity = 1

4

**Link time** –

**Post-build time** –

SdServerTimerInitialOfferDelayMin: EcucFloatParamDef

SdServerTimerInitialOfferRepetitionBaseDelay: EcucFloatParamDef

SdServerTimerRequestResponseMinDelay: EcucFloatParamDef

**Figure 10.12: SdServerTimer Container**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

209 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SdServerTimerOfferCyclicDelay: EcucFloatParamDef

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

<span id="page-208-0"></span>**10.3 Published Information**

+parameter

+parameter

min = 0 lowerMultiplicity = 0

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

**Value Configuration Class**

SdServerTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

c

**Scope / Dependency** scope: ECU

**Pre-compile time** X All Variants

upperMultiplicity = 1 SdServerTimerInitialOfferDelayMax:

+parameter

+parameter

+parameter

+parameter

<span id="page-209-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R24-11**

<span id="page-209-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-209-3"></span>**A.1.2 Changed Specification Items in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-209-1"></span>**A.1 Traceable item history of this document according to**

[\[ECUC\\_Sd\\_00158\]](#page-156-5) [\[SWS\\_Sd\\_00801\]](#page-96-3) [\[SWS\\_Sd\\_00802\]](#page-96-4) [\[SWS\\_Sd\\_00803\]](#page-96-5) [\[SWS\\_-](#page-96-6)

[\[ECUC\\_SD\\_00004\]](#page-182-6) [\[ECUC\\_SD\\_00005\]](#page-153-2) [\[ECUC\\_SD\\_00032\]](#page-199-6) [\[ECUC\\_SD\\_00037\]](#page-205-1) [\[ECUC\\_SD\\_00072\]](#page-164-4) [\[ECUC\\_SD\\_00076\]](#page-204-1) [\[ECUC\\_Sd\\_00146\]](#page-141-2) [\[ECUC\\_Sd\\_00147\]](#page-206-5) [\[ECUC\\_Sd\\_00150\]](#page-143-5) [\[ECUC\\_Sd\\_00156\]](#page-146-1) [\[SWS\\_Sd\\_00001\]](#page-15-6) [\[SWS\\_Sd\\_00003\]](#page-15-5) [\[SWS\\_-](#page-23-2) [Sd\\_00004\]](#page-23-2) [\[SWS\\_Sd\\_00005\]](#page-23-4) [\[SWS\\_Sd\\_00007\]](#page-24-0) [\[SWS\\_Sd\\_00011\]](#page-25-0) [\[SWS\\_Sd\\_00013\]](#page-26-1) [\[SWS\\_Sd\\_00017\]](#page-26-2) [\[SWS\\_Sd\\_00019\]](#page-27-1) [\[SWS\\_Sd\\_00020\]](#page-27-2) [\[SWS\\_Sd\\_00021\]](#page-27-3) [\[SWS\\_-](#page-28-1) [Sd\\_00024\]](#page-28-1) [\[SWS\\_Sd\\_00026\]](#page-28-2) [\[SWS\\_Sd\\_00029\]](#page-29-0) [\[SWS\\_Sd\\_00034\]](#page-34-5) [\[SWS\\_Sd\\_00039\]](#page-55-2) [\[SWS\\_Sd\\_00040\]](#page-55-1) [\[SWS\\_Sd\\_00108\]](#page-103-4) [\[SWS\\_Sd\\_00109\]](#page-103-3) [\[SWS\\_Sd\\_00110\]](#page-103-2) [\[SWS\\_-](#page-102-1) [Sd\\_00114\]](#page-102-1) [\[SWS\\_Sd\\_00117\]](#page-106-5) [\[SWS\\_Sd\\_00120\]](#page-111-2) [\[SWS\\_Sd\\_00121\]](#page-111-3) [\[SWS\\_Sd\\_00122\]](#page-111-1) [\[SWS\\_Sd\\_00125\]](#page-112-2) [\[SWS\\_Sd\\_00126\]](#page-112-3) [\[SWS\\_Sd\\_00131\]](#page-122-3) [\[SWS\\_Sd\\_00133\]](#page-122-4) [\[SWS\\_-](#page-124-0) [Sd\\_00134\]](#page-124-0) [\[SWS\\_Sd\\_00135\]](#page-137-2) [\[SWS\\_Sd\\_00136\]](#page-137-3) [\[SWS\\_Sd\\_00173\]](#page-36-3) [\[SWS\\_Sd\\_00175\]](#page-36-4) [\[SWS\\_Sd\\_00178\]](#page-37-1) [\[SWS\\_Sd\\_00180\]](#page-37-2) [\[SWS\\_Sd\\_00182\]](#page-37-3) [\[SWS\\_Sd\\_00193\]](#page-37-4) [\[SWS\\_-](#page-38-1) [Sd\\_00195\]](#page-38-1) [\[SWS\\_Sd\\_00198\]](#page-38-2) [\[SWS\\_Sd\\_00200\]](#page-38-3) [\[SWS\\_Sd\\_00204\]](#page-38-4) [\[SWS\\_Sd\\_00267\]](#page-48-1) [\[SWS\\_Sd\\_00289\]](#page-51-2) [\[SWS\\_Sd\\_00291\]](#page-51-3) [\[SWS\\_Sd\\_00292\]](#page-39-1) [\[SWS\\_Sd\\_00295\]](#page-47-2) [\[SWS\\_-](#page-47-3) [Sd\\_00296\]](#page-47-3) [\[SWS\\_Sd\\_00297\]](#page-47-4) [\[SWS\\_Sd\\_00298\]](#page-47-5) [\[SWS\\_Sd\\_00299\]](#page-48-2) [\[SWS\\_Sd\\_00301\]](#page-51-4) [\[SWS\\_Sd\\_00304\]](#page-52-1) [\[SWS\\_Sd\\_00307\]](#page-52-2) [\[SWS\\_Sd\\_00317\]](#page-63-0) [\[SWS\\_Sd\\_00318\]](#page-63-2) [\[SWS\\_-](#page-63-4) [Sd\\_00320\]](#page-63-4) [\[SWS\\_Sd\\_00321\]](#page-63-1) [\[SWS\\_Sd\\_00323\]](#page-64-1) [\[SWS\\_Sd\\_00325\]](#page-64-0) [\[SWS\\_Sd\\_00329\]](#page-65-2) [\[SWS\\_Sd\\_00330\]](#page-63-3) [\[SWS\\_Sd\\_00331\]](#page-65-3) [\[SWS\\_Sd\\_00333\]](#page-66-0) [\[SWS\\_Sd\\_00334\]](#page-67-2) [\[SWS\\_-](#page-65-4) [Sd\\_00336\]](#page-65-4) [\[SWS\\_Sd\\_00338\]](#page-67-1) [\[SWS\\_Sd\\_00340\]](#page-67-0) [\[SWS\\_Sd\\_00341\]](#page-68-2) [\[SWS\\_Sd\\_00342\]](#page-68-3) [\[SWS\\_Sd\\_00343\]](#page-69-0) [\[SWS\\_Sd\\_00344\]](#page-69-4) [\[SWS\\_Sd\\_00345\]](#page-70-2) [\[SWS\\_Sd\\_00347\]](#page-70-1) [\[SWS\\_-](#page-71-1) [Sd\\_00348\]](#page-71-1) [\[SWS\\_Sd\\_00349\]](#page-71-2) [\[SWS\\_Sd\\_00350\]](#page-78-1) [\[SWS\\_Sd\\_00351\]](#page-79-0) [\[SWS\\_Sd\\_00352\]](#page-79-1) [\[SWS\\_Sd\\_00353\]](#page-79-2) [\[SWS\\_Sd\\_00354\]](#page-80-1) [\[SWS\\_Sd\\_00355\]](#page-79-3) [\[SWS\\_Sd\\_00357\]](#page-80-2) [\[SWS\\_-](#page-80-3) [Sd\\_00358\]](#page-80-3) [\[SWS\\_Sd\\_00363\]](#page-80-4) [\[SWS\\_Sd\\_00365\]](#page-81-0) [\[SWS\\_Sd\\_00367\]](#page-86-0) [\[SWS\\_Sd\\_00369\]](#page-82-3) [\[SWS\\_Sd\\_00371\]](#page-82-4) [\[SWS\\_Sd\\_00373\]](#page-82-1) [\[SWS\\_Sd\\_00375\]](#page-82-5) [\[SWS\\_Sd\\_00377\]](#page-85-1) [\[SWS\\_-](#page-87-0) [Sd\\_00380\]](#page-87-0) [\[SWS\\_Sd\\_00381\]](#page-88-0) [\[SWS\\_Sd\\_00382\]](#page-89-1) [\[SWS\\_Sd\\_00400\]](#page-23-3) [\[SWS\\_Sd\\_00402\]](#page-28-4) [\[SWS\\_Sd\\_00403\]](#page-71-3) [\[SWS\\_Sd\\_00407\]](#page-113-3) [\[SWS\\_Sd\\_00408\]](#page-113-1) [\[SWS\\_Sd\\_00410\]](#page-114-3) [\[SWS\\_-](#page-114-1) [Sd\\_00411\]](#page-114-1) [\[SWS\\_Sd\\_00437\]](#page-25-1) [\[SWS\\_Sd\\_00438\]](#page-25-2) [\[SWS\\_Sd\\_00439\]](#page-25-3) [\[SWS\\_Sd\\_00440\]](#page-27-4) [\[SWS\\_Sd\\_00442\]](#page-28-5) [\[SWS\\_Sd\\_00443\]](#page-28-6) [\[SWS\\_Sd\\_00448\]](#page-35-0) [\[SWS\\_Sd\\_00449\]](#page-69-1) [\[SWS\\_-](#page-69-2)

210 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[Sd\\_00804\]](#page-96-6) [\[SWS\\_Sd\\_00805\]](#page-35-1) [\[SWS\\_Sd\\_00806\]](#page-83-1) [\[SWS\\_Sd\\_91012\]](#page-120-3)

[Sd\\_00450\]](#page-69-2) [\[SWS\\_Sd\\_00451\]](#page-69-3) [\[SWS\\_Sd\\_00452\]](#page-72-1) [\[SWS\\_Sd\\_00453\]](#page-72-0) [\[SWS\\_Sd\\_00454\]](#page-73-0) [\[SWS\\_Sd\\_00455\]](#page-75-0) [\[SWS\\_Sd\\_00456\]](#page-80-5) [\[SWS\\_Sd\\_00457\]](#page-80-6) [\[SWS\\_Sd\\_00458\]](#page-67-3) [\[SWS\\_-](#page-137-4) [Sd\\_00459\]](#page-137-4) [\[SWS\\_Sd\\_00460\]](#page-137-5) [\[SWS\\_Sd\\_00461\]](#page-40-1) [\[SWS\\_Sd\\_00462\]](#page-77-1) [\[SWS\\_Sd\\_00463\]](#page-78-2) [\[SWS\\_Sd\\_00464\]](#page-78-3) [\[SWS\\_Sd\\_00465\]](#page-85-0) [\[SWS\\_Sd\\_00466\]](#page-40-2) [\[SWS\\_Sd\\_00467\]](#page-40-3) [\[SWS\\_-](#page-40-4) [Sd\\_00468\]](#page-40-4) [\[SWS\\_Sd\\_00469\]](#page-115-2) [\[SWS\\_Sd\\_00470\]](#page-115-0) [\[SWS\\_Sd\\_00471\]](#page-116-3) [\[SWS\\_Sd\\_00472\]](#page-116-1) [\[SWS\\_Sd\\_00473\]](#page-121-3) [\[SWS\\_Sd\\_00474\]](#page-121-1) [\[SWS\\_Sd\\_00475\]](#page-121-2) [\[SWS\\_Sd\\_00476\]](#page-38-5) [\[SWS\\_-](#page-50-1) [Sd\\_00478\]](#page-50-1) [\[SWS\\_Sd\\_00479\]](#page-55-3) [\[SWS\\_Sd\\_00480\]](#page-56-1) [\[SWS\\_Sd\\_00481\]](#page-30-1) [\[SWS\\_Sd\\_00482\]](#page-57-1) [\[SWS\\_Sd\\_00488\]](#page-58-1) [\[SWS\\_Sd\\_00489\]](#page-58-2) [\[SWS\\_Sd\\_00491\]](#page-60-1) [\[SWS\\_Sd\\_00492\]](#page-60-2) [\[SWS\\_-](#page-61-1) [Sd\\_00493\]](#page-61-1) [\[SWS\\_Sd\\_00494\]](#page-61-2) [\[SWS\\_Sd\\_00495\]](#page-61-3) [\[SWS\\_Sd\\_00497\]](#page-112-1) [\[SWS\\_Sd\\_00503\]](#page-48-3) [\[SWS\\_Sd\\_00504\]](#page-49-1) [\[SWS\\_Sd\\_00600\]](#page-89-2) [\[SWS\\_Sd\\_00601\]](#page-89-3) [\[SWS\\_Sd\\_00605\]](#page-62-1) [\[SWS\\_-](#page-65-1) [Sd\\_00606\]](#page-65-1) [\[SWS\\_Sd\\_00607\]](#page-113-2) [\[SWS\\_Sd\\_00608\]](#page-114-2) [\[SWS\\_Sd\\_00609\]](#page-115-1) [\[SWS\\_Sd\\_00610\]](#page-116-2) [\[SWS\\_Sd\\_00611\]](#page-49-2) [\[SWS\\_Sd\\_00612\]](#page-49-3) [\[SWS\\_Sd\\_00651\]](#page-56-2) [\[SWS\\_Sd\\_00663\]](#page-45-3) [\[SWS\\_-](#page-52-3) [Sd\\_00693\]](#page-52-3) [\[SWS\\_Sd\\_00695\]](#page-84-1) [\[SWS\\_Sd\\_00696\]](#page-57-2) [\[SWS\\_Sd\\_00697\]](#page-26-4) [\[SWS\\_Sd\\_00698\]](#page-53-3) [\[SWS\\_Sd\\_00699\]](#page-28-3) [\[SWS\\_Sd\\_00700\]](#page-29-1) [\[SWS\\_Sd\\_00701\]](#page-54-1) [\[SWS\\_Sd\\_00702\]](#page-90-2) [\[SWS\\_-](#page-90-0) [Sd\\_00703\]](#page-90-0) [\[SWS\\_Sd\\_00704\]](#page-90-1) [\[SWS\\_Sd\\_00706\]](#page-91-0) [\[SWS\\_Sd\\_00708\]](#page-56-3) [\[SWS\\_Sd\\_00709\]](#page-29-2) [\[SWS\\_Sd\\_00711\]](#page-91-2) [\[SWS\\_Sd\\_00712\]](#page-87-2) [\[SWS\\_Sd\\_00713\]](#page-88-1) [\[SWS\\_Sd\\_00716\]](#page-59-0) [\[SWS\\_-](#page-59-1) [Sd\\_00717\]](#page-59-1) [\[SWS\\_Sd\\_00718\]](#page-59-2) [\[SWS\\_Sd\\_00719\]](#page-60-3) [\[SWS\\_Sd\\_00720\]](#page-45-2) [\[SWS\\_Sd\\_00721\]](#page-83-0) [\[SWS\\_Sd\\_00722\]](#page-84-0) [\[SWS\\_Sd\\_00723\]](#page-26-3) [\[SWS\\_Sd\\_00724\]](#page-61-4) [\[SWS\\_Sd\\_00725\]](#page-61-5) [\[SWS\\_-](#page-82-2) [Sd\\_00730\]](#page-82-2) [\[SWS\\_Sd\\_00731\]](#page-87-1) [\[SWS\\_Sd\\_00732\]](#page-68-1) [\[SWS\\_Sd\\_00733\]](#page-70-0) [\[SWS\\_Sd\\_00734\]](#page-91-1) [\[SWS\\_Sd\\_00735\]](#page-30-2) [\[SWS\\_Sd\\_00736\]](#page-31-0) [\[SWS\\_Sd\\_00737\]](#page-31-1) [\[SWS\\_Sd\\_00738\]](#page-31-2) [\[SWS\\_-](#page-31-3) [Sd\\_00739\]](#page-31-3) [\[SWS\\_Sd\\_00740\]](#page-32-0) [\[SWS\\_Sd\\_00741\]](#page-86-1) [\[SWS\\_Sd\\_00743\]](#page-76-2) [\[SWS\\_Sd\\_00744\]](#page-92-3) [\[SWS\\_Sd\\_00745\]](#page-92-4) [\[SWS\\_Sd\\_00746\]](#page-93-3) [\[SWS\\_Sd\\_00747\]](#page-93-4) [\[SWS\\_Sd\\_00748\]](#page-93-2) [\[SWS\\_-](#page-94-2) [Sd\\_00749\]](#page-94-2) [\[SWS\\_Sd\\_00750\]](#page-94-3) [\[SWS\\_Sd\\_00751\]](#page-81-1) [\[SWS\\_Sd\\_00752\]](#page-48-4) [\[SWS\\_Sd\\_00753\]](#page-73-1) [\[SWS\\_Sd\\_00754\]](#page-74-0) [\[SWS\\_Sd\\_00755\]](#page-41-1) [\[SWS\\_Sd\\_00756\]](#page-41-2) [\[SWS\\_Sd\\_00757\]](#page-52-4) [\[SWS\\_-](#page-53-4) [Sd\\_00758\]](#page-53-4) [\[SWS\\_Sd\\_00759\]](#page-33-2) [\[SWS\\_Sd\\_00760\]](#page-62-2) [\[SWS\\_Sd\\_00761\]](#page-77-2) [\[SWS\\_Sd\\_00762\]](#page-15-7) [\[SWS\\_Sd\\_00764\]](#page-95-1) [\[SWS\\_Sd\\_00765\]](#page-95-2) [\[SWS\\_Sd\\_00766\]](#page-95-3) [\[SWS\\_Sd\\_00767\]](#page-95-4) [\[SWS\\_-](#page-97-4) [Sd\\_00784\]](#page-97-4) [\[SWS\\_Sd\\_00785\]](#page-98-2) [\[SWS\\_Sd\\_00786\]](#page-98-3) [\[SWS\\_Sd\\_00787\]](#page-99-1) [\[SWS\\_Sd\\_00788\]](#page-99-4) [\[SWS\\_Sd\\_00793\]](#page-100-1) [\[SWS\\_Sd\\_00795\]](#page-101-1) [\[SWS\\_Sd\\_00796\]](#page-101-2) [\[SWS\\_Sd\\_00798\]](#page-102-2) [\[SWS\\_-](#page-43-1) [Sd\\_00799\]](#page-43-1) [\[SWS\\_Sd\\_00800\]](#page-44-2) [\[SWS\\_Sd\\_01503\]](#page-59-3) [\[SWS\\_Sd\\_04089\]](#page-58-3) [\[SWS\\_Sd\\_07016\]](#page-59-4)

211 of 211 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[\[SWS\\_Sd\\_10503\]](#page-48-5) [\[SWS\\_Sd\\_91011\]](#page-119-1)

[SWS\_Sd\_00792]

<span id="page-210-0"></span>**A.1.3 Deleted Specification Items in R24-11**