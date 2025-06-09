**Document Title** Specification of Firewall for

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1084

Classic Platform

**Document Change History**

1 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-13-0) 14

[7.1 Overview](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Module handling](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.1 Initialization](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.2 Timing Related Functionality](#page-15-0) . . . . . . . . . . . . . . . . . . 16 [7.3 Network packet inspection](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3.1 Stateless packet inspection](#page-16-0) . . . . . . . . . . . . . . . . . . . 17 [7.3.1.1 Inspection of not modeled protocols](#page-17-0) . . . . . . . . . 18 [7.3.2 Stateful packet inspection](#page-18-0) . . . . . . . . . . . . . . . . . . . . 19 [7.3.3 Deep packet inspection](#page-19-0) . . . . . . . . . . . . . . . . . . . . . 20 [7.3.3.1 SOME/IP](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.3.2 DDS](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.3.3 DoIP](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.3.4 Generic inspection](#page-22-0) . . . . . . . . . . . . . . . . . . . 23

[7.4 Network packet filtering](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.4.1 Allowlists and Blocklists](#page-22-2) . . . . . . . . . . . . . . . . . . . . . 23 [7.4.2 Rate limiting](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.4.3 State dependent filtering](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [7.5 Firewall interaction with the switch](#page-24-1) . . . . . . . . . . . . . . . . . . . . . 25 [7.5.1 Packet inspection by AUTOSAR firewall module](#page-26-0) . . . . . . . 27 [7.5.2 Network packets blocked by the switch core](#page-27-0) . . . . . . . . . . 28 [7.5.2.1 SEvs on protocol level](#page-27-1) . . . . . . . . . . . . . . . . . 28 [7.5.2.2 Switch firewall rule counting statistics SEv](#page-27-2) . . . . . . 28 [7.5.3 Management of firewall rules in the switch core](#page-29-0) . . . . . . . . 30 [7.6 Security Events](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.6.1 SEvs raised by the firewall](#page-29-2) . . . . . . . . . . . . . . . . . . . 30 [7.6.2 Raising SEvs](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 36

3 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

[2.1 Acronyms](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Abbreviations](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Known Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[7.7 Error Classification](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.7.1 Development Errors](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . 39 [7.7.2 Runtime Errors](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.7.3 Transient Faults](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.7.4 Production Errors](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.7.5 Extended Production Errors](#page-39-3) . . . . . . . . . . . . . . . . . . . 40

[8 API specification](#page-40-0) 41

[9 Sequence diagrams](#page-47-0) 48

[10 Configuration specification](#page-48-0) 49

4 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

[10.1 How to read this chapter](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.2 Containers and configuration parameters](#page-48-2) . . . . . . . . . . . . . . . . . 49 [10.2.1 FirewallGeneral](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.2.2 Connection to BswM](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . 53 [10.2.3 Filter Rules](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [10.2.3.1 Data link layer configuration](#page-61-0) . . . . . . . . . . . . . . 62 [10.2.3.2 IPv4 configuration](#page-66-0) . . . . . . . . . . . . . . . . . . . 67 [10.2.3.3 IPv6 configuration](#page-74-0) . . . . . . . . . . . . . . . . . . . 75 [10.2.3.4 ICMP configuration](#page-77-0) . . . . . . . . . . . . . . . . . . . 78 [10.2.3.5 TCP configuration](#page-79-0) . . . . . . . . . . . . . . . . . . . 80 [10.2.3.6 UDP configuration](#page-84-0) . . . . . . . . . . . . . . . . . . . 85 [10.2.3.7 SOME/IP configuration](#page-86-0) . . . . . . . . . . . . . . . . . 87 [10.2.3.8 SOME/IP-SD configuration](#page-93-0) . . . . . . . . . . . . . . 94

[9.1 Switch core filter rule extraction](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . 48 [9.2 Switch core filter rule counter statistics](#page-47-2) . . . . . . . . . . . . . . . . . . 48 [9.3 Switch core filter rule management](#page-47-3) . . . . . . . . . . . . . . . . . . . . 48

[8.1 Imported types](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.2 Type definitions](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.2.1 ConfigType](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.2.2 InspectionResultType](#page-40-4) . . . . . . . . . . . . . . . . . . . . . . 41 [8.3 Function definitions](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.3.1 Init](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.3.2 GetVersionInfo](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.3.3 InspectPacket](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.3.4 SetFirewallState](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.4 Callback notifications](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.4.1 StreamHandleIdxStatistics](#page-43-2) . . . . . . . . . . . . . . . . . . . 44 [8.4.2 StreamHandleIdxConfiguration](#page-44-0) . . . . . . . . . . . . . . . . . 45 [8.5 Scheduled functions](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.5.1 MainFunction](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.6 Expected interfaces](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.6.1 Mandatory interfaces](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . 46 [8.6.2 Optional interfaces](#page-45-3) . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.6.3 Configurable interfaces](#page-46-0) . . . . . . . . . . . . . . . . . . . . . 47 [8.7 Service Interfaces](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47

[10.2.3.9 DDS configuration](#page-96-0) . . . . . . . . . . . . . . . . . . . 97 [10.2.3.10 DoIP configuration](#page-102-0) . . . . . . . . . . . . . . . . . . . 103 [10.2.3.11 Payload Byte Pattern configuration](#page-108-0) . . . . . . . . . . 109 [10.2.4 Switch bucket counting mechanism](#page-110-0) . . . . . . . . . . . . . . 111 [10.2.5 Security Events](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . 113 [10.3 Published Information](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 120

[A Not applicable requirements](#page-120-0) 121

[B Change history of AUTOSAR traceable items](#page-121-0) 122

5 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

[to AUTOSAR Release 23-11](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . 122 [B.1.1 Added Specification Items in R23-11](#page-121-2) . . . . . . . . . . . . . . 122 [B.1.2 Changed Specification Items in R23-11](#page-122-0) . . . . . . . . . . . . 123 [B.1.3 Deleted Specification Items in R23-11](#page-122-1) . . . . . . . . . . . . . 123

[B.1 Constraint and Specification Item History of this document according](#page-121-1)

<span id="page-5-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module Firewall.

This specification describes the functionality, API and the configuration for the AU-

The Firewall filters network traffic based on pre-defined firewall rules to protect the host from malicious messages. To this end, the Firewall supports stateless packet inspection, stateful packet inspection and deep packet inspection. Additionally, the Firewall offers interfaces to adapt the Firewall rule configuration during runtime, e.g. to

The Firewall also supports deployment scenarios directly on the switch: A Classic AUTOSAR stack can be deployed on a smart switch (containing a dedicated CPU), where the Firewall module can filter messages on network level rather than host level. The Firewall supports interfaces to the switch core to leverage hardware-accelerated

6 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

adapt for different vehicle states or to support Intrusion Prevention Systems.

network packet filtering on the switch core, e.g., by the means of TCAM rules.

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

**Acronym: Description:**

<span id="page-6-1"></span>**2.1 Acronyms**

ule that are not included in the [\[1,](#page-8-3) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the Firewall mod-

Firewall An automotive Ethernet firewall is a network security device that monitors

<span id="page-6-2"></span>Firewall Rule Pattern of expected values for a network packet together with an associated

<span id="page-6-3"></span>Firewall State The Firewall State reflects the current state of the vehicle (e.g. driving, in a

<span id="page-6-4"></span>current vehicle state is active. Allowlist Collection of Firewall Rules where the network packet is allowed in case of a

<span id="page-6-5"></span>Blocklist Collection of Firewall Rules where the network packet is blocked in case of a

<span id="page-6-6"></span>OSI Layer Network layer according to the ISO OSI model as specified in ISO/IEC 7498. **Table 2.1: Acronyms used in the scope of this Document**

7 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

zones).

network packet).

pattern match.

pattern match.

incoming and outgoing network traffic and grants or rejects network access between two or more Electronic Control Units (ECU) or between network zones (e.g. vehicle domain (ADAS, infotainment, diagnostics etc), trusted/non-trusted

action in case a network packet matches the pattern (e.g., block or allow the

diagnostic session, ...) and can be set by a user application. Based on the currently active Firewall State, a specific set of [Firewall Rule](#page-6-2)s matching the

<span id="page-7-0"></span>**2.2 Abbreviations**

**Abbreviation: Description:**

<span id="page-7-6"></span><span id="page-7-1"></span>DoIP Diagnostics over IP EthIf Ethernet Interface

<span id="page-7-9"></span><span id="page-7-2"></span>IdsM IDS Manager IdsR IDS Reporter IP Internet Protocol SEv Security Event

<span id="page-7-8"></span>IDS Intrusion Detection System

<span id="page-7-10"></span><span id="page-7-4"></span>SOME/IP Service oriented Middleware over IP TCAM Ternary content-addressable memory

**Table 2.2: Abbreviations used in the scope of this Document**

8 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

TCP Transmission control protocol UCM Update & Configuration Management

UDP User datagram protocol

<span id="page-7-5"></span><span id="page-7-3"></span>BswM Basic Software Mode Manager DDS Data Distribution Service

<span id="page-7-7"></span>DDS-RTPS DDS Real-Time Publish Subscribe Protocol

<span id="page-8-0"></span>**3 Related documentation**

ing document complement this specification:

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Firewall

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-8-6"></span>[4] General Specification of Basic Software Modules

<https://ieeexplore.ieee.org/document/7428776>

<span id="page-8-9"></span>[7] SOME/IP Service Discovery Protocol Specification

<span id="page-8-10"></span>[8] DDS Interoperability Wire Protocol, Version 2.2 <http://www.omg.org/spec/DDSI-RTPS/2.2>

AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-8-12"></span>[10] Specification of Ethernet Switch Driver

General], which is also valid for the Firewall.

AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-8-11"></span>[9] Road vehicles – Diagnostic communication over Internet Protocol (DoIP) – Part 2: Network and transport layer requirements and services (Release 2019-12)

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-8-6) SWS BSW

9 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-8-4"></span>[2] Requirements on Firewall

<span id="page-8-7"></span>[5] IEEE Standard for Ethernet

<https://www.iso.org>

<span id="page-8-2"></span>**3.2 Related specification**

<span id="page-8-8"></span>[6] SOME/IP Protocol Specification

<span id="page-8-5"></span>[3] System Template

Foundation level.

ration.

<span id="page-8-3"></span>[1] Glossary

This document provides the software specification for the Firewall module. The follow-

• **FO\_RS\_Firewall** [\[2\]](#page-8-4): Requirement specification of the AUTOSAR firewall on

• **CP\_TPS\_SystemTemplate** [\[3\]](#page-8-5): System-level description of the Firewall configu-

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

quired specification for the Firewall.

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

application layer cannot be forwarded to the firewall by EthIf.

No limitation with regards to applicability to specific car domains.

The firewall supports only filtering of ingress traffic. Egress traffic originating from the

11 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-10-1"></span>**4.1 Known Limitations**

<span id="page-11-0"></span>**5 Dependencies to other modules**

The Firewall has connections to the following modules:

blocked network packets.

details)

Switch Drivers in the case of a deployment on a switch.

• **EthIf**: The Firewall inspects and filters Ethernet network packets on the level of the EthIf. The [EthIf](#page-7-1) thus passes incoming and outgoing network packets to the Firewall module and drops them or allows them to pass based on the inspection result. The Firewall uses also the EthIf module to communicate with Ethernet

• **IdsM**: The Firewall module raises Security Events to the [IdsM](#page-7-2) in the case of

• **BswM**: The [BswM](#page-7-3) manages the state of the Firewall (see Chapter [7.4.3](#page-24-0) for more

12 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

[\[CP\\_SWS\\_Fw\\_30005\]](#page-16-3) [\[CP\\_SWS\\_Fw\\_30006\]](#page-16-4) [\[CP\\_SWS\\_Fw\\_30007\]](#page-17-1) [\[CP\\_SWS\\_Fw\\_30008\]](#page-17-2) [\[CP\\_SWS\\_Fw\\_30009\]](#page-17-3) [\[CP\\_SWS\\_Fw\\_30010\]](#page-17-4) [\[CP\\_SWS\\_Fw\\_30011\]](#page-17-5) [\[CP\\_SWS\\_Fw\\_91006\]](#page-42-1)

[\[CP\\_SWS\\_Fw\\_30014\]](#page-18-3) [\[CP\\_SWS\\_Fw\\_91006\]](#page-42-1)

[\[CP\\_SWS\\_Fw\\_30015\]](#page-19-2) [\[CP\\_SWS\\_Fw\\_30016\]](#page-19-3) [\[CP\\_SWS\\_Fw\\_30017\]](#page-19-4) [\[CP\\_SWS\\_Fw\\_30018\]](#page-20-0) [\[CP\\_SWS\\_Fw\\_30019\]](#page-20-1) [\[CP\\_SWS\\_Fw\\_30020\]](#page-20-2) [\[CP\\_SWS\\_Fw\\_30021\]](#page-20-3) [\[CP\\_SWS\\_Fw\\_30022\]](#page-21-2) [\[CP\\_SWS\\_Fw\\_30023\]](#page-21-3) [\[CP\\_SWS\\_Fw\\_30024\]](#page-21-4) [\[CP\\_SWS\\_Fw\\_30025\]](#page-21-5) [\[CP\\_SWS\\_Fw\\_30026\]](#page-22-3)

[\[CP\\_SWS\\_Fw\\_40009\]](#page-24-4) [\[CP\\_SWS\\_Fw\\_40011\]](#page-24-5) [\[CP\\_SWS\\_Fw\\_40012\]](#page-23-5) [\[CP\\_SWS\\_Fw\\_91007\]](#page-43-3)

[\[CP\\_SWS\\_Fw\\_50004\]](#page-28-1) [\[CP\\_SWS\\_Fw\\_50005\]](#page-28-2) [\[CP\\_SWS\\_Fw\\_50006\]](#page-28-3) [\[CP\\_SWS\\_Fw\\_60001\]](#page-31-0) [\[CP\\_SWS\\_Fw\\_60002\]](#page-34-0) [\[CP\\_SWS\\_Fw\\_60003\]](#page-35-1) [\[CP\\_SWS\\_Fw\\_60004\]](#page-35-2) [\[CP\\_SWS\\_Fw\\_60005\]](#page-36-0) [\[CP\\_SWS\\_Fw\\_60006\]](#page-36-1) [\[CP\\_SWS\\_Fw\\_60007\]](#page-37-0) [\[CP\\_SWS\\_Fw\\_60008\]](#page-37-1) [\[CP\\_SWS\\_Fw\\_60009\]](#page-37-2) [\[CP\\_SWS\\_Fw\\_60010\]](#page-37-3) [\[CP\\_SWS\\_Fw\\_60011\]](#page-37-4) [\[CP\\_SWS\\_Fw\\_60012\]](#page-37-5) [\[CP\\_SWS\\_Fw\\_60013\]](#page-37-6) [\[CP\\_SWS\\_Fw\\_60014\]](#page-37-7) [\[CP\\_SWS\\_Fw\\_60015\]](#page-37-8) [\[CP\\_SWS\\_Fw\\_60016\]](#page-38-2) [\[CP\\_SWS\\_Fw\\_60017\]](#page-38-3) [\[CP\\_SWS\\_Fw\\_60018\]](#page-38-4) [\[CP\\_SWS\\_Fw\\_60019\]](#page-38-5) [\[CP\\_SWS\\_Fw\\_60020\]](#page-31-1) [\[CP\\_SWS\\_Fw\\_60021\]](#page-31-2) [\[CP\\_SWS\\_Fw\\_60022\]](#page-31-3) [\[CP\\_SWS\\_Fw\\_60023\]](#page-32-0) [\[CP\\_SWS\\_Fw\\_60024\]](#page-32-1) [\[CP\\_SWS\\_Fw\\_60025\]](#page-32-2) [\[CP\\_SWS\\_Fw\\_60026\]](#page-33-0) [\[CP\\_SWS\\_Fw\\_60027\]](#page-33-1) [\[CP\\_SWS\\_Fw\\_60028\]](#page-33-2) [\[CP\\_SWS\\_Fw\\_60029\]](#page-34-1) [\[CP\\_SWS\\_Fw\\_60030\]](#page-34-2) [\[CP\\_SWS\\_Fw\\_60031\]](#page-34-3) [\[CP\\_SWS\\_Fw\\_60032\]](#page-35-3) [\[CP\\_SWS\\_Fw\\_60033\]](#page-36-2)

[\[CP\\_SWS\\_Fw\\_50001\]](#page-26-1) [\[CP\\_SWS\\_Fw\\_50007\]](#page-29-3) [\[CP\\_SWS\\_Fw\\_50008\]](#page-29-4) [\[CP\\_SWS\\_Fw\\_50009\]](#page-29-5) [\[CP\\_SWS\\_Fw\\_91008\]](#page-43-4) [\[CP\\_SWS\\_Fw\\_91009\]](#page-44-2)

[\[CP\\_SWS\\_Fw\\_91006\]](#page-42-1)

[\[CP\\_SWS\\_Fw\\_40003\]](#page-23-2)

[\[CP\\_SWS\\_Fw\\_40012\]](#page-23-5)

[\[CP\\_SWS\\_Fw\\_61000\]](#page-30-0)

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

<span id="page-12-2"></span>**[FO\_RS\_Fw\_00001]** Stateless filtering of network traffic [\[CP\\_SWS\\_Fw\\_30003\]](#page-16-1) [\[CP\\_SWS\\_Fw\\_30004\]](#page-16-2)

<span id="page-12-3"></span>**[FO\_RS\_Fw\_00002]** Stateful filtering of network traffic [\[CP\\_SWS\\_Fw\\_30012\]](#page-18-1) [\[CP\\_SWS\\_Fw\\_30013\]](#page-18-2)

<span id="page-12-5"></span>**[FO\_RS\_Fw\_00004]** Allow list and block list configuration [\[CP\\_SWS\\_Fw\\_40001\]](#page-22-4) [\[CP\\_SWS\\_Fw\\_40002\]](#page-23-1)

<span id="page-12-6"></span><span id="page-12-1"></span>**[FO\_RS\_Fw\_00005]** Rule-Based filtering of network traffic [\[CP\\_SWS\\_Fw\\_30001\]](#page-15-2) [\[CP\\_SWS\\_Fw\\_30002\]](#page-16-5) **[FO\_RS\_Fw\_00006]** Rate Limiting [\[CP\\_SWS\\_Fw\\_40004\]](#page-23-3) [\[CP\\_SWS\\_Fw\\_40005\]](#page-23-4)

<span id="page-12-7"></span>**[FO\_RS\_Fw\_00007]** State-dependent Filtering [\[CP\\_SWS\\_Fw\\_40007\]](#page-24-2) [\[CP\\_SWS\\_Fw\\_40008\]](#page-24-3)

<span id="page-12-9"></span>**[FO\_RS\_Fw\_00008]** Raising of security Alerts [\[CP\\_SWS\\_Fw\\_50002\]](#page-27-3) [\[CP\\_SWS\\_Fw\\_50003\]](#page-28-0)

<span id="page-12-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

<span id="page-12-4"></span>**[FO\_RS\_Fw\_00003]** Deep Packet Inspection of network traffic

<span id="page-12-8"></span>**[FO\_RS\_Fw\_00011]** Hardware-Accelerated Filtering Support

<span id="page-12-10"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[CP\\_SWS\\_Fw\\_91000\]](#page-38-6)

**Table 6.1: RequirementsTracing**

13 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Requirement Description Satisfied by**

<span id="page-13-0"></span>**7 Functional specification**

The AUTOSAR basic software module Firewall serves as an additional security layer that inspects network traffic and filters it based on a given rule set. The general behavior of a Firewall can be described as follows: The Firewall manages a list of expected network packet patterns, where each pattern is associated with a respective action (e.g. allow or block the network packet). The combination of network packet pattern and action is called a [FirewallRule](#page-57-0). For every network packet that passes the network stack (ingress and egress), the Firewall compares the network packet against the list of patterns. In case of a pattern match, the Firewall carries out the action associated with the pattern. If no pattern matches (no-match case), the Firewall carries out a

#1 Network packet pattern Firewall action

Network packet

Network packet pattern

Network packet pattern

#2 Firewall action

Pattern match

#3 Firewall action

**Figure 7.1: Pattern matching mechanism**

The Firewall interfaces with the EthIf/LSDpuR to receive network packets. After inspection, the Firewall returns the inspection result and the EthIf/LSDpuR blocks or allows the network packet based on the result. The [FirewallRule](#page-57-0)s are generally static, but the Firewall offers a mechanism to dynamically enable/disable [FirewallRule](#page-57-0)s during runtime: The Firewall is connected to the [BswM](#page-7-3), which switches the [Firewall](#page-6-3) [State](#page-6-3) to allow for dynamic firewall behavior based on the current vehicle state (e.g. driving, parking, in a diagnostic session). More details can be found in Section [7.4.3.](#page-24-0) Furthermore, the Firewall supports also the intrusion detection system by raising security events. The integration of the Firewall into the AUTOSAR stack can hence be

14 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

Pattern no-match

Default Firewall action

<span id="page-13-1"></span>**7.1 Overview**

default action.

represented as follows:

**Figure 7.2: Integration of the Firewall module into the AUTOSAR stack**

The Firewall also supports scenarios where an AUTOSAR stack is directly deployed on a smart switch (containing a dedicated programmable CPU). In this case, the Firewall can be employed to filter network traffic directly on the switch, thus protecting directly the in-vehicle network. This deployment scenario and its implications is described in

• Sec. [7.3](#page-15-1) describes the network packet inspection, i.e. the pattern-matching part

• Sec. [7.4](#page-22-1) describes the filtering aspect if the Firewall, i.e. which actions to carry out in case of a pattern match. This section also contains the use-cases of rate

• Sec. [7.5](#page-24-1) describes the deployment scenario of a Firewall on a smart switch

The Firewall module is initialized via Fw\_Init. Except for Fw\_GetVersionInfo and Fw\_Init, the API functions of the Firewall module may only be called after the mod-

15 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

detail in Section [7.5.](#page-24-1)

This chapter is structured as follows:

of the [FirewallRule](#page-57-0)s

<span id="page-14-0"></span>**7.2 Module handling**

ule has been properly initialized.

<span id="page-14-1"></span>**7.2.1 Initialization**

• Sec. [7.2](#page-14-0) describes the handling of the Firewall module

limiting and filtering based on the vehicle state

• Sec. [7.7](#page-38-0) describes errors raised by the Firewall

• Sec. [7.6](#page-29-1) describes the security events raised by the Firewall

The Firewall follows the specification from the CP\_SWS\_BSWGeneral [\[4\]](#page-8-6) with regards to the module initialization, especially SWS\_BSW\_00071, SWS\_BSW\_00243

To be able to handle asynchronous calls correctly, the Firewall module is triggered

The Firewall manages a list of firewall rules, which consist of an expected network packet pattern and actions to be carried out in case of a pattern match. The firewall rules are modeled as [FirewallRule](#page-57-0)s in the AUTOSAR methodology. For every network packet that passes the network stack, the firewall compares the network packet with all configured expected patterns and carries out the action associated with the [FirewallRule](#page-57-0) in case of a pattern match. The [FirewallRule](#page-57-0)s are ordered based on the Metamodel configuration and the firewall shall iterate through the [Firewall-](#page-57-0)

<span id="page-15-2"></span>**[CP\_SWS\_Fw\_30001]**{DRAFT} dUpon invocation of Fw\_InspectPacket, the firewall shall inspect network packet received via the DataPtr and compare it against the ordered list of expected patterns defined in [FirewallRule](#page-57-0)s. In case of a pattern match, the firewall stops with the comparison against the expected patterns and carries out the

• **Stateless filtering:** Inspection of field values (e.g. header fields) and comparison

• **Stateful filtering:** Filtering on specific aspects of the stateful nature of the underlying protocol (e.g. allowed state transitions, number of open connections)

• **Deep packet inspection:** Inspection of application layer protocols (e.g. SOME/IP, DDS, DoIP). This can also include generic inspection of the network

The firewall performs the inspection on the complete network packet. Hence, the pattern description is comprised of expected patterns for different protocols. This is modeled by individual configuration parts for every OSI Layer ([Firewall-](#page-61-1)[DataLinkFilterConfig](#page-61-1), [FirewallNetworkLayerFilterConfig](#page-66-1), [Firewall-](#page-79-1)[TransportLayerFilterConfig](#page-79-1) etc.) that are aggregated by [FirewallRule](#page-57-0)s in

16 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

and SWS\_BSW\_00231.

<span id="page-15-0"></span>**7.2.2 Timing Related Functionality**

cyclically via the Fw\_MainFunction.

<span id="page-15-1"></span>**7.3 Network packet inspection**

[Rule](#page-57-0)s in the configured order until the first pattern match.

action associated with the matching rule.c*[\(FO\\_RS\\_Fw\\_00005\)](#page-12-1)*

packet payload based on offset and expected value

The firewall supports different filtering mechanisms:

against statically defined values

the AUTOSAR Metamodel.

The possible actions in case of a pattern match are described in Sec. [7.4.](#page-22-1)

<span id="page-16-5"></span>**[CP\_SWS\_Fw\_30002]**{DRAFT} dA [FirewallRule](#page-57-0) is considered a match if all aggregated [FirewallDataLinkFilterConfig](#page-61-1)s, [FirewallNetworkLayer-](#page-66-1)[FilterConfig](#page-66-1)s, [FirewallTransportLayerFilterConfig](#page-79-1)s, [Firewall-](#page-87-0)[SomeipProtocolFilterConfig](#page-87-0)s, [FirewallSomeipSdFilterConfig](#page-93-1)s, [FirewallDdsFilterConfig](#page-96-1)s, [FirewallDoipFilterConfig](#page-102-1)s and [Fire](#page-109-0)[wallPayloadBytePatternFilterConfig](#page-109-0)s generate a match for their respective

For stateless packet inspection, the Firewall inspects the network protocol headers up

<span id="page-16-1"></span>**[CP\_SWS\_Fw\_30003]**{DRAFT} dThe Firewall shall compare the expected values defined in [FirewallDataLinkFilterConfig](#page-61-1) of every [FirewallRule](#page-57-0) against the header fields in the network packet. If all values match, the [FirewallDataLink-](#page-61-1)[FilterConfig](#page-61-1) is considered a match. Otherwise the [FirewallDataLinkFilter-](#page-61-1)

<span id="page-16-2"></span>**[CP\_SWS\_Fw\_30004]**{DRAFT} dThe Firewall shall compare the expected values defined in [FirewallNetworkLayerFilterConfig](#page-66-1) of every [FirewallRule](#page-57-0) against the header fields in the network packet. If all values match, the [FirewallNetwork-](#page-66-1)[LayerFilterConfig](#page-66-1) is considered a match. Otherwise the [FirewallNetwork-](#page-66-1)

<span id="page-16-3"></span>**[CP\_SWS\_Fw\_30005]**{DRAFT} dThe Firewall shall compare the expected values defined in [FirewallTransportLayerFilterConfig](#page-79-1) of every [FirewallRule](#page-57-0) against the header fields in the network packet. If all values match, the [Firewall-](#page-79-1)[TransportLayerFilterConfig](#page-79-1) is considered a match. Otherwise the [Firewall-](#page-79-1)[TransportLayerFilterConfig](#page-79-1) is considered a no-match.c*[\(FO\\_RS\\_Fw\\_00001\)](#page-12-2)*

The Firewall shall only inspect the parameters that were configured within a [Fire](#page-57-0)[wallRule](#page-57-0). Parameters that are available within the Metamodel but are not configured

In some cases, it is useful to not limit the expected pattern to specific values, but to also allow for values to be in a specific range. Ranges can either be defined by subnets (e.g., for MAC and IP addresses) or by defining the minimal and maximal value of the

<span id="page-16-4"></span>**[CP\_SWS\_Fw\_30006]**{DRAFT} dIf a [FirewallDataLinkFilterConfig](#page-61-1) defines a subnet by means of [FirewallFilterMACSrcAddress](#page-64-0).[FirewallFilterMA-](#page-64-1)[CAddressMask](#page-64-1) or [FirewallFilterMACDestAddress](#page-63-0).[FirewallFilterMACAd](#page-63-1)[dressMask](#page-63-1) , all addresses within the network packet that fall within this subnet are considered a match for this [FirewallDataLinkFilterConfig](#page-61-1).c*[\(FO\\_RS\\_Fw\\_-](#page-12-2)*

17 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

[LayerFilterConfig](#page-66-1) is considered a no-match.c*[\(FO\\_RS\\_Fw\\_00001\)](#page-12-2)*

protocol.c*[\(FO\\_RS\\_Fw\\_00005\)](#page-12-1)*

shall be ignored.

*[00001\)](#page-12-2)*

parameter (e.g., for ports).

<span id="page-16-0"></span>**7.3.1 Stateless packet inspection**

to OSI layer 4 and compares them against expected values.

[Config](#page-61-1) is considered a no-match.c*[\(FO\\_RS\\_Fw\\_00001\)](#page-12-2)*

<span id="page-17-1"></span>**[CP\_SWS\_Fw\_30007]**{DRAFT} dIf an [FirewallNetworkLay](#page-67-0)[erIpv4FilterConfig](#page-67-0) defines a subnet by means of [FirewallFilterIPSrcAd](#page-71-0)[dress](#page-71-0).[FirewallFilterIPAddressMask](#page-72-0) or [FirewallFilterIPDestAddress](#page-70-0)[.](#page-71-1) [FirewallFilterIPAddressMask](#page-71-1), all addresses within the network packet that fall within this subnet are considered a match for this [FirewallNetworkLay-](#page-67-0)

<span id="page-17-2"></span>**[CP\_SWS\_Fw\_30008]**{DRAFT} dIf an [FirewallNetworkLay](#page-74-1)[erIpv6FilterConfig](#page-74-1) defines a subnet by means of [FirewallFilterIPSrcAd](#page-71-0)[dress](#page-71-0).[FirewallFilterIPAddressMask](#page-72-0) or [FirewallFilterIPDestAddress](#page-70-0)[.](#page-71-1) [FirewallFilterIPAddressMask](#page-71-1), all addresses within the network packet that fall within this subnet are considered a match for this [FirewallNetworkLay-](#page-74-1)

<span id="page-17-3"></span>**[CP\_SWS\_Fw\_30009]**{DRAFT} dIf an [FirewallNetworkLay](#page-67-0)[erIpv4FilterConfig](#page-67-0) defines a range by means of [FirewallFilterIPv4Ttl](#page-72-1)[.](#page-73-0) [FirewallIpv4TtlMin](#page-73-0) and [FirewallFilterIPv4Ttl](#page-72-1).[FirewallIpv4TtlMax](#page-72-2), all values within the network packet that fall within this range (including the minimal and maximal value) are considered a match for this [FirewallNetworkLay-](#page-67-0)

<span id="page-17-4"></span>**[CP\_SWS\_Fw\_30010]**{DRAFT} dIf a [FirewallTransportLayerFilterConfig](#page-79-1) defines a range by means of [FirewallFilterSrcPort](#page-83-0).[FirewallFilterPort-](#page-83-1)[LowerValue](#page-83-1) and [FirewallFilterSrcPort](#page-83-0).[FirewallFilterPortUpperValue](#page-83-2) or by means of [FirewallFilterDestPort](#page-82-0).[FirewallFilterPortLowerValue](#page-82-1) and [FirewallFilterDestPort](#page-82-0).[FirewallFilterPortLowerValue](#page-83-1), all values within the network packet that fall within this range (including the minimal and maximal value) are considered a match for this [FirewallTransportLayerFilterConfig](#page-79-1).c

The Firewall shall also be able to verify if the checksum of the respective protocol is

<span id="page-17-5"></span>**[CP\_SWS\_Fw\_30011]**{DRAFT} dIf [FirewallNetworkLayerIpv4FilterConfig](#page-67-0)[.](#page-67-1) [FirewallChecksumVerification](#page-67-1) , [FirewallNetworkLayerIcmpConfig](#page-77-1)[.](#page-77-2) [FirewallChecksumVerification](#page-77-2) or [FirewallTransportLayerTcpFil](#page-80-0)[terConfig](#page-80-0).[FirewallChecksumVerification](#page-80-1) is set to true, the Firewall shall check if the checksum field for the respective protocol is available in the network packet. If the checksum is available, the respective [FirewallNetworkLay](#page-67-0)[erIpv4FilterConfig](#page-67-0), [FirewallNetworkLayerIcmpConfig](#page-77-1) or [Firewall-](#page-79-1)

[TransportLayerFilterConfig](#page-79-1) is considered a match.c*[\(FO\\_RS\\_Fw\\_00001\)](#page-12-2)*

For stateless packet inspection, the Firewall natively supports the modeled protocols Ethernet, IPv4, IPv6, ICMP, TCP and UDP. Additional protocols can be added by two

18 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

[erIpv4FilterConfig](#page-67-0).c*[\(FO\\_RS\\_Fw\\_00001\)](#page-12-2)*

[erIpv6FilterConfig](#page-74-1).c*[\(FO\\_RS\\_Fw\\_00001\)](#page-12-2)*

[erIpv4FilterConfig](#page-67-0).c*[\(FO\\_RS\\_Fw\\_00001\)](#page-12-2)*

<span id="page-17-0"></span>**7.3.1.1 Inspection of not modeled protocols**

*[\(FO\\_RS\\_Fw\\_00001\)](#page-12-2)*

valid.

mechanisms:

**EtherType inspection:** Many protocols can already be identified on data link layer by means of the EtherType (as defined in IEEE 802.3 [\[5\]](#page-8-7)). These protocols can therefore be blocked by the Firewall by configuring [FirewallFilterEtherType](#page-61-2) within a [FirewallRule](#page-57-0). Examples for protocols that can be identified based on EtherTypes

0x0806 Address Resolution protocol over IPv4 (ARP)

Elimination for Reliability)

modeled within the Firewall as well as inspection of payload data.

connections and perform checks against the TCP state machine.

[FilterConfig](#page-80-0) is considered a match.c*[\(FO\\_RS\\_Fw\\_00002\)](#page-12-3)*

[Config](#page-80-0) is considered a match.c*[\(FO\\_RS\\_Fw\\_00002\)](#page-12-3)*

ered a match.c*[\(FO\\_RS\\_Fw\\_00002\)](#page-12-3)*

0x88F7 Precision Time Protocol (PTP) over IEEE 802.3 Ethernet

0xF1C1 Redundancy Tag (as defined in IEEE 802.1CB Frame Replication and

**Table 7.1: EtherType examples**

**Generic inspection based on byte pattern:** The Firewall supports generic inspection of network packets based on expected byte-values at given offsets. This feature is specified in Sec. [7.3.3.4](#page-22-0) and allows for detailed inspection of protocols that are not

In stateful packet inspection, the FC Firewall takes into account the stateful nature of TCP and performs additional checks to identify timeouts, limit the number of open

<span id="page-18-1"></span>**[CP\_SWS\_Fw\_30012]**{DRAFT} dIf the parameter [FirewallTimeoutCheck](#page-81-0) is set, the Firewall shall store the time of the latest network packet for the respective communication peer. If the time between the latest and current network packet is smaller than the value of [FirewallTimeoutCheck](#page-81-0), the [FirewallTransportLayerTcp-](#page-80-0)

<span id="page-18-2"></span>**[CP\_SWS\_Fw\_30013]**{DRAFT} dIf the parameter [FirewallNumberOfParal](#page-80-2)[lelTcpSessions](#page-80-2) is set, the Firewall shall keep track of the number of open TCP connections. If a network packet wants to open a new TCP session and the number of open TCP sessions including the newly opened TCP session is smaller than [Firewall-](#page-80-2)[NumberOfParallelTcpSessions](#page-80-2), the [FirewallTransportLayerTcpFilter-](#page-80-0)

<span id="page-18-3"></span>**[CP\_SWS\_Fw\_30014]**{DRAFT} dIf the parameter [FirewallStateManagement-](#page-81-1)[BasedOnTcpFlags](#page-81-1) is set to true, the Firewall shall check whether the network packet wants to perform an allowed TCP state transition according to RFC 793. If this state transition is allowed, the [FirewallTransportLayerTcpFilterConfig](#page-80-0) is consid-

19 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

0x22EA Stream Reservation Protocol (SRP) 0x22F0 Audio Video Transport Protocol (AVTP)

can be found in Table [7.1.](#page-18-4)

<span id="page-18-4"></span>*EtherType Protocol*

<span id="page-18-0"></span>**7.3.2 Stateful packet inspection**

The Firewall supports also inspection of application layer protocols to perform deep packet inspection of network packets. To this end, the Firewall supports deep packet

For [SOME/IP](#page-7-4) [\[6\]](#page-8-8) the inspection focuses on the [SOME/IP](#page-7-4) header fields. The header fields also include service-specific information like Service ID, Method ID etc., so the deep packet inspection of [SOME/IP](#page-7-4) packets can be used to perform access control to

It is possible that multiple [SOME/IP](#page-7-4) messages are transported within one TCP or UDP frame. Within the Firewall metamodel, every [FirewallRule](#page-57-0) can aggregate at most one [SOME/IP](#page-7-4) message. If a network packet contains more than one [SOME/IP](#page-7-4) message, the Firewall has thus to check that for every [SOME/IP](#page-7-4) message within the net-

<span id="page-19-2"></span>**[CP\_SWS\_Fw\_30015]**{DRAFT} dIf the network packet to be inspected contains one or multiple [SOME/IP](#page-7-4) messages, the Firewall shall find the subset of [Firewall-](#page-57-0)[Rule](#page-57-0)s, where the respective [FirewallDataLinkFilterConfig](#page-61-1), [FirewallNet](#page-66-1)[workLayerFilterConfig](#page-66-1) and [FirewallTransportLayerFilterConfig](#page-79-1) have provided a match and a [FirewallSomeipProtocolFilterConfig](#page-87-0) is aggregated.c

<span id="page-19-3"></span>**[CP\_SWS\_Fw\_30016]**{DRAFT} dFor this subset, the Firewall shall compare their expected values against the [SOME/IP](#page-7-4) header fields of the [SOME/IP](#page-7-4) messages in the network packet. If all values match and if for all [FirewallRule](#page-57-0)s the [FirewallAc](#page-59-0)[tion](#page-59-0) from the referenced [FirewallActionForMatchingRules](#page-59-1) is the same, the respective [FirewallRule](#page-57-0)s are considered to be matches.c*[\(FO\\_RS\\_Fw\\_00003\)](#page-12-4)*

Additionally, the Firewall supports length verification, i.e. to check whether the TCP/UDP payload length matches the combined length of all included [SOME/IP](#page-7-4) mes-

<span id="page-19-4"></span>**[CP\_SWS\_Fw\_30017]**{DRAFT} dIf the parameter [FirewallSomeipLengthVeri](#page-87-1)[fication](#page-87-1) is set to true, the Firewall shall compare the TCP/UDP payload size with the cumulative length of all included [SOME/IP](#page-7-4) messages. If both values match, the [FirewallSomeipProtocolFilterConfig](#page-87-0) is considered a match. Otherwise the

20 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-19-0"></span>**7.3.3 Deep packet inspection**

inspection of the following protocols:

• [DDS](#page-7-5)

• [DoIP](#page-7-6)

<span id="page-19-1"></span>**7.3.3.1 SOME/IP**

individual services.

*[\(FO\\_RS\\_Fw\\_00003\)](#page-12-4)*

sages

• [SOME/IP](#page-7-4) (including SOME/IP-SD)

• Generic deep packet inspection

work packet a valid [FirewallRule](#page-57-0) exists.

[FirewallSomeipProtocolFilterConfig](#page-87-0) is considered a no-match.c*[\(FO\\_RS\\_-](#page-12-4)*

The Firewall also supports inspection of the [SOME/IP](#page-7-4) service discovery protocol [\[7\]](#page-8-9). Similar to regular [SOME/IP](#page-7-4) inspection, it is also possible to group multiple SOME/IP-SD messages within one network packet. Hence, the Firewall implements a similar

<span id="page-20-0"></span>**[CP\_SWS\_Fw\_30018]**{DRAFT} dIf the network packet to be inspected contains one or multiple SOME/IP-SD messages, the Firewall shall find the subset of [Firewall-](#page-57-0)[Rule](#page-57-0)s, where the respective [FirewallDataLinkFilterConfig](#page-61-1), [FirewallNet](#page-66-1)[workLayerFilterConfig](#page-66-1) and [FirewallTransportLayerFilterConfig](#page-79-1) have provided a match and a [FirewallSomeipSdFilterConfig](#page-93-1) is aggregated.c*[\(FO\\_-](#page-12-4)*

<span id="page-20-1"></span>**[CP\_SWS\_Fw\_30019]**{DRAFT} dFor this subset, the Firewall shall compare their expected values against the SOME/IP-SD header fields of the SOME/IP-SD messages in the network packet. If all values match and if for all [FirewallRule](#page-57-0)s the [Firewal](#page-59-0)[lAction](#page-59-0) from the referenced [FirewallActionForMatchingRules](#page-59-1) is the same, the respective [FirewallRule](#page-57-0)s are considered to be matches.c*[\(FO\\_RS\\_Fw\\_00003\)](#page-12-4)*

<span id="page-20-2"></span>**[CP\_SWS\_Fw\_30020]**{DRAFT} dIf a [FirewallSomeipSdFilterConfig](#page-93-1) is aggregated in a [FirewallRule](#page-57-0), the Firewall shall compare the [SOME/IP](#page-7-4) header fields of all SOME/IP-SD messages within the network packet against the default values defined in PRS\_SOMEIPServiceDiscoveryProtocol [\[7\]](#page-8-9). If all values match, the [Fire](#page-93-1)[wallSomeipSdFilterConfig](#page-93-1) is considered a match. Otherwise the [Firewall-](#page-93-1)

Similar to the stateless network packet inspection on lower layers, it is also possible to define ranges of allowed values by using minimal and maximal values. In case such a range is defined, all values from the network packet that fall within this range are a

<span id="page-20-3"></span>**[CP\_SWS\_Fw\_30021]**{DRAFT} dIf a [FirewallSomeipSdFilterConfig](#page-93-1) defines a range by means of [FirewallSomeipMinorVersion](#page-91-0).[FirewallMinorVersion-](#page-92-0)[MinValue](#page-92-0) and [FirewallSomeipMinorVersion](#page-91-0).[FirewallMinorVersionMax-](#page-92-1)[Value](#page-92-1) or by means of [FirewallSomeipMajorVersion](#page-90-0).[FirewallMajorVer](#page-91-1)[sionMinValue](#page-91-1) and [FirewallSomeipMajorVersion](#page-90-0).[FirewallMajorVersion-](#page-90-1)[MaxValue](#page-90-1), all values within the network packet that fall within this range (including the minimal and maximal value) are considered a match for this [FirewallSomeipSd-](#page-93-1)

Note that the Firewall is only able to allow and block complete network packets. If multiple SOME/IP messages are transported within one TCP/UDP frame and only one SOME/IP message shall be blocked by the Firewall, the Firewall will nonetheless block the complete network packet including the other SOME/IP messages. The same behavior holds true for SOME/IP-SD, where multiple service discovery messages can be contained within one TCP/UDP frame and the firewall will either allow or block the

21 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

[SomeipSdFilterConfig](#page-93-1) is considered a no-matchc*[\(FO\\_RS\\_Fw\\_00003\)](#page-12-4)*

logic to inspect network packets with multiple SOME/IP-SD messages.

*[Fw\\_00003\)](#page-12-4)*

*[RS\\_Fw\\_00003\)](#page-12-4)*

match.

[FilterConfig](#page-93-1).c*[\(FO\\_RS\\_Fw\\_00003\)](#page-12-4)*

complete network packet.

Deep packet inspection of DDS messages is based on the DDS Interoperability Wire Protocol ([DDS-RTPS](#page-7-7) [\[8\]](#page-8-10)), which specifies the representation of DDS messages within network packets: [DDS-RTPS](#page-7-7) defines a packet format that consists of a RTPS header and multiple RTPS submessages that can be accumulated within one RTPS message. Additionally, DDS allows also for multiple RTPS messages within one TCP or UDP packet. In analogy to [SOME/IP](#page-7-4), the Firewall allows only the configuration of a single RTPS header and submessage within a [FirewallRule](#page-57-0) and the Firewall has hence

<span id="page-21-2"></span>**[CP\_SWS\_Fw\_30022]**{DRAFT} dIf the network packet to be inspected contains one or multiple DDSI-RTPS messages, the Firewall shall find the subset of [Firewall-](#page-57-0)[Rule](#page-57-0)s, where the respective [FirewallDataLinkFilterConfig](#page-61-1), [FirewallNet](#page-66-1)[workLayerFilterConfig](#page-66-1) and [FirewallTransportLayerFilterConfig](#page-79-1) have provided a match and a [FirewallDdsFilterConfig](#page-96-1) is aggregated.c*[\(FO\\_RS\\_Fw\\_-](#page-12-4)*

<span id="page-21-3"></span>**[CP\_SWS\_Fw\_30023]**{DRAFT} dFor this subset, the Firewall shall compare their expected values against the fields of the DDS-RTPS messages and submessages in the network packet. If all values match and if for all [FirewallRule](#page-57-0)s the [FirewallAc](#page-59-0)[tion](#page-59-0) from the referenced [FirewallActionForMatchingRules](#page-59-1) is the same, the respective [FirewallRule](#page-57-0)s are considered to be matches.c*[\(FO\\_RS\\_Fw\\_00003\)](#page-12-4)*

The Firewall supports deep packet inspection of [DoIP](#page-7-6) messages [\[9\]](#page-8-11), where the firewall inspects the [DoIP](#page-7-6) header as well as parts of the payload (DoIP source/destination address, UDS services). The Firewall does not, however, perform deep packet inspection of the UDS protocol, i.e., inspection on the level of individual DIDs, RIDs etc. Nevertheless, these kind of checks are still possible to implement by means of the generic

<span id="page-21-4"></span>**[CP\_SWS\_Fw\_30024]**{DRAFT} dThe Firewall shall compare the expected values defined in [FirewallDoipFilterConfig](#page-102-1) of every [FirewallRule](#page-57-0) against the [DoIP](#page-7-6) header fields in the network packet. If all values match, the [FirewallDoipFil](#page-102-1)[terConfig](#page-102-1) is considered a match. Otherwise the [FirewallDoipFilterConfig](#page-102-1) is

Similar to the stateless network packet inspection on lower layers, it is also possible to define ranges of allowed values by using minimal and maximal values. In case such a range is defined, all values from the network packet that fall within this range are a

<span id="page-21-5"></span>**[CP\_SWS\_Fw\_30025]**{DRAFT} dIf a [FirewallDoipFilterConfig](#page-102-1) defines a range by means of [FirewallDoipSrcAddress](#page-106-0).[FirewallDoipSrcAddressLower-](#page-106-1)[Value](#page-106-1) and [FirewallDoipSrcAddress](#page-106-0).[FirewallDoipSrcAddressUpperValue](#page-107-0)

22 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

to compare the network packet against all configured RTPS rules.

<span id="page-21-0"></span>**7.3.3.2 DDS**

*[00003\)](#page-12-4)*

<span id="page-21-1"></span>**7.3.3.3 DoIP**

match.

inspection feature described in Sec. [7.3.3.4.](#page-22-0)

considered a no-match.c*[\(FO\\_RS\\_Fw\\_00003\)](#page-12-4)*

or by means of [FirewallDoipDestAddress](#page-105-0).[FirewallDoipDestAddressLow](#page-105-1)[erValue](#page-105-1) and [FirewallDoipDestAddress](#page-105-0).[FirewallDoipDestAddressUpper-](#page-106-2)[Value](#page-106-2), all values within the network packet that fall within this range (including the minimal and maximal value) are considered a match for this [FirewallDoipFilter-](#page-102-1)

The Firewall allows for generic inspection of the network packets (e.g. to perform payload inspection or to inspect protocols that are not natively supported by the firewall). To this end, every [FirewallRule](#page-57-0) can aggregate multiple [FirewallPayload-](#page-109-0)[BytePatternFilterConfig](#page-109-0)s, which specify the expected byte values at a specific

<span id="page-22-3"></span>**[CP\_SWS\_Fw\_30026]**{DRAFT} dThe Firewall shall compare the expected values defined in the [FirewallPayloadBytePatternFilterConfig](#page-109-0)s of every [Firewall-](#page-57-0)[Rule](#page-57-0) against the values at the specified offsets in the network packet. If all values match, the [FirewallPayloadBytePatternFilterConfig](#page-109-0)s are considered

After describing the rule-based network packet inspection process based on patternmatching in chapter [7.3,](#page-15-1) this chapter specifies the associated filtering mechanisms supported by the Firewall. Section [7.4.1](#page-22-2) describes the pattern-matching-based filtering approach using [Allowlist](#page-6-4)s and [Blocklist](#page-6-5)s, Section [7.4.2](#page-23-0) specifies the rate limiting feature of the Firewall and Section [7.4.3](#page-24-0) outlines the state-dependent filtering

Firewalls can generally be categorized into two groups: [Allowlist](#page-6-4) and [Blocklist](#page-6-5) firewalls. In an [Allowlist](#page-6-4) firewall, all network traffic that is allowed to pass the firewall is specified (i.e. patterns are defined), all network packets without a matching pattern are blocked. [Blocklist](#page-6-5) firewalls implement the inverse approach: Only explicitly defined network packets are blocked, whereas traffic without a matching pattern is

The action to be carried out in the case of a match of a [FirewallRule](#page-57-0) is defined by the parameter [FirewallAction](#page-59-0) in the referenced [FirewallActionForMatchin-](#page-59-1)

<span id="page-22-4"></span>**[CP\_SWS\_Fw\_40001]**{DRAFT} dIf a [FirewallRule](#page-57-0) is a match and [FirewallAc](#page-59-0)[tion](#page-59-0) in the referenced [FirewallActionForMatchingRules](#page-59-1) is set to allow, the

23 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

[Config](#page-102-1).c*[\(FO\\_RS\\_Fw\\_00003\)](#page-12-4)*

<span id="page-22-0"></span>**7.3.3.4 Generic inspection**

offset within the network packet.

matches.c*[\(FO\\_RS\\_Fw\\_00003\)](#page-12-4)*

<span id="page-22-1"></span>**7.4 Network packet filtering**

<span id="page-22-2"></span>**7.4.1 Allowlists and Blocklists**

allowed to pass the firewall.

[gRules](#page-59-1).

mechanism based on configurable [Firewall State](#page-6-3)s.

Firewall shall set the InspectionResultPtr to FW\_ALLOW\_NETWORK\_PACKET and

<span id="page-23-1"></span>**[CP\_SWS\_Fw\_40002]**{DRAFT} dIf a [FirewallRule](#page-57-0) is a match and [FirewallAc](#page-59-0)[tion](#page-59-0) in the referenced [FirewallActionForMatchingRules](#page-59-1) is set to block, the Firewall shall set the InspectionResultPtr to FW\_BLOCK\_NETWORK\_PACKET and

In addition, it has to be defined how the Firewall shall behave in the case that no

<span id="page-23-2"></span>**[CP\_SWS\_Fw\_40003]**{DRAFT} dIf no [FirewallRule](#page-57-0) matches the network packet, the Firewall shall set the InspectionResultPtr to FW\_BLOCK\_NETWORK\_PACKET if [FirewallDefaultAction](#page-54-0) is set to block and to FW\_ALLOW\_NETWORK\_PACKET if it is set to allow. The call of Fw\_InspectPacket shall be returned with E\_OK.c*[\(FO\\_-](#page-12-5)*

The Firewall allows also for mixed Allow-/Blocklist Firewalls: it is possible to define [FirewallRule](#page-57-0)s that block a network packet upon a pattern match together with [FirewallRule](#page-57-0)s that allow a network packet to pass upon a pattern match. This seems redundant at first, since network packets that provide no match are caught by the Firewalls default behavior, but there is one specific reason for this design: The explicit definition of network packet patterns allows for the usage of the pattern matching algorithm, which in turn allows for a dedicated mapping of IDS security events for these

The Firewall supports rate limiting based on the pattern matching algorithm to identify off-frequency cyclic messages, that can be caused by, e.g., a man-in-the-middle attack or a faulty ECU. To realize this, the Firewall implements the leaky bucket algorithm,

<span id="page-23-3"></span>**[CP\_SWS\_Fw\_40004]**{DRAFT} dIf the parameters [FirewallBucketSize](#page-57-1) and [FirewallRefillAmount](#page-58-0) are configured for a [FirewallRule](#page-57-0), the Firewall shall keep track of the number of pattern matches by means of a leaky bucket algorithm, where [FirewallRefillAmount](#page-58-0) defines the decrement rate of the leaky bucket algorithm and the counter is increased by one for every pattern match.c*[\(FO\\_RS\\_Fw\\_-](#page-12-6)*

<span id="page-23-4"></span>**[CP\_SWS\_Fw\_40005]**{DRAFT} dIn the case of a pattern match and if the leaky bucket counter is bigger than [FirewallBucketSize](#page-57-1), the Firewall shall set the InspectionResultPtr to FW\_BLOCK\_NETWORK\_PACKET and return the call of Fw\_InspectPacket

<span id="page-23-5"></span>**[CP\_SWS\_Fw\_40012]**{DRAFT} dThe firewall shall keep the current leaky bucket counter also when the firewall state is switched according to [\[CP\\_SWS\\_Fw\\_40009\]](#page-24-4).c

24 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

return the call of Fw\_InspectPacket with E\_OK.c*[\(FO\\_RS\\_Fw\\_00004\)](#page-12-5)*

return the call of Fw\_InspectPacket with E\_OK.c*[\(FO\\_RS\\_Fw\\_00004\)](#page-12-5)*

[FirewallRule](#page-57-0) generated a match:

network packets. See Sec. [7.6](#page-29-1) for more details.

which is also supported on HW side by some products.

*[RS\\_Fw\\_00004\)](#page-12-5)*

<span id="page-23-0"></span>**7.4.2 Rate limiting**

with E\_OK.c*[\(FO\\_RS\\_Fw\\_00006\)](#page-12-6)*

*[\(FO\\_RS\\_Fw\\_00006,](#page-12-6) [FO\\_RS\\_Fw\\_00007\)](#page-12-7)*

*[00006\)](#page-12-6)*

The in-vehicle traffic can strongly depend on the vehicle's situation (e.g. driving, parking, in a diagnostic session etc.), which also renders the expected network packets to be different depending on the current vehicle state. The Firewall supports this usecase by being state-dependent: [FirewallRule](#page-57-0)s can be associated with specific [Firewall State](#page-6-3)s, that are pre-configured on a project-specific basis by the integrator and that can be managed by a user application. Within the AUTOSAR Meta Model, this feature is realized by [FirewallStateDependentRules](#page-54-1)s that aggregate a set of [FirewallRule](#page-57-0)s. Only one of the [FirewallStateDependentRules](#page-54-1)s can be active, which means that only the [FirewallRule](#page-57-0)s associated with that [Firewall-](#page-54-1)

<span id="page-24-2"></span>**[CP\_SWS\_Fw\_40007]**{DRAFT} dOnly the [FirewallRule](#page-57-0)s referenced by the currently active [FirewallStateDependentRules](#page-54-1) shall be taken into account for the network packet inspection. [FirewallRule](#page-57-0)s that are not referenced by the currently active [FirewallStateDependentRules](#page-54-1) shall be ignored.c*[\(FO\\_RS\\_Fw\\_00007\)](#page-12-7)*

<span id="page-24-3"></span>**[CP\_SWS\_Fw\_40008]**{DRAFT} dFor no-match cases, the [FirewallDefaultAc](#page-54-0)[tion](#page-54-0) defined in the currently active [FirewallStateDependentRules](#page-54-1) shall be

The Firewall provides the Fw\_SetFirewallState API to switch the currently active [Fire-](#page-54-1)

<span id="page-24-4"></span>**[CP\_SWS\_Fw\_40009]**{DRAFT} dIf a [FirewallState](#page-53-0) is reported to the Firewall by means of Fw\_SetFirewallState, the [FirewallStateDependentRules](#page-54-1) referenced by

<span id="page-24-5"></span>**[CP\_SWS\_Fw\_40011]**{DRAFT} dIf no [FirewallState](#page-53-0) has been reported to the Firewall, the Firewall shall consider the [FirewallStateDependentRules](#page-54-1) as active where the referenced [FirewallState](#page-53-0) is also referenced by the [FirewallIni-](#page-52-1)

Firewalls are not limited to deployments on endpoints/Host-ECUs, but make also a lot of sense on central network entities like gateways and switches. Switches come typically with some basic firewall functionality, oftentimes based on TCAM rules. TCAM rules allow to perform stateless packet inspection, but cannot be used for stateful and deep packet inspection. The latter two inspection categories can be realized on a switch when it contains a dedicated CPU that runs a firewall in SW and that performs

From a technical perspective, these so-called smart switches behave like any other uC: they have a CPU, memory and are connected to the switch core by an Ethernet connection (see also Fig. [7.3\)](#page-25-0). This allows to also run an AUTOSAR stack directly

25 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

[FirewallStateRef](#page-54-2) shall be considered as active.c*[\(FO\\_RS\\_Fw\\_00007\)](#page-12-7)*

[wallStateDependentRules](#page-54-1). This API is called by the [BswM](#page-7-3).

<span id="page-24-0"></span>**7.4.3 State dependent filtering**

[StateDependentRules](#page-54-1) are active

used.c*[\(FO\\_RS\\_Fw\\_00007\)](#page-12-7)*

[tialStateRef](#page-52-1).c*[\(FO\\_RS\\_Fw\\_00007\)](#page-12-7)*

<span id="page-24-1"></span>**7.5 Firewall interaction with the switch**

the inspection parts that cannot be realized by TCAM rules.

(T)CAM

Switch management via EthSwtDrv

on the switch. Switches are typically very resource-constrained devices, so it may allow to only run a stripped-down version of AUTOSAR, but this still allows to re-use the standardized AUTOSAR modules, the AUTOSAR tooling for configuration and the AUTOSAR firewall module to extend the basic firewall functionality based on TCAMs.

Switch

Switch Core

<span id="page-25-0"></span>**Figure 7.3: Switch architecture incl. AUTOSAR deployment**

This chapter covers the aspects of the firewall module that were explicitly introduced for the deployment directly on the switch. The focus is on the interaction with the switch core and the firewall functionality available therein. The firewall rules in the switch core can be configured using the per-stream filtering functionality specified in the Ethernet Switch Driver [\[10\]](#page-8-12). Hence, the already available terminology is re-used and individual firewall rules on the switch core are addressed by their EthSwtStreamIdentifica-

The remainder of this chapter is structured in a way to address the individual filter

26 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

• A network packet is received, completely inspected by the switch core and is allowed to pass. No additional inspection by the AUTOSAR firewall is required,

tion as defined in the AUTOSAR Ethernet switch driver [\[10\]](#page-8-12).

scenarios separately:

ECU Host µC

Switch µC

hence the network packet is completely handled within the switch core. No addi-

• A network packet is received and partly inspected by the switch core. Additional inspection is needed by the firewall module and the network packet is hence

• A network packet is blocked already by the switch core. No additional inspection is required by the firewall module on the switch CPU, but a Security Event has to

• The BswM changes the state of the firewall, i.e., the active firewall rules are changed. This implies also a change in the firewall rules on the switch core.

This section describes the case where a network packet was received by the switch and it passed inspection on the switch core, but additional inspection is needed by the firewall module on the switch CPU. The inspection by the firewall module can be performed quicker by taking into account that parts of the network packet were already inspected by the switch core. Hence, the firewall has to iterate only over all rules that are compatible with the filter rules associated with the EthSwtStreamIdentification that allowed the network packet to pass. To this end, the firewall module receives

<span id="page-26-1"></span>**[CP\_SWS\_Fw\_50001]**{DRAFT} dIf Fw\_InspectPacket is invoked with StreamHandleIdxPtr not being a NULL pointer, the firewall shall consider only the [FirewallRule](#page-57-0)s for the inspection of the network packet that are compatible with the value stored at the

Note that the mapping between the [FirewallRule](#page-57-0)s managed by the firewall module and the filter rules for the switch core are not explicitly modeled. It is left open for the stack/tool vendors to provide support for this mapping to allow for a most efficient

The content of the StreamHandleIdxPtr is generated in the following way: The switch core modifies the network packet header and inserts switch vendor specific metadata containing the filter rule identifier that allowed to pass the network packet. The network packet is received by the switch CPU via the Ethernet stack and passed to the Ethernet Switch Driver to parse the added metadata and extract the filter rule identifier, which is then given to the firewall module. This process is also shown in the sequence diagram

27 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

the index of the switch core filter rule via the parameter StreamHandleIdxPtr.

combination of filtering within the switch core and filtering on the switch CPU.

tional functionality in the firewall module is required in this case.

passed to the switch CPU. This case is described in Sec. [7.5.1.](#page-26-0)

be raised. This case is described in Sec. [7.5.2.](#page-27-0)

<span id="page-26-0"></span>**7.5.1 Packet inspection by AUTOSAR firewall module**

This case is described in Sec. [7.5.3.](#page-29-0)

StreamHandleIdxPtr.c*[\(FO\\_RS\\_Fw\\_00011\)](#page-12-8)*

in Sec. [9.1.](#page-47-1)

<span id="page-27-0"></span>**7.5.2 Network packets blocked by the switch core**

To this end, the firewall supports two mechanisms to raise SEvs:

an inspection of the network packet by the firewall module.

(SEv) for the blocked network packet.

are described in detail in the following sections.

forwarded to the switch CPU for the firewall to inspect it.

without waiting for the inspection result.c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

<span id="page-27-2"></span>**7.5.2.2 Switch firewall rule counting statistics SEv**

on switch level and are not part of the Firewall specification.

<span id="page-27-1"></span>**7.5.2.1 SEvs on protocol level**

block the network packet.

This section describes the case where a network packet was received by the switch and blocked by the filter rules in the switch core. The network packet needs not to be inspected by the firewall on the switch CPU, but the firewall shall raise a security event

• Fine-grained SEvs indicating the network protocol for which a pattern mismatch was observed. This mechanism is outlined in detail in Section [7.6](#page-29-1) and requires

• Reading out counting statistics from the switch core about applications of switch firewall rules on a regular basis and raise a SEv when counters are increased.

Both approaches have their advantages and disadvantages with respect to CPU load, memory consumption, detail of information etc. Both approaches are supported by the firewall and it is up to the project to decide which approach to follow. Both approaches

Section [7.6](#page-29-1) specifies the mechanism for raising security events based on the inspection result. Since the SEvs are very fine-grained, the network packet needs to be inspected by the firewall on the switch CPU to identify the correct SEv to raise. Hence, even when the network packet should already be blocked by the switch core, it needs to be

However, the sole purpose of the network packet inspection by the firewall module is to identify the correct SEv to raise. It was already decided by the switch core that the network packet shall be dropped, which is typically done by the default firewall rule in the switch core. Hence, the firewall can directly return the Fw\_InspectPacket call to

<span id="page-27-3"></span>**[CP\_SWS\_Fw\_50002]**{DRAFT} dIf Fw\_InspectPacket is invoked with StreamHandleIdxPtr containing the default firewall rule in the switch core, the firewall shall set the InspectionResultPtr to FW\_BLOCK\_NETWORK\_PACKET and return E\_OK directly

Many switches support counting statistics for the firewall rules on the switch core. To this end, the rules are bundles within buckets that count the number of filter rule matches of all referenced rules combined (see Fig. [7.4\)](#page-28-4). The buckets are configured

28 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

Switch

Void EthIf\_GetStreamHandleIdxStatistics(

**Sev** - Name:

- Context Data - Bucket ID - Count Value

Void Fw\_StreamHandleIdxStatistics(

const uint8\* StreamHandleIdxStatisticsPtr)

uint8 SwitchIdx )

uint8 SwitchIdx, uint8 NumberOfBuckets,

Eth Swt Drv

Void EthSwt\_GetStreamHandleIdxStatistics(

uint8 SwitchIdx )

> Eth Trcv Drv

Void EthIf\_StreamHandleIdxStatistics(

const uint8\* StreamHandleIdxStatisticsPtr)

uint8 SwitchIdx, uint8 NumberOfBuckets,

> Eth Drv

<span id="page-28-4"></span>**Figure 7.4: Switch filter rule bucket counting mechanism**

The firewall can poll the count values of these buckets on a regular basis and raise a SEv if the count values have changed, i.e., if at least one network packet was blocked

<span id="page-28-0"></span>**[CP\_SWS\_Fw\_50003]**{DRAFT} dIf the container [FirewallSwitch-](#page-110-1)[BucketCounterStatistics](#page-110-1) is configured, the firewall shall invoke EthIf\_GetStreamHandleIdxStatistics for all configured SwitchIdxs every [FwSwitch-](#page-110-2)

<span id="page-28-1"></span>**[CP\_SWS\_Fw\_50004]**{DRAFT} dWhen Fw\_StreamHandleIdxStatistics is called, the firewall shall extract the bucket counter values from StreamHandleIdxStatisticsPtr by dividing it into NumberOfBuckets pieces with 4 Bytes length. The firewall shall cache the count values for every SwitchIdx until updated count values are reported via

<span id="page-28-2"></span>**[CP\_SWS\_Fw\_50005]**{DRAFT} dThe firewall shall compare the updated count values with the cached count values. If a count value has been increased, the Firewall shall raise the SEv SEV\_FW\_PACKET\_BLOCKED\_BY\_PERSTREAMFILTERING. If multiple count values have been increased, the firewall shall raise one SEv for each

<span id="page-28-3"></span>**[CP\_SWS\_Fw\_50006]**{DRAFT} dIf no cached counter values are available (e.g., because Fw\_StreamHandleIdxStatistics is called the first time), the firewall shall assume

29 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

by the switch. The sequence diagram for this mechanism is shown in Sec. [9.2.](#page-47-2)

[BucketCounterPollingInterval](#page-110-2) seconds.c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

Fw\_StreamHandleIdxStatistics.c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

increased counter.c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

a count value of zero.c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

EthIf

AUTOSAR CP R23-11

SEV\_FW\_PACKET\_BLOCKED\_BY\_PERSTREAMFILTERING

Fw

Raise Sev, if bucket count increased after last poll

**Bucket 2** StreamHandleIdxs: 21-50 Count: 65

**Bucket 3** StreamHandleIdxs: Default rule Count: 463

Bucket example configuration

**Bucket 1** StreamHandleIdxs: 1-20 Count: 352

<span id="page-29-0"></span>**7.5.3 Management of firewall rules in the switch core**

required by the active firewall state.c*[\(FO\\_RS\\_Fw\\_00011\)](#page-12-8)*

CP\_SWS\_Fw\_50007.c*[\(FO\\_RS\\_Fw\\_00011\)](#page-12-8)*

IDS instance ([IdsR](#page-7-9) in the AUTOSAR IDS concept).

<span id="page-29-2"></span>**7.6.1 SEvs raised by the firewall**

as well as conditions on when to raise them (see Sec. [7.6.2\)](#page-35-0).

*[RS\\_Fw\\_00011\)](#page-12-8)*

<span id="page-29-1"></span>**7.6 Security Events**

This section describes the case when the BswM changes the firewall state, so that the set of active firewall filter rules is changed. This has also an impact in the firewall rules in the switch core, which need to be synchronized with the firewall rules on the switch CPU to ensure correct network packet filtering. To this end, the firewall supports the (de-)activation of individual rules on the switch core during runtime. The firewall does not change the actual filter rule during runtime; it is assumed that the set of filter rules are statically configured and the firewall only switches them on/off. A sequence

<span id="page-29-3"></span>**[CP\_SWS\_Fw\_50007]**{DRAFT} dIf the firewall state is switched by the BswM according to [\[CP\\_SWS\\_Fw\\_40009\]](#page-24-4), the firewall module shall invoke EthIf\_SetStreamHandleIdxConfiguration for all applicable SwitchIdx and StreamHandleIdx and set their activity status using StreamHandleIdxActivityStatus to the value

<span id="page-29-4"></span>**[CP\_SWS\_Fw\_50008]**{DRAFT} dIf no response via Fw\_StreamHandleIdxConfiguration is received within [FirewallSwitchRuleMgmt-](#page-51-0)[Timeout](#page-51-0) seconds or if the StreamHandleIdxActivityStatus does not match the expected value, the firewall shall retry setting the correct activity status following

<span id="page-29-5"></span>**[CP\_SWS\_Fw\_50009]**{DRAFT} dIn the case of [\[CP\\_SWS\\_Fw\\_50008\]](#page-29-4) and if development error reporting is enabled (see FwDevErrorDetect), the firewall shall call Det\_ReportError with the error code FW\_E\_SWITCHRULEMGMT\_FAILED.c*[\(FO\\_-](#page-12-8)*

Firewalls are a crucial part of Intrusion Detection Systems ([IDS](#page-7-8)), as they are monitoring the complete network traffic and are thus able to identify attacks within the in-vehicle network. AUTOSAR specifies the vehicle part of an [IDS](#page-7-8) within the [IdsM](#page-7-2) (IDS Manager), which aggregates and qualifies security events raised by IDS sensors and forwards them to the configured sink, either the persistent memory or the vehicle-central

The Firewall supports the [IDS](#page-7-8) by acting as an IDS sensor and raising security events ([SEv](#page-7-10)s) to the [IdsM](#page-7-2). To this end, the Firewall specifies a set of [SEv](#page-7-10)s (see Sec. [7.6.1\)](#page-29-2)

The [IdsM](#page-7-2) specifies [SEv](#page-7-10)s to consist of a unique SEv ID and associated context data, [t](#page-7-10)hat provides more details about the nature of the incident. The [IdsM](#page-7-2) qualifies these

30 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

diagram showing the interaction with the switch core can be found in Sec. [9.3.](#page-47-3)

[SEv](#page-7-10)s by running them through a filter chain. During this process, the [IdsM](#page-7-2) can also aggregate multiple [SEv](#page-7-10)s with the same SEv IDs, where only the context data of one SEv is kept. This behavior can cause information loss and needs to be reflected when designing the [SEv](#page-7-10)s raised by the Firewall - the [SEv](#page-7-10)s need to be fine-grained enough to limit information loss as much as possible while still being precise and clear in their specification. To this end, the Firewall specifies a set of [SEv](#page-7-10)s that is focusing on the

*Name Description ID*

<span id="page-30-1"></span>data link layer.

IPv4 layer.

IPv6 layer.

TCP layer.

UDP layer.

within the ICMP protocol.

the SOME/IP protocol.

the SOME/IP SD protocol.

the DDS-RTPS protocol.

generic inspection level.

<span id="page-30-13"></span>of open TCP connections was reached.

the DoIP protocol.

SEV\_FW\_PACKET\_BLOCKED\_TCP\_TIMEOUT A network packet was blocked due to TCP timeout. 62

<span id="page-30-15"></span>transition.

the switch.

31 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

SEV\_FW\_PACKET\_BLOCKED\_RATELIMIT A network packet was blocked due to the rate limit was reached.

The Firewall provides the following context data for the [SEv](#page-7-10)s:

A network packet was blocked due to a rule mismatch on

A network packet was blocked due to a rule mismatch on

A network packet was blocked due to a rule mismatch on

A network packet was blocked due to a rule mismatch on

A network packet was blocked due to a rule mismatch on

A network packet was blocked due to a rule mismatch in

A network packet was blocked due to a rule mismatch in

A network packet was blocked due to a rule mismatch in

A network packet was blocked due to a rule mismatch in

A network packet was blocked due to a rule mismatch on

A network packet was blocked due to the maximal number

A network packet was blocked due to an invalid TCP state

A network packet was blocked due to per-stream filtering in

A network packet was blocked due to a rule mismatch

individual protocols that are inspected by the Firewall:

SEV\_FW\_PACKET\_BLOCKED\_ DATALINKLAYER\_MISMATCH

<span id="page-30-2"></span>MISMATCH

<span id="page-30-3"></span>MISMATCH

MISMATCH

<span id="page-30-5"></span>MISMATCH

<span id="page-30-6"></span>MISMATCH

<span id="page-30-7"></span>MISMATCH

<span id="page-30-8"></span>MISMATCH

<span id="page-30-9"></span>MISMATCH

<span id="page-30-10"></span>MISMATCH

<span id="page-30-11"></span>MISMATCH

<span id="page-30-12"></span>MAXCONNECTIONS

<span id="page-30-14"></span>STATETRANSITION

<span id="page-30-16"></span>PERSTREAMFILTERING

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

SEV\_FW\_PACKET\_BLOCKED\_IPV4\_

SEV\_FW\_PACKET\_BLOCKED\_IPV6\_

<span id="page-30-4"></span>SEV\_FW\_PACKET\_BLOCKED\_ICMP\_

SEV\_FW\_PACKET\_BLOCKED\_TCP\_

SEV\_FW\_PACKET\_BLOCKED\_UDP\_

SEV\_FW\_PACKET\_BLOCKED\_DDS\_

SEV\_FW\_PACKET\_BLOCKED\_DOIP\_

SEV\_FW\_PACKET\_BLOCKED\_TCP\_

SEV\_FW\_PACKET\_BLOCKED\_TCP\_

SEV\_FW\_PACKET\_BLOCKED\_BY\_

SEV\_FW\_PACKET\_BLOCKED\_GENERIC\_

SEV\_FW\_PACKET\_BLOCKED\_SOMEIP\_

SEV\_FW\_PACKET\_BLOCKED\_SOMEIPSD\_

<span id="page-30-0"></span>**[CP\_SWS\_Fw\_61000] Security events for firewall (CP)** d

AUTOSAR CP R23-11

77

51

52

53

54

55

56

57

58

59

60

61

63

64

83

<span id="page-31-0"></span>**[CP\_SWS\_Fw\_60001]**{DRAFT} d

*SEV component Description*

<span id="page-31-1"></span>**[CP\_SWS\_Fw\_60020]**{DRAFT} d

*SEV component Description*

<span id="page-31-2"></span>**[CP\_SWS\_Fw\_60021]**{DRAFT} d

*SEV component Description*

<span id="page-31-3"></span>**[CP\_SWS\_Fw\_60022]**{DRAFT} d

*SEV component Description*

Context Data • [FirewallRule](#page-57-0) Shortname

Context Data • [FirewallRule](#page-57-0) Shortname

Context Data • [FirewallRule](#page-57-0) Shortname

protocol

SEV ID 77

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

SEV ID 51

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

SEV ID 52

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

Name SEV\_FW\_PACKET\_BLOCKED\_DATALINKLAYER\_MISMATCH

• Complete Ethernet header

Name SEV\_FW\_PACKET\_BLOCKED\_IPV4\_MISMATCH

• Complete IPv4 header

Name SEV\_FW\_PACKET\_BLOCKED\_IPV6\_MISMATCH

• Complete IPv6 header

Name SEV\_FW\_PACKET\_BLOCKED\_ICMP\_MISMATCH

Description A network packet was blocked due to a rule mismatch on data link layer

**Table 7.2: Data link layer SEV**

Description A network packet was blocked due to a rule mismatch on IPv4 layer

**Table 7.3: IPv4 SEV**

Description A network packet was blocked due to a rule mismatch on IPv6 layer

**Table 7.4: IPv6 SEV**

Description A network packet was blocked due to a rule mismatch within the ICMP

5

32 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

4

• Complete ICMP header (type, code, checksum) **Table 7.5: ICMP SEV**

Description A network packet was blocked due to a rule mismatch on TCP layer

**Table 7.6: TCP SEV**

Description A network packet was blocked due to a rule mismatch on UDP layer

**Table 7.7: UDP SEV**

Description A network packet was blocked due to a rule mismatch in the SOME/IP

**Table 7.8: SOME/IP SEV**

33 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_MISMATCH

• Complete TCP header

Name SEV\_FW\_PACKET\_BLOCKED\_UDP\_MISMATCH

• Complete UDP header

Name SEV\_FW\_PACKET\_BLOCKED\_SOMEIP\_MISMATCH

• Complete SOME/IP header

SEV ID 53

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

SEV ID 54

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

SEV ID 55

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

SEV ID 56

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

<span id="page-32-0"></span>**[CP\_SWS\_Fw\_60023]**{DRAFT} d

*SEV component Description*

<span id="page-32-1"></span>**[CP\_SWS\_Fw\_60024]**{DRAFT} d

*SEV component Description*

<span id="page-32-2"></span>**[CP\_SWS\_Fw\_60025]**{DRAFT} d

*SEV component Description*

Context Data • [FirewallRule](#page-57-0) Shortname

Context Data • [FirewallRule](#page-57-0) Shortname

Context Data • [FirewallRule](#page-57-0) Shortname

protocol

Context Data • [FirewallRule](#page-57-0) Shortname

<span id="page-33-0"></span>**[CP\_SWS\_Fw\_60026]**{DRAFT} d

*SEV component Description*

SEV ID 57

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

SEV ID 58

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

SEV ID 59

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

<span id="page-33-2"></span>**[CP\_SWS\_Fw\_60028]**{DRAFT} d

*SEV component Description*

<span id="page-33-1"></span>**[CP\_SWS\_Fw\_60027]**{DRAFT} d

*SEV component Description*

SD protocol

Context Data • [FirewallRule](#page-57-0) Shortname

Name SEV\_FW\_PACKET\_BLOCKED\_SOMEIPSD\_MISMATCH

• Complete SOME/IP SD header

Name SEV\_FW\_PACKET\_BLOCKED\_DDS\_MISMATCH

• Complete DDS-RTPS Header

Name SEV\_FW\_PACKET\_BLOCKED\_DOIP\_MISMATCH

• Complete DoIP header

[DDS-RTPS](#page-7-7) protocol

Context Data • [FirewallRule](#page-57-0) Shortname

protocol

Context Data • [FirewallRule](#page-57-0) Shortname

Description A network packet was blocked due to a rule mismatch in the

Description A network packet was blocked due to a rule mismatch in the SOME/IP

**Table 7.9: SOME/IP SD SEV**

**Table 7.10: DDS SEV**

Description A network packet was blocked due to a rule mismatch in the DoIP

**Table 7.11: DoIP SEV**

34 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-34-1"></span>**[CP\_SWS\_Fw\_60029]**{DRAFT} d

*SEV component Description*

<span id="page-34-0"></span>**[CP\_SWS\_Fw\_60002]**{DRAFT} d

*SEV component Description*

SEV ID 60

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

SEV ID 61

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

SEV ID 62

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

SEV ID 63

<span id="page-34-2"></span>**[CP\_SWS\_Fw\_60030]**{DRAFT} d

*SEV component Description*

<span id="page-34-3"></span>**[CP\_SWS\_Fw\_60031]**{DRAFT} d

*SEV component Description*

Name SEV\_FW\_PACKET\_BLOCKED\_GENERIC\_MISMATCH

inspection level

Context Data • [FirewallRule](#page-57-0) Shortname

Context Data • [FirewallRule](#page-57-0) Shortname

Context Data • [FirewallRule](#page-57-0) Shortname

Context Data • FirewallRule Shortname

Description A network packet was blocked due to a rule mismatch on generic

Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_MAXCONNECTIONS

TCP connections was reached

• Complete TCP Header

Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_TIMEOUT Description A network packet was blocked due to TCP timeout

• Complete TCP header

Description A network packet was blocked due to the maximal number of open

**Table 7.13: TCP Max Connections SEV**

**Table 7.14: TCP Timeout SEV**

Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_STATETRANSITION

Description A network packet was blocked due to an invalid TCP state transition

**Table 7.15: TCP state machine SEV**

35 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Table 7.12: Generic SEV**

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

SEV ID 64

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

SEV ID TBD

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

<span id="page-35-0"></span>**7.6.2 Raising SEvs**

<span id="page-35-1"></span>**[CP\_SWS\_Fw\_60003]**{DRAFT} d

*SEV component Description*

<span id="page-35-3"></span>**[CP\_SWS\_Fw\_60032]**{DRAFT} d

*SEV component Description*

Context Data • Bucket ID

Name SEV\_FW\_PACKET\_BLOCKED\_RATELIMIT

• Source MAC address

Context Data • [FirewallRule](#page-57-0) Shortname

• Count value

to block unspecified network packets as default action.

Description A network packet was blocked due to the rate limit was reached

Name SEV\_FW\_PACKET\_BLOCKED\_BY\_PERSTREAMFILTERING

Description A network packet was blocked due to per-stream filtering in the switch

**Table 7.17: Firewall per-stream filtering SEV**

With regards to the general pattern matching process, the Firewall can raise [SEv](#page-7-10)s in two cases: Either the network packet does not match any [FirewallRule](#page-57-0) and the default action is performed or the network packet matches a defined [FirewallRule](#page-57-0) and the respective action is performed. In this release, [SEv](#page-7-10)s are only raised in the first case, i.e. if no [FirewallRule](#page-57-0) matches. The second case will be added in a later release. In the no-match case, [SEv](#page-7-10)s make only sense when the firewall is configured

In this case, the Firewall has to identify on which network protocol the violation occurred to raise the corresponding [SEv](#page-7-10). To this end, the Firewall has to identify the rule that fits

<span id="page-35-2"></span>**[CP\_SWS\_Fw\_60004]**{DRAFT} dIf a network packet is blocked by the default action, the Firewall shall identify the network protocol that was not matching the [Firewall-](#page-57-0)[Rule](#page-57-0)s. To this end, the Firewall shall iterate over all [FirewallRule](#page-57-0)s and identify the rules for which most of the protocol fields have matched the actual network packet

36 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

the no-matched network packet best by calculating the least distance as follows:

**Table 7.16: Rate limit SEV**

**SOME/IP** *Service ID*

data starting from the lowest ISO [OSI Layer](#page-6-6) and going the ISO [OSI Layer](#page-6-6)s upwards. The protocol of the first ISO [OSI Layer](#page-6-6), starting from the lowest ISO [OSI](#page-6-6) [Layer](#page-6-6), which has a non match is the network protocol that shall be considered not to

> **TCP** *Port*

Network Packet 1.2.3.4 1000 0xABCD FW Rule #1 1.2.3.4 1000 0x1234 FW Rule #2 1.2.3.4 1000 0x3456 FW Rule #3 1.2.3.4 2000 0x5678 FW Rule #4 5.6.7.8 3000 0x5678 FW Rule #5 5.6.7.8 3000 0xABCD

**Figure 7.5: SEV protocol matching process**

The incoming network packet matches none of the defined rules, so the default action applies here. The network packet matches the [FirewallNetworkLay](#page-67-0)[erIpv4FilterConfig](#page-67-0) and [FirewallTransportLayerFilterConfig](#page-79-1) for rule number 1 and 2, only [FirewallNetworkLayerIpv4FilterConfig](#page-67-0) for rule number 3 and only [FirewallSomeipProtocolFilterConfig](#page-87-0) for rule number 5. Rule 1 and 2 have the most succeeding matching ISO [OSI Layer](#page-6-6)s starting from the lowest network layer (in contrast to Rule 5, for example, that has a match on SOME/IP layer but no matches on lower layers.). The rule mismatch is hence occurring on the

<span id="page-36-2"></span>**[CP\_SWS\_Fw\_60033]**{DRAFT} dIf security event reporting has been enabled for the Firewall module ([FirwallEnableSecurityEventReporting](#page-51-1) = true) the respective security events shall be reported to the IdsM via the interfaces defined in

<span id="page-36-0"></span>**[CP\_SWS\_Fw\_60005]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-57-0)s is Ethernet, the Firewall shall raise the [SEv](#page-7-10) [SEV\\_FW\\_PACKET\\_BLOCKED\\_DATALINKLAYER\\_MIS-](#page-30-1)

<span id="page-36-1"></span>**[CP\_SWS\_Fw\_60006]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-57-0)s is IPv4, the Firewall shall raise the [SEv](#page-7-10) [SEV\\_FW\\_PACKET\\_BLOCKED\\_IPV4\\_MISMATCH](#page-30-2) to the [IdsM](#page-7-2).c

37 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

match the [FirewallRule](#page-57-0)s.c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

**IP**  *IP addr*

SOME/IP layer and a [SEv](#page-7-10) shall be raised for this protocol.

CP\_SWS\_BSWGeneral [\[4\]](#page-8-6).c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

[MATCH](#page-30-1) to the [IdsM](#page-7-2).c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

The following example illustrates the mechanism

**Protocol** *Field*

<span id="page-37-0"></span>**[CP\_SWS\_Fw\_60007]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-57-0)s is IPv6, the Firewall shall raise the [SEv](#page-7-10) [SEV\\_FW\\_PACKET\\_BLOCKED\\_IPV6\\_MISMATCH](#page-30-3) to the [IdsM](#page-7-2).c

<span id="page-37-1"></span>**[CP\_SWS\_Fw\_60008]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-57-0)s is ICMP, the Firewall shall raise the [SEv](#page-7-10) [SEV\\_FW\\_PACKET\\_BLOCKED\\_ICMP\\_MISMATCH](#page-30-4) to the [IdsM](#page-7-2).c

<span id="page-37-2"></span>**[CP\_SWS\_Fw\_60009]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-57-0)s is TCP, the Firewall shall raise the [SEv](#page-7-10) [SEV\\_FW\\_PACKET\\_BLOCKED\\_TCP\\_MISMATCH](#page-30-5) to the [IdsM](#page-7-2).c

<span id="page-37-3"></span>**[CP\_SWS\_Fw\_60010]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-57-0)s is UDP, the Firewall shall raise the [SEv](#page-7-10) [SEV\\_FW\\_PACKET\\_BLOCKED\\_UDP\\_MISMATCH](#page-30-6) to the [IdsM](#page-7-2).c

<span id="page-37-4"></span>**[CP\_SWS\_Fw\_60011]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-57-0)s is SOME/IP, the Firewall shall raise the [SEv](#page-7-10) [SEV\\_FW\\_PACKET\\_BLOCKED\\_SOMEIP\\_MISMATCH](#page-30-7) to the

<span id="page-37-5"></span>**[CP\_SWS\_Fw\_60012]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-57-0)s is SOME/IP-SD, the Firewall shall raise the [SEv](#page-7-10) [SEV\\_FW\\_PACKET\\_BLOCKED\\_SOMEIPSD\\_MISMATCH](#page-30-8)

<span id="page-37-6"></span>**[CP\_SWS\_Fw\_60013]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-57-0)s is DDS, the Firewall shall raise the [SEv](#page-7-10) [SEV\\_FW\\_PACKET\\_BLOCKED\\_DDS\\_MISMATCH](#page-30-9) to the [IdsM](#page-7-2).c

<span id="page-37-7"></span>**[CP\_SWS\_Fw\_60014]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-57-0)s is DoIP, the Firewall shall raise the [SEv](#page-7-10) [SEV\\_FW\\_PACKET\\_BLOCKED\\_DOIP\\_MISMATCH](#page-30-10) to the [IdsM](#page-7-2).c

<span id="page-37-8"></span>**[CP\_SWS\_Fw\_60015]**{DRAFT} dIf a network packet is blocked by the default action and no network protocol that was not matching the [FirewallRule](#page-57-0)s could be identified (e.g. because there was a mismatch in the payload using a [FirewallPayload-](#page-109-0)[BytePatternFilterConfig](#page-109-0)), the Firewall shall raise the [SEv](#page-7-10) [SEV\\_FW\\_PACKET\\_-](#page-30-11)

In addition to pattern mismatches, the Firewall shall also raise [SEv](#page-7-10)s for network packets

38 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

[BLOCKED\\_GENERIC\\_MISMATCH](#page-30-11) to the [IdsM](#page-7-2).c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

that have been blocked due to the stateful nature of TCP

*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

[IdsM](#page-7-2).c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

to the [IdsM](#page-7-2).c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

<span id="page-38-2"></span>**[CP\_SWS\_Fw\_60016]**{DRAFT} dIf a network packet is blocked due to the maximum number of connections reached (described in [\[CP\\_SWS\\_Fw\\_30013\]](#page-18-2)), the Firewall shall raise the [SEv](#page-7-10) [SEV\\_FW\\_PACKET\\_BLOCKED\\_TCP\\_MAXCONNECTIONS](#page-30-12) to the

<span id="page-38-3"></span>**[CP\_SWS\_Fw\_60017]**{DRAFT} dIf a network packet is blocked due to the TCP timeout filter described in [\[CP\\_SWS\\_Fw\\_30011\]](#page-17-5), the Firewall shall raise the [SEv](#page-7-10) [SEV\\_FW\\_-](#page-30-13)

<span id="page-38-4"></span>**[CP\_SWS\_Fw\_60018]**{DRAFT} dIf a network packet is blocked due to the TCP state transition filter described in [\[CP\\_SWS\\_Fw\\_30014\]](#page-18-3), the Firewall shall raise the [SEv](#page-7-10) [SEV\\_FW\\_PACKET\\_BLOCKED\\_TCP\\_STATETRANSITION](#page-30-14) to the [IdsM](#page-7-2).c*[\(FO\\_RS\\_Fw\\_-](#page-12-9)*

Finally, network packets can also be dropped due to the rate limiting feature described

<span id="page-38-5"></span>**[CP\_SWS\_Fw\_60019]**{DRAFT} dIf a network packet is blocked due to the rate limiting feature described in [\[CP\\_SWS\\_Fw\\_40005\]](#page-23-4), the Firewall shall raise the [SEv](#page-7-10) [SEV\\_FW\\_-](#page-30-15)

Note that the trigger condition for the [SEv](#page-7-10) [SEV\\_FW\\_PACKET\\_BLOCKED\\_BY\\_PER-](#page-30-16)[STREAMFILTERING](#page-30-16) is described in Chapter [7.5.2.2](#page-27-2) within [\[CP\\_SWS\\_Fw\\_50005\]](#page-28-2).

Section "Error Handling" of the document [\[4\]](#page-8-6) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-38-6"></span>**[CP\_SWS\_Fw\_91000]**{DRAFT} **Definiton of development errors in module Fw** d

*Type of error Related error code Error value*

39 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

FW\_E\_PARAM\_UNINIT 0x00

FW\_E\_ALREADY\_INITIALIZED 0x01

FW\_E\_SWITCHRULEMGMT\_FAILED 0x02

[PACKET\\_BLOCKED\\_TCP\\_TIMEOUT](#page-30-13) to the [IdsM](#page-7-2).c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

[PACKET\\_BLOCKED\\_RATELIMIT](#page-30-15) to the [IdsM](#page-7-2).c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

[IdsM](#page-7-2).c*[\(FO\\_RS\\_Fw\\_00008\)](#page-12-9)*

<span id="page-38-0"></span>**7.7 Error Classification**

the respective subsections below.

<span id="page-38-1"></span>**7.7.1 Development Errors**

API function called before Fw has been fully

The service Fw\_Init is called while the module is

The (de-)activation of switch core firewall rules has

*[00008\)](#page-12-9)*

in Sec. [7.4.2](#page-23-0)

BSW modules.

initialized.

failed.

already initialized.

c*[\(SRS\\_BSW\\_00337\)](#page-12-10)*

<span id="page-39-0"></span>**7.7.2 Runtime Errors**

<span id="page-39-1"></span>**7.7.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-39-2"></span>**7.7.4 Production Errors**

There are no production errors.

<span id="page-39-3"></span>**7.7.5 Extended Production Errors**

There are no extended production errors.

40 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-40-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Eth Eth\_GeneralTypes.h Eth\_DataType

Std Std\_Types.h Std\_ReturnType

<span id="page-40-5"></span>Implementation specific *Type* –

*Description* Configuration data structure of the Fw module **Tags:** atp.Status=draft

*Comment* –

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

<span id="page-40-9"></span>**[CP\_SWS\_Fw\_91012] Definition of imported datatypes of module Fw** d

Eth\_GeneralTypes.h Eth\_FrameType

Std\_Types.h Std\_VersionInfoType

<span id="page-40-7"></span>**[CP\_SWS\_Fw\_91001]**{DRAFT} **Definition of datatype Fw\_ConfigType** d

<span id="page-40-8"></span>**[CP\_SWS\_Fw\_91002]**{DRAFT} **Definition of datatype Fw\_InspectionResultType** d

5

41 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-40-6"></span>0x00 The network packet shall be

blocked by the network stack

<span id="page-40-1"></span>**8.1 Imported types**

<span id="page-40-2"></span>**8.2 Type definitions**

*Kind* Structure

*Available via* Fw.h

*Kind* Type *Derived from* uint8

<span id="page-40-4"></span>**8.2.2 InspectionResultType**

*Name* Fw\_InspectionResultType (draft)

*Range* FW\_BLOCK\_NETWORK\_ PACKET

*Name* Fw\_ConfigType (draft)

<span id="page-40-3"></span>**8.2.1 ConfigType**

*Elements*

c*()*

c*()*

0x01 The network packet shall be

4

FW\_ALLOW\_NETWORK\_

<span id="page-41-3"></span>**[CP\_SWS\_Fw\_91003]**{DRAFT} **Definition of API function Fw\_Init** d

[const Fw\\_ConfigType\\*](#page-40-5) configPtr

*Description* Service to initialize the module Fw. It initializes all variables and sets the module state to

<span id="page-41-4"></span>**[CP\_SWS\_Fw\_91004]**{DRAFT} **Definition of API function Fw\_GetVersionInfo** d

const Std\_VersionInfoType\* versionInfo

5

42 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

*Parameters (in)* configPtr Component configuration structure

*Description* Available inspection results of the firewall module. **Tags:** atp.Status=draft

PACKET

*Available via* Fw\_Types.h

<span id="page-41-0"></span>**8.3 Function definitions**

*Service Name* Fw\_Init (draft) *Syntax* void Fw\_Init (

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fw.h

<span id="page-41-2"></span>**8.3.2 GetVersionInfo**

*Service ID [hex]* 0x01

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Service Name* Fw\_GetVersionInfo (draft) *Syntax* void Fw\_GetVersionInfo (

)

c*()*

)

initialized.

**Tags:** atp.Status=draft

c*()*

<span id="page-41-1"></span>**8.3.1 Init**

AUTOSAR CP R23-11

allowed by the network stack

4

*Parameters (out)* versionInfo Pointer to where to store the version information. Parameter must not be NULL.

*Description* Returns version information, vendor ID and AUTOSAR module ID of the component.

<span id="page-42-1"></span>**[CP\_SWS\_Fw\_91006]**{DRAFT} **Definition of API function Fw\_InspectPacket** d

[Fw\\_InspectionResultType\\*](#page-40-6) InspectionResultPtr

CtrlIdx Index of the physical Ethernet controller within the context of the

PhysAddrPtr Pointer to Physical source address (MAC address in network byte order) of received Ethernet frame

StreamHandleIdxPtr Pointer to the StreamHandleIdx that matched this network packet

E\_NOT\_OK: The network packet inspection could not be carried

Ethernet Interface

DataPtr Pointer to payload of received Ethernet frame. LenByte Length (bytes) of the payload in received frame.

out successfully

*Description* This function inspects the network packet against the list of pre-defined firewall rules and returns the inspection result within the InspectionResultPtr.

43 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

FrameType Frame type of received Ethernet frame IsBroadcast parameter to indicate a broadcast frame

**Tags:** atp.Status=draft

*Parameters (inout)* None

*Return value* None

*Available via* Fw.h

<span id="page-42-0"></span>**8.3.3 InspectPacket**

*Service ID [hex]* 0x3

*Parameters (inout)* None

*Available via* Fw.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Fw\_InspectPacket (draft)

)

*Syntax* Std\_ReturnType Fw\_InspectPacket ( uint8 CtrlIdx,

> Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const Eth\_DataType\* DataPtr,

uint8\* StreamHandleIdxPtr,

*Parameters (out)* InspectionResultPtr Pointer to the inspection result of the firewall *Return value* Std\_ReturnType E\_OK: The inspection was carried out successfully

**Tags:** atp.Status=draft

c*[\(FO\\_RS\\_Fw\\_00001,](#page-12-2) [FO\\_RS\\_Fw\\_00002,](#page-12-3) [FO\\_RS\\_Fw\\_00003\)](#page-12-4)*

uint16 LenByte,

c*()*

<span id="page-43-3"></span>**[CP\_SWS\_Fw\_91007]**{DRAFT} **Definition of API function Fw\_SetFirewallState** d

<span id="page-43-4"></span>**[CP\_SWS\_Fw\_91008]**{DRAFT} **Definition of callback function Fw\_StreamHandle**

const uint8\* StreamHandleIdxStatisticsPtr

NumberOfBuckets Number of counting buckets in the switch

5

44 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

Pointer to the bucket counter values

uint16 FirewallState

*Parameters (in)* FirewallState State into which the firewall shall go

*Description* This function is invoked by the BswM to indicate ECU state changes.

**Tags:** atp.Status=draft

This is a list of functions provided for other modules.

*Service Name* Fw\_StreamHandleIdxStatistics (draft)

)

*Syntax* void Fw\_StreamHandleIdxStatistics ( uint8 SwitchIdx, uint8 NumberOfBuckets,

> StreamHandleIdx StatisticsPtr

<span id="page-43-0"></span>**8.3.4 SetFirewallState**

*Service ID [hex]* 0x4

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fw.h

<span id="page-43-1"></span>**8.4 Callback notifications**

<span id="page-43-2"></span>**8.4.1 StreamHandleIdxStatistics**

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-12-7)*

**IdxStatistics** d

*Parameters (in)*

*Service ID [hex]* 0x5

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Fw\_SetFirewallState (draft) *Syntax* void Fw\_SetFirewallState (

)

4 *Description* The function is called by the EthIf once it has successfully retrieved the bucket counter values

<span id="page-44-2"></span>**[CP\_SWS\_Fw\_91009]**{DRAFT} **Definition of callback function Fw\_StreamHandle**

returned

inactive)

*Description* The function is called by the EthIf once it has successfully set the StreamHandleIdx in the

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

45 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver StreamHandleIdxPtr Pointer to the StreamHandleIdx for which the current status is

Activity status of the StreamHandleIdx (True = active, False =

from the switch. **Tags:** atp.Status=draft

*Available via* Fw\_Cbk.h

<span id="page-44-0"></span>**8.4.2 StreamHandleIdxConfiguration**

*Service Name* Fw\_StreamHandleIdxConfiguration (draft)

)

Status

switch.

*Syntax* void Fw\_StreamHandleIdxConfiguration ( uint8 SwitchIdx,

StreamHandleIdxActivity

**Tags:** atp.Status=draft

uint8 StreamHandleIdxPtr,

boolean StreamHandleIdxActivityStatus

c*[\(FO\\_RS\\_Fw\\_00011\)](#page-12-8)*

**IdxConfiguration** d

*Service ID [hex]* 0x6

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fw\_Cbk.h

<span id="page-44-1"></span>**8.5 Scheduled functions**

c*[\(FO\\_RS\\_Fw\\_00011\)](#page-12-8)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-45-4"></span>**[CP\_SWS\_Fw\_91005]**{DRAFT} **Definition of API function Fw\_MainFunction** d

*Description* This function is called periodically. It is used to perform asynchronous function calls (e.g. to the

Note: This section defines all interfaces, which are required to fulfill the core function-

This section defines all interfaces, which are required to fulfill an optional functionality

46 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-45-5"></span>**[CP\_SWS\_Fw\_91011] Definition of mandatory interfaces in module Fw** d

<span id="page-45-0"></span>**8.5.1 MainFunction**

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fw.h

<span id="page-45-1"></span>**8.6 Expected interfaces**

<span id="page-45-2"></span>**8.6.1 Mandatory interfaces**

ality of the module.

There are no mandatory interfaces.

<span id="page-45-3"></span>**8.6.2 Optional interfaces**

of the module.

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Fw\_MainFunction (draft) *Syntax* void Fw\_MainFunction (

> void )

switch driver).

**Tags:** atp.Status=draft

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

bucket counter statistics from the switch.

control the activity status of a StreamHandleIdx in

EthIf.h This function is called by the Firewall module to get

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

security events to the IdsM.

EthIf.h This function is called by the Firewall module to

the switch.

<span id="page-46-2"></span>**[CP\_SWS\_Fw\_91010] Definition of optional interfaces in module Fw** d

Det\_ReportError Det.h Service to report development errors.

IdsM\_SetSecurityEvent IdsM.h This API is the application interface to report

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

47 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

*API Function Header File Description*

EthIf\_GetStreamHandleIdxStatistics

<span id="page-46-0"></span>**8.6.3 Configurable interfaces**

<span id="page-46-1"></span>**8.7 Service Interfaces**

are not fixed because they are configurable.

No service interfaces are required by the Firewall

EthIf\_SetStreamHandleIdx Configuration (draft)

(draft)

c*()*

<span id="page-47-0"></span>**9 Sequence diagrams**

<span id="page-47-1"></span>**9.1 Switch core filter rule extraction**

<span id="page-47-2"></span>**9.2 Switch core filter rule counter statistics**

<span id="page-47-3"></span>**9.3 Switch core filter rule management**

**Figure 9.1: Extraction of the switch filter rule from the modified network packet header**

**Figure 9.2: Polling mechanism to retrieve the switch core filter rule counter values**

**Figure 9.3: Management mechanism for switch core filter rules**

48 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-48-0"></span>**10 Configuration specification**

<span id="page-48-1"></span>**10.1 How to read this chapter**

Firewall.

SWS\_BSWGeneral.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-48-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-48-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

49 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

intend to leave Chapter [10.1](#page-48-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-119-0) specifies published information of the module Firewall.

<span id="page-48-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-13-0) and Chapter [8.](#page-40-0)

FirewallDevErrorDetect: EcucBooleanParamDef defaultValue = false

FirewallVersionInfoApi: EcucBooleanParamDef defaultValue = false

FirewallMainFunctionPeriod: EcucFloatParamDef

FirwallEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

FirewallSwitchRuleMgmtTimeout: EcucFloatParamDef

min = 0 max = INF defaultValue = 0.05

+parameter

+parameter

+parameter

+parameter

<span id="page-49-1"></span>**Figure 10.1: General Firewall Configuration**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[FirewallConfig](#page-52-2) 1 Firewall Rule that defines the control information in individual packets.

[FirewallGeneral](#page-50-0) 1 Contains the general configuration parameters of the module.

[FirewallRule](#page-57-0) 1..\* Firewall Rule that defines the control information in individual packets.

5

50 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

+parameter

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-49-0"></span>**10.2.1 FirewallGeneral**

Firewall: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

FirewallSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Configuration of the Firewall module.

**Container Name Multiplicity Scope / Dependency**

+subContainer

**SWS Item [ECUC\_Fw\_00001]**

**Module Name** Firewall

**Post-Build Variant Support** true

**Included Containers**

4

activated (via the FirewallStateRef).

**Tags:** atp.Status=draft

<span id="page-50-0"></span>**Tags:** atp.Status=draft

0..\* Polling of switch bucket counter statistics **Tags:** atp.Status=draft

[FirewallState](#page-53-0) 1..\* Collection of Firewall states in which the Firewall may be

[FirewallStateDependentRules](#page-54-1) 1..\* Firewall rules that are defined in a firewall state

**Description** Contains the general configuration parameters of the module. **Tags:** atp.Status=draft

**Description** Switches the development error detection and notification on or off.

**Tags:** atp.Status=draft

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** Execution cycle of the respective Firewall\_MainFunction instance in seconds.

**Link time** –

**Post-build time** –

5

51 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

[FirewallSwitchBucketCounter](#page-110-1)

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00005] Parameter Name** FirewallMainFunctionPeriod

**Type** EcucFloatParamDef

**Parent Container** [FirewallGeneral](#page-50-0)

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.05 **Post-Build Variant Value** false

**SWS Item [ECUC\_Fw\_00002] Container Name** FirewallGeneral **Parent Container** [Firewall](#page-49-1)

**SWS Item [ECUC\_Fw\_00003] Parameter Name** FirewallDevErrorDetect **Parent Container** [FirewallGeneral](#page-50-0)

**Type** EcucBooleanParamDef

[Statistics](#page-110-1)

<span id="page-51-0"></span>4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Timeout to wait for a confirmation of a switch core configuration request.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

5

52 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-51-1"></span>false: reporting is disabled. **Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Description** Pre-processor switch for enabling version info API support. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00142]**

**Type** EcucFloatParamDef

**Parent Container** [FirewallGeneral](#page-50-0)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00116]**

**Type** EcucBooleanParamDef

**Parent Container** [FirewallGeneral](#page-50-0)

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Parameter Name** FirwallEnableSecurityEventReporting

**SWS Item [ECUC\_Fw\_00004] Parameter Name** FirewallVersionInfoApi **Parent Container** [FirewallGeneral](#page-50-0)

**Type** EcucBooleanParamDef

**Parameter Name** FirewallSwitchRuleMgmtTimeout

the security events that the Firwall module shall report to the Ids M in case the coresponding security related event occurs (and if FirewallEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended

> FirewallStateId: EcucIntegerParamDef

BswMAvailableActions: EcucChoiceContainerDef

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

by vendor-specific security events.

BswM

+choice

+parameter

**Tags:** atp.Status=draft

4

[FirewallSecurityEventRefs](#page-113-0) 0..1 Container for the references to IdsMEvent elements representing

**Post-build time** –

FirewallState: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

BswMSetFirewallState: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.2: Connection to the BswM**

<span id="page-52-1"></span>5

53 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

+reference

**Description** Firewall Rule that defines the control information in individual packets.

<span id="page-52-2"></span>**Tags:** atp.Status=draft

+destination

BswMFirewallStateRef: EcucReferenceDef requiresSymbolicNameValue = true

**Scope / Dependency** scope: ECU

<span id="page-52-0"></span>**10.2.2 Connection to BswM**

Firewall: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

**SWS Item [ECUC\_Fw\_00141] Container Name** FirewallConfig **Parent Container** [Firewall](#page-49-1)

**SWS Item [ECUC\_Fw\_00106] Parameter Name** FirewallInitialStateRef **Parent Container** [FirewallConfig](#page-52-2)

**Configuration Parameters**

**Container Name Multiplicity Scope / Dependency**

+container

**Included Containers**

4

**Description** Collection of Firewall states in which the Firewall may be activated (via the Firewall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Description** Reference to the Firewall State that is defined as the default state. **Tags:** atp.Status=draft

**Multiplicity** 1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** –

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Fw\_00107] Container Name** FirewallState **Parent Container** [Firewall](#page-49-1)

**SWS Item [ECUC\_Fw\_00108] Parameter Name** FirewallStateId **Parent Container** [FirewallState](#page-53-0)

<span id="page-53-0"></span>StateRef).

**Description** Parameter that identifies the Firewall State.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

54 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Type** Reference to [FirewallState](#page-53-0)

**SWS Item [ECUC\_Fw\_00006]**

**SWS Item [ECUC\_Fw\_00007] Parameter Name** FirewallDefaultAction **Parent Container** [FirewallStateDependentRules](#page-54-1) **Description** This attribute defines a defaultAction.

**Type** EcucEnumerationParamDef

**Parent Container** [Firewall](#page-49-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Fw\_00109] Parameter Name** FirewallStateRef

**Parent Container** [FirewallStateDependentRules](#page-54-1)

**Type** Reference to [FirewallState](#page-53-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Range**

**Container Name** FirewallStateDependentRules

**Description** Firewall rules that are defined in a firewall state

<span id="page-54-1"></span>**Tags:** atp.Status=draft

<span id="page-54-0"></span>**Tags:** atp.Status=draft

ALLOW –

BLOCK –

**Description** Reference to firewall states in which the Firewall is active. If one of the referenced

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

55 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-54-2"></span>Firewall States is active then the firewall rule shall be considered active as well.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

[FirewallActionForMatchingRules](#page-59-1) 1..\* Firewall action that is performed if the referenced pattern

matches.

56 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

+reference

ALLOW: EcucEnumerationLiteralDef

<span id="page-56-0"></span>**10.2.3 Filter Rules**

Firewall: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallStateDependentRules: EcucParamConfContainerDef lowerMultiplicity = 1

> FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+reference

FirewallState: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EcucParamConfContainerDef

FirewallActionForMatchingRules: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

FirewallMatchingIngressRule: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+destination

+container

+container

+container

+container

upperMultiplicity = \* FirewallDefaultAction:

+parameter

FirewallMatchingEgressRule: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

BLOCK: EcucEnumerationLiteralDef

+parameter

+literal

+literal

EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallAction: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

FirewallBucketSize: EcucIntegerParamDef

FirewallRefillAmount: EcucIntegerParamDef

> FirewallStateId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

> min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

FirewallConfig: upperMultiplicity = 1

+reference

+parameter

+destination

+destination

**Figure 10.3: Firewall Filter Rules**

57 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

+parameter

+parameter

FirewallInitialStateRef: EcucReferenceDef lowerMultiplicity = 1 AUTOSAR CP R23-11

FirewallStateRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallDataLinkFilterConfig: EcucParamConfContainerDef

FirewallNetworkLayerFilterConfig: EcucParamConfContainerDef

FirewallTransportLayerFilterConfig: EcucParamConfContainerDef

FirewallSomeipSdFilterConfig: EcucParamConfContainerDef

FirewallSomeipProtocolFilterConfig: EcucParamConfContainerDef

FirewallPayloadBytePatternFilterConfig: EcucParamConfContainerDef

FirewallDdsFilterConfig: EcucParamConfContainerDef

FirewallDoipFilterConfig: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

**Description** Firewall Rule that defines the control information in individual packets.

<span id="page-57-0"></span>**Tags:** atp.Status=draft

**Figure 10.4: Firewall Filter Rule with respective subrules**

<span id="page-57-1"></span>5

58 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

Firewall: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

**SWS Item [ECUC\_Fw\_00011] Container Name** FirewallRule **Parent Container** [Firewall](#page-49-1)

**SWS Item [ECUC\_Fw\_00027] Parameter Name** FirewallBucketSize **Parent Container** [FirewallRule](#page-57-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

5

59 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X All Variants

**Description** This attribute defines the capacity of the queue for rate limitation (leaky-bucket

**Link time** –

**Post-build time** –

<span id="page-58-0"></span>per second (leaky-bucket Algorithm).

**Tags:** atp.Status=draft

**Description** This attribute defines the output rate that describes how many packets leave the queue

Algorithm).

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

[FirewallDdsFilterConfig](#page-96-1) 0..1 Configuration of filter rules for Dds

[FirewallDoipFilterConfig](#page-102-1) 0..1 Configuration of filter rules for DoIP

[FirewallDataLinkFilterConfig](#page-61-1) 0..1 Configuration of filter rules on the DataLink layer

**SWS Item [ECUC\_Fw\_00026] Parameter Name** FirewallRefillAmount **Parent Container** [FirewallRule](#page-57-0)

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

**Tags:** atp.Status=draft

4

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-59-1"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

60 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

0..1 Configuration of a generic firewall rule that defines the individual bytes of a message that shall match.

[FirewallNetworkLayerFilterConfig](#page-66-1) 0..1 Configuration of filter rules on the Network layer

[FirewallSomeipProtocolFilterConfig](#page-87-0) 0..1 Configuration of SOME/IP Protocol firewall rules

[FirewallSomeipSdFilterConfig](#page-93-1) 0..1 Configuration of SOME/IP Service Discovery firewall rules

[FirewallTransportLayerFilterConfig](#page-79-1) 0..1 Configuration of filter rules on Transport Layer level.

**Description** Firewall action that is performed if the referenced pattern matches. **Tags:** atp.Status=draft

**Description** Action that is performed by the firewall if the matchingRule is fulfilled.

ALLOW –

BLOCK –

<span id="page-59-0"></span>**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

[Config](#page-109-0)

[FirewallPayloadBytePatternFilter](#page-109-0)

**SWS Item [ECUC\_Fw\_00008]**

**SWS Item [ECUC\_Fw\_00009] Parameter Name** FirewallAction

**Parent Container** [FirewallActionForMatchingRules](#page-59-1)

**Type** EcucEnumerationParamDef

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Range**

**Container Name** FirewallActionForMatchingRules **Parent Container** [FirewallStateDependentRules](#page-54-1)

**SWS Item [ECUC\_Fw\_00143]**

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**Parameter Name** FirewallMatchingEgressRule **Parent Container** [FirewallActionForMatchingRules](#page-59-1)

**Type** Reference to [FirewallRule](#page-57-0)

**SWS Item [ECUC\_Fw\_00010]**

**Parameter Name** FirewallMatchingIngressRule **Parent Container** [FirewallActionForMatchingRules](#page-59-1)

**Type** Reference to [FirewallRule](#page-57-0)

**Description** Firewall rule expression against which the egress network traffic is matched.

**Description** Firewall rule expression against which the ingress network traffic is matched.

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

61 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

FirewallFilterMACAddressKey: EcucStringParamDef regularExpression = ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

FirewallFilterMACAddressMask: EcucStringParamDef regularExpression = ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

minLength = 17 maxLength = 17

minLength = 17 maxLength = 17

+parameter

+parameter

+parameter

+parameter

<span id="page-61-0"></span>**10.2.3.1 Data link layer configuration**

FirewallFilterMACSrcAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallFilterMACDestAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> FirewallFilterVlanId: EcucIntegerParamDef

FirewallFilterVlanPriority: EcucIntegerParamDef

**Figure 10.5: Data link layer configuration**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

FirewallFilterEtherType: EcucIntegerParamDef

min = 0 max = 4094 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Configuration of filter rules on the DataLink layer

<span id="page-61-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-61-2"></span>5

62 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

**SWS Item [ECUC\_Fw\_00139]**

**SWS Item [ECUC\_Fw\_00017] Parameter Name** FirewallFilterEtherType **Parent Container** [FirewallDataLinkFilterConfig](#page-61-1) **Description** Definition of the filter Ether Type.

**Parent Container** [FirewallRule](#page-57-0)

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** FirewallDataLinkFilterConfig

+parameter

+subContainer

+subContainer

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallDataLinkFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

63 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 4094 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Fw\_00018] Parameter Name** FirewallFilterVlanPriority **Parent Container** [FirewallDataLinkFilterConfig](#page-61-1) **Description** Definition of the filter VLAN Priority.

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Fw\_00016] Parameter Name** FirewallFilterVlanId

**Type** EcucIntegerParamDef

**Parent Container** [FirewallDataLinkFilterConfig](#page-61-1) **Description** Definition of the filter VLAN ID.

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

[FirewallFilterMACDestAddress](#page-63-0) 0..1 Configuration of one MAC destination filter.

[FirewallFilterMACSrcAddress](#page-64-0) 0..1 Configuration of one MAC source filter.

**Tags:** atp.Status=draft

**Description** Specifies the 48-bit physical address (MAC address) key value. **Tags:** atp.Status=draft

**Description** Specifies the 48-bit physical address (MAC address) mask value. **Tags:** atp.Status=draft

<span id="page-63-1"></span>5

64 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Value Configuration Class**

**Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00013]**

**SWS Item [ECUC\_Fw\_00014]**

**Type** EcucStringParamDef

**Parameter Name** FirewallFilterMACAddressKey **Parent Container** [FirewallFilterMACDestAddress](#page-63-0)

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Length** 17-17

**Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00015]**

**Type** EcucStringParamDef

**Parameter Name** FirewallFilterMACAddressMask **Parent Container** [FirewallFilterMACDestAddress](#page-63-0)

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** FirewallFilterMACDestAddress **Parent Container** [FirewallDataLinkFilterConfig](#page-61-1)

**Description** Configuration of one MAC destination filter.

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

<span id="page-63-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Default value** – **Length** 17-17

**Post-Build Variant Value** true

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Length** 17-17

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00015]**

**Type** EcucStringParamDef

**Parameter Name** FirewallFilterMACAddressMask **Parent Container** [FirewallFilterMACSrcAddress](#page-64-0)

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00012]**

**SWS Item [ECUC\_Fw\_00014]**

**Type** EcucStringParamDef

**Parameter Name** FirewallFilterMACAddressKey **Parent Container** [FirewallFilterMACSrcAddress](#page-64-0)

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Container Name** FirewallFilterMACSrcAddress **Parent Container** [FirewallDataLinkFilterConfig](#page-61-1)

**Description** Configuration of one MAC source filter.

<span id="page-64-0"></span>**Tags:** atp.Status=draft

**Description** Specifies the 48-bit physical address (MAC address) key value. **Tags:** atp.Status=draft

**Description** Specifies the 48-bit physical address (MAC address) mask value. **Tags:** atp.Status=draft

<span id="page-64-1"></span>5

65 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Value Configuration Class**

**No Included Containers**

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

4

66 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Length** 17-17

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

+parameter +parameter

+parameter

+parameter

<span id="page-66-0"></span>**10.2.3.2 IPv4 configuration**

+subContainer

+subContainer

+subContainer

+parameter

FirewallNetworkLayerFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallNetworkLayerIpv4FilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> FirewallFilterIPSrcAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> FirewallFilterIPDestAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallDoNotFragment: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallInternetHeaderLength: EcucIntegerParamDef

EcucIntegerParamDef

FirewallFilterIPv4Ttl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallNetworkLayerIcmpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.6: IPv4 configuration**

<span id="page-66-1"></span>5

67 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

min = 0 max = 65535 lowerMultiplicity = 0

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**SWS Item [ECUC\_Fw\_00030]**

**Parent Container** [FirewallRule](#page-57-0)

**Container Name** FirewallNetworkLayerFilterConfig

+subContainer

+parameter

+parameter

AUTOSAR CP R23-11

FirewallFilterIPAddressKey: EcucStringParamDef

FirewallFilterIPAddressMask: EcucStringParamDef

FirewallDifferentiatedServiceCodePoint: EcucIntegerParamDef

FirewallExplicitCongestionNotification: EcucIntegerParamDef

> EcucBooleanParamDef lowerMultiplicity = 0

> > FirewallIpv4TtlMax: EcucIntegerParamDef

> > FirewallIpv4TtlMin: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255

min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

upperMultiplicity = 1 FirewallMoreFragments:

+parameter

+parameter

+parameter

FirewallIpProtocolNumber: upperMultiplicity = 1

FirewallChecksumVerification: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-67-0"></span>**Tags:** atp.Status=draft

0..1 Configuration of filter rules on the Network layer **Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-67-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

68 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

0..1 Configuration of filter rules for IPv6 on the Network layer

**Description** Configuration of filter rules on the Network layer

**Container Name Multiplicity Scope / Dependency**

**Container Name** FirewallNetworkLayerIpv4FilterConfig **Parent Container** [FirewallNetworkLayerFilterConfig](#page-66-1)

**Description** Configuration of filter rules for IPv6 on the Network layer **Tags:** atp.Status=draft

**Description** Defines whether checksum verification is performed or not. **Tags:** atp.Status=draft

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

[FirewallNetworkLayerIpv4Filter](#page-67-0)

[FirewallNetworkLayerIpv6Filter](#page-74-1)

**SWS Item [ECUC\_Fw\_00140]**

**SWS Item [ECUC\_Fw\_00025]**

**Type** EcucBooleanParamDef

**Parameter Name** FirewallChecksumVerification **Parent Container** [FirewallNetworkLayerIpv4FilterConfig](#page-67-0)

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

[Config](#page-67-0)

[Config](#page-74-1)

**Tags:** atp.Status=draft

**SWS Item [ECUC\_Fw\_00040]**

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** –

**Range** 0 .. 65535

**SWS Item [ECUC\_Fw\_00045]**

**Type** EcucIntegerParamDef

**Parameter Name** FirewallExplicitCongestionNotification **Parent Container** [FirewallNetworkLayerIpv4FilterConfig](#page-67-0)

**Description** Filter to match packets with a ECN code point.

**Tags:** atp.Status=draft

5

69 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00041] Parameter Name** FirewallDoNotFragment

**Type** EcucBooleanParamDef

**Parent Container** [FirewallNetworkLayerIpv4FilterConfig](#page-67-0)

**Description** Filter to match packets that have the doNotFragment bit in the Header set.

**Tags:** atp.Status=draft

**Parameter Name** FirewallDifferentiatedServiceCodePoint **Parent Container** [FirewallNetworkLayerIpv4FilterConfig](#page-67-0) **Description** Filter to match packets with a DSCP value.

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

70 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_Fw\_00044] Parameter Name** FirewallIpProtocolNumber

**Type** EcucIntegerParamDef

**Parent Container** [FirewallNetworkLayerIpv4FilterConfig](#page-67-0)

**Description** Filter to match packets with a IP protocol number .

**Tags:** atp.Status=draft

**SWS Item [ECUC\_Fw\_00042]**

**Type** EcucIntegerParamDef

**Parameter Name** FirewallInternetHeaderLength **Parent Container** [FirewallNetworkLayerIpv4FilterConfig](#page-67-0)

**Description** Filter to match packets with a minimum ipv4 header length. **Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-70-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

lifetime of data on the network).

[FirewallFilterIPv4Ttl](#page-72-1) 0..1 Filter to match packets with a ttl value (TimeToLive defines the

[FirewallNetworkLayerIcmpConfig](#page-77-1) 0..1 Configuration of filter rules for ICMP (Internet Control Message Protocol).

**Parent Container** [FirewallNetworkLayerIpv4FilterConfig,](#page-67-0) [FirewallNetworkLayerIpv6FilterConfig](#page-74-1)

71 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

**Description** Filter to match packets that have the moreFragments flag in the Header set.

**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00032] Container Name** FirewallFilterIPDestAddress

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description** Configuration of one IP destination filter.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_Fw\_00043] Parameter Name** FirewallMoreFragments

**Type** EcucBooleanParamDef

**Parent Container** [FirewallNetworkLayerIpv4FilterConfig](#page-67-0)

**Container Name Multiplicity Scope / Dependency**

[FirewallFilterIPDestAddress](#page-70-0) 0..1 Configuration of one IP destination filter.

[FirewallFilterIPSrcAddress](#page-71-0) 0..1 Configuration of one IP source filter.

**SWS Item [ECUC\_Fw\_00033] Parameter Name** FirewallFilterIPAddressKey **Parent Container** [FirewallFilterIPDestAddress](#page-70-0) **Description** IP address key pattern.

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00034]**

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Fw\_00031] Container Name** FirewallFilterIPSrcAddress

**SWS Item [ECUC\_Fw\_00033] Parameter Name** FirewallFilterIPAddressKey **Parent Container** [FirewallFilterIPSrcAddress](#page-71-0)

**Description** Configuration of one IP source filter.

**Parameter Name** FirewallFilterIPAddressMask **Parent Container** [FirewallFilterIPDestAddress](#page-70-0) **Description** IP address mask pattern.

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

**Tags:** atp.Status=draft

<span id="page-71-1"></span>**Tags:** atp.Status=draft

**Parent Container** [FirewallNetworkLayerIpv4FilterConfig,](#page-67-0) [FirewallNetworkLayerIpv6FilterConfig](#page-74-1)

5

72 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-71-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Filter to match packets with a ttl value (TimeToLive defines the lifetime of data on the

<span id="page-72-2"></span>5

73 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

<span id="page-72-0"></span>**Tags:** atp.Status=draft

**Description** IP address key pattern.

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00034]**

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Fw\_00046] Container Name** FirewallFilterIPv4Ttl

**SWS Item [ECUC\_Fw\_00047] Parameter Name** FirewallIpv4TtlMax **Parent Container** [FirewallFilterIPv4Ttl](#page-72-1)

**Parent Container** [FirewallNetworkLayerIpv4FilterConfig](#page-67-0)

<span id="page-72-1"></span>network).

**Description** Filter to match packets with a max ttl value.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Parameter Name** FirewallFilterIPAddressMask **Parent Container** [FirewallFilterIPSrcAddress](#page-71-0) **Description** IP address mask pattern.

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

74 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00048] Parameter Name** FirewallIpv4TtlMin **Parent Container** [FirewallFilterIPv4Ttl](#page-72-1)

**Type** EcucIntegerParamDef

**Description** Filter to match packets with a min ttl value.

<span id="page-73-0"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef

+parameter

+parameter

+parameter

+parameter

<span id="page-74-0"></span>**10.2.3.3 IPv6 configuration**

FirewallNetworkLayerFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallNetworkLayerIpv6FilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> FirewallFilterIPSrcAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> FirewallFilterIPDestAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> > FirewallIpFlowLabel: EcucIntegerParamDef

min = 1 max = 1048575 lowerMultiplicity = 0 upperMultiplicity = 1 FirewallIpHopLimit: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 FirewallIpNextHeader: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+subContainer

**Description** Configuration of filter rules on the Network layer

**Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**SWS Item [ECUC\_Fw\_00049]**

**Post-Build Variant Multiplicity** true

**Container Name** FirewallNetworkLayerIpv6FilterConfig **Parent Container** [FirewallNetworkLayerFilterConfig](#page-66-1)

+parameter

+parameter

+subContainer

+subContainer

+subContainer

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

FirewallITrafficClass: EcucIntegerParamDef

FirewallNetworkLayerIcmpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.7: IPv6 configuration**

<span id="page-74-1"></span>5

75 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Link time** X VARIANT-LINK-TIME

AUTOSAR CP R23-11

FirewallFilterIPAddressKey: EcucStringParamDef

FirewallFilterIPAddressMask: EcucStringParamDef

4

**Configuration Parameters**

**SWS Item [ECUC\_Fw\_00051] Parameter Name** FirewallIpFlowLabel

**Type** EcucIntegerParamDef

**Range** 1 .. 1048575

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00055] Parameter Name** FirewallIpNextHeader

**Parent Container** [FirewallNetworkLayerIpv6FilterConfig](#page-74-1)

**SWS Item [ECUC\_Fw\_00052] Parameter Name** FirewallIpHopLimit

**Type** EcucIntegerParamDef

**Parent Container** [FirewallNetworkLayerIpv6FilterConfig](#page-74-1)

**Description** Filter to match packets with a minimum hop limit.

**Tags:** atp.Status=draft

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [FirewallNetworkLayerIpv6FilterConfig](#page-74-1)

**Description** Filter to match packets with a defined flow label.

**Tags:** atp.Status=draft

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

76 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

[FirewallNetworkLayerIcmpConfig](#page-77-1) 0..1 Configuration of filter rules for ICMP (Internet Control Message Protocol).

77 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Description** Filter to match packets with a defined type of an extension header. **Tags:** atp.Status=draft

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00056] Parameter Name** FirewallITrafficClass

**Type** EcucIntegerParamDef

**Parent Container** [FirewallNetworkLayerIpv6FilterConfig](#page-74-1)

**Container Name Multiplicity Scope / Dependency**

[FirewallFilterIPDestAddress](#page-70-0) 0..1 Configuration of one IP destination filter.

[FirewallFilterIPSrcAddress](#page-71-0) 0..1 Configuration of one IP source filter.

**Description** Filter to match packets with a defined traffic class or priority. **Tags:** atp.Status=draft

**Type** EcucIntegerParamDef

FirewallChecksumVerification: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> FirewallIcmpType: EcucIntegerParamDef

> FirewallIcmpCode: EcucIntegerParamDef

min = 0 max = 65535

+parameter

+parameter

**Figure 10.8: ICMP configuration**

**Parent Container** [FirewallNetworkLayerIpv4FilterConfig,](#page-67-0) [FirewallNetworkLayerIpv6FilterConfig](#page-74-1) **Description** Configuration of filter rules for ICMP (Internet Control Message Protocol).

**Tags:** atp.Status=draft

**Description** Defines whether checksum verification is performed or not. **Tags:** atp.Status=draft

+parameter

<span id="page-77-1"></span>min = 0 max = 65535

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-77-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

78 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-77-0"></span>**10.2.3.4 ICMP configuration**

**SWS Item [ECUC\_Fw\_00130]**

**SWS Item [ECUC\_Fw\_00025]**

**Type** EcucBooleanParamDef

**Parameter Name** FirewallChecksumVerification **Parent Container** [FirewallNetworkLayerIcmpConfig](#page-77-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** FirewallNetworkLayerIcmpConfig

FirewallNetworkLayerIcmpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**SWS Item [ECUC\_Fw\_00132] Parameter Name** FirewallIcmpCode

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00131] Parameter Name** FirewallIcmpType

**Type** EcucIntegerParamDef

**Parent Container** [FirewallNetworkLayerIcmpConfig](#page-77-1)

**Description** Filter to match packets with the Icmp type.

**Tags:** atp.Status=draft

**Parent Container** [FirewallNetworkLayerIcmpConfig](#page-77-1)

**Description** Filter to match packets with the Icmp code.

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

79 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallFilterSrcPort: EcucParamConfContainerDef

FirewallFilterDestPort: EcucParamConfContainerDef

FirewallChecksumVerification: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

FirewallNumberOfParallelTcpSessions: EcucIntegerParamDef

> FirewallTimeoutCheck: EcucIntegerParamDef

FirewallStateManagementBasedOnTcpFlags: EcucBooleanParamDef

**Figure 10.9: TCP configuration**

80 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

**SWS Item [ECUC\_Fw\_00138]**

**Parent Container** [FirewallRule](#page-57-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** FirewallTransportLayerFilterConfig

**Description** Configuration of filter rules on Transport Layer level.

**Tags:** atp.Status=draft

+parameter

+parameter

+subContainer

+subContainer

+subContainer

<span id="page-79-1"></span>lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-79-0"></span>**10.2.3.5 TCP configuration**

FirewallTransportLayerFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallTransportLayerTcpFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R23-11

FirewallFilterPortLowerValue: EcucIntegerParamDef

FirewallFilterPortUpperValue: EcucIntegerParamDef

min = 0 max = 65535

> min = 0 max = 65535

+parameter

+parameter

+parameter

+parameter

0..1 Configuration of filter rules for TCP on Transport Layer level.

0..1 Configuration of filter rules for UDP on Transport Layer level.

**Tags:** atp.Status=draft

<span id="page-80-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-80-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** This parameter defines the maximal number of TCP Sessions that are allowed to be

5

81 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Included Containers**

[Config](#page-80-0)

[Config](#page-84-1)

[FirewallTransportLayerTcpFilter](#page-80-0)

[FirewallTransportLayerUdpFilter](#page-84-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true

**Range** 0 .. 65535

**SWS Item [ECUC\_Fw\_00035]**

**Type** EcucIntegerParamDef

**Parameter Name** FirewallNumberOfParallelTcpSessions **Parent Container** [FirewallTransportLayerTcpFilterConfig](#page-80-0)

<span id="page-80-2"></span>established.

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Fw\_00019]**

**SWS Item [ECUC\_Fw\_00025]**

**Type** EcucBooleanParamDef

**Parameter Name** FirewallChecksumVerification **Parent Container** [FirewallTransportLayerTcpFilterConfig](#page-80-0)

**Container Name Multiplicity Scope / Dependency**

**Container Name** FirewallTransportLayerTcpFilterConfig **Parent Container** [FirewallTransportLayerFilterConfig](#page-79-1)

**Description** Configuration of filter rules for TCP on Transport Layer level. **Tags:** atp.Status=draft

**Description** Defines whether checksum verification is performed or not. **Tags:** atp.Status=draft

<span id="page-81-1"></span>4

**Description** This attribute defines whether the StateManagement is based on TCP flags or not.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-81-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

82 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00036] Parameter Name** FirewallTimeoutCheck

**Type** EcucIntegerParamDef

**Parent Container** [FirewallTransportLayerTcpFilterConfig](#page-80-0)

**Description** This parameter defines the TCP Session timeout in seconds **Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00037]**

**Type** EcucBooleanParamDef

**Parameter Name** FirewallStateManagementBasedOnTcpFlags **Parent Container** [FirewallTransportLayerTcpFilterConfig](#page-80-0)

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of a destination port filter.

**SWS Item [ECUC\_Fw\_00022] Container Name** FirewallFilterDestPort

**SWS Item [ECUC\_Fw\_00028]**

**Type** EcucIntegerParamDef

**Parameter Name** FirewallFilterPortLowerValue **Parent Container** [FirewallFilterDestPort](#page-82-0)

**Description** Definition of the filter port lower value.

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00029]**

**Type** EcucIntegerParamDef

**Parameter Name** FirewallFilterPortUpperValue **Parent Container** [FirewallFilterDestPort](#page-82-0)

**Description** Definition of the filter port upper value.

**Multiplicity Configuration Class**

**Configuration Parameters**

[FirewallFilterDestPort](#page-82-0) 0..1 Configuration of a destination port filter.

**Parent Container** [FirewallTransportLayerTcpFilterConfig,](#page-80-0) [FirewallTransportLayerUdpFilterConfig](#page-84-1)

[FirewallFilterSrcPort](#page-83-0) 0..1 Configuration of a source port filter.

**Tags:** atp.Status=draft

<span id="page-82-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-82-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

83 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**SWS Item [ECUC\_Fw\_00020] Container Name** FirewallFilterSrcPort

**SWS Item [ECUC\_Fw\_00028]**

**Type** EcucIntegerParamDef

**Parameter Name** FirewallFilterPortLowerValue **Parent Container** [FirewallFilterSrcPort](#page-83-0)

**Description** Definition of the filter port lower value.

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00029]**

**Parent Container** [FirewallFilterSrcPort](#page-83-0)

**Type** EcucIntegerParamDef

**Parameter Name** FirewallFilterPortUpperValue

**Description** Definition of the filter port upper value.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description** Configuration of a source port filter.

**Parent Container** [FirewallTransportLayerTcpFilterConfig,](#page-80-0) [FirewallTransportLayerUdpFilterConfig](#page-84-1)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

84 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-83-0"></span>**Tags:** atp.Status=draft

<span id="page-83-1"></span>**Tags:** atp.Status=draft

<span id="page-83-2"></span>**Tags:** atp.Status=draft

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallFilterSrcPort: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallFilterDestPort: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

**SWS Item [ECUC\_Fw\_00038]**

**SWS Item [ECUC\_Fw\_00025]**

**Type** EcucBooleanParamDef

**Parameter Name** FirewallChecksumVerification

**Parent Container** [FirewallTransportLayerUdpFilterConfig](#page-84-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** FirewallTransportLayerUdpFilterConfig **Parent Container** [FirewallTransportLayerFilterConfig](#page-79-1)

**Description** Configuration of filter rules for UDP on Transport Layer level. **Tags:** atp.Status=draft

**Description** Defines whether checksum verification is performed or not. **Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

85 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

+subContainer

+subContainer

FirewallChecksumVerification: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.10: UDP configuration**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-84-0"></span>**10.2.3.6 UDP configuration**

FirewallTransportLayerFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallTransportLayerUdpFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R23-11

FirewallFilterPortLowerValue: EcucIntegerParamDef

FirewallFilterPortUpperValue: EcucIntegerParamDef

min = 0 max = 65535

> min = 0 max = 65535

<span id="page-84-1"></span>+parameter

+parameter

+parameter

+parameter

4

86 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

[FirewallFilterDestPort](#page-82-0) 0..1 Configuration of a destination port filter.

[FirewallFilterSrcPort](#page-83-0) 0..1 Configuration of a source port filter.

**Included Containers**

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

FirewallSomeipMajorVersion: EcucIntegerParamDef

FirewallSomeipClientId: EcucIntegerParamDef

FirewallSomeipServiceInterfaceId: EcucIntegerParamDef

> FirewallSomeipMethodId: EcucIntegerParamDef

FirewallSomeipMessageType: EcucIntegerParamDef

FirewallSomeipReturnCode: EcucIntegerParamDef

FirewallSomeipProtocolVersion: EcucIntegerParamDef

FirewallSomeipLengthVerification: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

**Figure 10.11: SOME/IP configuration**

87 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-86-0"></span>**10.2.3.7 SOME/IP configuration**

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallSomeipProtocolFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**SWS Item [ECUC\_Fw\_00068]**

**SWS Item [ECUC\_Fw\_00070] Parameter Name** FirewallSomeipClientId

**Type** EcucIntegerParamDef

**Parent Container** [FirewallRule](#page-57-0)

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00075]**

**Type** EcucBooleanParamDef

**Parameter Name** FirewallSomeipLengthVerification **Parent Container** [FirewallSomeipProtocolFilterConfig](#page-87-0)

**Description** Defines whether length verification is performed or not. **Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** FirewallSomeipProtocolFilterConfig

**Parent Container** [FirewallSomeipProtocolFilterConfig](#page-87-0)

**Description** Configuration of SOME/IP Protocol firewall rules

<span id="page-87-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-87-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

88 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Description** Filter for SOME/IP messages in which the clientId in the SOME/IP header matches.

**SWS Item [ECUC\_Fw\_00069]**

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_Fw\_00071] Parameter Name** FirewallSomeipMethodId

**Type** EcucIntegerParamDef

**Parent Container** [FirewallSomeipProtocolFilterConfig](#page-87-0)

**SWS Item [ECUC\_Fw\_00072]**

**Type** EcucIntegerParamDef

**Parameter Name** FirewallSomeipMessageType **Parent Container** [FirewallSomeipProtocolFilterConfig](#page-87-0)

matches.

**Tags:** atp.Status=draft

**Parameter Name** FirewallSomeipMajorVersion **Parent Container** [FirewallSomeipProtocolFilterConfig](#page-87-0)

matches.

**Tags:** atp.Status=draft

**Description** Filter for SOME/IP messages in which the majorVersion in the SOME/IP header

**Description** Filter for SOME/IP messages in which the message type in the SOME/IP header

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Filter for SOME/IP messages in which the methodId in the SOME/IP header matches.

5

89 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

4

**Description** Filter for SOME/IP messages in which the protocol version in the SOME/IP header

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Filter for SOME/IP messages in which the return code in the SOME/IP header matches.

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

90 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_Fw\_00073] Parameter Name** FirewallSomeipReturnCode **Parent Container** [FirewallSomeipProtocolFilterConfig](#page-87-0)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Fw\_00074]**

**Type** EcucIntegerParamDef

**Parameter Name** FirewallSomeipProtocolVersion **Parent Container** [FirewallSomeipProtocolFilterConfig](#page-87-0)

matches.

**Tags:** atp.Status=draft

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Description** Filter for SOME/IP messages in which the serviceInterfaceId in the SOME/IP header

**Description** Filter for SOME/IP SD messages in which the MajorVersion in the SOME/IP header is

**Description** Filter for SOME/IP SD messages in which the MajorVersion in the SOME/IP header is

<span id="page-90-1"></span>5

91 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

smaller or equal than this value.

**Tags:** atp.Status=draft

<span id="page-90-0"></span>in the configured max and min value.

**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Fw\_00058]**

**SWS Item [ECUC\_Fw\_00060]**

**Type** EcucIntegerParamDef

**Parameter Name** FirewallMajorVersionMaxValue **Parent Container** [FirewallSomeipMajorVersion](#page-90-0)

**Container Name** FirewallSomeipMajorVersion **Parent Container** [FirewallSomeipSdFilterConfig](#page-93-1)

**SWS Item [ECUC\_Fw\_00065]**

**Type** EcucIntegerParamDef

**Parameter Name** FirewallSomeipServiceInterfaceId **Parent Container** [FirewallSomeipProtocolFilterConfig](#page-87-0)

matches.

**Tags:** atp.Status=draft

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**Description** Filter for SOME/IP SD messages in which the MajorVersion in the SOME/IP header is

**Description** Filter for SOME/IP SD messages in which the MinorVersion in the SOME/IP header is

92 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-91-0"></span>in the configured max and min value.

**Tags:** atp.Status=draft

<span id="page-91-1"></span>greater or equal than this value.

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Fw\_00062]**

**Container Name** FirewallSomeipMinorVersion **Parent Container** [FirewallSomeipSdFilterConfig](#page-93-1)

**SWS Item [ECUC\_Fw\_00061]**

**Type** EcucIntegerParamDef

**Parameter Name** FirewallMajorVersionMinValue **Parent Container** [FirewallSomeipMajorVersion](#page-90-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00063]**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967294

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Fw\_00064]**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967294

**Parameter Name** FirewallMinorVersionMinValue **Parent Container** [FirewallSomeipMinorVersion](#page-91-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** FirewallMinorVersionMaxValue **Parent Container** [FirewallSomeipMinorVersion](#page-91-0)

**Description** Filter for SOME/IP SD messages in which the MinorVersion in the SOME/IP header is

**Description** Filter for SOME/IP SD messages in which the MinorVersion in the SOME/IP header is

<span id="page-92-0"></span>greater or equal than this value.

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

93 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-92-1"></span>smaller or equal than than this value.

**Tags:** atp.Status=draft

FirewallMajorVersionMaxValue: EcucIntegerParamDef

FirewallMajorVersionMinValue: EcucIntegerParamDef

FirewallMinorVersionMaxValue: EcucIntegerParamDef

FirewallMinorVersionMinValue: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967294 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967294 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-93-0"></span>**10.2.3.8 SOME/IP-SD configuration**

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallSomeipSdFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

FirewallSomeipMajorVersion: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallSomeipMinorVersion: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallSomeipServiceInstanceId: EcucIntegerParamDef

FirewallSomeipServiceInterfaceId: EcucIntegerParamDef

FirewallSomeipEventGroupId: EcucIntegerParamDef

FirewallSomeipEntryType: EcucIntegerParamDef

**Figure 10.12: SOME/IP-SD configuration**

<span id="page-93-1"></span>5

94 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

**SWS Item [ECUC\_Fw\_00057]**

**Parent Container** [FirewallRule](#page-57-0)

**Container Name** FirewallSomeipSdFilterConfig

+subContainer

+subContainer

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

4

**Description** Filter for SOME/IP SD messages in which the entryType in the SOME/IP header

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

95 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Description** Filter for SOME/IP SD messages in which the eventGroupId in the SOME/IP header

**Description** Configuration of SOME/IP Service Discovery firewall rules **Tags:** atp.Status=draft

matches.

**Tags:** atp.Status=draft

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00066]**

**Type** EcucIntegerParamDef

**Parameter Name** FirewallSomeipEventGroupId **Parent Container** [FirewallSomeipSdFilterConfig](#page-93-1)

matches.

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00067] Parameter Name** FirewallSomeipEntryType **Parent Container** [FirewallSomeipSdFilterConfig](#page-93-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Fw\_00059]**

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00065]**

**Type** EcucIntegerParamDef

**Parameter Name** FirewallSomeipServiceInterfaceId **Parent Container** [FirewallSomeipSdFilterConfig](#page-93-1)

matches.

**Container Name Multiplicity Scope / Dependency**

**Tags:** atp.Status=draft

**Parameter Name** FirewallSomeipServiceInstanceId **Parent Container** [FirewallSomeipSdFilterConfig](#page-93-1)

> header matches. **Tags:** atp.Status=draft

**Description** Filter for SOME/IP SD messages in which the serviceInstanceId in the SOME/IP

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

the SOME/IP header is in the configured max and min value.

the SOME/IP header is in the configured max and min value.

**Description** Filter for SOME/IP messages in which the serviceInterfaceId in the SOME/IP header

[FirewallSomeipMajorVersion](#page-90-0) 0..1 Filter for SOME/IP SD messages in which the MajorVersion in

[FirewallSomeipMinorVersion](#page-91-0) 0..1 Filter for SOME/IP SD messages in which the MinorVersion in

96 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

EcucIntegerParamDef

EcucIntegerParamDef

EcucIntegerParamDef

FirewallDdsSubmessageType: EcucIntegerParamDef

EcucIntegerParamDef

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-96-0"></span>**10.2.3.9 DDS configuration**

+subContainer

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallDdsFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallDdsAppId: EcucIntegerParamDef

FirewallDdsInstanceId: EcucIntegerParamDef

FirewallDdsMinorProtocolVersion: EcucIntegerParamDef

FirewallDdsReaderEntityId: EcucIntegerParamDef

EcucIntegerParamDef

<span id="page-96-1"></span>**Figure 10.13: DDS configuration**

97 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

upperMultiplicity = 1 FirewallDdsHostId:

+parameter

upperMultiplicity = 1 FirewallDdsMajorProtocolVersion:

+parameter

upperMultiplicity = 1 FirewallDdsProductId:

+parameter

upperMultiplicity = 1 FirewallDdsVendorId:

+parameter

upperMultiplicity = 1 FirewallDdsWriterEntityId:

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

+parameter

min = 0 max = 4294967295 lowerMultiplicity = 0

min = 0 max = 4294967295 lowerMultiplicity = 0

min = 0 max = 255 lowerMultiplicity = 0

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0

**Tags:** atp.Status=draft

+parameter

**SWS Item [ECUC\_Fw\_00092] Container Name** FirewallDdsFilterConfig

**Description** Configuration of filter rules for Dds

**Parent Container** [FirewallRule](#page-57-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

+parameter

+parameter

+parameter

+parameter

**SWS Item [ECUC\_Fw\_00093] Parameter Name** FirewallDdsAppId **Parent Container** [FirewallDdsFilterConfig](#page-96-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_Fw\_00095] Parameter Name** FirewallDdsInstanceId **Parent Container** [FirewallDdsFilterConfig](#page-96-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00094] Parameter Name** FirewallDdsHostId **Parent Container** [FirewallDdsFilterConfig](#page-96-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Filter for DDSI-RTPS messages in which the appId in the DDSI-RTPS header and the INFO\_DST (0x0E) submessage matches.

**Description** Filter for DDSI-RTPS messages in which the hostId in the DDSI-RTPS header and the INFO\_DST (0x0E) submessage matches.

**Description** Filter for DDSI-RTPS messages in which the instanceId in the DDSI-RTPS header and the INFO\_DST (0x0E) submessage matches.

5

98 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

4

**Description** Filter for DDSI-RTPS messages in which the majorProtocolVersion in the DDSI-RTPS

**Description** Filter for DDSI-RTPS messages in which the minorProtocolVersion in the DDSI-RTPS

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

99 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_Fw\_00097]**

**Parent Container** [FirewallDdsFilterConfig](#page-96-1)

**Type** EcucIntegerParamDef

**Parameter Name** FirewallDdsMinorProtocolVersion

header matches. **Tags:** atp.Status=draft

**SWS Item [ECUC\_Fw\_00096]**

**Parent Container** [FirewallDdsFilterConfig](#page-96-1)

**Type** EcucIntegerParamDef

**Parameter Name** FirewallDdsMajorProtocolVersion

header matches. **Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Description** Filter for DDSI-RTPS messages in which the productId in the DDSI-RTPS header

**Description** Filter for DDSI-RTPS messages in which the readerEntityID in a DDSI-RTPS

submessage matches **Tags:** atp.Status=draft

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00099] Parameter Name** FirewallDdsReaderEntityId **Parent Container** [FirewallDdsFilterConfig](#page-96-1)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Fw\_00098] Parameter Name** FirewallDdsProductId **Parent Container** [FirewallDdsFilterConfig](#page-96-1)

**Type** EcucIntegerParamDef

matches.

**Tags:** atp.Status=draft

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

100 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**SWS Item [ECUC\_Fw\_00100]**

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_Fw\_00102] Parameter Name** FirewallDdsWriterEntityId **Parent Container** [FirewallDdsFilterConfig](#page-96-1)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Fw\_00101] Parameter Name** FirewallDdsVendorId **Parent Container** [FirewallDdsFilterConfig](#page-96-1)

**Type** EcucIntegerParamDef

matches.

**Tags:** atp.Status=draft

**Parameter Name** FirewallDdsSubmessageType **Parent Container** [FirewallDdsFilterConfig](#page-96-1)

**Description** Defines the allowed submessage type in the DDSI-RTPS message **Tags:** atp.Status=draft

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

> **Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Filter for DDSI-RTPS messages in which the vendorId in the DDSI-RTPS header

**Description** Filter for DDSI-RTPS messages in which the writerEntityID in a DDSI-RTPS

5

101 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

submessage matches **Tags:** atp.Status=draft

4

102 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

FirewallDoipSrcAddressLowerValue: EcucIntegerParamDef

FirewallDoipSrcAddressUpperValue: EcucIntegerParamDef

FirewallDoipDestAddressLowerValue: EcucIntegerParamDef

FirewallDoipDestAddressUpperValue: EcucIntegerParamDef

FirewallDoipInverseProtocolVersion: EcucIntegerParamDef

EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 2 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0

upperMultiplicity = 1 FirewallDoipPayloadType:

+parameter

+parameter

upperMultiplicity = 1 FirewallDoipUdsService:

<span id="page-102-0"></span>**10.2.3.10 DoIP configuration**

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallDoipFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+parameter

FirewallDoipSrcAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallDoipDestAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallDoipProtocolVersion: EcucIntegerParamDef

FirewallDoipPayloadLength: EcucIntegerParamDef

EcucIntegerParamDef

**Figure 10.14: DoIP configuration**

<span id="page-102-1"></span>5

103 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

min = 2 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

**Tags:** atp.Status=draft

+parameter

**SWS Item [ECUC\_Fw\_00079] Container Name** FirewallDoipFilterConfig

**Description** Configuration of filter rules for DoIP

**Parent Container** [FirewallRule](#page-57-0)

+parameter

4

**Description** Filter to match DoIP messages in which the inverseprotocolVersion in the DoIP header

**Description** Filter to match DoIP messages in which the payloadLength in the DoIP header

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

104 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 2 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00089] Parameter Name** FirewallDoipPayloadLength **Parent Container** [FirewallDoipFilterConfig](#page-102-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**SWS Item [ECUC\_Fw\_00088]**

**Parent Container** [FirewallDoipFilterConfig](#page-102-1)

**Type** EcucIntegerParamDef

**Parameter Name** FirewallDoipInverseProtocolVersion

matches.

matches.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Fw\_00090] Parameter Name** FirewallDoipPayloadType **Parent Container** [FirewallDoipFilterConfig](#page-102-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 2 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_Fw\_00091] Parameter Name** FirewallDoipUdsService **Parent Container** [FirewallDoipFilterConfig](#page-102-1)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Fw\_00087] Parameter Name** FirewallDoipProtocolVersion **Parent Container** [FirewallDoipFilterConfig](#page-102-1)

**Type** EcucIntegerParamDef

matches.

**Tags:** atp.Status=draft

**Description** Filter to match DoIP messages that contain the udsService. **Tags:** atp.Status=draft

5

105 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Description** Filter to match DoIP messages in which the payloadType in the DoIP header matches.

**Description** Filter to match DoIP messages in which the protocolVersion in the DoIP header

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

<span id="page-105-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Filter to match DoIP messages in which the destinationAddress is greater or equal than

<span id="page-105-1"></span>FirwallDoipDestAddressLowerValue

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

106 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

**Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00082] Container Name** FirewallDoipDestAddress **Parent Container** [FirewallDoipFilterConfig](#page-102-1)

**SWS Item [ECUC\_Fw\_00085]**

**Parent Container** [FirewallDoipDestAddress](#page-105-0)

**Type** EcucIntegerParamDef

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Range** 0 .. 65535

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description** Configuration of a source port filter.

**Parameter Name** FirewallDoipDestAddressLowerValue

**Container Name Multiplicity Scope / Dependency**

[FirewallDoipDestAddress](#page-105-0) 0..1 Configuration of a source port filter.

[FirewallDoipSrcAddress](#page-106-0) 0..1 Configuration of a source port filter.

**Tags:** atp.Status=draft

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

<span id="page-106-2"></span>4

**Description** Filter to match DoIP messages in which the destinationAddress is smaller or equal than

FirewallDoipDestAddressUpperValue

**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Range** 0 .. 65535

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Fw\_00081] Container Name** FirewallDoipSrcAddress **Parent Container** [FirewallDoipFilterConfig](#page-102-1)

**SWS Item [ECUC\_Fw\_00083]**

**Parent Container** [FirewallDoipSrcAddress](#page-106-0)

**Type** EcucIntegerParamDef

**Description** Configuration of a source port filter.

**Parameter Name** FirewallDoipSrcAddressLowerValue

<span id="page-106-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**SWS Item [ECUC\_Fw\_00086]**

**Parent Container** [FirewallDoipDestAddress](#page-105-0)

**Type** EcucIntegerParamDef

**Parameter Name** FirewallDoipDestAddressUpperValue

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Filter to match DoIP messages in which the sourceAddress is greater or equal than FirwallDoipDestAddressLowerValue

<span id="page-106-1"></span>5

107 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

108 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fw\_00084]**

**Parent Container** [FirewallDoipSrcAddress](#page-106-0)

**Type** EcucIntegerParamDef

**Parameter Name** FirewallDoipSrcAddressUpperValue

**Description** Definition of the filter port upper value.

<span id="page-107-0"></span>**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

FirewallPaylodByteOffset: EcucIntegerParamDef

FirewallPaylodByteValue: EcucIntegerParamDef

min = 0 lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-108-1"></span>min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

i.e. offset 0 corresponds to the first byte of the destination MAC address).

+parameter

**Figure 10.15: Payload Byte Pattern configuration**

**Description** This parameter defines the byte offset in the datagram (start byte of the Ethernet frame,

5

109 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

+parameter

<span id="page-108-0"></span>**10.2.3.11 Payload Byte Pattern configuration**

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallPayloadBytePatternFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> FirewallPayloadByteConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

**SWS Item [ECUC\_Fw\_00077] Container Name** FirewallPayloadByteConfig

**SWS Item [ECUC\_Fw\_00078] Parameter Name** FirewallPaylodByteOffset **Parent Container** [FirewallPayloadByteConfig](#page-108-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Parent Container** [FirewallPayloadBytePatternFilterConfig](#page-109-0) **Description** Configuration of a single byte in the datagram.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X All Variants

+subContainer

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Configuration of a generic firewall rule that defines the individual bytes of a message

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

110 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Description** This attribute defines the byteValue in the datagram.

**Tags:** atp.Status=draft

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FirewallRule](#page-57-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Fw\_00076]**

**Container Name** FirewallPayloadBytePatternFilterConfig

**Container Name Multiplicity Scope / Dependency**

[FirewallPayloadByteConfig](#page-108-1) 0..\* Configuration of a single byte in the datagram.

<span id="page-109-0"></span>that shall match. **Tags:** atp.Status=draft

**SWS Item [ECUC\_Fw\_00080] Parameter Name** FirewallPaylodByteValue **Parent Container** [FirewallPayloadByteConfig](#page-108-1)

**Type** EcucIntegerParamDef

FwSwitchBucketCounterPollingInterval: EcucFloatParamDef

EthIfSwitch: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EthIf)

+destination

<span id="page-110-1"></span>EthIfPhysController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from EthIf)

+destination

FirewallingWithPerStreamFiltering: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallEthIfSwitchRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

+reference

+reference

<span id="page-110-0"></span>**10.2.4 Switch bucket counting mechanism**

+container

**SWS Item [ECUC\_Fw\_00134]**

**SWS Item [ECUC\_Fw\_00135]**

**Type** EcucFloatParamDef **Range** [-INF .. INF]

**Parent Container** [Firewall](#page-49-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** FirewallSwitchBucketCounterStatistics

**Description** Polling of switch bucket counter statistics

**Parameter Name** FwSwitchBucketCounterPollingInterval **Parent Container** [FirewallSwitchBucketCounterStatistics](#page-110-1)

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

FirewallSwitchBucketCounterStatistics: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.16: Switch bucket counting mechanism**

**Description** Length of the switch bucket counter polling time interval (in seconds). Note: Shall be

<span id="page-110-2"></span>5

111 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

configured as a multiple of the IdsM main function period.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Firewall: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to EthIfSwitch for which the bucket counter statistics applies.

**Description** Reference to EthIfSwitch for which the bucket counter statistics applies.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

112 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Fw\_00137]**

**Parameter Name** FirewallingWithPerStreamFiltering **Parent Container** [FirewallSwitchBucketCounterStatistics](#page-110-1)

**Type** Reference to EthIfPhysController

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00136] Parameter Name** FirewallEthIfSwitchRef

**Type** Reference to EthIfSwitch

**Parent Container** [FirewallSwitchBucketCounterStatistics](#page-110-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

+destination

+destination

+destination

+destination

+destination

SEV\_FW\_PACKET\_BLOCKED\_DATALINKLAYER\_MISMATCH: EcucReferenceDef

> SEV\_FW\_PACKET\_BLOCKED\_IPV4\_MISMATCH: EcucReferenceDef

> SEV\_FW\_PACKET\_BLOCKED\_IPV6\_MISMATCH: EcucReferenceDef

> SEV\_FW\_PACKET\_BLOCKED\_ICMP\_MISMATCH: EcucReferenceDef

SEV\_FW\_PACKET\_BLOCKED\_UDP\_MISMATCH: EcucReferenceDef

SEV\_FW\_PACKET\_BLOCKED\_TCP\_MISMATCH: EcucReferenceDef

SEV\_FW\_PACKET\_BLOCKED\_SOMEIP\_MISMATCH: EcucReferenceDef

+reference +destination

SEV\_FW\_PACKET\_BLOCKED\_SOMEIPSD\_MISMATCH: EcucReferenceDef

SEV\_FW\_PACKET\_BLOCKED\_DDS\_MISMATCH: EcucReferenceDef

SEV\_FW\_PACKET\_BLOCKED\_DOIP\_MISMATCH: EcucReferenceDef

SEV\_FW\_PACKET\_BLOCKED\_GENERIC\_MISMATCH: EcucReferenceDef

**Figure 10.17: Security Events**

113 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+reference

+reference

+reference

+reference

+reference

+reference

+reference

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

<span id="page-112-0"></span>**10.2.5 Security Events**

FirewallSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R23-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

(from IdsM)

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

SEV\_FW\_PACKET\_BLOCKED\_TCP\_MAXCONNECTIONS: EcucReferenceDef

SEV\_FW\_PACKET\_BLOCKED\_TCP\_TIMEOUT: EcucReferenceDef

+reference +destination

SEV\_FW\_PACKET\_BLOCKED\_TCP\_STATETRANSITION: EcucReferenceDef

SEV\_FW\_PACKET\_BLOCKED\_RATELIMIT: EcucReferenceDef

+reference +destination

SEV\_FW\_PACKET\_BLOCKED\_BY\_PERSTREAMFILTERING: EcucReferenceDef

**Figure 10.18: Security Events (cont')**

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_BY\_PERSTREAMFILTERING

**Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Description** A network packet was blocked due to per-stream filtering in the switch

**Link time** –

5

114 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X All Variants

<span id="page-113-0"></span>that the Firwall module shall report to the IdsM in case the coresponding security related event occurs (and if FirewallEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

security events. **Tags:** atp.Status=draft

+reference

**SWS Item [ECUC\_Fw\_00110] Container Name** FirewallSecurityEventRefs

**SWS Item [ECUC\_Fw\_00129]**

**Parent Container** [FirewallSecurityEventRefs](#page-113-0)

**Type** Symbolic name reference to IdsMEvent

**Parent Container** [FirewallGeneral](#page-50-0)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Configuration Parameters**

+reference

+reference

FirewallSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R23-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

(from IdsM)

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_DATALINKLAYER\_MISMATCH

**Tags:** atp.Status=draft

**Description** A network packet was blocked due to a rule mismatch on data link layer

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A network packet was blocked due to a rule mismatch in the DDS-RTPS protocol

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A network packet was blocked due to a rule mismatch in the DoIP protocol

5

115 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_Fw\_00133]**

**Parent Container** [FirewallSecurityEventRefs](#page-113-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00123]**

**Parent Container** [FirewallSecurityEventRefs](#page-113-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00111]**

**Parent Container** [FirewallSecurityEventRefs](#page-113-0)

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_DDS\_MISMATCH

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_DOIP\_MISMATCH

**Tags:** atp.Status=draft

**Type** Symbolic name reference to IdsMEvent

**Tags:** atp.Status=draft

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A network packet was blocked due to a rule mismatch on generic inspection level

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A network packet was blocked due to a rule mismatch within the ICMP protocol

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

116 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_GENERIC\_MISMATCH

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Symbolic name reference to IdsMEvent

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00115]**

**Parent Container** [FirewallSecurityEventRefs](#page-113-0)

**Type** Symbolic name reference to IdsMEvent

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00124]**

**Parent Container** [FirewallSecurityEventRefs](#page-113-0)

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_ICMP\_MISMATCH

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00114]**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Fw\_00128]**

**Parent Container** [FirewallSecurityEventRefs](#page-113-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00117]**

**Parent Container** [FirewallSecurityEventRefs](#page-113-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [FirewallSecurityEventRefs](#page-113-0)

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_IPV4\_MISMATCH

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_IPV6\_MISMATCH

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_RATELIMIT

**Type** Symbolic name reference to IdsMEvent

**Description** A network packet was blocked due to the rate limit was reached **Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Type** Symbolic name reference to IdsMEvent

**Description** A network packet was blocked due to a rule mismatch on IPv4 layer **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

117 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Description** A network packet was blocked due to a rule mismatch on IPv6 layer **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

**Link time** – **Post-build time** –

**Description** A network packet was blocked due to a rule mismatch in the SOME/IP protocol

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A network packet was blocked due to a rule mismatch in the SOME/IP SD protocol

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A network packet was blocked due to the maximal number of open TCP connections

5

118 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_SOMEIP\_MISMATCH

**Tags:** atp.Status=draft

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_SOMEIPSD\_MISMATCH

**Tags:** atp.Status=draft

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_TCP\_MAXCONNECTIONS

**Tags:** atp.Status=draft

was reached

**Type** Symbolic name reference to IdsMEvent

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_Fw\_00125]**

**Parent Container** [FirewallSecurityEventRefs](#page-113-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00122]**

**Parent Container** [FirewallSecurityEventRefs](#page-113-0)

**Type** Symbolic name reference to IdsMEvent

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00121]**

**Parent Container** [FirewallSecurityEventRefs](#page-113-0)

**Type** Symbolic name reference to IdsMEvent

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

119 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_TCP\_STATETRANSITION

**Description** A network packet was blocked due to an invalid TCP state transition **Tags:** atp.Status=draft

**Description** A network packet was blocked due to a rule mismatch on TCP layer **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00126]**

**Parent Container** [FirewallSecurityEventRefs](#page-113-0)

**Type** Symbolic name reference to IdsMEvent

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00120]**

**Parent Container** [FirewallSecurityEventRefs](#page-113-0)

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_TCP\_MISMATCH

**Type** Symbolic name reference to IdsMEvent

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fw\_00127]**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-119-0"></span>**10.3 Published Information**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Fw\_00119]**

**Parent Container** [FirewallSecurityEventRefs](#page-113-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [FirewallSecurityEventRefs](#page-113-0)

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_TCP\_TIMEOUT

**Description** A network packet was blocked due to TCP timeout

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_UDP\_MISMATCH

**Type** Symbolic name reference to IdsMEvent

**Type** Symbolic name reference to IdsMEvent

**Tags:** atp.Status=draft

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

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

120 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Description** A network packet was blocked due to a rule mismatch on UDP layer **Tags:** atp.Status=draft

<span id="page-120-0"></span>**A Not applicable requirements**

There are no not applicable requirements for the firewall.

121 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-121-0"></span>**B Change history of AUTOSAR traceable items**

**according to AUTOSAR Release 23-11**

links in the document.

[SWS\\_Fw\\_91012\]](#page-40-9)

Document newly introduced in R23-11.

<span id="page-121-2"></span>**B.1.1 Added Specification Items in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-121-1"></span>**B.1 Constraint and Specification Item History of this document**

[\[CP\\_SWS\\_Fw\\_30001\]](#page-15-2) [\[CP\\_SWS\\_Fw\\_30002\]](#page-16-5) [\[CP\\_SWS\\_Fw\\_30003\]](#page-16-1) [\[CP\\_SWS\\_Fw\\_-](#page-16-2) [30004\]](#page-16-2) [\[CP\\_SWS\\_Fw\\_30005\]](#page-16-3) [\[CP\\_SWS\\_Fw\\_30006\]](#page-16-4) [\[CP\\_SWS\\_Fw\\_30007\]](#page-17-1) [\[CP\\_-](#page-17-2) [SWS\\_Fw\\_30008\]](#page-17-2) [\[CP\\_SWS\\_Fw\\_30009\]](#page-17-3) [\[CP\\_SWS\\_Fw\\_30010\]](#page-17-4) [\[CP\\_SWS\\_Fw\\_-](#page-17-5) [30011\]](#page-17-5) [\[CP\\_SWS\\_Fw\\_30012\]](#page-18-1) [\[CP\\_SWS\\_Fw\\_30013\]](#page-18-2) [\[CP\\_SWS\\_Fw\\_30014\]](#page-18-3) [\[CP\\_-](#page-19-2) [SWS\\_Fw\\_30015\]](#page-19-2) [\[CP\\_SWS\\_Fw\\_30016\]](#page-19-3) [\[CP\\_SWS\\_Fw\\_30017\]](#page-19-4) [\[CP\\_SWS\\_Fw\\_-](#page-20-0) [30018\]](#page-20-0) [\[CP\\_SWS\\_Fw\\_30019\]](#page-20-1) [\[CP\\_SWS\\_Fw\\_30020\]](#page-20-2) [\[CP\\_SWS\\_Fw\\_30021\]](#page-20-3) [\[CP\\_-](#page-21-2) [SWS\\_Fw\\_30022\]](#page-21-2) [\[CP\\_SWS\\_Fw\\_30023\]](#page-21-3) [\[CP\\_SWS\\_Fw\\_30024\]](#page-21-4) [\[CP\\_SWS\\_Fw\\_-](#page-21-5) [30025\]](#page-21-5) [\[CP\\_SWS\\_Fw\\_30026\]](#page-22-3) [\[CP\\_SWS\\_Fw\\_40001\]](#page-22-4) [\[CP\\_SWS\\_Fw\\_40002\]](#page-23-1) [\[CP\\_-](#page-23-2) [SWS\\_Fw\\_40003\]](#page-23-2) [\[CP\\_SWS\\_Fw\\_40004\]](#page-23-3) [\[CP\\_SWS\\_Fw\\_40005\]](#page-23-4) [\[CP\\_SWS\\_Fw\\_-](#page-24-2) [40007\]](#page-24-2) [\[CP\\_SWS\\_Fw\\_40008\]](#page-24-3) [\[CP\\_SWS\\_Fw\\_40009\]](#page-24-4) [\[CP\\_SWS\\_Fw\\_40011\]](#page-24-5) [\[CP\\_-](#page-23-5) [SWS\\_Fw\\_40012\]](#page-23-5) [\[CP\\_SWS\\_Fw\\_50001\]](#page-26-1) [\[CP\\_SWS\\_Fw\\_50002\]](#page-27-3) [\[CP\\_SWS\\_Fw\\_-](#page-28-0) [50003\]](#page-28-0) [\[CP\\_SWS\\_Fw\\_50004\]](#page-28-1) [\[CP\\_SWS\\_Fw\\_50005\]](#page-28-2) [\[CP\\_SWS\\_Fw\\_50006\]](#page-28-3) [\[CP\\_-](#page-29-3) [SWS\\_Fw\\_50007\]](#page-29-3) [\[CP\\_SWS\\_Fw\\_50008\]](#page-29-4) [\[CP\\_SWS\\_Fw\\_50009\]](#page-29-5) [\[CP\\_SWS\\_Fw\\_-](#page-31-0) [60001\]](#page-31-0) [\[CP\\_SWS\\_Fw\\_60002\]](#page-34-0) [\[CP\\_SWS\\_Fw\\_60003\]](#page-35-1) [\[CP\\_SWS\\_Fw\\_60004\]](#page-35-2) [\[CP\\_-](#page-36-0) [SWS\\_Fw\\_60005\]](#page-36-0) [\[CP\\_SWS\\_Fw\\_60006\]](#page-36-1) [\[CP\\_SWS\\_Fw\\_60007\]](#page-37-0) [\[CP\\_SWS\\_Fw\\_-](#page-37-1) [60008\]](#page-37-1) [\[CP\\_SWS\\_Fw\\_60009\]](#page-37-2) [\[CP\\_SWS\\_Fw\\_60010\]](#page-37-3) [\[CP\\_SWS\\_Fw\\_60011\]](#page-37-4) [\[CP\\_-](#page-37-5) [SWS\\_Fw\\_60012\]](#page-37-5) [\[CP\\_SWS\\_Fw\\_60013\]](#page-37-6) [\[CP\\_SWS\\_Fw\\_60014\]](#page-37-7) [\[CP\\_SWS\\_Fw\\_-](#page-37-8) [60015\]](#page-37-8) [\[CP\\_SWS\\_Fw\\_60016\]](#page-38-2) [\[CP\\_SWS\\_Fw\\_60017\]](#page-38-3) [\[CP\\_SWS\\_Fw\\_60018\]](#page-38-4) [\[CP\\_-](#page-38-5) [SWS\\_Fw\\_60019\]](#page-38-5) [\[CP\\_SWS\\_Fw\\_60020\]](#page-31-1) [\[CP\\_SWS\\_Fw\\_60021\]](#page-31-2) [\[CP\\_SWS\\_Fw\\_-](#page-31-3) [60022\]](#page-31-3) [\[CP\\_SWS\\_Fw\\_60023\]](#page-32-0) [\[CP\\_SWS\\_Fw\\_60024\]](#page-32-1) [\[CP\\_SWS\\_Fw\\_60025\]](#page-32-2) [\[CP\\_-](#page-33-0) [SWS\\_Fw\\_60026\]](#page-33-0) [\[CP\\_SWS\\_Fw\\_60027\]](#page-33-1) [\[CP\\_SWS\\_Fw\\_60028\]](#page-33-2) [\[CP\\_SWS\\_Fw\\_-](#page-34-1) [60029\]](#page-34-1) [\[CP\\_SWS\\_Fw\\_60030\]](#page-34-2) [\[CP\\_SWS\\_Fw\\_60031\]](#page-34-3) [\[CP\\_SWS\\_Fw\\_60032\]](#page-35-3) [\[CP\\_-](#page-36-2) [SWS\\_Fw\\_60033\]](#page-36-2) [\[CP\\_SWS\\_Fw\\_61000\]](#page-30-0) [\[CP\\_SWS\\_Fw\\_91000\]](#page-38-6) [\[CP\\_SWS\\_Fw\\_-](#page-40-7) [91001\]](#page-40-7) [\[CP\\_SWS\\_Fw\\_91002\]](#page-40-8) [\[CP\\_SWS\\_Fw\\_91003\]](#page-41-3) [\[CP\\_SWS\\_Fw\\_91004\]](#page-41-4) [\[CP\\_-](#page-45-4) [SWS\\_Fw\\_91005\]](#page-45-4) [\[CP\\_SWS\\_Fw\\_91006\]](#page-42-1) [\[CP\\_SWS\\_Fw\\_91007\]](#page-43-3) [\[CP\\_SWS\\_Fw\\_-](#page-43-4) [91008\]](#page-43-4) [\[CP\\_SWS\\_Fw\\_91009\]](#page-44-2) [\[CP\\_SWS\\_Fw\\_91010\]](#page-46-2) [\[CP\\_SWS\\_Fw\\_91011\]](#page-45-5) [\[CP\\_-](#page-40-9)

122 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-122-0"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-122-1"></span>**B.1.3 Deleted Specification Items in R23-11**

123 of 123 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

none

none