• Changed reception interface from TcpIp

• Updated SEv context data specification

<span id="page-0-0"></span>**Document Title** Specification of Firewall for

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1084

Classic Platform

**Document Change History**

1 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

to LSduR

• Initial release

table

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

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

[7.1 Overview](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Module handling](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.1 Initialization](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.2 Timing Related Functionality](#page-15-0) . . . . . . . . . . . . . . . . . . 16 [7.3 Network packet inspection](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3.1 Stateless packet inspection](#page-16-0) . . . . . . . . . . . . . . . . . . . 17 [7.3.1.1 Inspection of not modeled protocols](#page-18-0) . . . . . . . . . 19 [7.3.2 Stateful packet inspection](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [7.3.3 Deep packet inspection](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21 [7.3.3.1 SOME/IP](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.3.2 DDS](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3.3.3 DoIP](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3.3.4 Generic inspection](#page-24-0) . . . . . . . . . . . . . . . . . . . 25

[7.4 Network packet filtering](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.4.1 Allowlists and Blocklists](#page-25-1) . . . . . . . . . . . . . . . . . . . . . 26 [7.4.2 Rate limiting](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.4.3 State dependent filtering](#page-27-0) . . . . . . . . . . . . . . . . . . . . 28 [7.5 Firewall interaction with the switch](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [7.5.1 Packet inspection by AUTOSAR firewall module](#page-30-0) . . . . . . . 31 [7.5.2 Network packets blocked by the switch core](#page-31-0) . . . . . . . . . . 32 [7.5.2.1 SEvs on protocol level](#page-31-1) . . . . . . . . . . . . . . . . . 32 [7.5.2.2 Switch firewall rule counting statistics SEv](#page-32-0) . . . . . . 33 [7.5.3 Management of firewall rules in the switch core](#page-33-0) . . . . . . . . 34 [7.6 Security Events](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.6.1 SEvs raised by the firewall](#page-34-1) . . . . . . . . . . . . . . . . . . . 35 [7.6.2 Raising SEvs](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 42

3 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

[2.1 Acronyms](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Abbreviations](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Known Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[7.7 Error Classification](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.7.1 Development Errors](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . 47 [7.7.2 Runtime Errors](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.7.3 Production Errors](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.7.4 Extended Production Errors](#page-46-3) . . . . . . . . . . . . . . . . . . . 47

[8 API specification](#page-47-0) 48

[9 Sequence diagrams](#page-54-0) 55

[10 Configuration specification](#page-55-0) 56

4 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

[10.1 How to read this chapter](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.2 Containers and configuration parameters](#page-55-2) . . . . . . . . . . . . . . . . . 56 [10.2.1 FirewallGeneral](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . 57 [10.2.2 Firewall Pdu Routing](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . 61 [10.2.3 Connection to BswM](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . 65 [10.2.4 Filter Rules](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [10.2.4.1 Data link layer configuration](#page-75-0) . . . . . . . . . . . . . . 76 [10.2.4.2 IPv4 configuration](#page-80-0) . . . . . . . . . . . . . . . . . . . 81 [10.2.4.3 IPv6 configuration](#page-90-0) . . . . . . . . . . . . . . . . . . . 91 [10.2.4.4 ICMP configuration](#page-94-0) . . . . . . . . . . . . . . . . . . . 95 [10.2.4.5 TCP configuration](#page-97-0) . . . . . . . . . . . . . . . . . . . 98 [10.2.4.6 UDP configuration](#page-103-0) . . . . . . . . . . . . . . . . . . . 104 [10.2.4.7 SOME/IP configuration](#page-104-0) . . . . . . . . . . . . . . . . . 105 [10.2.4.8 SOME/IP-SD configuration](#page-114-0) . . . . . . . . . . . . . . 115 [10.2.4.9 DDS configuration](#page-118-0) . . . . . . . . . . . . . . . . . . . 119

[9.1 Switch core filter rule extraction](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . 55 [9.2 Switch core filter rule counter statistics](#page-54-2) . . . . . . . . . . . . . . . . . . 55 [9.3 Switch core filter rule management](#page-54-3) . . . . . . . . . . . . . . . . . . . . 55

[8.1 Imported types](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2 Type definitions](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2.1 ConfigType](#page-47-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.3 Function definitions](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.3.1 Init](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.3.2 GetVersionInfo](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.3.3 SetFirewallState](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.4 Callback notifications](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.4.1 RxIndication](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.4.2 StreamStatisticsIndication](#page-50-1) . . . . . . . . . . . . . . . . . . . . 51 [8.4.3 StreamStateIndication](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . 52 [8.5 Scheduled functions](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.5.1 MainFunction](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.6 Expected interfaces](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.6.1 Mandatory interfaces](#page-52-3) . . . . . . . . . . . . . . . . . . . . . . 53 [8.6.2 Optional interfaces](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.6.3 Configurable interfaces](#page-53-1) . . . . . . . . . . . . . . . . . . . . . 54 [8.7 Service Interfaces](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54

[10.2.4.10 DoIP configuration](#page-126-0) . . . . . . . . . . . . . . . . . . . 127 [10.2.4.11 Payload Byte Pattern configuration](#page-134-0) . . . . . . . . . . 135 [10.2.5 Switch bucket counting mechanism](#page-137-0) . . . . . . . . . . . . . . 138 [10.2.6 Security Events](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . . . 141 [10.3 Published Information](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 151

[A Not applicable requirements](#page-151-0) 152

[B Change history of AUTOSAR traceable items](#page-152-0) 153

[lease R24-11](#page-152-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 153 [B.1.1 Added Specification Items in R24-11](#page-152-2) . . . . . . . . . . . . . . 153 [B.1.2 Changed Specification Items in R24-11](#page-152-3) . . . . . . . . . . . . 153 [B.1.3 Deleted Specification Items in R24-11](#page-152-4) . . . . . . . . . . . . . 153

[to AUTOSAR Release 23-11](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . . 154 [B.2.1 Added Specification Items in R23-11](#page-153-1) . . . . . . . . . . . . . . 154 [B.2.2 Changed Specification Items in R23-11](#page-153-2) . . . . . . . . . . . . 154 [B.2.3 Deleted Specification Items in R23-11](#page-153-3) . . . . . . . . . . . . . 154

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-152-1)

[B.2 Constraint and Specification Item History of this document according](#page-153-0)

5 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-5-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module Firewall.

This specification describes the functionality, API and the configuration for the AU-

The Firewall filters network traffic based on pre-defined firewall rules to protect the host from malicious messages. To this end, the Firewall supports stateless packet inspection, stateful packet inspection and deep packet inspection. Additionally, the Firewall offers interfaces to adapt the Firewall rule configuration during runtime, e.g. to

The Firewall also supports deployment scenarios directly on the switch: A Classic AUTOSAR stack can be deployed on a smart switch (containing a dedicated CPU), where the Firewall module can filter messages on network level rather than host level. The Firewall supports interfaces to the switch core to leverage hardware-accelerated

6 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

adapt for different vehicle states or to support Intrusion Prevention Systems.

network packet filtering on the switch core, e.g., by the means of TCAM rules.

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

**Acronym: Description:**

<span id="page-6-1"></span>**2.1 Acronyms**

ule that are not included in the [\[1,](#page-8-2) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the Firewall mod-

Firewall An automotive Ethernet firewall is a network security device that monitors

<span id="page-6-2"></span>Firewall Rule Pattern of expected values for a network packet together with an associated

<span id="page-6-3"></span>Firewall State The Firewall State reflects the current state of the vehicle (e.g. driving, in a

<span id="page-6-4"></span>current vehicle state is active. Allowlist Collection of Firewall Rules where the network packet is allowed in case of a

<span id="page-6-5"></span>Blocklist Collection of Firewall Rules where the network packet is blocked in case of a

<span id="page-6-6"></span>OSI Layer Network layer according to the ISO OSI model as specified in ISO/IEC 7498. **Table 2.1: Acronyms used in the scope of this Document**

7 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

zones).

network packet).

pattern match.

pattern match.

incoming and outgoing network traffic and grants or rejects network access between two or more Electronic Control Units (ECU) or between network zones (e.g. vehicle domain (ADAS, infotainment, diagnostics etc), trusted/non-trusted

action in case a network packet matches the pattern (e.g., block or allow the

diagnostic session, ...) and can be set by a user application. Based on the currently active Firewall State, a specific set of [Firewall Rule](#page-6-2)s matching the

<span id="page-7-0"></span>**2.2 Abbreviations**

**Abbreviation: Description:**

<span id="page-7-5"></span>DoIP Diagnostics over IP EthIf Ethernet Interface

<span id="page-7-8"></span><span id="page-7-1"></span>IdsM IDS Manager IdsR IDS Reporter IP Internet Protocol SEv Security Event

<span id="page-7-7"></span>IDS Intrusion Detection System

<span id="page-7-9"></span><span id="page-7-3"></span>SOME/IP Service oriented Middleware over IP TCAM Ternary content-addressable memory

**Table 2.2: Abbreviations used in the scope of this Document**

8 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

TCP Transmission control protocol UCM Update & Configuration Management

UDP User datagram protocol

<span id="page-7-4"></span><span id="page-7-2"></span>BswM Basic Software Mode Manager DDS Data Distribution Service

<span id="page-7-6"></span>DDS-RTPS DDS Real-Time Publish Subscribe Protocol

<span id="page-8-0"></span>**3 Related documentation**

ing document complement this specification:

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Firewall

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-8-7"></span>[6] IEEE Standard for Ethernet

lease 2019-12)

<span id="page-8-8"></span>[7] SOME/IP Protocol Specification

<span id="page-8-5"></span>[4] General Specification of Basic Software Modules

<span id="page-8-6"></span>[5] General Requirements on Basic Software Modules

<https://ieeexplore.ieee.org/document/7428776>

<span id="page-8-9"></span>[8] SOME/IP Service Discovery Protocol Specification

<span id="page-8-10"></span>[9] DDS Interoperability Wire Protocol, Version 2.2 <http://www.omg.org/spec/DDSI-RTPS/2.2>

<https://www.iso.org/standard/74785.html>

AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-8-12"></span>[11] Specification of Ethernet Switch Driver

AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-8-11"></span>[10] ISO 13400-2:2019 – Road vehicles – Diagnostic communication over Internet Protocol (DoIP) – Part 2: Network and transport layer requirements and services (Re-

9 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-8-3"></span>[2] Requirements on Firewall

<span id="page-8-4"></span>[3] System Template

Foundation level.

ration.

<span id="page-8-2"></span>[1] Glossary

This document provides the software specification for the Firewall module. The follow-

• **FO\_RS\_Firewall** [\[2\]](#page-8-3): Requirement specification of the AUTOSAR firewall on

• **CP\_TPS\_SystemTemplate** [\[3\]](#page-8-4): System-level description of the Firewall configu-

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-8-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-9-0"></span>**3.2 Related specification**

quired specification for the Firewall.

General], which is also valid for the Firewall.

<span id="page-10-0"></span>**4 Constraints and assumptions**

The firewall supports only filtering of ingress traffic.

No limitation with regards to applicability to specific car domains.

11 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-10-2"></span>**4.2 Applicability to car domains**

<span id="page-10-1"></span>**4.1 Known Limitations**

<span id="page-11-0"></span>**5 Dependencies to other modules**

The Firewall has connections to the following modules:

Drivers in the case of a deployment on a switch.

in the network stack.

blocked network packets.

details)

• **LSduR**: The Firewall receives network packets from the LSduR for inspection and passes them back to the LSduR if the network packet is allowed to continue

• **EthIf**: The Firewall uses the EthIf module to communicate with Ethernet Switch

• **IdsM**: The Firewall module raises Security Events to the [IdsM](#page-7-1) in the case of

• **BswM**: The [BswM](#page-7-2) manages the state of the Firewall (see Chapter [7.4.3](#page-27-0) for more

12 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

[\[CP\\_SWS\\_Fw\\_30005\]](#page-17-0) [\[CP\\_SWS\\_Fw\\_30006\]](#page-17-1) [\[CP\\_SWS\\_Fw\\_30007\]](#page-17-2) [\[CP\\_SWS\\_Fw\\_30008\]](#page-17-3) [\[CP\\_SWS\\_Fw\\_30009\]](#page-18-1) [\[CP\\_SWS\\_Fw\\_30010\]](#page-18-2)

[\[CP\\_SWS\\_Fw\\_30015\]](#page-20-3) [\[CP\\_SWS\\_Fw\\_30016\]](#page-21-0) [\[CP\\_SWS\\_Fw\\_30017\]](#page-21-1) [\[CP\\_SWS\\_Fw\\_30018\]](#page-21-2) [\[CP\\_SWS\\_Fw\\_30019\]](#page-22-0) [\[CP\\_SWS\\_Fw\\_30020\]](#page-22-1) [\[CP\\_SWS\\_Fw\\_30021\]](#page-22-2) [\[CP\\_SWS\\_Fw\\_30022\]](#page-23-2) [\[CP\\_SWS\\_Fw\\_30023\]](#page-23-3) [\[CP\\_SWS\\_Fw\\_30024\]](#page-24-1) [\[CP\\_SWS\\_Fw\\_30025\]](#page-24-2) [\[CP\\_SWS\\_Fw\\_30026\]](#page-24-3)

[\[CP\\_SWS\\_Fw\\_40102\]](#page-25-4) [\[CP\\_SWS\\_Fw\\_40103\]](#page-26-1) [\[CP\\_SWS\\_Fw\\_40104\]](#page-26-2) [\[CP\\_SWS\\_Fw\\_40106\]](#page-26-3)

[\[CP\\_SWS\\_Fw\\_40009\]](#page-28-3) [\[CP\\_SWS\\_Fw\\_40011\]](#page-28-4) [\[CP\\_SWS\\_Fw\\_40012\]](#page-27-2) [\[CP\\_SWS\\_Fw\\_91007\]](#page-49-2)

[\[CP\\_SWS\\_Fw\\_50005\]](#page-33-1) [\[CP\\_SWS\\_Fw\\_50006\]](#page-33-2) [\[CP\\_SWS\\_Fw\\_50011\]](#page-31-2) [\[CP\\_SWS\\_Fw\\_60001\]](#page-36-0) [\[CP\\_SWS\\_Fw\\_60002\]](#page-39-0) [\[CP\\_SWS\\_Fw\\_60003\]](#page-40-0) [\[CP\\_SWS\\_Fw\\_60004\]](#page-41-1) [\[CP\\_SWS\\_Fw\\_60005\]](#page-42-0) [\[CP\\_SWS\\_Fw\\_60006\]](#page-42-1) [\[CP\\_SWS\\_Fw\\_60007\]](#page-43-0) [\[CP\\_SWS\\_Fw\\_60008\]](#page-43-1) [\[CP\\_SWS\\_Fw\\_60009\]](#page-43-2) [\[CP\\_SWS\\_Fw\\_60010\]](#page-43-3) [\[CP\\_SWS\\_Fw\\_60011\]](#page-43-4) [\[CP\\_SWS\\_Fw\\_60012\]](#page-43-5) [\[CP\\_SWS\\_Fw\\_60013\]](#page-44-0) [\[CP\\_SWS\\_Fw\\_60014\]](#page-44-1) [\[CP\\_SWS\\_Fw\\_60015\]](#page-44-2) [\[CP\\_SWS\\_Fw\\_60016\]](#page-44-3) [\[CP\\_SWS\\_Fw\\_60017\]](#page-44-4) [\[CP\\_SWS\\_Fw\\_60018\]](#page-45-1) [\[CP\\_SWS\\_Fw\\_60019\]](#page-45-2) [\[CP\\_SWS\\_Fw\\_60020\]](#page-36-1) [\[CP\\_SWS\\_Fw\\_60021\]](#page-36-2) [\[CP\\_SWS\\_Fw\\_60022\]](#page-37-0) [\[CP\\_SWS\\_Fw\\_60023\]](#page-37-1) [\[CP\\_SWS\\_Fw\\_60024\]](#page-37-2) [\[CP\\_SWS\\_Fw\\_60025\]](#page-38-0) [\[CP\\_SWS\\_Fw\\_60026\]](#page-38-1) [\[CP\\_SWS\\_Fw\\_60027\]](#page-38-2) [\[CP\\_SWS\\_Fw\\_60028\]](#page-39-1) [\[CP\\_SWS\\_Fw\\_60029\]](#page-39-2) [\[CP\\_SWS\\_Fw\\_60030\]](#page-40-1) [\[CP\\_SWS\\_Fw\\_60031\]](#page-40-2) [\[CP\\_SWS\\_Fw\\_60032\]](#page-41-2) [\[CP\\_SWS\\_Fw\\_60033\]](#page-42-2)

[\[CP\\_SWS\\_Fw\\_50007\]](#page-33-3) [\[CP\\_SWS\\_Fw\\_50008\]](#page-34-2) [\[CP\\_SWS\\_Fw\\_50009\]](#page-34-3) [\[CP\\_SWS\\_Fw\\_50010\]](#page-30-1) [\[CP\\_SWS\\_Fw\\_91008\]](#page-50-2) [\[CP\\_SWS\\_Fw\\_91009\]](#page-51-1)

[\[CP\\_SWS\\_Fw\\_30011\]](#page-18-3)

[\[CP\\_SWS\\_Fw\\_30014\]](#page-20-2)

[\[CP\\_SWS\\_Fw\\_40105\]](#page-27-3)

[\[CP\\_SWS\\_Fw\\_61000\]](#page-35-0)

The following tables reference the requirements specified in [\[5\]](#page-8-6) and [\[2\]](#page-8-3) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

<span id="page-12-2"></span>**[FO\_RS\_Fw\_00001]** Stateless filtering of network traffic [\[CP\\_SWS\\_Fw\\_30003\]](#page-16-1) [\[CP\\_SWS\\_Fw\\_30004\]](#page-16-2)

<span id="page-12-3"></span>**[FO\_RS\_Fw\_00002]** Stateful filtering of network traffic [\[CP\\_SWS\\_Fw\\_30012\]](#page-19-1) [\[CP\\_SWS\\_Fw\\_30013\]](#page-19-2)

<span id="page-12-5"></span>**[FO\_RS\_Fw\_00004]** Allow list and block list configuration [\[CP\\_SWS\\_Fw\\_40100\]](#page-25-2) [\[CP\\_SWS\\_Fw\\_40101\]](#page-25-3)

<span id="page-12-6"></span><span id="page-12-1"></span>**[FO\_RS\_Fw\_00005]** Rule-Based filtering of network traffic [\[CP\\_SWS\\_Fw\\_30002\]](#page-16-3) [\[CP\\_SWS\\_Fw\\_30027\]](#page-15-2) **[FO\_RS\_Fw\_00006]** Rate Limiting [\[CP\\_SWS\\_Fw\\_40004\]](#page-27-1) [\[CP\\_SWS\\_Fw\\_40012\]](#page-27-2)

<span id="page-12-7"></span>**[FO\_RS\_Fw\_00007]** State-dependent Filtering [\[CP\\_SWS\\_Fw\\_40007\]](#page-28-1) [\[CP\\_SWS\\_Fw\\_40008\]](#page-28-2)

<span id="page-12-9"></span>**[FO\_RS\_Fw\_00008]** Raising of security Alerts [\[CP\\_SWS\\_Fw\\_50003\]](#page-32-1) [\[CP\\_SWS\\_Fw\\_50004\]](#page-32-2)

**Requirement Description Satisfied by**

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-4"></span>**[FO\_RS\_Fw\_00003]** Deep Packet Inspection of network traffic

<span id="page-12-8"></span>**[FO\_RS\_Fw\_00011]** Hardware-Accelerated Filtering Support

<span id="page-12-10"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[CP\\_SWS\\_Fw\\_91000\]](#page-46-4)

**Table 6.1: Requirements Tracing**

13 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-13-0"></span>**7 Functional specification**

The AUTOSAR basic software module Firewall serves as an additional security layer that inspects network traffic and filters it based on a given rule set. The general behavior of a Firewall can be described as follows: The Firewall manages a list of expected network packet patterns, where each pattern is associated with a respective action (e.g. allow or block the network packet). The combination of network packet pattern and action is called a [FirewallRule](#page-70-0). For every network packet that passes the network stack (ingress and egress), the Firewall compares the network packet against the list of patterns. In case of a pattern match, the Firewall carries out the action associated with the pattern. If no pattern matches (no-match case), the Firewall carries out a

#1 Network packet pattern Firewall action

Network packet

Network packet pattern

Network packet pattern

#2 Firewall action

Pattern match

#3 Firewall action

**Figure 7.1: Pattern matching mechanism**

The Firewall interfaces with the LSduR to receive network packets. After inspection, the Firewall returns the network packet to LSduR if it is allowed to continue in the network stack or otherwise dropped by the Firewall. The [FirewallRule](#page-70-0)s are generally static, but the Firewall offers a mechanism to dynamically enable/disable [FirewallRule](#page-70-0)s during runtime: The Firewall is connected to the [BswM](#page-7-2), which switches the [Firewall](#page-6-3) [State](#page-6-3) to allow for dynamic firewall behavior based on the current vehicle state (e.g. driving, parking, in a diagnostic session). More details can be found in Section [7.4.3.](#page-27-0) Furthermore, the Firewall supports also the intrusion detection system by raising security events. The integration of the Firewall into the AUTOSAR stack can hence be

14 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

Pattern no-match

Default Firewall action

<span id="page-13-1"></span>**7.1 Overview**

default action.

represented as follows:

Firewall

L-SDU Router Firewall state Security events

**Figure 7.2: Integration of the Firewall module into the AUTOSAR stack**

The Firewall also supports scenarios where an AUTOSAR stack is directly deployed on a smart switch (containing a dedicated programmable CPU). In this case, the Firewall can be employed to filter network traffic directly on the switch, thus protecting directly the in-vehicle network. This deployment scenario and its implications is described in

• Sec. [7.3](#page-15-1) describes the network packet inspection, i.e. the pattern-matching part

• Sec. [7.4](#page-25-0) describes the filtering aspect if the Firewall, i.e. which actions to carry out in case of a pattern match. This section also contains the use-cases of rate

• Sec. [7.5](#page-28-0) describes the deployment scenario of a Firewall on a smart switch

The Firewall module is initialized via Fw\_Init. Except for Fw\_GetVersionInfo and Fw\_Init, the API functions of the Firewall module may only be called after the mod-

15 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

BswM IdsM

I/O Drivers Communication Drivers

Ethernet Switch Driver

DIO Driver

detail in Section [7.5.](#page-28-0)

This chapter is structured as follows:

of the [FirewallRule](#page-70-0)s

<span id="page-14-0"></span>**7.2 Module handling**

ule has been properly initialized.

<span id="page-14-1"></span>**7.2.1 Initialization**

Ethernet Transceiver Driver

**µC** MII Ethernet

External Ethernet Controller

Handler / Driver Ethernet Driver

• Sec. [7.2](#page-14-0) describes the handling of the Firewall module

limiting and filtering based on the vehicle state

• Sec. [7.7](#page-45-0) describes errors raised by the Firewall

• Sec. [7.6](#page-34-0) describes the security events raised by the Firewall

Communication Hardware Abstraction

Ethernet Interface

The Firewall follows the specification from the CP\_SWS\_BSWGeneral [\[4\]](#page-8-5) with regards to the module initialization, especially SWS\_BSW\_00071, SWS\_BSW\_00243

To be able to handle asynchronous calls correctly, the Firewall module is triggered

The Firewall manages a list of firewall rules, which consist of an expected network packet pattern and actions to be carried out in case of a pattern match. The firewall rules are modeled as [FirewallRule](#page-70-0)s in the AUTOSAR methodology. For every network packet that passes the network stack, the firewall compares the network packet with all configured expected patterns and carries out the action associated with the [FirewallRule](#page-70-0) in case of a pattern match. The [FirewallRule](#page-70-0)s are ordered based on the Metamodel configuration and the firewall shall iterate through the [Firewall-](#page-70-0)

dUpon invocation of Fw\_RxIndication, the firewall shall inspect the received network packet and compare it against the ordered list of expected patterns defined in [Fire](#page-70-0)[wallRule](#page-70-0)s. In case of a pattern match, the firewall stops with the comparison against the expected patterns and carries out the action associated with the matching rule.c

• **Stateless filtering:** Inspection of field values (e.g. header fields) and comparison

• **Stateful filtering:** Filtering on specific aspects of the stateful nature of the underlying protocol (e.g. allowed state transitions, number of open connections)

• **Deep packet inspection:** Inspection of application layer protocols (e.g. SOME/IP, DDS, DoIP). This can also include generic inspection of the network

The firewall performs the inspection on the complete network packet. Hence, the pattern description is comprised of expected patterns for different protocols. [T](#page-75-1)his is modeled by individual configuration parts for every OSI Layer ([Firewall-](#page-75-1)

16 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

The possible actions in case of a pattern match are described in Sec. [7.4.](#page-25-0)

and SWS\_BSW\_00231.

<span id="page-15-0"></span>**7.2.2 Timing Related Functionality**

cyclically via the Fw\_MainFunction.

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00005](#page-12-1)

<span id="page-15-1"></span>**7.3 Network packet inspection**

[Rule](#page-70-0)s in the configured order until the first pattern match.

<span id="page-15-2"></span>**[CP\_SWS\_Fw\_30027] Pattern matching algorithm**

The firewall supports different filtering mechanisms:

packet payload based on offset and expected value

against statically defined values

[DataLinkFilterConfig](#page-75-1), [FirewallNetworkLayerFilterConfig](#page-81-0), [Firewall-](#page-97-1)[TransportLayerFilterConfig](#page-97-1) etc.) that are aggregated by [FirewallRule](#page-70-0)s in

dA [FirewallRule](#page-70-0) is considered a match if all aggregated [FirewallDataLink-](#page-75-1)[FilterConfig](#page-75-1)s, [FirewallNetworkLayerFilterConfig](#page-81-0)s, [FirewallTrans](#page-97-1)[portLayerFilterConfig](#page-97-1)s, [FirewallSomeipProtocolFilterConfig](#page-105-0)s, [FirewallSomeipSdFilterConfig](#page-115-0)s, [FirewallDdsFilterConfig](#page-119-0)s, [Fire](#page-127-0)[wallDoipFilterConfig](#page-127-0)s and [FirewallPayloadBytePatternFilterConfig](#page-136-0)s

For stateless packet inspection, the Firewall inspects the network protocol headers up

dThe Firewall shall compare the expected values defined in [FirewallDataLinkFil](#page-75-1)[terConfig](#page-75-1) of every [FirewallRule](#page-70-0) against the header fields in the network packet. If all values match, the [FirewallDataLinkFilterConfig](#page-75-1) is considered a match.

dThe Firewall shall compare the expected values defined in [FirewallNetwork-](#page-81-0)[LayerFilterConfig](#page-81-0) of every [FirewallRule](#page-70-0) against the header fields in the network packet. If all values match, the [FirewallNetworkLayerFilterConfig](#page-81-0) is considered a match. Otherwise the [FirewallNetworkLayerFilterConfig](#page-81-0) is con-

17 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

Otherwise the [FirewallDataLinkFilterConfig](#page-75-1) is considered a no-match.c

the AUTOSAR Metamodel.

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00005](#page-12-1)

generate a match for their respective protocol.c

to OSI layer 4 and compares them against expected values.

<span id="page-16-0"></span>**7.3.1 Stateless packet inspection**

<span id="page-16-3"></span>**[CP\_SWS\_Fw\_30002]**

<span id="page-16-1"></span>**[CP\_SWS\_Fw\_30003]**

<span id="page-16-2"></span>**[CP\_SWS\_Fw\_30004]**

sidered a no-match.c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

<span id="page-17-0"></span>**[CP\_SWS\_Fw\_30005]**

considered a no-match.c

parameter (e.g., for ports).

*Status:* DRAFT

[wallDataLinkFilterConfig](#page-75-1).c

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

[FirewallNetworkLayerIpv4FilterConfig](#page-81-1).c

[FirewallNetworkLayerIpv6FilterConfig](#page-91-0).c

<span id="page-17-1"></span>**[CP\_SWS\_Fw\_30006]**

<span id="page-17-2"></span>**[CP\_SWS\_Fw\_30007]**

<span id="page-17-3"></span>**[CP\_SWS\_Fw\_30008]**

*Status:* DRAFT

shall be ignored.

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

dThe Firewall shall compare the expected values defined in [FirewallTransport-](#page-97-1)[LayerFilterConfig](#page-97-1) of every [FirewallRule](#page-70-0) against the header fields in the network packet. If all values match, the [FirewallTransportLayerFilterConfig](#page-97-1) is considered a match. Otherwise the [FirewallTransportLayerFilterConfig](#page-97-1) is

The Firewall shall only inspect the parameters that were configured within a [Fire](#page-70-0)[wallRule](#page-70-0). Parameters that are available within the Metamodel but are not configured

In some cases, it is useful to not limit the expected pattern to specific values, but to also allow for values to be in a specific range. Ranges can either be defined by subnets (e.g., for MAC and IP addresses) or by defining the minimal and maximal value of the

dIf a [FirewallDataLinkFilterConfig](#page-75-1) defines a subnet by means of [Firewall-](#page-79-0)[FilterMACSrcAddress](#page-79-0).[FirewallFilterMACAddressMask](#page-80-1) or [FirewallFil](#page-78-0)[terMACDestAddress](#page-78-0).[FirewallFilterMACAddressMask](#page-79-1) , all addresses within the network packet that fall within this subnet are considered a match for this [Fire-](#page-75-1)

dIf an [FirewallNetworkLayerIpv4FilterConfig](#page-81-1) defines a subnet by means of [FirewallFilterIPSrcAddress](#page-87-0).[FirewallFilterIPAddressMask](#page-88-0) or [Fire](#page-86-0)[wallFilterIPDestAddress](#page-86-0).[FirewallFilterIPAddressMask](#page-87-1), all addresses within the network packet that fall within this subnet are considered a match for this

dIf an [FirewallNetworkLayerIpv6FilterConfig](#page-91-0) defines a subnet by means of [FirewallFilterIPSrcAddress](#page-87-0).[FirewallFilterIPAddressMask](#page-88-0) or [Fire](#page-86-0)[wallFilterIPDestAddress](#page-86-0).[FirewallFilterIPAddressMask](#page-87-1), all addresses within the network packet that fall within this subnet are considered a match for this

18 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-18-1"></span>**[CP\_SWS\_Fw\_30009]**

<span id="page-18-2"></span>**[CP\_SWS\_Fw\_30010]**

<span id="page-18-3"></span>**[CP\_SWS\_Fw\_30011]**

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

<span id="page-18-0"></span>**7.3.1.1 Inspection of not modeled protocols**

valid.

match.c

mechanisms:

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

for this [FirewallNetworkLayerIpv4FilterConfig](#page-81-1).c

dIf an [FirewallNetworkLayerIpv4FilterConfig](#page-81-1) defines a range by means of [FirewallFilterIPv4Ttl](#page-88-1).[FirewallIpv4TtlMin](#page-89-0) and [FirewallFil](#page-88-1)[terIPv4Ttl](#page-88-1).[FirewallIpv4TtlMax](#page-88-2), all values within the network packet that fall within this range (including the minimal and maximal value) are considered a match

dIf a [FirewallTransportLayerFilterConfig](#page-97-1) defines a range by means of [FirewallFilterSrcPort](#page-102-0).[FirewallFilterPortLowerValue](#page-102-1) and [Firewall-](#page-102-0)[FilterSrcPort](#page-102-0).[FirewallFilterPortUpperValue](#page-102-2) or by means of [Fire](#page-100-0)[wallFilterDestPort](#page-100-0).[FirewallFilterPortLowerValue](#page-101-0) and [FirewallFil](#page-100-0)[terDestPort](#page-100-0).[FirewallFilterPortLowerValue](#page-102-1), all values within the network packet that fall within this range (including the minimal and maximal value) are con-

The Firewall shall also be able to verify if the checksum of the respective protocol is

dIf [FirewallNetworkLayerIpv4FilterConfig](#page-81-1).[FirewallChecksumVerifi](#page-82-0)[cation](#page-82-0) , [FirewallNetworkLayerIcmpConfig](#page-94-1).[FirewallChecksumVerifi](#page-95-0)[cation](#page-95-0) or [FirewallTransportLayerTcpFilterConfig](#page-98-0).[FirewallCheck](#page-99-0)[sumVerification](#page-99-0) is set to true, the Firewall shall check if the checksum field for the respective protocol is available in the network packet. If the checksum is available, the respective [FirewallNetworkLayerIpv4FilterConfig](#page-81-1), [FirewallNetwork-](#page-94-1)[LayerIcmpConfig](#page-94-1) or [FirewallTransportLayerFilterConfig](#page-97-1) is considered a

For stateless packet inspection, the Firewall natively supports the modeled protocols Ethernet, IPv4, IPv6, ICMP, TCP and UDP. Additional protocols can be added by two

19 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

sidered a match for this [FirewallTransportLayerFilterConfig](#page-97-1).c

**EtherType inspection:** Many protocols can already be identified on data link layer by means of the EtherType (as defined in IEEE 802.3 [\[6\]](#page-8-7)). These protocols can therefore be blocked by the Firewall by configuring [FirewallFilterEtherType](#page-76-0) within a [FirewallRule](#page-70-0). Examples for protocols that can be identified based on EtherTypes

0x0806 Address Resolution protocol over IPv4 (ARP)

Elimination for Reliability)

modeled within the Firewall as well as inspection of payload data.

connections and perform checks against the TCP state machine.

0x88F7 Precision Time Protocol (PTP) over IEEE 802.3 Ethernet

0xF1C1 Redundancy Tag (as defined in IEEE 802.1CB Frame Replication and

**Table 7.1: EtherType examples**

**Generic inspection based on byte pattern:** The Firewall supports generic inspection of network packets based on expected byte-values at given offsets. This feature is specified in Sec. [7.3.3.4](#page-24-0) and allows for detailed inspection of protocols that are not

In stateful packet inspection, the FC Firewall takes into account the stateful nature of TCP and performs additional checks to identify timeouts, limit the number of open

dIf the parameter [FirewallTimeoutCheck](#page-100-1) is set, the Firewall shall store the time of the latest network packet for the respective communication peer. If the time between the latest and current network packet is smaller than the value of [Firewall-](#page-100-1)[TimeoutCheck](#page-100-1), the [FirewallTransportLayerTcpFilterConfig](#page-98-0) is considered

dIf the parameter [FirewallNumberOfParallelTcpSessions](#page-99-1) is set, the Firewall shall keep track of the number of open TCP connections. If a network packet wants to open a new TCP session and the number of open TCP sessions including the newly

20 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

0x22EA Stream Reservation Protocol (SRP) 0x22F0 Audio Video Transport Protocol (AVTP)

can be found in Table [7.1.](#page-0-0)

*EtherType Protocol*

<span id="page-19-0"></span>**7.3.2 Stateful packet inspection**

<span id="page-19-1"></span>**[CP\_SWS\_Fw\_30012]**

<span id="page-19-2"></span>**[CP\_SWS\_Fw\_30013]**

*Status:* DRAFT

a match.c

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00002](#page-12-3)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00002](#page-12-3)

opened TCP session is smaller than [FirewallNumberOfParallelTcpSessions](#page-99-1),

dIf the parameter [FirewallStateManagementBasedOnTcpFlags](#page-99-2) is set to true, the Firewall shall check whether the network packet wants to perform an allowed TCP state transition according to RFC 793. If this state transition is allowed, the [Firewall-](#page-98-0)

The Firewall supports also inspection of application layer protocols to perform deep packet inspection of network packets. To this end, the Firewall supports deep packet

For [SOME/IP](#page-7-3) [\[7\]](#page-8-8) the inspection focuses on the [SOME/IP](#page-7-3) header fields. The header fields also include service-specific information like Service ID, Method ID etc., so the deep packet inspection of [SOME/IP](#page-7-3) packets can be used to perform access control to

It is possible that multiple [SOME/IP](#page-7-3) messages are transported within one TCP or UDP frame. Within the Firewall metamodel, every [FirewallRule](#page-70-0) can aggregate at most one [SOME/IP](#page-7-3) message. If a network packet contains more than one [SOME/IP](#page-7-3) message, the Firewall has thus to check that for every [SOME/IP](#page-7-3) message within the net-

dIf the network packet to be inspected contains one or multiple [SOME/IP](#page-7-3) messages, the Firewall shall find the subset of [FirewallRule](#page-70-0)s, where the respec[t](#page-81-0)ive [FirewallDataLinkFilterConfig](#page-75-1), [FirewallNetworkLayerFilterCon-](#page-81-0)

21 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

the [FirewallTransportLayerTcpFilterConfig](#page-98-0) is considered a match.c

[TransportLayerTcpFilterConfig](#page-98-0) is considered a match.c

<span id="page-20-2"></span>**[CP\_SWS\_Fw\_30014]**

*Status:* DRAFT

<span id="page-20-0"></span>**7.3.3 Deep packet inspection**

inspection of the following protocols:

• [DDS](#page-7-4)

• [DoIP](#page-7-5)

<span id="page-20-1"></span>**7.3.3.1 SOME/IP**

individual services.

<span id="page-20-3"></span>**[CP\_SWS\_Fw\_30015]**

*Status:* DRAFT

• [SOME/IP](#page-7-3) (including SOME/IP-SD)

• Generic deep packet inspection

work packet a valid [FirewallRule](#page-70-0) exists.

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00002](#page-12-3)

[fig](#page-81-0) and [FirewallTransportLayerFilterConfig](#page-97-1) have provided a match and a

dFor this subset, the Firewall shall compare their expected values against the [SOME/IP](#page-7-3) header fields of the [SOME/IP](#page-7-3) messages in the network packet. If all values match and if for all [FirewallRule](#page-70-0)s the [FirewallAction](#page-73-0) from the referenced [FirewallAc](#page-72-0)[tionForMatchingRules](#page-72-0) is the same, the respective [FirewallRule](#page-70-0)s are consid-

Additionally, the Firewall supports length verification, i.e. to check whether the TCP/UDP payload length matches the combined length of all included [SOME/IP](#page-7-3) mes-

dIf the parameter [FirewallSomeipLengthVerification](#page-106-0) is set to true, the Firewall shall compare the TCP/UDP payload size with the cumulative length of all included [SOME/IP](#page-7-3) messages. If both values match, the [FirewallSomeipProtocolFilter-](#page-105-0)[Config](#page-105-0) is considered a match. Otherwise the [FirewallSomeipProtocolFilter-](#page-105-0)

The Firewall also supports inspection of the [SOME/IP](#page-7-3) service discovery protocol [\[8\]](#page-8-9). Similar to regular [SOME/IP](#page-7-3) inspection, it is also possible to group multiple SOME/IP-SD messages within one network packet. Hence, the Firewall implements a similar

dIf the network packet to be inspected contains one or multiple SOME/IP-SD messages, the Firewall shall find the subset of [FirewallRule](#page-70-0)s, where the respective [FirewallDataLinkFilterConfig](#page-75-1), [FirewallNetworkLayerFilterCon](#page-81-0)[fig](#page-81-0) and [FirewallTransportLayerFilterConfig](#page-97-1) have provided a match and a

22 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

logic to inspect network packets with multiple SOME/IP-SD messages.

[FirewallSomeipProtocolFilterConfig](#page-105-0) is aggregated.c

<span id="page-21-0"></span>**[CP\_SWS\_Fw\_30016]**

ered to be matches.c

<span id="page-21-1"></span>**[CP\_SWS\_Fw\_30017]**

<span id="page-21-2"></span>**[CP\_SWS\_Fw\_30018]**

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

[FirewallSomeipSdFilterConfig](#page-115-0) is aggregated.c

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

[Config](#page-105-0) is considered a no-match.c

sages

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

<span id="page-22-0"></span>**[CP\_SWS\_Fw\_30019]**

<span id="page-22-1"></span>**[CP\_SWS\_Fw\_30020]**

<span id="page-22-2"></span>**[CP\_SWS\_Fw\_30021]**

complete network packet.

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

match.

*Status:* DRAFT

are considered to be matches.c

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

[SomeipSdFilterConfig](#page-115-0) is considered a no-matchc

dFor this subset, the Firewall shall compare their expected values against the SOME/IP-SD header fields of the SOME/IP-SD messages in the network packet. If all values match and if for all [FirewallRule](#page-70-0)s the [FirewallAction](#page-73-0) from the referenced [FirewallActionForMatchingRules](#page-72-0) is the same, the respective [FirewallRule](#page-70-0)s

dIf a [FirewallSomeipSdFilterConfig](#page-115-0) is aggregated in a [FirewallRule](#page-70-0), the Firewall shall compare the [SOME/IP](#page-7-3) header fields of all SOME/IP-SD messages within the network packet against the default values defined in PRS\_SOMEIPServiceDiscoveryProtocol [\[8\]](#page-8-9). If all values match, the [Firewall-](#page-115-0)[SomeipSdFilterConfig](#page-115-0) is considered a match. Otherwise the [Firewall-](#page-115-0)

Similar to the stateless network packet inspection on lower layers, it is also possible to define ranges of allowed values by using minimal and maximal values. In case such a range is defined, all values from the network packet that fall within this range are a

dIf a [FirewallSomeipSdFilterConfig](#page-115-0) defines a range by means of [Fire](#page-112-0)[wallSomeipMinorVersion](#page-112-0).[FirewallMinorVersionMinValue](#page-113-0) and [Firewall-](#page-112-0)[SomeipMinorVersion](#page-112-0).[FirewallMinorVersionMaxValue](#page-112-1) or by means of [Fire](#page-110-0)[wallSomeipMajorVersion](#page-110-0).[FirewallMajorVersionMinValue](#page-111-0) and [Firewall-](#page-110-0)[SomeipMajorVersion](#page-110-0).[FirewallMajorVersionMaxValue](#page-111-1), all values within the network packet that fall within this range (including the minimal and maximal value)

Note that the Firewall is only able to allow and block complete network packets. If multiple SOME/IP messages are transported within one TCP/UDP frame and only one SOME/IP message shall be blocked by the Firewall, the Firewall will nonetheless block the complete network packet including the other SOME/IP messages. The same behavior holds true for SOME/IP-SD, where multiple service discovery messages can be contained within one TCP/UDP frame and the firewall will either allow or block the

23 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

are considered a match for this [FirewallSomeipSdFilterConfig](#page-115-0).c

Deep packet inspection of DDS messages is based on the DDS Interoperability Wire Protocol ([DDS-RTPS](#page-7-6) [\[9\]](#page-8-10)), which specifies the representation of DDS messages within network packets: [DDS-RTPS](#page-7-6) defines a packet format that consists of a RTPS header and multiple RTPS submessages that can be accumulated within one RTPS message. Additionally, DDS allows also for multiple RTPS messages within one TCP or UDP packet. In analogy to [SOME/IP](#page-7-3), the Firewall allows only the configuration of a single RTPS header and submessage within a [FirewallRule](#page-70-0) and the Firewall has hence

dIf the network packet to be inspected contains one or multiple DDSI-RTPS messages, the Firewall shall find the subset of [FirewallRule](#page-70-0)s, where the respective [FirewallDataLinkFilterConfig](#page-75-1), [FirewallNetworkLayerFilterCon](#page-81-0)[fig](#page-81-0) and [FirewallTransportLayerFilterConfig](#page-97-1) have provided a match and a

dFor this subset, the Firewall shall compare their expected values against the fields of the DDS-RTPS messages and submessages in the network packet. If all values match and if for all [FirewallRule](#page-70-0)s the [FirewallAction](#page-73-0) from the referenced [Firewal](#page-72-0)[lActionForMatchingRules](#page-72-0) is the same, the respective [FirewallRule](#page-70-0)s are con-

The Firewall supports deep packet inspection of [DoIP](#page-7-5) messages [\[10\]](#page-8-11), where the firewall inspects the [DoIP](#page-7-5) header as well as parts of the payload (DoIP source/destination address, UDS services). The Firewall does not, however, perform deep packet inspection of the UDS protocol, i.e., inspection on the level of individual DIDs, RIDs etc. Nevertheless, these kind of checks are still possible to implement by means of the

24 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

to compare the network packet against all configured RTPS rules.

<span id="page-23-0"></span>**7.3.3.2 DDS**

<span id="page-23-2"></span>**[CP\_SWS\_Fw\_30022]**

<span id="page-23-3"></span>**[CP\_SWS\_Fw\_30023]**

sidered to be matches.c

<span id="page-23-1"></span>**7.3.3.3 DoIP**

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

[FirewallDdsFilterConfig](#page-119-0) is aggregated.c

generic inspection feature described in Sec. [7.3.3.4.](#page-24-0)

<span id="page-24-1"></span>**[CP\_SWS\_Fw\_30024]**

<span id="page-24-2"></span>**[CP\_SWS\_Fw\_30025]**

*Status:* DRAFT

<span id="page-24-0"></span>**7.3.3.4 Generic inspection**

offset within the network packet.

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

[BytePatternFilterConfig](#page-136-0)s are considered matches.c

<span id="page-24-3"></span>**[CP\_SWS\_Fw\_30026]**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

match.

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

dThe Firewall shall compare the expected values defined in [FirewallDoipFilter-](#page-127-0)[Config](#page-127-0) of every [FirewallRule](#page-70-0) against the [DoIP](#page-7-5) header fields in the network packet. If all values match, the [FirewallDoipFilterConfig](#page-127-0) is considered a match. Other-

Similar to the stateless network packet inspection on lower layers, it is also possible to define ranges of allowed values by using minimal and maximal values. In case such a range is defined, all values from the network packet that fall within this range are a

dIf a [FirewallDoipFilterConfig](#page-127-0) defines a range by means of [Firewall-](#page-132-0)[DoipSrcAddress](#page-132-0).[FirewallDoipSrcAddressLowerValue](#page-132-1) and [FirewallDoip-](#page-132-0)[SrcAddress](#page-132-0).[FirewallDoipSrcAddressUpperValue](#page-133-0) or by means of [Firewall-](#page-130-0)[DoipDestAddress](#page-130-0).[FirewallDoipDestAddressLowerValue](#page-131-0) and [Firewall-](#page-130-0)[DoipDestAddress](#page-130-0).[FirewallDoipDestAddressUpperValue](#page-131-1), all values within the network packet that fall within this range (including the minimal and maximal value)

The Firewall allows for generic inspection of the network packets (e.g. to perform payload inspection or to inspect protocols that are not natively supported by the firewall). To this end, every [FirewallRule](#page-70-0) can aggregate multiple [FirewallPayload-](#page-136-0)[BytePatternFilterConfig](#page-136-0)s, which specify the expected byte values at a specific

dThe Firewall shall compare the expected values defined in the [FirewallPayload-](#page-136-0)[BytePatternFilterConfig](#page-136-0)s of every [FirewallRule](#page-70-0) against the values at the specified offsets in the network packet. If all values match, the [FirewallPayload-](#page-136-0)

25 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

wise the [FirewallDoipFilterConfig](#page-127-0) is considered a no-match.c

are considered a match for this [FirewallDoipFilterConfig](#page-127-0).c

After describing the rule-based network packet inspection process based on patternmatching in chapter [7.3,](#page-15-1) this chapter specifies the associated filtering mechanisms supported by the Firewall. Section [7.4.1](#page-25-1) describes the pattern-matching-based filtering approach using [Allowlist](#page-6-4)s and [Blocklist](#page-6-5)s, Section [7.4.2](#page-26-0) specifies the rate limiting feature of the Firewall and Section [7.4.3](#page-27-0) outlines the state-dependent filtering

dIf a network packet shall be allowed to continue in the network stack, the Firewall shall call LsduR\_FwRxIndication with the same parameters used when receiving the

dIf a network packet shall be blocked from continuing in the network stack, the Firewall shall drop the network packet. If Pdu.KeepLocalBuffer is set to True, the Firewall shall

Firewalls can generally be categorized into two groups: [Allowlist](#page-6-4) and [Blocklist](#page-6-5) firewalls. In an [Allowlist](#page-6-4) firewall, all network traffic that is allowed to pass the firewall is specified (i.e. patterns are defined), all network packets without a matching pattern are blocked. [Blocklist](#page-6-5) firewalls implement the inverse approach: Only explicitly defined network packets are blocked, whereas traffic without a matching pattern is

The action to be carried out in the case of a match of a [FirewallRule](#page-70-0) is defined by the parameter [FirewallAction](#page-73-0) in the referenced [FirewallActionForMatchin-](#page-72-0)

dIf a [FirewallRule](#page-70-0) is a match and [FirewallAction](#page-73-0) in the referenced [Fire](#page-72-0)[wallActionForMatchingRules](#page-72-0) is set to allow, the Firewall shall allow the network

26 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

additionally call LSduR\_FwRxReleaseBuffer to release the buffer.c

<span id="page-25-4"></span>**[CP\_SWS\_Fw\_40102] Allow condition for a network packet**

<span id="page-25-0"></span>**7.4 Network packet filtering**

*Status:* DRAFT

*Status:* DRAFT

<span id="page-25-1"></span>**7.4.1 Allowlists and Blocklists**

allowed to pass the firewall.

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00004](#page-12-5)

packet as defined in [\[CP\\_SWS\\_Fw\\_40100\]](#page-25-2).c

[gRules](#page-72-0).

*Upstream requirements:* [FO\\_RS\\_Fw\\_00004](#page-12-5)

network packet via Fw\_RxIndication.c

*Upstream requirements:* [FO\\_RS\\_Fw\\_00004](#page-12-5)

mechanism based on configurable [Firewall State](#page-6-3)s.

<span id="page-25-2"></span>**[CP\_SWS\_Fw\_40100] Allowed network packets**

<span id="page-25-3"></span>**[CP\_SWS\_Fw\_40101] Blocked network packets**

<span id="page-26-1"></span>**[CP\_SWS\_Fw\_40103] Block condition for a network packet**

dIf a [FirewallRule](#page-70-0) is a match and [FirewallAction](#page-73-0) in the referenced [Firewal](#page-72-0)[lActionForMatchingRules](#page-72-0) is set to block, the Firewall shall block the network

In addition, it has to be defined how the Firewall shall behave in the case that no

dIf no [FirewallRule](#page-70-0) matches the network packet and [FirewallDefaultAc](#page-67-0)[tion](#page-67-0) is set to block, the Firewall shall block the network packet as defined in

dIf no [FirewallRule](#page-70-0) matches the network packet and [FirewallDefaultAc](#page-67-0)[tion](#page-67-0) is set to allow, the Firewall shall allow the network packet as defined in

The Firewall allows also for mixed Allow-/Blocklist Firewalls: it is possible to define [FirewallRule](#page-70-0)s that block a network packet upon a pattern match together with [FirewallRule](#page-70-0)s that allow a network packet to pass upon a pattern match. This seems redundant at first, since network packets that provide no match are caught by the Firewalls default behavior, but there is one specific reason for this design: The explicit definition of network packet patterns allows for the usage of the pattern matching algorithm, which in turn allows for a dedicated mapping of IDS security events for these

The Firewall supports rate limiting based on the pattern matching algorithm to identify off-frequency cyclic messages, that can be caused by, e.g., a man-in-the-middle attack or a faulty ECU. To realize this, the Firewall implements the leaky bucket algorithm,

27 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-26-2"></span>**[CP\_SWS\_Fw\_40104] Default block condition for a network packet**

<span id="page-26-3"></span>**[CP\_SWS\_Fw\_40106] Default allow condition for a network packet**

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00004](#page-12-5)

[FirewallRule](#page-70-0) generated a match:

*Upstream requirements:* [FO\\_RS\\_Fw\\_00004](#page-12-5)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00004](#page-12-5)

network packets. See Sec. [7.6](#page-34-0) for more details.

which is also supported on HW side by some products.

*Status:* DRAFT

*Status:* DRAFT

[\[CP\\_SWS\\_Fw\\_40101\]](#page-25-3).c

[\[CP\\_SWS\\_Fw\\_40100\]](#page-25-2).c

<span id="page-26-0"></span>**7.4.2 Rate limiting**

packet as defined in [\[CP\\_SWS\\_Fw\\_40101\]](#page-25-3).c

<span id="page-27-1"></span>**[CP\_SWS\_Fw\_40004]**

*Status:* DRAFT

one for every pattern match.c

*Status:* DRAFT

*Status:* DRAFT

<span id="page-27-0"></span>**7.4.3 State dependent filtering**

[StateDependentRules](#page-67-1) are active

[\[CP\\_SWS\\_Fw\\_40101\]](#page-25-3).c

<span id="page-27-2"></span>**[CP\_SWS\_Fw\_40012]**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00006](#page-12-6)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00006](#page-12-6)

<span id="page-27-3"></span>**[CP\_SWS\_Fw\_40105] Overflowing leaky bucket behaviour**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00006,](#page-12-6) [FO\\_RS\\_Fw\\_00007](#page-12-7)

switched according to [\[CP\\_SWS\\_Fw\\_40009\]](#page-28-3).c

dIf the parameters [FirewallBucketSize](#page-71-0) and [FirewallRefillAmount](#page-72-1) are configured for a [FirewallRule](#page-70-0), the Firewall shall keep track of the number of pattern matches by means of a leaky bucket algorithm, where [FirewallRefillAmount](#page-72-1) defines the decrement rate of the leaky bucket algorithm and the counter is increased by

dIn the case of a pattern match and if the leaky bucket counter is bigger than [FirewallBucketSize](#page-71-0), the Firewall shall block the network packet as defined in

dThe firewall shall keep the current leaky bucket counter also when the firewall state is

The in-vehicle traffic can strongly depend on the vehicle's situation (e.g. driving, parking, in a diagnostic session etc.), which also renders the expected network packets to be different depending on the current vehicle state. The Firewall supports this usecase by being state-dependent: [FirewallRule](#page-70-0)s can be associated with specific [Firewall State](#page-6-3)s, that are pre-configured on a project-specific basis by the integrator and that can be managed by a user application. Within the AUTOSAR Meta Model, this feature is realized by [FirewallStateDependentRules](#page-67-1)s that aggregate a set of [FirewallRule](#page-70-0)s. Only one of the [FirewallStateDependentRules](#page-67-1)s can be active, which means that only the [FirewallRule](#page-70-0)s associated with that [Firewall-](#page-67-1)

28 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-28-1"></span>**[CP\_SWS\_Fw\_40007]**

<span id="page-28-2"></span>**[CP\_SWS\_Fw\_40008]**

<span id="page-28-3"></span>**[CP\_SWS\_Fw\_40009]**

considered as active.c

<span id="page-28-4"></span>**[CP\_SWS\_Fw\_40011]**

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

<span id="page-28-0"></span>**7.5 Firewall interaction with the switch**

the inspection parts that cannot be realized by TCAM rules.

*Status:* DRAFT

[dentRules](#page-67-1) shall be ignored.c

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

[FirewallStateDependentRules](#page-67-1) shall be used.c

[wallStateDependentRules](#page-67-1). This API is called by the [BswM](#page-7-2).

[State](#page-66-0) is also referenced by the [FirewallInitialStateRef](#page-65-0).c

dOnly the [FirewallRule](#page-70-0)s referenced by the currently active [FirewallStateDe](#page-67-1)[pendentRules](#page-67-1) shall be taken into account for the network packet inspection. [Fire](#page-70-0)[wallRule](#page-70-0)s that are not referenced by the currently active [FirewallStateDepen-](#page-67-1)

dFor no-match cases, the [FirewallDefaultAction](#page-67-0) defined in the currently active

The Firewall provides the Fw\_SetFirewallState API to switch the currently active [Fire-](#page-67-1)

dIf a [FirewallState](#page-66-0) is reported to the Firewall by means of Fw\_SetFirewallState, the [FirewallStateDependentRules](#page-67-1) referenced by [FirewallStateRef](#page-68-0) shall be

dIf no [FirewallState](#page-66-0) has been reported to the Firewall, the Firewall shall consider the [FirewallStateDependentRules](#page-67-1) as active where the referenced [Firewall-](#page-66-0)

Firewalls are not limited to deployments on endpoints/Host-ECUs, but make also a lot of sense on central network entities like gateways and switches. Switches come typically with some basic firewall functionality, oftentimes based on TCAM rules. TCAM rules allow to perform stateless packet inspection, but cannot be used for stateful and deep packet inspection. The latter two inspection categories can be realized on a switch when it contains a dedicated CPU that runs a firewall in SW and that performs

29 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

(T)CAM

Switch management via EthSwtDrv

From a technical perspective, these so-called smart switches behave like any other uC: they have a CPU, memory and are connected to the switch core by an Ethernet connection (see also Fig. [7.3\)](#page-29-0). This allows to also run an AUTOSAR stack directly on the switch. Switches are typically very resource-constrained devices, so it may allow to only run a stripped-down version of AUTOSAR, but this still allows to re-use the standardized AUTOSAR modules, the AUTOSAR tooling for configuration and the AUTOSAR firewall module to extend the basic firewall functionality based on TCAMs.

Switch

Switch Core

<span id="page-29-0"></span>**Figure 7.3: Switch architecture incl. AUTOSAR deployment**

This chapter covers the aspects of the firewall module that were explicitly introduced for the deployment directly on the switch. The focus is on the interaction with the switch core and the firewall functionality available therein. The firewall rules in the switch core can be configured using the per-stream filtering functionality specified in the Ethernet Switch Driver [\[11\]](#page-8-12). Hence, the already available terminology is re-used and individual firewall rules on the switch core are addressed by their EthSwtStreamIdentifica-

The remainder of this chapter is structured in a way to address the individual filter

30 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

tion as defined in the AUTOSAR Ethernet switch driver [\[11\]](#page-8-12).

scenarios separately:

ECU Host µC

Switch µC

• A network packet is received, completely inspected by the switch core and is allowed to pass. No additional inspection by the AUTOSAR firewall is required, hence the network packet is completely handled within the switch core. No addi-

• A network packet is received and partly inspected by the switch core. Additional inspection is needed by the firewall module and the network packet is hence

• A network packet is blocked already by the switch core. No additional inspection is required by the firewall module on the switch CPU, but a Security Event has to

• The BswM changes the state of the firewall, i.e., the active firewall rules are changed. This implies also a change in the firewall rules on the switch core.

This section describes the case where a network packet was received by the switch and it passed inspection on the switch core, but additional inspection is needed by the firewall module on the switch CPU. The inspection by the firewall module can be performed quicker by taking into account that parts of the network packet were already inspected by the switch core. Hence, the firewall has to iterate only over all rules that are compatible with the filter rules associated with the EthSwtStreamIdentification that allowed the network packet to pass. To this end, the firewall module receives the index of the switch core filter rule via the parameter FIREWALL\_RULE\_ID\_16 of

<span id="page-30-1"></span>**[CP\_SWS\_Fw\_50010] Reduced set of firewall rules due to pre-filtering by switch**

dIf [FirewallingWithPerStreamFiltering](#page-139-0) is enabled, the firewall shall consider only the [FirewallRule](#page-70-0)s for the inspection of the network packet that are compatible

Note that the mapping between the [FirewallRule](#page-70-0)s managed by the firewall module and the filter rules for the switch core are not explicitly modeled. It is left open for the stack/tool vendors to provide support for this mapping to allow for a most efficient

The content of the StreamHandleIdxPtr is generated in the following way: The switch core modifies the network packet header and inserts switch vendor specific metadata containing the filter rule identifier that allowed to pass the network packet. The network packet is received by the switch CPU via the Ethernet stack and passed to the Ethernet

31 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

with the value stored at the FIREWALL\_RULE\_ID\_16 of the PDU Metadata.c

combination of filtering within the switch core and filtering on the switch CPU.

tional functionality in the firewall module is required in this case.

passed to the switch CPU. This case is described in Sec. [7.5.1.](#page-30-0)

be raised. This case is described in Sec. [7.5.2.](#page-31-0)

<span id="page-30-0"></span>**7.5.1 Packet inspection by AUTOSAR firewall module**

This case is described in Sec. [7.5.3.](#page-33-0)

the PDU Metadata.

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-12-8)

**core**

Switch Driver to parse the added metadata and extract the filter rule identifier, which is then stored in the PDU Metadata under FIREWALL\_RULE\_ID\_16. This process is

This section describes the case where a network packet was received by the switch and blocked by the filter rules in the switch core. The network packet needs not to be inspected by the firewall on the switch CPU, but the firewall shall raise a security event

• Fine-grained SEvs indicating the network protocol for which a pattern mismatch was observed. This mechanism is outlined in detail in Section [7.6](#page-34-0) and requires

• Reading out counting statistics from the switch core about applications of switch firewall rules on a regular basis and raise a SEv when counters are increased.

Both approaches have their advantages and disadvantages with respect to CPU load, memory consumption, detail of information etc. Both approaches are supported by the firewall and it is up to the project to decide which approach to follow. Both approaches

Section [7.6](#page-34-0) specifies the mechanism for raising security events based on the inspection result. Since the SEvs are very fine-grained, the network packet needs to be inspected by the firewall on the switch CPU to identify the correct SEv to raise. Hence, even when the network packet should already be blocked by the switch core, it needs to be

However, the sole purpose of the network packet inspection by the firewall module is to identify the correct SEv to raise. It was already decided by the switch core that the network packet shall be dropped, which is typically done by the default firewall rule in the switch core. Hence, the firewall can directly block the network packet according to

dIf Fw\_RxIndication is invoked with FIREWALL\_RULE\_ID\_16 containing the default firewall rule in the switch core, the Firewall shall block the network packet as defined in

32 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

also shown in the sequence diagram in Sec. [9.1.](#page-54-1)

(SEv) for the blocked network packet.

are described in detail in the following sections.

forwarded to the switch CPU for the firewall to inspect it.

<span id="page-31-2"></span>**[CP\_SWS\_Fw\_50011] Default firewall rule in the switch core**

<span id="page-31-1"></span>**7.5.2.1 SEvs on protocol level**

[\[CP\\_SWS\\_Fw\\_40101\]](#page-25-3).

[\[CP\\_SWS\\_Fw\\_40101\]](#page-25-3).c

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

<span id="page-31-0"></span>**7.5.2 Network packets blocked by the switch core**

To this end, the firewall supports two mechanisms to raise SEvs:

an inspection of the network packet by the firewall module.

Switch

const Eth\_StreamStatisticCounterType\* ListOfBucketsPtr)

**Sev** - Name:

- Context Data - Bucket ID - Count Value

Void EthIf\_GetStreamStatistics(

Void Fw\_StreamStatisticsIndication(

uint8 SwitchIdx )

uint8 SwitchIdx, uint8 NumberOfBuckets,

<span id="page-32-0"></span>**7.5.2.2 Switch firewall rule counting statistics SEv**

on switch level and are not part of the Firewall specification.

Eth Swt Drv

Void EthSwt\_GetStreamStatistics(

<span id="page-32-1"></span>**[CP\_SWS\_Fw\_50003]**

<span id="page-32-2"></span>**[CP\_SWS\_Fw\_50004]**

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

uint8 SwitchIdx )

> Eth Trcv Drv

every [FwSwitchBucketCounterPollingInterval](#page-138-0) seconds.c

Void EthIf\_StreamStatisticsIndication(

const Eth\_StreamStatisticCounterType\* ListOfBucketsPtr)

uint8 SwitchIdx, uint8 NumberOfBuckets,

> Eth Drv

<span id="page-32-3"></span>**Figure 7.4: Switch filter rule bucket counting mechanism**

The firewall can poll the count values of these buckets on a regular basis and raise a SEv if the count values have changed, i.e., if at least one network packet was blocked

dIf the container [FirewallSwitchBucketCounterStatistics](#page-137-1) is configured, the firewall shall invoke EthIf\_GetStreamHandleIdxStatistics for all configured SwitchIdxs

dWhen Fw\_StreamStatisticsIndication is called, the firewall shall extract the bucket counter values from ListOfBucketsPtr. The firewall shall cache the

33 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

by the switch. The sequence diagram for this mechanism is shown in Sec. [9.2.](#page-54-2)

EthIf

Many switches support counting statistics for the firewall rules on the switch core. To this end, the rules are bundles within buckets that count the number of filter rule matches of all referenced rules combined (see Fig. [7.4\)](#page-32-3). The buckets are configured

AUTOSAR CP R24-11

Fw

Raise Sev, if bucket count increased after last poll

SEV\_FW\_PACKET\_BLOCKED\_BY\_PERSTREAMFILTERING

**Bucket 2** StreamHandleIdxs: 21-50 Count: 65

**Bucket 3** StreamHandleIdxs: Default rule Count: 463

Bucket example configuration

**Bucket 1** StreamHandleIdxs: 1-20 Count: 352

count values for every SwitchIdx until updated count values are reported via

dThe firewall shall compare the updated count values with the cached count values. If a count value has been increased, the Firewall shall raise the SEv SEV\_FW\_PACKET\_BLOCKED\_BY\_PERSTREAMFILTERING. If multiple count values have been increased, the firewall shall raise one SEv for each increased counter.c

dIf no cached counter values are available (e.g., because Fw\_StreamStatisticsIndication is called the first time), the firewall shall assume

This section describes the case when the BswM changes the firewall state, so that the set of active firewall filter rules is changed. This has also an impact in the firewall rules in the switch core, which need to be synchronized with the firewall rules on the switch CPU to ensure correct network packet filtering. To this end, the firewall supports the (de-)activation of individual rules on the switch core during runtime. The firewall does not change the actual filter rule during runtime; it is assumed that the set of filter rules are statically configured and the firewall only switches them on/off. A sequence

dIf the firewall state is switched by the BswM according to [\[CP\\_SWS\\_Fw\\_40009\]](#page-28-3), the firewall module shall invoke EthIf\_SetStreamState for all applicable SwitchIdx and StreamHandleIdx and set their activity status using StreamActivityStatus to the value

34 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

diagram showing the interaction with the switch core can be found in Sec. [9.3.](#page-54-3)

Fw\_StreamStatisticsIndication.c

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

<span id="page-33-0"></span>**7.5.3 Management of firewall rules in the switch core**

<span id="page-33-1"></span>**[CP\_SWS\_Fw\_50005]**

<span id="page-33-2"></span>**[CP\_SWS\_Fw\_50006]**

a count value of zero.c

<span id="page-33-3"></span>**[CP\_SWS\_Fw\_50007]**

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-12-8)

required by the active firewall state.c

*Status:* DRAFT

<span id="page-34-2"></span>**[CP\_SWS\_Fw\_50008]**

<span id="page-34-3"></span>**[CP\_SWS\_Fw\_50009]**

*Status:* DRAFT

lowing [\[CP\\_SWS\\_Fw\\_50007\]](#page-33-3).c

*Status:* DRAFT

<span id="page-34-0"></span>**7.6 Security Events**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-12-8)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-12-8)

FW\_E\_SWITCHRULEMGMT\_FAILED.c

IDS instance ([IdsR](#page-7-8) in the AUTOSAR IDS concept).

individual protocols that are inspected by the Firewall:

<span id="page-34-1"></span>**7.6.1 SEvs raised by the firewall**

as well as conditions on when to raise them (see Sec. [7.6.2\)](#page-41-0).

dIf no response via Fw\_StreamStateIndication is received within [Firewall-](#page-59-0)[SwitchRuleMgmtTimeout](#page-59-0) seconds or if the StreamHandleIdxActivityStatus does not match the expected value, the firewall shall retry setting the correct activity status fol-

dIn the case of [\[CP\\_SWS\\_Fw\\_50008\]](#page-34-2) and if development error reporting is enabled (see FwDevErrorDetect), the firewall shall call Det\_ReportError with the error code

Firewalls are a crucial part of Intrusion Detection Systems ([IDS](#page-7-7)), as they are monitoring the complete network traffic and are thus able to identify attacks within the in-vehicle network. AUTOSAR specifies the vehicle part of an [IDS](#page-7-7) within the [IdsM](#page-7-1) (IDS Manager), which aggregates and qualifies security events raised by IDS sensors and forwards them to the configured sink, either the persistent memory or the vehicle-central

The Firewall supports the [IDS](#page-7-7) by acting as an IDS sensor and raising security events ([SEv](#page-7-9)s) to the [IdsM](#page-7-1). To this end, the Firewall specifies a set of [SEv](#page-7-9)s (see Sec. [7.6.1\)](#page-34-1)

The [IdsM](#page-7-1) specifies [SEv](#page-7-9)s to consist of a unique SEv ID and associated context data, that provides more details about the nature of the incident. The [IdsM](#page-7-1) qualifies these [SEv](#page-7-9)s by running them through a filter chain. During this process, the [IdsM](#page-7-1) can also aggregate multiple [SEv](#page-7-9)s with the same SEv IDs, where only the context data of one SEv is kept. This behavior can cause information loss and needs to be reflected when designing the [SEv](#page-7-9)s raised by the Firewall - the [SEv](#page-7-9)s need to be fine-grained enough to limit information loss as much as possible while still being precise and clear in their specification. To this end, the Firewall specifies a set of [SEv](#page-7-9)s that is focusing on the

35 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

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

A network packet was blocked due to a rule mismatch on

A network packet was blocked due to per-stream filtering in

A network packet was blocked due to a rule mismatch

<span id="page-35-0"></span>**[CP\_SWS\_Fw\_61000] Security events for firewall (CP)**

*Name Description ID*

IPv4 layer.

IPv6 layer.

TCP layer.

UDP layer.

within the ICMP protocol.

the SOME/IP protocol.

the SOME/IP SD protocol.

the DDS-RTPS protocol.

generic inspection level.

<span id="page-35-13"></span>of open TCP connections was reached.

the DoIP protocol.

SEV\_FW\_PACKET\_BLOCKED\_TCP\_TIMEOUT A network packet was blocked due to TCP timeout. 62

<span id="page-35-15"></span>transition.

<span id="page-35-1"></span>data link layer.

36 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

the switch.

SEV\_FW\_PACKET\_BLOCKED\_RATELIMIT A network packet was blocked due to the rate limit was reached.

The Firewall provides the following context data for the SEvs:

*Status:* DRAFT

SEV\_FW\_PACKET\_BLOCKED\_IPV4\_

SEV\_FW\_PACKET\_BLOCKED\_IPV6\_

SEV\_FW\_PACKET\_BLOCKED\_ICMP\_

<span id="page-35-5"></span>SEV\_FW\_PACKET\_BLOCKED\_TCP\_

SEV\_FW\_PACKET\_BLOCKED\_UDP\_

SEV\_FW\_PACKET\_BLOCKED\_DDS\_

SEV\_FW\_PACKET\_BLOCKED\_DOIP\_

SEV\_FW\_PACKET\_BLOCKED\_TCP\_

SEV\_FW\_PACKET\_BLOCKED\_TCP\_

SEV\_FW\_PACKET\_BLOCKED\_ DATALINKLAYER\_MISMATCH

<span id="page-35-16"></span>PERSTREAMFILTERING

c

SEV\_FW\_PACKET\_BLOCKED\_BY\_

SEV\_FW\_PACKET\_BLOCKED\_GENERIC\_

SEV\_FW\_PACKET\_BLOCKED\_SOMEIP\_

SEV\_FW\_PACKET\_BLOCKED\_SOMEIPSD\_

d

<span id="page-35-2"></span>MISMATCH

<span id="page-35-3"></span>MISMATCH

<span id="page-35-4"></span>MISMATCH

MISMATCH

<span id="page-35-6"></span>MISMATCH

<span id="page-35-7"></span>MISMATCH

<span id="page-35-8"></span>MISMATCH

<span id="page-35-9"></span>MISMATCH

<span id="page-35-10"></span>MISMATCH

<span id="page-35-11"></span>MISMATCH

<span id="page-35-12"></span>MAXCONNECTIONS

<span id="page-35-14"></span>STATETRANSITION

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

AUTOSAR CP R24-11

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

77

83

<span id="page-36-0"></span>**[CP\_SWS\_Fw\_60001] Security event context data definition: SEV\_FW\_PACKET\_**

<span id="page-36-1"></span>**[CP\_SWS\_Fw\_60020] Security event context data definition: SEV\_FW\_PACKET\_**

<span id="page-36-2"></span>**[CP\_SWS\_Fw\_60021] Security event context data definition: SEV\_FW\_PACKET\_**

37 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_DATALINKLAYER\_MISMATCH*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_IPV4\_MISMATCH*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_IPV6\_MISMATCH*

*Context Data Data Type Allowed Values*

*Description* A network packet was blocked due to a rule mismatch on IPv6 layer.

*Description* A network packet was blocked due to a rule mismatch on IPv4 layer.

*Description* A network packet was blocked due to a rule mismatch on data link layer.

**BLOCKED\_DATALINKLAYER\_MISMATCH**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Status:* DRAFT

*ID* 77

*Context Data Version* 1

FirewallRuleId uint16 CompleteEthernetHeader uint8 [30]

**BLOCKED\_IPV4\_MISMATCH** *Status:* DRAFT

*ID* 51

*Context Data Version* 1

FirewallRuleId uint16 CompleteIPv4Header uint8 [24]

**BLOCKED\_IPV6\_MISMATCH** *Status:* DRAFT

*ID* 52

*Context Data Version* 1

FirewallRuleId uint16 CompleteIPv4Header uint8 [40]

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

d

c

d

c

d

c

<span id="page-37-0"></span>**[CP\_SWS\_Fw\_60022] Security event context data definition: SEV\_FW\_PACKET\_**

*Description* A network packet was blocked due to a rule mismatch within the ICMP protocol.

<span id="page-37-1"></span>**[CP\_SWS\_Fw\_60023] Security event context data definition: SEV\_FW\_PACKET\_**

<span id="page-37-2"></span>**[CP\_SWS\_Fw\_60024] Security event context data definition: SEV\_FW\_PACKET\_**

38 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**BLOCKED\_ICMP\_MISMATCH** *Status:* DRAFT

*ID* 53

*Context Data Version* 1

FirewallRuleId uint16 CompleteICMPHeader uint8 [8]

**BLOCKED\_TCP\_MISMATCH** *Status:* DRAFT

*ID* 54

*Context Data Version* 1

FirewallRuleId uint16 CompleteTCPHeader uint8 [24]

**BLOCKED\_UDP\_MISMATCH** *Status:* DRAFT

*ID* 55

*Context Data Version* 1

FirewallRuleId uint16 CompleteUDPHeader uint8 [8]

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

d

c

d

c

d

c

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_ICMP\_MISMATCH*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_MISMATCH*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_UDP\_MISMATCH*

*Context Data Data Type Allowed Values*

*Description* A network packet was blocked due to a rule mismatch on UDP layer.

*Description* A network packet was blocked due to a rule mismatch on TCP layer.

<span id="page-38-0"></span>**[CP\_SWS\_Fw\_60025] Security event context data definition: SEV\_FW\_PACKET\_**

*Description* A network packet was blocked due to a rule mismatch in the SOME/IP protocol.

<span id="page-38-1"></span>**[CP\_SWS\_Fw\_60026] Security event context data definition: SEV\_FW\_PACKET\_**

*Description* A network packet was blocked due to a rule mismatch in the SOME/IP SD protocol.

<span id="page-38-2"></span>**[CP\_SWS\_Fw\_60027] Security event context data definition: SEV\_FW\_PACKET\_**

*Description* A network packet was blocked due to a rule mismatch in the DDS-RTPS protocol.

39 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**BLOCKED\_SOMEIP\_MISMATCH** *Status:* DRAFT

*ID* 56

*Context Data Version* 1

FirewallRuleId uint16 CompleteSOMEIPHeader uint8 [16]

**BLOCKED\_SOMEIPSD\_MISMATCH**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Status:* DRAFT

*ID* 57

*Context Data Version* 1

FirewallRuleId uint16 CompleteSOMEIPSDHeader uint8 [20]

**BLOCKED\_DDS\_MISMATCH** *Status:* DRAFT

*ID* 58

*Context Data Version* 1

FirewallRuleId uint16 CompleteDDSHeader uint8 [48]

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

d

c

d

c

d

c

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_SOMEIP\_MISMATCH*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_SOMEIPSD\_MISMATCH*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_DDS\_MISMATCH*

*Context Data Data Type Allowed Values*

<span id="page-39-1"></span>**[CP\_SWS\_Fw\_60028] Security event context data definition: SEV\_FW\_PACKET\_**

<span id="page-39-2"></span>**[CP\_SWS\_Fw\_60029] Security event context data definition: SEV\_FW\_PACKET\_**

*Description* A network packet was blocked due to a rule mismatch on generic inspection level.

<span id="page-39-0"></span>**[CP\_SWS\_Fw\_60002] Security event context data definition: SEV\_FW\_PACKET\_**

*Description* A network packet was blocked due to the maximal number of open TCP connections was

40 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**BLOCKED\_DOIP\_MISMATCH** *Status:* DRAFT

*ID* 59

*Context Data Version* 1

FirewallRuleId uint16 CompleteDOIPHeader uint8 [4]

*ID* 60

*Context Data Version* 1

FirewallRuleId uint16

*Status:* DRAFT

*ID* 61

*Context Data Version* 1

FirewallRuleId uint16 CompleteTCPHeader uint8 [24]

**BLOCKED\_GENERIC\_MISMATCH** *Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

**BLOCKED\_TCP\_MAXCONNECTIONS**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

d

c

d

c

d

c

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_DOIP\_MISMATCH*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_GENERIC\_MISMATCH*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_MAXCONNECTIONS*

reached.

*Context Data Data Type Allowed Values*

*Context Data Data Type Allowed Values*

*Description* A network packet was blocked due to a rule mismatch in the DoIP protocol.

<span id="page-40-1"></span>**[CP\_SWS\_Fw\_60030] Security event context data definition: SEV\_FW\_PACKET\_**

<span id="page-40-2"></span>**[CP\_SWS\_Fw\_60031] Security event context data definition: SEV\_FW\_PACKET\_**

<span id="page-40-0"></span>**[CP\_SWS\_Fw\_60003] Security event context data definition: SEV\_FW\_PACKET\_**

41 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**BLOCKED\_TCP\_TIMEOUT** *Status:* DRAFT

*ID* 62

*Context Data Version* 1

FirewallRuleId uint16 CompleteTCPHeader uint8 [24]

d

c

d

c

d

c

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

**BLOCKED\_TCP\_STATETRANSITION**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Status:* DRAFT

*ID* 63

*Context Data Version* 1

**BLOCKED\_RATELIMIT**

*ID* 64

*Context Data Version* 1

FirewallRuleId uint16 MAC\_Address uint8 [6]

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

FirewallRuleId uint16

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_TIMEOUT*

*Description* A network packet was blocked due to TCP timeout.

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_STATETRANSITION*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_RATELIMIT*

*Context Data Data Type Allowed Values*

*Description* A network packet was blocked due to the rate limit was reached.

*Description* A network packet was blocked due to an invalid TCP state transition.

<span id="page-41-2"></span>**[CP\_SWS\_Fw\_60032] Security event context data definition: SEV\_FW\_PACKET\_**

With regards to the general pattern matching process, the Firewall can raise [SEv](#page-7-9)s in two cases: Either the network packet does not match any [FirewallRule](#page-70-0) and the default action is performed or the network packet matches a defined [FirewallRule](#page-70-0) and the respective action is performed. In this release, [SEv](#page-7-9)s are only raised in the first case, i.e. if no [FirewallRule](#page-70-0) matches. The second case will be added in a later release. In the no-match case, [SEv](#page-7-9)s make only sense when the firewall is configured

In this case, the Firewall has to identify on which network protocol the violation occurred to raise the corresponding [SEv](#page-7-9). To this end, the Firewall has to identify the rule that fits

dIf a network packet is blocked by the default action, the Firewall shall identify the network protocol that was not matching the [FirewallRule](#page-70-0)s. To this end, the Firewall shall iterate over all [FirewallRule](#page-70-0)s and identify the rules for which most of the protocol fields have matched the actual network packet data starting from the lowest ISO [OSI Layer](#page-6-6) and going the ISO [OSI Layer](#page-6-6)s upwards. The protocol of the first ISO [OSI Layer](#page-6-6), starting from the lowest ISO [OSI Layer](#page-6-6), which has a non match is the

42 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

network protocol that shall be considered not to match the [FirewallRule](#page-70-0)s.c

the no-matched network packet best by calculating the least distance as follows:

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_BY\_PERSTREAMFILTERING*

*Context Data Data Type Allowed Values*

to block unspecified network packets as default action.

*Description* A network packet was blocked due to per-stream filtering in the switch.

**BLOCKED\_BY\_PERSTREAMFILTERING**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Status:* DRAFT

*ID* 83

*Context Data Version* 1

<span id="page-41-0"></span>**7.6.2 Raising SEvs**

<span id="page-41-1"></span>**[CP\_SWS\_Fw\_60004]**

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

The following example illustrates the mechanism

BucketId uint8 CountValue uint32

d

c

**SOME/IP** *Service ID*

**Protocol** *Field*

**IP**  *IP addr*

SOME/IP layer and a [SEv](#page-7-9) shall be raised for this protocol.

<span id="page-42-2"></span>**[CP\_SWS\_Fw\_60033]**

<span id="page-42-0"></span>**[CP\_SWS\_Fw\_60005]**

<span id="page-42-1"></span>**[CP\_SWS\_Fw\_60006]**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

[PACKET\\_BLOCKED\\_IPV4\\_MISMATCH](#page-35-2) to the [IdsM](#page-7-1).c

**TCP** *Port*

Network Packet 1.2.3.4 1000 0xABCD FW Rule #1 1.2.3.4 1000 0x1234 FW Rule #2 1.2.3.4 1000 0x3456 FW Rule #3 1.2.3.4 2000 0x5678 FW Rule #4 5.6.7.8 3000 0x5678 FW Rule #5 5.6.7.8 3000 0xABCD

**Figure 7.5: SEV protocol matching process**

The incoming network packet matches none of the defined rules, so the default action applies here. The network packet matches the [FirewallNetworkLay](#page-81-1)[erIpv4FilterConfig](#page-81-1) and [FirewallTransportLayerFilterConfig](#page-97-1) for rule number 1 and 2, only [FirewallNetworkLayerIpv4FilterConfig](#page-81-1) for rule number 3 and only [FirewallSomeipProtocolFilterConfig](#page-105-0) for rule number 5. Rule 1 and 2 have the most succeeding matching ISO [OSI Layer](#page-6-6)s starting from the lowest network layer (in contrast to Rule 5, for example, that has a match on SOME/IP layer but no matches on lower layers.). The rule mismatch is hence occurring on the

dIf security event reporting has been enabled for the Firewall module ([FirwallEn](#page-60-1)[ableSecurityEventReporting](#page-60-1) = true) the respective security events shall be re-

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-70-0)s is Ethernet, the Firewall shall raise the [SEv](#page-7-9)

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-70-0)s is IPv4, the Firewall shall raise the [SEv](#page-7-9) [SEV\\_FW\\_-](#page-35-2)

43 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

ported to the IdsM via the interfaces defined in CP\_SWS\_BSWGeneral [\[4\]](#page-8-5).c

[SEV\\_FW\\_PACKET\\_BLOCKED\\_DATALINKLAYER\\_MISMATCH](#page-35-1) to the [IdsM](#page-7-1).c

<span id="page-43-0"></span>**[CP\_SWS\_Fw\_60007]**

<span id="page-43-1"></span>**[CP\_SWS\_Fw\_60008]**

<span id="page-43-2"></span>**[CP\_SWS\_Fw\_60009]**

<span id="page-43-3"></span>**[CP\_SWS\_Fw\_60010]**

<span id="page-43-4"></span>**[CP\_SWS\_Fw\_60011]**

<span id="page-43-5"></span>**[CP\_SWS\_Fw\_60012]**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

[PACKET\\_BLOCKED\\_IPV6\\_MISMATCH](#page-35-3) to the [IdsM](#page-7-1).c

[PACKET\\_BLOCKED\\_ICMP\\_MISMATCH](#page-35-4) to the [IdsM](#page-7-1).c

[PACKET\\_BLOCKED\\_TCP\\_MISMATCH](#page-35-5) to the [IdsM](#page-7-1).c

[PACKET\\_BLOCKED\\_UDP\\_MISMATCH](#page-35-6) to the [IdsM](#page-7-1).c

[SEV\\_FW\\_PACKET\\_BLOCKED\\_SOMEIP\\_MISMATCH](#page-35-7) to the [IdsM](#page-7-1).c

[SEV\\_FW\\_PACKET\\_BLOCKED\\_SOMEIPSD\\_MISMATCH](#page-35-8) to the [IdsM](#page-7-1).c

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-70-0)s is IPv6, the Firewall shall raise the [SEv](#page-7-9) [SEV\\_FW\\_-](#page-35-3)

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-70-0)s is ICMP, the Firewall shall raise the [SEv](#page-7-9) [SEV\\_FW\\_-](#page-35-4)

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-70-0)s is TCP, the Firewall shall raise the [SEv](#page-7-9) [SEV\\_FW\\_-](#page-35-5)

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-70-0)s is UDP, the Firewall shall raise the [SEv](#page-7-9) [SEV\\_FW\\_-](#page-35-6)

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-70-0)s is SOME/IP, the Firewall shall raise the [SEv](#page-7-9)

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-70-0)s is SOME/IP-SD, the Firewall shall raise the [SEv](#page-7-9)

44 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-44-0"></span>**[CP\_SWS\_Fw\_60013]**

<span id="page-44-1"></span>**[CP\_SWS\_Fw\_60014]**

<span id="page-44-2"></span>**[CP\_SWS\_Fw\_60015]**

<span id="page-44-3"></span>**[CP\_SWS\_Fw\_60016]**

<span id="page-44-4"></span>**[CP\_SWS\_Fw\_60017]**

*Status:* DRAFT

*Status:* DRAFT

[TCP\\_TIMEOUT](#page-35-13) to the [IdsM](#page-7-1).c

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

the [IdsM](#page-7-1).c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

[PACKET\\_BLOCKED\\_DDS\\_MISMATCH](#page-35-9) to the [IdsM](#page-7-1).c

[PACKET\\_BLOCKED\\_DOIP\\_MISMATCH](#page-35-10) to the [IdsM](#page-7-1).c

that have been blocked due to the stateful nature of TCP

[PACKET\\_BLOCKED\\_TCP\\_MAXCONNECTIONS](#page-35-12) to the [IdsM](#page-7-1).c

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-70-0)s is DDS, the Firewall shall raise the [SEv](#page-7-9) [SEV\\_FW\\_-](#page-35-9)

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-70-0)s is DoIP, the Firewall shall raise the [SEv](#page-7-9) [SEV\\_FW\\_-](#page-35-10)

dIf a network packet is blocked by the default action and no network protocol that was not matching the [FirewallRule](#page-70-0)s could be identified (e.g. because there was a mismatch in the payload using a [FirewallPayloadBytePatternFilterConfig](#page-136-0)), the Firewall shall raise the [SEv](#page-7-9) [SEV\\_FW\\_PACKET\\_BLOCKED\\_GENERIC\\_MISMATCH](#page-35-11) to

In addition to pattern mismatches, the Firewall shall also raise [SEv](#page-7-9)s for network packets

dIf a network packet is blocked due to the maximum number of connections reached (described in [\[CP\\_SWS\\_Fw\\_30013\]](#page-19-2)), the Firewall shall raise the [SEv](#page-7-9) [SEV\\_FW\\_-](#page-35-12)

dIf a network packet is blocked due to the TCP timeout filter described in [\[CP\\_SWS\\_Fw\\_30011\]](#page-18-3), the Firewall shall raise the [SEv](#page-7-9) [SEV\\_FW\\_PACKET\\_BLOCKED\\_-](#page-35-13)

45 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-45-1"></span>**[CP\_SWS\_Fw\_60018]**

<span id="page-45-2"></span>**[CP\_SWS\_Fw\_60019]**

[RATELIMIT](#page-35-15) to the [IdsM](#page-7-1).c

*Status:* DRAFT

<span id="page-45-0"></span>**7.7 Error Classification**

the respective subsections below.

BSW modules.

in Sec. [7.4.2](#page-26-0)

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

[TCP\\_STATETRANSITION](#page-35-14) to the [IdsM](#page-7-1).c

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

dIf a network packet is blocked due to the TCP state transition filter described in [\[CP\\_SWS\\_Fw\\_30014\]](#page-20-2), the Firewall shall raise the [SEv](#page-7-9) [SEV\\_FW\\_PACKET\\_BLOCKED\\_-](#page-35-14)

Finally, network packets can also be dropped due to the rate limiting feature described

dIf a network packet is blocked due to the rate limiting feature described in [\[CP\\_SWS\\_Fw\\_40105\]](#page-27-3), the Firewall shall raise the [SEv](#page-7-9) [SEV\\_FW\\_PACKET\\_BLOCKED\\_-](#page-35-15)

Note that the trigger condition for the [SEv](#page-7-9) [SEV\\_FW\\_PACKET\\_BLOCKED\\_BY\\_PER-](#page-35-16)[STREAMFILTERING](#page-35-16) is described in Chapter [7.5.2.2](#page-32-0) within [\[CP\\_SWS\\_Fw\\_50005\]](#page-33-1).

Section "Error Handling" of the document [\[4\]](#page-8-5) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

46 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

FW\_E\_PARAM\_UNINIT 0x00

FW\_E\_ALREADY\_INITIALIZED 0x01

FW\_E\_SWITCHRULEMGMT\_FAILED 0x02

<span id="page-46-0"></span>**7.7.1 Development Errors**

*Status:* DRAFT

API function called before Fw has been fully

The service Fw\_Init is called while the module is

The (de-)activation of switch core firewall rules has

d

initialized.

failed.

c

already initialized.

<span id="page-46-1"></span>**7.7.2 Runtime Errors**

There are no runtime errors.

<span id="page-46-2"></span>**7.7.3 Production Errors**

There are no production errors.

<span id="page-46-3"></span>**7.7.4 Extended Production Errors**

There are no extended production errors.

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-12-10)

<span id="page-46-4"></span>**[CP\_SWS\_Fw\_91000] Definiton of development errors in module Fw**

*Type of error Related error code Error value*

47 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-47-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

Eth Eth\_GeneralTypes.h Eth\_StreamStatisticCounterType IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

<span id="page-47-6"></span>**[CP\_SWS\_Fw\_91001] Definition of datatype Fw\_ConfigType**

<span id="page-47-4"></span>Implementation specific *Type* –

*Description* Configuration data structure of the Fw module **Tags:** atp.Status=draft

*Comment* –

48 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

ComStack\_Types.h PduLengthType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

<span id="page-47-5"></span>**[CP\_SWS\_Fw\_91012] Definition of imported datatypes of module Fw** d

<span id="page-47-1"></span>**8.1 Imported types**

<span id="page-47-2"></span>**8.2 Type definitions**

*Name* Fw\_ConfigType (draft)

*Kind* Structure

*Available via* Fw.h

<span id="page-47-3"></span>**8.2.1 ConfigType**

*Status:* DRAFT

Comtype

c

d

c

*Elements*

<span id="page-48-0"></span>**8.3 Function definitions**

*Service Name* Fw\_Init (draft) *Syntax* void Fw\_Init (

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fw.h

<span id="page-48-2"></span>**8.3.2 GetVersionInfo**

*Service ID [hex]* 0x01

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Fw\_GetVersionInfo (draft) *Syntax* void Fw\_GetVersionInfo (

)

*Status:* DRAFT

)

initialized.

**Tags:** atp.Status=draft

<span id="page-48-3"></span>**[CP\_SWS\_Fw\_91003] Definition of API function Fw\_Init**

[const Fw\\_ConfigType\\*](#page-47-4) configPtr

*Description* Service to initialize the module Fw. It initializes all variables and sets the module state to

<span id="page-48-4"></span>**[CP\_SWS\_Fw\_91004] Definition of API function Fw\_GetVersionInfo**

const Std\_VersionInfoType\* versionInfo

*Parameters (out)* versionInfo Pointer to where to store the version information. Parameter must not be NULL. 5

49 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

*Parameters (in)* configPtr Component configuration structure

<span id="page-48-1"></span>**8.3.1 Init**

d

c

d

*Status:* DRAFT

4

*Description* Returns version information, vendor ID and AUTOSAR module ID of the component.

<span id="page-49-2"></span>**[CP\_SWS\_Fw\_91007] Definition of API function Fw\_SetFirewallState**

uint16 FirewallState

*Parameters (in)* FirewallState State into which the firewall shall go

*Description* This function is invoked by the BswM to indicate ECU state changes.

50 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

This is a list of functions provided for other modules.

**Tags:** atp.Status=draft

*Return value* None

*Available via* Fw.h

<span id="page-49-0"></span>**8.3.3 SetFirewallState**

*Service ID [hex]* 0x4

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fw.h

<span id="page-49-1"></span>**8.4 Callback notifications**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Service Name* Fw\_SetFirewallState (draft) *Syntax* void Fw\_SetFirewallState (

)

c

d

c

<span id="page-50-0"></span>**8.4.1 RxIndication**

*Status:* DRAFT

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fw.h

<span id="page-50-1"></span>**8.4.2 StreamStatisticsIndication**

*Status:* DRAFT

*Service ID [hex]* 0x5

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-12-8)

*Service Name* Fw\_StreamStatisticsIndication (draft)

)

*Syntax* void Fw\_StreamStatisticsIndication ( uint8 SwitchIdx, uint8 NumberOfBuckets,

*Sync/Async* Synchronous

*Service Name* Fw\_RxIndication (draft) *Syntax* void Fw\_RxIndication (

)

d

c

**tion**

d

<span id="page-50-3"></span>**[CP\_SWS\_Fw\_91006] Definition of callback function Fw\_RxIndication**

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

<span id="page-50-2"></span>**[CP\_SWS\_Fw\_91008] Definition of callback function Fw\_StreamStatisticsIndica-**

const Eth\_StreamStatisticCounterType\* ListOfBucketsPtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver 5

51 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

**Tags:** atp.Status=draft

4 NumberOfBuckets Number of counting buckets in the switch ListOfBucketsPtr Pointer to the bucket counter values

*Description* The function is called by the lower layer once it has successfully retrieved the stream statistics (i.e. bucket counter values) from the EthSwt driver given with SwitchIdx

<span id="page-51-1"></span>**[CP\_SWS\_Fw\_91009] Definition of callback function Fw\_StreamStateIndication**

returned

inactive)

*Description* The function is called by the EthIf once it has successfully set the StreamHandleIdx in the

52 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver StreamHandleIdxPtr Pointer to the StreamHandleIdx for which the current status is

StreamActivityStatus Activity status of the StreamHandleIdx (True = active, False =

**Tags:** atp.Status=draft

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fw\_Cbk.h

<span id="page-51-0"></span>**8.4.3 StreamStateIndication**

*Status:* DRAFT

*Service ID [hex]* 0x6

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fw\_Cbk.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-12-8)

*Service Name* Fw\_StreamStateIndication (draft)

)

switch.

**Tags:** atp.Status=draft

*Syntax* void Fw\_StreamStateIndication (

uint8 SwitchIdx,

uint8 StreamHandleIdxPtr, boolean StreamActivityStatus

c

d

c

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-52-5"></span>**[CP\_SWS\_Fw\_91005] Definition of scheduled function Fw\_MainFunction**

*Description* This function is called periodically. It is used to perform asynchronous function calls (e.g. to the

Note: This section defines all interfaces, which are required to fulfill the core function-

<span id="page-52-4"></span>**[CP\_SWS\_Fw\_91011] Definition of mandatory interfaces required by module Fw**

LSduR\_FwRxIndication (draft) LSduR\_<module>.h Indication of a received PDU from a lower layer

53 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

communication interface module.

<span id="page-52-0"></span>**8.5 Scheduled functions**

*Service Name* Fw\_MainFunction (draft) *Syntax* void Fw\_MainFunction (

> void )

switch driver).

**Tags:** atp.Status=draft

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

<span id="page-52-1"></span>**8.5.1 MainFunction**

*Service ID [hex]* 0x02

*Available via* Fw.h

<span id="page-52-2"></span>**8.6 Expected interfaces**

<span id="page-52-3"></span>**8.6.1 Mandatory interfaces**

ality of the module.

*Status:* DRAFT

d

c

d

c

Ethernet switch of all configured streams.

control the activity status of a stream in the Ethernet

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

security events to the IdsM. **Tags:** atp.Status=obsolete

switch.

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-53-3"></span>**[CP\_SWS\_Fw\_91010] Definition of optional interfaces requested by module Fw**

EthIf\_GetStreamStatistics (draft) EthIf.h Requests the statistics (bucket counter values) of an

EthIf\_SetStreamState (draft) EthIf.h This function is called by the Firewall module to

IdsM\_SetSecurityEvent (obsolete) IdsM.h This API is the application interface to report

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

54 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

<span id="page-53-0"></span>**8.6.2 Optional interfaces**

<span id="page-53-1"></span>**8.6.3 Configurable interfaces**

<span id="page-53-2"></span>**8.7 Service Interfaces**

are not fixed because they are configurable.

No service interfaces are required by the Firewall

of the module.

d

c

<span id="page-54-0"></span>**9 Sequence diagrams**

<span id="page-54-1"></span>**9.1 Switch core filter rule extraction**

<span id="page-54-2"></span>**9.2 Switch core filter rule counter statistics**

<span id="page-54-3"></span>**9.3 Switch core filter rule management**

**Figure 9.1: Extraction of the switch filter rule from the modified network packet header**

**Figure 9.2: Polling mechanism to retrieve the switch core filter rule counter values**

**Figure 9.3: Management mechanism for switch core filter rules**

55 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-55-0"></span>**10 Configuration specification**

<span id="page-55-1"></span>**10.1 How to read this chapter**

Firewall.

SWS\_BSWGeneral.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-55-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-55-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

56 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

intend to leave Chapter [10.1](#page-55-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-150-0) specifies published information of the module Firewall.

<span id="page-55-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-13-0) and Chapter [8.](#page-47-0)

FirewallDevErrorDetect: EcucBooleanParamDef defaultValue = false

FirewallVersionInfoApi: EcucBooleanParamDef defaultValue = false

FirewallMainFunctionPeriod: EcucFloatParamDef

FirwallEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

FirewallSwitchRuleMgmtTimeout: EcucFloatParamDef

min = 0 max = INF defaultValue = 0.05

+parameter

+parameter

**Figure 10.1: General Firewall Configuration**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[FirewallConfig](#page-65-1) 1 This container contains the configuration parameters and sub

[FirewallGeneral](#page-57-0) 1 Contains the general configuration parameters of the module.

5

57 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-56-1"></span>containers of the Firewall module.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

+parameter

+parameter

+parameter

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-56-0"></span>**10.2.1 FirewallGeneral**

*Status:* DRAFT

**Included Containers**

**Module Name** Firewall

**Post-Build Variant Support** true

d

Firewall: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

FirewallSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**[ECUC\_Fw\_00001] Definition of EcucModuleDef Firewall**

**Description** Configuration of the Firewall module.

**Container Name Multiplicity Scope / Dependency**

+subContainer

4

[FirewallRule](#page-70-0) 1..\* Firewall Rule that defines the control information in individual packets.

**[ECUC\_Fw\_00002] Definition of EcucParamConfContainerDef FirewallGeneral**

[FirewallState](#page-66-0) 1..\* Collection of Firewall states in which the Firewall may be

[FirewallStateDependentRules](#page-67-1) 1..\* Firewall rules that are defined in a firewall state

**Description** Contains the general configuration parameters of the module. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[FirewallDevErrorDetect](#page-58-0) 1 [\[ECUC\\_Fw\\_00003\]](#page-58-1) [FirewallMainFunctionPeriod](#page-58-2) 1 [\[ECUC\\_Fw\\_00005\]](#page-58-3) [FirewallSwitchRuleMgmtTimeout](#page-59-0) 0..1 [\[ECUC\\_Fw\\_00142\]](#page-59-1) [FirewallVersionInfoApi](#page-59-2) 1 [\[ECUC\\_Fw\\_00004\]](#page-59-3) [FirwallEnableSecurityEventReporting](#page-60-1) 1 [\[ECUC\\_Fw\\_00116\]](#page-60-2)

[FirewallSecurityEventRefs](#page-141-0) 0..1 Container for the references to IdsMEvent elements representing

58 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

the security events that the Firwall module shall report to the Ids M in case the coresponding security related event occurs (and if FirewallEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended

by vendor-specific security events.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-57-0"></span>0..\* Polling of switch bucket counter statistics **Tags:** atp.Status=draft

activated (via the FirewallStateRef).

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

[FirewallSwitchBucketCounter](#page-137-1)

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** FirewallGeneral **Parent Container** [Firewall](#page-56-1)

[Statistics](#page-137-1)

c

d

<span id="page-58-1"></span>**[ECUC\_Fw\_00003] Definition of EcucBooleanParamDef FirewallDevErrorDetect**

<span id="page-58-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** Execution cycle of the respective Firewall\_MainFunction instance in seconds.

**Link time** –

**Post-build time** –

59 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-58-2"></span>**Tags:** atp.Status=draft

<span id="page-58-3"></span>**[ECUC\_Fw\_00005] Definition of EcucFloatParamDef FirewallMainFunctionPeriod**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Tags:** atp.Status=draft

*Status:* DRAFT

**Parameter Name** FirewallDevErrorDetect **Parent Container** [FirewallGeneral](#page-57-0)

**Type** EcucBooleanParamDef

**Parameter Name** FirewallMainFunctionPeriod

**Parent Container** [FirewallGeneral](#page-57-0)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.05 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

d

c

d

c

<span id="page-59-1"></span>**[ECUC\_Fw\_00142] Definition of EcucFloatParamDef FirewallSwitchRuleMgmt**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-59-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

60 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Description** Timeout to wait for a confirmation of a switch core configuration request.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-59-3"></span>**[ECUC\_Fw\_00004] Definition of EcucBooleanParamDef FirewallVersionInfoApi**

**Description** Pre-processor switch for enabling version info API support. **Tags:** atp.Status=draft

<span id="page-59-0"></span>**Tags:** atp.Status=draft

**Timeout**

d

c

d

c

*Status:* DRAFT

**Parameter Name** FirewallSwitchRuleMgmtTimeout

**Parent Container** [FirewallGeneral](#page-57-0)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FirewallVersionInfoApi **Parent Container** [FirewallGeneral](#page-57-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-60-2"></span>**[ECUC\_Fw\_00116] Definition of EcucBooleanParamDef FirwallEnableSecurity**

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

**Post-build time** –

FirewallLowerLayerPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FirewallUpperLayerPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.2: Firewall Configuration Pdu Routing**

61 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X All Variants

false: reporting is disabled. **Tags:** atp.Status=draft

**Parameter Name** FirwallEnableSecurityEventReporting

**Parent Container** [FirewallGeneral](#page-57-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-60-0"></span>**10.2.2 Firewall Pdu Routing**

Firewall: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallConfig: EcucParamConfContainerDef

+container

+subContainer

FirewallEthernetFrame: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

**EventReporting** *Status:* DRAFT

d

c

<span id="page-60-1"></span>AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination +destination

FirewallLowerLayerPduRef: EcucReferenceDef FirewallLowerLayerPduId: EcucIntegerParamDef

FirewallUpperLayerPduRef: EcucReferenceDef FirewallUpperLayerPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

+reference

+parameter

min = 0 max = 65535 withAuto = true symbolicNameValue = true

Frame. This PDU is usually linked to the EthIf via LSduR. It may accept any meta data item types for forwarding to the upper layer, but may consume meta data items of the types BROADCAST\_8 and FILTER\_RULE\_ID\_16.

Frame. This PDU is linked to the LSduR and its upper layer modules, e.g. the TcpIp. It may provide any meta data item types

<span id="page-61-2"></span>**[ECUC\_Firewall\_00146] Definition of EcucParamConfContainerDef FirewallEth-**

[FirewallLowerLayerPdu](#page-61-0) 1 Represents the lower layer PDU associated with an Ethernet

[FirewallUpperLayerPdu](#page-63-0) 1 Represents the upper layer PDU associated with an Ethernet

<span id="page-61-3"></span>**[ECUC\_Firewall\_00147] Definition of EcucParamConfContainerDef Firewall**

**Description** Represents the lower layer PDU associated with an EthernetFrame. This PDU is

BROADCAST\_8 and FILTER\_RULE\_ID\_16.

62 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

forwarded from the lower layer.

<span id="page-61-0"></span>usually linked to the EthIf via LSduR. It may accept any meta data item types for forwarding to the upper layer, but may consume meta data items of the types

**ernetFrame**

d

c

d

*Status:* DRAFT

**Container Name** FirewallEthernetFrame **Parent Container** [FirewallConfig](#page-65-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**LowerLayerPdu** *Status:* DRAFT

**Configuration Parameters**

**Container Name** FirewallLowerLayerPdu **Parent Container** [FirewallEthernetFrame](#page-61-1)

**Description** An ethernet frame to be filtered.

**Container Name Multiplicity Scope / Dependency**

<span id="page-61-1"></span>**Tags:** atp.Status=draft

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** FirewallLowerLayerPduRef **Parent Container** [FirewallLowerLayerPdu](#page-61-0) **Description** Reference to the global PDU.

**Type** Reference to Pdu

**Parameter Name** FirewallLowerLayerPduId **Parent Container** [FirewallLowerLayerPdu](#page-61-0)

**Description** PDU identifier used for RxIndication from LSduR.

withAuto = true

<span id="page-62-2"></span>**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

63 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Link time** X VARIANT-LINK-TIME

<span id="page-62-0"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-62-3"></span>**[ECUC\_Firewall\_00148] Definition of EcucReferenceDef FirewallLowerLayerPdu**

c

d

c

**Ref**

d

*Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Value** true

**PduId**

**Parameter Name Multiplicity ECUC ID**

[FirewallLowerLayerPduId](#page-62-0) 1 [\[ECUC\\_Firewall\\_00149\]](#page-62-1) [FirewallLowerLayerPduRef](#page-62-2) 1 [\[ECUC\\_Firewall\\_00148\]](#page-62-3)

<span id="page-62-1"></span>**[ECUC\_Firewall\_00149] Definition of EcucIntegerParamDef FirewallLowerLayer**

**Pre-compile time** X All Variants

4

<span id="page-63-3"></span>**[ECUC\_Firewall\_00150] Definition of EcucParamConfContainerDef FirewallUp-**

**Description** Represents the upper layer PDU associated with an EthernetFrame. This PDU is linked

<span id="page-63-2"></span>**[ECUC\_Firewall\_00152] Definition of EcucIntegerParamDef FirewallUpperLayer**

<span id="page-63-1"></span>**Pre-compile time** X All Variants

item types forwarded from the lower layer.

[FirewallUpperLayerPduId](#page-63-1) 1 [\[ECUC\\_Firewall\\_00152\]](#page-63-2) [FirewallUpperLayerPduRef](#page-64-1) 1 [\[ECUC\\_Firewall\\_00151\]](#page-64-2)

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Description** PDU identifier used for ReleaseRxBuffer from LSduR. **Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

64 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Scope / Dependency** scope: ECU

**Container Name** FirewallUpperLayerPdu **Parent Container** [FirewallEthernetFrame](#page-61-1)

**Parameter Name** FirewallUpperLayerPduId **Parent Container** [FirewallUpperLayerPdu](#page-63-0)

c

d

c

d

**PduId**

**perLayerPdu**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Post-build time** X VARIANT-POST-BUILD

<span id="page-63-0"></span>to the LSduR and its upper layer modules, e.g. the TcpIp. It may provide any meta data

4

<span id="page-64-2"></span>**[ECUC\_Firewall\_00151] Definition of EcucReferenceDef FirewallUpperLayerPdu**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

BswM

+choice

FirewallStateId: EcucIntegerParamDef

BswMAvailableActions: EcucChoiceContainerDef

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

withAuto = true

<span id="page-64-1"></span>**Tags:** atp.Status=draft

FirewallState: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+reference

+container +parameter

BswMSetFirewallState: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: Connection to the BswM**

65 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

BswMFirewallStateRef: EcucReferenceDef requiresSymbolicNameValue = true

**Scope / Dependency** scope: ECU

**Parameter Name** FirewallUpperLayerPduRef **Parent Container** [FirewallUpperLayerPdu](#page-63-0) **Description** Reference to the global PDU.

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

c

**Ref**

d

c

*Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-64-0"></span>**10.2.3 Connection to BswM**

Firewall: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

**Value Configuration Class**

**[ECUC\_Fw\_00141] Definition of EcucParamConfContainerDef FirewallConfig**

**Description** This container contains the configuration parameters and sub containers of the Firewall

<span id="page-65-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_Fw\_00107] Definition of EcucParamConfContainerDef FirewallState**

66 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**Included Containers**

*Status:* DRAFT

**Container Name** FirewallConfig **Parent Container** [Firewall](#page-56-1)

<span id="page-65-1"></span>module.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** FirewallInitialStateRef **Parent Container** [FirewallConfig](#page-65-1)

**Type** Reference to [FirewallState](#page-66-0)

**Multiplicity** 1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallEthernetFrame](#page-61-1) 1..\* An ethernet frame to be filtered.

[FirewallInitialStateRef](#page-65-0) 1 [\[ECUC\\_Fw\\_00106\]](#page-65-2)

<span id="page-65-2"></span>**[ECUC\_Fw\_00106] Definition of EcucReferenceDef FirewallInitialStateRef**

**Description** Reference to the Firewall State that is defined as the default state. **Tags:** atp.Status=draft

d

c

d

c

d

**Container Name** FirewallState **Parent Container** [Firewall](#page-56-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** FirewallStateId **Parent Container** [FirewallState](#page-66-0)

**Multiplicity** 1

**Default value** –

**Value Configuration Class**

**pendentRules** *Status:* DRAFT

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Description** Parameter that identifies the Firewall State.

<span id="page-66-1"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**[ECUC\_Fw\_00006] Definition of EcucParamConfContainerDef FirewallStateDe-**

67 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X All Variants

c

d

c

d

**Description** Collection of Firewall states in which the Firewall may be activated (via the Firewall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-66-0"></span>StateRef).

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallStateId](#page-66-1) 1 [\[ECUC\\_Fw\\_00108\]](#page-66-2)

<span id="page-66-2"></span>**[ECUC\_Fw\_00108] Definition of EcucIntegerParamDef FirewallStateId**

**Container Name** FirewallStateDependentRules

**Description** Firewall rules that are defined in a firewall state

<span id="page-67-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

<span id="page-67-0"></span>**Tags:** atp.Status=draft

ALLOW –

BLOCK –

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

68 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Container Name Multiplicity Scope / Dependency**

[FirewallDefaultAction](#page-67-0) 0..1 [\[ECUC\\_Fw\\_00007\]](#page-67-2) [FirewallStateRef](#page-68-0) 1..\* [\[ECUC\\_Fw\\_00109\]](#page-68-1)

[FirewallActionForMatchingRules](#page-72-0) 1..\* Firewall action that is performed if the referenced pattern

matches.

<span id="page-67-2"></span>**[ECUC\_Fw\_00007] Definition of EcucEnumerationParamDef FirewallDefaultAc-**

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [Firewall](#page-56-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

*Status:* DRAFT

**Parameter Name** FirewallDefaultAction **Parent Container** [FirewallStateDependentRules](#page-67-1) **Description** This attribute defines a defaultAction.

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

c

**tion**

**Range**

d

4

<span id="page-68-1"></span>**[ECUC\_Fw\_00109] Definition of EcucReferenceDef FirewallStateRef**

**Tags:** atp.Status=draft

**Description** Reference to firewall states in which the Firewall is active. If one of the referenced

**Scope / Dependency**

*Status:* DRAFT

**Parameter Name** FirewallStateRef

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [FirewallStateDependentRules](#page-67-1)

**Type** Reference to [FirewallState](#page-66-0)

c

d

c

**Post-build time** X VARIANT-POST-BUILD

<span id="page-68-0"></span>Firewall States is active then the firewall rule shall be considered active as well.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

69 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

+reference

ALLOW: EcucEnumerationLiteralDef

<span id="page-69-0"></span>**10.2.4 Filter Rules**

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

+container

+destination

+container

+container

+container

upperMultiplicity = \* FirewallDefaultAction:

+parameter

+parameter

FirewallMatchingEgressRule: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+parameter

+destination

BLOCK: EcucEnumerationLiteralDef

EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+literal +literal

+literal +literal

FirewallAction: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> FirewallBucketSize: EcucIntegerParamDef

> FirewallRefillAmount: EcucIntegerParamDef

> > FirewallStateId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

> min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

FirewallConfig: upperMultiplicity = 1

+reference

+parameter

+destination

**Figure 10.4: Firewall Filter Rules**

70 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

FirewallInitialStateRef: EcucReferenceDef lowerMultiplicity = 1 AUTOSAR CP R24-11

FirewallStateRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallDataLinkFilterConfig: EcucParamConfContainerDef

FirewallNetworkLayerFilterConfig: EcucParamConfContainerDef

FirewallTransportLayerFilterConfig: EcucParamConfContainerDef

FirewallSomeipSdFilterConfig: EcucParamConfContainerDef

FirewallPayloadBytePatternFilterConfig: EcucParamConfContainerDef

FirewallDoipFilterConfig: EcucParamConfContainerDef

FirewallSomeipProtocolFilterConfig: EcucParamConfContainerDef

FirewallDdsFilterConfig: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

71 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

**[ECUC\_Fw\_00011] Definition of EcucParamConfContainerDef FirewallRule**

**Description** Firewall Rule that defines the control information in individual packets.

<span id="page-70-0"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

**Container Name** FirewallRule **Parent Container** [Firewall](#page-56-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

d

**Figure 10.5: Firewall Filter Rule with respective subrules**

+subContainer

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

Firewall: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

**Included Parameters**

**Included Containers**

[FirewallPayloadBytePatternFilter](#page-136-0)

[Config](#page-136-0)

c

d

*Status:* DRAFT

**Parameter Name** FirewallBucketSize **Parent Container** [FirewallRule](#page-70-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Range** 0 .. 65535

**Parameter Name Multiplicity ECUC ID**

[FirewallDdsFilterConfig](#page-119-0) 0..1 Configuration of filter rules for Dds

[FirewallDoipFilterConfig](#page-127-0) 0..1 Configuration of filter rules for DoIP

**Container Name Multiplicity Scope / Dependency**

[FirewallBucketSize](#page-71-0) 0..1 [\[ECUC\\_Fw\\_00027\]](#page-71-1) [FirewallRefillAmount](#page-72-1) 0..1 [\[ECUC\\_Fw\\_00026\]](#page-72-2)

[FirewallDataLinkFilterConfig](#page-75-1) 0..1 Configuration of filter rules on the DataLink layer

[FirewallNetworkLayerFilterConfig](#page-81-0) 0..1 Configuration of filter rules on the Network layer

[FirewallSomeipProtocolFilterConfig](#page-105-0) 0..1 Configuration of SOME/IP Protocol firewall rules

[FirewallSomeipSdFilterConfig](#page-115-0) 0..1 Configuration of SOME/IP Service Discovery firewall rules

[FirewallTransportLayerFilterConfig](#page-97-1) 0..1 Configuration of filter rules on Transport Layer level.

<span id="page-71-1"></span>**[ECUC\_Fw\_00027] Definition of EcucIntegerParamDef FirewallBucketSize**

**Description** This attribute defines the capacity of the queue for rate limitation (leaky-bucket

<span id="page-71-0"></span>Algorithm).

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

72 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

0..1 Configuration of a generic firewall rule that defines the individual bytes of a message that shall match.

4

**Link time** – **Post-build time** –

<span id="page-72-2"></span>**[ECUC\_Fw\_00026] Definition of EcucIntegerParamDef FirewallRefillAmount**

**Description** This attribute defines the output rate that describes how many packets leave the queue

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_Fw\_00008] Definition of EcucParamConfContainerDef FirewallActionFor**

<span id="page-72-0"></span>5

73 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Description** Firewall action that is performed if the referenced pattern matches. **Tags:** atp.Status=draft

<span id="page-72-1"></span>per second (leaky-bucket Algorithm).

**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Parameter Name** FirewallRefillAmount **Parent Container** [FirewallRule](#page-70-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**MatchingRules** *Status:* DRAFT

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Container Name** FirewallActionForMatchingRules **Parent Container** [FirewallStateDependentRules](#page-67-1)

c

d

c

d

*Status:* DRAFT

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

74 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

4

**Parameter Name Multiplicity ECUC ID**

[FirewallAction](#page-73-0) 0..1 [\[ECUC\\_Fw\\_00009\]](#page-73-1) [FirewallMatchingEgressRule](#page-74-0) 0..\* [\[ECUC\\_Fw\\_00143\]](#page-74-1) [FirewallMatchingIngressRule](#page-74-2) 0..\* [\[ECUC\\_Fw\\_00010\]](#page-74-3)

<span id="page-73-1"></span>**[ECUC\_Fw\_00009] Definition of EcucEnumerationParamDef FirewallAction**

**Description** Action that is performed by the firewall if the matchingRule is fulfilled.

ALLOW –

BLOCK –

<span id="page-73-0"></span>**Tags:** atp.Status=draft

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** FirewallAction

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

**Parent Container** [FirewallActionForMatchingRules](#page-72-0)

**Type** EcucEnumerationParamDef

c

d

**Range**

<span id="page-74-1"></span>**[ECUC\_Fw\_00143] Definition of EcucReferenceDef FirewallMatchingEgressRule**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

75 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-74-3"></span>**[ECUC\_Fw\_00010] Definition of EcucReferenceDef FirewallMatchingIngressRule**

**Description** Firewall rule expression against which the ingress network traffic is matched.

<span id="page-74-2"></span>**Tags:** atp.Status=draft

**Description** Firewall rule expression against which the egress network traffic is matched.

<span id="page-74-0"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

*Status:* DRAFT

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

c

d

**Parameter Name** FirewallMatchingEgressRule **Parent Container** [FirewallActionForMatchingRules](#page-72-0)

**Type** Reference to [FirewallRule](#page-70-0)

**Parameter Name** FirewallMatchingIngressRule **Parent Container** [FirewallActionForMatchingRules](#page-72-0)

**Type** Reference to [FirewallRule](#page-70-0)

d

FirewallFilterMACAddressKey: EcucStringParamDef regularExpression = ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

FirewallFilterMACAddressMask: EcucStringParamDef regularExpression = ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

minLength = 17 maxLength = 17

+parameter

+parameter

+parameter +parameter

> minLength = 17 maxLength = 17

<span id="page-75-0"></span>**10.2.4.1 Data link layer configuration**

+subContainer

+subContainer

FirewallFilterMACSrcAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallFilterMACDestAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> FirewallFilterVlanId: EcucIntegerParamDef

FirewallFilterVlanPriority: EcucIntegerParamDef

**Figure 10.6: Data link layer configuration**

**[ECUC\_Fw\_00139] Definition of EcucParamConfContainerDef FirewallDataLink**

76 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

FirewallFilterEtherType: EcucIntegerParamDef

min = 0 max = 4094 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

**Container Name** FirewallDataLinkFilterConfig

**Description** Configuration of filter rules on the DataLink layer

<span id="page-75-1"></span>**Tags:** atp.Status=draft

**Parent Container** [FirewallRule](#page-70-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

+parameter

+parameter

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallDataLinkFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**FilterConfig**

d

*Status:* DRAFT

**Included Parameters**

**Included Containers**

*Status:* DRAFT

c

d

c

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** FirewallFilterEtherType **Parent Container** [FirewallDataLinkFilterConfig](#page-75-1) **Description** Definition of the filter Ether Type.

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

[FirewallFilterEtherType](#page-76-0) 0..1 [\[ECUC\\_Fw\\_00017\]](#page-76-1) [FirewallFilterVlanId](#page-77-0) 0..1 [\[ECUC\\_Fw\\_00016\]](#page-77-1) [FirewallFilterVlanPriority](#page-77-2) 0..1 [\[ECUC\\_Fw\\_00018\]](#page-77-3)

[FirewallFilterMACDestAddress](#page-78-0) 0..1 Configuration of one MAC destination filter.

[FirewallFilterMACSrcAddress](#page-79-0) 0..1 Configuration of one MAC source filter.

<span id="page-76-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-76-1"></span>**[ECUC\_Fw\_00017] Definition of EcucIntegerParamDef FirewallFilterEtherType**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

77 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-77-1"></span>**[ECUC\_Fw\_00016] Definition of EcucIntegerParamDef FirewallFilterVlanId**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-77-2"></span>**Tags:** atp.Status=draft

<span id="page-77-3"></span>**[ECUC\_Fw\_00018] Definition of EcucIntegerParamDef FirewallFilterVlanPriority**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

78 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-77-0"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

**Parameter Name** FirewallFilterVlanId

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 4094 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FirewallFilterVlanPriority **Parent Container** [FirewallDataLinkFilterConfig](#page-75-1) **Description** Definition of the filter VLAN Priority.

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [FirewallDataLinkFilterConfig](#page-75-1) **Description** Definition of the filter VLAN ID.

d

c

d

c

**[ECUC\_Fw\_00013] Definition of EcucParamConfContainerDef FirewallFilter**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-78-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

79 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**MACDestAddress** *Status:* DRAFT

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Length** 17-17

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Container Name** FirewallFilterMACDestAddress **Parent Container** [FirewallDataLinkFilterConfig](#page-75-1)

**Parameter Name** FirewallFilterMACAddressKey

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Type** EcucStringParamDef

**Description** Configuration of one MAC destination filter.

<span id="page-78-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parent Container** [FirewallFilterMACDestAddress,](#page-78-0) [FirewallFilterMACSrcAddress](#page-79-0) **Description** Specifies the 48-bit physical address (MAC address) key value. **Tags:** atp.Status=draft

[FirewallFilterMACAddressKey](#page-78-1) 1 [\[ECUC\\_Fw\\_00014\]](#page-78-2) [FirewallFilterMACAddressMask](#page-79-1) 1 [\[ECUC\\_Fw\\_00015\]](#page-79-2)

<span id="page-78-2"></span>**[ECUC\_Fw\_00014] Definition of EcucStringParamDef FirewallFilterMACAddress**

d

c

**Key**

d

c

<span id="page-79-2"></span>**[ECUC\_Fw\_00015] Definition of EcucStringParamDef FirewallFilterMACAddress**

<span id="page-79-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_Fw\_00012] Definition of EcucParamConfContainerDef FirewallFilterMAC-**

**Mask**

d

c

d

c

**SrcAddress**

*Status:* DRAFT

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Length** 17-17

**Post-Build Variant Value** true

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** FirewallFilterMACAddressMask

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Container Name** FirewallFilterMACSrcAddress **Parent Container** [FirewallDataLinkFilterConfig](#page-75-1)

**Description** Configuration of one MAC source filter.

<span id="page-79-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallFilterMACAddressKey](#page-80-2) 1 [\[ECUC\\_Fw\\_00014\]](#page-78-2) [FirewallFilterMACAddressMask](#page-80-1) 1 [\[ECUC\\_Fw\\_00015\]](#page-79-2)

80 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Type** EcucStringParamDef

**Parent Container** [FirewallFilterMACDestAddress,](#page-78-0) [FirewallFilterMACSrcAddress](#page-79-0) **Description** Specifies the 48-bit physical address (MAC address) mask value. **Tags:** atp.Status=draft

<span id="page-80-2"></span>For parameter table [\[ECUC\\_Fw\\_00014\]](#page-78-2) [FirewallFilterMACAddressKey,](#page-78-1) see definition

<span id="page-80-1"></span>For parameter table [\[ECUC\\_Fw\\_00015\]](#page-79-2) [FirewallFilterMACAddressMask,](#page-79-1) see definition

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> FirewallFilterIPSrcAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> FirewallFilterIPDestAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallDoNotFragment: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallInternetHeaderLength: EcucIntegerParamDef

EcucIntegerParamDef

FirewallFilterIPv4Ttl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallNetworkLayerIcmpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.7: IPv4 configuration**

81 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

min = 0 max = 65535 lowerMultiplicity = 0

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+parameter

+parameter

+parameter

+subContainer

+subContainer

below container [FirewallFilterMACDestAddress.](#page-78-0)

below container [FirewallFilterMACDestAddress.](#page-78-0)

+subContainer

<span id="page-80-0"></span>**10.2.4.2 IPv4 configuration**

FirewallNetworkLayerFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallNetworkLayerIpv4FilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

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

+parameter

+parameter

+parameter

+parameter

FirewallIpProtocolNumber: upperMultiplicity = 1

FirewallChecksumVerification: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**[ECUC\_Fw\_00030] Definition of EcucParamConfContainerDef FirewallNetwork**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

0..1 Configuration of filter rules for IPv6 on the Network layer

**Tags:** atp.Status=draft

**[ECUC\_Fw\_00140] Definition of EcucParamConfContainerDef FirewallNetwork**

82 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

0..1 Configuration of filter rules on the Network layer **Tags:** atp.Status=draft

<span id="page-81-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**LayerFilterConfig** *Status:* DRAFT

**Container Name** FirewallNetworkLayerFilterConfig

**Description** Configuration of filter rules on the Network layer

**Container Name Multiplicity Scope / Dependency**

**Container Name** FirewallNetworkLayerIpv4FilterConfig **Parent Container** [FirewallNetworkLayerFilterConfig](#page-81-0)

**Description** Configuration of filter rules for IPv6 on the Network layer **Tags:** atp.Status=draft

<span id="page-81-0"></span>**Tags:** atp.Status=draft

**Parent Container** [FirewallRule](#page-70-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

[FirewallNetworkLayerIpv4Filter](#page-81-1)

[FirewallNetworkLayerIpv6Filter](#page-91-0)

**LayerIpv4FilterConfig**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

*Status:* DRAFT

**Included Containers**

[Config](#page-81-1)

[Config](#page-91-0)

c

d

d

**Included Parameters**

**Included Containers**

c

d

**viceCodePoint** *Status:* DRAFT

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Range** 0 .. 65535

**Type** EcucIntegerParamDef

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

below container [FirewallNetworkLayerIcmpConfig.](#page-94-1)

**Parameter Name** FirewallDifferentiatedServiceCodePoint **Parent Container** [FirewallNetworkLayerIpv4FilterConfig](#page-81-1) **Description** Filter to match packets with a DSCP value.

<span id="page-82-1"></span>**Tags:** atp.Status=draft

[FirewallFilterIPDestAddress](#page-86-0) 0..1 Configuration of one IP destination filter.

[FirewallFilterIPSrcAddress](#page-87-0) 0..1 Configuration of one IP source filter.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

83 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

lifetime of data on the network).

[FirewallFilterIPv4Ttl](#page-88-1) 0..1 Filter to match packets with a ttl value (TimeToLive defines the

[FirewallNetworkLayerIcmpConfig](#page-94-1) 0..1 Configuration of filter rules for ICMP (Internet Control Message Protocol).

<span id="page-82-0"></span>For parameter table [\[ECUC\\_Fw\\_00025\]](#page-95-1) [FirewallChecksumVerification,](#page-95-0) see definition

<span id="page-82-2"></span>**[ECUC\_Fw\_00040] Definition of EcucIntegerParamDef FirewallDifferentiatedSer-**

[FirewallChecksumVerification](#page-82-0) 0..1 [\[ECUC\\_Fw\\_00025\]](#page-95-1) [FirewallDifferentiatedServiceCodePoint](#page-82-1) 0..1 [\[ECUC\\_Fw\\_00040\]](#page-82-2) [FirewallDoNotFragment](#page-83-0) 0..1 [\[ECUC\\_Fw\\_00041\]](#page-83-1) [FirewallExplicitCongestionNotification](#page-83-2) 0..1 [\[ECUC\\_Fw\\_00045\]](#page-83-3) [FirewallInternetHeaderLength](#page-84-0) 0..1 [\[ECUC\\_Fw\\_00042\]](#page-84-1) [FirewallIpProtocolNumber](#page-85-0) 0..1 [\[ECUC\\_Fw\\_00044\]](#page-85-1) [FirewallMoreFragments](#page-85-2) 0..1 [\[ECUC\\_Fw\\_00043\]](#page-85-3)

4

<span id="page-83-1"></span>**[ECUC\_Fw\_00041] Definition of EcucBooleanParamDef FirewallDoNotFragment**

**Description** Filter to match packets that have the doNotFragment bit in the Header set.

<span id="page-83-0"></span>**Tags:** atp.Status=draft

**Value Configuration Class**

*Status:* DRAFT

c

d

c

d

**Scope / Dependency** scope: local

**Parameter Name** FirewallDoNotFragment

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true

**Range** 0 .. 65535

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**tionNotification** *Status:* DRAFT

**Parent Container** [FirewallNetworkLayerIpv4FilterConfig](#page-81-1)

**Parameter Name** FirewallExplicitCongestionNotification **Parent Container** [FirewallNetworkLayerIpv4FilterConfig](#page-81-1)

**Description** Filter to match packets with a ECN code point.

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-83-3"></span>**[ECUC\_Fw\_00045] Definition of EcucIntegerParamDef FirewallExplicitConges-**

<span id="page-83-2"></span>5

84 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

4

<span id="page-84-1"></span>**[ECUC\_Fw\_00042] Definition of EcucIntegerParamDef FirewallInternetHeader**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-84-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

85 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** FirewallInternetHeaderLength **Parent Container** [FirewallNetworkLayerIpv4FilterConfig](#page-81-1)

**Type** EcucIntegerParamDef

**Description** Filter to match packets with a minimum ipv4 header length. **Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

**Length**

*Status:* DRAFT

<span id="page-85-1"></span>**[ECUC\_Fw\_00044] Definition of EcucIntegerParamDef FirewallIpProtocolNumber**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

86 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-85-3"></span>**[ECUC\_Fw\_00043] Definition of EcucBooleanParamDef FirewallMoreFragments**

**Description** Filter to match packets that have the moreFragments flag in the Header set.

<span id="page-85-2"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

**Parameter Name** FirewallIpProtocolNumber

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FirewallMoreFragments

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [FirewallNetworkLayerIpv4FilterConfig](#page-81-1)

**Parent Container** [FirewallNetworkLayerIpv4FilterConfig](#page-81-1)

**Description** Filter to match packets with a IP protocol number .

<span id="page-85-0"></span>**Tags:** atp.Status=draft

d

c

d

c

**[ECUC\_Fw\_00032] Definition of EcucParamConfContainerDef FirewallFilter**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

87 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Parent Container** [FirewallNetworkLayerIpv4FilterConfig,](#page-81-1) [FirewallNetworkLayerIpv6FilterConfig](#page-91-0)

<span id="page-86-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parent Container** [FirewallFilterIPDestAddress,](#page-86-0) [FirewallFilterIPSrcAddress](#page-87-0)

<span id="page-86-1"></span>**Tags:** atp.Status=draft

[FirewallFilterIPAddressKey](#page-86-1) 1 [\[ECUC\\_Fw\\_00033\]](#page-86-2) [FirewallFilterIPAddressMask](#page-87-1) 1 [\[ECUC\\_Fw\\_00034\]](#page-87-2)

<span id="page-86-2"></span>**[ECUC\_Fw\_00033] Definition of EcucStringParamDef FirewallFilterIPAddressKey**

**IPDestAddress** *Status:* DRAFT

**Container Name** FirewallFilterIPDestAddress

**Parameter Name** FirewallFilterIPAddressKey

**Description** IP address key pattern.

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Value Configuration Class**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Description** Configuration of one IP destination filter.

d

c

d

c

<span id="page-87-2"></span>**[ECUC\_Fw\_00034] Definition of EcucStringParamDef FirewallFilterIPAddress**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_Fw\_00031] Definition of EcucParamConfContainerDef FirewallFilterIPSrc**

**Parent Container** [FirewallNetworkLayerIpv4FilterConfig,](#page-81-1) [FirewallNetworkLayerIpv6FilterConfig](#page-91-0)

<span id="page-87-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallFilterIPAddressKey](#page-87-3) 1 [\[ECUC\\_Fw\\_00033\]](#page-86-2) [FirewallFilterIPAddressMask](#page-88-0) 1 [\[ECUC\\_Fw\\_00034\]](#page-87-2)

<span id="page-87-3"></span>For parameter table [\[ECUC\\_Fw\\_00033\]](#page-86-2) [FirewallFilterIPAddressKey,](#page-86-1) see definition be-

88 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Mask**

d

c

d

c

**Address**

*Status:* DRAFT

*Status:* DRAFT

**Parameter Name** FirewallFilterIPAddressMask

**Description** IP address mask pattern.

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Container Name** FirewallFilterIPSrcAddress

low container [FirewallFilterIPDestAddress.](#page-86-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Description** Configuration of one IP source filter.

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Value Configuration Class**

**Parent Container** [FirewallFilterIPDestAddress,](#page-86-0) [FirewallFilterIPSrcAddress](#page-87-0)

<span id="page-87-1"></span>**Tags:** atp.Status=draft

<span id="page-88-0"></span>For parameter table [\[ECUC\\_Fw\\_00034\]](#page-87-2) [FirewallFilterIPAddressMask,](#page-87-1) see definition

**[ECUC\_Fw\_00046] Definition of EcucParamConfContainerDef FirewallFilter**

**Description** Filter to match packets with a ttl value (TimeToLive defines the lifetime of data on the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

89 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

below container [FirewallFilterIPDestAddress.](#page-86-0)

**Container Name** FirewallFilterIPv4Ttl

**Parameter Name** FirewallIpv4TtlMax **Parent Container** [FirewallFilterIPv4Ttl](#page-88-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Description** Filter to match packets with a max ttl value.

<span id="page-88-2"></span>**Tags:** atp.Status=draft

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parent Container** [FirewallNetworkLayerIpv4FilterConfig](#page-81-1)

<span id="page-88-1"></span>network).

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallIpv4TtlMax](#page-88-2) 1 [\[ECUC\\_Fw\\_00047\]](#page-88-3) [FirewallIpv4TtlMin](#page-89-0) 1 [\[ECUC\\_Fw\\_00048\]](#page-89-1)

<span id="page-88-3"></span>**[ECUC\_Fw\_00047] Definition of EcucIntegerParamDef FirewallIpv4TtlMax**

**IPv4Ttl**

d

c

d

*Status:* DRAFT

4

<span id="page-89-1"></span>**[ECUC\_Fw\_00048] Definition of EcucIntegerParamDef FirewallIpv4TtlMin**

**Value Configuration Class**

*Status:* DRAFT

c

d

c

**Scope / Dependency** scope: local

**Parameter Name** FirewallIpv4TtlMin **Parent Container** [FirewallFilterIPv4Ttl](#page-88-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Description** Filter to match packets with a min ttl value.

<span id="page-89-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

90 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

+parameter

+parameter

+parameter

+parameter

<span id="page-90-0"></span>**10.2.4.3 IPv6 configuration**

FirewallNetworkLayerFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallNetworkLayerIpv6FilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**LayerIpv6FilterConfig**

*Status:* DRAFT

d

+subContainer

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> FirewallFilterIPSrcAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> FirewallFilterIPDestAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> > FirewallIpFlowLabel: EcucIntegerParamDef

FirewallIpHopLimit: EcucIntegerParamDef

FirewallITrafficClass: EcucIntegerParamDef

FirewallNetworkLayerIcmpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.8: IPv6 configuration**

**[ECUC\_Fw\_00049] Definition of EcucParamConfContainerDef FirewallNetwork**

91 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

min = 1 max = 1048575 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+subContainer

+subContainer

+parameter

+parameter

+parameter

+subContainer

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 FirewallIpNextHeader: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R24-11

FirewallFilterIPAddressKey: EcucStringParamDef

FirewallFilterIPAddressMask: EcucStringParamDef

**Container Name** FirewallNetworkLayerIpv6FilterConfig **Parent Container** [FirewallNetworkLayerFilterConfig](#page-81-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

*Status:* DRAFT

**Parameter Name** FirewallIpFlowLabel

**Type** EcucIntegerParamDef

**Range** 1 .. 1048575

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parent Container** [FirewallNetworkLayerIpv6FilterConfig](#page-91-0)

**Description** Filter to match packets with a defined flow label.

<span id="page-91-1"></span>**Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

92 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

c

d

**Description** Configuration of filter rules on the Network layer

<span id="page-91-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[FirewallIpFlowLabel](#page-91-1) 0..1 [\[ECUC\\_Fw\\_00051\]](#page-91-2) [FirewallIpHopLimit](#page-92-0) 0..1 [\[ECUC\\_Fw\\_00052\]](#page-92-1) [FirewallIpNextHeader](#page-92-2) 0..1 [\[ECUC\\_Fw\\_00055\]](#page-92-3) [FirewallITrafficClass](#page-93-0) 0..1 [\[ECUC\\_Fw\\_00056\]](#page-93-1)

[FirewallFilterIPDestAddress](#page-86-0) 0..1 Configuration of one IP destination filter.

[FirewallFilterIPSrcAddress](#page-87-0) 0..1 Configuration of one IP source filter.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Link time** X VARIANT-LINK-TIME

[FirewallNetworkLayerIcmpConfig](#page-94-1) 0..1 Configuration of filter rules for ICMP (Internet Control Message Protocol).

<span id="page-91-2"></span>**[ECUC\_Fw\_00051] Definition of EcucIntegerParamDef FirewallIpFlowLabel**

4

<span id="page-92-1"></span>**[ECUC\_Fw\_00052] Definition of EcucIntegerParamDef FirewallIpHopLimit**

**Value Configuration Class**

*Status:* DRAFT

c

d

c

d

**Scope / Dependency** scope: local

**Parameter Name** FirewallIpHopLimit

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FirewallIpNextHeader

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 255 **Default value** –

**Parent Container** [FirewallNetworkLayerIpv6FilterConfig](#page-91-0)

**Parent Container** [FirewallNetworkLayerIpv6FilterConfig](#page-91-0)

**Description** Filter to match packets with a minimum hop limit.

<span id="page-92-0"></span>**Tags:** atp.Status=draft

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-92-3"></span>**[ECUC\_Fw\_00055] Definition of EcucIntegerParamDef FirewallIpNextHeader**

<span id="page-92-2"></span>5

93 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Description** Filter to match packets with a defined type of an extension header. **Tags:** atp.Status=draft

4

<span id="page-93-1"></span>**[ECUC\_Fw\_00056] Definition of EcucIntegerParamDef FirewallITrafficClass**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-93-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

94 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FirewallITrafficClass

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FirewallNetworkLayerIpv6FilterConfig](#page-91-0)

**Description** Filter to match packets with a defined traffic class or priority. **Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

c

d

c

FirewallChecksumVerification: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> FirewallIcmpType: EcucIntegerParamDef

> FirewallIcmpCode: EcucIntegerParamDef

min = 0 max = 65535

+parameter

+parameter

**Figure 10.9: ICMP configuration**

**[ECUC\_Fw\_00130] Definition of EcucParamConfContainerDef FirewallNetwork**

**Parent Container** [FirewallNetworkLayerIpv4FilterConfig,](#page-81-1) [FirewallNetworkLayerIpv6FilterConfig](#page-91-0) **Description** Configuration of filter rules for ICMP (Internet Control Message Protocol).

<span id="page-94-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallChecksumVerification](#page-95-0) 0..1 [\[ECUC\\_Fw\\_00025\]](#page-95-1) [FirewallIcmpCode](#page-95-2) 1 [\[ECUC\\_Fw\\_00132\]](#page-95-3) [FirewallIcmpType](#page-96-0) 1 [\[ECUC\\_Fw\\_00131\]](#page-96-1)

95 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

+parameter

min = 0 max = 65535

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-94-0"></span>**10.2.4.4 ICMP configuration**

**LayerIcmpConfig** *Status:* DRAFT

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

FirewallNetworkLayerIcmpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Container Name** FirewallNetworkLayerIcmpConfig

<span id="page-95-1"></span>**[ECUC\_Fw\_00025] Definition of EcucBooleanParamDef FirewallChecksumVerifi-**

**Parent Container** [FirewallNetworkLayerIcmpConfig,](#page-94-1) [FirewallNetworkLayerIpv4FilterConfig,](#page-81-1) [Firewall](#page-98-0)

<span id="page-95-3"></span>**[ECUC\_Fw\_00132] Definition of EcucIntegerParamDef FirewallIcmpCode**

**Description** Defines whether checksum verification is performed or not. **Tags:** atp.Status=draft

<span id="page-95-0"></span>[TransportLayerTcpFilterConfig,](#page-98-0) [FirewallTransportLayerUdpFilterConfig](#page-103-1)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

96 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**cation**

d

c

d

c

*Status:* DRAFT

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FirewallIcmpCode

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [FirewallNetworkLayerIcmpConfig](#page-94-1)

**Description** Filter to match packets with the Icmp code.

<span id="page-95-2"></span>**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Parameter Name** FirewallChecksumVerification

**Type** EcucBooleanParamDef

<span id="page-96-1"></span>**[ECUC\_Fw\_00131] Definition of EcucIntegerParamDef FirewallIcmpType**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

97 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

*Status:* DRAFT

**Parameter Name** FirewallIcmpType

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [FirewallNetworkLayerIcmpConfig](#page-94-1)

**Description** Filter to match packets with the Icmp type.

<span id="page-96-0"></span>**Tags:** atp.Status=draft

d

c

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallFilterSrcPort: EcucParamConfContainerDef

FirewallFilterDestPort: EcucParamConfContainerDef

FirewallChecksumVerification: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+parameter

+parameter

+parameter

+parameter

**Container Name** FirewallTransportLayerFilterConfig

**Description** Configuration of filter rules on Transport Layer level.

**Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-97-1"></span>5

98 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Link time** X VARIANT-LINK-TIME

**Parent Container** [FirewallRule](#page-70-0)

**Post-Build Variant Multiplicity** true

lowerMultiplicity = 0 upperMultiplicity = 1

FirewallNumberOfParallelTcpSessions: EcucIntegerParamDef

> FirewallTimeoutCheck: EcucIntegerParamDef

FirewallStateManagementBasedOnTcpFlags: EcucBooleanParamDef

**Figure 10.10: TCP configuration**

**[ECUC\_Fw\_00138] Definition of EcucParamConfContainerDef FirewallTransport**

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-97-0"></span>**10.2.4.5 TCP configuration**

FirewallTransportLayerFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallTransportLayerTcpFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**LayerFilterConfig** *Status:* DRAFT

d

AUTOSAR CP R24-11

FirewallFilterPortLowerValue: EcucIntegerParamDef

FirewallFilterPortUpperValue: EcucIntegerParamDef

min = 0 max = 65535

+parameter

+parameter

+parameter

+parameter

min = 0 max = 65535

4

**[ECUC\_Fw\_00019] Definition of EcucParamConfContainerDef FirewallTransport**

**Container Name Multiplicity Scope / Dependency**

**Container Name** FirewallTransportLayerTcpFilterConfig **Parent Container** [FirewallTransportLayerFilterConfig](#page-97-1)

**Description** Configuration of filter rules for TCP on Transport Layer level. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallFilterDestPort](#page-100-0) 0..1 Configuration of a destination port filter.

[FirewallFilterSrcPort](#page-102-0) 0..1 Configuration of a source port filter.

**Container Name Multiplicity Scope / Dependency**

[FirewallChecksumVerification](#page-99-0) 0..1 [\[ECUC\\_Fw\\_00025\]](#page-95-1) [FirewallNumberOfParallelTcpSessions](#page-99-1) 0..1 [\[ECUC\\_Fw\\_00035\]](#page-99-3) [FirewallStateManagementBasedOnTcpFlags](#page-99-2) 0..1 [\[ECUC\\_Fw\\_00037\]](#page-99-4) [FirewallTimeoutCheck](#page-100-1) 0..1 [\[ECUC\\_Fw\\_00036\]](#page-100-2)

**Configuration Parameters**

**No Included Parameters**

[FirewallTransportLayerTcpFilter](#page-98-0)

[FirewallTransportLayerUdpFilter](#page-103-1)

**LayerTcpFilterConfig**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

*Status:* DRAFT

**Included Containers**

[Config](#page-98-0)

[Config](#page-103-1)

c

d

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

<span id="page-98-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

99 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

0..1 Configuration of filter rules for TCP on Transport Layer level.

0..1 Configuration of filter rules for UDP on Transport Layer level.

<span id="page-99-0"></span>For parameter table [\[ECUC\\_Fw\\_00025\]](#page-95-1) [FirewallChecksumVerification,](#page-95-0) see definition

<span id="page-99-3"></span>**[ECUC\_Fw\_00035] Definition of EcucIntegerParamDef FirewallNumberOfParallel**

**Description** This parameter defines the maximal number of TCP Sessions that are allowed to be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

<span id="page-99-4"></span>**[ECUC\_Fw\_00037] Definition of EcucBooleanParamDef FirewallStateManage-**

**Description** This attribute defines whether the StateManagement is based on TCP flags or not.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

100 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

below container [FirewallNetworkLayerIcmpConfig.](#page-94-1)

**Parameter Name** FirewallNumberOfParallelTcpSessions **Parent Container** [FirewallTransportLayerTcpFilterConfig](#page-98-0)

<span id="page-99-1"></span>established.

**Parameter Name** FirewallStateManagementBasedOnTcpFlags **Parent Container** [FirewallTransportLayerTcpFilterConfig](#page-98-0)

<span id="page-99-2"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**TcpSessions**

d

c

d

*Status:* DRAFT

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**mentBasedOnTcpFlags**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Type** EcucBooleanParamDef

*Status:* DRAFT

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

4

<span id="page-100-2"></span>**[ECUC\_Fw\_00036] Definition of EcucIntegerParamDef FirewallTimeoutCheck**

**Value Configuration Class**

*Status:* DRAFT

c

d

c

**Port**

d

*Status:* DRAFT

**Scope / Dependency** scope: local

**Parameter Name** FirewallTimeoutCheck

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Container Name** FirewallFilterDestPort

**Post-Build Variant Multiplicity** true

**Description** Configuration of a destination port filter.

**Parent Container** [FirewallTransportLayerTcpFilterConfig](#page-98-0)

**Description** This parameter defines the TCP Session timeout in seconds **Tags:** atp.Status=draft

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-100-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**[ECUC\_Fw\_00022] Definition of EcucParamConfContainerDef FirewallFilterDest**

**Parent Container** [FirewallTransportLayerTcpFilterConfig,](#page-98-0) [FirewallTransportLayerUdpFilterConfig](#page-103-1)

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

101 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-100-0"></span>**Tags:** atp.Status=draft

4

<span id="page-101-1"></span>**[ECUC\_Fw\_00028] Definition of EcucIntegerParamDef FirewallFilterPortLower**

**Parameter Name Multiplicity ECUC ID**

[FirewallFilterPortLowerValue](#page-101-0) 1 [\[ECUC\\_Fw\\_00028\]](#page-101-1) [FirewallFilterPortUpperValue](#page-101-2) 1 [\[ECUC\\_Fw\\_00029\]](#page-101-3)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** FirewallFilterPortUpperValue

**Parent Container** [FirewallFilterDestPort,](#page-100-0) [FirewallFilterSrcPort](#page-102-0) **Description** Definition of the filter port upper value.

**Tags:** atp.Status=draft

**Parameter Name** FirewallFilterPortLowerValue

**Type** EcucIntegerParamDef

**Parent Container** [FirewallFilterDestPort,](#page-100-0) [FirewallFilterSrcPort](#page-102-0) **Description** Definition of the filter port lower value.

<span id="page-101-0"></span>**Tags:** atp.Status=draft

c

d

c

d

**Value**

*Status:* DRAFT

**Multiplicity** 1

**Value**

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-101-3"></span>**[ECUC\_Fw\_00029] Definition of EcucIntegerParamDef FirewallFilterPortUpper**

<span id="page-101-2"></span>5

102 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

4

**[ECUC\_Fw\_00020] Definition of EcucParamConfContainerDef FirewallFilterSrc**

**Parent Container** [FirewallTransportLayerTcpFilterConfig,](#page-98-0) [FirewallTransportLayerUdpFilterConfig](#page-103-1)

<span id="page-102-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallFilterPortLowerValue](#page-102-1) 1 [\[ECUC\\_Fw\\_00028\]](#page-101-1) [FirewallFilterPortUpperValue](#page-102-2) 1 [\[ECUC\\_Fw\\_00029\]](#page-101-3)

<span id="page-102-1"></span>For parameter table [\[ECUC\\_Fw\\_00028\]](#page-101-1) [FirewallFilterPortLowerValue,](#page-101-0) see definition

<span id="page-102-2"></span>For parameter table [\[ECUC\\_Fw\\_00029\]](#page-101-3) [FirewallFilterPortUpperValue,](#page-101-2) see definition

103 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Container Name** FirewallFilterSrcPort

below container [FirewallFilterDestPort.](#page-100-0)

below container [FirewallFilterDestPort.](#page-100-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Description** Configuration of a source port filter.

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

**Port**

d

c

*Status:* DRAFT

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallFilterSrcPort: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallFilterDestPort: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

**Container Name** FirewallTransportLayerUdpFilterConfig **Parent Container** [FirewallTransportLayerFilterConfig](#page-97-1)

**Description** Configuration of filter rules for UDP on Transport Layer level. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallFilterDestPort](#page-100-0) 0..1 Configuration of a destination port filter.

[FirewallFilterSrcPort](#page-102-0) 0..1 Configuration of a source port filter.

**Container Name Multiplicity Scope / Dependency**

[FirewallChecksumVerification](#page-104-1) 0..1 [\[ECUC\\_Fw\\_00025\]](#page-95-1)

+subContainer

+subContainer

FirewallChecksumVerification: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.11: UDP configuration**

**[ECUC\_Fw\_00038] Definition of EcucParamConfContainerDef FirewallTransport**

<span id="page-103-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

104 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-103-0"></span>**10.2.4.6 UDP configuration**

FirewallTransportLayerFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallTransportLayerUdpFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**LayerUdpFilterConfig**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

*Status:* DRAFT

d

AUTOSAR CP R24-11

FirewallFilterPortLowerValue: EcucIntegerParamDef

FirewallFilterPortUpperValue: EcucIntegerParamDef

min = 0 max = 65535

> min = 0 max = 65535

+parameter

+parameter

+parameter +parameter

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

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 10.12: SOME/IP configuration**

105 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-104-1"></span>For parameter table [\[ECUC\\_Fw\\_00025\]](#page-95-1) [FirewallChecksumVerification,](#page-95-0) see definition

below container [FirewallNetworkLayerIcmpConfig.](#page-94-1)

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallSomeipProtocolFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-104-0"></span>**10.2.4.7 SOME/IP configuration**

c

**[ECUC\_Fw\_00068] Definition of EcucParamConfContainerDef FirewallSomeip**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**ProtocolFilterConfig**

**Container Name** FirewallSomeipProtocolFilterConfig

**Description** Configuration of SOME/IP Protocol firewall rules

<span id="page-105-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallSomeipClientId](#page-105-1) 0..1 [\[ECUC\\_Fw\\_00070\]](#page-105-2) [FirewallSomeipLengthVerification](#page-106-0) 0..1 [\[ECUC\\_Fw\\_00075\]](#page-106-1) [FirewallSomeipMajorVersion](#page-106-2) 0..1 [\[ECUC\\_Fw\\_00069\]](#page-106-3) [FirewallSomeipMessageType](#page-107-0) 0..1 [\[ECUC\\_Fw\\_00072\]](#page-107-1) [FirewallSomeipMethodId](#page-108-0) 0..1 [\[ECUC\\_Fw\\_00071\]](#page-108-1) [FirewallSomeipProtocolVersion](#page-108-2) 0..1 [\[ECUC\\_Fw\\_00074\]](#page-108-3) [FirewallSomeipReturnCode](#page-109-0) 0..1 [\[ECUC\\_Fw\\_00073\]](#page-109-1) [FirewallSomeipServiceInterfaceId](#page-109-2) 0..1 [\[ECUC\\_Fw\\_00065\]](#page-109-3)

<span id="page-105-2"></span>**[ECUC\_Fw\_00070] Definition of EcucIntegerParamDef FirewallSomeipClientId**

**Description** Filter for SOME/IP messages in which the clientId in the SOME/IP header matches.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

106 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-105-1"></span>**Tags:** atp.Status=draft

**Parent Container** [FirewallRule](#page-70-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** FirewallSomeipClientId

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Range** 0 .. 65535

**Parent Container** [FirewallSomeipProtocolFilterConfig](#page-105-0)

c

d

*Status:* DRAFT

d

4

<span id="page-106-1"></span>**[ECUC\_Fw\_00075] Definition of EcucBooleanParamDef FirewallSomeipLength**

**Value Configuration Class**

c

d

c

**sion**

d

*Status:* DRAFT

**Verification**

*Status:* DRAFT

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Parameter Name** FirewallSomeipMajorVersion **Parent Container** [FirewallSomeipProtocolFilterConfig](#page-105-0)

matches.

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** FirewallSomeipLengthVerification **Parent Container** [FirewallSomeipProtocolFilterConfig](#page-105-0)

**Type** EcucBooleanParamDef

**Description** Defines whether length verification is performed or not. **Tags:** atp.Status=draft

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-106-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-106-3"></span>**[ECUC\_Fw\_00069] Definition of EcucIntegerParamDef FirewallSomeipMajorVer-**

**Description** Filter for SOME/IP messages in which the majorVersion in the SOME/IP header

<span id="page-106-2"></span>5

107 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

4

<span id="page-107-1"></span>**[ECUC\_Fw\_00072] Definition of EcucIntegerParamDef FirewallSomeipMessage**

**Description** Filter for SOME/IP messages in which the message type in the SOME/IP header

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

108 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Type** EcucIntegerParamDef

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FirewallSomeipMessageType **Parent Container** [FirewallSomeipProtocolFilterConfig](#page-105-0)

**Type** EcucIntegerParamDef

<span id="page-107-0"></span>matches.

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

**Type**

*Status:* DRAFT

<span id="page-108-1"></span>**[ECUC\_Fw\_00071] Definition of EcucIntegerParamDef FirewallSomeipMethodId**

**Description** Filter for SOME/IP messages in which the methodId in the SOME/IP header matches.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

109 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-108-3"></span>**[ECUC\_Fw\_00074] Definition of EcucIntegerParamDef FirewallSomeipProtocol**

**Description** Filter for SOME/IP messages in which the protocol version in the SOME/IP header

<span id="page-108-0"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

**Parameter Name** FirewallSomeipMethodId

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

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parameter Name** FirewallSomeipProtocolVersion **Parent Container** [FirewallSomeipProtocolFilterConfig](#page-105-0)

**Type** EcucIntegerParamDef

<span id="page-108-2"></span>matches.

**Tags:** atp.Status=draft

**Parent Container** [FirewallSomeipProtocolFilterConfig](#page-105-0)

d

c

d

**Version**

*Status:* DRAFT

4

<span id="page-109-1"></span>**[ECUC\_Fw\_00073] Definition of EcucIntegerParamDef FirewallSomeipReturn**

**Description** Filter for SOME/IP messages in which the return code in the SOME/IP header matches.

<span id="page-109-3"></span>**[ECUC\_Fw\_00065] Definition of EcucIntegerParamDef FirewallSomeipServiceIn-**

**Description** Filter for SOME/IP messages in which the serviceInterfaceId in the SOME/IP header

5

110 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Parent Container** [FirewallSomeipProtocolFilterConfig,](#page-105-0) [FirewallSomeipSdFilterConfig](#page-115-0)

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-109-0"></span>**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Parameter Name** FirewallSomeipReturnCode **Parent Container** [FirewallSomeipProtocolFilterConfig](#page-105-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true

**Range** 0 .. 65535

**Type** EcucIntegerParamDef

**Parameter Name** FirewallSomeipServiceInterfaceId

<span id="page-109-2"></span>matches.

c

d

c

d

**terfaceId**

*Status:* DRAFT

**Code**

*Status:* DRAFT

4

**[ECUC\_Fw\_00058] Definition of EcucParamConfContainerDef FirewallSomeip**

**Description** Filter for SOME/IP SD messages in which the MajorVersion in the SOME/IP header is

111 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-110-0"></span>in the configured max and min value.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallMajorVersionMaxValue](#page-111-1) 0..1 [\[ECUC\\_Fw\\_00060\]](#page-111-2) [FirewallMajorVersionMinValue](#page-111-0) 0..1 [\[ECUC\\_Fw\\_00061\]](#page-111-3)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Container Name** FirewallSomeipMajorVersion **Parent Container** [FirewallSomeipSdFilterConfig](#page-115-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**MajorVersion**

*Status:* DRAFT

c

d

c

<span id="page-111-2"></span>**[ECUC\_Fw\_00060] Definition of EcucIntegerParamDef FirewallMajorVersionMax**

**Description** Filter for SOME/IP SD messages in which the MajorVersion in the SOME/IP header is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-111-3"></span>**[ECUC\_Fw\_00061] Definition of EcucIntegerParamDef FirewallMajorVersionMin**

**Description** Filter for SOME/IP SD messages in which the MajorVersion in the SOME/IP header is

<span id="page-111-0"></span>greater or equal than this value.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

112 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

<span id="page-111-1"></span>smaller or equal than this value.

**Tags:** atp.Status=draft

**Value**

d

c

d

**Value**

*Status:* DRAFT

*Status:* DRAFT

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parameter Name** FirewallMajorVersionMinValue **Parent Container** [FirewallSomeipMajorVersion](#page-110-0)

**Type** EcucIntegerParamDef

**Parameter Name** FirewallMajorVersionMaxValue **Parent Container** [FirewallSomeipMajorVersion](#page-110-0)

**Type** EcucIntegerParamDef

4

**[ECUC\_Fw\_00062] Definition of EcucParamConfContainerDef FirewallSomeipMi-**

**Description** Filter for SOME/IP SD messages in which the MinorVersion in the SOME/IP header is

<span id="page-112-2"></span>**[ECUC\_Fw\_00063] Definition of EcucIntegerParamDef FirewallMinorVersionMax**

**Description** Filter for SOME/IP SD messages in which the MinorVersion in the SOME/IP header is

<span id="page-112-1"></span>5

113 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

smaller or equal than than this value.

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-112-0"></span>in the configured max and min value.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallMinorVersionMaxValue](#page-112-1) 0..1 [\[ECUC\\_Fw\\_00063\]](#page-112-2) [FirewallMinorVersionMinValue](#page-113-0) 0..1 [\[ECUC\\_Fw\\_00064\]](#page-113-1)

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Multiplicity** 0..1

**Container Name** FirewallSomeipMinorVersion **Parent Container** [FirewallSomeipSdFilterConfig](#page-115-0)

**Parameter Name** FirewallMinorVersionMaxValue **Parent Container** [FirewallSomeipMinorVersion](#page-112-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967294

c

d

c

d

**Value**

**norVersion**

*Status:* DRAFT

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

4

<span id="page-113-1"></span>**[ECUC\_Fw\_00064] Definition of EcucIntegerParamDef FirewallMinorVersionMin**

**Description** Filter for SOME/IP SD messages in which the MinorVersion in the SOME/IP header is

<span id="page-113-0"></span>greater or equal than this value.

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

114 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** FirewallMinorVersionMinValue **Parent Container** [FirewallSomeipMinorVersion](#page-112-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967294

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

**Value**

*Status:* DRAFT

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

<span id="page-114-0"></span>**10.2.4.8 SOME/IP-SD configuration**

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallSomeipSdFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**FilterConfig**

d

*Status:* DRAFT

FirewallSomeipMajorVersion: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

FirewallSomeipMinorVersion: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallSomeipServiceInstanceId: EcucIntegerParamDef

FirewallSomeipServiceInterfaceId: EcucIntegerParamDef

FirewallSomeipEventGroupId: EcucIntegerParamDef

FirewallSomeipEntryType: EcucIntegerParamDef

**Figure 10.13: SOME/IP-SD configuration**

**[ECUC\_Fw\_00057] Definition of EcucParamConfContainerDef FirewallSomeipSd**

115 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

the SOME/IP header is in the configured max and min value.

the SOME/IP header is in the configured max and min value.

<span id="page-115-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Container Name** FirewallSomeipSdFilterConfig

**Description** Configuration of SOME/IP Service Discovery firewall rules **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** FirewallSomeipEntryType **Parent Container** [FirewallSomeipSdFilterConfig](#page-115-0)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

<span id="page-115-1"></span>matches.

**Tags:** atp.Status=draft

[FirewallSomeipEntryType](#page-115-1) 0..1 [\[ECUC\\_Fw\\_00067\]](#page-115-2) [FirewallSomeipEventGroupId](#page-116-0) 0..1 [\[ECUC\\_Fw\\_00066\]](#page-116-1) [FirewallSomeipServiceInstanceId](#page-116-2) 0..1 [\[ECUC\\_Fw\\_00059\]](#page-116-3) [FirewallSomeipServiceInterfaceId](#page-117-0) 0..1 [\[ECUC\\_Fw\\_00065\]](#page-109-3)

[FirewallSomeipMajorVersion](#page-110-0) 0..1 Filter for SOME/IP SD messages in which the MajorVersion in

[FirewallSomeipMinorVersion](#page-112-0) 0..1 Filter for SOME/IP SD messages in which the MinorVersion in

<span id="page-115-2"></span>**[ECUC\_Fw\_00067] Definition of EcucIntegerParamDef FirewallSomeipEntryType**

**Description** Filter for SOME/IP SD messages in which the entryType in the SOME/IP header

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

116 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Parent Container** [FirewallRule](#page-70-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

*Status:* DRAFT

c

d

4

<span id="page-116-1"></span>**[ECUC\_Fw\_00066] Definition of EcucIntegerParamDef FirewallSomeipEvent**

**Description** Filter for SOME/IP SD messages in which the eventGroupId in the SOME/IP header

**Value Configuration Class**

c

d

c

d

**stanceId**

*Status:* DRAFT

**GroupId**

*Status:* DRAFT

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Parameter Name** FirewallSomeipServiceInstanceId **Parent Container** [FirewallSomeipSdFilterConfig](#page-115-0)

> header matches. **Tags:** atp.Status=draft

**Parameter Name** FirewallSomeipEventGroupId **Parent Container** [FirewallSomeipSdFilterConfig](#page-115-0)

**Type** EcucIntegerParamDef

<span id="page-116-0"></span>matches.

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-116-3"></span>**[ECUC\_Fw\_00059] Definition of EcucIntegerParamDef FirewallSomeipServiceIn-**

**Description** Filter for SOME/IP SD messages in which the serviceInstanceId in the SOME/IP

<span id="page-116-2"></span>5

117 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

4

<span id="page-117-0"></span>For parameter table [\[ECUC\\_Fw\\_00065\]](#page-109-3) [FirewallSomeipServiceInterfaceId,](#page-109-2) see defini-

118 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef

**Range** 0 .. 65535

**Scope / Dependency** scope: local

tion below container [FirewallSomeipProtocolFilterConfig.](#page-105-0)

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

c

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

<span id="page-118-0"></span>**10.2.4.9 DDS configuration**

+subContainer

**Config**

d

*Status:* DRAFT

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallDdsFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallDdsAppId: EcucIntegerParamDef

FirewallDdsInstanceId: EcucIntegerParamDef

FirewallDdsMinorProtocolVersion: EcucIntegerParamDef

FirewallDdsReaderEntityId: EcucIntegerParamDef

EcucIntegerParamDef

**Figure 10.14: DDS configuration**

**[ECUC\_Fw\_00092] Definition of EcucParamConfContainerDef FirewallDdsFilter**

119 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

upperMultiplicity = 1 FirewallDdsHostId:

+parameter

upperMultiplicity = 1 FirewallDdsMajorProtocolVersion:

+parameter

upperMultiplicity = 1 FirewallDdsProductId:

+parameter

upperMultiplicity = 1 FirewallDdsVendorId:

+parameter

upperMultiplicity = 1 FirewallDdsWriterEntityId:

+parameter

min = 0 max = 4294967295 lowerMultiplicity = 0

min = 0 max = 4294967295 lowerMultiplicity = 0

min = 0 max = 255 lowerMultiplicity = 0

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0

**Container Name** FirewallDdsFilterConfig

**Description** Configuration of filter rules for Dds

<span id="page-119-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallDdsAppId](#page-119-1) 0..1 [\[ECUC\\_Fw\\_00093\]](#page-119-2) [FirewallDdsHostId](#page-120-0) 0..1 [\[ECUC\\_Fw\\_00094\]](#page-120-1) [FirewallDdsInstanceId](#page-120-2) 0..1 [\[ECUC\\_Fw\\_00095\]](#page-120-3) [FirewallDdsMajorProtocolVersion](#page-121-0) 0..1 [\[ECUC\\_Fw\\_00096\]](#page-121-1) [FirewallDdsMinorProtocolVersion](#page-122-0) 0..1 [\[ECUC\\_Fw\\_00097\]](#page-122-1) [FirewallDdsProductId](#page-122-2) 0..1 [\[ECUC\\_Fw\\_00098\]](#page-122-3) [FirewallDdsReaderEntityId](#page-123-0) 0..1 [\[ECUC\\_Fw\\_00099\]](#page-123-1) [FirewallDdsSubmessageType](#page-123-2) 0..1 [\[ECUC\\_Fw\\_00100\]](#page-123-3) [FirewallDdsVendorId](#page-124-0) 0..1 [\[ECUC\\_Fw\\_00101\]](#page-124-1) [FirewallDdsWriterEntityId](#page-125-0) 0..1 [\[ECUC\\_Fw\\_00102\]](#page-125-1)

<span id="page-119-2"></span>**[ECUC\_Fw\_00093] Definition of EcucIntegerParamDef FirewallDdsAppId**

<span id="page-119-1"></span>**Tags:** atp.Status=draft

**Description** Filter for DDSI-RTPS messages in which the appId in the DDSI-RTPS header and the INFO\_DST (0x0E) submessage matches.

5

120 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [FirewallRule](#page-70-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** FirewallDdsAppId **Parent Container** [FirewallDdsFilterConfig](#page-119-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

c

d

4

<span id="page-120-1"></span>**[ECUC\_Fw\_00094] Definition of EcucIntegerParamDef FirewallDdsHostId**

<span id="page-120-0"></span>**Tags:** atp.Status=draft

**Description** Filter for DDSI-RTPS messages in which the hostId in the DDSI-RTPS header and the INFO\_DST (0x0E) submessage matches.

<span id="page-120-3"></span>**[ECUC\_Fw\_00095] Definition of EcucIntegerParamDef FirewallDdsInstanceId**

**Description** Filter for DDSI-RTPS messages in which the instanceId in the DDSI-RTPS header and the INFO\_DST (0x0E) submessage matches.

5

121 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-120-2"></span>**Tags:** atp.Status=draft

**Value Configuration Class**

*Status:* DRAFT

c

d

c

d

**Scope / Dependency** scope: local

**Parameter Name** FirewallDdsHostId **Parent Container** [FirewallDdsFilterConfig](#page-119-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FirewallDdsInstanceId **Parent Container** [FirewallDdsFilterConfig](#page-119-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

<span id="page-121-1"></span>**[ECUC\_Fw\_00096] Definition of EcucIntegerParamDef FirewallDdsMajorProtocol**

**Description** Filter for DDSI-RTPS messages in which the majorProtocolVersion in the DDSI-RTPS

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

122 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FirewallDdsMajorProtocolVersion

<span id="page-121-0"></span>header matches. **Tags:** atp.Status=draft

**Parent Container** [FirewallDdsFilterConfig](#page-119-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

**Version**

*Status:* DRAFT

<span id="page-122-1"></span>**[ECUC\_Fw\_00097] Definition of EcucIntegerParamDef FirewallDdsMinorProtocol**

**Description** Filter for DDSI-RTPS messages in which the minorProtocolVersion in the DDSI-RTPS

<span id="page-122-3"></span>**[ECUC\_Fw\_00098] Definition of EcucIntegerParamDef FirewallDdsProductId**

**Description** Filter for DDSI-RTPS messages in which the productId in the DDSI-RTPS header

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

123 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Version**

d

c

d

*Status:* DRAFT

**Parameter Name** FirewallDdsMinorProtocolVersion

<span id="page-122-0"></span>header matches. **Tags:** atp.Status=draft

**Parent Container** [FirewallDdsFilterConfig](#page-119-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FirewallDdsProductId **Parent Container** [FirewallDdsFilterConfig](#page-119-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

<span id="page-122-2"></span>matches.

**Tags:** atp.Status=draft

4

<span id="page-123-1"></span>**[ECUC\_Fw\_00099] Definition of EcucIntegerParamDef FirewallDdsReaderEntity**

**Description** Filter for DDSI-RTPS messages in which the readerEntityID in a DDSI-RTPS

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-123-3"></span>**[ECUC\_Fw\_00100] Definition of EcucIntegerParamDef FirewallDdsSubmessage**

<span id="page-123-2"></span>5

124 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Description** Defines the allowed submessage type in the DDSI-RTPS message **Tags:** atp.Status=draft

<span id="page-123-0"></span>submessage matches **Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Parameter Name** FirewallDdsReaderEntityId **Parent Container** [FirewallDdsFilterConfig](#page-119-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true

**Parameter Name** FirewallDdsSubmessageType **Parent Container** [FirewallDdsFilterConfig](#page-119-0)

**Type** EcucIntegerParamDef

c

**Id**

d

c

d

**Type**

*Status:* DRAFT

*Status:* DRAFT

4

<span id="page-124-1"></span>**[ECUC\_Fw\_00101] Definition of EcucIntegerParamDef FirewallDdsVendorId**

**Description** Filter for DDSI-RTPS messages in which the vendorId in the DDSI-RTPS header

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

125 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FirewallDdsVendorId **Parent Container** [FirewallDdsFilterConfig](#page-119-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-124-0"></span>matches.

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

c

d

c

<span id="page-125-1"></span>**[ECUC\_Fw\_00102] Definition of EcucIntegerParamDef FirewallDdsWriterEntityId**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

126 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Description** Filter for DDSI-RTPS messages in which the writerEntityID in a DDSI-RTPS

<span id="page-125-0"></span>submessage matches **Tags:** atp.Status=draft

*Status:* DRAFT

**Parameter Name** FirewallDdsWriterEntityId **Parent Container** [FirewallDdsFilterConfig](#page-119-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

d

c

FirewallDoipSrcAddressLowerValue: EcucIntegerParamDef

FirewallDoipSrcAddressUpperValue: EcucIntegerParamDef

FirewallDoipDestAddressLowerValue: EcucIntegerParamDef

FirewallDoipDestAddressUpperValue: EcucIntegerParamDef

FirewallDoipInverseProtocolVersion: EcucIntegerParamDef

EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 2 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0

upperMultiplicity = 1 FirewallDoipPayloadType:

+parameter

+parameter

upperMultiplicity = 1 FirewallDoipUdsService:

<span id="page-126-0"></span>**10.2.4.10 DoIP configuration**

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallDoipFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**Config**

d

*Status:* DRAFT

FirewallDoipSrcAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallDoipDestAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallDoipProtocolVersion: EcucIntegerParamDef

FirewallDoipPayloadLength: EcucIntegerParamDef

EcucIntegerParamDef

**Figure 10.15: DoIP configuration**

**[ECUC\_Fw\_00079] Definition of EcucParamConfContainerDef FirewallDoipFilter**

127 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

min = 2 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0

+parameter

+parameter

+parameter

+subContainer

+subContainer

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

**Container Name** FirewallDoipFilterConfig

**Description** Configuration of filter rules for DoIP

<span id="page-127-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallDoipDestAddress](#page-130-0) 0..1 Configuration of a source port filter.

[FirewallDoipSrcAddress](#page-132-0) 0..1 Configuration of a source port filter.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** FirewallDoipInverseProtocolVersion

<span id="page-127-1"></span>matches.

**Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Parent Container** [FirewallDoipFilterConfig](#page-127-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 2 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

[FirewallDoipInverseProtocolVersion](#page-127-1) 0..1 [\[ECUC\\_Fw\\_00088\]](#page-127-2) [FirewallDoipPayloadLength](#page-128-0) 0..1 [\[ECUC\\_Fw\\_00089\]](#page-128-1) [FirewallDoipPayloadType](#page-128-2) 0..1 [\[ECUC\\_Fw\\_00090\]](#page-128-3) [FirewallDoipProtocolVersion](#page-129-0) 0..1 [\[ECUC\\_Fw\\_00087\]](#page-129-1) [FirewallDoipUdsService](#page-130-1) 0..1 [\[ECUC\\_Fw\\_00091\]](#page-130-2)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-127-2"></span>**[ECUC\_Fw\_00088] Definition of EcucIntegerParamDef FirewallDoipInverseProto-**

**Description** Filter to match DoIP messages in which the inverseprotocolVersion in the DoIP header

5

128 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Link time** X VARIANT-LINK-TIME

**Parent Container** [FirewallRule](#page-70-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

d

**colVersion**

*Status:* DRAFT

4

<span id="page-128-1"></span>**[ECUC\_Fw\_00089] Definition of EcucIntegerParamDef FirewallDoipPayload**

**Description** Filter to match DoIP messages in which the payloadLength in the DoIP header

**Value Configuration Class**

c

d

c

d

**Length**

*Status:* DRAFT

**Scope / Dependency** scope: local

**Parameter Name** FirewallDoipPayloadLength **Parent Container** [FirewallDoipFilterConfig](#page-127-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FirewallDoipPayloadType **Parent Container** [FirewallDoipFilterConfig](#page-127-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

<span id="page-128-0"></span>matches.

**Tags:** atp.Status=draft

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-128-3"></span>**[ECUC\_Fw\_00090] Definition of EcucIntegerParamDef FirewallDoipPayloadType**

**Description** Filter to match DoIP messages in which the payloadType in the DoIP header matches.

<span id="page-128-2"></span>5

129 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

4

<span id="page-129-1"></span>**[ECUC\_Fw\_00087] Definition of EcucIntegerParamDef FirewallDoipProtocolVer-**

**Description** Filter to match DoIP messages in which the protocolVersion in the DoIP header

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

130 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 2 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FirewallDoipProtocolVersion **Parent Container** [FirewallDoipFilterConfig](#page-127-0)

**Type** EcucIntegerParamDef

<span id="page-129-0"></span>matches.

**Tags:** atp.Status=draft

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**sion**

d

c

*Status:* DRAFT

<span id="page-130-2"></span>**[ECUC\_Fw\_00091] Definition of EcucIntegerParamDef FirewallDoipUdsService**

<span id="page-130-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_Fw\_00082] Definition of EcucParamConfContainerDef FirewallDoipDest**

**Description** Filter to match DoIP messages that contain the udsService. **Tags:** atp.Status=draft

*Status:* DRAFT

**Parameter Name** FirewallDoipUdsService **Parent Container** [FirewallDoipFilterConfig](#page-127-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** FirewallDoipDestAddress **Parent Container** [FirewallDoipFilterConfig](#page-127-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Description** Configuration of a source port filter.

<span id="page-130-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallDoipDestAddressLowerValue](#page-131-0) 0..1 [\[ECUC\\_Fw\\_00085\]](#page-131-2) [FirewallDoipDestAddressUpperValue](#page-131-1) 0..1 [\[ECUC\\_Fw\\_00086\]](#page-131-3)

131 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Multiplicity Configuration Class**

**Value Configuration Class**

d

c

d

c

**Address**

*Status:* DRAFT

<span id="page-131-2"></span>**[ECUC\_Fw\_00085] Definition of EcucIntegerParamDef FirewallDoipDestAddress**

**Description** Filter to match DoIP messages in which the destinationAddress is greater or equal than

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-131-3"></span>**[ECUC\_Fw\_00086] Definition of EcucIntegerParamDef FirewallDoipDestAddress**

**Description** Filter to match DoIP messages in which the destinationAddress is smaller or equal than

<span id="page-131-1"></span>FirewallDoipDestAddressUpperValue

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

132 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

<span id="page-131-0"></span>FirwallDoipDestAddressLowerValue

**Tags:** atp.Status=draft

**LowerValue**

d

c

d

**UpperValue**

*Status:* DRAFT

*Status:* DRAFT

**Parameter Name** FirewallDoipDestAddressLowerValue

**Parent Container** [FirewallDoipDestAddress](#page-130-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** FirewallDoipDestAddressUpperValue

**Parent Container** [FirewallDoipDestAddress](#page-130-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Range** 0 .. 65535

4

**[ECUC\_Fw\_00081] Definition of EcucParamConfContainerDef FirewallDoipSrc**

**Scope / Dependency** scope: local

**Container Name** FirewallDoipSrcAddress **Parent Container** [FirewallDoipFilterConfig](#page-127-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**LowerValue**

*Status:* DRAFT

**Description** Configuration of a source port filter.

**Parameter Name** FirewallDoipSrcAddressLowerValue

**Parent Container** [FirewallDoipSrcAddress](#page-132-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 65535

<span id="page-132-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallDoipSrcAddressLowerValue](#page-132-1) 0..1 [\[ECUC\\_Fw\\_00083\]](#page-132-2) [FirewallDoipSrcAddressUpperValue](#page-133-0) 0..1 [\[ECUC\\_Fw\\_00084\]](#page-133-1)

<span id="page-132-2"></span>**[ECUC\_Fw\_00083] Definition of EcucIntegerParamDef FirewallDoipSrcAddress**

**Description** Filter to match DoIP messages in which the sourceAddress is greater or equal than FirwallDoipDestAddressLowerValue

<span id="page-132-1"></span>5

133 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

c

d

c

d

**Address**

*Status:* DRAFT

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

<span id="page-133-1"></span>**[ECUC\_Fw\_00084] Definition of EcucIntegerParamDef FirewallDoipSrcAddress**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

134 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FirewallDoipSrcAddressUpperValue

**Description** Definition of the filter port upper value.

<span id="page-133-0"></span>**Tags:** atp.Status=draft

**Parent Container** [FirewallDoipSrcAddress](#page-132-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

**UpperValue**

*Status:* DRAFT

FirewallPaylodByteOffset: EcucIntegerParamDef

FirewallPaylodByteValue: EcucIntegerParamDef

min = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

**Figure 10.16: Payload Byte Pattern configuration**

**[ECUC\_Fw\_00077] Definition of EcucParamConfContainerDef FirewallPayload**

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-134-0"></span>**10.2.4.11 Payload Byte Pattern configuration**

FirewallRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FirewallPayloadBytePatternFilterConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

**Container Name** FirewallPayloadByteConfig

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parent Container** [FirewallPayloadBytePatternFilterConfig](#page-136-0) **Description** Configuration of a single byte in the datagram.

<span id="page-134-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FirewallPaylodByteOffset](#page-135-0) 1 [\[ECUC\\_Fw\\_00078\]](#page-135-1) [FirewallPaylodByteValue](#page-135-2) 1 [\[ECUC\\_Fw\\_00080\]](#page-135-3)

135 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**ByteConfig**

d

c

*Status:* DRAFT

FirewallPayloadByteConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-135-1"></span>**[ECUC\_Fw\_00078] Definition of EcucIntegerParamDef FirewallPaylodByteOffset**

**Description** This parameter defines the byte offset in the datagram (start byte of the Ethernet frame,

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-135-3"></span>**[ECUC\_Fw\_00080] Definition of EcucIntegerParamDef FirewallPaylodByteValue**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

136 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Tags:** atp.Status=draft

<span id="page-135-0"></span>i.e. offset 0 corresponds to the first byte of the destination MAC address).

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FirewallPaylodByteValue **Parent Container** [FirewallPayloadByteConfig](#page-134-1)

**Type** EcucIntegerParamDef

**Description** This attribute defines the byteValue in the datagram.

<span id="page-135-2"></span>**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FirewallPaylodByteOffset **Parent Container** [FirewallPayloadByteConfig](#page-134-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

d

c

d

c

**[ECUC\_Fw\_00076] Definition of EcucParamConfContainerDef FirewallPayload**

**Description** Configuration of a generic firewall rule that defines the individual bytes of a message

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

137 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**BytePatternFilterConfig**

**Parent Container** [FirewallRule](#page-70-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**Container Name** FirewallPayloadBytePatternFilterConfig

**Container Name Multiplicity Scope / Dependency**

[FirewallPayloadByteConfig](#page-134-1) 0..\* Configuration of a single byte in the datagram.

<span id="page-136-0"></span>that shall match. **Tags:** atp.Status=draft

*Status:* DRAFT

d

c

FwSwitchBucketCounterPollingInterval: EcucFloatParamDef

EthIfSwitch: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EthIf)

+destination

+reference

+parameter

+reference

EthIfPhysController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from EthIf)

+destination

FirewallingWithPerStreamFiltering: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

FirewallEthIfSwitchRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-137-0"></span>**10.2.5 Switch bucket counting mechanism**

+container

**Container Name** FirewallSwitchBucketCounterStatistics

**Description** Polling of switch bucket counter statistics

<span id="page-137-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[FwSwitchBucketCounterPollingInterval](#page-138-0) 1 [\[ECUC\\_Fw\\_00135\]](#page-138-1) [FirewallEthIfSwitchRef](#page-138-2) 1..\* [\[ECUC\\_Fw\\_00136\]](#page-138-3) [FirewallingWithPerStreamFiltering](#page-139-0) 0..1 [\[ECUC\\_Fw\\_00137\]](#page-139-1)

138 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

FirewallSwitchBucketCounterStatistics: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.17: Switch bucket counting mechanism**

**[ECUC\_Fw\_00134] Definition of EcucParamConfContainerDef FirewallSwitch**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Firewall: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

**BucketCounterStatistics**

**Parent Container** [Firewall](#page-56-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

*Status:* DRAFT

d

<span id="page-138-1"></span>**[ECUC\_Fw\_00135] Definition of EcucFloatParamDef FwSwitchBucketCounter**

**Description** Length of the switch bucket counter polling time interval (in seconds). Note: Shall be

**Tags:** atp.Status=draft

<span id="page-138-0"></span>configured as a multiple of the IdsM main function period.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-138-3"></span>**[ECUC\_Fw\_00136] Definition of EcucReferenceDef FirewallEthIfSwitchRef**

**Description** Reference to EthIfSwitch for which the bucket counter statistics applies.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

139 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Link time** X VARIANT-LINK-TIME

<span id="page-138-2"></span>**Tags:** atp.Status=draft

**Parameter Name** FwSwitchBucketCounterPollingInterval **Parent Container** [FirewallSwitchBucketCounterStatistics](#page-137-1)

**No Included Containers**

**PollingInterval** *Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FirewallEthIfSwitchRef

**Type** Reference to EthIfSwitch

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parent Container** [FirewallSwitchBucketCounterStatistics](#page-137-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Type** EcucFloatParamDef **Range** [-INF .. INF]

c

d

c

d

4

<span id="page-139-1"></span>**[ECUC\_Fw\_00137] Definition of EcucReferenceDef FirewallingWithPerStreamFil-**

**Description** Reference to EthIfSwitch for which the bucket counter statistics applies.

<span id="page-139-0"></span>**Tags:** atp.Status=draft

**Value Configuration Class**

c

d

c

**tering**

*Status:* DRAFT

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** FirewallingWithPerStreamFiltering **Parent Container** [FirewallSwitchBucketCounterStatistics](#page-137-1)

**Type** Reference to EthIfPhysController

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

140 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

+destination

+destination

+destination

+destination

+destination

+destination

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

SEV\_FW\_PACKET\_BLOCKED\_SOMEIPSD\_MISMATCH: EcucReferenceDef

SEV\_FW\_PACKET\_BLOCKED\_DDS\_MISMATCH: EcucReferenceDef

SEV\_FW\_PACKET\_BLOCKED\_DOIP\_MISMATCH: EcucReferenceDef

SEV\_FW\_PACKET\_BLOCKED\_GENERIC\_MISMATCH: EcucReferenceDef

**Figure 10.18: Security Events**

141 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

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

+reference

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

<span id="page-140-0"></span>**10.2.6 Security Events**

FirewallSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R24-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

(from IdsM)

+destination

+destination

+destination

+destination

+destination

SEV\_FW\_PACKET\_BLOCKED\_TCP\_MAXCONNECTIONS: EcucReferenceDef

SEV\_FW\_PACKET\_BLOCKED\_TCP\_TIMEOUT: EcucReferenceDef

SEV\_FW\_PACKET\_BLOCKED\_TCP\_STATETRANSITION: EcucReferenceDef

> SEV\_FW\_PACKET\_BLOCKED\_RATELIMIT: EcucReferenceDef

SEV\_FW\_PACKET\_BLOCKED\_BY\_PERSTREAMFILTERING: EcucReferenceDef

**Figure 10.19: Security Events (cont')**

**[ECUC\_Fw\_00110] Definition of EcucParamConfContainerDef FirewallSecurity**

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

5

142 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X All Variants

<span id="page-141-0"></span>that the Firwall module shall report to the IdsM in case the coresponding security related event occurs (and if FirewallEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

0..1 [\[ECUC\\_Fw\\_00129\]](#page-142-1)

0..1 [\[ECUC\\_Fw\\_00111\]](#page-143-1)

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

**Container Name** FirewallSecurityEventRefs

**Parent Container** [FirewallGeneral](#page-57-0)

[SEV\\_FW\\_PACKET\\_BLOCKED\\_BY\\_PERSTREAMFILTE](#page-142-0)

[SEV\\_FW\\_PACKET\\_BLOCKED\\_DATALINKLAYER\\_MISM](#page-143-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

[RING](#page-142-0)

[ATCH](#page-143-0)

+reference

+reference

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

security events. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

FirewallSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**EventRefs**

d

*Status:* DRAFT

AUTOSAR CP R24-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

(from IdsM)

0..1 [\[ECUC\\_Fw\\_00125\]](#page-148-1)

0..1 [\[ECUC\\_Fw\\_00126\]](#page-149-1)

4

**Parameter Name Multiplicity ECUC ID**

[SEV\\_FW\\_PACKET\\_BLOCKED\\_TCP\\_MAXCONNECTION](#page-148-0)

[SEV\\_FW\\_PACKET\\_BLOCKED\\_TCP\\_STATETRANSITIO](#page-149-0)

**BLOCKED\_BY\_PERSTREAMFILTERING**

**Parent Container** [FirewallSecurityEventRefs](#page-141-0)

**Type** Symbolic name reference to IdsMEvent

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

[SEV\\_FW\\_PACKET\\_BLOCKED\\_DDS\\_MISMATCH](#page-143-2) 0..1 [\[ECUC\\_Fw\\_00123\]](#page-143-3) [SEV\\_FW\\_PACKET\\_BLOCKED\\_DOIP\\_MISMATCH](#page-144-0) 0..1 [\[ECUC\\_Fw\\_00133\]](#page-144-1) [SEV\\_FW\\_PACKET\\_BLOCKED\\_GENERIC\\_MISMATCH](#page-144-2) 0..1 [\[ECUC\\_Fw\\_00124\]](#page-144-3) [SEV\\_FW\\_PACKET\\_BLOCKED\\_ICMP\\_MISMATCH](#page-145-0) 0..1 [\[ECUC\\_Fw\\_00115\]](#page-145-1) [SEV\\_FW\\_PACKET\\_BLOCKED\\_IPV4\\_MISMATCH](#page-145-2) 0..1 [\[ECUC\\_Fw\\_00114\]](#page-145-3) [SEV\\_FW\\_PACKET\\_BLOCKED\\_IPV6\\_MISMATCH](#page-146-0) 0..1 [\[ECUC\\_Fw\\_00117\]](#page-146-1) [SEV\\_FW\\_PACKET\\_BLOCKED\\_RATELIMIT](#page-146-2) 0..1 [\[ECUC\\_Fw\\_00128\]](#page-146-3) [SEV\\_FW\\_PACKET\\_BLOCKED\\_SOMEIP\\_MISMATCH](#page-147-0) 0..1 [\[ECUC\\_Fw\\_00121\]](#page-147-1) [SEV\\_FW\\_PACKET\\_BLOCKED\\_SOMEIPSD\\_MISMATCH](#page-147-2) 0..1 [\[ECUC\\_Fw\\_00122\]](#page-147-3)

[SEV\\_FW\\_PACKET\\_BLOCKED\\_TCP\\_MISMATCH](#page-148-2) 0..1 [\[ECUC\\_Fw\\_00120\]](#page-148-3)

[SEV\\_FW\\_PACKET\\_BLOCKED\\_TCP\\_TIMEOUT](#page-149-2) 0..1 [\[ECUC\\_Fw\\_00127\]](#page-149-3) [SEV\\_FW\\_PACKET\\_BLOCKED\\_UDP\\_MISMATCH](#page-150-1) 0..1 [\[ECUC\\_Fw\\_00119\]](#page-150-2)

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_BY\_PERSTREAMFILTERING

<span id="page-142-0"></span>**Tags:** atp.Status=draft

**Description** A network packet was blocked due to per-stream filtering in the switch

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

143 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-142-1"></span>**[ECUC\_Fw\_00129] Definition of EcucReferenceDef SEV\_FW\_PACKET\_**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Included Parameters**

[S](#page-148-0)

[N](#page-149-0)

c

d

c

**No Included Containers**

*Status:* DRAFT

<span id="page-143-1"></span>**[ECUC\_Fw\_00111] Definition of EcucReferenceDef SEV\_FW\_PACKET\_**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_DATALINKLAYER\_MISMATCH

<span id="page-143-0"></span>**Tags:** atp.Status=draft

**Description** A network packet was blocked due to a rule mismatch on data link layer

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-143-3"></span>**[ECUC\_Fw\_00123] Definition of EcucReferenceDef SEV\_FW\_PACKET\_**

**Description** A network packet was blocked due to a rule mismatch in the DDS-RTPS protocol

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

144 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**BLOCKED\_DATALINKLAYER\_MISMATCH**

**Parent Container** [FirewallSecurityEventRefs](#page-141-0)

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_DDS\_MISMATCH

**Type** Symbolic name reference to IdsMEvent

<span id="page-143-2"></span>**Tags:** atp.Status=draft

**Parent Container** [FirewallSecurityEventRefs](#page-141-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**BLOCKED\_DDS\_MISMATCH**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

*Status:* DRAFT

d

c

d

c

<span id="page-144-1"></span>**[ECUC\_Fw\_00133] Definition of EcucReferenceDef SEV\_FW\_PACKET\_**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** A network packet was blocked due to a rule mismatch in the DoIP protocol

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-144-3"></span>**[ECUC\_Fw\_00124] Definition of EcucReferenceDef SEV\_FW\_PACKET\_**

**Description** A network packet was blocked due to a rule mismatch on generic inspection level

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

145 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_DOIP\_MISMATCH

<span id="page-144-0"></span>**Tags:** atp.Status=draft

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_GENERIC\_MISMATCH

<span id="page-144-2"></span>**Tags:** atp.Status=draft

**Parent Container** [FirewallSecurityEventRefs](#page-141-0)

**Type** Symbolic name reference to IdsMEvent

**BLOCKED\_DOIP\_MISMATCH**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**BLOCKED\_GENERIC\_MISMATCH**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [FirewallSecurityEventRefs](#page-141-0)

**Type** Symbolic name reference to IdsMEvent

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

*Status:* DRAFT

d

c

d

c

<span id="page-145-1"></span>**[ECUC\_Fw\_00115] Definition of EcucReferenceDef SEV\_FW\_PACKET\_**

**Description** A network packet was blocked due to a rule mismatch within the ICMP protocol

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-145-3"></span>**[ECUC\_Fw\_00114] Definition of EcucReferenceDef SEV\_FW\_PACKET\_**

<span id="page-145-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_ICMP\_MISMATCH

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_IPV4\_MISMATCH

**Type** Symbolic name reference to IdsMEvent

**Description** A network packet was blocked due to a rule mismatch on IPv4 layer **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

146 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Parent Container** [FirewallSecurityEventRefs](#page-141-0)

<span id="page-145-0"></span>**Tags:** atp.Status=draft

**Parent Container** [FirewallSecurityEventRefs](#page-141-0)

**Type** Symbolic name reference to IdsMEvent

**BLOCKED\_ICMP\_MISMATCH**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**BLOCKED\_IPV4\_MISMATCH**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

*Status:* DRAFT

d

c

d

c

<span id="page-146-1"></span>**[ECUC\_Fw\_00117] Definition of EcucReferenceDef SEV\_FW\_PACKET\_**

<span id="page-146-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_IPV6\_MISMATCH

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_RATELIMIT

**Type** Symbolic name reference to IdsMEvent

**Description** A network packet was blocked due to the rate limit was reached **Tags:** atp.Status=draft

**Parent Container** [FirewallSecurityEventRefs](#page-141-0)

**Description** A network packet was blocked due to a rule mismatch on IPv6 layer **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-146-3"></span>**[ECUC\_Fw\_00128] Definition of EcucReferenceDef SEV\_FW\_PACKET\_**

<span id="page-146-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

147 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Parent Container** [FirewallSecurityEventRefs](#page-141-0)

**BLOCKED\_IPV6\_MISMATCH**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**BLOCKED\_RATELIMIT**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

*Status:* DRAFT

d

c

d

c

<span id="page-147-1"></span>**[ECUC\_Fw\_00121] Definition of EcucReferenceDef SEV\_FW\_PACKET\_**

**Description** A network packet was blocked due to a rule mismatch in the SOME/IP protocol

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-147-3"></span>**[ECUC\_Fw\_00122] Definition of EcucReferenceDef SEV\_FW\_PACKET\_**

**Description** A network packet was blocked due to a rule mismatch in the SOME/IP SD protocol

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

148 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_SOMEIP\_MISMATCH

<span id="page-147-0"></span>**Tags:** atp.Status=draft

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_SOMEIPSD\_MISMATCH

<span id="page-147-2"></span>**Tags:** atp.Status=draft

**BLOCKED\_SOMEIP\_MISMATCH**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**BLOCKED\_SOMEIPSD\_MISMATCH**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [FirewallSecurityEventRefs](#page-141-0)

**Type** Symbolic name reference to IdsMEvent

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Parent Container** [FirewallSecurityEventRefs](#page-141-0)

**Type** Symbolic name reference to IdsMEvent

*Status:* DRAFT

d

c

d

c

<span id="page-148-1"></span>**[ECUC\_Fw\_00125] Definition of EcucReferenceDef SEV\_FW\_PACKET\_**

**Description** A network packet was blocked due to the maximal number of open TCP connections

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-148-3"></span>**[ECUC\_Fw\_00120] Definition of EcucReferenceDef SEV\_FW\_PACKET\_**

<span id="page-148-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_TCP\_MAXCONNECTIONS

**Tags:** atp.Status=draft

<span id="page-148-0"></span>was reached

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_TCP\_MISMATCH

**Type** Symbolic name reference to IdsMEvent

**Description** A network packet was blocked due to a rule mismatch on TCP layer **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

149 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Parent Container** [FirewallSecurityEventRefs](#page-141-0)

**Type** Symbolic name reference to IdsMEvent

**BLOCKED\_TCP\_MAXCONNECTIONS**

**Parent Container** [FirewallSecurityEventRefs](#page-141-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**BLOCKED\_TCP\_MISMATCH**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

*Status:* DRAFT

d

c

d

c

<span id="page-149-1"></span>**[ECUC\_Fw\_00126] Definition of EcucReferenceDef SEV\_FW\_PACKET\_**

<span id="page-149-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_TCP\_STATETRANSITION

**Description** A network packet was blocked due to an invalid TCP state transition **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-149-3"></span>**[ECUC\_Fw\_00127] Definition of EcucReferenceDef SEV\_FW\_PACKET\_**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

150 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**BLOCKED\_TCP\_STATETRANSITION**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**BLOCKED\_TCP\_TIMEOUT**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [FirewallSecurityEventRefs](#page-141-0)

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_TCP\_TIMEOUT

**Description** A network packet was blocked due to TCP timeout

**Type** Symbolic name reference to IdsMEvent

<span id="page-149-2"></span>**Tags:** atp.Status=draft

**Parent Container** [FirewallSecurityEventRefs](#page-141-0)

*Status:* DRAFT

d

c

d

c

<span id="page-150-2"></span>**[ECUC\_Fw\_00119] Definition of EcucReferenceDef SEV\_FW\_PACKET\_**

<span id="page-150-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** SEV\_FW\_PACKET\_BLOCKED\_UDP\_MISMATCH

**Type** Symbolic name reference to IdsMEvent

**Description** A network packet was blocked due to a rule mismatch on UDP layer **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

151 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**Parent Container** [FirewallSecurityEventRefs](#page-141-0)

**BLOCKED\_UDP\_MISMATCH**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-150-0"></span>**10.3 Published Information**

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

d

c

<span id="page-151-0"></span>**A Not applicable requirements**

There are no not applicable requirements for the firewall.

152 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

<span id="page-152-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**TOSAR Release R24-11**

<span id="page-152-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-152-3"></span>**B.1.2 Changed Specification Items in R24-11**

[91010\]](#page-53-3) [\[CP\\_SWS\\_Fw\\_91011\]](#page-52-4) [\[CP\\_SWS\\_Fw\\_91012\]](#page-47-5)

<span id="page-152-4"></span>**B.1.3 Deleted Specification Items in R24-11**

SWS\_Fw\_91002]

Document newly introduced in R23-11.

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-152-1"></span>**B.1 Traceable item history of this document according to AU-**

[\[CP\\_SWS\\_Fw\\_30027\]](#page-15-2) [\[CP\\_SWS\\_Fw\\_40100\]](#page-25-2) [\[CP\\_SWS\\_Fw\\_40101\]](#page-25-3) [\[CP\\_SWS\\_Fw\\_-](#page-25-4) [40102\]](#page-25-4) [\[CP\\_SWS\\_Fw\\_40103\]](#page-26-1) [\[CP\\_SWS\\_Fw\\_40104\]](#page-26-2) [\[CP\\_SWS\\_Fw\\_40105\]](#page-27-3) [\[CP\\_-](#page-26-3) [SWS\\_Fw\\_40106\]](#page-26-3) [\[CP\\_SWS\\_Fw\\_50010\]](#page-30-1) [\[CP\\_SWS\\_Fw\\_50011\]](#page-31-2) [\[ECUC\\_Firewall\\_-](#page-61-2) [00146\]](#page-61-2) [\[ECUC\\_Firewall\\_00147\]](#page-61-3) [\[ECUC\\_Firewall\\_00148\]](#page-62-3) [\[ECUC\\_Firewall\\_00149\]](#page-62-1)

[\[CP\\_SWS\\_Fw\\_50004\]](#page-32-2) [\[CP\\_SWS\\_Fw\\_50006\]](#page-33-2) [\[CP\\_SWS\\_Fw\\_50007\]](#page-33-3) [\[CP\\_SWS\\_Fw\\_-](#page-34-2) [50008\]](#page-34-2) [\[CP\\_SWS\\_Fw\\_60001\]](#page-36-0) [\[CP\\_SWS\\_Fw\\_60002\]](#page-39-0) [\[CP\\_SWS\\_Fw\\_60003\]](#page-40-0) [\[CP\\_-](#page-45-2) [SWS\\_Fw\\_60019\]](#page-45-2) [\[CP\\_SWS\\_Fw\\_60020\]](#page-36-1) [\[CP\\_SWS\\_Fw\\_60021\]](#page-36-2) [\[CP\\_SWS\\_Fw\\_-](#page-37-0) [60022\]](#page-37-0) [\[CP\\_SWS\\_Fw\\_60023\]](#page-37-1) [\[CP\\_SWS\\_Fw\\_60024\]](#page-37-2) [\[CP\\_SWS\\_Fw\\_60025\]](#page-38-0) [\[CP\\_-](#page-38-1) [SWS\\_Fw\\_60026\]](#page-38-1) [\[CP\\_SWS\\_Fw\\_60027\]](#page-38-2) [\[CP\\_SWS\\_Fw\\_60028\]](#page-39-1) [\[CP\\_SWS\\_Fw\\_-](#page-39-2) [60029\]](#page-39-2) [\[CP\\_SWS\\_Fw\\_60030\]](#page-40-1) [\[CP\\_SWS\\_Fw\\_60031\]](#page-40-2) [\[CP\\_SWS\\_Fw\\_60032\]](#page-41-2) [\[CP\\_-](#page-50-3) [SWS\\_Fw\\_91006\]](#page-50-3) [\[CP\\_SWS\\_Fw\\_91008\]](#page-50-2) [\[CP\\_SWS\\_Fw\\_91009\]](#page-51-1) [\[CP\\_SWS\\_Fw\\_-](#page-53-3)

[CP\_SWS\_Fw\_30001] [CP\_SWS\_Fw\_40001] [CP\_SWS\_Fw\_40002] [CP\_SWS\_Fw\_- 40003] [CP\_SWS\_Fw\_40005] [CP\_SWS\_Fw\_50001] [CP\_SWS\_Fw\_50002] [CP\_-

153 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

[\[ECUC\\_Firewall\\_00150\]](#page-63-3) [\[ECUC\\_Firewall\\_00151\]](#page-64-2) [\[ECUC\\_Firewall\\_00152\]](#page-63-2)

<span id="page-153-0"></span>**B.2 Constraint and Specification Item History of this document**

[CP\_SWS\_Fw\_30001] [\[CP\\_SWS\\_Fw\\_30002\]](#page-16-3) [\[CP\\_SWS\\_Fw\\_30003\]](#page-16-1) [\[CP\\_SWS\\_Fw\\_-](#page-16-2) [30004\]](#page-16-2) [\[CP\\_SWS\\_Fw\\_30005\]](#page-17-0) [\[CP\\_SWS\\_Fw\\_30006\]](#page-17-1) [\[CP\\_SWS\\_Fw\\_30007\]](#page-17-2) [\[CP\\_-](#page-17-3) [SWS\\_Fw\\_30008\]](#page-17-3) [\[CP\\_SWS\\_Fw\\_30009\]](#page-18-1) [\[CP\\_SWS\\_Fw\\_30010\]](#page-18-2) [\[CP\\_SWS\\_Fw\\_-](#page-18-3) [30011\]](#page-18-3) [\[CP\\_SWS\\_Fw\\_30012\]](#page-19-1) [\[CP\\_SWS\\_Fw\\_30013\]](#page-19-2) [\[CP\\_SWS\\_Fw\\_30014\]](#page-20-2) [\[CP\\_-](#page-20-3) [SWS\\_Fw\\_30015\]](#page-20-3) [\[CP\\_SWS\\_Fw\\_30016\]](#page-21-0) [\[CP\\_SWS\\_Fw\\_30017\]](#page-21-1) [\[CP\\_SWS\\_Fw\\_-](#page-21-2) [30018\]](#page-21-2) [\[CP\\_SWS\\_Fw\\_30019\]](#page-22-0) [\[CP\\_SWS\\_Fw\\_30020\]](#page-22-1) [\[CP\\_SWS\\_Fw\\_30021\]](#page-22-2) [\[CP\\_-](#page-23-2) [SWS\\_Fw\\_30022\]](#page-23-2) [\[CP\\_SWS\\_Fw\\_30023\]](#page-23-3) [\[CP\\_SWS\\_Fw\\_30024\]](#page-24-1) [\[CP\\_SWS\\_Fw\\_-](#page-24-2) [30025\]](#page-24-2) [\[CP\\_SWS\\_Fw\\_30026\]](#page-24-3) [CP\_SWS\_Fw\_40001] [CP\_SWS\_Fw\_40002] [CP\_- SWS\_Fw\_40003] [\[CP\\_SWS\\_Fw\\_40004\]](#page-27-1) [CP\_SWS\_Fw\_40005] [\[CP\\_SWS\\_Fw\\_-](#page-28-1) [40007\]](#page-28-1) [\[CP\\_SWS\\_Fw\\_40008\]](#page-28-2) [\[CP\\_SWS\\_Fw\\_40009\]](#page-28-3) [\[CP\\_SWS\\_Fw\\_40011\]](#page-28-4) [\[CP\\_-](#page-27-2) [SWS\\_Fw\\_40012\]](#page-27-2) [CP\_SWS\_Fw\_50001] [CP\_SWS\_Fw\_50002] [\[CP\\_SWS\\_Fw\\_-](#page-32-1) [50003\]](#page-32-1) [\[CP\\_SWS\\_Fw\\_50004\]](#page-32-2) [\[CP\\_SWS\\_Fw\\_50005\]](#page-33-1) [\[CP\\_SWS\\_Fw\\_50006\]](#page-33-2) [\[CP\\_-](#page-33-3) [SWS\\_Fw\\_50007\]](#page-33-3) [\[CP\\_SWS\\_Fw\\_50008\]](#page-34-2) [\[CP\\_SWS\\_Fw\\_50009\]](#page-34-3) [\[CP\\_SWS\\_Fw\\_-](#page-36-0) [60001\]](#page-36-0) [\[CP\\_SWS\\_Fw\\_60002\]](#page-39-0) [\[CP\\_SWS\\_Fw\\_60003\]](#page-40-0) [\[CP\\_SWS\\_Fw\\_60004\]](#page-41-1) [\[CP\\_-](#page-42-0) [SWS\\_Fw\\_60005\]](#page-42-0) [\[CP\\_SWS\\_Fw\\_60006\]](#page-42-1) [\[CP\\_SWS\\_Fw\\_60007\]](#page-43-0) [\[CP\\_SWS\\_Fw\\_-](#page-43-1) [60008\]](#page-43-1) [\[CP\\_SWS\\_Fw\\_60009\]](#page-43-2) [\[CP\\_SWS\\_Fw\\_60010\]](#page-43-3) [\[CP\\_SWS\\_Fw\\_60011\]](#page-43-4) [\[CP\\_-](#page-43-5) [SWS\\_Fw\\_60012\]](#page-43-5) [\[CP\\_SWS\\_Fw\\_60013\]](#page-44-0) [\[CP\\_SWS\\_Fw\\_60014\]](#page-44-1) [\[CP\\_SWS\\_Fw\\_-](#page-44-2) [60015\]](#page-44-2) [\[CP\\_SWS\\_Fw\\_60016\]](#page-44-3) [\[CP\\_SWS\\_Fw\\_60017\]](#page-44-4) [\[CP\\_SWS\\_Fw\\_60018\]](#page-45-1) [\[CP\\_-](#page-45-2) [SWS\\_Fw\\_60019\]](#page-45-2) [\[CP\\_SWS\\_Fw\\_60020\]](#page-36-1) [\[CP\\_SWS\\_Fw\\_60021\]](#page-36-2) [\[CP\\_SWS\\_Fw\\_-](#page-37-0) [60022\]](#page-37-0) [\[CP\\_SWS\\_Fw\\_60023\]](#page-37-1) [\[CP\\_SWS\\_Fw\\_60024\]](#page-37-2) [\[CP\\_SWS\\_Fw\\_60025\]](#page-38-0) [\[CP\\_-](#page-38-1) [SWS\\_Fw\\_60026\]](#page-38-1) [\[CP\\_SWS\\_Fw\\_60027\]](#page-38-2) [\[CP\\_SWS\\_Fw\\_60028\]](#page-39-1) [\[CP\\_SWS\\_Fw\\_-](#page-39-2) [60029\]](#page-39-2) [\[CP\\_SWS\\_Fw\\_60030\]](#page-40-1) [\[CP\\_SWS\\_Fw\\_60031\]](#page-40-2) [\[CP\\_SWS\\_Fw\\_60032\]](#page-41-2) [\[CP\\_-](#page-42-2) [SWS\\_Fw\\_60033\]](#page-42-2) [\[CP\\_SWS\\_Fw\\_61000\]](#page-35-0) [\[CP\\_SWS\\_Fw\\_91000\]](#page-46-4) [\[CP\\_SWS\\_Fw\\_-](#page-47-6) [91001\]](#page-47-6) [CP\_SWS\_Fw\_91002] [\[CP\\_SWS\\_Fw\\_91003\]](#page-48-3) [\[CP\\_SWS\\_Fw\\_91004\]](#page-48-4) [\[CP\\_-](#page-52-5) [SWS\\_Fw\\_91005\]](#page-52-5) [\[CP\\_SWS\\_Fw\\_91006\]](#page-50-3) [\[CP\\_SWS\\_Fw\\_91007\]](#page-49-2) [\[CP\\_SWS\\_Fw\\_-](#page-50-2) [91008\]](#page-50-2) [\[CP\\_SWS\\_Fw\\_91009\]](#page-51-1) [\[CP\\_SWS\\_Fw\\_91010\]](#page-53-3) [\[CP\\_SWS\\_Fw\\_91011\]](#page-52-4) [\[CP\\_-](#page-47-5)

154 of 154 Document ID 1084: AUTOSAR\_CP\_SWS\_Firewall

**according to AUTOSAR Release 23-11**

Document newly introduced in R23-11.

[SWS\\_Fw\\_91012\]](#page-47-5)

none

none

<span id="page-153-2"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-153-3"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-153-1"></span>**B.2.1 Added Specification Items in R23-11**