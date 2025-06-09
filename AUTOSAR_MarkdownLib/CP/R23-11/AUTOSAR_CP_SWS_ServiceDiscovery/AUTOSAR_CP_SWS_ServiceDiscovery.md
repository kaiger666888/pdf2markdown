**Document Title** Specification of Service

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

**Document Identification No** 616

Discovery

**Document Change History**

• Added Secure SOME/IP-ACL

• TTL for FindService enteries

servers was added

items

5

1 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

*specification*

• Minor bugfixes and editorial changes

• Minor bugfixes and editorial changes

• Consideration of the connection status of a security associations for clients and

• Introduced optional functionality to subscribe to a multicast address pre-defined by a ClientService

• Harmonization of *Specification of Service Discovery* and *Service Discovery Protocol specification*: **–** removal of duplicate specification

**–** moving of specification items from *Specification of Service Discovery* to

• Minor bugfixes and editorial changes

*Service Discovery Protocol*

• Alignments with Service Discovery

• Service activation depending on PNCs

• Retry mechanism in combination with

• EventGroup subscription updates from

SubscribeEventgroupNack handling

• Major improvement (SoAd interaction)

• Debugging support marked as obsolete

• Fixed Service Migration support at client

• Support for more efficient SoAd interface

• Optimized StopSubscribe/Subscribe

• More detailed endpoint handling

• More detailed message building

• Retry subscription feature added

• Load Balancing Option added

• Changed Document Status from Final to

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

• Editorial changes

side

load

5

2 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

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

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

• No major changes have been made

• Removed chapter(s) on change

• Editorial changes

documentation

• Initial Release

4

3 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

AUTOSAR Release Management

AUTOSAR Release Management

2013-10-31 4.1.2

2013-03-15 4.1.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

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

[7 Functional specification](#page-17-0) 18

5 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[7.1 Background & Rationale](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2 Requirements](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 General requirements](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 Ethernet Communication](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [7.2.3 State Handling](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.4 Interaction with Socket Adaptor](#page-23-0) . . . . . . . . . . . . . . . . . 24 [7.2.5 Subscribe Eventgroup retry handling](#page-24-0) . . . . . . . . . . . . . . 25 [7.3 Message format](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3.1 Request ID](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.3.2 Protocol Version field](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . 29 [7.3.3 Interface Version field](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . 29 [7.3.4 Message Type field](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . 29 [7.3.5 Return Code field](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.3.6 Flags field](#page-28-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.3.7 Reserved field](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.3.8 Entries Array](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.3.8.1 Entry Format Type 1](#page-29-2) . . . . . . . . . . . . . . . . . . 30 [7.3.8.2 Entry Format Type 2](#page-30-0) . . . . . . . . . . . . . . . . . . 31

[5.1 AUTOSAR BSW Scheduler](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.2 AUTOSAR BSW Mode Manager](#page-14-2) . . . . . . . . . . . . . . . . . . . . . 15 [5.3 AUTOSAR Socked Adaptor](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.4 AUTOSAR Default Error Tracer](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . 15 [5.5 AUTOSAR Diagnostic Event Manager](#page-15-0) . . . . . . . . . . . . . . . . . . 16 [5.6 AUTOSAR Non Volatile Memory](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . 16 [5.7 File structure](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.7.1 Code file structure](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.7.2 Header file structure](#page-15-4) . . . . . . . . . . . . . . . . . . . . . . . 16

[3.1 Input documents & related standards and norms](#page-12-1) . . . . . . . . . . . . 13 [3.2 Related specification](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Limitations for communication with Adaptive Platform](#page-13-2) . . . . . . . . . . 14 [4.3 Applicability to car domains](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[7.3.9 Options Array](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.3.9.1 Configuration Option](#page-31-1) . . . . . . . . . . . . . . . . . . 32 [7.3.9.2 IPv4 Endpoint Option](#page-32-0) . . . . . . . . . . . . . . . . . . 33 [7.3.9.3 IPv6 Endpoint Option](#page-33-0) . . . . . . . . . . . . . . . . . . 34 [7.3.9.4 IPv4 Multicast Option](#page-34-0) . . . . . . . . . . . . . . . . . . 35 [7.3.9.5 IPv6 Multicast Option](#page-34-1) . . . . . . . . . . . . . . . . . . 35 [7.3.9.6 IPv4 SD Endpoint Option](#page-35-0) . . . . . . . . . . . . . . . 36 [7.3.9.7 IPv6 SD Endpoint Option](#page-35-1) . . . . . . . . . . . . . . . 36 [7.3.9.8 Handling missing, redundant, and conflicting Options](#page-36-0) 37 [7.3.9.9 Security considerations for Options](#page-37-0) . . . . . . . . . . 38 [7.3.10 Entries referencing Options](#page-37-1) . . . . . . . . . . . . . . . . . . . 38 [7.4 Service Discovery Entry Types](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . 40 [7.4.1 Entries for Services \(common requirements\)](#page-39-1) . . . . . . . . . 40 [7.4.2 FindService entry](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.4.3 OfferService entry](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.4.4 Building OfferService entries](#page-41-0) . . . . . . . . . . . . . . . . . . 42 [7.4.5 StopOfferService entry](#page-42-0) . . . . . . . . . . . . . . . . . . . . . 43 [7.4.6 Eventgroup Entries \(Common requirements\)](#page-42-1) . . . . . . . . . 43 [7.4.7 SubscribeEventgroup entry](#page-42-2) . . . . . . . . . . . . . . . . . . . 43 [7.4.8 StopSubscribeEventgroup entry](#page-43-0) . . . . . . . . . . . . . . . . 44 [7.4.9 SubscribeEventgroupAck entry](#page-43-1) . . . . . . . . . . . . . . . . . 44 [7.4.10 SubscribeEventgroupNack entry](#page-43-2) . . . . . . . . . . . . . . . . 44 [7.4.11 Building SubscribeEventgroup entries](#page-44-0) . . . . . . . . . . . . . 45 [7.5 Sending and Receiving of Messages](#page-45-0) . . . . . . . . . . . . . . . . . . . 46 [7.5.1 Sequence for message transmission](#page-46-0) . . . . . . . . . . . . . . 47 [7.5.2 Sequence for message reception](#page-46-1) . . . . . . . . . . . . . . . 47 [7.5.3 Receiving Entries](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.5.3.1 Answering behaviour, if receiving Service Discovery](#page-48-0)

[Entries via Multicast address](#page-48-0) . . . . . . . . . . . . . 49

[7.6 Timings and repetitions for Server Service and Event Handlers](#page-50-0) . . . . 51 [7.6.1 Initial Wait Phase for Server Services](#page-50-1) . . . . . . . . . . . . . 51 [7.6.2 Repetition Phase for Server Services](#page-52-0) . . . . . . . . . . . . . 53 [7.6.3 Main Phase for Server Services](#page-55-0) . . . . . . . . . . . . . . . . 56 [7.6.4 Fan out control](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [7.6.5 Sharing of SdServerTimer](#page-61-0) . . . . . . . . . . . . . . . . . . . 62 [7.7 Timings and repetitions for Client Service and Consumed Eventgroups](#page-62-0) 63 [7.7.1 Down Phase for Client Services](#page-62-1) . . . . . . . . . . . . . . . . 63 [7.7.2 Initial Wait Phase for Client Services](#page-63-0) . . . . . . . . . . . . . . 64 [7.7.3 Repetition Phase for Client Services](#page-64-0) . . . . . . . . . . . . . . 65 [7.7.4 Main Phase for Client Services](#page-66-0) . . . . . . . . . . . . . . . . . 67 [7.7.5 Fan in control](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [7.7.6 Sharing of SdClientTimer](#page-73-0) . . . . . . . . . . . . . . . . . . . . 74 [7.8 Handling of SdServiceGroupS](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . 74 [7.8.1 SdServiceGroup definitions](#page-73-2) . . . . . . . . . . . . . . . . . . . 74 [7.8.1.1 Initialization of SdServiceGroupS](#page-75-0) . . . . . . . . . . . 76 [7.8.1.2 Starting of SdServiceGroupS](#page-75-1) . . . . . . . . . . . . . 76

6 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[7.8.1.3 Stopping of SdServiceGroupS](#page-75-2) . . . . . . . . . . . . . 76

[7.9 SOME/IP-ACL](#page-75-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [7.9.1 ACL Configuration](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . 77 [7.9.1.1 ACL update](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . 77 [7.9.2 ACL Policy Check](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . 78 [7.9.2.1 Client ACL](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . 78 [7.9.2.2 Server ACL](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . 79

[7.10 Security Events](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [7.11 Error Classification](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [7.11.1 Development Errors](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . 82 [7.11.2 Runtime Errors](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [7.11.3 Transient Faults](#page-81-2) . . . . . . . . . . . . . . . . . . . . . . . . . 82 [7.11.4 Production Errors](#page-81-3) . . . . . . . . . . . . . . . . . . . . . . . . 82 [7.11.5 Extended Production Errors](#page-82-0) . . . . . . . . . . . . . . . . . . . 83 [7.11.5.1 SD\\_E\\_OUT\\_OF\\_RES](#page-82-1) . . . . . . . . . . . . . . . . . 83 [7.11.5.2 SD\\_E\\_MALFORMED\\_MSG](#page-82-2) . . . . . . . . . . . . . . 83 [7.11.5.3 SD\\_E\\_SUBSCR\\_NACK\\_RECV](#page-83-0) . . . . . . . . . . . 84

[8 API specification](#page-84-0) 85

7 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[8.1 Imported types](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [8.2 Type definitions](#page-84-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [8.2.1 Sd\\_ConfigType](#page-84-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [8.2.2 Sd\\_ServerServiceSetStateType](#page-85-0) . . . . . . . . . . . . . . . . 86 [8.2.3 Sd\\_ClientServiceSetStateType](#page-85-1) . . . . . . . . . . . . . . . . . 86 [8.2.4 Sd\\_ConsumedEventGroupSetStateType](#page-85-2) . . . . . . . . . . . 86 [8.2.5 Sd\\_ClientServiceCurrentStateType](#page-86-0) . . . . . . . . . . . . . . 87 [8.2.6 Sd\\_ConsumedEventGroupCurrentStateType](#page-86-1) . . . . . . . . . 87 [8.2.7 Sd\\_EventHandlerCurrentStateType](#page-86-2) . . . . . . . . . . . . . . 87 [8.2.8 Sd\\_ConfigOptionStringType](#page-87-0) . . . . . . . . . . . . . . . . . . 88 [8.2.9 Sd\\_ServiceGroupIdType](#page-87-1) . . . . . . . . . . . . . . . . . . . . 88 [8.2.10 Sd\\_ServiceAclUpdateType](#page-87-2) . . . . . . . . . . . . . . . . . . . 88 [8.3 Function definitions](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [8.3.1 Sd\\_Init](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [8.3.2 Sd\\_GetVersionInfo](#page-88-2) . . . . . . . . . . . . . . . . . . . . . . . . 89 [8.3.3 Sd\\_ServerServiceSetState](#page-89-0) . . . . . . . . . . . . . . . . . . . 90 [8.3.4 Sd\\_ClientServiceSetState](#page-90-0) . . . . . . . . . . . . . . . . . . . 91 [8.3.5 Sd\\_ConsumedEventGroupSetState](#page-91-0) . . . . . . . . . . . . . . 92 [8.3.6 Sd\\_LocalIpAddrAssignmentChg](#page-92-0) . . . . . . . . . . . . . . . . 93 [8.3.7 Sd\\_SoConModeChg](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . 93 [8.3.8 Sd\\_ServiceGroupStart](#page-93-0) . . . . . . . . . . . . . . . . . . . . . 94 [8.3.9 Sd\\_ServiceGroupStop](#page-93-1) . . . . . . . . . . . . . . . . . . . . . 94 [8.3.10 Sd\\_AclUpdate](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [8.3.11 Sd\\_AclPolicyCheck](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . 96 [8.4 Callback notifications](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [8.4.1 Sd\\_RxIndication](#page-95-2) . . . . . . . . . . . . . . . . . . . . . . . . . 96 [8.5 Scheduled functions](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97

[8.5.1 Sd\\_MainFunction](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.6 Expected interfaces](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [8.6.1 Mandatory Interfaces](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . 98 [8.6.2 Optional Interfaces](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . 99 [8.6.3 Configurable Interfaces](#page-99-0) . . . . . . . . . . . . . . . . . . . . . 100 [8.6.3.1 Sd\\_CapabilityRecordMatchCallout](#page-99-1) . . . . . . . . . . 100

[9 Sequence diagrams](#page-100-0) 101

[10 Configuration specification](#page-111-0) 112

8 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[10.1 How to read this chapter](#page-111-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [10.2 Containers and configuration parameters](#page-111-2) . . . . . . . . . . . . . . . . . 112 [10.2.1 Sd](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [10.2.2 SdGeneral](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [10.2.3 SdConfig](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [10.2.4 SdCapabilityRecordMatchCallout](#page-120-0) . . . . . . . . . . . . . . . 121 [10.2.5 SdServiceGroup](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . 122 [10.2.6 SdInstance](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [10.2.7 SdClientService](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . 125 [10.2.8 SdBlocklistedVersions](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . 133 [10.2.9 SdClientCapabilityRecord](#page-132-1) . . . . . . . . . . . . . . . . . . . . 133 [10.2.10 SdConsumedEventGroup](#page-134-0) . . . . . . . . . . . . . . . . . . . . 135 [10.2.11 SdConsumedMethods](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . 139 [10.2.12 SdClientTimer](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 139 [10.2.13 SdInstanceDemEventParameterRefs](#page-143-0) . . . . . . . . . . . . . 144 [10.2.14 SdInstanceMulticastRxPdu](#page-145-0) . . . . . . . . . . . . . . . . . . . 146 [10.2.15 SdInstanceTxPdu](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . 147 [10.2.16 SdInstanceUnicastRxPdu](#page-146-1) . . . . . . . . . . . . . . . . . . . . 147 [10.2.17 SdServerService](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . . 148 [10.2.18 SdEventHandler](#page-154-0) . . . . . . . . . . . . . . . . . . . . . . . . . 155 [10.2.19 SdEventHandlerMulticast](#page-157-0) . . . . . . . . . . . . . . . . . . . . 158 [10.2.20 SdEventHandlerTcp](#page-159-0) . . . . . . . . . . . . . . . . . . . . . . . 160 [10.2.21 SdEventHandlerUdp](#page-160-0) . . . . . . . . . . . . . . . . . . . . . . . 161 [10.2.22 SdProvidedMethods](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . 162

[9.1 CLIENT / SERVER: Sd\\_RxIndication](#page-100-1) . . . . . . . . . . . . . . . . . . . 101 [9.2 SERVER: Response Behavior](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . 102 [9.3 CLIENT: Response Behavior](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . 103 [9.4 SERVER: buildOfferServiceEntry](#page-103-0) . . . . . . . . . . . . . . . . . . . . . 104 [9.5 CLIENT: buildSubscribeEventgroupEntry](#page-104-0) . . . . . . . . . . . . . . . . . 105 [9.6 SERVER: buildSubscribeEventgroupAckEntry](#page-105-0) . . . . . . . . . . . . . . 106 [9.7 CLIENT / SERVER: TransmitSdMessage](#page-105-1) . . . . . . . . . . . . . . . . . 106 [9.8 SERVER: AddClientToFanOut](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . 107 [9.9 SERVER: Start](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [9.10 CLIENT: Start](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [9.11 ACL: Service Offer](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [9.12 ACL: SubscribeEventgroup](#page-109-1) . . . . . . . . . . . . . . . . . . . . . . . . 110 [9.13 ACL: Method call request](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . . 111

[10.2.23 SdServerCapabilityRecord](#page-161-1) . . . . . . . . . . . . . . . . . . . 162 [10.2.24 SdServerTimer](#page-162-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 163 [10.2.25 SdServerServciceAllowedConsumers](#page-165-0) . . . . . . . . . . . . . 166 [10.2.26 SdClientServciceAllowedProvider](#page-166-0) . . . . . . . . . . . . . . . 167 [10.3 Published Information](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 169

[lease R23-11](#page-169-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 170 [A.1.1 Added Specification Items in R23-11](#page-169-2) . . . . . . . . . . . . . . 170 [A.1.2 Changed Specification Items in R23-11](#page-169-3) . . . . . . . . . . . . 170 [A.1.3 Deleted Specification Items in R23-11](#page-169-4) . . . . . . . . . . . . . 170

[A Change history of AUTOSAR traceable items](#page-169-0) 170

9 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-169-1)

<span id="page-9-0"></span>**1 Introduction and functional overview**

use of the IP Multicast and so called SOME/IP-SD messages.

The AUTOSAR Service Discovery module offers functionality to detect and offer available services - i.e. functional entities - within the vehicle network. To do so, it makes

The Service Discovery module (Sd) is located between the AUTOSAR BSW Mode

**Figure 1.1: - Interaction of the AUTOSAR Service Discovery module**

10 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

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

11 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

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

12 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Term: Description:**

<span id="page-12-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-12-6"></span>[4] Layered Software Architecture

<span id="page-12-10"></span>[8] Specification of Socket Adaptor

<span id="page-12-2"></span>**3.2 Related specification**

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_BSWGeneral

<span id="page-12-4"></span>[2] General Specification of Basic Software Modules

<span id="page-12-5"></span>[3] General Requirements on Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-12-7"></span>[5] Requirements on SOME/IP Service Discovery Protocol AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-12-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

[\[2,](#page-12-4) SWS BSW General] [\[3,](#page-12-5) SRS General] [\[4,](#page-12-6) EXP Layered Software Architecture] [\[5,](#page-12-7) RS SOME/IP Service Discovery Protocol] [\[6,](#page-12-8) PRS SOME/IP Service Discovery Proto-

13 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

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

14 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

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

15 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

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

• Sd\_Lcfg.c - for link time configurable parameters and

• Sd\_PBcfg.c - for post build time configurable parameters.

to report errors as well as the required Event Id symbols are included.c*()*

<span id="page-15-2"></span>**5.7 File structure**

<span id="page-15-3"></span>**5.7.1 Code file structure**

the following files named:

<span id="page-15-4"></span>**5.7.2 Header file structure**

check is configured.c*()*

In order to be able to report production errors the Service Discovery module has to

In order to save the updated ACL (Access Control List), the Service Discovery module

**[SWS\_Sd\_00001]** dThe code file structure shall not be defined within this specification completely. At this point it shall be pointed out that the code-file structure shall include

These files shall contain all link time and post-build time configurable parameters.c*()*

**[SWS\_Sd\_00003]** dThe module shall include the Dem.h file. By this inclusion, the APIs

<span id="page-15-5"></span>**[SWS\_Sd\_00762]**{DRAFT} dThe module shall include the header file NvM.h if the ACL

16 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[\[SWS\\_Sd\\_00799\]](#page-35-2) [\[SWS\\_Sd\\_00800\]](#page-36-1)

[\[SWS\\_Sd\\_00787\]](#page-78-2) [\[SWS\\_Sd\\_00788\]](#page-78-3)

[\[SWS\\_Sd\\_00794\]](#page-79-2) [\[SWS\\_Sd\\_00795\]](#page-79-3) [\[SWS\\_Sd\\_00796\]](#page-79-4) [\[SWS\\_Sd\\_91011\]](#page-95-3)

[\[SWS\\_Sd\\_00765\]](#page-76-4) [\[SWS\\_Sd\\_00766\]](#page-76-5)

[\[SWS\\_Sd\\_00780\]](#page-76-9) [\[SWS\\_Sd\\_00781\]](#page-77-3) [\[SWS\\_Sd\\_00782\]](#page-77-4) [\[SWS\\_Sd\\_00783\]](#page-77-5) [\[SWS\\_Sd\\_00784\]](#page-77-6) [\[SWS\\_Sd\\_91009\]](#page-87-3)

[\[SWS\\_Sd\\_00791\]](#page-78-6)

[\[SWS\\_Sd\\_00767\]](#page-76-6)

[\[SWS\\_Sd\\_91010\]](#page-94-1)

<span id="page-16-0"></span>**6 Requirements Tracing**

<span id="page-16-1"></span>**[RS\_SOMEIPSD\_-**

**00025]**

The following tables reference the requirements specified in [\[5\]](#page-12-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

<span id="page-16-4"></span>**[SRS\_Eth\_00161]** Service Provider Check [\[SWS\\_Sd\\_00785\]](#page-77-2) [\[SWS\\_Sd\\_00786\]](#page-78-1)

<span id="page-16-5"></span>**[SRS\_Eth\_00162]** Event Subscriber Check [\[SWS\\_Sd\\_00789\]](#page-78-4) [\[SWS\\_Sd\\_00790\]](#page-78-5)

<span id="page-16-6"></span>**[SRS\_Eth\_00163]** Method Call Request Check [\[SWS\\_Sd\\_00792\]](#page-79-0) [\[SWS\\_Sd\\_00793\]](#page-79-1)

<span id="page-16-2"></span>**[SRS\_Eth\_00164]** ACL Policy Configuration [\[SWS\\_Sd\\_00763\]](#page-76-2) [\[SWS\\_Sd\\_00764\]](#page-76-3)

<span id="page-16-3"></span>**[SRS\_Eth\_00165]** ACL Update [\[SWS\\_Sd\\_00768\]](#page-76-7) [\[SWS\\_Sd\\_00769\]](#page-76-8)

**Table 6.1: RequirementsTracing**

17 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-16-7"></span>**[SRS\_Eth\_00166]** Security Alerts Raising [\[SWS\\_Sd\\_00797\]](#page-80-3)

<span id="page-16-8"></span>**Requirement Description Satisfied by [RS\_Ids\_00810]** Basic SW security events [\[SWS\\_Sd\\_00114\]](#page-80-2)

> SOME/IP Service Discovery messages shall contain information how to contact the communication

partner

<span id="page-17-0"></span>**7 Functional specification**

The main tasks of the Service Discovery Module are managing the availability of functional entities called services in the in-vehicle communication as well as controlling the send behavior of event messages. This allows sending only event messages to receivers requiring them (Publish/Subscribe). The solution described here is also known as SOME/IP-SD (Scalable service-Oriented MiddlewarE over IP - Service Discovery).

With Service Discovery different ECUs can offer Service Instances and find available Service Instances within the vehicle network. An ECU can stop offering a Service Instance it was offering before. Later finds to such a service instance will remain unanswered. Service Instances are single implementations of a service that is defined by its service interface. In the AUTOSAR context, a find is an operation to identify available

In addition to the status of Service Instances, the Service Discovery is able to control sending special messages called events. These events are grouped into Eventgroups, which the Service Discovery can turn on/off in a Publish/Subscribe manner; thus, turn-

[Figure](#page-18-0) [7.1](#page-18-0) shows the interaction between Services and Eventgroups. On the abstract level, the service can contain zero to many Eventgroups. However, when creating the overall system, this information has to be configured into different ECUs with different roles (clients and servers). When instancing the Services and the contained Eventgroups, the ServerServices and ClientServices as well as the EventHandlers and Con-

• Server Services - The local ECU **offers** Server Service Instances (i.e. located locally) to the rest of the vehicle and can be considered the server for this Service

• Client Services - The local ECU **may use** Server Service Instances offered by another ECU inside the vehicle and can be considered a client to this Service

• Offer the local service, when it is available; i.e. the SWC(s) offering the service

• Take back the offer of the local service (stop offer), when the service is no longer

18 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

For Server Services the local ECUs Service Discovery module has to (server role):

are ready and the service is available in the current state of the ECU.

ing the sending and receiving of the events of this Eventgroup on/off.

For the remainder of this document, the definitions listed in Chapter [2](#page-10-0) apply.

sumedEventgroups are instantiated from the Services and Eventgroups.

A local ECU needs to deal with two different kinds of services:

• Answer and respond to finds of other ECUs.

<span id="page-17-1"></span>**7.1 Background & Rationale**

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

<span id="page-18-0"></span>**Figure 7.1: - Overview of Services and Eventgroups**

19 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-19-0"></span>**7.2 Requirements**

ration.c*()*

Time.c*()*

c*()*

**Note:**

M module:

ServiceGroupStop(), respectively:

viceGroupStop(), respectively:

• SD\_SERVER\_SERVICE\_DOWN

• SD\_SERVER\_SERVICE\_AVAILABLE

• SD\_CLIENT\_SERVICE\_RELEASED

• SD\_CLIENT\_SERVICE\_REQUESTED

Client SWCs via Sd\_ConsumedEventGroupSetState()

• SD\_CONSUMED\_EVENTGROUP\_RELEASED

viceGroup

<span id="page-19-1"></span>**7.2.1 General requirements**

**[SWS\_Sd\_00400]** dIt shall be possible to configure the Service Discovery module as an optional AUTOSAR BSW Module. Please refer to the SystemTemplate for configu-

**[SWS\_Sd\_00004]** dThe Service Discovery shall implement a main function, which shall be called cyclically according to configuration parameter SdMainFunctionCycle

**[SWS\_Sd\_00005]** dThe Service Discovery module shall store the ServiceModeRe-

• Sd\_ServerServiceSetState() and Sd\_ClientServiceSetState(), respectively, If the SdServerService and SdClientSerivce, respectively, is NOT referencing a SdSer-

• Sd\_ServiceGroupStart and SdServiceGroupStop, if the SdServerService and Sd

• Sd\_ConsumedEventGroupSetState(), if dedicated SdEventGroupS are requested by a SdClientService. (**Note:** This API call is allowed independ of a

• Sd\_EventHandlerSetState() does currently not exist, since this state is directly

Based on the interaction with SWCs, the following modes can be requested by the Bsw

Server SWCs via Sd\_ServerServiceSetState() or, Sd\_ServiceGroupStart() and Sd\_

Client SWCs via Sd\_ClientServiceSetState() or, Sd\_ServiceGroupStart() and Sd\_Ser-

20 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

deduced from the state of a Server Service by the Service Discovery.

quest, which is provided via the BswM by calling the following APIs:

ClientService, respectively is referencing a SdServiceGroup

reference to a SdServiceGroup of a SdClientService )

• SD\_CONSUMED\_EVENTGROUP\_REQUESTED

Instance do not need to communicate with this Service Instance,

Instance are not ready to communicate,

vice Instance are ready to communicate,

- SD\_CLIENT\_SERVICE\_DOWN

- SD\_CLIENT\_SERVICE\_AVAILABLE

- SD\_EVENT\_HANDLER\_RELEASED

- SD\_EVENT\_HANDLER\_REQUESTEDc*()*

sumed Eventgroup is not currently subscribed,

subscribed to this Eventgroup,

- SD\_CONSUMED\_EVENTGROUP\_DOWN

- SD\_CONSUMED\_EVENTGROUP\_AVAILABLE

stance,

**Note:**

not available,

is available,

"SD\_SERVER\_SERVICE\_DOWN" implies that the local SWC(s) offering this Service

"SD\_SERVER\_SERVICE\_AVAILABLE" implies that the local SWC(s) offering this Ser-

"SD\_CLIENT\_SERVICE\_RELEASED" implies that the local SWC(s) using this Service

"SD\_CLIENT\_SERVICE\_REQUESTED" implies that the local SWC(s) using this service is ready to communicate with this Service Instance and needs this Service In-

"SD\_CONSUMED\_EVENTGROUP\_RELEASED" implies that the local SWC(s) using this Consumed Eventgroup do not need the events of this Consumed Eventgroup,

"SD\_CONSUMED\_EVENTGROUP\_REQUESTED" implies that the local SWC(s) us-

**[SWS\_Sd\_00007]** dThe following CurrentStates shall be available for reporting to Bsw M module via BswM\_Sd\_ClientServiceCurrentState(), BswM\_Sd\_ConsumedEvent

"SD\_CLIENT\_SERVICE\_DOWN" tells the local SWC(s) that this Service Instance is

"SD\_CLIENT\_SERVICE\_AVAILABLE" tells the local SWC(s) that this Service Instance

"SD\_CONSUMED\_EVENTGROUP\_DOWN" tells the local SWC(s) that this Con-

"SD\_CONSUMED\_EVENTGROUP\_AVAILABLE" tells the local SWC(s) that this Con-

"SD\_EVENT\_HANDLER\_RELEASED" tells the local SWC(s) that no client is currently

21 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

sumed Eventgroup is currently subscribed (i.e. events are received),

ing this Consumed Eventgroup need the events of this Consumed Eventgroup.

GroupCurrentState(), and BswM\_Sd\_EventHandlerCurrentState() respectively:

"SD\_EVENT\_HANDLER\_REQUESTED" tells the local SWC(s) that at least one client

<span id="page-21-1"></span>**[SWS\_Sd\_00011]** dEvery configured Server Service Instance shall have an ECU wide,

**[SWS\_Sd\_00437]** dEvery configured Client Service Instance shall have an ECU wide,

**[SWS\_Sd\_00438]** dEvery configured Consumed Event Group shall have an ECU wide,

**[SWS\_Sd\_00439]** dEvery configured Event Handler shall have an ECU wide, unique

The IDs defined by the above requirements are needed in order to identify the Service

This is even valid for Instances or Eventgroups with the same Service ID and/or the

**[SWS\_Sd\_00013]** dEvery Service Discovery Configuration Instance (see configuration container SdInstance) shall have at least one TxPdu ID, one RxPdu ID for Unicast, and one RxPdu ID for Multicast (see configuration parameter SdInstanceTxPdu, Sd

**[SWS\_Sd\_00017]** dFor different links, separate Service Discovery instance containers

**[SWS\_Sd\_00697]** dA SD Instance does only support a single Address Family (i.e. IPv4 or IPv6). This address family shall be learned by means of the SoAd configuration of SdInstanceTxPdu, SdInstanceUnicastRxPdu, and SdInstanceMulticastRxPdu (local

**[SWS\_Sd\_00723]** dDuring initialization of the SD module, the API SoAd\_OpenSoCon() shall be called for all Socket Connections associated with SdInstanceTxPdu, SdIn-

22 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Links in this regards also includes different virtual links using Ethernet VLANs.

The SoAd module needs to be initialized before the SD module is initialized.

stanceUnicastRxPdu and SdInstanceMulticastRxPdu.c*()*

is currently subscribed to this Eventgroup.

unique SdConsumedEventGroupHandleId.c*()*

**Note for** [\[SWS\\_Sd\\_00011\]](#page-21-1), \_00437, \_00438, and \_00439:

Instances and Eventgroups in the control API between Sd and BswM.

InstanceUnicastRxPdu, and SdInstanceMulticastRxPdu respectively).c*()*

unique SdServerServiceHandleId.c*()*

unique SdClientServiceHandleId.c*()*

SdEventHandlerHandleId.c*()*

same Service Instance ID.

shall be configured.c*()*

**Note:**

address).c*()*

**Note:**

**Note:**

<span id="page-21-0"></span>**7.2.2 Ethernet Communication**

An implementer has to guarantee that SoAd\_SetUniqueRemoteAddr(), SoAd\_GetLocalAddr(), and SoAd\_SetRemoteAddr() can never return errors by validating the source code and configuration of Service Discovery and Socket Adaptor. Failures of SoAd\_ SetUniqueRemoteAddr(), SoAd\_GetLocalAddr(), and SoAd\_SetRemoteAddr() cannot

**[SWS\_Sd\_00019]** dThe Service Discovery module shall store the status of all statically

**[SWS\_Sd\_00020]** dAfter initialization of the Service Discovery module by the call of the API Sd\_Init(), all configured Server Service Instances shall have the state "SD\_ SERVER\_SERVICE\_DOWN", unless a Server Service Instance has SdServerService AutoAvailable set to true, then the state shall be set to "SD\_SERVER\_SERVICE\_

SdServerServiceAutoAvailable set to true, is only allowed for Server Services which

**[SWS\_Sd\_00021]** dAfter initialization of the Service Discovery module by calling of the API Sd\_Init(), all configured Client Service Instances shall have the state "SD\_ CLIENT\_SERVICE\_RELEASED", unless a Client Service Instance has SdClientServiceAutoRequired set to true, then the state shall be set to "SD\_CLIENT\_SERVICE\_

SdClientServiceAutoRequire set to true, is only allowed for Client Services which are

**[SWS\_Sd\_00440]** dAfter initialization of the Service Discovery module by calling of the API Sd\_Init(), all configured Eventgroups shall have the state "SD\_CONSUMED\_ EVENTGROUP\_ RELEASED", unless a Consumed Eventgroup has "SdConsumed EventGroupAutoRequired" set to true, then the state shall be set to "SD\_CONSUMED\_ EVENTGROUP\_REQUESTED" as soon as the associated Client Service Instance is

**[SWS\_Sd\_00402]** dThe Service Discovery module shall store all IP address assign-

**[SWS\_Sd\_00442]** dIf Sd\_ConsumedEventGroupSetState is called with SD\_CON-SUMED\_EVENTGROUP\_REQUESTED while its Client Service Instance is still re-

**[SWS\_Sd\_00443]** dIf a SdClientService is set to SD\_CLIENT\_SERVICE\_RELEASED (via Sd\_ClientServiceSetState() or Sd\_ServiceGroupStop()) while one or more of

23 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

leased (SD\_CLIENT\_SERVICE\_RELEASED) E\_NO\_OK shall be returned.c*()*

ment states referenced by server and client Service Instances.c*()*

configured Service Instances and Eventgroups separately.c*()*

be recovered from.

AVAILABLE".c*()*

REQUESTED".c*()*

requested.c*()*

are NOT referencing a SdServiceGroup.

NOT referencing a SdServiceGroup.

**Note:**

**Note:**

<span id="page-22-0"></span>**7.2.3 State Handling**

its Eventgroups are still requested (SD\_CONSUMED\_EVENTGROUP\_REQUESTED) the Service Discovery shall interpret this the same way as these Eventgroups were

**[SWS\_Sd\_00024]** dThe Service Discovery module shall be able to enable/disable routing groups within the SoAd module using the APIs SoAd\_EnableRouting(), SoAd\_DisableRouting(), SoAd\_EnableSpecificRouting(), and SoAd\_DisableSpecificRouting() for

**[SWS\_Sd\_00699]** dThe Service Discovery module shall be able to trigger the sending

**[SWS\_Sd\_00026]** dThe Service Discovery module shall be able to reference Routing Group(s) per Service Instance/Eventgroup. See the following configuration parame-

**[SWS\_Sd\_00700]** dThe Service Discovery module shall be able to reference Socket Connections and SocketConnectionGroups per Service Instance/Eventgroup. See the

24 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

of initial Events using the API SoAd\_IfSpecificRoutingGroupTransmit().c*()*

• SdClientServiceActivationRef (in SdConsumedMethods)

• SdServerServiceActivationRef (in SdProvidedMethods)

• SdEventActivationRef (in SdEventHandlerMulticast)

• SdEventActivationRef (in SdEventHandlerTcp)

• SdEventTriggeringRef (in SdEventHandlerTcp)

• SdEventActivationRef (in SdEventHandlerUdp)

• SdEventTriggeringRef (in SdEventHandlerUdp)

• SdClientServiceTcpRef (Service Instance and Eventgroups)

• SdClientServiceUdpRef (Service Instance and Eventgroups)

• SdServerServiceTcpRef (Service Instance and Eventgroups)

• SdServerServiceUdpRef (Service Instance and Eventgroups)

• SdConsumedEventGroupMulticastGroupRef (Eventgroup)

following configuration parameters:

• SdConsumedEventGroupMulticastActivationRef

• SdConsumedEventGroupTcpActivationRef

• SdConsumedEventGroupUdpActivationRef

called with SD\_CONSUMED\_EVENTGROUP\_RELEASED first.c*()*

<span id="page-23-0"></span>**7.2.4 Interaction with Socket Adaptor**

Server- and Client Service Instances.c*()*

ters:

c*()*

• SdMulticastEventSoConRef in SdEventHandlerMulticast (Eventgroup)

**[SWS\_Sd\_00709]** dIgnore, if SoAd\_IfTransmit() returns E\_NOT\_OK.c*()*

• The remote address of a socket connection has been set by SD.

received, a Stop Offer was received or the TTL has expired.

SoAd\_ReleaseRemoteAddr() if all of the following conditions apply:

the current state TCPIP\_IPADDR\_STATE\_ASSIGNED.c*()*

dlerMulticastThreshold was reached.

<span id="page-24-0"></span>**7.2.5 Subscribe Eventgroup retry handling**

for Eventgroups of a ServerService where

• SdSubscribeEventgroupRetryMax is greater than 0,

• and only if SdSubscribeEventgroupRetryEnable is set to TRUE.

**[SWS\_Sd\_00029]** dThe Service Discovery module shall only call SoAd\_IfTransmit() if an IP address is assigned; i.e.: Sd\_LocalIpAddrAssignmentChg() has been called with

**[SWS\_Sd\_00481]** dEvery wildcard socket connection shall be reset to wildcard using

• The socket connection is not used by a ClientService anymore. I.e. no Offer was

• The socket connection is not used by an Eventhandler anymore. I.e. the client has unsubscribed all Eventgroups using this socket connection. The socket connection shall not be reset if the routings get disabled because the SdEventHan-

**Note:** This requirement does not apply to the socket connections used for service

The Subscribe Eventgroup retry mechanism is an optional feature for ClientServices. This could be used to speed up the recovery if a SOME/IP-SD message is lost (e.g. SubscribeEventGroupAck) and the interval between cycle offers are to large to get a fast recovery, or to speed up subscriptions if an Eventgroup is requested somewhere between two cyclic offers. The timing behavior of Subscribe Eventgroup retry mechanism could be configured per ClientService and has to match to the timing behavior of the corresponding ServerService (see TPS SysT constr\_5095). For ServerServices which have their TLL (SdServerTimerTTL) set to 0xFFFFFF and their interval between cyclic offers in the main phase (SdServerTimerOfferCyclicDelay) set to 0, it's possible to set the Subscribe Eventgroup retry to 0xFF (see TPS SysT constr\_5096). This would mean to retry the subscription to an EventGroup as along as the EventGroup is set to SD\_CONSUMED\_EVENTGROUP\_REQUESTED and no SubscribeEventGroup

**[SWS\_Sd\_00735]** dThe subscribe Eventgroup retry handling shall only be processed

25 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

c*()*

c*()*

discovery.

Ack was received.

**[SWS\_Sd\_00736]** dIf SdSubscribeEventgroupRetryEnable is set to TRUE and SdSubscribeEventgroupRetryMax is set to a value greater than 0, every time a Consumed Eventgroup transit to the state SD\_CONSUMED\_EVENTGROUP\_REQUESTED, the

• the corresponding client service subscription retry delay timer shall be started and set to SdSubscribeEventgroupRetryDelay, if the timer is not already running

<span id="page-25-1"></span>**[SWS\_Sd\_00737]** dIf the client service subscription retry delay timer elapsed and the counts of retries of subscription (SdSubscribeEventgroupRetryMax) did not exceed for a configured Eventgroup, client service subscription retry delay timer shall be reintialized and the subscription for the Eventgroup shall be re-triggered by sending a combination of StopSubscribeEventgroup/SubscribeEventgroup, and the retry counter shall be incremented. If the counts of retries of subscription (SdSubscribeEventgroup RetryMax) exceeds, the ServiceDiscovery module shall raise the runtime error "SD\_

<span id="page-25-0"></span>**[SWS\_Sd\_00738]** dThe retry of a subscription for a requested Eventgroup shall be

• If a SubscribeEventGroupAck or SubscribeEventGroupNack was received for the

• If the count of retries exceeds SdEventgroupSubscribeRetryMax of the requested

• If the requested Eventgroup is set to "SD\_CONSUMED\_EVENTGROUP\_RE-

**[SWS\_Sd\_00739]** dIf SdSubscribeEventgroupRetryEnable is set to TRUE and SubscribeEventgroupRetryMax is set to 0xFF, the retries of subscription shall continue as

• the corresponding Eventgroup is set to "SD\_CONSUMED\_EVENTGROUP\_RE-

• no SubscribeEventGroupAck or no SubscribeEventGroupNack was received

**[SWS\_Sd\_00740]** dThe client service subscription retry delay timer shall be cancelled, if the retry is finished for all Eventgroups of a ClientService according to

26 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• the Eventgroup subscription retry counter shall be initialized with 1

E\_COUNT\_OF\_RETRY\_SUBSCRIPTION\_EXCEEDED".c*()*

c*()*

c*()*

following actions shall be done:

stopped for the following conditions:

requested Eventgroup.

long as all of the following conditions are fulfilled:

Eventgroup.

LEASED".

QUESTED"

[\[SWS\\_Sd\\_00738\]](#page-25-0).c*()*

c*()*

c*()*

When the client does not receive initial events before the next OfferService is received, it should stop requesting the eventgroup, i.e. trigger StopSubscribeEventgroup, and resume requesting the eventgroup, i.e. trigger SubscribeEventgroup when the next

This procedure can be triggered on application level and corresponds functionally to a StopSubscribeEventgroup/SubscribeEventgroup combination after a loss of a SubscribeEventgroupAck. This might imply notifying the SD-Module about reception of the

If the procedures, described in the previous to paragraphs cannot be implemented by the application, the retry-mechanism should be out-sourced to the BswM in a rule that initiates re-sending of Initial Events via triggering a StopSubscribeEventgroup/- SubscribeEventgroup SD message upon detecting that a security association is established, to increase at least the robustness for a security association based communa-

Since the set-up of an security association is asynchronous, the BswM rule (BswM-ModeRequestSource/BswMTimer) should thereby delay sending StopSubscribeEventgroup/SubscribeEventgroup by an appropriate time that allows both peers to finish es-

If the Subscribe Eventgroup Ack entry does not arrive before the next Subscribe Eventgroup entry is sent (see [PRS\_SOMEIPSD\_00463]) or if the client does not receive initial events before the next OfferService is received, this should not lead to reestablishing security association connections, if the current connection is being set-up

For events that are transported using a security association the client has to make sure that the security association is established and that it is ready to receive messages before sending the SubscribeEventgroup entry (see [\[SWS\\_Sd\\_00761\]](#page-62-2)). The server, on the other hand, has to make sure that the security association is established and that it is able to send messages before sending the SubscribeEventgroupAck entry

**[SWS\_Sd\_00759]** dIf a SubscribeEventgroup entry is received, for which a security association is required, and the security association not yet established, this entry shall be answered with a SubscribeEventgroupNack entry (see [\[SWS\\_Sd\\_00760\]](#page-50-2)).c*()*

Most of the requirements are handled in the PRS [5.1.2 SomeIp SD message format]

27 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

and only the Classic Plattform related is defined in this chapter.

Initial Event of each and every Field, or other appropriate means.

OfferService is received.

tablishing the security association.

or is already set-up.

(see [\[SWS\\_Sd\\_00760\]](#page-50-2)).

<span id="page-26-0"></span>**7.3 Message format**

tion.

<span id="page-27-2"></span>**Figure 7.2: - Overview of the Service Discovery message format**

**Note:** All Service Discovery messages are in Network Byte Order (i.e. Big Endian Byte Order), see [PRS\_SOMEIPSD\_00853]. This is ensured for SOME/IP header fields by [PRS\_SOMEIP\_00368] and needs to be configured for SOMEIP Payload according to

This chapter describes the requirements related to the Request ID field. The Request ID is made up of Client ID and Session ID. While the Client ID is not used for Service Discovery, the Session ID is used to detect the reboot or restart of other Service Discovery instances in the vehicle in order to repair the local state of the Service Discovery

<span id="page-27-1"></span>**[SWS\_Sd\_00034]** dAfter initialization of the Service Discovery Module, the Session ID

**Note to** [\[SWS\\_Sd\\_00034\]](#page-27-1): This means that the first SD message sent out has Session ID set to 0x0001. According to [PRS\_SOMEIPSD\_00160] the Service Discovery module has to handle the session ID per communication partner. Thus, the first SD message sent out to the multicast endpoint as well as the first SD message sent out to

28 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

for messages sent by the local ECU shall be 0x0001.c*()*

any unicast endpoint has the Session ID set to 0x0001.

[PRS\_SOMEIP\_00369].

<span id="page-27-0"></span>**7.3.1 Request ID**

module.

<span id="page-28-0"></span>**7.3.2 Protocol Version field**

<span id="page-28-1"></span>**7.3.3 Interface Version field**

<span id="page-28-2"></span>**7.3.4 Message Type field**

<span id="page-28-3"></span>**7.3.5 Return Code field**

statically set to 0x00.

<span id="page-28-4"></span>**7.3.6 Flags field**

the capability of receiving unicast messages.

and the following actions shall be performed:

service; i.e. the current version of SOME/IP-SD itself.

The Protocol Version field is used to describe the current version of SOME/IP.

The Interface Version field is used to describe the current version of the SOME/IP

The Message Type field is used to differentiate the types of SOME/IP messages.

The Return Code is used to signal whether a request was successfully been processed. This is not applicable for SOME/IP-SD; therefore, the return code will be

With the Flags field the SOME/IP-SD header starts. It is used to signal global Service Discovery information, which includes currently the state of the last reboot as well as

<span id="page-28-5"></span>**[SWS\_Sd\_00448]** dIf a server or client detects a reboot by evaluating the Session ID and Reboot Flag of a received SOME/IP-SD message which was send by a communication partner, then the local state of the affected communication partner shall expire

• In case a client detects a reboot of a server and the client uses a service of this server, the client shall handle the reboot as if a StopOffer entry was received (see

**–** This Offer entry shall be processed according to [\[SWS\\_Sd\\_00721\]](#page-66-1).

29 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**–** If SdClientServiceTcpRef is configured for this service, the active Client shall close the corresponding TCP connection by calling SoAd\_CloseSoCon()

**–** In case a server detects a reboot of a client and the client uses a service of this server, the server shall handle the reboot as if a StopSubscribeEvent-

also [\[SWS\\_Sd\\_00367\]](#page-69-0) for further details). Furthermore

with parameter "abort" set to TRUE.

SOME/IP-SD uses only event messages; thus, it always uses the same type.

group entry was received (see also [\[SWS\\_Sd\\_00345\]](#page-56-0) for further details).

∗ If SdServerServiceTcpRef is configured for this service, the active Server shall close the corresponding TCP connection by calling SoAd\_ CloseSoCon() with parameter "abort" set to TRUE , and re-establish the

∗ Afterwards this message shall be processed according to

TCP connection again by calling SoAd\_OpenSoCon().

**Note:** A call of SoAd\_CloseSoCon() with parameter "abort" set to TRUE will terminate immediately the TcpIp connection by sending an TCP package with reset flag (RST

This Reserved field is not currently used and left empty for further enhancements of

When SOME/IP-SD find or offers Service Instances or handles subscriptions this is done by so called entries, which are transported in the entry array of the SOME/IP-SD

Two types of Entries exist: Type 1 Entries for Services and Type 2 Entries for Event-

For further details on the Entry Format Type 1 , see [\[6,](#page-12-8) PRS SOME/IP Service Discov-

**Figure 7.3: - Layout of Type 1 Entries (Entries for Services)**

30 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[\[SWS\\_Sd\\_00343\]](#page-55-1) or [\[SWS\\_Sd\\_00344\]](#page-55-2).

Furthermore

c*()*

flag) set.

groups.

<span id="page-29-0"></span>**7.3.7 Reserved field**

<span id="page-29-1"></span>**7.3.8 Entries Array**

the SOME/IP-SD protocol.

message (see [Figure](#page-27-2) [7.2\)](#page-27-2).

<span id="page-29-2"></span>**7.3.8.1 Entry Format Type 1**

ery Protocol] Chapter 4.1.2.3 Entry Format

The Type 1 Entries shall have the following layout:

**[SWS\_Sd\_00173]** dThe Service ID field of the Type 1 Entry format layout shall carry the Service ID of the service, statically configured using the parameter SdServerServiceID and SdClientServiceID, depending on being a server or client entry. See also

**[SWS\_Sd\_00175]** dThe Instance ID field of the Type 1 Entry format layout shall carry the Instance ID of the service, statically configured using the parameter SdServerServiceInstanceID and SdClientServiceInstanceID, depending on being a server or client

**[SWS\_Sd\_00178]** dThe Major Version field of the Type 1 Entry format layout shall carry the SdServerServiceMajorVersion and SdClientServiceMajorVersion, depending on being a server or client entry. See also [[\[ECUC\\_SD\\_00068\]](#page-149-0)] and

**[SWS\_Sd\_00180]** dThe TTL field of the Type 1 Entry format layout defines the lifetime of the entry for Servers in seconds configured using the parameter SdServerTimer TTL and SdClientTimerTTL, except for Stop-Entries, which have a TTL of 0. See also

**Note:** For Clients the TTL value is not used for Type 1 Entries and shall be ignored by

**[SWS\_Sd\_00182]** dThe Minor Version field of the Type 1 Entry format layout shall carry the SdServerServiceMinorVersion and SdClientServiceMinorVersion. See also

For further details on the Entry Format Type 2 , see [\[6,](#page-12-8) PRS SOME/IP Service Discov-

**Figure 7.4: - Layout of Type 2 Entries (Entries for Eventgroups)**

**[SWS\_Sd\_00193]** dThe Service ID field of the Type 2 Entry format layout shall carry the Service ID of the eventgroups service, statically configured using the parameter Sd ServerServiceID and SdClientServiceID, depending on being a server or client entry.

31 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[[\[ECUC\\_SD\\_00009\]](#page-148-0)] and [[\[ECUC\\_SD\\_00020\]](#page-124-1)].c*()*

[[\[ECUC\\_SD\\_00037\]](#page-165-1)] and [[\[ECUC\\_SD\\_00075\]](#page-141-0)].

[[\[ECUC\\_SD\\_00069\]](#page-149-1)] and [[\[ECUC\\_SD\\_00071\]](#page-125-2)].c*()*

ery Protocol] Chapter 4.1.2.3 Entry Format

The Type 2 Entries format shall be used for Eventgroups.

See also [[\[ECUC\\_SD\\_00009\]](#page-148-0)] and [[\[ECUC\\_SD\\_00020\]](#page-124-1)].c*()*

[[\[ECUC\\_SD\\_00070\]](#page-125-1)].c*()*

the server service.c*()*

<span id="page-30-0"></span>**7.3.8.2 Entry Format Type 2**

entry. See also [[\[ECUC\\_SD\\_00011\]](#page-148-1)] and [[\[ECUC\\_SD\\_00022\]](#page-125-0)].c*()*

**[SWS\_Sd\_00195]** dThe Instance ID field of the Type 2 Entry format layout shall carry the Instance ID of the eventgroups service statically configured using the parameter SdServerServiceInstanceID and SdClientServiceInstanceID, depending on being a server or client entry. See also [[\[ECUC\\_SD\\_00011\]](#page-148-1)] and [[\[ECUC\\_SD\\_00022\]](#page-125-0)].c*()*

**[SWS\_Sd\_00198]** dThe Major Version field of the Type 2 Entry format layout shall carry the SdServerServiceMajorVersion and SdClientServiceMajorVersion, depending on being a server or client entry. See also [[\[ECUC\\_SD\\_00068\]](#page-149-0)] and

**[SWS\_Sd\_00200]** dThe TTL field of the Type 2 Entry format layout defines the lifetime of the entry in seconds configured using the parameter SdServerTimerTTL and Sd ClientTimerTTL, except for Stop- or Nack-Entries, which use a TTL of 0. See also

**[SWS\_Sd\_00204]** dThe Eventgroup ID field of the Type 2 Entry format layout shall carry the ID of an Eventgroup, configured using the parameter SdConsumedEvent

**[SWS\_Sd\_00476]** dType 2 Entries (Entries for Eventgroups) shall not use "any values" as Service ID (i.e. 0xFFFF), Instance ID (i.e. 0xFFFF), Eventgroup ID (i.e. 0xFFFF),

The Option array is the last part of the Service Discovery Message (see [Figure](#page-27-2) [7.2\)](#page-27-2).

For further details on theConfiguration Option, see [\[6,](#page-12-8) PRS SOME/IP Service Discov-

The Configuration Option transports additional attributes of entries in the Service Discovery messages. Between 0 and n configuration items can be transported using the Configuration Option. These configuration items can include for example the name of

**Figure 7.5: - Configuration Option**

32 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[[\[ECUC\\_SD\\_00070\]](#page-125-1)].c*()*

[[\[ECUC\\_SD\\_00037\]](#page-165-1)] and [[\[ECUC\\_SD\\_00075\]](#page-141-0)].c*()*

The options in the options array carry additional information.

GroupID. See also [[\[ECUC\\_SD\\_00057\]](#page-134-1)].c*()*

ery Protocol] Chapter 4.1.2.4 Options Format

and/or Major Version (i.e. 0xFF).c*()*

<span id="page-31-1"></span>**7.3.9.1 Configuration Option**

the host or the Service.

<span id="page-31-0"></span>**7.3.9 Options Array**

**[SWS\_Sd\_00292]** dThe Configuration String shall be constructed as follows from the SdServerCapabilityRecord and SdClientCapabilityRecord (Eventgroups of Services

• For every SdServerCapabilityRecordKey/ SdServerCapabilityRecordValue or Sd ClientServiceCapabilityRecordKey/ SdClientServiceCapabilityRecordValue pair:

**–** A config\_item\_string is constructed of the concatenation of key, "=", and

**–** The length of this config\_item\_string is written as uint8 to the configuration

• Append a 0x00 uint8 at the end. This means no further config\_item\_string fol-

**Figure 7.6: - Example for Configuration Option**

**[SWS\_Sd\_00461]** dSdServerCapabilityRecordValue and SdClientServiceCapability

**[SWS\_Sd\_00466]** dReceiving a config\_item\_string without an "=" sign shall be inter-

**[SWS\_Sd\_00467]** dMultiple config\_item\_string with the same key in a single configu-

**[SWS\_Sd\_00468]** dIf SdInstanceHostname exists, a key "hostname" with the value set to the string of this configuration item shall be added to the Configuration Option.c*()*

This chapter describes the fields and values of the IPv4 Endpoint Option, which transports unicast IP Address, Layer 4 Protocols (e.g. UDP or TCP), and Port Number; thus,

33 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

This means that after "=" the next length uint8 or "0" follows.c*()*

the information needed to communicate with a service.

**–** The config\_item\_string is appended to the configuration string.

with ID 0xFFFE shall include the Services CapabilityRecord):

value.

string.

Example for Configuration Option:

RecordValue are allowed to be empty.

preted as key present without value.c*()*

ration option shall be supported.c*()*

<span id="page-32-0"></span>**7.3.9.2 IPv4 Endpoint Option**

lows.

c*()*

When receiving a Service Discovery message offering a service and transporting an IPv4 Endpoint Option, ECUs receiving this message can dynamically configure the

**Figure 7.7: - IPv4 Endpoint Option format**

**[SWS\_Sd\_00755]** dThe ports shall be used for the events and notification events as

• With TCP the client shall check the status of the socket connection by calling SoAd\_GetSoConMode(). Calling this API has to provide SOAD\_SOCON\_ON-

In addition, if a secure port was selected, an security association needs to be established before sending the subscription. Otherwise events and notification events can

This chapter describes the fields and values of the IPv6 Endpoint Option, which is the same as the IPv4 Endpoint Option except that it transport IPv6 Addresses instead IPv4

**Figure 7.8: - IPv6 Endpoint Option format**

**[SWS\_Sd\_00756]** dThe ports shall be used for the events and notification events as

• With TCP the client shall check the status of the socket connection by calling SoAd\_GetSoConMode(). Calling this API has to provide SOAD\_SOCON\_ON-

34 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• When using UDP the server uses the announced port as source port.

LINE state for at the dedicated socket connection.

• When using UDP the server uses the announced port as source port.

LINE state for at the dedicated socket connection.

neither be sent secure ports nor received.c*()*

<span id="page-33-0"></span>**7.3.9.3 IPv6 Endpoint Option**

Socket Adaptor for using this service by updating a Socket Connection.

well.

Addresses.

well.

In addition, if a secure port was selected, an security association needs to be established before sending the subscription. Otherwise events and notification events can

The IPv4 Multicast option is either used by an SdServerService to announce its configured Eventhandler multicast endpoint or by a SdClientService to announce its con-

• If it is used as Eventhandler multicast endpoint, then an SdServerService announces the IPv4 multicast address, the transport layer protocol (ISO/OSI layer 4) and the port number, to where the multicast-events and multicast-notification-

• If it is used as Consumed Eventgroup multicast endpoint, then an SdClientService indicates the IPv4 multicast address, the transport layer protocol (ISO/OSI layer 4) and the port number, where the SdClient expects events to be received.

**Figure 7.9: - IPv4 Multicast Option format**

The IPv6 Multicast option is either used by an SdServerService to announce its configured Eventhandler multicast endpoint or by an SdClientService to announce its con-

• If it is used as Eventhandler multicast endpoint, then an SdServerService announces the IPv6 multicast address, the transport layer protocol (ISO/OSI layer 4) and the port number, to where the multicast-events and multicast-notification-

• If it is used as Consumed Eventgroup multicast endpoint, then an SdClientService indicates the IPv6 multicast address, the transport layer protocol (ISO/OSI layer 4) and the port number, where the SdClient expects events to be received.

35 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

neither be sent secure ports nor received.

figured Consumed Eventgroup multicast endpoint:

As transport layer protocol, only UDP is supported.

figured Consumed Eventgroup multicast endpoint:

As transport layer protocol, only UDP is supported.

<span id="page-34-0"></span>**7.3.9.4 IPv4 Multicast Option**

events are sent to.

<span id="page-34-1"></span>**7.3.9.5 IPv6 Multicast Option**

events are sent to.

c*()*

**Figure 7.10: - IPv6 Multicast Option format**

The IPv4 SD Endpoint Option transports the endpoint (i.e. IP-Address and Port) of the senders SD implementation. This is used to identify the SOME/IP-SD Instance in

**Figure 7.11: - IPv4 SD Endpoint Option**

<span id="page-35-2"></span>**[SWS\_Sd\_00799] IPv4 Service Discovery Endpoint Options** dThe SOME/IP-SD

[PRS\_SOMEIPSD\_00547], [PRS\_SOMEIPSD\_00650], [PRS\_SOMEIPSD\_00651], [PRS\_SOMEIPSD\_00548], [PRS\_SOMEIPSD\_00549], [PRS\_SOMEIPSD\_00550], [PRS\_SOMEIPSD\_00551], [PRS\_SOMEIPSD\_00552], [PRS\_SOMEIPSD\_00856],

Note: The sending of the SD Endpoint Options is currently out of scope of AUTOSAR.

The IPv6 SD Endpoint Option transports the endpoint (i.e. IP-Address and Port) of the senders SD implementation. This is used to identify the SOME/IP-SD Instance in

36 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

cases in which the IP-Address and/or Port Number cannot be used.

cases in which the IP-Address and/or Port Number cannot be used.

[PRS\_SOMEIPSD\_00857], [PRS\_SOMEIPSD\_00854].

<span id="page-35-0"></span>**7.3.9.6 IPv4 SD Endpoint Option**

implementation shall support

c*[\(RS\\_SOMEIPSD\\_00025\)](#page-16-1)*

<span id="page-35-1"></span>**7.3.9.7 IPv6 SD Endpoint Option**

**Figure 7.12: - IPv6 SD Endpoint Option**

<span id="page-36-1"></span>**[SWS\_Sd\_00800] IPv6 Service Discovery Endpoint Options** dThe SOME/IP-SD

[PRS\_SOMEIPSD\_00554], [PRS\_SOMEIPSD\_00654], [PRS\_SOMEIPSD\_00555], [PRS\_SOMEIPSD\_00556], [PRS\_SOMEIPSD\_00557], [PRS\_SOMEIPSD\_00558], [PRS\_SOMEIPSD\_00559], [PRS\_SOMEIPSD\_00837], [PRS\_SOMEIPSD\_00859],

Note: The sending of the SD Endpoint Options is currently out of scope of AUTOSAR.

**Note:** Serveral entry types are used in combination with different option types:

corresponding Client Service refer to SdClientServiceMulticastRef

PRS SOME/IP Service Discovery Protocol] 4.1.4.6 Error Handling

tions that are in conflict or the option type is unknown.c*()*

• Offer and StopOffer entries use an IPv4 or IPv6 Endpoint Option. The Endpoint Option content (IP address, port and L4-protocol) are indentified via SdSer-

• Subscribe and StopSubscribe entries use an IPv4 or IPv6 Endpoint Option, if the corresponding Client Service refer to SdClientServiceTcpRef or SdClientSer-

• Subscribe and StopSubscribe entries use an IPv4 or IPv6 Multicast Option, if the

• SubscribeEventGroupAck entries use an IPv4 or IPv6 Multicast Option. The Endpoint Option content (multicast IP address and port) are identified via SdMulticas-

For further details on Handling missing, redundant, and conflicting Options, see [\[6,](#page-12-8)

**[SWS\_Sd\_00663]** dSubscribeEventgroup entries shall be answered with SubscribeEventgroupNack, if the SubscribeEventgroup entry reference two or more op-

37 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

implementation shall support

c*[\(RS\\_SOMEIPSD\\_00025\)](#page-16-1)*

viceUdpRef

tEventSoConRef

[PRS\_SOMEIPSD\_00860], [PRS\_SOMEIPSD\_00855].

<span id="page-36-0"></span>**7.3.9.8 Handling missing, redundant, and conflicting Options**

This section describes the error handling of received options.

verServiceTcpRef and SdServerServiceUdpRef

For Service Endpoints Options see SdClientServiceTcpRef and SdClientServiceUdp Ref. For Eventgroup Endpoint Options see SdEventActivationRef at SdEventHandler

**[SWS\_Sd\_00720]** dFor checking if endpoints are topological correct, the value of [\[ECUC\\_SD\\_00128\]](#page-123-0) shall be used in order to determine on how many leading bits shall be compared to check if an IP address is qualified as local. If not present, the value of

This chapter describes how Entries can reference two runs of Options with zero to

**Note:** Entries support two option runs to allow referencing the same Options by different Entries. With a single option run, sharing Endpoint Options while having different

**Note:** [Figure](#page-38-0) [7.13](#page-38-0) shows an SD message example, which has an entry referencing

38 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Udp/SdEventHandlerTcp/SdEventHandlerMulticast.

<span id="page-37-0"></span>**7.3.9.9 Security considerations for Options**

<span id="page-37-1"></span>**7.3.10 Entries referencing Options**

two options in the first run:

See also [PRS\_SOMEIPSD\_00231] and [PRS\_SOMEIPSD\_00361].

the locally configured netmask for the IP address shall be used.c*()*

fifteen options each in order to reference additional information.

Configuration Options per Entry would not have work efficiently.

**Note:**

<span id="page-38-0"></span>**Figure 7.13: - Example with Entries referencing Options**

The following table shows which Option is allowed to be carried by different Entries (all

39 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

other combinations shall not be used):

<span id="page-39-0"></span>**7.4 Service Discovery Entry Types**

Type 0x00, 0x01, 0x02, and 0x03.

cation.

Version.c*()*

TimerTTL.

TimerTTL.c*()*

**Note:** see also chapter [7.3.9.6.](#page-35-0)

tocol] Chapter 4.1.2.5 Service Entries

<span id="page-39-2"></span>**7.4.2 FindService entry**

<span id="page-39-1"></span>**7.4.1 Entries for Services (common requirements)**

configuration is only kept for backward compatibility.c*()*

FindService entries allow finding Service Instances.

are not allowed for OfferService and StopOfferService entries.c*()*

ECUs shall distribute available Service Instances and Service Instances needed as well as the Eventgroups of these Service Instances. For this purpose, they exchange entries using Service Discovery messages. This chapter describes how these entries are encoded to offer and find services as well as find and subscribe Eventgroups.

These requirements are valid for all Entries concerning Services including Entries of

**Note:** Currently only Service Entries of type 0x00 and 0x01 are defined in this specifi-

**[SWS\_Sd\_00295]** dAn Instance ID of 0xFFFF shall mean any possible instances and

**[SWS\_Sd\_00296]** dFindService entries shall carry Service ID, Service Instance ID, Major Version, and Minor Version as configured in SdClientServiceID, SdClientService

**[SWS\_Sd\_00297]** dOfferService and StopOfferService shall carry Service ID, Service Instance ID, Major Version, Minor Version, and as configured in SdServerServiceID, Sd ServerServiceInstanceID, SdServerServiceMajorVersion, and SdServerServiceMinor

**[SWS\_Sd\_00298]** dFindService entries shall carry the TTL as configured in SdClient

**Note:**The TTL value for FindService shall be ignored by the server service, and the

**[SWS\_Sd\_00299]** dOfferService entries shall carry the TTL as configured in SdServer

**[SWS\_Sd\_00267]** dAll entries concerning Services (FindService, OfferService and

For further details on FindService entry, see [\[6,](#page-12-8) PRS SOME/IP Service Discovery Pro-

40 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

StopOfferService shall carry - i.e. reference - the options as configured.c*()*

InstanceID, SdClientServiceMajorVersion, and SdClientServiceMinorVersion.c*()*

<span id="page-40-1"></span>**[SWS\_Sd\_00503]** dIf SdVersionDrivenFindBehavior is set to EXACT\_OR\_ANY\_MI-NOR\_VERSION, the Service Discovery shall use exact minor version for the Find-Service entry, which means services with this specific minor version shall only be re-

<span id="page-40-2"></span>**[SWS\_Sd\_00752]** dIf SdVersionDrivenFindBehavior is set to EXACT\_OR\_ANY\_MI-NOR\_VERSION the Service Discovery shall use 0xFFFF FFFF (ANY) for the Find-Service entry, which means that services with any minor version shall be returnedc

**Note to** [\[SWS\\_Sd\\_00503\]](#page-40-1) and [\[SWS\\_Sd\\_00752\]](#page-40-2): It is expected that the Minor Version on client side is configured to 0xFFFF FFFF in normal operation since the client should accept all different Minor Versions. Different Minor Versions shall be compatible to

<span id="page-40-3"></span>**[SWS\_Sd\_10503]** dIf SdVersionDrivenFindBehavior is set to MINIMUM\_MINOR\_VER-

• the Minor Version shall be set to the minimum acceptable required minor version

• Service Discovery shall use 0xFFFF FFFF (ANY) for the FindService entry, which

**Note:** This described behavior of [\[SWS\\_Sd\\_10503\]](#page-40-3) is differend from [PRS\_-

**Note:** Handling of received services entries, where the SdVersionDrivenFindBehavior is set to MINIMUM\_MINOR\_VERSION is specified in requirement [\[SWS\\_Sd\\_04089\]](#page-47-1)

For further details on OfferService entry, see [\[6,](#page-12-8) PRS SOME/IP Service Discovery

**[SWS\_Sd\_00612]** dIf the Load Balancing Option is used, the Weight field shall be set

**[SWS\_Sd\_00611]** dIf the Load Balancing Option is used, the Priority field shall be set

41 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SION the following points shall be considered by the Service Discovery module:

means that services with any minor version shall will be returned

**[SWS\_Sd\_00504]** dTTL shall be set according to the configuration.c*()*

To offer Service Instances, the OfferService entry shall be used.

to the configured value of SdServerServiceLoadBalancingWeight.c*()*

to the configured value of SdServerServiceLoadBalancingPriority.c*()*

turned.c*()*

each other.

in the configuration

of chapter 7.5.3 Receiving Entries

Protocol] Chapter 4.1.2.5 Service Entries

<span id="page-40-0"></span>**7.4.3 OfferService entry**

SOMEIPSD\_00825]

*()*

c*()*

<span id="page-41-0"></span>**7.4.4 Building OfferService entries**

ble an OfferService Message:

exists):

exists):

c*()*

**[SWS\_Sd\_00478]** dThis chapter describes how to derive all necessary data to assem-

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

42 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

3. If UDP is configured for this service (configuration item SdServerServiceUdpRef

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

<span id="page-42-0"></span>**7.4.5 StopOfferService entry**

ification.

c*()*

*()*

dlerEventGroupId).c*()*

Protocol] Chapter 4.1.2.5 Service Entries.

Entries of Type 0x04, 0x05, 0x06, and 0x07.

Protocol] Chapter 4.1.3.1 Eventgroup Entry

**Note:** Eventgroup ID 0x0000 is reserved.

scribeEventgroup entry it acknowledges.c*()*

Discovery Protocol] Chapter 4.1.3.1 Eventgroup Entry

<span id="page-42-2"></span>**7.4.7 SubscribeEventgroup entry**

**[SWS\_Sd\_00289]** dEventgroups entries include:

• SubscribeEventgroup and StopSubscribeEventgroup

• SubscribeEventgroupAck and SubscribeEventgroupNack

<span id="page-42-1"></span>**7.4.6 Eventgroup Entries (Common requirements)**

To stop offering Service Instances, the StopOfferService entry shall be used.

For further details on StopOfferService entry, see [\[6,](#page-12-8) PRS SOME/IP Service Discovery

The following requirements are valid for all Entries concerning Eventgroups including

**Note:** Currently only Eventgroup Entry of Type 0x06 and 0x07 are defined in this spec-

For further details on Eventgroup Entries, see [\[6,](#page-12-8) PRS SOME/IP Service Discovery

**[SWS\_Sd\_00291]** dEventgroup entries shall set the Eventgroup ID to the ID of the Eventgroup (configuration parameters SdConsumedEventGroupId and SdEventHan-

**[SWS\_Sd\_00301]** dSubscribeEventgroup, and StopSubscribeEventgroup entries shall set the Service IDs, Service Instance IDs, and Eventgroup IDs based on the configuration (configuration parameters SdClientServiceId and SdClientServiceInstanceId).c

**[SWS\_Sd\_00304]** dSubscribeEventgroup entries shall have the TTL field set to the configured value (configuration parameter SdClientTimerTTL of SdConsumedEvent Group) and the SubscribeEventgroupAck entry shall use the TTL value of the Sub-

**[SWS\_Sd\_00307]** dEventgroup entries shall carry the options as configured.c*()*

To subscribe to Eventgroups, the SubscribeEventgroup entry shall be used.

For further details on SubscribeEventgroup Entries, see [\[6,](#page-12-8) PRS SOME/IP Service

43 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**[SWS\_Sd\_00693]** dThe Counter field in the Type 2 Entry format is used to differentiate different Subscribe Eventgroups to otherwise identical Eventgroups (i.e. same Service ID, same Instance ID, same Eventgroup ID, and same Major Version). The Counter field shall be reflected by the Server to the Subscribe Eventgroup Ack and Nack entries.

If identical Consumed Eventgroups are configured with different Endpoints, then the SD shall use the Counter to differentiate the different Subscriptions. The value of the

**[SWS\_Sd\_00757]** dIn case network security protocols are in use clients shall be holding back their SubscribeEventgroup, as long as the security association that enables

To stop subscribing to an Eventgroup, the StopSubscribeEventgroup entry shall be

For further details on StopSubscribeEventgroup Entries, see [\[6,](#page-12-8) PRS SOME/IP Service

To acknowledge a SubscribeEventgroup entry, the SubscribeEventgroupAck entry shall be used and shall be used with the values as in the SubscribeEventgroup en-

For further details on SubscribeEventgroupAck Entries, see [\[6,](#page-12-8) PRS SOME/IP Service

For further details on SubscribeEventgroupNack Entries, see [\[6,](#page-12-8) PRS SOME/IP Ser-

**[SWS\_Sd\_00698]** dIf a SubscribeEventgroup entry referencing two conflicting Endpoint Options (UDP or TCP) is received then a SubscribeEventgroupNack shall be generated. Endpoint options are considered conflicting if they are of the same type but

44 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

A width of 4 bits limits this to 16 different Subscriptions to the same Eventgroup.

secure communication is not established (see [\[SWS\\_Sd\\_00761\]](#page-62-2)).

Counter can be determined by the implementation.c*()*

<span id="page-43-0"></span>**7.4.8 StopSubscribeEventgroup entry**

<span id="page-43-1"></span>**7.4.9 SubscribeEventgroupAck entry**

<span id="page-43-2"></span>**7.4.10 SubscribeEventgroupNack entry**

Discovery Protocol] Chapter 4.1.3.1 Eventgroup Entry

Discovery Protocol] Chapter 4.1.3.1 Eventgroup Entry

vice Discovery Protocol] Chapter 4.1.3.1 Eventgroup Entry

hold different values, like different IP or Port number.c*()*

**Note:**

c*()*

used.

try it stops.

**[SWS\_Sd\_00758]** dWhen the client receives a SubscribeEventgroupNack as response to a SubscribeEventgroup for which a security association is required, the client shall check the state of the security protocol (see [\[SWS\\_Sd\\_00761\]](#page-62-2)) and shall restart the

**[SWS\_Sd\_00701]** dThis requirement describes how to derive all necessary data to

• Container SdConsumedEventGroupTimerRef - SdClientTimer: SdClient

• Find the relevant SocketConnection based on the SdClientServiceTcpRef (finding SoConGroup) and the Endpoint Option of the OfferService entry

• Call the Socket Adaptor's API SoAd\_GetLocalAddr() with the derived So ConID to get back the IP Address, Transport protocol (Layer 4), and the port

• Build the relevant Endpoint Option with L4-Protocol set to TCP (shall be

• Find the relevant SocketConnection based on the SdClientServiceUdpRef (finding SoConGroup) and the Endpoint Option of the OfferService entry

• Call the Socket Adaptor's API SoAd\_GetLocalAddr() with the derived SoCon ID to get back the unicast IP Address, Transport protocol (Layer 4), and the

• Build the relevant Endpoint Option with L4-Protocol set to UDP (shall be

45 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

3. If UDP is configured for this service and used as Consumed Eventgroup unicast

2. If TCP is configured for this service (configuration item SdClientServiceTcpRef

1. Derive all static data from the configuration container. These are e.g:

• Container SdClientService: SdClientServiceInstanceId

• Container SdClientService: SdClientServiceMajorVersion

• Container SdClientService: SdClientServiceMinorVersion

security protocol, if not yet started (see [\[SWS\\_Sd\\_00465\]](#page-68-0)).c*()*

• Container SdClientService: SdClientServiceId

• Container SdInstance: SdInstanceHostname

number needed for the Endpoint Option.

endpoint (configuration item SdClientServiceUdpRef exists):

port number needed for the Endpoint Option.

<span id="page-44-0"></span>**7.4.11 Building SubscribeEventgroup entries**

assemble a SubscribeEventgroup Message:

(finding SoCon within).

same as in LocalAddr).

(finding SoCon within).

same as in LocalAddr).

TimerTTL

exists):

4. If UDP is configured for this service and used as Consumed Eventgroup multicast

• Find the relevant SocketConnection based on the SdClientServiceMulticastRef (finding SoConGroup) and the Endpoint Option of the OfferService en-

• Call the Socket Adaptor's API SoAd\_GetLocalAddr() with the derived So-ConID to get back the multicast IP Address, Transport protocol (Layer 4),

• Build the relevant Multicast Option with L4-Protocol set to UDP (shall be

5. Build Configuration Option if configured (see configuration item SdClientCapabil-

This chapter describes how messages are transmitted and received using the Socket

**[SWS\_Sd\_00039]** dThe Service Discovery module sends Service Discovery messages (Offer, StopOffer, Find,.. ) using the SoAd\_IfTransmit() API carrying the ref-

**[SWS\_Sd\_00040]** dThe Service Discovery module receives Service Discovery messages via the API Sd\_SoAdIfRxIndication() and the configuration items SdInstance UnicastRxPdu and SdInstanceMulticastRxPdu. The received remote address must be

**[SWS\_Sd\_00479]** dWhen receiving Service Discovery messages the values of all re-

**[SWS\_Sd\_00708]** dEvery time the Service Discovery module receives a SOME/IP-SD message, the consistency of this message has to be checked. This includes but is not

• Validating that the SOME/IP-SD message is long enough to fit the entries and options arrays (total length = 12 + length of entries array + length of options

In case a malformed message has been received, the extended production error SD\_

46 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

endpoint (configuration item SdClientServiceMulticastRef exists):

and the port number needed for the Multicast Option.

try (finding SoCon within).

same as in LocalAddr).

c*()*

Adaptor module.

limited to:

array).

ityRecord and SdInstanceHostname).

<span id="page-45-0"></span>**7.5 Sending and Receiving of Messages**

saved in the call context of the Sd\_RxIndication.c*()*

• Check that entries reference existing options.

E\_MALFORMED\_MSG shall be reported.c*()*

served fields shall be ignored.c*()*

6. Build SubscribeEventgroup Entry as described above.

erenced TxPdu (see configuration parameter SdInstanceTxPdu).c*()*

<span id="page-46-0"></span>**7.5.1 Sequence for message transmission**

module to send Service Discovery messages:

Chapter 9.c*()*

message as well.c*()*

<span id="page-46-1"></span>**7.5.2 Sequence for message reception**

Indication() is called.

be determined.

Chapter 9.c*()*

how Service Discovery messages are received:

3. Call API SoAd\_GetRemoteAddr() with this SoConId.

4. Store address and message for further processing.

**Note:**

1. Precondition: Service Discovery message is assembled

- Call the Socket Adaptor's API SoAd\_SetRemoteAddr

4. Call SoAd\_IfTransmit() to send the message on the bus

- Call the API SoAd\_SetRemoteAddr to set the destination

2. In case the message shall be sent via unicast:

3. In case the message shall be sent via multicast:

**[SWS\_Sd\_00480]** dThis chapter describes the interaction with the Socket Adaptor

Please also refer to the sequence "CLIENT/SERVER: TransmitSdMessage" shown in

This can be achieved for example by checking the status of all Service Instances and Eventgroups cyclically and afterwards assembling the Service Discovery Messages.

**[SWS\_Sd\_00651]** dThe amount of separate Service Discovery messages shall be reduced, i.e.: Combine as much information as possible into one Service Discovery message before calling the Socket Adaptor's transmit API. This means that when a entry is sent after waiting the appropriate delay (i.e. based on Request-Response-Delay) all other entries for this communication partner may be packed into the Service Discovery

**[SWS\_Sd\_00482]** dThis chapter describes the interaction with the Socket Adaptor on

1. When the SocketAdaptor receives a Service Discovery message, the API Sd\_Rx

2. Using the indicated RxPduId, the associated SoConId for this SD Instance has to

5. Reset the SoCon back to Wildcard using SoAd\_ReleaseRemoteAddr()

Please also refer to the sequence "CLIENT/SERVER: Sd\_RxIndication" shown in

47 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

6. The entries shall be processed exactly in the order they arrived.

For deriving the SoConId, the SoAdSocketRoute corresponding to this RxPduId should refer either to a SoAdSocketConnection or to a SoAdSocketConnectionGroup contain-

**[SWS\_Sd\_00696]** dIf the entries of a single Service Discovery Message would lead to closing and opening the same Socket Connection in the Socket Adaptor, the Service

**Note:** Closing and opening Socket Connections (especially with TCP), conflicts with

When receiving entries the relevant Service Instance or Eventgroups have to be iden-

<span id="page-47-2"></span>**[SWS\_Sd\_00488]** dIf SdClientServiceMinorVersion is set to 0xFFFFFFFF and SdVersionDrivenFindBehavior is set to EXACT\_OR\_ANY\_MINOR\_VERSION, the Minor Version in a received OfferService or StopOfferService entry is not checked for identifying

<span id="page-47-3"></span>**[SWS\_Sd\_00489]** dIf SdClientServiceMinorVersion is set to any value except 0x FFFFFFFF and SdVersionDrivenFindBehavior is set to EXACT\_OR\_ANY\_MINOR\_ VERSION, the Minor Version in a received OfferService or StopOfferService shall be checked for identifying Service Instances and its associated Eventgroups. The Service Discovery module shall process a OfferService or StopOfferService where the minor version of the received entry match exact the configured minor version of the corre-

We call each configured service instance fulfilling the SWS items [\[SWS\\_Sd\\_00488\]](#page-47-2)

<span id="page-47-1"></span>**[SWS\_Sd\_04089]** dIf SdVersionDrivenFindBehavior is set to MINIMUM\_MINOR\_VER-

identifying Service Instances and its associated Eventgroups. The Service Discovery

module shall process a OfferServices or StopOfferServices where the minor version

**Note:** This described behavior of [\[SWS\\_Sd\\_04089\]](#page-47-1) is differend from [PRS\_-

48 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

of the received entry are equal or greater than the configured minor version of the

Version in a received OfferService or StopOfferService shall be checked for

the behavior of the Service Discovery and leads to suboptimal reaction times.

**Note:**

ing a single SoAdSocketConnection.

tified, which is explained in this section.

<span id="page-47-0"></span>**7.5.3 Receiving Entries**

sponding SdClientService.c*()*

corresponding SdClientService.c*()*

**Note:**

SION, the Minor

SOMEIPSD\_00825]

Discovery shall not close the Socket Connection first.c*()*

Service Instances and its associated Eventgroups.c*()*

and [\[SWS\\_Sd\\_00489\]](#page-47-3) a service instance match candidate.

**[SWS\_Sd\_07016]** dIf a service match candidate is detected for a ClientService where

**[SWS\_Sd\_01503]** dThe Service Discovery module shall ignore all received service entries of a Client Service, where the minor version of the received entry is specified within a version blocklist of the corresponding SdClientService (see SdBlocklistedVer-

<span id="page-48-1"></span>**[SWS\_Sd\_00716]** dIf either the received Type 1 SD entry references a configuration option or a service match candidate has capability records configured (i.e., SdServer CapabilityRecord in case of a received FindService entry or SdClientCapabilityRecord in case of a OfferService or a StopOfferService entry), the configured SdCapability

**[SWS\_Sd\_00717]** dA received Type 2 SD entry with Service ID 0xFFFE (Non-SOMEIP) shall be matched accordingly to [\[SWS\\_Sd\\_00716\]](#page-48-1) with the capability records of the Service (SdServerCapabilityRecord in case of a received SubscribeEventgroup or StopSubscribeEventgroup entry or SdClientCapabilityRecord in case of Subscribe

**[SWS\_Sd\_00718]** dIf the invoked SdCapabilityRecordMatchCallout returns true, the respective service instance match candidate actually provides a match for the received

**[SWS\_Sd\_00719]** dIf the invoked SdCapabilityRecordMatchCallout returns false, the respective service instance match candidate actually does not provide a match for the received SD message due to the mismatch with respect to the configured capability

<span id="page-48-0"></span>**7.5.3.1 Answering behaviour, if receiving Service Discovery Entries via Multi-**

When receiving Service Discovery messages using multicast, these messages may be received by multiple ECUs at once and multiple ECUs may answer to such a message in parallel. This could lead to overload situations of the ECU which sent the Service Discovery messge via multicast, if all receiving ECUs answer in a similar point in time. In order to avoid a high workload on ECU which sent the Service Discovery message via multicast, the answers of the receiving ECUs could delay answer as described in

**[SWS\_Sd\_00491]** dAnswers to Entries received via multicast shall be delayed based

49 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

RecordMatchCallout shall be invoked by the SD implementation.c*()*

EventgroupAck or SubscribeEventgroupNack entry).c*()*

SD message including the configured capability records.c*()*

SdVersionDrivenFindBehavior is set to MINIMUM\_MINOR\_VERSION and the

ClientService has already triggered a subsription to another ServerService, the

Service Discovery module shall silently discard this service match candidate.c*()*

sions).c*()*

records.c*()*

this section.

**cast address**

on the appropriate configuration items:

• For ServerServices:

**–** SdServerTimerRequestResponseMinDelay

**–** SdServerTimerRequestResponseMaxDelay

**–** SdClientTimerRequestResponseMinDelay

**–** SdClientTimerRequestResponseMaxDelay

the Timer containers referenced by the Eventgroup containers:

MaxDelay are set to 0, no delay shall be introduced.c*()*

MaxDelay are set to 0, no delay shall be introduced.c*()*

and MaxDelay before answering to an Entry received via multicast.c*()*

containers referenced by the Service container:

**[SWS\_Sd\_00492]** dThe configuration parameters for delaying OfferService entries as response to FindService entries received by multicast shall be taken from the Timer

**[SWS\_Sd\_00493]** dThe configuration parameters for delaying SubscribeEventgroup entries as response to OfferService entries received by multicast shall be taken from

<span id="page-49-0"></span>**[SWS\_Sd\_00494]** dThere shall be a random delay between the appropriate MinDelay

**[SWS\_Sd\_00724]** dIf SdServerTimerRequestResponseMinDelay and SdServerTimer RequestResponseMaxDelay are set to the same value, this value shall be used as

If SdServerTimerRequestResponseMinDelay and SdServerTimerRequestResponse

**[SWS\_Sd\_00725]** dIf SdClientTimerRequestResponseMinDelay and SdClientTimer RequestResponseMaxDelay are set to the same value, this value shall be used as

If SdClientTimerRequestResponseMinDelay and SdClientTimerRequestResponse

**[SWS\_Sd\_00495]** dDelayed answering Entries received via multicast (as in [\[SWS\\_Sd\\_00494\]](#page-49-0)) shall no influence other timers (e.g. for handling the Repetition

50 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• For ConsumedEventgroups:

• SdServerService

• SdConsumedEventGroup

c*()*

c*()*

c*()*

delay.

delay.

Phase).c*()*

<span id="page-50-0"></span>**7.6 Timings and repetitions for Server Service and Event Handlers**

Especially after starting multiple ECUs, the multicast messages of the Service Discovery come with the risk of overflowing ECUs with too many messages. Therefore, the

For every Server Service Instance different phases are defined as shown in [Figure](#page-50-3)

<span id="page-50-3"></span>**Figure 7.14: - Communication phases Server**

**[SWS\_Sd\_00605]** dWhen the Down Phase is entered (coming from states other than init), the API SoAd\_CloseSoCon() shall be called for all Socket Connections associated

<span id="page-50-2"></span>**[SWS\_Sd\_00760]** dIf a Sd server receives a SubscribeEventgroup entry and client end point is assigned to a socket connection, the server shall call SoAd\_IsConnection-

• If the function returns TCPIP\_E\_OK, the server shall respond with Sub-

• For all other return values the server shall discard the entry and respond with

This chapter describes the behavior of the Service Discovery in regard of a Server

51 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Service Discovery can be configured with a suitable message sending behavior.

[7.14:](#page-50-3)

• Down

• Available

**–** Initial Wait Phase

**–** Repetition Phase

with this Server Service Instance.c*()*

scribeEventgroupAck.

c*()*

SubscribeEventgroupNack.

<span id="page-50-1"></span>**7.6.1 Initial Wait Phase for Server Services**

Service Instance in the Initial Wait Phase.

Ready() for this socket connection and client endpoint:

**–** Main Phase

**[SWS\_Sd\_00317]** dIf the following conditions apply, the Initial Wait Phase for this con-

• SdServerService state was set to SD\_SERVER\_SERVICE\_AVAILABLE (via Sd\_

• Sd\_LocalIpAddrAssignmentChg() with state "TCPIP\_IPADDR\_STATE\_AS-SIGNED" has been called for the first IpAddrId associated with the SdInstance

**Note:** Service Discovery expects that the IP address of the data/control path to be always the same. This means that a call of Sd\_LocalIpAddrAssignmentChg() affects

**[SWS\_Sd\_00330]** dWhen the Initial Wait Phase is entered, the routing of the Server Service shall be enabled. See SdServerServiceActivationRef of this Server Service

<span id="page-51-1"></span>**[SWS\_Sd\_00318]** dWhen entering the Initial Wait Phase, a random timer shall be started, using a random value within the configured range of SdServerTimerInitialOffer

<span id="page-51-0"></span>**[SWS\_Sd\_00320]** dIf a SubscribeEventgroup Entry or StopSubscribeEventgroup Entry are received within the Initial Wait Phase (or other phases) for an Event Handler of this Server Service Instance, it shall only be processed within the Service Discovery.c*()*

**Note to** [\[SWS\\_Sd\\_00320\]](#page-51-0): Please refer to the according sequence diagrams and sec-

When the calculated random timer based on the min and max values SdServer-TimerInitialOfferDelayMin and SdServerTimerInitialOfferDelayMax expires and SoAd\_ GetSoConMode() provides SOAD\_SOCON\_ONLINE or SOAD\_SOCON\_RECON-NECT state for at least one of the associated socket connection of this service ( con-

• If the SdServerTimerInitialOfferRepetitionsMax >0, enter the Repetition Phase

1. Init Wait Phase could be extended depends upon the out parameter of type SoAd\_

52 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• If the SdServerTimerInitialOfferRepetitionsMax =0, enter the Main Phase.

figured in SdServerServiceTcpRef or SdServerServiceUdpRef ) :

SoConModeType provided by SoAd\_GetSoConMode() API.

• OfferService Entry shall be sent.

figured Server Service Instance shall be entered:

the control path and data path simultaneously.

DelayMin and SdServerTimerInitialOfferDelayMax.c*()*

ServerServiceSetState() or Sd\_ServiceGroupStart())

• Sd\_Init() has been called

TxPdu.

Instance.c*()*

tion [7.6.4.](#page-57-0)

c*()*

**Note:**

**[SWS\_Sd\_00321]** d

c*()*

2. In some case SoAd may need more time to change the socket connection state from SOAD\_SOCON\_OFFLINE to SOAD\_SOCON\_RECONNECT or SOAD\_SOCON\_ON-LINE. E.G. Socket Connection will not change to SOAD\_SOCON\_RECONNECT or SOAD\_SOCON\_ONLINE only if InitWaitPhase of Service is configured as 0 or SoAd

**[SWS\_Sd\_00323]** dIf SdServerService is set to a state other than SD\_SERVER\_ SERVICE\_AVAILABLE ( via Sd\_ServerServiceSetState() or Sd\_ServiceGroupStop()

• Set all associated EventHandler to SD\_EVENT\_HANDLER\_RELEASED and report it to the BswM by calling the API BswM\_Sd\_EventHandlerCurrentState.

**[SWS\_Sd\_00325]** dIf Sd\_LocalIpAddrAssignmentChg() is called with a state other than "TCPIP\_IPADDR\_STATE\_ASSIGNED" while being in Initial Wait Phase, this phase

**[SWS\_Sd\_00606]** dWhen the Initial Wait Phase is entered, the API SoAd\_OpenSo Con() shall be called for all Socket Connections associated with this Server Service

**Note:** As soon as an IP address is assigned again and no SD\_SERVER\_SERVICE\_ DOWN was received, the Initial Wait Phase shall be reentered with the random timer

This chapter describes the timing behavior of the Service Discovery in regard of Server

**[SWS\_Sd\_00329]** dIf the Repetition Phase is entered, the Service Discovery shall wait SdServerTimerInitialOfferRepetitionBaseDelay and send an OfferService Entry.c*()*

**[SWS\_Sd\_00336]** dAfter the amount of cyclically sent OfferServices within the Repetition Phase equals the amount of SdServerTimerInitialOfferRepetitionsMax, the Main

Additionally sent OfferService messages which have been triggered by received Find Service messages shall have no influence on the counter value of the cyclically Offer

**[SWS\_Sd\_00331]** dIn the Repetition Phase up to SdServerTimerInitialOfferRepetitions Max OfferService Entries shall be sent with doubling intervals (BaseDelay, first Offer

53 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• Cancle all relevant timers for service instance (see [\[SWS\\_Sd\\_00318\]](#page-51-1)).

main function period is greater then Sd main function period.

shall be left and the Down Phase shall be entered.c*()*

<span id="page-52-0"></span>**7.6.2 Repetition Phase for Server Services**

Service Instances in the Repetition Phase.

) while being in Initial Wait Phase:

• Enter the Down Phase.

c*()*

Instance.c*()*

reset to the random value.

Phase shall be entered.c*()*

Service messages.

**Note:**

Service Entries, 2x BaseDelay, second OfferService Entries, 4x BaseDelay, third Offer

**Note:** Currently this specification does not allow sending "FindService Entries" using

<span id="page-53-0"></span>**[SWS\_Sd\_00333]** dIf the Service Discovery Module receives a "SubscribeEventgroup"

• Send a SubscribeEventgroupAck / Nack entry using Unicast considering the appropriate delay without changing the current counter value and without influencing

• Call the BswM with the API BswM\_Sd\_EventHandlerCurrentState() with state SD\_EVENT\_HANDLER\_REQUESTED only if the state for this EventHandler

• Start the TTL timer according to the value received via the SubscribeEventgroup

54 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

changed (i.e. has not been SD\_EVENT\_HANDLER\_REQUESTED)

unicast. For compatibility reasons receiving such entries shall be supported.

entry, the following step(s) shall be performed in the following order:

the current running repetition timer.

Service Entries).c*()*

*[Initial Wait Phase starts]*

*[Initial Wait Phase ends]*

*[Repetition Phase starts]*

Wait 30ms (=30ms \* 20).

Wait 60ms (=30ms \* 21).

Wait 120ms (=30ms \* 22).

*[Repetition Phase ends]*

Send entry.

Send entry.

Send entry.

Send entry.

Entry.

**Note to:** [\[SWS\\_Sd\\_00333\]](#page-53-0):

c*()*

**Note:** Example config and resulting behavior:

SdServerTimerInitialOfferRepetitionsMax=3

SdServerTimerInitialOfferRepetitionBaseDelay=30

Wait Initial Wait Delay based on Configured Min and Max

• Currently this specification does not allow sending "SubscribeEventgroup Entries" using multicast. For compatibility reasons receiving such entries shall be

• For more details on sending a SubscribeEventgroupAck / Nack entry using Uni-

• If this has been the last subscribed client, report "SD\_EVENT\_HANDLER\_RE-LEASED" to the BswM by calling the API BswM\_Sd\_EventHandlerCurrentState().

**[SWS\_Sd\_00458]** dIf the TTL of a received SubscribeEventgroup Entry expires, the

**[SWS\_Sd\_00338]** dIf a ServerService is set to a state other than SD\_SERVER\_SER-VICE\_AVAILABLE (i.e. SD\_SERVER\_SERVICE\_DOWN ) (via Sd\_ServerServiceSet

• All associated EventHandler which state is not SD\_EVENT\_HANDLER\_RE-LEASED shall be changed to SD\_EVENT\_HANDLER\_RELEASED and indicated

to the BswM by calling the API BswM\_Sd\_EventHandlerCurrentState().

**[SWS\_Sd\_00340]** dIf Sd\_LocalIpAddrAssignmentChg()is called with a state other than "TCPIP\_IPADDR\_STATE\_ASSIGNED" while being in Repetition Phase, this phase

<span id="page-54-0"></span>**[SWS\_Sd\_00732]** dIf the Service Discovery Module is in Repetition Phase and a TCPbased socket connection has been lost (i.e. Socket connection is other than SOAD\_

55 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• If this has been the last subscribed client, report "SD\_EVENT\_HANDLER\_RE-LEASED" to the BswM by calling the API BswM\_Sd\_EventHandlerCurrentState()

**[SWS\_Sd\_00334]** dIf the Service Discovery Module receives a StopSubscribeEvent-

cast considering the appropriate delay, see Chapter [7.5.3\)](#page-47-0)

group Entry, the following step(s) shall be performed in the following order:

supported.

• Update State

c*()*

c*()*

c*()*

• Stop the TTL timer for this client

following step shall be performed in the following order:

• Leave this phase and enter the Down Phase.

shall be left and the Down Phase shall be entered.c*()*

SOCON\_ONLINE), the Service Discovery Module shall call:

• Sent a StopOfferService.

• SoAd\_ReleaseRemoteAddr()

• SoAd\_CloseSoCon()

• SoAd\_DisableSpecificRouting()

and update the state within the Service Discovery Module

State() or Sd\_ServiceGroupStop() ) while being in Repetition Phase:

• delete all internally stored subscriptions belonging to that connection.

**[SWS\_Sd\_00341]** dWhen the state SD\_SERVER\_SERVICE\_DOWN is set by Sd\_ ServerServiceSetState() or Sd\_ServiceGroupStop() in Repetition Phase, the routing of this Server Service Instance shall be disabled. See SdServerServiceActivationRef

**[SWS\_Sd\_00342]** dThe Service Discovery Module shall stay in the Main Phase for the

• Server Service is in state "SD\_SERVER\_SERVICE\_AVAILABLE" ( indicated by

• IP address is assigned and can be used (i.e. Sd\_LocalIpAddrAssignmentChg

**[SWS\_Sd\_00449]** dIf SdServerTimerOfferCyclicDelay is greater than 0, in the Main Phase an OfferService entry shall be sent cyclically with an interval defined by config-

**[SWS\_Sd\_00450]** dThe first OfferService is sent SdServerTimerOfferCyclicDelay after

**[SWS\_Sd\_00451]** dIf SdServerTimerOfferCyclicDelay is 0, no OfferService entries

<span id="page-55-1"></span>**[SWS\_Sd\_00343]** dIf the Service Discovery Module receives a FindService Entry the

**Note:** Currently this specification does not allow sending "FindService Entries" using

**Note to** [\[SWS\\_Sd\\_00343\]](#page-55-1): For more details on sending an "OfferService Entry" con-

<span id="page-55-2"></span>**[SWS\_Sd\_00344]** dIf the Service Discovery Module receives a "SubscribeEvent-

propriate delay without influencing the current running main phase timer.

56 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• Send a SubscribeEventgroupAck / Nack entry using Unicast considering the ap-

The Service Discovery Module shall stay in the Repetition Phase.c*()*

configured Server Service as long as the following conditions apply:

a call of Sd\_ServerServiceSetState() or Sd\_ServiceGroupStart())

has been called with status TCPIP\_IPADDR\_STATE\_ASSIGNED)

• SoAd\_OpenSoCon()

of this Server Service Instance.c*()*

c*()*

c*()*

<span id="page-55-0"></span>**7.6.3 Main Phase for Server Services**

uration item SdServerTimerOfferCyclicDelay.c*()*

sidering the appropriate delay, see Chapter [7.5.3\)](#page-47-0)

shall be sent in Main Phase for this Server Service Instance.c*()*

• Send an "OfferService Entry" considering the appropriate delay.

unicast. For compatibility reasons receiving such entries shall be supported.

group", the following step(s) shall be performed in the following order:

the beginning of the Main Phase.c*()*

following step shall be performed:

• Report to the BswM SD\_EVENT\_HANDLER\_REQUESTED by calling the API

• Start the TTL timer according to the value received via the "SubscribeEvent-

**Note:** Currently this specification does not allow sending "SubscribeEventgroup Entries" using multicast. For compatibility reasons receiving such entries shall be sup-

**Note to** [\[SWS\\_Sd\\_00344\]](#page-55-2): For more details on sending a SubscribeEventgroupAck /

<span id="page-56-0"></span>**[SWS\_Sd\_00345]** dIf the Service Discovery Module receives a "StopSubscribeEvent-

• If no other client is subscribed to this Eventgroup anymore, enter the State "SD\_ EVENT\_HANDLER\_RELEASED" and report it to the BswM by calling the API BswM\_Sd\_EventHandlerCurrentState () with state "SD\_EVENT\_HANDLER\_RE-

**[SWS\_Sd\_00347]** dIf the API LocalIpAddrAssignmentChg has been called with a state

• The Service Discovery Module shall leave the Main Phase and enter the DOWN

• All EventHandler which are not in state SD\_EVENT\_HANDLER\_RELEASED shall be set to SD\_EVENT\_HANDLER\_RELEASED and be indicated to the Bsw

<span id="page-56-1"></span>**[SWS\_Sd\_00733]** dIf a TCP-based socket connection has been lost (i.e. Socket connection is other than SOAD\_SOCON\_ONLINE), the Service Discovery Module shall

M module by calling the API BswM\_Sd\_EventHandlerCurrentState

• delete all internally stored subscriptions belonging to that connection.

57 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

The Service Discovery Module shall stay in the Main Phase.c*()*

Nack entry using Unicast considering the appropriate delay, see Chapter [7.5.3\)](#page-47-0)

group", the following step(s) shall be performed in the following order:

• Stop the TTL timer and remove it from the notification list

other than TCPIP\_IPADDR\_STATE\_ASSIGNED,

• SoAd\_ReleaseRemoteAddr()

• SoAd\_CloseSoCon()

• SoAd\_OpenSoCon()

• SoAd\_DisableSpecificRouting()

BswM\_Sd\_EventHandlerCurrentState().

group".

LEASED".

Phase

c*()*

c*()*

c*()*

call:

ported.

**[SWS\_Sd\_00348]** dIf a SdServerService is set to state "SD\_SERVER\_SERVICE\_ DOWN" (indicated by a call of Sd\_ServerServiceSetState() or Sd\_ServiceGroupStop()) while the IP address is still assigned (i.e. Sd\_LocalIpAddrAssignmentChg has been called with state TCPIP\_IPADDR\_STATE\_ASSIGNED), the Service Discovery module

• all subscriptions of the eventgroup(s) of this service instance shall be deleted

**[SWS\_Sd\_00349]** dWhen the Main Phase is left, the routing of this Server Service Instance shall be disabled. See SdServerServiceActivationRef of this Server Service

**[SWS\_Sd\_00403]** dWhen the TTL timer (contained in TTL field find or Subscribe entry)

enter the state SD\_EVENT\_HANDLER\_RELEASED and report it to the BswM by call-

This chapter describes the interaction between Service Discovery and Socket Adaptor (SoAd) in order to configure the TX path for sending out events (fan out). It has to be considered, that a SdClientService could either subscribe with an Consumed Eventgroup unicast endpoint (transferred within a Endpoint Option) or with a Consumed

**[SWS\_Sd\_00452]** dThe Service Discovery shall keep track of the subscribed clients per Event Handler and remove clients from the fan out, if the last SubscribeEventgroup entry was longer ago than the time specified in its TTL field of that SubscribeEventgroup entry.This shall be handled independently if the client subscribed with a Consumed Eventgroup unicast endpoint, Consumed Eventgroup multicast endpoint or if the Event Handler has set SdEventHandlerMulticastThreshold to 1 (Events are trans-

**Note:** Service Discovery has to maintain the TTL time per subscribed Client Service Instance independent if the client subscribed with a Consumed Eventgroup unicast endpoint or Consumed Eventgroup multicast endpoint or if the affected SdServerService transmit its Events via the Evenhandler multicast endpoint according to the configuration of SdEventHandlerMulticastThreshold. In any case the Server Service Instance

58 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Eventgroup multicast endpoint (transferred within a Multicast Option).

mitted exclusively via Eventhandler multicast endpointc*()*

and SD\_EVENT\_HANDLER\_RELEASED and reported to BswM using the API

shall

c*()*

Instance.c*()*

<span id="page-57-0"></span>**7.6.4 Fan out control**

• send a StopOfferService

• enter the DOWN Phase

BswM\_Sd\_EventHandlerCurrentState

expires in state "SD\_EVENT\_HANDLER\_REQUESTED",

ing the BswM\_Sd\_EventHandlerCurrentState().c*()*

must know its subscribed clients with respect to the unicast remote address (IP and

<span id="page-58-0"></span>**[SWS\_Sd\_00453]** dIf SdEventHandlerTCP is configured: For every SubscribeEventgroup entry of this Event Handler and the SubscribeEventgroup entry reference an

• The relevant TCP Socket Connection of this client shall be identified using the Address/Port of Endpoint Option (TCP) referenced in the SubscribeEventgroup entry and the SdServerServiceTcpRef, or shall be set up, if not existed before.

**–** If the return mode is SOAD\_SOCON\_ONLINE, then perform the following

∗ If the client was not subscribed before receiving the aforementioned en-

· call SoAd\_EnableSpecificRouting with SdEventActivationRef and

· call SoAd\_IfSpecificRoutingGroupTransmit with SdEventTriggering

∗ Answer this SubscribeEventgroup by using SubscribeEventgroupAck

**–** If the returned mode is other than SOAD\_SOCON\_ONLINE, then this shall be handled according to [\[SWS\\_Sd\\_00732\]](#page-54-0) or [\[SWS\\_Sd\\_00733\]](#page-56-1) (depending on current service state) and answer this SubscribeEventgroup by using

If SdEventHandlerUdp is configured: For every SubscribeEventgroup entry of this Eventhandler and if the SubscribeEventgroup entry references a Unicast Endpoint Op-

• If the relevant UDP Socket Connection of this client shall be identified using the Eventgroup unicast endpoint (Address/Port) of Endpoint Option (UDP) referenced in the SubscribeEventgroup entry and the SdServerServiceUdpRef, or

**–** If no Wildcard Socket Connection is left, SD\_E\_OUT\_OF\_RES shall be re-

• The relevant Routing Groups shall be identified by SdEventHandlerUdp.

shall be set up (SoAd\_SetUniqueRemoteAddr()), if not existed before.

59 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• Only if the client was not subscribed before receiving this entry:

• The relevant Routing Groups shall be identified by SdEventHandlerTcp.

• Check state of incoming TCP connection using SoAd\_GetSoConMode:

the Socket Connection.

Ref and the Socket Connection.

port) of the client.

actions:

try

entry.

tion, the following shall be done:

ported.

c*()*

**[SWS\_Sd\_00454]** d

SubscribeEventgroupNack.

Endpoint Option, the following shall be done:

**–** SoAd\_EnableSpecificRouting with SdEventActivationRef and the Socket Connection depending on current number of subscribed clients with different

**–** SoAd\_IfSpecificRoutingGroupTransmit with SdEventTriggeringRef and the

endpoint information and the SdEventHandlerMulticastThreshold.

**[SWS\_Sd\_00753]** dIf SdEventHandlerUdp is configured: For every SubscribeEventgroup entry of this Eventhandler and if the SubscribeEventgroup entry references a

• The relevant UDP Socket Connection of this client shall be identified using the Eventgroup multicast endpoint (Address/Port) of the Multicast Option referenced in the SubscribeEventgroup entry and the SdServerServiceUdpRef, or shall be

**–** If no Wildcard Socket Connection is left, SD\_E\_OUT\_OF\_RES shall be re-

**–** Call SoAd\_EnableSpecificRouting with SdEventActivationRef and the corresponding Socket Connection. The corresponding Socket Connection shall be the configured Socket Connection referenced by SdMulticastEventSo-ConRef, if the number of subscribed clients with different endpoint information has reached SdEventHandlerMulticastThreshold. Otherwise the identi-

**–** SoAd\_IfSpecificRoutingGroupTransmit with SdEventTriggeringRef and the

• SdClientServices which subscribe with the same Consumed Eventgroup multicast endpoint, share the same SoAdSocketConnection on SdServerService side

• A SdServiceService could send the same event at the same time to a Consumed Eventgroup unicast endpoint or Consumed Eventgroup multicast endpoint. This is announced within the SubscriptionEventgroup entry which could reference either a IPv4/IPv6 Endpoint option (unicast endpoint) or via IPv4/IPv6 Multicast

• Transmission of initial Events (SdEventTriggeringRef is configured) in combinantion with a subscription using a Consumed Eventgroup multicast endpoint has

60 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• The following action shall be performed, if no other client has already subscribed

with the same Comsumed Eventgroup Multicast endpoint information:

fied Socket Connection (described in the previous point)

• Only if the client was not subscribed before receiving this entry:

• The relevant Routing Groups shall be identified by SdEventHandlerUdp.

set up (SoAd\_SetUniqueRemoteAddr()), if not existed before.

Socket Connection.

Multicast Option, the following shall be done:

ported.

Socket Connection.

option (multicast endpoint).

c*()*

c*()*

**Note:**

to be used carefully. This has to be ensured by the network communication design. Rational: every subscription to the same Consumed Eventgroup multicast endpoint would trigger a transmission of an initial Event, which is received by all currently subscribed Clients. This could cause misbehavior for communication

for example which use sequence counters (e.g. E2E communication).

Evenhandler multicast endpoint (see SdMulticastEventSoConRef).c*()*

ficRouting:

ways disabled).

always disabled).

tion:

c*()*

Example:

castThreshold,

• If SdEventHandlerMulticastThreshold > 1:

used for transmission.

**[SWS\_Sd\_00754]** dEach Eventhandler shall qualify based on the configured SdEventHandlerMulticastThreshold and the number of clients with different endpoint information (either received as Eventgroup unicast endpoint or as Eventgroup multicast endpoint), if the threshold has been reached to transmit the Events via the configured

**[SWS\_Sd\_00455]** dThe number of subscribed clients with different endpoint information shall be used to control when to enable/disable Consumed Eventgroup unicast or Consumed Eventgroup multicast connention, or when to enable/disable Evenhandler Multicast connection by calling SoAd\_EnableSpecificRouting and SoAd\_DisableSpeci-

• If SdEventHandlerMulticastThreshold = 0: Setup a Consumed Eventgroup unicast connection or a Consumed Eventgroup multicast connection connection to every subscribed client (please note: Eventhandler Multicast connection is al-

• If SdEventHandlerMulticastThreshold = 1: Setup a Eventhandler Multicast connection if one or more clients are subscribed (please note: Consumed Eventgroup unicast connections and Consumed Eventgroup multicast connections are

**–** Setup a Consumed Evengroup unicast connection or a Consumed Eventgroup multicast connection for all subscribed clients if the number of subscribed clients with different endpoint information < SdEventHandlerMulti-

**–** else setup a Eventhandler Multicast connection and switch automatically based on the number of subscribed clients with different endpoint informa-

connection shall be used for transmission.

∗ If the number of subscribed clients with different endpoint information is larger or equal than the threshold, then the Eventhandler multicast

∗ If the number of subscribed clients with different endpoint information is smaller than the threshold, the individual Consumed Eventgroup unicast connections and Consumed Eventgroup multicast connections shall be

61 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**–** Server\_Service\_A contain Eventgroup\_A with SdEventHandlerMulticast-

**–** Server\_Service\_A.Evengroup\_A has Multicast endpoint configured to EMc\_

∗ Correspondings Events of ServerService\_A.Evengroup\_A transmitted to Client\_A via unicast endpoint and to Client\_B and Client\_C via the

∗ Corresponding Events of ServerService A.Eventgroup\_A are transmitted via Multicast endpoint EMc\_endpoint\_A to Client\_A, Client\_B,

**–** All Clients subscribe to ServerService\_A.Eventgroup\_A

**–** Client\_B and Client\_C subscribe with the same multicast endpoint

∗ SdEventHandlerMulticastThreshold has NOT reached

**–** Client\_A subscribe with unicast endpoint

same multicast endpoint

**–** Client A subscribe with unicast endpoint A

**–** Client B subscribe with unicast endpoint B

**–** Client C subscribe with multicast endpoint C

∗ SdEventHandlerMulticastThreshold has reached

**[SWS\_Sd\_00743]** dIf several ServerServices refer to the same SdServerTimer, they shall share a common timer (and therefore a common random offset), if they either refer to the same SdServiceGroup and do not refer to any other (additional) SdService Group or, if SdServerServiceAutoAvailable of all ServerServices are set to TRUE.c*()*

62 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• Precondition

• Example 1:

• Example 2:

**–** Result:

Client\_C

<span id="page-61-0"></span>**7.6.5 Sharing of SdServerTimer**

**–** Result:

Threshold = 3

endpoint\_A

<span id="page-62-0"></span>**7.7 Timings and repetitions for Client Service and Consumed**

The Service Discovery phases allow minimizing the number of Service Discovery mes-

**Figure 7.15: - Communication phases Client**

<span id="page-62-2"></span>**[SWS\_Sd\_00761]** dIf a Sd client wants to subscribe to an Eventgroup, it shall call SoAd\_IsConnectionReady() for the assigned socket connection and indented server

• If the function returns TCPIP\_E\_OK, the client can send a SubscribeEventgroup

• If the function returns TCPIP\_E\_PENDING, the client shall delay the subscription.

• For all other return values the client shall discard the subscription request.

**[SWS\_Sd\_00462]** dAs long as a service is not requested by the BswM, the Service

• A timer shall be set/reset to the TTL value of the received OfferService entry (TTL

63 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**[SWS\_Sd\_00463]** dIf an OfferService Entry is received during Down Phase,

• The Service Discovery shall store the state of this Service instance.

sages sent while allowing for very fast synchronization upon ECU start.

This de-emphasis is realized by the following Phases:

**Eventgroups**

**–** Initial Wait Phase

**–** Repetition Phase

<span id="page-62-1"></span>**7.7.1 Down Phase for Client Services**

Discovery shall not send FindService Entry entries.c*()*

**–** Main Phase

• Down

end point.

c*()*

entry.

timer).

• Requested

• Until the TTL Timer expires or a StopOfferService entry is received, the Service

<span id="page-63-2"></span>**[SWS\_Sd\_00464]** dIf a SdClientService is set to state SD\_CLIENT\_SERVICE\_RE-QUESTED (by call of Sd\_ClientServiceSetState() or Sd\_ServiceGroupStart()) while

• If no OfferService entry was received before or its TTL timer expired already:

∗ Further processing shall be done according to [\[SWS\\_Sd\\_00721\]](#page-66-1).

This chapter describes the behavior of the Service Discovery in regard of a Client

**[SWS\_Sd\_00350]** dIf the following conditions apply, the Initial Wait Phase for this con-

• SdClientService was set to state SD\_CLIENT\_SERVICE\_REQUESTED (indicated by a call of Sd\_ClientServiceSetState() or Sd\_ServiceGroupStart() or Sd

• Sd\_LocalIpAddrAssignmentChg() with state "TCPIP\_IPADDR\_STATE\_AS-SIGNED" has been called for the first IpAddrId associated with the SdInstance

**[SWS\_Sd\_00351]** dThis Client Service Instance shall stay in the Initial Wait Phase for a time within the configured range of SdClientTimerInitialFindDelayMin and SdClient TimerInitialFindDelayMax unless an OfferService entry for this Client Service Instance

<span id="page-63-1"></span>**[SWS\_Sd\_00352]** dIf an OfferService Entry for this Client Service Instance is received

64 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• The calculated random timer, which has been started when entering the Initial

• If an OfferService entry was received and its TTL timer did not expire yet:

instance is considered Available.

**–** The Initial Wait Phase shall be entered,

**–** The Main Phase shall be entered.

<span id="page-63-0"></span>**7.7.2 Initial Wait Phase for Client Services**

figured Client Service Instance shall be entered:

ClientServiceAutoRequired = TRUE)

is received or this random timer expires.c*()*

Wait Phase, shall be canceled.

• Leave the Initial Wait Phase and enter the Main Phase.

within the Initial Wait Phase,

Service Instance in the Initial Wait Phase.

• Sd\_Init() has been called.

TxPdu.

c*()*

c*()*

c*()*

being in Down Phase:

**–** Further processing shall be done according to [\[SWS\\_Sd\\_00721\]](#page-66-1).

**[SWS\_Sd\_00353]** dWhen the calculated random timer based on the parameters Sd ClientTimerInitialFindDelayMin and SdClientTimerInitialFindDelayMax expires (i.e. no OfferService has been received within this timespan), the following shall be done in the

• If the SdClientTimerInitialFindRepetitionsMax>0, enter the Repetition Phase

**[SWS\_Sd\_00355]** dIf a SdClientService it set to state SD\_CLIENT\_SERVICE\_RE-LEASED (by call of Sd\_ClientServiceSetState() or Sd\_ServiceGroupStop()) while being in Initial Wait Phase, this phase shall be left and the Service shall enter Down

**[SWS\_Sd\_00456]** dIf for any reasons the Initial Wait Phase is left, the calculated random timer (of the Initial Wait Phase) for this Service Instance shall be stopped.c*()*

**[SWS\_Sd\_00357]** dIf Sd\_LocalIpAddrAssignmentChg() is called with a state other than "TCPIP\_IPADDR\_STATE\_ASSIGNED" while being in Initial Wait Phase, the Down

**[SWS\_Sd\_00354]** dIf the API Sd\_Init() is called while being in Initial Wait Phase, the

**[SWS\_Sd\_00358]** dWhen the Repetition Phase is entered, the Service Discovery Mod-

**[SWS\_Sd\_00457]** dWhen the timer SdClientTimerInitialFindRepetitionsBaseDelay ex-

**[SWS\_Sd\_00363]** dIn the Repetition Phase up to SdClientTimerInitialFindRepetitions Max FindServer entries shall be sent with doubling intervals (BaseDelay, first FindService Entry, 2x BaseDelay, second FindService Entry, 4x BaseDelay, third FindService

**Note:** Example config and resulting behavior (no OfferService received during exam-

65 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

ule shall start the timer SdClientTimerInitialFindRepetitionsBaseDelayc*()*

pires within the Repetition Phase, a FindOffer Message shall be sent.c*()*

• If the SdClientTimerInitialFindRepetitionsMax=0, enter the Main Phase

c*()*

c*()*

Phase.c*()*

Entry,... ).c*()*

ple):

Phase shall be entered.c*()*

Down Phase shall be entered.c*()*

<span id="page-64-0"></span>**7.7.3 Repetition Phase for Client Services**

SdClientTimerInitialFindRepetitionBaseDelay=30

SdClientTimerInitialFindRepetitionMax=3

following order:

• FindService Entry shall be sent.

[Initial Wait Phase starts]

[Initial Wait Phase ends]

[Repetition Phase starts]

Wait 30ms (=30ms \* 20).

Wait 60ms (=30ms \* 21).

Wait 120ms (=30ms \* 22).

[Repetition Phase ends]

• Cancel the repetition timer.

• Cancel the repetition timer.

shall be left and the Main Phase shall be entered.c*()*

Send entry.

Send entry.

Send entry.

Send entry.

order:

c*()*

c*()*

Down Phase.c*()*

Wait Initial Wait Delay based on Configured Min and Max

<span id="page-65-0"></span>**[SWS\_Sd\_00365]** dIf the Service Discovery Module receives an OfferService Entry in the Repetition Phase while the current state SD\_CLIENT\_SERVICE\_REQUESTED is for this Client Service Instance, the following step(s) shall be performed in the following

• Leave the Repetition Phase immediately and enter the Main Phase.

vice Instance, the following step(s) shall be performed in the following order:

• Leave the Repetition Phase immediately and enter the Main Phase.

**–** Further processing shall be done according to [\[SWS\\_Sd\\_00721\]](#page-66-1).

**[SWS\_Sd\_00751]** dIf the Service Discovery Module receives an StopOfferService Entry while the current state SD\_CLIENT\_SERVICE\_REQUESTED is for this Client Ser-

**[SWS\_Sd\_00369]** dAfter sending the maximum amount of repetitions (defined by SdClientTimerInitialFindRepetitionsMax) of FindService entries, the Repetition Phase

**[SWS\_Sd\_00371]** dIf SdClientService it set to state SD\_CLIENT\_SERVICE\_RE-LEASED (by call of Sd\_ClientServiceSetState() or Sd\_ServiceGroupStop()) while being in Repetition Phase, this phase shall be left and the service instance shall enter

66 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**[SWS\_Sd\_00373]** dIf Sd\_LocalIpAddrAssignmentChg() is called with a state other than "TCPIP\_IPADDR\_STATE\_ASSIGNED" while being in Repetition Phase the Down

<span id="page-66-3"></span>**[SWS\_Sd\_00730]** dIf the TCP/IP connection has been lost (Socket connection is other than SOAD\_SOCON\_ONLINE), the Service Discovery Module shall leave the Repetition Phase, enter the Initial Wait Phase, and stop the TTL timers of the associated

<span id="page-66-2"></span>**[SWS\_Sd\_00375]** dThe Service Discovery Module shall stay in the Main Phase as

• Client Service was set to state "SD\_CLIENT\_SERVICE\_REQUESTED" (indicated by a call of Sd\_ClientServiceSetState() or Sd\_ServiceGroupStart())

• IP address assigned and can be used (i.e. Sd\_LocalIpAddrAssignmentChg has

<span id="page-66-1"></span>**[SWS\_Sd\_00721]** dIf the Service Discovery Module receives an OfferService Entry,

• If received TTL is not equal to the max value, update the timer by the received

• The relevant UDP/TCP Socket Connection of this service shall be identified using the Address and Port of the Endpoint Option referenced in the Offer entry of this service or shall be set up (SoAd\_SetUniqueRemoteAddr()), if not existed

**–** If no Socket Connection is left, [SD\\_E\\_OUT\\_OF\\_RES](#page-144-0) shall be reported.

• Open UDP/TCP connection with API SoAd\_OpenSoCon() if [SdClientSer](#page-128-0)[viceUdpRef](#page-128-0) / [SdClientServiceTcpRef](#page-127-0) is configured and was not opened

• Check state of the associated Socket Connections of this Client Service using

67 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**–** If the associated Socket Connections are in state SOAD\_SOCON\_ONLINE

∗ If the client service has not been reported as SD\_CLIENT\_SERVICE\_

· the API SoAd\_EnableSpecificRouting() shall be called with [SdClientServiceActivationRef](#page-138-2) (see [SdConsumedMethods](#page-138-3)) and the relevant Socket Connections for this Client Service Instance.

been called with status TCPIP\_IPADDR\_STATE\_ASSIGNED).

the following step(s) shall be performed in the following order:

Phase shall be entered.c*()*

Client Service Instances and EventGroups.c*()*

<span id="page-66-0"></span>**7.7.4 Main Phase for Client Services**

long as the following conditions apply:

c*()*

TTL value.

before.

before.

SoAd\_GetSoConMode().

in the Main phase:

AVAILABLE:

· SD\_CLIENT\_SERVICE\_AVAILABLE shall be indicated to the BswM module by calling the API BswM\_Sd\_ClientServiceCur-

· StopSubscribeEventgroup entry shall be sent out, if the last SubscribeEventgroup entry was sent as reaction to an OfferService entry received via Multicast, it was never answered with a SubscribeEventgroupAck, and the current OfferService entry was re-

If [SdSubscribeEventgroupRetryEnable](#page-116-0) is set to TRUE and if [SdSubscribeEventgroupRetryMax](#page-141-1) is greater 0, the Eventgroup

· A SubscribeEventgroup entry shall be sent out.

subscription retry counter shall be reset to 1.

Refer to [\[SWS\\_Sd\\_00702\]](#page-72-1), [\[SWS\\_Sd\\_00703\]](#page-72-2) and [\[SWS\\_Sd\\_00704\]](#page-72-3) for the enabling of routing groups. The transmission of a response to an Offer received via multicast shall be delayed with the configured delay. When the request response delay elapses before the associated Socket Connections are in state SOAD\_SOCON\_ONLINE, the StopSubscribeEventgroup and SubscribeEventgroup shall be delayed until the Socket Connections are online and shall not be considered as reaction to an OfferService entry received via Multicast. When the request response delay elapses while the Client Service is in state RELEASED, there shall be no response to this Offer entry. The amount of separate Service Discovery messages shall be reduced, i.e.: Combine as much information as possible into one Service Discovery message before calling the

**[SWS\_Sd\_00722]** dWhen the Client Service is reported as SD\_CLIENT\_SERVICE\_

**[SWS\_Sd\_00695]** dIf a StopSubscribeEventgroup and SubscribeEventgroup for the same Eventgroup (i.e. same Service ID, Instance ID, Eventgroup ID, Counter, and Major Version) have to be sent out, these entries have to be directly after each other in

68 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• the API SoAd\_DisableSpecificRouting() shall be called with SdClientServiceActivationRef (see SdConsumedMethods) and the relevant Socket Connections for

DOWN to the BswM by calling the API BswM\_Sd\_ClientServiceCurrentState()

∗ For each currently requested Consumed Eventgroup of this Client Service Instance (Consumed Eventgroups are requested using [Sd\\_Con](#page-91-1)[sumedEventGroupSetState\(\)](#page-91-1) and with state SD\_CONSUMED\_ EVENTGROUP\_REQUESTED or automatically on startup if [SdCon](#page-134-2)[sumedEventGroupAutoRequire](#page-134-2) is configured to true), the following

rentState().

shall be done in exactly this order:

ceived via Multicast.

c*()*

c*()*

**Note:**

Socket Adaptor's transmit API.

this Client Service Instance.

the same SD message (no entry between them).c*()*

<span id="page-68-1"></span>**[SWS\_Sd\_00377]** dIf the Service Discovery Module receives a SubscribeEventgroup Ack fitting a Consumed Eventgroup that is not yet available, the following steps shall

**–** The relevant Socket Connection Group shall be identified using SdConsumedEventGroupMulticastGroupRef with the local Address and Port of the Multicast Endpoint Option or set one up using SoAd\_RequestIpAddrAssign-

**–** If SdSetRemAddrOfClientRxMulticastSoCon is set to TRUE, the relevant Socket Connection of this service shall be identified using the Address and Port of the Endpoint Option referenced in the Offer entry of this service or

shall be set up (SoAd\_SetUniqueRemoteAddr()), if not existed before.

∗ If no Wildcard Socket Connection is left, SD\_E\_OUT\_OF\_RES shall be

∗ If no Wildcard Socket Connection is left, SD\_E\_OUT\_OF\_RES shall be

**–** The relevant Routing Group shall be identified by following SdConsumed

**–** Call SoAd\_EnableSpecificRouting() with the SocketID and the Routing

• Call BswM\_Sd\_ConsumedEventGroupCurrentState with SD\_CONSUMED\_

• Setup the TTL timer with the TTL of the SubscribeEventgroupAck entry if the

<span id="page-68-0"></span>**[SWS\_Sd\_00465]** dIf a Service Discovery Message contains only a SubscribeEventgroupNack entry but no SubscribeEventgroupAck entry for the same Eventgroup, Ser-

• Report the DEM error SD\_E\_SUBSCR\_NACK\_RECV (see [\[ECUC\\_SD\\_00123\]](#page-144-1))

• If SdClientServiceTcpRef is configured for this service, or if SoAd\_IsConnection-Ready() returned a different value than TCPIP\_E\_OK, determine the used SoCon and call the API SoAd\_CloseSoCon() with the SoConID and parameter abort set

69 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

EVENTGROUP\_AVAILABLE if the datapath was set up successfully.

**–** If SdSetRemAddrOfClientRxMulticastSoCon is set to FALSE, a Wildcard Socket Connection of this service shall be used without updating the according remote Address, i.e. Wildcard of this Socket Connection shall be

• If the SubscribeEventgroupAck references a Multicast Endpointoption

be performed in the following order:

reported.

reported.

datapath was set up successfully.

vice Discovery shall do the following:

to TRUE

GroupID .

c*()*

EventGroupMulticastActivationRef.

ment().

kept.

• If SdClientServiceTcpRef is configured for this service, or if SoAd\_IsConnection-Ready() returned a different value than TCPIP\_E\_OK, determine the used So

<span id="page-69-0"></span>**[SWS\_Sd\_00367]** dIf the Service Discovery Module receives a StopOfferService Entry,

• Stop the TTL timers of this Client Service Instance and all related Consumed

• Report this Client Service as DOWN if it was reported AVAILABLE before (call BswM\_Sd\_ClientServiceCurrentState with SD\_CLIENT\_SERVICE\_DOWN and

• Report all Consumed Eventgroups as DOWN that were reported AVAILABLE before (call BswM\_Sd\_ConsumedEventGroupCurrentState with SD\_CONSUMED\_

• If SdSubscribeEventgroupRetryEnable is set to TRUE and if SdSubscribeEventgroupRetryMax is greater 0, cancel the corresponding client service subscription retry delay timer and reset subscription retry counter of all corresponding Event-

• Close all Socket Connections associated with this Client Service Instance that

<span id="page-69-1"></span>**[SWS\_Sd\_00741]** dIf a Consumed Eventgroup switches to the state SD\_CON-SUMED\_EVENTGROUP\_REQUESTED while the corresponding state of the requested Service Instance was already set to SD\_CLIENT\_SERVICE\_AVAILABLE

(due to an already received Offer Service with TTL 0xFFFFFF), a SubscribeEventgroup

Requirement [[\[SWS\\_Sd\\_00741\]](#page-69-1)] ensures that a Client can still subscribe to Eventgroups at any point in time when it is needed, even though cyclic Offers of the corresponding ServerService are not present in the main phase (SdServerTimerOfferCyclic Delay set to 0). In this case, no cyclic Offer is needed for triggering the transmissions

70 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

EVENTGROUP\_DOWN and the Consumed Eventgroup's handle ID).

• Stay in Main Phase and do not send FindService entries.

entry shall be sent out only if all of the following conditions apply:

• SdSubscribeEventgroupRetryEnable is set to TRUE,

• SdSubscribeEventgroupRetryMax is greater 0,

Con and call the API SoAd\_OpenSoCon() with the SoConID.

the following step(s) shall be performed in the following order:

c*()*

c*()*

c*()*

**Note:**

Eventgroups.

groups to 0.

the Client Service's handle ID).

have been opened before.

of SubscribeEventgroup entries.

**[SWS\_Sd\_00712]** dIf Sd\_LocalIpAddrAssignmentChg() is called with a state other than

• "SD\_CLIENT\_SERVICE\_DOWN" shall be indicated to the BswM module by calling the API BswM\_Sd\_ClientServiceCurrentState(), if the present state is SD\_

• "SD\_CONSUMED\_EVENTGROUP\_DOWN" shall be indicated to the BswM module by calling the API BswM\_Sd\_ConsumedEventGroupCurrentState() for all associated ConsumedEventgroups, if the present state is SD\_CONSUMED\_

• If SdSubscribeEventgroupRetryEnable is set to TRUE and if SdSubscribeEventgroupRetryMax is greater 0, cancel the corresponding client service subscription retry delay timer and reset subscription retry counter of all corresponding Event-

<span id="page-70-0"></span>**[SWS\_Sd\_00731]** dIf the TCP/IP connection has been lost (Socket connection is other than SOAD\_SOCON\_ONLINE), the Service Discovery Module shall leave the Main Phase, enter the Initial Wait Phase, and stop the TTL timers of the associated Client

**[SWS\_Sd\_00380]** dThe Service Discovery Module shall leave the Main Phase and enter the state SD\_CLIENT\_SERVICE\_DOWN if at least one of the listed conditions

**[SWS\_Sd\_00381]** dIf a SdClientService is set to state "SD\_CLIENT\_SERVICE\_RE-LEASED" (indicated by a call of Sd\_ClientServiceSetState() or Sd\_ServiceGroup Stop()) while all other conditions listed in [\[SWS\\_Sd\\_00375\]](#page-66-2) still apply, the Service Dis-

• Enter the Down Phase and indicate the state SD\_CLIENT\_SERVICE\_DOWN to

**–** the status shall be set to SD\_CONSUMED\_EVENTGROUP\_DOWN and reported to BswM by calling the API BswM\_Sd\_ConsumedEventGroupCurrent

• If SdSubscribeEventgroupRetryEnable is set to TRUE and if SdSubscribeEventgroupRetryMax is greater 0, cancel the corresponding client service subscription retry delay timer and reset subscription retry counter of all corresponding Event-

71 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

the BswM by calling the API BswM\_Sd\_ClientServiceCurrentState ().

"TCPIP\_IPADDR\_STATE\_ASSIGNED" while being in Main Phase:

• The Down Phase shall be entered.

CLIENT\_SERVICE\_AVAILABLE.

EVENTGROUP\_AVAILABLE.

Service Instances and EventGroups.c*()*

State().

groups to 0.

c*()*

described in [\[SWS\\_Sd\\_00375\]](#page-66-2) does not apply any more.c*()*

• For all subscribed eventgroups of this Client Service,

**–** a StopSubscribeEventgroup shall be sent

covery module shall perform the following steps:

groups to 0.

c*()*

**[SWS\_Sd\_00713]** dIf the Consumed Event Group is not requested anymore as indicated by a call of Sd\_ConsumedEventGroupSetState with state SD\_CONSUMED\_ EVENTGROUP\_RELEASED, the Service Discovery module shall perform the follow-

• The status shall be set to SD\_CONSUMED\_EVENTGROUP\_DOWN and be reported to the BswM by calling the API BswM\_Sd\_ConsumedEventGroupCurrent State(), if the status is not currently SD\_CONSUMED\_EVENTGROUP\_DOWN.

• If SdSubscribeEventgroupRetryEnable is set to TRUE and if SdSubscribeEventgroupRetryMax is greater 0, cancel the corresponding client service subscription retry delay timer and reset subscription retry counter of all corresponding Event-

**[SWS\_Sd\_00600]** dIf the TTL Timer of a Client Service expires, the Service Discovery

• Enter the Initial Wait Phase and indicate the state SD\_CLIENT\_SERVICE\_ DOWN to the BswM by calling the API BswM\_Sd\_ClientServiceCurrentState ().

• All subscribed Eventgroups of this Client Service shall expired in this instance (stop TTL timer) and the expiration shall be handled as describe in

<span id="page-71-0"></span>**[SWS\_Sd\_00601]** dIf the TTL Timer of an Eventgroup expires, the Service Discovery

• the status shall be set to SD\_CONSUMED\_EVENTGROUP\_DOWN and reported to BswM by calling the API BswM\_Sd\_ConsumedEventGroupCurrent

• The API SoAd\_DisableSpecificRouting()shall be called for all Socket Connections

• Close all Socket Connections associated with this Client Service Instance that

72 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

associated with this Client Service ID that have been opened before.

ing steps for the consumed event group:

module shall perform the following steps:

module shall perform the following step(s):

**[SWS\_Sd\_00382]** dWhen the Main Phase is left,

have been opened before.

groups to 0.

[\[SWS\\_Sd\\_00601\]](#page-71-0).

State().

c*()*

c*()*

c*()*

c*()*

• A StopSubscribeEventgroup shall be sent.

This section describes the interaction between Service Discovery and Socket Adaptor

<span id="page-72-1"></span>**[SWS\_Sd\_00702]** dIf SdConsumedEventGroupTcpActivationRef is configured: When sending SubscribeEventgroup entries for this Eventgroup, the following shall be done:

• The relevant Routing Group shall be identified by following SdConsumedEvent

• The relevant TCP Socket Connection shall be identified by SdClientServiceTcp

• A TCP Endpoint option shall be constructed with these parameters.

**–** SoAd\_EnableSpecificRouting with the two parameters above.

• A UDP Endpoint option shall be constructed with these parameters.

**–** SoAd\_EnableSpecificRouting with the two parameters above.

<span id="page-72-3"></span>**[SWS\_Sd\_00704]** dIf SdConsumedEventGroupMulticastActivationRef is configured: When receiving SubscribeEventgroupAck entries for this Eventgroup and with a referenced Multicast Option, the following shall be done if this client is currently not sub-

• The relevant Routing Group shall be identified by following SdConsumedEvent

**–** Find the relevant Socket Connection Group using SdConsumedEventGroup MulticastGroupRef with the local Address and Port of the Multicast Option

**–** Find the relevant Socket Connection in this Socket Connection Group by finding the Address and Port of this Services Endpoint or set one up.

73 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-72-2"></span>**[SWS\_Sd\_00703]** dIf SdConsumedEventGroupUdpActivationRef is configured: When sending SubscribeEventgroup entries for this Eventgroup, the following shall be done:

• The relevant Routing Group shall be identified by following SdConsumedEvent

• The relevant TCP Socket Connection shall be identified by SdClientServiceUdp

(SoAd) to configure the RX path for receiving events (fan in).

• Only if this client is currently not subscribed yet:

• Only if this client is currently not subscribed yet:

• The relevant UDP Socket Connection shall be identified:

<span id="page-72-0"></span>**7.7.5 Fan in control**

Ref.

Ref.

c*()*

c*()*

scribed yet:

GroupTcpActivationRef.

GroupUdpActivationRef.

GroupMulticastActivationRef.

or set one up.

• SoAd\_EnableSpecificRouting with the two parameters above.

ReleaseSoAd\_RemoteAddr() if all of the following conditions apply:

**[SWS\_Sd\_00711]** dRouting Groups of EventGroups (see SdConsumedEventGroup TcpActivationRef, SdConsumedEventGroupUdpActivationRef, and SdConsumed

shall be deactivated, if they are not needed anymore (Main phase was left, StopOffer

**[SWS\_Sd\_00706]** dEvery wildcard socket connection shall be reset to wildcard using

• No Eventgroup Subscription for this socket connection is used anymore.

using SoAd\_ReleaseIpAddrAssignment() if all of the following conditions apply:

**[SWS\_Sd\_00734]** dEvery wildcard socket connection group shall be reset to wildcard

• All socket connections of this socket connection group have been released.

**[SWS\_Sd\_00744]** dIf several ClientServices refer to the same SdClientTimer, they shall share a common timer (and therefore a common random offset), if they either refer to the same SdServiceGroup and do not refer to any other (additional) SdService Group or, if SdClientServiceAutoRequire of all ClientServices are set to TRUE.c*()*

1. A SdClientService and SdServerService, respectively, can belong to any SdSer-

2. A SdClientService and SdServerService, respectively, is requested and available, respectively, if it belong to a started SdServiceGroup (see [\[SWS\\_Sd\\_00745\]](#page-74-0)). If

74 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• Local address of the socket connection group has been set by SD according to

• The remote address of the socket connection has been set by SD according to

c*()*

c*()*

c*()*

EventGroupMulticastActivationRef)

[\[SWS\\_Sd\\_00377\]](#page-68-1).

[\[SWS\\_Sd\\_00377\]](#page-68-1).

<span id="page-73-0"></span>**7.7.6 Sharing of SdClientTimer**

<span id="page-73-1"></span>**7.8 Handling of SdServiceGroupS**

For a SdServiceGroup the following rules apply:

<span id="page-73-2"></span>**7.8.1 SdServiceGroup definitions**

viceGroup.

received or ConsumedEventgroup was released).c*()*

a SdClientService and SdServerService, respectively, does not belong to any SdServiceGroup, the SdClientService and SdServerService, respectively, has to be requested and set to available via Sd\_ServerServiceSetState() or Sd\_Client

3. SdClientServices and SdServerServices of different SdInstances could reference

<span id="page-74-0"></span>**[SWS\_Sd\_00745]** dA SdClientService and SdServerService, respectively, is requested and available, respectively, if at least one SdServiceGroup is started it refers

It is expected that the complete state handling of SdServiceGroup is done outside of the AUTOSAR ServiceDiscovery module, e.g. within the Basic Software Mode Manager. In case of a state change, the module that managing the SdServiceGroup states consistently starts or stops the SdServiceGroup via Sd\_ServiceGroupStart() and Sd\_

The state of SdClientServiceS and SdServerServiceS that are NOT reference any Sd ServiceGroup can be changed only via a direct call of Sd\_ClientServiceSetState and

<span id="page-74-1"></span>**[SWS\_Sd\_00746]** dThe state of a SdClientService and a SdServerService, respectively, which refer to at least one SdServiceGroup shall only be changed via Sd\_ ServiceGroupStart and Sd\_ServiceGroupStop, respectively. The state of a SdClient Service and SdServerService, respectively, which do NOT reference any SdService Group, shall only be changed via Sd\_ClientServiceSetState() and Sd\_ServerService

<span id="page-74-2"></span>**[SWS\_Sd\_00747]** dThe AUTOSAR ServiceDiscovery module shall keep track of requests and availabilities per SdClientServiceS and SdServerServiceS, respectively, which reference at least one SdServiceGroup. Therefore each affected SdClientService and SdServerService shall have a client request counter and server availability counter, respectively. Each time Sd\_ServiceGroupStart() is called, the client request counter shall be incremented for all affected SdClientServices and the server availability counter shall be incremented for all affected SdServerServices. Each time Sd\_ ServiceGroupStop() is called the client request counter shall be decremented for all affected SdClientServices, and the server availability counter shall be decremented for

75 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

ServiceSetState() explictly (see [\[SWS\\_Sd\\_00746\]](#page-74-1)).

Rules 1 and 3 are supported by the ServiceDiscovery configuration.

the same SdServiceGroup

Sd\_ServerServiceSetState, respectively.

**Note:**

to.c*()*

**Note:**

ServiceGroupStop().

SetState(), respectively.c*()*

all affected SdServerServices.c*()*

<span id="page-75-0"></span>**7.8.1.1 Initialization of SdServiceGroupS**

<span id="page-75-1"></span>**7.8.1.2 Starting of SdServiceGroupS**

SERVER\_SERVICE\_AVAILABLE.c*()*

[\[SWS\\_Sd\\_00747\]](#page-74-2)) has reached 0.c*()*

This can be reached by following steps:

<span id="page-75-3"></span>**7.9 SOME/IP-ACL**

has been established.

state.

<span id="page-75-2"></span>**7.8.1.3 Stopping of SdServiceGroupS**

they shall not be started automatically by a call to Sd\_Init.c*()*

<span id="page-75-4"></span>**[SWS\_Sd\_00748]** dBy default, all SdServiceGroupS shall be in the state stopped and

By default all SdServiceGroupS are stopped, see [\[SWS\\_Sd\\_00748\]](#page-75-4). A call to Sd\_

**[SWS\_Sd\_00749]** dIf an SdServiceGroup is started by Sd\_ServiceGroupStart(), the AUTOSAR Service Discovery module shall set all SdClientServiceS which are referencing the affected SdServiceGroup to SD\_CLIENT\_SERVICE\_REQUESTED and all SdServerServiceS which are referencing the affected SdServiceGroup to SD\_

A call to Sd\_ServiceGroupStop() stops an SdServiceGroup, if it was previously started.

**[SWS\_Sd\_00750]** dIf an SdServiceGroup is stopped by Sd\_ServiceGroupStop(), the AUTOSAR Service Discovery module shall set all SdClientServiceS, which are referencing the affected SdServiceGroup to SD\_CLIENT\_SERVICE\_RELEASED where the corresponding client request counter (see [\[SWS\\_Sd\\_00747\]](#page-74-2)) has reached 0, and all SdServerServices which are referencing the affected SdServiceGroup to SD\_ SERVER\_SERVICE\_DOWN where the corresponding server availability counter (see

The ACL "Access Control List" introduces the possibility of limiting service access to listed authenticated communication partners. It is an effective way to minimize the damage if one of the communication partners is hacked because this communication partner cannot go beyond the services he could provide or consume in his healthy

Authentication: This is a pre-condition and not the scope of this chapter, the identity of the communication partner shall be authenticated by e.g. TCAM rules Port-based authentication, IPsec, or MACsec. In the case of IPsec or MACsec, Function SoAd\_ IsConnectionReady shall be used to make sure that the configured security association

76 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

ServiceGroupStart() starts a SdServiceGroup if it was previously stopped.

Authorization: This is the main focus of this chapter, it is about allowing or blocking providing or consuming services based on an access control list (ACL) containing the

<span id="page-76-2"></span>**[SWS\_Sd\_00763]**{DRAFT} dIn case of ([SdEnableAclPolicyCheck](#page-114-1) is TRUE), SD

<span id="page-76-3"></span>**[SWS\_Sd\_00764]**{DRAFT} dIn ClientService, the ACL [SdClientServiceAllowed-](#page-166-1)[Provider](#page-166-1) shall be configured with the allowed service provider's IP address to enable

<span id="page-76-4"></span>**[SWS\_Sd\_00765]**{DRAFT} dIn ClientService, if the ACL [SdClientServiceAl](#page-166-1)[lowedProvider](#page-166-1) is not configured, the ACL check shall be disabled for this ClientSer-

<span id="page-76-5"></span>**[SWS\_Sd\_00766]**{DRAFT} dIn ServerService, the ACL [SdServerServiceAl](#page-165-2)[lowedConsumers](#page-165-2) shall be configured with the allowed service consumers' IP ad-

<span id="page-76-6"></span>**[SWS\_Sd\_00767]**{DRAFT} dIn ServerService, if the ACL [SdServerServiceAl](#page-165-2)[lowedConsumers](#page-165-2) is not configured, the ACL check shall be disabled for this Ser-

**Note:** The ACL contents will be the IP addresses of the allowed communication partners, so this concept will not be applicable in case of dynamic IP via DHCP is used.

<span id="page-76-7"></span>**[SWS\_Sd\_00768]**{DRAFT} dThe ACL contents shall be updatable via function Sd\_ AclUpdate call with parameters Service ID SdServiceId, ServiceInstanceId, the IP ad-

<span id="page-76-8"></span>**[SWS\_Sd\_00769]**{DRAFT} dIf function Sd\_AclUpdate is called with RequestType SD\_ ACL\_ADD\_PROVIDER and the SD has a ClientService with service ID equals Sd-ServiceId and service Instance ID equals ServiceInstanceId, SD shall update the IP address in [SdClientServiceAllowedProvider](#page-166-1) of this ClientService with the IP

<span id="page-76-9"></span>**[SWS\_Sd\_00780]**{DRAFT} dIf function Sd\_AclUpdate is called with RequestType SD\_ ACL\_ADD\_CONSUMER and the SD has a ServerService with service ID equals Sd-ServiceId and service Instance ID equals ServiceInstanceId, SD shall add the IP address in RemoteAddrPtr to this ServerService ACL SdServerServiceAllowedCon-

77 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

dress RemoteAddrPtr and the required action RequestType.c*[\(SRS\\_Eth\\_00165\)](#page-16-3)*

IP addresses of the allowed service providers and consumers.

shall activate the ACL feature.c*[\(SRS\\_Eth\\_00164\)](#page-16-2)*

dresses to enable the ACL check.c*[\(SRS\\_Eth\\_00164\)](#page-16-2)*

address in RemoteAddrPtr.c*[\(SRS\\_Eth\\_00165\)](#page-16-3)*

<span id="page-76-0"></span>**7.9.1 ACL Configuration**

vice.c*[\(SRS\\_Eth\\_00164\)](#page-16-2)*

verService.c*[\(SRS\\_Eth\\_00164\)](#page-16-2)*

<span id="page-76-1"></span>**7.9.1.1 ACL update**

sumers.c*[\(SRS\\_Eth\\_00165\)](#page-16-3)*

the ACL check.c*[\(SRS\\_Eth\\_00164\)](#page-16-2)*

<span id="page-77-3"></span>**[SWS\_Sd\_00781]**{DRAFT} dIf function Sd\_AclUpdate is called with RequestType SD\_ ACL\_REMOVE\_PROVIDER and the SD has a ClientService with service ID equals SdServiceId and service Instance ID equals ServiceInstanceId and the IP address in RemoteAddrPtr equals the IP address in [SdClientServiceAllowedProvider](#page-166-1), SD shall remove this IP address from this ClientService ACL [SdClientServiceAl-](#page-166-1)

<span id="page-77-4"></span>**[SWS\_Sd\_00782]**{DRAFT} dIf function Sd\_AclUpdate is called with RequestType SD\_ ACL\_REMOVE\_CONSUMER and the SD has a ServerService with service ID equals SdServiceId and service Instance ID equals ServiceInstanceId, SD shall remove the IP address in RemoteAddrPtr from this ServerService ACL [SdServerServiceAl-](#page-165-2)

<span id="page-77-5"></span>**[SWS\_Sd\_00783]**{DRAFT} dIf function Sd\_AclUpdate is called with wrong parameters e.g. RequestType SD\_ACL\_REMOVE\_PROVIDER while this IP address is not equal to the IP address in this ClientService ACL [SdClientServiceAllowedProvider](#page-166-1) or there is no ClientService with this SdServiceId or this ServiceInstanceId, function shall

<span id="page-77-6"></span>**[SWS\_Sd\_00784]**{DRAFT} dSD shall save the updated ACL in the NVM block refer-

<span id="page-77-2"></span>**[SWS\_Sd\_00785]**{DRAFT} dSD shall check the provided IP address in the Endpoint option of this OfferService entry against this ClientService ACL [SdClientSer-](#page-166-1)

• If the IP address in the Endpoint option of this OfferService entry is not on this ClientService ACL [SdClientServiceAllowedProvider](#page-166-1), SD shall ignore the offer. If security event reporting is enabled ([SdEnableSecurityEventRe](#page-114-2)[porting](#page-114-2) = true), SD shall log a security event SEV\_SOME\_IP\_ACL\_CHECK\_

78 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

enced by this ACL SdAclCheckBlockDescriptorRef.c*[\(SRS\\_Eth\\_00165\)](#page-16-3)*

This chapter describes the ACL policy decision and Enforcement.

[lowedProvider](#page-166-1).c*[\(SRS\\_Eth\\_00165\)](#page-16-3)*

[lowedConsumers](#page-165-2).c*[\(SRS\\_Eth\\_00165\)](#page-16-3)*

return E\_NOT\_OK.c*[\(SRS\\_Eth\\_00165\)](#page-16-3)*

<span id="page-77-0"></span>**7.9.2 ACL Policy Check**

<span id="page-77-1"></span>**7.9.2.1 Client ACL**

On the ClientService side:

**7.9.2.1.1 Offer Service**

[viceAllowedProvider](#page-166-1).

FAILED\_OFFER.

When Client Service receives an OfferService:

• If the IP address in the Endpoint option of this OfferService entry is on this ClientService ACL [SdClientServiceAllowedProvider](#page-166-1), SD shall call function SoAd\_SetUniqueRemoteAddr with remote address equal to the Endpoint

<span id="page-78-1"></span>**[SWS\_Sd\_00786]**{DRAFT} dIf the ACL check passes, SD shall call the function SoAd\_ IsConnectionReady with the parameters SoConId and RemoteAddr to check if the connection is ready and if a security association is configured that a secured connection

<span id="page-78-2"></span>**[SWS\_Sd\_00787]**{DRAFT} dIf function SoAd\_IsConnectionReady return TCPIP\_E\_

<span id="page-78-3"></span>**[SWS\_Sd\_00788]**{DRAFT} dIf the ACL check passes and the connection is ready, SD shall enable the routing of the needed methods and events from this service by calling

<span id="page-78-4"></span>**[SWS\_Sd\_00789]**{DRAFT} dSD shall call the function SoAd\_IsConnectionReady with the parameters SoConId and RemoteAddr to check if the connection is ready and if a security association is configured that a secured connection is already established with

<span id="page-78-5"></span>**[SWS\_Sd\_00790]**{DRAFT} dIf function SoAd\_IsConnectionReady return TCPIP\_E\_

<span id="page-78-6"></span>**[SWS\_Sd\_00791]**{DRAFT} dIf the connection is ready, SD shall check if the remote IP address of this client and the IP address in this SubscribeEventgroup endpoint option are on this EventHandler's ServerService ACL [SdServerServiceAllowedCon-](#page-165-2)

• If the remote IP address of this client or the IP address in this SubscribeEventgroup endpoint option is not on this EventHandler's ServerService ACL [SdSer](#page-165-2)[verServiceAllowedConsumers](#page-165-2), SD shall ignore the subscription request. If security event reporting is enabled ([SdEnableSecurityEventReporting](#page-114-2) = true), SD shall log a security event SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_

79 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

the client, who has sent this SubscribeEventgroup request.c*[\(SRS\\_Eth\\_00162\)](#page-16-5)*

NOT\_OK, SD shall ignore the subscription request.c*[\(SRS\\_Eth\\_00162\)](#page-16-5)*

is already established before enabling the routing.c*[\(SRS\\_Eth\\_00161\)](#page-16-4)*

NOT\_OK, SD shall ignore the offer.c*[\(SRS\\_Eth\\_00161\)](#page-16-4)*

function SoAd\_EnableSpecificRouting.c*[\(SRS\\_Eth\\_00161\)](#page-16-4)*

See Figure 9.11: ACL Check Sequence for Service Offer.

When Server Service receives a SubscribeEventgroup request:

option of this OfferService entry.

c*[\(SRS\\_Eth\\_00161\)](#page-16-4)*

<span id="page-78-0"></span>**7.9.2.2 Server ACL**

[sumers](#page-165-2).

In the Server Service side:

**7.9.2.2.1 SubscribeEventgroup**

EVENT\_SUBSCRIPTION.

• If the remote IP address of this client and the IP address in this SubscribeEventgroup endpoint option are on this EventHandler's ServerService ACL [SdSer](#page-165-2)[verServiceAllowedConsumers](#page-165-2), SD shall call function SoAd\_EnableSpecifi-

cRouting to enable the routing of event updates AddClientToFanOut.

<span id="page-79-0"></span>**[SWS\_Sd\_00792]**{DRAFT} dMethod routing shall not be enabled in the initialization for

<span id="page-79-1"></span>**[SWS\_Sd\_00793]**{DRAFT} dIf function Sd\_AclPolicyCheck is called by SoAd module,

Note: In SoAd, if the routing of the received method call request is not enabled and the ACL check is enabled (SoAdRxSomeIpAclCheck equals TRUE) for the selected socket route, SoAd will call the function Sd\_AclPolicyCheck to trigger ACL policy check in the

<span id="page-79-2"></span>**[SWS\_Sd\_00794]**{DRAFT} dSD shall call the function SoAd\_IsConnectionReady with the parameters SoConId and RemoteAddr to check if the connection is ready and if a security association is configured that a secured connection is already established with

<span id="page-79-3"></span>**[SWS\_Sd\_00795]**{DRAFT} dIf function SoAd\_IsConnectionReady return TCPIP\_E\_ NOT\_OK, SD shall ignore the Method call request and function Sd\_AclPolicyCheck

<span id="page-79-4"></span>**[SWS\_Sd\_00796]**{DRAFT} dIf the connection is ready, SD shall check if the remote IP address of this client is on this Method's ServerService ACL [SdServerServiceAl-](#page-165-2)

• If the remote IP address of this client is not on this Method's ServerService ACL [SdServerServiceAllowedConsumers](#page-165-2), SD shall ignore the Method call request and function Sd\_AclPolicyCheck shall return E\_NOT\_OK.. If security event reporting is enabled ([SdEnableSecurityEventReporting](#page-114-2) = true), SD shall log a security event SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_METHOD\_

• If the remote IP address of this client is on this Method's ServerService ACL [SdServerServiceAllowedConsumers](#page-165-2), SD shall call function SoAd\_Enable-SpecificRouting to enable the Method routing and function Sd\_AclPolicyCheck

80 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

See Figure 9.12: ACL Check Sequence for SubscribeEventgroup.

the ServerServices, which have ACL check enabled.c*[\(SRS\\_Eth\\_00163\)](#page-16-6)*

the client, who has sent this Method call request.c*[\(SRS\\_Eth\\_00163\)](#page-16-6)*

SD shall trigger ACL policy check for this ServerService.c*[\(SRS\\_Eth\\_00163\)](#page-16-6)*

When Server Service receive a Method call request:

shall return E\_NOT\_OK.c*[\(SRS\\_Eth\\_00163\)](#page-16-6)*

c*[\(SRS\\_Eth\\_00162\)](#page-16-5)*

SD module.

[lowedConsumers](#page-165-2).

REQUEST.

c*[\(SRS\\_Eth\\_00163\)](#page-16-6)*

shall return E\_OK.

**7.9.2.2.2 Method Request**

See Figure 9.13: ACL Check Sequence for Method Call Request.

AUTOSAR\_SWS\_BSWGeneral [\[2\]](#page-12-4).c*[\(SRS\\_Eth\\_00166\)](#page-16-7)*

available and report SEV\_DUPLICATE\_OFFER.c*()*

<span id="page-80-3"></span>**[SWS\_Sd\_00797]**{DRAFT} dIf security event reporting has been enabled for the SD module ([SdEnableSecurityEventReporting](#page-114-2) = true) the respective security events shall be reported to the IdsM via the interfaces defined in

<span id="page-80-4"></span>**[SWS\_Sd\_00798]** dA SdClientService shall only connect to one offered service instance of the same service at the same time. When a client is already connected to a service instance it shall ignore all Offer Service entries for the same service instance with different endpoint as long as the already connected service instance is considered

Note: Service not considered available with e.g. StopOffer received, TTL expired or

Note: To ensure that this scenario cannot be exploited, SOME/IP-ACL can be used.

*Name Description ID* SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_OFFER ACL check for a service offer failed 84

**Note:** Context data (Remote IP address of communication partner, Service ID) should

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[2,](#page-12-4) SWS BSW General] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types

Based on this foundation, the following section specifies particular errors arranged in

81 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SEV\_DUPLICATE\_OFFER SD rejected Offer for a ServiceInstance which is already

ACL check for a subscribe event group request failed 85

ACL check for a method request failed 86

offered by a different endpoint and TTL still valid.

<span id="page-80-2"></span>**[SWS\_Sd\_00114] Security events for Service Discovery (Sd)** d

<span id="page-80-0"></span>**7.10 Security Events**

reboot detected.

SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_

SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_

be saved to those security events.

<span id="page-80-1"></span>**7.11 Error Classification**

which may occur in BSW modules.

the respective subsections below.

EVENT\_SUBSCRIPTION

METHOD\_REQUEST

c*[\(RS\\_Ids\\_00810\)](#page-16-8)*

AUTOSAR CP R23-11

88

<span id="page-81-0"></span>**7.11.1 Development Errors**

c*()*

c*()*

is enabled.c*()*

Detect is set (see chapter 10).c*()*

<span id="page-81-1"></span>**7.11.2 Runtime Errors**

<span id="page-81-2"></span>**7.11.3 Transient Faults**

There are no transient faults.

<span id="page-81-3"></span>**7.11.4 Production Errors**

There are no Production Errors.

<span id="page-81-4"></span>**[SWS\_Sd\_00107] Definiton of development errors in module Sd** d

Note: The detection of production code errors cannot be switched off.

<span id="page-81-5"></span>**[SWS\_Sd\_00742] Definiton of runtime errors in module Sd** d

Retry was not successful SD\_E\_COUNT\_OF\_RETRY\_SUBSCRIPTION\_

or deactivate the detection of all development errors.c*()*

*Type of error Related error code Error value* SD has not been initialized SD\_E\_UNINIT 0x01 Null pointer has been passed as an argument SD\_E\_PARAM\_POINTER 0x02 Invalid mode request SD\_E\_INV\_MODE 0x03 Invalid Id SD\_E\_INV\_ID 0x04 Initialization failed SD\_E\_INIT\_FAILED 0x05

**[SWS\_Sd\_00108]** dThe detection of development errors shall be configurable (ON / OFF) at pre-compile time. The switch SdDevErrorDetect (see chapter 9) shall activate

**[SWS\_Sd\_00109]** dIf the SdDevErrorDetect switch is enabled API parameter checking

**[SWS\_Sd\_00110]** dDetected development errors shall be reported to the Det\_Report Error service of the Default Error Tracer (DET) if the pre-processor switch SdDevError

*Type of error Related error code Error value*

EXCEEDED

82 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

AUTOSAR CP R23-11

0x06

has to be opened but no Wildcard Socket Connection is available.

<span id="page-82-0"></span>**7.11.5 Extended Production Errors**

Error Name: SD\_E\_OUT\_OF\_RES Short Description: SD out of resources

Long Description: SD Instance does not have SoAd socket resources left to add client to Fan-Out.

Secondary Parameters: Local IP-Address and Port Number of Socket Connection Group that has not enough Wildcard Socket Connections left

Long Description: The Service Discovery module received an inconsistent SOME/IP-SD message.

• Inconsistent length field of option

83 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

• Illegal values of fields (e.g. IP Addresses and Ports).

FAIL Every time when a Socket connection

• Inconsistent combination of SOME/IP length, entries length, and options length

FAIL Every time a malformed SOME/IP-SD

occurred.

PASS After first startup until first error

message has been received

occurred.

PASS After first startup until first error

<span id="page-82-1"></span>**7.11.5.1 SD\_E\_OUT\_OF\_RES**

Recommended DTC: N/A

Time Required: N/A Monitor Frequency Continuous MIL illumination: N/A

<span id="page-82-2"></span>**7.11.5.2 SD\_E\_MALFORMED\_MSG**

Recommended DTC: N/A

Time Required: N/A Monitor Frequency Continuous MIL illumination: N/A

Detection Criteria:

Error Name: SD\_E\_MALFORMED\_MSG

Short Description: SD received malformed SOME/IP-SD message

Secondary Parameters: IP Address of Sender (Source IP Address)

This includes:

Detection Criteria:

<span id="page-83-0"></span>**7.11.5.3 SD\_E\_SUBSCR\_NACK\_RECV**

Recommended DTC: N/A

Time Required: N/A Monitor Frequency Continuous MIL illumination: N/A

Error Name: SD\_E\_SUBSCR\_NACK\_RECV

Short Description: SD received SubscribeEventgroupNack entry

Secondary Parameters: IP Address of Sender (Source IP Address)

is not expected.

Long Description: The Service Discovery module received a SubscribeEventgroupNack entry, which

84 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

PASS After first startup until first error

occurred.

Detection Criteria: FAIL Every time a NACK is received.

<span id="page-84-0"></span>**8 API specification**

<span id="page-84-5"></span>**[SWS\_Sd\_00117] Definition of imported datatypes of module Sd** d

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Rte\_Dem\_Type.h Dem\_EventStatusType SoAd.h SoAd\_RoutingGroupIdType SoAd.h SoAd\_SoConIdType

SoAd.h SoAd\_SoConModeType

TcpIp.h TcpIp\_IpAddrAssignmentType TcpIp.h TcpIp\_IpAddrStateType

*Comment* The content of the configuration data structure is implementation

specific.

85 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Std\_Types.h Std\_VersionInfoType TcpIp.h TcpIp\_DomainType

TcpIp.h TcpIp\_SockAddrType

*Module Header File Imported Type*

Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-84-6"></span>**[SWS\_Sd\_00690] Definition of datatype Sd\_ConfigType** d

<span id="page-84-4"></span>implementation specific *Type* –

*Description* Configuration data structure of Sd module.

<span id="page-84-1"></span>**8.1 Imported types**

<span id="page-84-2"></span>**8.2 Type definitions**

*Name* Sd\_ConfigType *Kind* Structure

<span id="page-84-3"></span>**8.2.1 Sd\_ConfigType**

*Available via* Sd.h

ComStack\_Types

SoAd

TcpIp

c*()*

*Elements*

c*()*

<span id="page-85-0"></span>**8.2.2 Sd\_ServerServiceSetStateType**

*Name* Sd\_ServerServiceSetStateType

DOWN

<span id="page-85-1"></span>**8.2.3 Sd\_ClientServiceSetStateType**

*Name* Sd\_ClientServiceSetStateType

RELEASED

REQUESTED

ServiceSetState.

<span id="page-85-2"></span>**8.2.4 Sd\_ConsumedEventGroupSetStateType**

*Name* Sd\_ConsumedEventGroupSetStateType

SD\_CONSUMED\_ EVENTGROUP\_ RELEASED

SD\_CONSUMED\_ EVENTGROUP\_ REQUESTED

*Range* 0x00 –

*Kind* Enumeration

*Available via* Sd.h

*Kind* Enumeration

*Available via* Sd.h

AVAILABLE

ServiceSetState.

SD\_SERVER\_SERVICE\_

SD\_SERVER\_SERVICE\_

SD\_CLIENT\_SERVICE\_

SD\_CLIENT\_SERVICE\_

*Range* 0x00 –

*Range* 0x00 –

*Kind* Enumeration

*Available via* Sd.h

c*()*

c*()*

d

c*()*

<span id="page-85-6"></span>**[SWS\_Sd\_00118] Definition of datatype Sd\_ServerServiceSetStateType** d

<span id="page-85-3"></span>0x01 –

<span id="page-85-4"></span>0x01 –

*Description* This type defines the Client states that are reported to the BswM using the expected API Sd\_Client

<span id="page-85-8"></span>**[SWS\_Sd\_00550] Definition of datatype Sd\_ConsumedEventGroupSetStateType**

*Description* This type defines the subscription policy by consumed EventGroup for the Client Service.

86 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-85-5"></span>0x01 –

*Description* This type defines the Server states that are reported to the SD using the expected API Sd\_Server

<span id="page-85-7"></span>**[SWS\_Sd\_00405] Definition of datatype Sd\_ClientServiceSetStateType** d

<span id="page-86-0"></span>**8.2.5 Sd\_ClientServiceCurrentStateType**

*Name* Sd\_ClientServiceCurrentStateType

DOWN

AVAILABLE

SD\_CLIENT\_SERVICE\_

SD\_CLIENT\_SERVICE\_

<span id="page-86-1"></span>**8.2.6 Sd\_ConsumedEventGroupCurrentStateType**

*Name* Sd\_ConsumedEventGroupCurrentStateType

SD\_CONSUMED\_ EVENTGROUP\_DOWN *Range* 0x00 –

> SD\_CONSUMED\_ EVENTGROUP\_ AVAILABLE

<span id="page-86-2"></span>**8.2.7 Sd\_EventHandlerCurrentStateType**

*Name* Sd\_EventHandlerCurrentStateType

RELEASED

REQUESTED

SD\_EVENT\_HANDLER\_

SD\_EVENT\_HANDLER\_

*Range* 0x00 –

*Range* 0x00 –

*Kind* Enumeration

*Kind* Enumeration

*Available via* Sd.h

*Kind* Enumeration

*Available via* Sd.h

*Available via* Sd.h

c*()*

**Type** d

c*()*

c*()*

<span id="page-86-3"></span>**[SWS\_Sd\_00551] Definition of datatype Sd\_ClientServiceCurrentStateType** d

*Description* This type defines the modes to indicate the current mode request of a Client Service.

<span id="page-86-4"></span>**[SWS\_Sd\_00552] Definition of datatype Sd\_ConsumedEventGroupCurrentState**

*Description* This type defines the subscription policy by consumed EventGroup for the Client Service.

<span id="page-86-5"></span>**[SWS\_Sd\_00553] Definition of datatype Sd\_EventHandlerCurrentStateType** d

*Description* This type defines the subscription policy by EventHandler for the Server Service.

0x01 –

0x01 –

87 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

0x01 –

<span id="page-87-0"></span>**8.2.8 Sd\_ConfigOptionStringType**

<span id="page-87-6"></span>*Name* Sd\_ConfigOptionStringType

*Kind* Const Pointer *Type* const uint8\*

<span id="page-87-1"></span>**8.2.9 Sd\_ServiceGroupIdType**

<span id="page-87-4"></span>*Name* Sd\_ServiceGroupIdType

<span id="page-87-2"></span>**8.2.10 Sd\_ServiceAclUpdateType**

*Name* Sd\_AclUpdateType (draft)

SD\_ACL\_ADD\_ CONSUMER

SD\_ACL\_REMOVE\_ PROVIDER

SD\_ACL\_REMOVE\_ CONSUMER

*Description* This type defines the required ACL update action. **Tags:** atp.Status=draft

*Kind* Enumeration

*Available via* Sd.h

c*[\(SRS\\_Eth\\_00165\)](#page-16-3)*

*Available via* Sd.h

*Kind* Type *Derived from* uint16

*Available via* Sd.h

c*()*

c*()*

*Range*

<span id="page-87-7"></span>**[SWS\_Sd\_91002] Definition of datatype Sd\_ConfigOptionStringType** d

<span id="page-87-8"></span>**[SWS\_Sd\_91008] Definition of datatype Sd\_ServiceGroupIdType** d

*Description* The AUTOSAR ServiceDiscovery module's SdServiceGroup object identifier.

<span id="page-87-3"></span>**[SWS\_Sd\_91009]**{DRAFT} **Definition of datatype Sd\_AclUpdateType** d

88 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SD\_ACL\_ADD\_PROVIDER 0x00 Add this IP address to providers ACL sdClient

ServiceAllowedProviders

ServerServiceAllowedConsumers

sdServerServiceAllowedConsumers

<span id="page-87-5"></span>0x01 Add this IP address to consumers ACL sd

0x02 Remove this IP address from providers ACL sdClientServiceAllowedProviders

0x03 Remove this IP address from consumers ACL

*Range* 0..65535 – Zero-based integer number

*Description* Type for a zero-terminated string of configuration options.

<span id="page-88-0"></span>**8.3 Function definitions**

*Service Name* Sd\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Sd.h

<span id="page-88-2"></span>**8.3.2 Sd\_GetVersionInfo**

*Service ID [hex]* 0x02

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Sd\_GetVersionInfo

*Syntax* void Sd\_GetVersionInfo (

)

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Sd\_Init (

)

*Description* Initializes the Service Discovery.

<span id="page-88-1"></span>**8.3.1 Sd\_Init**

This is a list of functions provided for upper layer modules.

<span id="page-88-3"></span>**[SWS\_Sd\_00119] Definition of API function Sd\_Init** d

[const Sd\\_ConfigType\\*](#page-84-4) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to a selected configuration structure.

vice Instances according to SWS\_SD\_00020 and SWS\_SD\_00021.c*()*

address to enable subsequent API calls to access the configuration data.c*()*

tialization for other API functions to check for proper module initialization.c*()*

<span id="page-88-4"></span>**[SWS\_Sd\_00124] Definition of API function Sd\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

**[SWS\_Sd\_00120]** dThe Sd\_Init function shall initialize the state machines for all Ser-

**[SWS\_Sd\_00121]** dThe Sd\_Init function shall internally store the configuration data

**[SWS\_Sd\_00122]** dThe Sd\_Init function shall remember internally the successful ini-

5

89 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

4 *Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Sd\_00125]** dThe Sd\_GetVersionInfo function shall return the version informa-

**[SWS\_Sd\_00126]** dConfiguration of Sd\_GetVersionInfo: This function shall be pre compile time configurable On/Off by the configuration parameter: SdVersionInfoApic

**[SWS\_Sd\_00497]** dIf development error detection for the Service Discovery module is enabled, then the function Sd\_GetVersionInfo shall check whether the parameter VersioninfoPtr is a NULL pointer (NULL\_PTR). If VersioninfoPtr is a NULL pointer, then the function Sd\_GetVersionInfo shall raise the development error SD\_E\_PARAM\_

<span id="page-89-1"></span>**[SWS\_Sd\_00496] Definition of API function Sd\_ServerServiceSetState** d

uint16 SdServerServiceHandleId,

*Parameters (in)* SdServerServiceHandleId ID to identify the Server Service Instance.

*Description* This API function is used by the BswM to set the Server Service Instance state.

90 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[Sd\\_ServerServiceSetStateType](#page-85-3) ServerServiceState

ServerServiceState The state the Server Service Instance shall be set to.

E\_NOT\_OK: State not accepted

*Return value* None

*Available via* Sd.h

POINTER and return.c*()*

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* Sd.h

c*()*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

- Vendor specific version numbersc*()*

<span id="page-89-0"></span>**8.3.3 Sd\_ServerServiceSetState**

*Service Name* Sd\_ServerServiceSetState

)

*Syntax* Std\_ReturnType Sd\_ServerServiceSetState (

*Return value* Std\_ReturnType E\_OK: State accepted

c*()*

*()*

- Module Id

- Vendor Id

*Description* Returns the version information of this module.

tion of this module. The version information includes:

**[SWS\_Sd\_00407]** dIf development error detection is enabled and the Service Discovery module has not been initialized using Sd\_Init(), the Sd\_ServerServiceSetState function shall raise the development error code SD\_E\_UNINIT and the Sd\_ServerSer-

**[SWS\_Sd\_00408]** dIf the parameter ServerServiceState has an undefined value, the Service Discovery module shall not store the requested mode and return E\_NOT\_OK.

In case development error detection is enabled, the Service Discovery module shall

**[SWS\_Sd\_00607]** dIf the parameter SdServerServiceHandleId has an invalid value, the Service Discovery Module shall not store the requested mode and return E\_NOT\_ OK. In case development error detection is enabled, the Service Discovery module

[Sd\\_ClientServiceSetStateType](#page-85-4) ClientServiceState

ClientServiceState The state the Client Service Instance shall be set to.

E\_NOT\_OK: State not accepted

additionally raise the development error code SD\_E\_INV\_MODE.c*()*

shall additionally raise the development error code SD\_E\_INV\_ID.c*()*

*Syntax* Std\_ReturnType Sd\_ClientServiceSetState (

*Return value* Std\_ReturnType E\_OK: State accepted

<span id="page-90-1"></span>**[SWS\_Sd\_00409] Definition of API function Sd\_ClientServiceSetState** d

uint16 ClientServiceHandleId,

*Parameters (in)* ClientServiceHandleId ID to identify the Client Service Instance.

*Description* This API function is used by the BswM to set the Client Service Instance state.

**[SWS\_Sd\_00410]** dIf development error detection is enabled and the Service Discovery module has not been initialized using Sd\_Init(), the Sd\_ClientServiceSetState function shall raise the development error code SD\_E\_UNINIT and the Sd\_ClientService

**[SWS\_Sd\_00411]** dIf the parameter ClientServiceState has an undefined value, the Service Discovery module shall not store the requested mode and return E\_NOT\_OK.

In case development error detection is enabled, the Service Discovery module shall

91 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

additionally raise the development error code SD\_E\_INV\_MODE.c*()*

viceSetState function shall return E\_NOT\_OK.c*()*

<span id="page-90-0"></span>**8.3.4 Sd\_ClientServiceSetState**

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* Sd.h

c*()*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service Name* Sd\_ClientServiceSetState

)

SetState function shall return E\_NOT\_OK.c*()*

**[SWS\_Sd\_00608]** dIf the parameter ClientServiceHandleId has an invalid value, the Service Discovery module shall not store the requested mode and return E\_NOT\_OK. In case development error detection is enabled, the Service Discovery module shall

<span id="page-91-2"></span>**[SWS\_Sd\_00560] Definition of API function Sd\_ConsumedEventGroupSetState** d

[Sd\\_ConsumedEventGroupSetStateType](#page-85-5) ConsumedEventGroupState

The state the EventGroup shall be set to.

E\_NOT\_OK: State not accepted

<span id="page-91-1"></span>uint16 SdConsumedEventGroupHandleId,

*Description* This API function is used by the BswM to set the requested state of the EventGroupStatus.

**[SWS\_Sd\_00469]** dIf development error detection is enabled and the Service Discovery module has not been initialized using Sd\_Init(), the Sd\_ConsumedEventGroupSet State function shall raise the development error code SD\_E\_UNINIT and the Sd\_Con-

**[SWS\_Sd\_00470]** dIf ConsumedEventGroupSetState has an undefined value, the Service Discovery module shall not store the requested mode and return E\_NOT\_OK.

In case development error detection is enabled, the Service Discovery module shall

**[SWS\_Sd\_00609]** dIf the parameter SdConsumedEventGroupHandleId has an invalid value, the Service Discovery module shall not store the requested mode and return E\_NOT\_OK. In case development error detection is enabled, the Service Discovery

92 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

module shall additionally raise the development error code SD\_E\_INV\_ID.c*()*

additionally raise the development error code SD\_E\_INV\_ID.c*()*

*Syntax* Std\_ReturnType Sd\_ConsumedEventGroupSetState (

SdConsumedEventGroup

ConsumedEventGroup

*Return value* Std\_ReturnType E\_OK: State accepted

sumedEventGroupSetState function shall return E\_NOT\_OK.c*()*

additionally raise the development error code SD\_E\_INV\_MODE.c*()*

*Parameters (in)* ID to identify the Consumed Eventgroup

<span id="page-91-0"></span>**8.3.5 Sd\_ConsumedEventGroupSetState**

*Service Name* Sd\_ConsumedEventGroupSetState

)

HandleId

State

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* Sd.h

c*()*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-92-0"></span>**8.3.6 Sd\_LocalIpAddrAssignmentChg**

*Service Name* Sd\_LocalIpAddrAssignmentChg

)

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Sd.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Syntax* void Sd\_LocalIpAddrAssignmentChg (

SoAd\_SoConIdType SoConId, TcpIp\_IpAddrStateType State

*Reentrancy* Reentrant for different SoConIds. Non Reentrant for the same SoConId.

IpAddrAssignmentChg function shall return without further action.c*()*

additionally raise the development error code SD\_E\_INV\_MODE.c*()*

<span id="page-92-3"></span>**[SWS\_Sd\_91003] Definition of callback function Sd\_SoConModeChg** d

SoAd\_SoConIdType SoConId, SoAd\_SoConModeType Mode

ery module shall not store the requested mode and return.

development error code SD\_E\_INV\_ID.c*()*

<span id="page-92-1"></span>**8.3.7 Sd\_SoConModeChg**

*Service Name* Sd\_SoConModeChg

*Syntax* void Sd\_SoConModeChg (

)

<span id="page-92-2"></span>**[SWS\_Sd\_00412] Definition of API function Sd\_LocalIpAddrAssignmentChg** d

State state of IP address assignment.

**[SWS\_Sd\_00471]** dIf development error detection is enabled and the Service Discovery module has not been initialized using Sd\_Init(), the Sd\_LocalIpAddrAssignment Chg function shall raise the development error code SD\_E\_UNINIT and the Sd\_Local

**[SWS\_Sd\_00472]** dIf the parameter State has an undefined value, the Service Discov-

In case development error detection is enabled, the Service Discovery module shall

**[SWS\_Sd\_00610]** dIf the parameter SoConId has an invalid value, the Service Discovery module shall not store the requested mode and return. In case development error detection is enabled, the Service Discovery module shall additionally raise the

5

93 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

*Description* This function gets called by the SoAd if an IP address assignment related to a socket

SoConId socket connection index specifying the socket connection where the IP address assigment has changed.

connection changes (i.e. new address assigned or assigned address becomes invalid).

4

*Description* Notification about a SoAd socket connection state change, e.g. socket connection gets online

mode change.

SoConId socket connection index specifying the socket connection with the

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

Mode new mode

<span id="page-93-2"></span>**[SWS\_Sd\_91006] Definition of API function Sd\_ServiceGroupStart** d

*Parameters (in)* ServiceGroupId Id of SdServiceGroup to be started

<span id="page-93-3"></span>**[SWS\_Sd\_91007] Definition of API function Sd\_ServiceGroupStop** d

[Sd\\_ServiceGroupIdType](#page-87-4) ServiceGroupId

5

94 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[Sd\\_ServiceGroupIdType](#page-87-4) ServiceGroupId

*Reentrancy* Reentrant for different SdServiceGroupS. Non reentrant for the same SdServiceGroup.

*Description* Starts a preconfigured SdServiceGroup. For example, OfferService entries will be sent out after

the call of Sd\_ServiceGroupStart() for all ServerServives of a SdServiceGroup, which are not

*Service ID [hex]* 0x43

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Sd.h

*Service ID [hex]* 0x44

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Sd.h

*Service ID [hex]* 0x45

<span id="page-93-1"></span>**8.3.9 Sd\_ServiceGroupStop**

*Service Name* Sd\_ServiceGroupStop

*Syntax* void Sd\_ServiceGroupStop (

)

*Sync/Async* Synchronous

<span id="page-93-0"></span>**8.3.8 Sd\_ServiceGroupStart**

*Service Name* Sd\_ServiceGroupStart

*Syntax* void Sd\_ServiceGroupStart (

requested yet.

)

*Parameters (in)*

c*()*

c*()*

*Sync/Async* Synchronous

4

*Description* Stops a preconfigured SdServiceGroup. For example, StopOfferService entries will be sent out

after the call of Sd\_ServiceGroupStop() for all ServerServices of a SdServiceGroup, which are

RemoteAddrPtr The IP address to be added to or removed from this service ACL.

RequestType The type of the update request (add or remove from providers or

E\_NOT\_OK: ACL update failed

consumers ACL).

depending on Client or Server service by adding or removing this IP address.

*Description* Update Service ACL SdClientServiceAllowedProviders or SdServerServiceAllowedConsumers

95 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

*Reentrancy* Reentrant for different SdServiceGroupS. Non reentrant for the same SdServiceGroup.

*Parameters (in)* ServiceGroupId Id of SdServiceGroup to be stopped

not requested by another SdServiceGroup.

<span id="page-94-1"></span>**[SWS\_Sd\_91010]**{DRAFT} **Definition of API function Sd\_AclUpdate** d

[Sd\\_AclUpdateType](#page-87-5) RequestType

*Reentrancy* Reentrant for different ServiceIds. Non reentrant for the same ServiceId. SdServiceId The service ID.

ServiceInstanceId The service instance ID.

const TcpIp\_SockAddrType\* RemoteAddrPtr,

uint16 SdServiceId, uint16 ServiceInstanceId,

*Return value* Std\_ReturnType E\_OK: ACL has been updated.

**Tags:** atp.Status=draft

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Sd.h

<span id="page-94-0"></span>**8.3.10 Sd\_AclUpdate**

*Service ID [hex]* 0x46

*Parameters (inout)* None *Parameters (out)* None

*Available via* Sd.h

c*[\(SRS\\_Eth\\_00165\)](#page-16-3)*

*Parameters (in)*

*Sync/Async* Synchronous

*Service Name* Sd\_AclUpdate (draft)

*Syntax* Std\_ReturnType Sd\_AclUpdate (

)

c*()*

<span id="page-95-0"></span>**8.3.11 Sd\_AclPolicyCheck**

*Service ID [hex]* 0x47

*Parameters (inout)* None *Parameters (out)* None

*Available via* Sd.h

<span id="page-95-2"></span>**8.4.1 Sd\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

<span id="page-95-1"></span>**8.4 Callback notifications**

*Service Name* Sd\_RxIndication

*Syntax* void Sd\_RxIndication (

)

c*[\(SRS\\_Eth\\_00163\)](#page-16-6)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Sd\_AclPolicyCheck (draft)

)

*Syntax* Std\_ReturnType Sd\_AclPolicyCheck (

uint32 PduHeaderID, SoAd\_SoConIdType SoConId

*Return value* Std\_ReturnType E\_OK: ACL check passed

**Tags:** atp.Status=draft

This is a list of functions provided for other modules.

the received Method call request

<span id="page-95-4"></span>**[SWS\_Sd\_00129] Definition of callback function Sd\_RxIndication** d

const PduInfoType\* PduInfoPtr

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

*Parameters (in)* PduHeaderID a combination of service ID and method ID

SoConId socket connection index specifying the socket connection on which the PDUs has been received

E\_NOT\_OK: ACL check failed

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

5

96 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

to a buffer (SduDataPtr) containing the PDU, and the MetaData

*Description* Callback function, which will be provided to SoAd to be able to trigger the ACL policy check on

<span id="page-95-3"></span>**[SWS\_Sd\_91011]**{DRAFT} **Definition of API function Sd\_AclPolicyCheck** d

4

**[SWS\_Sd\_00473]** dIf development error detection is enabled and the Service Discovery module has not been initialized using Sd\_Init(), the Sd\_RxIndication function shall raise the development error code SD\_E\_UNINIT and the Sd\_RxIndication func-

**[SWS\_Sd\_00474]** dIf RxPduId has an undefined value, the Service Discovery module

In case development error detection is enabled, the Service Discovery module shall

**[SWS\_Sd\_00475]** dIf development error detection is enabled: The function shall check parameter PduInfoPtr for being a null pointer. In this case, the function shall raise the development error SD\_E\_PARAM\_POINTER and return without further action.c*()*

The following functions are called directly by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non-

**[SWS\_Sd\_00131]** dThe Sd\_MainFunction shall update all counters, timers, states and

97 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-96-2"></span>**[SWS\_Sd\_00130] Definition of scheduled function Sd\_MainFunction** d

*Description* Indication of a received PDU from a lower layer communication interface module.

*Return value* None

*Available via* Sd.h

tion shall return without further action.c*()*

<span id="page-96-0"></span>**8.5 Scheduled functions**

<span id="page-96-1"></span>**8.5.1 Sd\_MainFunction**

*Service ID [hex]* 0x06 *Description* –

*Available via* SchM\_Sd.h

*Service Name* Sd\_MainFunction

*Syntax* void Sd\_MainFunction (

void )

phases and prozess the Rx and Tx data path.c*()*

reentrant.

c*()*

shall discard the message and return without further action.

additionally raise the development error code SD\_E\_INV\_ID.c*()*

c*()*

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

related to the RoutingGroup specified by parameter id only on the socket connection identified by SoCon

related to the RoutingGroup specified by parameter id only on the socket connection identified by SoCon

actually used for the SoAd socket connection specified by SoConId, the netmask and default

controller used by the SoAd socket connection

actually used for the SoAd socket connection

by the parameter id on the socket connection specified by SoConId after requesting the data from

and port) of the specified socket connection shall be released, i.e. set back to the configured remote

and port) of the specified socket connection shall be

<span id="page-97-0"></span>**8.6 Expected interfaces**

<span id="page-97-1"></span>**8.6.1 Mandatory Interfaces**

the module.

c*()*

In this chapter, all interfaces required from other modules are listed.

<span id="page-97-2"></span>**[SWS\_Sd\_00133] Definition of mandatory interfaces in module Sd** d

*API Function Header File Description*

This chapter defines all interfaces, which are required to fulfill the core functionality of

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

SoAd\_DisableSpecificRouting SoAd.h Disables routing of a group of PDUs in the SoAd

SoAd\_EnableSpecificRouting SoAd.h Enables routing of a group of PDUs in the SoAd

SoAd\_GetLocalAddr SoAd.h Retrieves the local address (IP address and port)

SoAd\_GetPhysAddr SoAd.h Retrieves the physical source address of the EthIf

SoAd\_GetRemoteAddr SoAd.h Retrieves the remote address (IP address and port)

SoAd\_IfSpecificRoutingGroupTransmit SoAd.h Triggers the transmission of all If-TxPDUs identified

SoAd\_ReleaseRemoteAddr SoAd.h By this API service the remote address (IP address

SoAd\_SetRemoteAddr SoAd.h By this API service the remote address (IP address

98 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SoAd\_GetSoConMode SoAd.h Returns current state of the socket connection

SoAd\_IfTransmit SoAd.h Requests transmission of a PDU.

Id.

Id.

router

specified by SoConId.

specified by SoConId

specified by SoConId.

the related upper layer.

address setting.

set.

current state of the Client Service (available/down).

current status of the Consumed Eventgroup

current status of the EventHandler (requested/

related to the RoutingGroup specified by parameter id. Routing of PDUs can be either forwarding of PDUs from the upper layer to a TCP or UDP socket of the TCP/IP stack specified by a PduRoute or the other way around specified by a SocketRoute.

related to the RoutingGroup specified by parameter id. Routing of PDUs can be either forwarding of PDUs from the upper layer to a TCP or UDP socket of the TCP/IP stack specified by a PduRoute or the other way around specified by a SocketRoute.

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

specified TxPduId.

by SoConId.

is released.

the related upper layer.

This chapter defines all interfaces, which are required to fulfill an optional functionality

BswM\_Sd\_ClientServiceCurrentState BswM\_Sd.h Function called by Service Discovery to indicate

BswM\_Sd\_EventHandlerCurrentState BswM\_Sd.h Function called by Service Discovery to indicate

SoAd\_CloseSoCon SoAd.h This service closes the socket connection specified

SoAd\_DisableRouting SoAd.h Disables routing of a group of PDUs in the SoAd

SoAd\_EnableRouting SoAd.h Enables routing of a group of PDUs in the SoAd

SoAd\_GetSoConId SoAd.h Returns socket connection index related to the

SoAd\_IfRoutingGroupTransmit SoAd.h Triggers the transmission of all If-TxPDUs identified

SoAd\_OpenSoCon SoAd.h This service opens the socket connection specified

SoAd\_ReleaseIpAddrAssignment SoAd.h By this API service the local IP address assignment

SoAd\_RequestIpAddrAssignment SoAd.h By this API service the local IP address assignment

99 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SoAd\_SetUniqueRemoteAddr SoAd.h This API service shall either return the socket

Det\_ReportError Det.h Service to report development errors.

<span id="page-98-1"></span>**[SWS\_Sd\_00134] Definition of optional interfaces in module Sd** d

*API Function Header File Description*

<span id="page-98-0"></span>**8.6.2 Optional Interfaces**

BswM\_Sd\_ConsumedEventGroup

of the module.

CurrentState

c*()*

<span id="page-99-0"></span>**8.6.3 Configurable Interfaces**

**out>** d

<span id="page-99-1"></span>**8.6.3.1 Sd\_CapabilityRecordMatchCallout**

*Service Name* <SdCapabilityRecordMatchCallout>

)

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* Sd\_Externals.h

Name configuration element.

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* boolean <SdCapabilityRecordMatchCallout> ( PduIdType pduID, uint8 type, uint16 serviceID, uint16 instanceID, uint8 majorVersion, uint32 minorVersion,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

receivedConfigOptionPtr

configuredConfigOption

Array

PtrArray

<span id="page-99-2"></span>**[SWS\_Sd\_91001] Definition of callout function <SdCapabilityRecordMatchCall-**

[const Sd\\_ConfigOptionStringType\\*](#page-87-6) receivedConfigOptionPtrArray, [const Sd\\_ConfigOptionStringType\\*](#page-87-6) configuredConfigOptionPtrArray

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

c*()* This callout must be configured in the SdCapabilityRecordMatchCallout container. The name of the callout functions is given by the SdCapabilityRecordMatchCallout

100 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Record or SdClientCapabilityRecord).

configured ones.

<span id="page-100-0"></span>**9 Sequence diagrams**

<span id="page-100-1"></span>**9.1 CLIENT / SERVER: Sd\_RxIndication**

**Figure 9.1: Sequence CLIENT / SERVER: Sd\_RxIndication**

101 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

«module» SoAd

<span id="page-101-0"></span>**9.2 SERVER: Response Behavior**

«module» Sd

alt over received entries [entry==FindService]

[entry==SubscribeEventgroup]

[entry==StopSubscribeEventgroup]

opt if client is subscribed

[else]

opt if entry is in Main Phase and entry is available

buildOfferServiceEntry()

addToSendQueue(dest, entry, options,

addToSendQueue(dest, entry, options, sendTime="now"+delay)

SdServerTimerRequestResponseMaxDelay)

disassembleIncomingMessage(): entries, options

determineRequestResponseDelay(SdServerTimerRequestResponseMinDelay,

sendTime="now")

addClientToFanOut()

buildSubscribeAckEntry()

removeClientFromFanOut()

**Figure 9.2: Sequence SERVER: Response Behavior**

102 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

opt if eventgroup entry is available

-- 

 - - --

 

 


 -

 

«module» SoAd

<span id="page-102-0"></span>**9.3 CLIENT: Response Behavior**

opt Service contains TCP and SoCon not set up yet

updateState()

opt Service contains UDP and SoCon not set up yet

loop over all active Eventgroups of this service instance

buildSubscribeEventgroupEntry()

SdServerTimerRequestResponseMaxDelay)

DisableRoutingForServiceAndEventgroups

updateStateOfServiceAndRelatedEventgroups()

SoAd\_RequestIpAddrAssignment(SoConId)

SoAd\_EnableSpecificRouting(SdConsumedEventGroupMulticastActivationRef, SoConId)

**Figure 9.3: Sequence CLIENT: Response Behavior**

103 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

determineRequestResponseDelay(SdServerTimerRequestResponseMinDelay,

SoAd\_SetUniqueRemoteAddr(SdClientServiceTcpRef, IpAddrPtr, TcpSoConId)

disassembleIncomingMessage(entries, options)

SoAd\_OpenSoCon(SdClientServiceTcpRef)

SoAd\_EnableSpecificRouting(SdClientServiceActivationRef, TcpSoConId)

SoAd\_SetUniqueRemoteAddr(SdClientServiceUdpRef, IpAddrPtr, UdpSoConId)

SoAd\_EnableSpecificRouting(SdClientServiceActivationRef, TcpSoConId)

addToSendQueue(dest, entry, options, sendTime="Now"+delay)

opt Service contains Multicast and SoCon not set up yet

cleanUpSoCons()

()

DEM\_reportError()

«module» Sd

loop over received entries [entry==OfferService]

[entry==StopOfferService]

[entry==SubscribeEventgroupAck]

[entry==SubscribeEventgroupNack]

[else]

«module» SoAd

<span id="page-103-0"></span>**9.4 SERVER: buildOfferServiceEntry**

opt SdServerServiceUdpRef exists

opt SdServerServiceTcpRef exists

opt SdServerCapability and/or SdInstanceHostname exists

--

buildOfferServiceEntry()

buildConfigurationOption()

buildEndpointOptionTcp(LocalAddrPtr)

buildEndpointOptionUdp(LocalAddrPtr)

 

 


 -

SoAd\_GetLocalAddr(Std\_ReturnType, SoAd\_SoConIdType, TcpIp\_SockAddrType\*, uint8\*, TcpIp\_SockAddrType\*)

SoAd\_GetLocalAddr(Std\_ReturnType, SoAd\_SoConIdType, TcpIp\_SockAddrType\*, uint8\*, TcpIp\_SockAddrType\*)

 

 --

**Figure 9.4: Sequence SERVER: buildOfferServiceEntry**

104 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

 

«module» Sd

 -
-

 

<span id="page-104-0"></span>**9.5 CLIENT: buildSubscribeEventgroupEntry**

SoAd\_GetLocalAddr(UdpSoConId)

SoAd\_GetLocalAddr(TcpSoConId)

SoAd\_EnableSpecificRouting(SdConsumedEventGroupUdpActivationRef, UdpSoConId)

SoAd\_EnableSpecificRouting(SdConsumedEventGroupTcpActivationRef, TcpSoConId)

**Figure 9.5: Sequence CLIENT: buildSubscribeEventgroupEntry**

105 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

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

buildEndpointOptionUdp(LocalAddrPtr)

buildEndpointOptionTcp(LocalAddrPtr)

opt SdConsumedEventGroupTcpActivationRef exists

opt SdClientCapability and/or SdInstanceHostname exists

buildConfigurationOption()

buildSubscribeEventgroupEntry()

AUTOSAR CP R23-11

  - 

 

<span id="page-105-0"></span>**9.6 SERVER: buildSubscribeEventgroupAckEntry**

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

<span id="page-105-1"></span>**9.7 CLIENT / SERVER: TransmitSdMessage**

combineEntriesAndOptionsToSdMessage(entries, options)

SoAd\_SetRemoteAddr(destination)

SoAd\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

**Figure 9.7: Sequence CLIENT / SERVER: TransmitSdMessage**

106 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SoAd\_GetLocalAddr(multicastSoConId): destination

SoAd\_SetRemoteAddr(unicastAddress)

<span id="page-106-0"></span>**9.8 SERVER: AddClientToFanOut**

«module» BswM

SWC (Server)

opt [numOfSubs==0]

-

 

«module» Sd

loop Find SoConId in SoCons

numOfSubs++()

TcpIp\_SockAddrType\*)

checkIfAddrMatches()

alt if SoCon not found

[TCP]

[UDP]

alt

BswM\_Sd\_EventHandlerCurrentState( )

opt if no SoConId is known for client and eventgroup (first for TCP, then for UDP)

SoAd\_GetRemoteAddr(Std\_ReturnType, SoAd\_SoConIdType,

SoAd\_SetUniqueRemoteAddr( )

SoAd\_EnableSpecificRouting(SdEventHandlerTcp->SdEventActivationRef, TcpSoConId)

SoAd\_IfSpecificRoutingGroupTransmit(SdEventHandlerTcp->SdEventTriggeringRef, TcpSoConId)

SD\_EVENTGROUP\_REQUESTED\_AND\_AVAILABLE

rememberSoConId()

buildSubscribeNackEntry()

addToSendQueue()

exit()

[MulticastThreshhold==0 || numOfSubs<MulticastThreshhold]

loop over all subscribed clients (new client needs only Activate)

SdEventHandlerMulticast->SdMulticastEventSoConRef)

>SdEventActivationRef, SoConId)

**Figure 9.8: Sequence SERVER: AddClientToFanOut**

107 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

>SdEventTriggeringRef, UdpSoConId)

SoAd\_DisableSpecificRouting(SdEventHandlerUdp--

SoAd\_IfSpecificRoutingGroupTransmit(SdEventHandlerUdp-

SoAd\_EnableSpecificRouting(SdEventHandlerMulticast->SdEventActivationRef,

SoAd\_EnableSpecificRouting(SdEventHandlerUdp->SdEventActivationRef, SoConId)

[numOfSubs==MulticastThreshhold]

AUTOSAR CP R23-11

«module» SoAd

> --

- 
 -

 

> --

> --

 - 

 

-

 

 

 

 

<span id="page-107-0"></span>**9.9 SERVER: Start**

Server == DOWN

 

 

! "

\$% ##-

'!)

#

\$%

'\*

'!(

"

-

-

-

'" ###-

"

##-

& ##-

###-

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

opt Activate Routing Groups

check HandleID()

update State()

opt LocalIPAddrAssignment==TCPIP\_IPADDR\_STATE\_ASSIGNED

SdServerTimerInitialOfferDelayMax)

SoAd\_OpenSoCon(SoConId)

SoAd\_EnableRouting(SdServerServiceActivationRef)

calculateInitialWaitTimer(SdServerTimerInitialOfferDelayMin,

critical : Send combined with other entries and options

addToSendQueue(dest, entry, options, sendTime)

buildOfferServiceEntry()

initialWaitTimerExpired()

startTimer(initialWait)

critical : Send combined with other entries and options

buildOfferServiceEntryAndOptions()

buildOptionsAndEntries()

**Figure 9.9: Sequence configuration variants SERVER: Start**

108 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

addToSendQueue(dest, entry, options, sendTime)

addToSendQueue(dest, entry, options, sendTime)

opt SdServerTimerInitialOfferRepetitionMax > 0

loop e.g. 30ms, 60ms, 120ms

loop Send cyclic Offer Messages

seq Repetition Phase

seq Main Phase

AUTOSAR CP R23-11

 

Sd\_RxIndication(PduIdType, const PduInfoType\*)

addToSendQueue(dest, entry, options, sendTime)

Sd\_RxIndication(PduIdType, const PduInfoType\*)

buildFindEventgroupEntry()

buildFindEventgroupEntry()

timeExpired(InitialWait)

startTimer(InitialWait)

update State()

check HandleID()

 

addToSendQueue(dest, entry, options, sendTime)

Sd\_RxIndication(PduIdType, const PduInfoType\*)

<span id="page-108-0"></span>**9.10 CLIENT: Start**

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

seq Repetition Phase

seq Main Phase [Offer NOT received]

SD\_CLIENT\_SERVICE\_REQUESTED\_AND\_AVAILABLE

**Figure 9.10: Sequence CLIENT: Start**

109 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

BswM\_Sd\_ClientServiceCurrentState(SdClientServiceHandleId,

SD\_CLIENT\_SERVICE\_AVAILABLE)

loop e.g. 30ms, 60ms, 120ms

[Offer received]  +, -

AUTOSAR CP R23-11

<span id="page-109-0"></span>**9.11 ACL: Service Offer**

SOME/IP-ACL check()

<span id="page-109-1"></span>**9.12 ACL: SubscribeEventgroup**

SOME/IP-ACL check()

«module» Sd

SoAd\_SetUniqueRemoteAddr(SdClientServiceTcpRef, IpAddPtr, TcpSoConId)

SoAd\_IsConnectionReady(SoConId, RemoteAddrPtr)

Sd\_RxIndication[entry==OfferService]()

SoAd\_EnableSpecificRouting(SdConsumedEventGroupTcpActivationRef, TcpSoConId)

**Figure 9.11: ACL check Sequence for Service Offer**

SoAd\_EnableSpecificRouting(SdEventHandlerTcp->SdEventTriggeringRef, TcpSoConId)

**Figure 9.12: ACL check Sequence for SubscribeEventgroup**

110 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SoAd\_EnableSpecificRouting(SdEventHandlerTcp->SdEventActivationRef, TcpSoConId)

SoAd\_IsConnectionReady(SoConId, RemoteAddrPtr)

Sd\_RxIndication: [entry==SubscribeEventgroup]()

SoAd\_EnableSpecificRouting(SdClientServiceActivationRef, TcpSoConId)

«module» Sd

AUTOSAR CP R23-11

«module» SoAd

<span id="page-110-0"></span>**9.13 ACL: Method call request**

SOME/IP-ACL check()

SoAd\_EnableSpecificRouting(SdServerServiceActivationRef, TcpSoConId)

**Figure 9.13: ACL check Sequence for Method Call Request**

111 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Sd\_ACLPolicyCheck(PduHeaderID, SoConId)

SoAd\_IsConnectionReady(SoConId, RemoteAddrPtr)

«module» Sd

AUTOSAR CP R23-11

<span id="page-111-0"></span>**10 Configuration specification**

ration parameters at system configuration time.c*()*

module, the header mode shall be activated.c*()*

0xFFFF8100 respectively by Socket Adaptor.c*()*

<span id="page-111-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral.

SD.

tion.c*()*

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-111-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-111-2) specifies the structure (containers) and the parameters of the module

**[SWS\_Sd\_00135]** dThe Service Discovery module shall support tool based configura-

**[SWS\_Sd\_00136]** dThe configuration tool shall check the consistency of the configu-

**[SWS\_Sd\_00459]** dFor all SD messages sent and received via the Socket Adaptor

**[SWS\_Sd\_00460]** dFor all SD messages sent and received via the Socket Adaptor module, the *SoAdTxPduHeaderId* and the *SoAdRxPduHeaderId* shall be set to

**Note:** This ensures that the SoAd creates the first part of the SOME/IP header (32bit Message ID followed by a 32bit Length field) as needed for SOME/IP-SD. The remain-

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation specific.

112 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

der of the SD messages is created by this module (see chapter [7.3\)](#page-26-0).

<span id="page-111-2"></span>**10.2 Containers and configuration parameters**

intend to leave Chapter [10.1](#page-111-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-168-0) specifies published information of the module SD.

<span id="page-112-1"></span>containers of the AUTOSAR Service Discovery module.

<span id="page-112-0"></span>**10.2.1 Sd**

**Included Containers**

**SWS Item [ECUC\_SD\_00001]**

**Description** Configuration of the Service Discovery module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[SdConfig](#page-119-1) 1 This container contains the configuration parameters and sub

[SdGeneral](#page-114-3) 1 This container lists the general configuration parameters for the

113 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Service Discovery module.

**Module Name** Sd

**Post-Build Variant Support** true

Pdu: EcucParamConfContainerDef

+destination

lowerMultiplicity = 0 upperMultiplicity = \*

SdRxPduId: EcucIntegerParamDef min = 0 max = 65535

SdTxPduRef: EcucReferenceDef

+destination

SdRxPduRef: EcucReferenceDef

SdRxPduId: EcucIntegerParamDef min = 0 max = 65535

SdRxPduRef: EcucReferenceDef

SdClientService: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdInstanceLocalAdressCheckLength: EcucIntegerParamDef

SD\_E\_MALFORMED\_MSG: EcucReferenceDef

SD\_E\_SUBSCR\_NACK\_RECV: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

> DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

+destination +destination

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true SD\_E\_OUT\_OF\_RES: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

min = 0 max = 128 lowerMultiplicity = 0 upperMultiplicity = 1

SdConfig: EcucParamConfContainerDef

+subContainer +subContainer

+container

Sd: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

SdInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> SdServerService: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> SdInstanceUnicastRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> SdInstanceMulticastRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> SdInstanceTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

SdServiceGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

SdServerTimer: EcucParamConfContainerDef lowerMultiplicity = 0

> SdInstanceHostname: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

SdInstanceDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+parameter

+subContainer

+subContainer

DemEventId: EcucIntegerParamDef max = 65535 min = 1

symbolicNameValue = true

**Figure 10.1: Sd Container**

114 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

upperMultiplicity = \* SdClientTimer:

+subContainer

+parameter

+reference

+reference

+parameter

+reference

+subContainer

+reference

+parameter

+reference

+parameter

+reference

AUTOSAR CP R23-11

+destination

<span id="page-114-0"></span>**10.2.2 SdGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [SdGeneral](#page-114-3)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [SdGeneral](#page-114-3)

**SWS Item [ECUC\_Sd\_00157]**

**Parameter Name** SdEnableSecurityEventReporting

**SWS Item [ECUC\_Sd\_00146] Parameter Name** SdEnableAclPolicyCheck

**Type** EcucBooleanParamDef

**Description** Switches the Sd AclPolicy check:

**SWS Item [ECUC\_SD\_00002]**

**SWS Item [ECUC\_SD\_00006] Parameter Name** SdDevErrorDetect **Parent Container** [SdGeneral](#page-114-3)

**Type** EcucBooleanParamDef

<span id="page-114-3"></span>module.

**Description** This container lists the general configuration parameters for the Service Discovery

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-114-1"></span>• true: feature is enabled. • false: feature is disabled. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The value of this parameter shall be set to the same value as the SoAd EnableAclCheck parameter (feature needs to be acitvated/deactivated in both

**Link time** –

**Post-build time** –

<span id="page-114-2"></span>5

115 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

modules).

**Description** Switches the development error detection and notification on or off.

**Container Name** SdGeneral **Parent Container** [Sd](#page-112-1)

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

module shall choose an multicast socket connection which match to the received Endpoint option of the corresponding OfferService. If no particular socket connection exist, then an unused socket connection with its remote address set to wildcard shall be used and the remote address shall be updated accordingly. If SdSetRemAddrOfClient RxMulticastSoCon is set to FALSE, the Service Discovery shall choose an unused socket connection with its remote address set to wildcard and skip to update the

Note: setting SdSetRemAddrOfClientRxMulticastSoCon to FALSE supports the re-use of a multicast socket connection for multiple ClientServices which are located on the same ECU and subscribed to ServerServices which are located on different ECUs. The configuration of the ECU where the ClientServices are located, could be simplified by only configuring one socket connection within the multicast socket connection group.

remote address, i.e. the wildcard for the remote address is kept.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

116 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** Switches the reporting of security events to the IdsM:

function.

**Parameter Name** SdSetRemAddrOfClientRxMulticastSoCon

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [SdGeneral](#page-114-3)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [SdGeneral](#page-114-3)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_SD\_00139]**

**Multiplicity** 1

**Value Configuration Class**

**SWS Item [ECUC\_SD\_00008] Parameter Name** SdMainFunctionCycleTime

**Type** EcucFloatParamDef

**Type** EcucBooleanParamDef

• true: reporting is enabled. • false: reporting is disabled.

**Link time** –

**Post-build time** –

**Description** This parameter defines the cycle time in seconds of the periodic calling of Sd main

**Link time** –

**Post-build time** –

**Description** If SdSetRemAddrOfClientRxMulticastSoCon is set to TRUE, the Service Discovery

<span id="page-116-0"></span>4

**Description** Switch to enable or disable the retry functionality to subscribe to Eventgroups of Server

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Services with TTL set to 0xFFFFFF.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[SdSecurityEventRefs](#page-116-1) 1 Container for the references to IdsMEvent elements representing

<span id="page-116-1"></span>5

117 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

the security events that the SD module shall report to the IdsM in case the coresponding security related event occurs (and if Sd

standardized security events in this container can be extended

EnableSecurityEventReporting is set to "true"). The

by vendor-specific security events.

dependency: If SdSetRemAddrOfClientRxMulticastSoCon is set to FALSE, then all affected Socket Connections shall set SoAdSocketMsgAcceptanceFilterEnabled to FALSE. Please note, a socket connection with SoAdSocketMsgAcceptanceFilter Enabled set to FALSE, accept all received events without checking the remote source

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_SD\_00131]**

**Type** EcucBooleanParamDef

**Parent Container** [SdGeneral](#page-114-3)

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Sd\_00150] Container Name** SdSecurityEventRefs

**Parent Container** [SdGeneral](#page-114-3)

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00007] Parameter Name** SdVersionInfoApi **Parent Container** [SdGeneral](#page-114-3)

**Type** EcucBooleanParamDef

**Description** Enables and disables the version info API.

**Container Name Multiplicity Scope / Dependency**

address.

**Parameter Name** SdSubscribeEventgroupRetryEnable

4 **Description** Container for the references to IdsMEvent elements representing the security events

**Description** SD rejected Offer for a ServiceInstance which is already offered by a different endpoint

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

118 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Parameter Name** SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_METHOD\_REQUEST

**Parameter Name** SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_EVENT\_SUBSCRIPTION

**Description** ACL check for a subscribe event group request failed. **Tags:** atp.Status=draft

**Type** Symbolic name reference to IdsMEvent

security events.

and TTL still valid. **Tags:** atp.Status=draft

**Type** Symbolic name reference to IdsMEvent

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Sd\_00153]**

**Parent Container** [SdSecurityEventRefs](#page-116-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Sd\_00152]**

**Parent Container** [SdSecurityEventRefs](#page-116-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Sd\_00156] Parameter Name** SEV\_DUPLICATE\_OFFER **Parent Container** [SdSecurityEventRefs](#page-116-1)

**Configuration Parameters**

that the SD module shall report to the IdsM in case the coresponding security related

event occurs (and if SdEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

119 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** ACL check for a method request failed.

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_OFFER

**Tags:** atp.Status=draft

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Sd\_00151]**

**Parent Container** [SdSecurityEventRefs](#page-116-1)

**Description** ACL check for a service offer failed.

**Type** Symbolic name reference to IdsMEvent

**Multiplicity Configuration Class**

**Value Configuration Class**

**Tags:** atp.Status=draft

SdEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

+parameter

+destination

+destination

+destination

+destination

SdGeneral: EcucParamConfContainerDef

SdSecurityEventRefs: EcucParamConfContainerDef

+subContainer

<span id="page-119-0"></span>**10.2.3 SdConfig**

SdDevErrorDetect: EcucBooleanParamDef defaultValue = false SdVersionInfoApi: EcucBooleanParamDef defaultValue = false SdMainFunctionCycleTime: EcucFloatParamDef

> min = 0 max = INF

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

SdSetRemAddrOfClientRxMulticastSoCon: EcucBooleanParamDef

SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_OFFER: EcucReferenceDef

SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_EVENT\_SUBSCRIPTION: EcucReferenceDef

SEV\_SOME\_IP\_ACL\_CHECK\_FAILED\_METHOD\_REQUEST: EcucReferenceDef

SEV\_DUPLICATE\_OFFER: EcucReferenceDef

**Figure 10.2: SdGeneral Container**

<span id="page-119-1"></span>5

120 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SdSubscribeEventgroupRetryEnable: EcucBooleanParamDef defaultValue = false

defaultValue = true

SdEnableAclPolicyCheck: EcucBooleanParamDef defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

**SWS Item [ECUC\_SD\_00003]**

**Container Name** SdConfig **Parent Container** [Sd](#page-112-1)

+reference

+reference

+reference

AUTOSAR CP R23-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

4

**Description** Reference to the Nvm block description in the Nvm module configuration in which the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[SdCapabilityRecordMatchCallout](#page-120-1) 0..\* Callout that is invoked by the Sd implementation to determine

Record. [SdInstance](#page-122-1) 0..\* This container represents an instance of the SD; i.e. the SD

[SdServiceGroup](#page-121-1) 0..\* This container represents a group of ClientServices and Server

**Description** Callout that is invoked by the Sd implementation to determine whether the configuration

121 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

configuration for a certain link.

options contained in the entries of a received SD message match the capability record elements configured in SdServerCapabilityRecord or SdClientCapabilityRecord.

<span id="page-120-1"></span>Services, respectively.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

whether the configuration options contained in the entries of a received SD message match the capability record elements configured in SdServerCapabilityRecord or SdClientCapability

**Description** This container contains the configuration parameters and sub containers of the AUTOSAR Service Discovery module.

**Configuration Parameters**

**SWS Item [ECUC\_Sd\_00154]**

**Parent Container** [SdConfig](#page-119-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-120-0"></span>**10.2.4 SdCapabilityRecordMatchCallout**

**Container Name** SdCapabilityRecordMatchCallout

**SWS Item [ECUC\_SD\_00124]**

**Parent Container** [SdConfig](#page-119-1)

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Parameter Name** SdAclCheckBlockDescriptorRef

Acl will be stored. **Tags:** atp.Status=draft

**Type** Symbolic name reference to NvMBlockDescriptor

**Container Name Multiplicity Scope / Dependency**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**SWS Item [ECUC\_SD\_00125]**

**Type** EcucFunctionNameDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

<span id="page-121-0"></span>**10.2.5 SdServiceGroup**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Parameter Name** SdCapabilityRecordMatchCalloutName **Parent Container** [SdCapabilityRecordMatchCallout](#page-120-1)

> SdConfig: EcucParamConfContainerDef

SdCapabilityRecordMatchCallout: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-121-1"></span>S.

+subContainer

**SWS Item [ECUC\_SD\_00134] Container Name** SdServiceGroup **Parent Container** [SdConfig](#page-119-1)

**Description** Function name (i.e., C-identifier) of the SdCapabilityRecordMatchCallout.

**Post-build time** –

**Post-build time** –

+parameter

**Figure 10.3: SdCapabilityRecordMatchCallout Container**

**Description** Contains the configuration parameters of the AUTOSAR SD module's SdServiceGroup

5

122 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

> SdCapabilityRecordMatchCalloutName: EcucFunctionNameDef

4

**Description** The numerical value used as the ID of this SdServiceGroup. The SdServiceHandleId is

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

required by the API calls to start and stop SdServiceGroupS.

**Pre-compile time** X All Variants

+parameter

**Figure 10.4: SdServiceGroup Container**

**Description** This container represents an instance of the SD; i.e. the SD configuration for a certain

5

123 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SdServiceGroupHandleId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

**Configuration Parameters**

**SWS Item [ECUC\_SD\_00135] Parameter Name** SdServiceGroupHandleId

**Parent Container** [SdServiceGroup](#page-121-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

<span id="page-122-0"></span>**10.2.6 SdInstance**

**Configuration Parameters**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_SD\_00084]**

**SWS Item [ECUC\_SD\_00012] Parameter Name** SdInstanceHostname

**Type** EcucStringParamDef

**Container Name** SdInstance **Parent Container** [SdConfig](#page-119-1)

**Parent Container** [SdInstance](#page-122-1)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true

SdServiceGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-122-1"></span>link.

**Description** Configuration parameter to specify the Hostname.

4

**Description** This item describes on how many bits of the addresses shall be compared to

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-123-0"></span>**Post-build time** X VARIANT-POST-BUILD

determine, if a remote address is acceptable to be used. This shall support IPv4 (0..32) and IPv6 (0..128). If this item is not present, the security checks use the configured netmask instead. "0" meaning not to check at all. For example "8" means that the first 8

bits of a remote address must be equal to the local address to be considered

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

module for Client Services.

module for Server Services.

0..1 Container for the references to DemEventParameter elements

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

[SdClientService](#page-124-2) 0..\* This container specifies all parameters used by Client services. [SdClientTimer](#page-138-4) 0..\* This container specifies all timers used by the Service Discovery

[SdServerService](#page-147-1) 0..\* This container specifies all parameters used by Server services. [SdServerTimer](#page-162-1) 0..\* This container specifies all timers used by the Service Discovery

124 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[SdInstanceMulticastRxPdu](#page-145-1) 1 This container specifies the received PDU. [SdInstanceTxPdu](#page-146-2) 1 This container specifies the transmitted PDU. [SdInstanceUnicastRxPdu](#page-146-3) 1 This container specifies the received PDU.

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [SdInstance](#page-122-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

[Refs](#page-143-1)

[SdInstanceDemEventParameter](#page-143-1)

**Range** 0 .. 128 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_SD\_00128]**

**Type** EcucIntegerParamDef

**Parameter Name** SdInstanceLocalAdressCheckLength

acceptable.

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-124-0"></span>**10.2.7 SdClientService**

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_SD\_00005] Container Name** SdClientService **Parent Container** [SdInstance](#page-122-1)

**SWS Item [ECUC\_SD\_00143]**

**Type** EcucBooleanParamDef

**Parent Container** [SdClientService](#page-124-2)

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00079] Parameter Name** SdClientServiceHandleId

**Parent Container** [SdClientService](#page-124-2)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00020] Parameter Name** SdClientServiceId **Parent Container** [SdClientService](#page-124-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Range** 0 .. 65534

**Value Configuration Class**

**Parameter Name** SdClientServiceAutoRequire

**Description** This container specifies all parameters used by Client services.

**Description** If existing and set to true, this Service will be set to "required" on start.

<span id="page-124-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Service is NOT referencing a SdServiceGroup

**Pre-compile time** X All Variants

**Description** The HandleId by which the BswM can identify this Client Service Instance.

**Link time** –

**Post-build time** –

<span id="page-124-1"></span>withAuto = true

**Description** Id to identify the service. This is unique for the service interface.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

125 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

dependency: SdClientServiceAutoRequire could only be set to true, if the SdClient

4

**Description** Configuration parameter to specify Instance Id of the service as used in SD entries.

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00022] Parameter Name** SdClientServiceInstanceId

**Type** EcucIntegerParamDef

**Parent Container** [SdClientService](#page-124-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00071]**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [SdClientService](#page-124-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** SdClientServiceMinorVersion

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00070]**

**Type** EcucIntegerParamDef

**Parent Container** [SdClientService](#page-124-2)

**Parameter Name** SdClientServiceMajorVersion

**Description** Major version number of the Service as used in the SD entries.

<span id="page-125-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-125-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-125-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Minor version number of the Service as used in the SD Service Entries. If configured to 0xffffffff (any), SD will accept all Minor Versions.

126 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Search for ANY or specific minor version service instance and select either ALL returned service instances (in case of ANY) or exactly the specific minor version service instances defined in Sd

and select only those service instances which have an equal or greater minor version than given in SdClientServiceMinorVersion.

VARIANT-POST-BUILD

ClientServiceMinorVersion.

MINIMUM\_MINOR\_VERSION Search for ANY minor version service instance

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

MatchCallout is invoked to determine whether the configuration options contained in the entries of a received SD message match the client's configured SdClientCapability

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_SD\_00140]**

**Parent Container** [SdClientService](#page-124-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00127]**

**Parent Container** [SdClientService](#page-124-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Sd\_00145]**

**Parent Container** [SdClientService](#page-124-2)

**Parameter Name** SdClientServiceMulticastRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Parameter Name** SdVersionDrivenFindBehavior

**Type** EcucEnumerationParamDef

**Description** Defined the possible acceptance kinds for required service instances.

<span id="page-126-0"></span>EXACT\_OR\_ANY\_MINOR\_

**Post-build time** –

**Description** Reference to a SdCapabilityRecordMatchCallout, The referenced SdCapabilityRecord

5

127 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Tags:** atp.Status=draft

VERSION

**Default value** [EXACT\\_OR\\_ANY\\_MINOR\\_VERSION](#page-126-0)

**Parameter Name** SdClientCapabilityRecordMatchCalloutRef

Record elements.

**Type** Reference to [SdCapabilityRecordMatchCallout](#page-120-1)

4

communication with the server. This element is also used to set the remote address of

This is used, if a ClientService subscribes with a Consumed Eventgroup multicast endpoint. This is an alternative to subscribe with a Consumed Eventgroup unicast

Please note: usage of this reference is mutually exclusive to SdClientServiceUdpRef.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-127-0"></span>dependency: This parameter is only valid if SdClientServiceUdpRef is NOT configured.

This element is also used to set the remote address of the server and to open the TCP

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Description** Reference to the SoAdSocketConnection representing the data path (UDP) for

endpoint (see SdClientServiceUdpRef).

**Description** Reference to the SoAdSocketConnection representing the data path (TCP) for

communication with methods.

**Description** The reference of the SdClientTimer container for this service.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

128 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

connection.

**Type** Reference to SoAdSocketConnectionGroup

the server.

**Type** Reference to SoAdSocketConnectionGroup

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00103] Parameter Name** SdClientServiceTimerRef

**Type** Reference to [SdClientTimer](#page-138-4)

**Parent Container** [SdClientService](#page-124-2)

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_SD\_00100] Parameter Name** SdClientServiceTcpRef **Parent Container** [SdClientService](#page-124-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-128-0"></span>4

**Description** Reference to the SoAdSocketConnection representing the data path (UDP) for

endpoint. (see SdClientServiceMulticastRef).

communication with methods.

Ref.

**Type** Reference to SoAdSocketConnectionGroup

configured.

**Description** Reference to the SdServiceGroupS this SdClientService belongs to.

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_SD\_00137] Parameter Name** SdServiceGroupRef **Parent Container** [SdClientService](#page-124-2)

**Type** Reference to [SdServiceGroup](#page-121-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_SD\_00101] Parameter Name** SdClientServiceUdpRef **Parent Container** [SdClientService](#page-124-2)

**Post-build time** X VARIANT-POST-BUILD

This element is also used to set the remote address of the server.

This is used, if a ClientService subscribes with a Consumed Eventgroup unicast endpoint. This is an alternative to subscribe with a Consumed Eventgroup multicast

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

129 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

dependency: This parameter is only valid if SdClientServiceMulticastRef is NOT

Please note: usage of this reference is mutually exclusive to SdClientServiceMulticast

conveying additional information about the named service. The following use cases are supported: 1) Key present, with no value (e.g. "passreq" – password required for this service) 2) Key present, with empty value (e.g. "PlugIns=" server supports plugins, but none are presently installed) 3) Key present, with non-empty value (e.g. "Plug

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

[SdBlocklistedVersions](#page-132-2) 0..1 Collection of blocklisted versions.

**Tags:** atp.Status=draft

Ins=JPEG,MPEG2,MPEG4")

**Tags:** atp.Status=draft

the server methods.

[SdClientCapabilityRecord](#page-132-3) 0..\* Sd uses capability records to store arbitrary name/value pairs

[SdClientServiceAllowedProvider](#page-166-1) 0..1 The container defines the allowed provider for this ClientService.

130 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[SdConsumedEventGroup](#page-134-3) 0..\* This container specifies all parameters for consumed event groups. [SdConsumedMethods](#page-138-3) 0..1 Container element for representing the data path for accessing

SdClientServiceMajorVersion: EcucIntegerParamDef

SdClientServiceMinorVersion: EcucIntegerParamDef

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from SoAd)

+destination

+parameter

+destination

+parameter

+parameter

+reference

+parameter

+parameter

+destination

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

+reference +destination

SdClientServiceMulticastRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

SdClientServiceTcpRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

SdClientCapabilityRecord: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.5: SdClientService Container**

131 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SdClientServiceTimerRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

SdConsumedMethods: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SoAdRoutingGroupId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true (from SoAd)

+subContainer

+reference

+subContainer

min = 0 max = 65534

+parameter

+parameter

+reference

+reference

+parameter

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65534

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = \*

SdBlocklistedMinorVersions: EcucIntegerParamDef

SdServiceGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdCapabilityRecordMatchCallout: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> MINIMUM\_MINOR\_VERSION: EcucEnumerationLiteralDef

EXACT\_OR\_ANY\_MINOR\_VERSION: EcucEnumerationLiteralDef

SdClientService: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdClientServiceAllowedProvider: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

SdConsumedEventGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdBlocklistedVersions: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SdClientServiceAutoRequire: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

SdServiceGroupRef: EcucReferenceDef

SdClientCapabilityRecordMatchCalloutRef: EcucReferenceDef

SdVersionDrivenFindBehavior: EcucEnumerationParamDef defaultValue = EXACT\_OR\_ANY\_MINOR\_VERSION

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+parameter

+parameter

+parameter

+reference

+subContainer

+subContainer

SdIpAddress: EcucStringParamDef

SdIpAddressType:

**Figure 10.6: SdClientService Container**

132 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

EcucEnumerationParamDef SD\_AF\_INET:

+literal

+literal

EcucEnumerationLiteralDef

+literal

+destination

+literal

+destination

+parameter

SD\_AF\_INET6: EcucEnumerationLiteralDef

<span id="page-132-0"></span>**10.2.8 SdBlocklistedVersions**

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..\*

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-132-1"></span>**10.2.9 SdClientCapabilityRecord**

**SWS Item [ECUC\_SD\_00072] Container Name** SdClientCapabilityRecord

**Parent Container** [SdClientService](#page-124-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_SD\_00141] Container Name** SdBlocklistedVersions **Parent Container** [SdClientService](#page-124-2)

**SWS Item [ECUC\_SD\_00142] Parameter Name** SdBlocklistedMinorVersions **Parent Container** [SdBlocklistedVersions](#page-132-2) **Description** Blocklisted MinorVersions.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Collection of blocklisted versions.

<span id="page-132-2"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-132-3"></span>5

133 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

4 **Description** Sd uses capability records to store arbitrary name/value pairs conveying additional information about the named service.

password required for this service)

presently installed)

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_SD\_00073]**

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_SD\_00074]**

**Type** EcucStringParamDef

**Parent Container** [SdClientCapabilityRecord](#page-132-3)

**Parameter Name** SdClientServiceCapabilityRecordValue

**Description** Defines the corresponding CapabilityRecord value.

**Parent Container** [SdClientCapabilityRecord](#page-132-3) **Description** Defines a CapabilityRecord key.

**Parameter Name** SdClientServiceCapabilityRecordKey

The following use cases are supported: 1) Key present, with no value (e.g. "passreq" –

2) Key present, with empty value (e.g. "PlugIns=" server supports plugins, but none are

3) Key present, with non-empty value (e.g. "PlugIns=JPEG,MPEG2,MPEG4")

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

134 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Link time** –

**Post-build time** –

<span id="page-134-0"></span>**10.2.10 SdConsumedEventGroup**

**SWS Item [ECUC\_SD\_00056] Container Name** SdConsumedEventGroup

**SWS Item [ECUC\_SD\_00144]**

**Parent Container** [SdConsumedEventGroup](#page-134-3)

**Type** EcucBooleanParamDef

**Parameter Name** SdConsumedEventGroupAutoRequire

**Description** A Service may have event groups which can be consumed. A service consumer has to

**Description** If existing and set to true, this EventGroup will be set to "required" on start.

<span id="page-134-2"></span>takes the role of a server and the event provider that of a client.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

<span id="page-134-3"></span>subscribe to the corresponding event-group. After the subscription the event consumer

**Parent Container** [SdClientService](#page-124-2)

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** –

**Range** 0 .. 65534

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00057] Parameter Name** SdConsumedEventGroupId **Parent Container** [SdConsumedEventGroup](#page-134-3)

**Type** EcucIntegerParamDef

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00116]**

**Parent Container** [SdConsumedEventGroup](#page-134-3)

**Parameter Name** SdConsumedEventGroupHandleId

**Description** The HandleId by which the BswM can identify this EventGroup.

<span id="page-134-1"></span>withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** The Eventgroup Id of this eventGroup as a unique identifier of the eventgroup in this

5

135 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Eventgroup ID 0x0000 is reserved.

service. This identifier is used for EventGroup entries as well. Please note, that the

4

**Description** The reference of a Routing Group in order to activate and setup the Socket Connection

Endpoint option of the Subscribe EventGroup entry.

**Description** Reference to the SoAdSocketConnectionGroup representing the multicast data path

5

136 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Multicast Option is setup by SoAd\_RequestIpAddrAssignment.

This is usually equal to the SdConsumedEventGroupUdpActivationRef.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

for Multicast Events of this EventGroup. The Multicast address from the received

The local address is the same as for the unicast events; thus, it was sent in the UDP

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00105]**

**Parent Container** [SdConsumedEventGroup](#page-134-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_SD\_00119]**

**Parent Container** [SdConsumedEventGroup](#page-134-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00106]**

**Parent Container** [SdConsumedEventGroup](#page-134-3)

**Parameter Name** SdConsumedEventGroupMulticastActivationRef

**Type** Symbolic name reference to SoAdRoutingGroup

**Parameter Name** SdConsumedEventGroupMulticastGroupRef

(UDP).

**Type** Reference to SoAdSocketConnectionGroup

**Parameter Name** SdConsumedEventGroupTcpActivationRef

**Value Configuration Class**

4 **Description** The reference of the Routing Group for activation of the data path for receiving TCP

the TCP endpoint option for the Subscribe EventGroup entry.

connection will be shared and must be opened only once.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This element is also being used for getting the IP address and port number for building the UDP Endpoint option or Consumed Multicast option for the Subscribe EventGroup

If no UDP methods are used in the service, this element is also being used for setting the remote address (UDP Endpoint option referenced by the Offer Service entry). If multiple EventGroups of the same Service Instance are subscribed the UDP Socket

**Description** The reference of the Routing Group for activation of the data path for receiving UDP

Connection will be shared and must be set only once.

5

137 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

This element is also being used for getting the IP address and port number for building

If no TCP methods are used in the service, this element is also being used for setting the remote address (TCP Endpoint option referenced by the Offer Service entry) and opening the TCP connection to the server before sending the Subscribe EventGroup entry. If multiple EventGroups of the same Service Instance are subscribed the TCP

events.

**Type** Symbolic name reference to SoAdRoutingGroup

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00104]**

**Parent Container** [SdConsumedEventGroup](#page-134-3)

**Parameter Name** SdConsumedEventGroupUdpActivationRef

events.

entry.

**Type** Symbolic name reference to SoAdRoutingGroup

**Value Configuration Class**

**SWS Item [ECUC\_SD\_00107]**

**Parent Container** [SdConsumedEventGroup](#page-134-3)

**Type** Reference to [SdClientTimer](#page-138-4)

**Parameter Name** SdConsumedEventGroupTimerRef

**Description** The reference of the SdClientTimer container for this eventGroup.

**Multiplicity Configuration Class**

**Value Configuration Class**

SdClientTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

+destination

4

SdConsumedEventGroupId: EcucIntegerParamDef

SdConsumedEventGroupUdpActivationRef: EcucReferenceDef

SdConsumedEventGroupMulticastActivationRef: EcucReferenceDef

SdConsumedEventGroupHandleId: EcucIntegerParamDef

min = 0 max = 65534

+reference

+reference

+reference

+parameter

+reference

+reference

+parameter

+parameter

SdConsumedEventGroupTimerRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

SdConsumedEventGroupMulticastGroupRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true SdConsumedEventGroupTcpActivationRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

SdConsumedEventGroupAutoRequire: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.7: SdConsumedEventGroup Container**

138 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

min = 0 max = 65535 withAuto = true symbolicNameValue = true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

SdConsumedEventGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

AUTOSAR CP R23-11

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdRoutingGroupId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

<span id="page-138-0"></span>**10.2.11 SdConsumedMethods**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

<span id="page-138-1"></span>**10.2.12 SdClientTimer**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00043] Container Name** SdClientTimer **Parent Container** [SdInstance](#page-122-1)

**SWS Item [ECUC\_SD\_00063]**

**Type** EcucFloatParamDef

**Parent Container** [SdClientTimer](#page-138-4)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parameter Name** SdClientTimerInitialFindDelayMax

**SWS Item [ECUC\_SD\_00099] Container Name** SdConsumedMethods **Parent Container** [SdClientService](#page-124-2)

**SWS Item [ECUC\_SD\_00102]**

**Parameter Name** SdClientServiceActivationRef **Parent Container** [SdConsumedMethods](#page-138-3)

<span id="page-138-3"></span><span id="page-138-2"></span>methods.

**Type** Symbolic name reference to SoAdRoutingGroup

<span id="page-138-4"></span>Services.

**Description** Container element for representing the data path for accessing the server methods.

**Description** Reference to a SoAdRoutingGroupRef to activate/deactivate the data path for the

**Description** This container specifies all timers used by the Service Discovery module for Client

**Description** Max value in [s] to delay randomly the transmission of a find message. This parameter

5

139 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

is mandatory for ClientService.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**Description** Min value in [s] to delay randomly the transmission of a find message. This parameter

**Description** The base delay in [s] for find repetitions. Successive finds have an exponential back off

5

140 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

is mandatory for ClientService.

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [SdClientTimer](#page-138-4)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [SdClientTimer](#page-138-4)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [SdClientTimer](#page-138-4)

**SWS Item [ECUC\_SD\_00046]**

**Parameter Name** SdClientTimerInitialFindRepetitionsMax

**SWS Item [ECUC\_SD\_00047]**

**Type** EcucFloatParamDef

**Parameter Name** SdClientTimerInitialFindRepetitionsBaseDelay

for ClientService.

**SWS Item [ECUC\_SD\_00044]**

**Type** EcucFloatParamDef

**Parameter Name** SdClientTimerInitialFindDelayMin

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

delay (1x base delay, 2x base delay, 4x base delay, ...). This parameter is mandatory

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4 **Description** Configuration for the maximum number of find repetitions. This parameter is mandatory

**Description** Maximum allowable response delay to entries received by multicast in seconds. This parameter is mandatory for ConsumedEventGroups.

**Description** Minimum allowable response delay to the find message in seconds. This parameter is mandatory for ConsumedEventGroups.

5

141 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

for ClientService.

**Multiplicity** 0..1

**Range** 0 .. 10 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [SdClientTimer](#page-138-4)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [SdClientTimer](#page-138-4)

**Multiplicity** 0..1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_SD\_00064]**

**Type** EcucFloatParamDef

**Parameter Name** SdClientTimerRequestResponseMinDelay

**SWS Item [ECUC\_SD\_00036]**

**Type** EcucFloatParamDef

**Parameter Name** SdClientTimerRequestResponseMaxDelay

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucIntegerParamDef

4

**Description** Time to live for find and subscribe messages. Note! The TTL value for find messages

**Description** Time in seconds when a subscription to an event group shall be retriggered, if no

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_SD\_00075] Parameter Name** SdClientTimerTTL **Parent Container** [SdClientTimer](#page-138-4)

**Type** EcucIntegerParamDef

**Range** 1 .. 16777215

**Scope / Dependency** scope: ECU

**Parent Container** [SdClientTimer](#page-138-4)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00132]**

**Parent Container** [SdClientTimer](#page-138-4)

**Parameter Name** SdSubscribeEventgroupRetryMax

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_SD\_00133]**

**Type** EcucFloatParamDef **Range** [0.001 .. 50] **Default value** 0.01 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parameter Name** SdSubscribeEventgroupRetryDelay

compatibility

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-141-0"></span>**Post-build time** X VARIANT-POST-BUILD

shall be ignored by the server service and the configuration is only kept for backward

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

SubscribeEventGroupAck or SubscribeEventGroupNack was received.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-141-1"></span>5

142 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

dependency: SdSubscribeEventgroupRetryDelay is only applicable if SdSubscribe EventgroupRetryEnable is set to TRUE and SdSubscribeEventgroupRetryMax > 0.

4

acknowledged by SubscribeEventGroupAck or SubscribeEventGroupNack. 0x0=no

retry, 0xFF=retry forever (as long as the event group is requested)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: SdSubscribeEventgroupRetryMax is only applicable if SdSubscribe

**Description** Maximum count of retry a subscription, if a subscription to an event group is not

EventgroupRetryEnable is set to TRUE

143 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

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

upperMultiplicity = 1 SdClientTimerRequestResponseMaxDelay:

+parameter

+parameter

min = 0 lowerMultiplicity = 0

+parameter

+parameter

+parameter

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 16777215

SdSubscribeEventgroupRetryDelay: EcucFloatParamDef

**Figure 10.8: SdClientTimer Container**

**Description** Container for the references to DemEventParameter elements which shall be invoked

144 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

vendor-specific error references.

<span id="page-143-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

SdClientTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> min = 0.001 max = 50.0 defaultValue = 0.010 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-143-0"></span>**10.2.13 SdInstanceDemEventParameterRefs**

**Container Name** SdInstanceDemEventParameterRefs

**SWS Item [ECUC\_SD\_00120]**

**Parent Container** [SdInstance](#page-122-1)

**Configuration Parameters**

+parameter

+parameter

**SWS Item [ECUC\_SD\_00121] Parameter Name** SD\_E\_MALFORMED\_MSG

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**SWS Item [ECUC\_SD\_00123]**

**Parameter Name** SD\_E\_SUBSCR\_NACK\_RECV **Parent Container** [SdInstanceDemEventParameterRefs](#page-143-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_SD\_00122] Parameter Name** SD\_E\_OUT\_OF\_RES

**Parent Container** [SdInstanceDemEventParameterRefs](#page-143-1)

**Type** Symbolic name reference to DemEventParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [SdInstanceDemEventParameterRefs](#page-143-1)

**Type** Symbolic name reference to DemEventParameter

**Description** Reference to the DemEventParameter which shall be issued when the SD Instance

**Link time** –

**Post-build time** –

**Description** Reference to the DemEventParameter which shall be issued when the SD Instance does not have enough resources to handle client.

**Link time** –

**Post-build time** –

**Description** Reference to the DemEventParameter which shall be issued when receiving Subscribe

**Link time** –

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

145 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Pre-compile time** X All Variants

**Link time** X VARIANT-LINK-TIME

EventgroupNack entry.

**Type** Symbolic name reference to DemEventParameter

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-144-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-144-0"></span>**Post-build time** X VARIANT-POST-BUILD

received malformed messsage.

<span id="page-145-1"></span>4

**Scope / Dependency** scope: local

<span id="page-145-0"></span>**10.2.14 SdInstanceMulticastRxPdu**

**SWS Item [ECUC\_SD\_00081] Container Name** SdInstanceMulticastRxPdu

**SWS Item [ECUC\_SD\_00028]**

**Parent Container** [SdInstanceMulticastRxPdu](#page-145-1)

**Type** EcucIntegerParamDef

**Description** This container specifies the received PDU.

**Description** ID of the PDU that will be received via the API Sd\_SoAdIfRxIndication().

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

146 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Parent Container** [SdInstance](#page-122-1)

**Parameter Name** SdRxPduId

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_SD\_00029] Parameter Name** SdRxPduRef

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Parent Container** [SdInstanceMulticastRxPdu](#page-145-1)

COM-Stack.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-146-0"></span>**10.2.15 SdInstanceTxPdu**

**Multiplicity** 1

**Post-Build Variant Value** true

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_SD\_00030] Container Name** SdInstanceTxPdu **Parent Container** [SdInstance](#page-122-1)

**SWS Item [ECUC\_SD\_00109] Parameter Name** SdTxPduRef **Parent Container** [SdInstanceTxPdu](#page-146-2)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-146-1"></span>**10.2.16 SdInstanceUnicastRxPdu**

**Parent Container** [SdInstance](#page-122-1)

**Parameter Name** SdRxPduId

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_SD\_00027] Container Name** SdInstanceUnicastRxPdu

**SWS Item [ECUC\_SD\_00082]**

**Parent Container** [SdInstanceUnicastRxPdu](#page-146-3)

**Type** EcucIntegerParamDef

**Description** This container specifies the received PDU.

**Description** ID of the PDU that will be received via the API Sd\_SoAdIfRxIndication().

**Description** This container specifies the transmitted PDU.

<span id="page-146-2"></span>COM-Stack.

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-146-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

147 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**SWS Item [ECUC\_SD\_00083] Parameter Name** SdRxPduRef

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00004] Container Name** SdServerService **Parent Container** [SdInstance](#page-122-1)

**SWS Item [ECUC\_SD\_00138]**

**Parent Container** [SdServerService](#page-147-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00110] Parameter Name** SdServerServiceHandleId

**Parent Container** [SdServerService](#page-147-1)

**Multiplicity** 1

**Range** 0 .. 65535

**Parameter Name** SdServerServiceAutoAvailable

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-147-0"></span>**10.2.17 SdServerService**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**Parent Container** [SdInstanceUnicastRxPdu](#page-146-3)

COM-Stack.

**Description** This container specifies all parameters used by Server services.

**Description** If existing and set to true, this Service will be set to "Available" on start.

Service is NOT referencing a SdServiceGroup

5

148 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** The HandleId by which the BswM can identify this Server Service Instance.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-147-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: SdServerServiceAutoAvailable could only be set to true, if the SdServer

4

**Link time** –

**Post-build time** –

**Description** Configuration parameter to specify Instance Id of the Service implemented by the

**Description** Defines the value to be used for load balancing priority in the service offer. Lower value

5

149 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Server Service.

<span id="page-148-0"></span>withAuto = true

**Description** Id to identify the service. This is unique for the service interface.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-148-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00129]**

**Parent Container** [SdServerService](#page-147-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Range** 0 .. 65535

**Parameter Name** SdServerServiceLoadBalancingPriority

means higher priority.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00011] Parameter Name** SdServerServiceInstanceId

**Parent Container** [SdServerService](#page-147-1)

**Type** EcucIntegerParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00009] Parameter Name** SdServerServiceId **Parent Container** [SdServerService](#page-147-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

4

**Description** Defines the value to be used for load balancing weight in the service offer. Higher value

means higher probability to be chosen.

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00130]**

**Parent Container** [SdServerService](#page-147-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00069]**

**Parent Container** [SdServerService](#page-147-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967294

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** SdServerServiceMinorVersion

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00068]**

**Parent Container** [SdServerService](#page-147-1)

**Type** EcucIntegerParamDef

**Parameter Name** SdServerServiceMajorVersion

**Description** Major version number of the Service as used in SD Entries.

**Description** Minor version number of the Service as used e.g. in Offer Service entries.

**Parameter Name** SdServerServiceLoadBalancingWeight

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-149-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-149-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

150 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**SWS Item [ECUC\_SD\_00126]**

**Parent Container** [SdServerService](#page-147-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_SD\_00086] Parameter Name** SdServerServiceTimerRef

**Parent Container** [SdServerService](#page-147-1)

**Type** Reference to [SdServerTimer](#page-162-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_SD\_00088] Parameter Name** SdServerServiceTcpRef **Parent Container** [SdServerService](#page-147-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SdServerCapabilityRecordMatchCalloutRef

**Type** Reference to [SdCapabilityRecordMatchCallout](#page-120-1)

**Description** Reference to a SdCapabilityRecordMatchCallout, The referenced SdCapabilityRecord

CapabilityRecord elements.

**Description** Reference to SoAdSocketConnectionGroup used for methods.

**Description** The reference of the SdServerTimer container for this service.

offers of this service.

**Type** Reference to SoAdSocketConnectionGroup

MatchCallout is invoked to determine whether the configuration options contained in the entries of a received SD message match the server's configured SdServer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

151 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

This is used to access the local IP address and port for building the endpoint option for

This is used to access the local IP address and port for building the endpoint option for

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Ins=JPEG,MPEG2,MPEG4")

data path for the methods provided by the service.

conveying additional information about the named service. The following use cases are supported: 1) Key present, with no value (e.g. "passreq" – password required for this service) 2) Key present, with empty value (e.g. "PlugIns=" server supports plugins, but none are presently installed) 3) Key present, with non-empty value (e.g. "Plug

[SdEventHandler](#page-154-1) 0..\* Container Element for representing an EventGroup as part of the

[SdProvidedMethods](#page-161-2) 0..1 Container element for representing the needed elements of the

[SdServerCapabilityRecord](#page-161-3) 0..\* Sd uses capability records to store arbitrary name/value pairs

5

152 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Service Instance.

**SWS Item [ECUC\_SD\_00089] Parameter Name** SdServerServiceUdpRef **Parent Container** [SdServerService](#page-147-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_SD\_00136] Parameter Name** SdServiceGroupRef **Parent Container** [SdServerService](#page-147-1)

**Type** Reference to [SdServiceGroup](#page-121-1)

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Reference to SoAdSocketConnectionGroup used for methods.

**Description** Reference to the SdServiceGroupS this SdServerService belongs to.

offers of this service.

**Type** Reference to SoAdSocketConnectionGroup

4

153 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

0..\* This container defines a list of consumers that are allowed to

access this SdServerService. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

[Consumers](#page-165-2)

[SdServerServiceAllowed](#page-165-2)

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

+parameter

+parameter

+destination

+parameter

+parameter

+parameter

+destination

+reference

+parameter

+destination

+reference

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

154 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+subContainer

+reference

+reference

SdServerServiceTcpRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+parameter

+parameter

+reference

+subContainer

+parameter

SdServerServiceTimerRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65534

min = 0 max = 254

min = 0 max = 65535 withAuto = true symbolicNameValue = true

EcucEnumerationLiteralDef

SD\_AF\_INET6: EcucEnumerationLiteralDef

SdIpAddress: EcucStringParamDef

<span id="page-154-1"></span>**Figure 10.10: SdServerService Container2**

**Description** Container Element for representing an EventGroup as part of the Service Instance.

**Description** The EventGroup Id of this EventGroup as a unique identifier of the EventGroup in this

**Pre-compile time** X All Variants

Eventgroup ID 0x0000 is reserved.

**Link time** –

**Post-build time** –

5

155 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Description** The HandleId by which the BswM can identify this EventGroup.

service. This identifier is used for EventGroup entries as well. Please note, that the

+parameter

+parameter

SdIpAddressType:

EcucEnumerationParamDef SD\_AF\_INET:

+literal

+literal

SdServerService: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdServerServiceAllowedConsumers: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-154-0"></span>**10.2.18 SdEventHandler**

**Configuration Parameters**

**SWS Item [ECUC\_SD\_00055] Container Name** SdEventHandler **Parent Container** [SdServerService](#page-147-1)

**SWS Item [ECUC\_SD\_00061]**

**Type** EcucIntegerParamDef

**Parent Container** [SdEventHandler](#page-154-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00112] Parameter Name** SdEventHandlerHandleId

**Parent Container** [SdEventHandler](#page-154-1)

**Parameter Name** SdEventHandlerEventGroupId

4

**Pre-compile time** X All Variants

SWS\_SD\_00754) that triggers the Server to change the transmission of events via the

If configured to 1 the first client and all further subscribed clients will be served via the Eventhandler Multicast connection as configured in SdMulticastEventSoConRef. If configured to n up to n-1 clients with different endpoint information will be served via Consumed Evengroup unicast connections and Consumed Eventgroup multicast connections. As soon as the number of subscribed clients with different endpoint information reaches n, then all subscribed clients are served via the Eventhandler

If configured to 0 only Consumed Evengroup unicast connections and Consumed

Multicast connection as configured in SdMulticastEventSoConRef.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This does not influence the handling of initial events.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Specifies the number of subscribed clients with different endpoint information (see

Eventgroup multicast connections will be used.

Eventhandler Multicast connection.

**Description** The reference of the SdServerTimer container for this EventGroup.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

156 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

withAuto = true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00113] Parameter Name** SdEventHandlerTimerRef

**Type** Reference to [SdServerTimer](#page-162-1)

**Parent Container** [SdEventHandler](#page-154-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_SD\_00097]**

**Parent Container** [SdEventHandler](#page-154-1)

**Parameter Name** SdEventHandlerMulticastThreshold

4

[SdEventHandlerMulticast](#page-157-1) 0..1 The subcontainer including the Routing Group for Activation of

[SdEventHandlerTcp](#page-159-1) 0..1 The subcontainer including the Routing Groups for Activation

[SdEventHandlerUdp](#page-160-1) 0..1 The subcontainer including the Routing Groups for Activation

157 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

Events sent over Multicast.

Group Ack entry.

subscription).

before subscription).

The activation ref is also being used for identification of the related Socket Connection in order to find the Multicast Address used in the Multicast Option referenced by the Subscribe Event

The activation ref (or triggering ref if no activation ref exists) is also being used for identification of the related socket connections in order to find the related client by iterating the Sd EventHandlerTcp elements (remote address statically configured or automatically set by opening TCP connection before

The activation ref (or triggering ref if no activation ref exists) is also being used for identification of the related socket connections in order to set the remote address (either unicast address or multicast address) of the client or find the related client by iterating the SdEventHandlerUdp elements (remote address statically configured or automatically set by method call

and Trigger Transmit for Events sent over TCP.

and Trigger Transmit for Events sent over UDP.

SdEventTriggeringRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

SdEventActivationRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

SdMulticastEventSoConRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

SdEventHandler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> SdServerTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+reference

+reference

+reference +reference

+reference

+reference

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+destination

SoAdSocketId: EcucIntegerParamDef

SoAdSocketConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SdEventHandlerEventGroupId: EcucIntegerParamDef

SdEventHandlerTimerRef: EcucReferenceDef

**Figure 10.11: SdEventHandler Container**

<span id="page-157-1"></span>5

158 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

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

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65534

+reference

<span id="page-157-0"></span>**10.2.19 SdEventHandlerMulticast**

**SWS Item [ECUC\_SD\_00094] Container Name** SdEventHandlerMulticast

**Parent Container** [SdEventHandler](#page-154-1)

+parameter

+parameter

+parameter

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535

4

The activation ref is also being used for identification of the related Socket Connection in order to find the Multicast Address used in the Multicast Option referenced by the

client (start sending events after subscribe). This is usually equal to the SdEvent

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** The subcontainer including the Routing Group for Activation of Events sent over

**Description** Reference to a SoAdRoutingGroup for activation of the data path for a subscribed

ActivationRef referenced by SdEventHandlerUdp

**Description** Reference to the SoAdSocketConnection representing the Eventhandler Multicast data

159 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

Subscribe EventGroup Ack entry.

Multicast.

**Type** Symbolic name reference to SoAdRoutingGroup

path (UDP).

**Type** Symbolic name reference to SoAdSocketConnection

**Configuration Parameters**

**SWS Item [ECUC\_SD\_00096] Parameter Name** SdEventActivationRef **Parent Container** [SdEventHandlerMulticast](#page-157-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_SD\_00118] Parameter Name** SdMulticastEventSoConRef **Parent Container** [SdEventHandlerMulticast](#page-157-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-159-0"></span>**10.2.20 SdEventHandlerTcp**

**Configuration Parameters**

**SWS Item [ECUC\_SD\_00093] Container Name** SdEventHandlerTcp **Parent Container** [SdEventHandler](#page-154-1)

**SWS Item [ECUC\_SD\_00096] Parameter Name** SdEventActivationRef **Parent Container** [SdEventHandlerTcp](#page-159-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_SD\_00095] Parameter Name** SdEventTriggeringRef **Parent Container** [SdEventHandlerTcp](#page-159-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** The subcontainer including the Routing Groups for Activation and Trigger Transmit for

**Description** Reference to a SoAdRoutingGroup for activation of the data path for a subscribed

**Description** Reference to a SoAdRoutingGroup that is used for triggered transmit. Triggering is

ActivationRef referenced by SdEventHandlerUdp

The activation ref (or triggering ref if no activation ref exists) is also being used for identification of the related socket connections in order to find the related client by iterating the SdEventHandlerTcp elements (remote address statically configured or

client (start sending events after subscribe). This is usually equal to the SdEvent

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

needed to sent out initial events on the server side after a client got subscribed.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

160 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

automatically set by opening TCP connection before subscription).

<span id="page-159-1"></span>Events sent over TCP.

**Type** Symbolic name reference to SoAdRoutingGroup

**Type** Symbolic name reference to SoAdRoutingGroup

<span id="page-160-0"></span>**10.2.21 SdEventHandlerUdp**

**Configuration Parameters**

**SWS Item [ECUC\_SD\_00092] Container Name** SdEventHandlerUdp **Parent Container** [SdEventHandler](#page-154-1)

**SWS Item [ECUC\_SD\_00096] Parameter Name** SdEventActivationRef **Parent Container** [SdEventHandlerUdp](#page-160-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_SD\_00095] Parameter Name** SdEventTriggeringRef **Parent Container** [SdEventHandlerUdp](#page-160-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** The subcontainer including the Routing Groups for Activation and Trigger Transmit for

automatically set by method call before subscription).

**Description** Reference to a SoAdRoutingGroup for activation of the data path for a subscribed

**Description** Reference to a SoAdRoutingGroup that is used for triggered transmit. Triggering is

ActivationRef referenced by SdEventHandlerUdp

The activation ref (or triggering ref if no activation ref exists) is also being used for identification of the related socket connections in order to set the remote address (either unicast address or multicast address) of the client or find the related client by iterating the SdEventHandlerUdp elements (remote address statically configured or

client (start sending events after subscribe). This is usually equal to the SdEvent

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

needed to sent out initial events on the server side after a client got subscribed.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

161 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

<span id="page-160-1"></span>Events sent over UDP.

**Type** Symbolic name reference to SoAdRoutingGroup

**Type** Symbolic name reference to SoAdRoutingGroup

<span id="page-161-0"></span>**10.2.22 SdProvidedMethods**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** –

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

<span id="page-161-1"></span>**10.2.23 SdServerCapabilityRecord**

**SWS Item [ECUC\_SD\_00032] Container Name** SdServerCapabilityRecord

**Parent Container** [SdServerService](#page-147-1)

**SWS Item [ECUC\_SD\_00033]**

**Type** EcucStringParamDef

**Parameter Name** SdServerCapabilityRecordKey **Parent Container** [SdServerCapabilityRecord](#page-161-3) **Description** Defines a CapabilityRecord key.

**SWS Item [ECUC\_SD\_00087] Container Name** SdProvidedMethods **Parent Container** [SdServerService](#page-147-1)

**SWS Item [ECUC\_SD\_00090]**

**Parent Container** [SdProvidedMethods](#page-161-2)

**Parameter Name** SdServerServiceActivationRef

**Description** Container element for representing the needed elements of the data path for the methods provided by the service.

**Description** Reference to a SoAdRoutingGroup to activated and deactivate the data path for

**Description** Sd uses capability records to store arbitrary name/value pairs conveying additional information about the named service.

5

162 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

password required for this service)

presently installed)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-161-3"></span>The following use cases are supported: 1) Key present, with no value (e.g. "passreq" –

2) Key present, with empty value (e.g. "PlugIns=" server supports plugins, but none are

3) Key present, with non-empty value (e.g. "PlugIns=JPEG,MPEG2,MPEG4")

<span id="page-161-2"></span>methods of the service.

**Type** Symbolic name reference to SoAdRoutingGroup

4

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This container specifies all timers used by the Service Discovery module for Server

**Description** Max value in [s] to delay randomly the first offer. This parameter is mandatory for

5

163 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00035] Container Name** SdServerTimer **Parent Container** [SdInstance](#page-122-1)

**SWS Item [ECUC\_SD\_00039]**

**Type** EcucFloatParamDef

**Parent Container** [SdServerTimer](#page-162-1)

**Multiplicity** 0..1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true

**Parameter Name** SdServerTimerInitialOfferDelayMax

<span id="page-162-1"></span>Services.

ServerService.

**Value Configuration Class**

**No Included Containers**

<span id="page-162-0"></span>**10.2.24 SdServerTimer**

**Configuration Parameters**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00034]**

**Type** EcucStringParamDef

**Parameter Name** SdServerCapabilityRecordValue **Parent Container** [SdServerCapabilityRecord](#page-161-3)

**Description** Defines the corresponding CapabilityRecord value.

**Value Configuration Class**

4

**Description** Min value in [s] to delay randomly the first offer. This parameter is mandatory for Server

**Description** The base delay in [s] for offer repetitions. Successive offers have an exponential back

mandatory for ServerService.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

off delay (1x base delay, 2x base delay, 4x base delay, ...). This parameter is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

164 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_SD\_00038]**

**Type** EcucFloatParamDef

**Parent Container** [SdServerTimer](#page-162-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_SD\_00041]**

**Type** EcucFloatParamDef

**Parent Container** [SdServerTimer](#page-162-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** SdServerTimerInitialOfferDelayMin

Service.

**Parameter Name** SdServerTimerInitialOfferRepetitionBaseDelay

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_SD\_00040]**

**Type** EcucIntegerParamDef

**Parent Container** [SdServerTimer](#page-162-1)

**Multiplicity** 0..1

**Range** 0 .. 10 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_SD\_00076]**

**Type** EcucFloatParamDef

**Parent Container** [SdServerTimer](#page-162-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_SD\_00114]**

**Type** EcucFloatParamDef

**Parent Container** [SdServerTimer](#page-162-1)

**Multiplicity** 1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Parameter Name** SdServerTimerRequestResponseMaxDelay

**Parameter Name** SdServerTimerOfferCyclicDelay

ServerService.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SdServerTimerInitialOfferRepetitionsMax

ServerService.

**Description** Configure the maximum amount of offer repetition. This parameter is mandatory for

**Description** Interval between cyclic offers in the main phase. This parameter is mandatory for

**Description** Maximum allowable response delay to entries received by multicast in seconds.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

165 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**Description** Minimum allowable response delay to entries received by multicast in seconds.

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_SD\_00115]**

**Type** EcucFloatParamDef

**Parent Container** [SdServerTimer](#page-162-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_SD\_00037] Parameter Name** SdServerTimerTTL **Parent Container** [SdServerTimer](#page-162-1)

**Description** Time to live for offer service.

<span id="page-165-0"></span>**10.2.25 SdServerServciceAllowedConsumers**

**Container Name** SdServerServiceAllowedConsumers

Service.

**Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**SWS Item [ECUC\_Sd\_00155]**

**Parent Container** [SdServerService](#page-147-1)

**Post-Build Variant Multiplicity** true

**Type** EcucIntegerParamDef

**Range** 1 .. 16777215

**Scope / Dependency** scope: ECU

**Parameter Name** SdServerTimerRequestResponseMinDelay

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-165-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Description** This container defines a list of consumers that are allowed to access this SdServer

<span id="page-165-2"></span>5

166 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

4

**Description** This parameter defines the IP Address of the remote communication partner.

**Link time** –

**Post-build time** –

**Description** This parameter defines the IP version that is used for communication with the remote

SD\_AF\_INET IPv4 address

SD\_AF\_INET6 IPv6 address

<span id="page-166-1"></span>5

167 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

communication partner. **Tags:** atp.Status=draft

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

**Range**

**Value Configuration Class**

**SWS Item [ECUC\_Sd\_00148] Parameter Name** SdIpAddress

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Sd\_00149] Parameter Name** SdIpAddressType

**Parent Container** [SdServerServiceAllowedConsumers](#page-165-2)

**Type** EcucEnumerationParamDef

<span id="page-166-0"></span>**10.2.26 SdClientServciceAllowedProvider**

**Container Name** SdClientServiceAllowedProvider

**SWS Item [ECUC\_Sd\_00147]**

**Parent Container** [SdClientService](#page-124-2)

**Parent Container** [SdServerServiceAllowedConsumers](#page-165-2)

**Post-build time** X VARIANT-POST-BUILD

4

**Description** This parameter defines the IP Address of the remote communication partner.

**Link time** –

**Post-build time** –

**Description** This parameter defines the IP version that is used for communication with the remote

SD\_AF\_INET IPv4 address

SD\_AF\_INET6 IPv6 address

168 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

communication partner. **Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** The container defines the allowed provider for this ClientService. **Tags:** atp.Status=draft

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

**Range**

**Value Configuration Class**

**SWS Item [ECUC\_Sd\_00148] Parameter Name** SdIpAddress

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Sd\_00149] Parameter Name** SdIpAddressType

**Parent Container** [SdClientServiceAllowedProvider](#page-166-1)

**Type** EcucEnumerationParamDef

**Parent Container** [SdClientServiceAllowedProvider](#page-166-1)

**Multiplicity Configuration Class**

**Configuration Parameters**

EcucFloatParamDef

SdServerTimerInitialOfferRepetitionsMax: EcucIntegerParamDef

SdServerTimerTTL: EcucIntegerParamDef

SdServerTimerRequestResponseMaxDelay: EcucFloatParamDef

min = 1 max = 16777215

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 10 lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = 1 SdServerTimerInitialOfferDelayMax:

+parameter

+parameter

SdServerTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> SdServerTimerRequestResponseMinDelay: EcucFloatParamDef

**Figure 10.12: SdServerTimer Container**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

169 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

SdServerTimerOfferCyclicDelay: EcucFloatParamDef

SdServerTimerInitialOfferDelayMin: EcucFloatParamDef

SdServerTimerInitialOfferRepetitionBaseDelay: EcucFloatParamDef

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

<span id="page-168-0"></span>**10.3 Published Information**

+parameter

+parameter

min = 0 lowerMultiplicity = 0

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-169-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

[91011\]](#page-95-3)

**AUTOSAR Release R23-11**

<span id="page-169-2"></span>**A.1.1 Added Specification Items in R23-11**

<span id="page-169-3"></span>**A.1.2 Changed Specification Items in R23-11**

<span id="page-169-4"></span>**A.1.3 Deleted Specification Items in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-169-1"></span>**A.1 Traceable item history of this document according to**

[\[SWS\\_Sd\\_00107\]](#page-81-4) [\[SWS\\_Sd\\_00114\]](#page-80-2) [\[SWS\\_Sd\\_00117\]](#page-84-5) [\[SWS\\_Sd\\_00118\]](#page-85-6) [\[SWS\\_-](#page-88-3) [Sd\\_00119\]](#page-88-3) [\[SWS\\_Sd\\_00124\]](#page-88-4) [\[SWS\\_Sd\\_00129\]](#page-95-4) [\[SWS\\_Sd\\_00130\]](#page-96-2) [\[SWS\\_Sd\\_00133\]](#page-97-2) [\[SWS\\_Sd\\_00134\]](#page-98-1) [\[SWS\\_Sd\\_00405\]](#page-85-7) [\[SWS\\_Sd\\_00409\]](#page-90-1) [\[SWS\\_Sd\\_00412\]](#page-92-2) [\[SWS\\_-](#page-89-1) [Sd\\_00496\]](#page-89-1) [\[SWS\\_Sd\\_00550\]](#page-85-8) [\[SWS\\_Sd\\_00551\]](#page-86-3) [\[SWS\\_Sd\\_00552\]](#page-86-4) [\[SWS\\_Sd\\_00553\]](#page-86-5) [\[SWS\\_Sd\\_00560\]](#page-91-2) [\[SWS\\_Sd\\_00690\]](#page-84-6) [\[SWS\\_Sd\\_00742\]](#page-81-5) [\[SWS\\_Sd\\_00762\]](#page-15-5) [\[SWS\\_-](#page-76-2) [Sd\\_00763\]](#page-76-2) [\[SWS\\_Sd\\_00764\]](#page-76-3) [\[SWS\\_Sd\\_00765\]](#page-76-4) [\[SWS\\_Sd\\_00766\]](#page-76-5) [\[SWS\\_Sd\\_00767\]](#page-76-6) [\[SWS\\_Sd\\_00768\]](#page-76-7) [\[SWS\\_Sd\\_00769\]](#page-76-8) [\[SWS\\_Sd\\_00780\]](#page-76-9) [\[SWS\\_Sd\\_00781\]](#page-77-3) [\[SWS\\_-](#page-77-4) [Sd\\_00782\]](#page-77-4) [\[SWS\\_Sd\\_00783\]](#page-77-5) [\[SWS\\_Sd\\_00784\]](#page-77-6) [\[SWS\\_Sd\\_00785\]](#page-77-2) [\[SWS\\_Sd\\_00786\]](#page-78-1) [\[SWS\\_Sd\\_00787\]](#page-78-2) [\[SWS\\_Sd\\_00788\]](#page-78-3) [\[SWS\\_Sd\\_00789\]](#page-78-4) [\[SWS\\_Sd\\_00790\]](#page-78-5) [\[SWS\\_-](#page-78-6) [Sd\\_00791\]](#page-78-6) [\[SWS\\_Sd\\_00792\]](#page-79-0) [\[SWS\\_Sd\\_00793\]](#page-79-1) [\[SWS\\_Sd\\_00794\]](#page-79-2) [\[SWS\\_Sd\\_00795\]](#page-79-3) [\[SWS\\_Sd\\_00796\]](#page-79-4) [\[SWS\\_Sd\\_00797\]](#page-80-3) [\[SWS\\_Sd\\_00798\]](#page-80-4) [\[SWS\\_Sd\\_00799\]](#page-35-2) [\[SWS\\_-](#page-36-1) [Sd\\_00800\]](#page-36-1) [\[SWS\\_Sd\\_91001\]](#page-99-2) [\[SWS\\_Sd\\_91002\]](#page-87-7) [\[SWS\\_Sd\\_91003\]](#page-92-3) [\[SWS\\_Sd\\_91006\]](#page-93-2) [\[SWS\\_Sd\\_91007\]](#page-93-3) [\[SWS\\_Sd\\_91008\]](#page-87-8) [\[SWS\\_Sd\\_91009\]](#page-87-3) [\[SWS\\_Sd\\_91010\]](#page-94-1) [\[SWS\\_Sd\\_-](#page-95-3)

[\[SWS\\_Sd\\_00352\]](#page-63-1) [\[SWS\\_Sd\\_00365\]](#page-65-0) [\[SWS\\_Sd\\_00448\]](#page-28-5) [\[SWS\\_Sd\\_00453\]](#page-58-0) [\[SWS\\_-](#page-63-2) [Sd\\_00464\]](#page-63-2) [\[SWS\\_Sd\\_00488\]](#page-47-2) [\[SWS\\_Sd\\_00489\]](#page-47-3) [\[SWS\\_Sd\\_00721\]](#page-66-1) [\[SWS\\_Sd\\_00730\]](#page-66-3)

[SWS\_SD\_00107] [SWS\_SD\_00117] [SWS\_SD\_00118] [SWS\_SD\_00119] [SWS\_- SD\_00124] [SWS\_SD\_00129] [SWS\_SD\_00130] [SWS\_SD\_00133] [SWS\_SD\_- 00134] [SWS\_SD\_00405] [SWS\_SD\_00409] [SWS\_SD\_00412] [SWS\_SD\_00496] [SWS\_SD\_00550] [SWS\_SD\_00551] [SWS\_SD\_00552] [SWS\_SD\_00553] [SWS\_- SD\_00560] [SWS\_SD\_00690] [SWS\_SD\_00742] [SWS\_SD\_91001] [SWS\_SD\_- 91002] [SWS\_SD\_91003] [SWS\_SD\_91006] [SWS\_SD\_91007] [SWS\_SD\_91008]

170 of 170 Document ID 616: AUTOSAR\_CP\_SWS\_ServiceDiscovery

[\[SWS\\_Sd\\_00731\]](#page-70-0) [\[SWS\\_Sd\\_00732\]](#page-54-0) [\[SWS\\_Sd\\_00733\]](#page-56-1) [\[SWS\\_Sd\\_00737\]](#page-25-1)

[SWS\_Sd\_00037] [SWS\_Sd\_00319] [SWS\_Sd\_00376] [SWS\_Sd\_00604]