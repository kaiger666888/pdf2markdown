**Document Title** Specification of Firewall for

**Document Change History**

1 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

• Minor bugfixes

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1063

Adaptive Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other Functional Clusters](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-11-0) 12

[7.1 Architecture Overview](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2 Functional cluster life-cycle](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3 Network packet inspection](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3.1 Stateless packet inspection](#page-14-0) . . . . . . . . . . . . . . . . . . . . 15 [7.3.1.1 Inspection of not modeled protocols](#page-15-0) . . . . . . . . . . 16 [7.3.2 Stateful packet inspection](#page-16-0) . . . . . . . . . . . . . . . . . . . . . 17 [7.3.3 Deep packet inspection](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . 17 [7.3.3.1 SOME/IP](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3.3.2 DDS](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3.3.3 DoIP](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.3.4 Generic inspection](#page-19-1) . . . . . . . . . . . . . . . . . . . . 20

[7.4 Network packet filtering](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4.1 Allowlists and Blocklists](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . 21 [7.4.2 Rate limiting](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.4.3 State dependent filtering](#page-21-1) . . . . . . . . . . . . . . . . . . . . . 22 [7.5 Firewall Rule Management](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.6 Security Events](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6.1 SEvs raised by the firewall](#page-23-1) . . . . . . . . . . . . . . . . . . . . 24 [7.6.2 Raising SEvs](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[8 API specification](#page-33-0) 34

3 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

[8.1 API Header Files](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2 API Common Data Types](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.3 API Reference](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.1 FirewallStateSwitchInterface](#page-34-1) . . . . . . . . . . . . . . . . . . . 35

[2.1 Acronyms](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Abbreviations](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . . 7 [3.2 Further applicable specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Known limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Provided Interfaces](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2 Required Interfaces](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[8.3.1.1 SwitchFirewallState](#page-36-0) . . . . . . . . . . . . . . . . . . . . 37

[9 Service Interfaces](#page-38-0) 39

[A Mentioned Manifest Elements](#page-39-0) 40

[B Platform Extension API \(normative\)](#page-51-0) 52

[C Interfaces to other Functional Clusters \(informative\)](#page-52-0) 53

[D History of Constraints and Specification Items](#page-53-0) 54

[D.1 Traceable item history of this document according to AUTOSAR Re-](#page-53-1)

[D.2 Constraint and Specification Item History of this document according](#page-57-2)

4 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

[C.1 Overview](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [C.2 Interface Tables](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53

[lease R22-11](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [D.1.1 Added Specification Items in R22-11](#page-53-2) . . . . . . . . . . . . . . . 54 [D.1.2 Changed Specification Items in R22-11](#page-57-0) . . . . . . . . . . . . . 58 [D.1.3 Deleted Specification Items in R22-11](#page-57-1) . . . . . . . . . . . . . . 58

[to AUTOSAR Release 23-11](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . . . . 58 [D.2.1 Added Specification Items in R23-11](#page-57-3) . . . . . . . . . . . . . . . 58 [D.2.2 Changed Specification Items in R23-11](#page-57-4) . . . . . . . . . . . . . 58 [D.2.3 Deleted Specification Items in R23-11](#page-58-0) . . . . . . . . . . . . . . 59

<span id="page-4-0"></span>**1 Introduction and functional overview**

Firewall.

Intrusion Prevention Systems.

This specification describes the functionality and services for the functional cluster

The FC Firewall manages and configures the host-based firewall on the ECU where the Adaptive Platform is deployed on. To this end, the FC Firewall configures the underlying Firewall engine according to the Firewall Rule configuration deployed with the manifests. Additionally, the FC Firewall offers interfaces to adapt the Firewall rule configuration during runtime, e.g. to adapt for different vehicle contexts or to support

5 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

**Acronym: Description:**

<span id="page-5-1"></span>**2.1 Acronyms**

<span id="page-5-2"></span>**2.2 Abbreviations**

**Abbreviation: Description:**

<span id="page-5-15"></span><span id="page-5-14"></span>IdsM IDS Manager IdsR IDS Reporter IP Internet Protocol SEv Security Event

<span id="page-5-7"></span>DDS Data Distribution Service

<span id="page-5-13"></span><span id="page-5-8"></span>DoIP Diagnostics over IP IDS Intrusion Detection System

<span id="page-5-9"></span>DDS-RTPS DDS Real-Time Publish Subscribe Protocol

<span id="page-5-16"></span><span id="page-5-6"></span>SOME/IP Service oriented Middleware over IP TCP Transmission control protocol UCM Update & Configuration Management

<span id="page-5-12"></span>UDP User datagram protocol

wall module that are not included in the [\[1,](#page-6-3) AUTOSAR glossary].

<span id="page-5-4"></span>zones). FC Firewall Abbreviation for the Functional Cluster Firewall.

network packet).

pattern match.

pattern match.

The glossary below includes acronyms and abbreviations relevant to the FC Fire-

Firewall An automotive Ethernet firewall is a network security device that monitors

<span id="page-5-3"></span>Firewall Rule Pattern of expected values for a network packet together with an associated

<span id="page-5-5"></span>Firewall State The Firewall State reflects the current state of the vehicle (e.g. driving, in a

<span id="page-5-10"></span>current vehicle state is active. Allowlist Collection of Firewall Rules where the network packet is allowed in case of a

<span id="page-5-11"></span>Blocklist Collection of Firewall Rules where the network packet is blocked in case of a

<span id="page-5-17"></span>OSI Layer Network layer according to the ISO OSI model as specified in ISO/IEC 7498. **Table 2.1: Acronyms used in the scope of this Document**

**Table 2.2: Abbreviations used in the scope of this Document**

6 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

incoming and outgoing network traffic and grants or rejects network access between two or more Electronic Control Units (ECU) or between network zones (e.g. vehicle domain (ADAS, infotainment, diagnostics etc), trusted/non-trusted

action in case a network packet matches the pattern (e.g., block or allow the

diagnostic session, ...) and can be set by a user application. Based on the currently active Firewall State, a specific set of [Firewall Rule](#page-5-3)s matching the

This document provides the software specification for the [FC Firewall](#page-5-4). The follow-

• **RS\_Firewall** [\[2\]](#page-6-4): Requirement specification of the AUTOSAR firewall on Founda-

• **TPS\_ManifestSpecification** [\[3\]](#page-6-5): Specification of the Adaptive AUTOSAR Meta-

<span id="page-6-0"></span>**3 Related documentation**

ing document complement this specification:

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Firewall

AUTOSAR\_AP\_SWS\_Core

<span id="page-6-8"></span>[6] IEEE Standard for Ethernet

<https://www.iso.org>

<span id="page-6-9"></span>[7] SOME/IP Protocol Specification

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-6-7"></span>[5] Explanation of Adaptive Platform Software Architecture

<https://ieeexplore.ieee.org/document/7428776>

<span id="page-6-10"></span>[8] SOME/IP Service Discovery Protocol Specification

<span id="page-6-11"></span>[9] DDS Interoperability Wire Protocol, Version 2.2 <http://www.omg.org/spec/DDSI-RTPS/2.2>

<span id="page-6-2"></span>**3.2 Further applicable specification**

AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-6-12"></span>[10] Road vehicles – Diagnostic communication over Internet Protocol (DoIP) – Part 2: Network and transport layer requirements and services (Release 2019-12)

AUTOSAR provides a core specification [\[4\]](#page-6-6) which is also applicable for the [FC Fire](#page-5-4)[wall](#page-5-4). The chapter "General requirements for all FunctionalClusters" of this specifica-

7 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-6-6"></span>[4] Specification of Adaptive Platform Core

AUTOSAR\_AP\_EXP\_SWArchitecture

AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-6-4"></span>[2] Requirements on Firewall

<span id="page-6-5"></span>[3] Specification of Manifest

Model, including the modeling of the [FC Firewall](#page-5-4).

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

tion level.

<span id="page-6-3"></span>[1] Glossary

tion shall be considered as an additional and required specification for implementation

8 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

of the [FC Firewall](#page-5-4).

<span id="page-8-0"></span>**4 Constraints and assumptions**

• Firewall rule (de-)activation during runtime

9 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-8-1"></span>**4.1 Known limitations**

Features not supported for this release:

• Support for OEM-defined SEVs

<span id="page-9-0"></span>**5 Dependencies to other Functional Clusters**

lists the interfaces required by Firewall.

*Interface Functional Cluster Purpose*

daemon-based

+ ReportEvent()

<span id="page-9-3"></span>daemon-based

*Functional Cluster Interface Purpose*

within the AUTOSAR Adaptive Platform.

Intrusion Detection System Manager

<span id="page-9-1"></span>**5.1 Provided Interfaces**

<span id="page-9-2"></span>**5.2 Required Interfaces**

provided in [\[5\]](#page-6-7).

No provided interfaces

This chapter provides an overview of the dependencies to other Functional Clusters in the AUTOSAR Adaptive Platform. Section [5.1](#page-9-1) ["Provided Interfaces"](#page-9-1) lists the interfaces provided by Firewall to other Functional Clusters. Section [5.2](#page-9-2) ["Required Interfaces"](#page-9-2)

A detailed technical architecture documentation of the AUTOSAR Adaptive Platform is

**Table 5.1: Interfaces provided to other Functional Clusters**

«aapFunctionalCluster» Firewall

**Figure 5.1: Interfaces required by Firewall from other Functional Clusters**

Figure [5.1](#page-9-3) shows the interfaces required by Firewall from other Functional Clusters

**Table 5.2: Interfaces required from other Functional Clusters**

10 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

«use» «use»

«aapInternal» TCP/IP Stack

Operating System

EventReporter The Firewall uses this interface to report standardized security events.

«aapPortInterface,aapAPI» EventReporter

«aapFunctionalCluster» Intrusion Detection System Manager

[\[AP\\_SWS\\_Fw\\_30005\]](#page-14-3) [\[AP\\_SWS\\_Fw\\_30006\]](#page-15-1) [\[AP\\_SWS\\_Fw\\_30007\]](#page-15-2) [\[AP\\_SWS\\_Fw\\_30008\]](#page-15-3) [\[AP\\_SWS\\_Fw\\_30009\]](#page-15-4) [\[AP\\_SWS\\_Fw\\_30010\]](#page-15-5)

[\[AP\\_SWS\\_Fw\\_30015\]](#page-17-1) [\[AP\\_SWS\\_Fw\\_30016\]](#page-17-2) [\[AP\\_SWS\\_Fw\\_30017\]](#page-17-3) [\[AP\\_SWS\\_Fw\\_30018\]](#page-17-4) [\[AP\\_SWS\\_Fw\\_30019\]](#page-18-1) [\[AP\\_SWS\\_Fw\\_30020\]](#page-18-2) [\[AP\\_SWS\\_Fw\\_30021\]](#page-18-3) [\[AP\\_SWS\\_Fw\\_30022\]](#page-18-4) [\[AP\\_SWS\\_Fw\\_30023\]](#page-18-5) [\[AP\\_SWS\\_Fw\\_30024\]](#page-19-2) [\[AP\\_SWS\\_Fw\\_30025\]](#page-19-3) [\[AP\\_SWS\\_Fw\\_30026\]](#page-19-4)

[\[AP\\_SWS\\_Fw\\_31001\]](#page-14-5) [\[AP\\_SWS\\_Fw\\_31002\]](#page-14-6)

[\[AP\\_SWS\\_Fw\\_40008\]](#page-21-6) [\[AP\\_SWS\\_Fw\\_40009\]](#page-22-1) [\[AP\\_SWS\\_Fw\\_40010\]](#page-22-2) [\[AP\\_SWS\\_Fw\\_40011\]](#page-22-3) [\[AP\\_SWS\\_Fw\\_40012\]](#page-22-4) [\[AP\\_SWS\\_Fw\\_80001\]](#page-33-3) [\[AP\\_SWS\\_Fw\\_81001\]](#page-33-4) [\[AP\\_SWS\\_Fw\\_81002\]](#page-33-5) [\[AP\\_SWS\\_Fw\\_82001\]](#page-34-2) [\[AP\\_SWS\\_Fw\\_82002\]](#page-34-3) [\[AP\\_SWS\\_Fw\\_82003\]](#page-35-0) [\[AP\\_SWS\\_Fw\\_82004\]](#page-35-1) [\[AP\\_SWS\\_Fw\\_82005\]](#page-35-2) [\[AP\\_SWS\\_Fw\\_82006\]](#page-36-1) [\[AP\\_SWS\\_Fw\\_82007\]](#page-36-2) [\[AP\\_SWS\\_Fw\\_82008\]](#page-36-3)

[\[AP\\_SWS\\_Fw\\_60003\]](#page-29-1) [\[AP\\_SWS\\_Fw\\_60004\]](#page-29-2) [\[AP\\_SWS\\_Fw\\_60005\]](#page-30-0) [\[AP\\_SWS\\_Fw\\_60006\]](#page-30-1) [\[AP\\_SWS\\_Fw\\_60007\]](#page-30-2) [\[AP\\_SWS\\_Fw\\_60008\]](#page-30-3) [\[AP\\_SWS\\_Fw\\_60009\]](#page-30-4) [\[AP\\_SWS\\_Fw\\_60010\]](#page-31-0) [\[AP\\_SWS\\_Fw\\_60011\]](#page-31-1) [\[AP\\_SWS\\_Fw\\_60012\]](#page-31-2) [\[AP\\_SWS\\_Fw\\_60013\]](#page-31-3) [\[AP\\_SWS\\_Fw\\_60014\]](#page-31-4) [\[AP\\_SWS\\_Fw\\_60015\]](#page-31-5) [\[AP\\_SWS\\_Fw\\_60016\]](#page-31-6) [\[AP\\_SWS\\_Fw\\_60017\]](#page-31-7) [\[AP\\_SWS\\_Fw\\_60018\]](#page-31-8) [\[AP\\_SWS\\_Fw\\_60019\]](#page-32-0) [\[AP\\_SWS\\_Fw\\_60020\]](#page-24-1) [\[AP\\_SWS\\_Fw\\_60021\]](#page-25-0) [\[AP\\_SWS\\_Fw\\_60022\]](#page-25-1) [\[AP\\_SWS\\_Fw\\_60023\]](#page-25-2) [\[AP\\_SWS\\_Fw\\_60024\]](#page-26-0) [\[AP\\_SWS\\_Fw\\_60025\]](#page-26-1) [\[AP\\_SWS\\_Fw\\_60026\]](#page-26-2) [\[AP\\_SWS\\_Fw\\_60027\]](#page-27-0) [\[AP\\_SWS\\_Fw\\_60028\]](#page-27-1) [\[AP\\_SWS\\_Fw\\_60029\]](#page-27-2) [\[AP\\_SWS\\_Fw\\_60030\]](#page-28-1) [\[AP\\_SWS\\_Fw\\_60031\]](#page-28-2) [\[AP\\_SWS\\_Fw\\_61000\]](#page-23-2)

[\[AP\\_SWS\\_Fw\\_30011\]](#page-15-6)

[\[AP\\_SWS\\_Fw\\_30014\]](#page-16-4)

[\[AP\\_SWS\\_Fw\\_40003\]](#page-20-4)

The following tables reference the requirements specified in [\[2\]](#page-6-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

<span id="page-10-3"></span>**[FO\_RS\_Fw\_00001]** Stateless filtering of network traffic [\[AP\\_SWS\\_Fw\\_30003\]](#page-14-1) [\[AP\\_SWS\\_Fw\\_30004\]](#page-14-2)

<span id="page-10-4"></span>**[FO\_RS\_Fw\_00002]** Stateful filtering of network traffic [\[AP\\_SWS\\_Fw\\_30012\]](#page-16-2) [\[AP\\_SWS\\_Fw\\_30013\]](#page-16-3)

<span id="page-10-6"></span>**[FO\_RS\_Fw\_00004]** Allow list and block list configuration [\[AP\\_SWS\\_Fw\\_40001\]](#page-20-2) [\[AP\\_SWS\\_Fw\\_40002\]](#page-20-3)

<span id="page-10-2"></span>**[FO\_RS\_Fw\_00005]** Rule-Based filtering of network traffic [\[AP\\_SWS\\_Fw\\_30001\]](#page-13-2) [\[AP\\_SWS\\_Fw\\_30002\]](#page-14-4)

<span id="page-10-8"></span><span id="page-10-7"></span>**[FO\_RS\_Fw\_00006]** Rate Limiting [\[AP\\_SWS\\_Fw\\_40004\]](#page-21-2) [\[AP\\_SWS\\_Fw\\_40005\]](#page-21-3) **[FO\_RS\_Fw\_00007]** State-dependent Filtering [\[AP\\_SWS\\_Fw\\_40006\]](#page-21-4) [\[AP\\_SWS\\_Fw\\_40007\]](#page-21-5)

<span id="page-10-9"></span>**[FO\_RS\_Fw\_00008]** Raising of security Alerts [\[AP\\_SWS\\_Fw\\_60001\]](#page-24-0) [\[AP\\_SWS\\_Fw\\_60002\]](#page-28-0)

<span id="page-10-1"></span>**[FO\_RS\_Fw\_00010]** Initialization of the Firewall [\[AP\\_SWS\\_Fw\\_00001\]](#page-13-3) [\[AP\\_SWS\\_Fw\\_00002\]](#page-13-4)

**Table 6.1: RequirementsTracing**

11 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

<span id="page-10-0"></span>**6 Requirements Tracing**

<span id="page-10-5"></span>**[FO\_RS\_Fw\_00003]** Deep Packet Inspection of network traffic

<span id="page-11-0"></span>**7 Functional specification**

case), the firewall carries out a default action.

Network packet

Network packet pattern

Network packet pattern

The [FC Firewall](#page-5-4) serves as a management cluster that abstracts the underlying firewall engine and configures it according to the firewall filter rules provided by the manifests. The actual filtering of the network traffic is carried out by the firewall engine, which can be realized in different ways on different levels, e.g. by inspecting traffic within the TCP/IP stack provided by the operating system, by leveraging hardware inspection capabilities and performing the inspection on hardware level or by inspecting different aspects on different layers and perform deep packet inspection at higher level closer to the application, for instance. The functional cluster firewall does not mandate a specific solution but lets the implementer choose the best solution for their use-case.

The general behaviour of a firewall can be described as follows: The [FC Firewall](#page-5-4) manages a list of expected network packet patterns, where each pattern is associated with a respective action (e.g. allow or block the network packet). The combination of network packet pattern and action is called a [FirewallRule](#page-41-0). For every network packet that passes the network stack (ingress and egress), the firewall compares the network packet against the list of patterns. In case of a pattern match, the firewall carries out the action associated with the pattern. If no pattern matches (no-match

#1 Network packet pattern Firewall action

#2 Firewall action

Pattern match

#3 Firewall action

**Figure 7.1: Pattern matching mechanism**

The [FirewallRule](#page-41-0)s are deployed to the Machine via the Machine Manifest. The [FC Firewall](#page-5-4) uses these [FirewallRule](#page-41-0)s to configure the underlying firewall en-

12 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

Pattern no-match

Default Firewall action

<span id="page-11-1"></span>**7.1 Architecture Overview**

Firewall State

application

gine. The [FirewallRule](#page-41-0)s are generally static, but the [FC Firewall](#page-5-4) offers a mechanism to dynamically enable/disable [FirewallRule](#page-41-0)s during runtime: The [FC Fire](#page-5-4)[wall](#page-5-4) offers an API to set the [Firewall State](#page-5-5) to allow for dynamic firewall behaviour based on the current vehicle state (e.g. driving, parking, in a diagnostic session). More details can be found in Section [7.4.3.](#page-21-1) Furthermore, the [FC Firewall](#page-5-4) supports also the intrusion detection system by raising security events. The architecture of the FC

> Provides firewall configuration

**Figure 7.2: Architecture of the FC Firewall**

• Sec. [7.3](#page-13-1) describes the network packet inspection, i.e. the pattern-matching part

• Sec. [7.4](#page-20-0) describes the filtering aspect of the Firewall, i.e. which actions to carry out in case of a pattern match. This section also contains the use-cases of rate

• Sec. [7.5](#page-22-0) describes the management of Firewall rules, i.e., how to add/re-

13 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

Firewall can hence be represented as

Machine Manifest Filter rule Filter rule Filter rule

This chapter is structured as follows:

of the FirewallRules

• Sec. [7.2](#page-13-0) describes the lifecycle of the FC Firewall

limiting and filtering based on the vehicle state

move/change rules and (de-)activate rules during runtime

• Sec. [7.6](#page-23-0) describes the security events raised by the Firewall

AUTOSAR AP R23-11

FC Firewall

IdsM OEM

Configures firewall engine

Raise SEvs

Firewall Engine

<span id="page-13-0"></span>**7.2 Functional cluster life-cycle**

<span id="page-13-1"></span>**7.3 Network packet inspection**

firewall.

*[Fw\\_00010\)](#page-10-1)*

tion can initialize and deinitialize the [FC Firewall](#page-5-4).

sary to communicate with applications.c*[\(FO\\_RS\\_Fw\\_00010\)](#page-10-1)*

core::Initialize or after ara::core::Deinitialize.

[wallRule](#page-41-0)s in the configured order until the first pattern match.

packet payload based on offset and expected value

The firewall supports different filtering mechanisms:

against statically defined values

Using ara::core::Initialize and ara::core::Deinitialize, the applica-

<span id="page-13-3"></span>**[AP\_SWS\_Fw\_00001]** dWhen ara::core::Initialize is called, the [FC Fire](#page-5-4)[wall](#page-5-4) shall read in the manifest information and prepare the access structures neces-

Access structures may encompass the communication channel between the application process and the stack process (if there is any) or other resource required by the

<span id="page-13-4"></span>**[AP\_SWS\_Fw\_00002]** dWhen ara::core::Deinitialize is called, the [FC](#page-5-4) [Firewall](#page-5-4) shall close all acquired handles and free all access structures.c*[\(FO\\_RS\\_-](#page-10-1)*

Applications are expected not to call any API of the [FC Firewall](#page-5-4) before ara::

The [FC Firewall](#page-5-4) manages a list of firewall rules, which consist of an expected network packet pattern and actions to be carried out in case of a pattern match. The firewall rules are modeled as [FirewallRule](#page-41-0)s in the AUTOSAR methodology. For every network packet that passes the network stack, the firewall compares the network packet with all configured expected patterns and carries out the action associated with the [FirewallRule](#page-41-0) in case of a pattern match. The [FirewallRule](#page-41-0)s are ordered based on the Metamodel configuration and the firewall shall iterate through the [Fire-](#page-41-0)

<span id="page-13-2"></span>**[AP\_SWS\_Fw\_30001]** dThe firewall shall inspect every network packet and compare it against the ordered list of expected patterns defined in [FirewallRule](#page-41-0)s. In case of a pattern match, the firewall stops with the comparison against the expected patterns and carries out the action associated with the matching rule.c*[\(FO\\_RS\\_Fw\\_00005\)](#page-10-2)*

• **Stateless filtering:** Inspection of field values (e.g. header fields) and comparison

• **Stateful filtering:** Filtering on specific aspects of the stateful nature of the underlying protocol (e.g. allowed state transitions, number of open connections)

• **Deep packet inspection:** Inspection of application layer protocols (e.g. SOME/IP, DDS, DoIP). This can also include generic inspection of the network

14 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

The possible actions in case of a pattern match are described in Sec. [7.4.](#page-20-0)

The firewall performs the inspection on the complete network packet. Hence, the pattern description is comprised of expected patterns for different protocols. This is modeled by individual configuration parts for every OSI Layer ([DataLinkLayerRule](#page-39-1), [NetworkLayerRule](#page-46-0), [TransportLayerRule](#page-49-0) etc.) that are aggregated by [Fire-](#page-41-0)

<span id="page-14-5"></span>**[AP\_SWS\_Fw\_31001]** dFor ingress traffic, only [FirewallRule](#page-41-0)s that are referenced by [FirewallRuleProps](#page-42-0).[matchingIngressRule](#page-42-1) shall be considered for network

<span id="page-14-6"></span>**[AP\_SWS\_Fw\_31002]** dFor egress traffic, only [FirewallRule](#page-41-0)s that are referenced by [FirewallRuleProps](#page-42-0).[matchingEgressRule](#page-42-2) shall be considered for network

<span id="page-14-4"></span>**[AP\_SWS\_Fw\_30002]** dA [FirewallRule](#page-41-0) is considered a match if all aggregated [DataLinkLayerRule](#page-39-1)s, [NetworkLayerRule](#page-46-0)s, [TransportLayerRule](#page-49-0)s, [SomeipProtocolRule](#page-47-0)s, [SomeipSdRule](#page-48-0)s, [DdsRule](#page-39-2)s, [DoIpRule](#page-40-0)s and [Payload-](#page-46-1)[BytePatternRule](#page-46-1)s generate a match for their respective protocol.c*[\(FO\\_RS\\_Fw\\_-](#page-10-2)*

For stateless packet inspection, the firewall inspects the network protocol headers up

<span id="page-14-1"></span>**[AP\_SWS\_Fw\_30003]** dThe firewall shall compare the expected values defined in [DataLinkLayerRule](#page-39-1) of every FirewallRule against the header fields in the network packet. If all values match, the [DataLinkLayerRule](#page-39-1) is considered a match. Other-

<span id="page-14-2"></span>**[AP\_SWS\_Fw\_30004]** dThe firewall shall compare the expected values defined in [NetworkLayerRule](#page-46-0) of every FirewallRule against the header fields in the network packet. If all values match, the [NetworkLayerRule](#page-46-0) is considered a match. Otherwise

<span id="page-14-3"></span>**[AP\_SWS\_Fw\_30005]** dThe firewall shall compare the expected values defined in [TransportLayerRule](#page-49-0) of every FirewallRule against the header fields in the network packet. If all values match, the [TransportLayerRule](#page-49-0) is considered a match. Otherwise the [TransportLayerRule](#page-49-0) is considered a no-matchc*[\(FO\\_RS\\_Fw\\_00001\)](#page-10-3)*

The firewall shall only inspect the parameters that were configured within a [Fire](#page-41-0)[wallRule](#page-41-0). Parameters that are available within the Metamodel but are not configured

In some cases, it is useful to not limit the expected pattern to specific values, but to also allow for values to be in a specific range. Ranges can either be defined by subnets (e.g. for MAC and IP addresses) or by defining the minimal and maximal value of the

15 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

wise the [DataLinkLayerRule](#page-39-1) is considered a no-matchc*[\(FO\\_RS\\_Fw\\_00001\)](#page-10-3)*

the [NetworkLayerRule](#page-46-0) is considered a no-matchc*[\(FO\\_RS\\_Fw\\_00001\)](#page-10-3)*

[wallRule](#page-41-0)s in the AUTOSAR Metamodel.

traffic inspection.c*[\(FO\\_RS\\_Fw\\_00005\)](#page-10-2)*

traffic inspection.c*[\(FO\\_RS\\_Fw\\_00005\)](#page-10-2)*

<span id="page-14-0"></span>**7.3.1 Stateless packet inspection**

to OSI layer 4 and compares them against expected values.

*[00005\)](#page-10-2)*

shall be ignored.

parameter (e.g. for ports).

<span id="page-15-1"></span>**[AP\_SWS\_Fw\_30006]** dIf a [DataLinkLayerRule](#page-39-1) defines a subnet by means of [DataLinkLayerRule](#page-39-1).[sourceMacAddressMask](#page-39-3) or [DataLinkLayerRule](#page-39-1).[desti](#page-39-4)[nationMacAddressMask](#page-39-4), all addresses within the network packet that fall within this subnet are considered a match for this [DataLinkLayerRule](#page-39-1)c*[\(FO\\_RS\\_Fw\\_00001\)](#page-10-3)*

<span id="page-15-2"></span>**[AP\_SWS\_Fw\_30007]** dIf an [Ipv4Rule](#page-43-0) defines a subnet by means of [Ipv4Rule](#page-43-0)[.](#page-44-0) [sourceNetworkMask](#page-44-0) or [Ipv4Rule](#page-43-0).[destinationNetworkMask](#page-43-1), all addresses within the network packet that fall within this subnet are considered a match for this

<span id="page-15-3"></span>**[AP\_SWS\_Fw\_30008]** dIf an [Ipv6Rule](#page-44-1) defines a subnet by means of [Ipv6Rule](#page-44-1)[.](#page-45-0) [sourceNetworkMask](#page-45-0) or [Ipv6Rule](#page-44-1).[destinationNetworkMask](#page-44-2), all addresses within the network packet that fall within this subnet are considered a match for this

<span id="page-15-4"></span>**[AP\_SWS\_Fw\_30009]** dIf an [Ipv4Rule](#page-43-0) defines a range by means of [Ipv4Rule](#page-43-0)[.](#page-44-3) [ttlMin](#page-44-3) and [Ipv4Rule](#page-43-0).[ttlMax](#page-44-4), all values within the network packet that fall within this range (including the minimal and maximal value) are considered a match for this

<span id="page-15-5"></span>**[AP\_SWS\_Fw\_30010]** dIf a [TransportLayerRule](#page-49-0) defines a range by means of [TransportLayerRule](#page-49-0).[minSourcePortNumber](#page-50-0) and [TransportLayerRule](#page-49-0)[.](#page-50-1) [maxSourcePortNumber](#page-50-1) or by means of [TransportLayerRule](#page-49-0).[minDestina](#page-50-2)[tionPortNumber](#page-50-2) and [TransportLayerRule](#page-49-0).[maxDestinationPortNumber](#page-50-3), all values within the network packet that fall within this range (including the minimal and maximal value) are considered a match for this [TransportLayerRule](#page-49-0)c*[\(FO\\_RS\\_-](#page-10-3)*

The firewall shall also be able to verify if the checksum of the respective protocol is

<span id="page-15-6"></span>**[AP\_SWS\_Fw\_30011]** dIf [Ipv4Rule](#page-43-0).[checksumVerification](#page-43-2), [IcmpRule](#page-43-3).[check](#page-43-4)[sumVerification](#page-43-4) or [TransportLayerRule](#page-49-0).[checksumVerification](#page-49-1) is set to true, the firewall shall check if the checksum field for the respective protocol is available in the network packet. If the checksum is available, the respective [Ipv4Rule](#page-43-0), [IcmpRule](#page-43-3) or [TransportLayerRule](#page-49-0) is considered a match.c*[\(FO\\_RS\\_Fw\\_00001\)](#page-10-3)*

For stateless packet inspection, the [FC Firewall](#page-5-4) natively supports the modeled protocols Ethernet, IPv4, IPv6, ICMP, TCP and UDP. Additional protocols can be added

**EtherType inspection:** Many protocols can already be identified on data link layer by means of the EtherType (as defined in IEEE 802.3 [\[6\]](#page-6-8)). These protocols can therefore be blocked by the [FC Firewall](#page-5-4) by configuring [DataLinkLayerRule](#page-39-1).[ether-](#page-39-5)[Type](#page-39-5) within a [FirewallRule](#page-41-0). Examples for protocols that can be identified based on

16 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

[Ipv4Rule](#page-43-0)c*[\(FO\\_RS\\_Fw\\_00001\)](#page-10-3)*

[Ipv6Rule](#page-44-1)c*[\(FO\\_RS\\_Fw\\_00001\)](#page-10-3)*

[Ipv4Rule](#page-43-0)c*[\(FO\\_RS\\_Fw\\_00001\)](#page-10-3)*

<span id="page-15-0"></span>**7.3.1.1 Inspection of not modeled protocols**

EtherTypes can be found in Table [7.1.](#page-16-5)

*[Fw\\_00001\)](#page-10-3)*

by two mechanisms:

valid.

<span id="page-16-5"></span>*EtherType Protocol*

0x88E5 MACsec

<span id="page-16-0"></span>**7.3.2 Stateful packet inspection**

<span id="page-16-1"></span>**7.3.3 Deep packet inspection**

inspection of the following protocols:

• [SOME/IP](#page-5-6) (including SOME/IP-SD)

0x0806 Address Resolution protocol over IPv4 (ARP)

Elimination for Reliability)

connections and perform checks against the TCP statemachine.

0x88F7 Precision Time Protocol (PTP) over IEEE 802.3 Ethernet

0xF1C1 Redundancy Tag (as defined in IEEE 802.1CB Frame Replication and

**Table 7.1: EtherType examples**

**Generic inspection based on byte pattern:** The [FC Firewall](#page-5-4) supports generic inspection of network packets based on expected byte-values at given offsets. This feature is specified in Sec. [7.3.3.4](#page-19-1) and allows for detailed inspection of protocols that

In stateful packet inspection, the [FC Firewall](#page-5-4) takes into account the stateful nature of TCP and performs additional checks to identify timeouts, limit the number of open

<span id="page-16-2"></span>**[AP\_SWS\_Fw\_30012]** dIf the parameter [TcpRule](#page-49-2).[timeoutCheck](#page-49-3) is set, the firewall shall store the time of the latest network packet for the respective communication peer. If the time between the latest and current network packet is smaller than the value of [TcpRule](#page-49-2).[timeoutCheck](#page-49-3), the [TcpRule](#page-49-2) is considered a match.c*[\(FO\\_RS\\_Fw\\_00002\)](#page-10-4)*

<span id="page-16-3"></span>**[AP\_SWS\_Fw\_30013]** dIf the parameter [TcpRule](#page-49-2).[numberOfParallelTcpSes](#page-49-4)[sions](#page-49-4) is set, the firewall shall keep track of the number of open TCP connections. If a network packet wants to open a new TCP session and the number of open TCP sessions including the newly opened TCP session is smaller than [TcpRule](#page-49-2).[numberOf-](#page-49-4)[ParallelTcpSessions](#page-49-4), the [TcpRule](#page-49-2) is considered a match.c*[\(FO\\_RS\\_Fw\\_00002\)](#page-10-4)*

<span id="page-16-4"></span>**[AP\_SWS\_Fw\_30014]** dIf the parameter [TcpRule](#page-49-2).[stateManagementBase](#page-49-5)[dOnTcpFlags](#page-49-5) is set to true, the firewall shall check whether the network packet wants to perform an allowed TCP state transition according to RFC 793. If this state

The firewall also supports inspection of application layer protocols to perform deep packet inspection of network packets. To this end, the firewall supports deep packet

17 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

transition is allowed, the [TcpRule](#page-49-2) is considered a match.c*[\(FO\\_RS\\_Fw\\_00002\)](#page-10-4)*

are not modeled within the [FC Firewall](#page-5-4) as well as inspection of payload data.

0x22EA Stream Reservation Protocol (SRP) 0x22F0 Audio Video Transport Protocol (AVTP)

• [DDS](#page-5-7)

• [DoIP](#page-5-8)

<span id="page-17-0"></span>**7.3.3.1 SOME/IP**

individual services.

*[\(FO\\_RS\\_Fw\\_00003\)](#page-10-5)*

• Generic deep packet inspection

network packet a valid [FirewallRule](#page-41-0) exists.

ered a no-matchc*[\(FO\\_RS\\_Fw\\_00003\)](#page-10-5)*

For [SOME/IP](#page-5-6) [\[7\]](#page-6-9) the inspection focuses on the [SOME/IP](#page-5-6) header fields. The header fields also include service-specific information like Service ID, Method ID etc., so the deep packet inspection of [SOME/IP](#page-5-6) packets can be used to perform access control to

It is possible that multiple [SOME/IP](#page-5-6) messages are transported within one TCP frame. Within the [FC Firewall](#page-5-4) metamodel, every [FirewallRule](#page-41-0) can aggregate at most one [SOME/IP](#page-5-6) message. If a network packet contains more than one [SOME/IP](#page-5-6) message, the [FC Firewall](#page-5-4) has thus to check that for every [SOME/IP](#page-5-6) message within the

<span id="page-17-1"></span>**[AP\_SWS\_Fw\_30015]** dIf the network packet to be inspected contains one or multiple [SOME/IP](#page-5-6) messages, the [FC Firewall](#page-5-4) shall find the subset of [FirewallRule](#page-41-0)s, where the respective [DataLinkLayerRule](#page-39-1), [NetworkLayerRule](#page-46-0) and [Transport-](#page-49-0)[LayerRule](#page-49-0) have provided a match and a [SomeipProtocolRule](#page-47-0) is aggregated.c

<span id="page-17-2"></span>**[AP\_SWS\_Fw\_30016]** dFor this subset, the [FC Firewall](#page-5-4) shall compare their expected values against the [SOME/IP](#page-5-6) header fields of the [SOME/IP](#page-5-6) messages in the network packet. If all values match and if for all [FirewallRule](#page-41-0)s the [Firewall-](#page-42-0)[RuleProps](#page-42-0).[action](#page-42-3) from the referenced [FirewallRuleProps](#page-42-0) is the same, the re-

Additionally, the [FC Firewall](#page-5-4) supports length verification, i.e. to check whether the TCP payload length matches the combined length of all included [SOME/IP](#page-5-6) messages

<span id="page-17-3"></span>**[AP\_SWS\_Fw\_30017]** dIf the parameter [SomeipProtocolRule](#page-47-0).[lengthVerifi](#page-47-1)[cation](#page-47-1) is set to true, the firewall shall compare the TCP payload size with the cumulative length of all included [SOME/IP](#page-5-6) messages. If both values match, the [SomeipPro](#page-47-0)[tocolRule](#page-47-0) is considered a match. Otherwise the [SomeipProtocolRule](#page-47-0) is consid-

The [FC Firewall](#page-5-4) also supports inspection of the [SOME/IP](#page-5-6) service discovery protocol [\[8\]](#page-6-10). Similar to regular [SOME/IP](#page-5-6) inspection, it is also possible to group multiple SOME/IP-SD messages within one network packet. Hence, the [FC Firewall](#page-5-4) implements a similar logic to inspect network packets with multiple SOME/IP-SD messages.

<span id="page-17-4"></span>**[AP\_SWS\_Fw\_30018]** dIf the network packet to be inspected contains one or multiple SOME/IP-SD messages, the [FC Firewall](#page-5-4) shall find the subset of [FirewallRule](#page-41-0)s,

18 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

spective [FirewallRule](#page-41-0)s are considered to be matches.c*[\(FO\\_RS\\_Fw\\_00003\)](#page-10-5)*

where the respective [DataLinkLayerRule](#page-39-1), [NetworkLayerRule](#page-46-0) and [Transport-](#page-49-0)[LayerRule](#page-49-0) have provided a match and a [SomeipSdRule](#page-48-0) is aggregated.c*[\(FO\\_RS\\_-](#page-10-5)*

<span id="page-18-1"></span>**[AP\_SWS\_Fw\_30019]** dFor this subset, the [FC Firewall](#page-5-4) shall compare their expected values against the SOME/IP-SD header fields of the SOME/IP-SD messages in the network packet. If all values match and if for all [FirewallRule](#page-41-0)s the [Fire](#page-42-0)[wallRuleProps](#page-42-0).[action](#page-42-3) from the referenced [FirewallRuleProps](#page-42-0) is the same, the respective [FirewallRule](#page-41-0)s are considered to be matches.c*[\(FO\\_RS\\_Fw\\_00003\)](#page-10-5)*

<span id="page-18-2"></span>**[AP\_SWS\_Fw\_30020]** dIf a [SomeipSdRule](#page-48-0) is aggregated in a [Firewall-](#page-41-0)[Rule](#page-41-0), the firewall shall compare the [SOME/IP](#page-5-6) header fields of all SOME/IP-SD messages within the network packet against the default values defined in PRS\_SOMEIPServiceDiscoveryProtocol [\[8\]](#page-6-10). If all values match, the [SomeipSdRule](#page-48-0) is considered a match. Otherwise the [SomeipSdRule](#page-48-0) is considered a no-matchc*[\(FO\\_-](#page-10-5)*

Similar to the stateless network packet inspection on lower layers, it is also possible to define ranges of allowed values by using minimal and maximal values. In case such a range is defined, all values from the network packet that fall within this range are a

<span id="page-18-3"></span>**[AP\_SWS\_Fw\_30021]** dIf a [SomeipSdRule](#page-48-0) defines a range by means of [SomeipS](#page-48-0)[dRule](#page-48-0).[minMinorVersion](#page-48-1) and [SomeipSdRule](#page-48-0).[maxMinorVersion](#page-48-2) or by means of [SomeipSdRule](#page-48-0).[minMajorVersion](#page-48-3) and [SomeipSdRule](#page-48-0).[maxMajorVersion](#page-48-4), all values within the network packet that fall within this range (including the minimal and maximal value) are considered a match for this [SomeipSdRule](#page-48-0)c*[\(FO\\_RS\\_Fw\\_00003\)](#page-10-5)*

Deep packet inspection of DDS messages is based on the DDS Interoperability Wire Protocol ([DDS-RTPS](#page-5-9) [\[9\]](#page-6-11)), which specifies the representation of DDS messages within network packets: [DDS-RTPS](#page-5-9) defines a packet format that consists of a RTPS header and multiple RTPS submessages that can be accumulated within one RTPS message. Additionally, DDS allows also for multiple RTPS messages within one TCP or UDP packet. In analogy to [SOME/IP](#page-5-6), the [FC Firewall](#page-5-4) allows only the configuration of a single RTPS header and submessage within a [FirewallRule](#page-41-0) and the [FC Firewall](#page-5-4)

<span id="page-18-4"></span>**[AP\_SWS\_Fw\_30022]** dIf the network packet to be inspected contains one or multiple DDSI-RTPS messages, the [FC Firewall](#page-5-4) shall find the subset of [FirewallRule](#page-41-0)s, where the respective [DataLinkLayerRule](#page-39-1), [NetworkLayerRule](#page-46-0) and [Transport-](#page-49-0)[LayerRule](#page-49-0) have provided a match and a [DdsRule](#page-39-2) is aggregated.c*[\(FO\\_RS\\_Fw\\_-](#page-10-5)*

<span id="page-18-5"></span>**[AP\_SWS\_Fw\_30023]** dFor this subset, the [FC Firewall](#page-5-4) shall compare their expected values against the fields of the DDS-RTPS messages and submessages in the

19 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

has hence to compare the network packet against all configured RTPS rules.

*[Fw\\_00003\)](#page-10-5)*

*[RS\\_Fw\\_00003\)](#page-10-5)*

<span id="page-18-0"></span>**7.3.3.2 DDS**

*[00003\)](#page-10-5)*

match

network packet. If all values match and if for all [FirewallRule](#page-41-0)s the [Firewall-](#page-42-0)[RuleProps](#page-42-0).[action](#page-42-3) from the referenced [FirewallRuleProps](#page-42-0) is the same, the re-

The [FC Firewall](#page-5-4) supports deep packet inspection of [DoIP](#page-5-8) messages [\[10\]](#page-6-12), where the firewall inspects the [DoIP](#page-5-8) header as well as parts of the payload (DoIP source/destination address, UDS services). The [FC Firewall](#page-5-4) does not, however, perform deep packet inspection of the UDS protocol, i.e., inspection on the level of individual DIDs, RIDs etc. Nevertheless, these kind of checks are still possible to implement by means

<span id="page-19-2"></span>**[AP\_SWS\_Fw\_30024]** dThe firewall shall compare the expected values defined in [DoIpRule](#page-40-0) of every [FirewallRule](#page-41-0) against the [DoIP](#page-5-8) header fields in the network packet. If all values match, the [DoIpRule](#page-40-0) is considered a match. Otherwise the

Similar to the stateless network packet inspection on lower layers, it is also possible to define ranges of allowed values by using minimal and maximal values. In case such a range is defined, all values from the network packet that fall within this range are a

<span id="page-19-3"></span>**[AP\_SWS\_Fw\_30025]** dIf a [DoIpRule](#page-40-0) defines a range by means of [DoIpRule](#page-40-0)[.](#page-41-1) [sourceMinAddress](#page-41-1) and [DoIpRule](#page-40-0).[sourceMaxAddress](#page-41-2) or by means of [DoIpRule](#page-40-0).[destinationMinAddress](#page-41-3) and [DoIpRule](#page-40-0).[destinationMaxAddress](#page-40-1), all values within the network packet that fall within this range (including the minimal and

The [FC Firewall](#page-5-4) allows for generic inspection of the network packets (e.g. to perform payload inspection or to inspect protocols that are not natively supported by the firewall). To this end, every [FirewallRule](#page-41-0) can aggregate multiple [Payload-](#page-46-1)[BytePatternRule](#page-46-1)s, which specify the expected byte values at a specific offset within

<span id="page-19-4"></span>**[AP\_SWS\_Fw\_30026]** dThe firewall shall compare the expected values defined in the [PayloadBytePatternRule](#page-46-1)s of every [FirewallRule](#page-41-0) against the values at the specified offsets in the network packet. If all values match, the [PayloadBytePat-](#page-46-1)

20 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

maximal value) are considered a match for this [DoIpRule](#page-40-0)c*[\(FO\\_RS\\_Fw\\_00003\)](#page-10-5)*

spective [FirewallRule](#page-41-0)s are considered to be matches.c*[\(FO\\_RS\\_Fw\\_00003\)](#page-10-5)*

of the generic inspection feature described in Sec. [7.3.3.4.](#page-19-1)

[DoIpRule](#page-40-0) is considered a no-matchc*[\(FO\\_RS\\_Fw\\_00003\)](#page-10-5)*

[ternRule](#page-46-1)s are considered matches.c*[\(FO\\_RS\\_Fw\\_00003\)](#page-10-5)*

<span id="page-19-0"></span>**7.3.3.3 DoIP**

match

<span id="page-19-1"></span>**7.3.3.4 Generic inspection**

the network packet.

After describing the rule-based network packet inspection process based on patternmatching in chapter [7.3,](#page-13-1) this chapter specifies the associated filtering mechanisms supported by the [FC Firewall](#page-5-4). Section [7.4.1](#page-20-1) describes the pattern-matching-based filtering approach using [Allowlist](#page-5-10)s and [Blocklist](#page-5-11)s, section [7.4.2](#page-21-0) specifies the rate limiting feature of the [FC Firewall](#page-5-4) and section [7.4.3](#page-21-1) outlines the state-dependent

Firewalls can generally be categorized into two groups: [Allowlist](#page-5-10) and [Blocklist](#page-5-11) firewalls. In an [Allowlist](#page-5-10) firewall, all network traffic that is allowed to pass the firewall is specified (i.e. patterns are defined), all network packets without a matching pattern are blocked. [Blocklist](#page-5-11) firewalls implement the inverse approach: Only explicitly defined network packets are blocked, whereas traffic without a matching pattern is

The action to be carried out in the case of a match of a [FirewallRule](#page-41-0) is defined by the parameter [FirewallRuleProps](#page-42-0).[action](#page-42-3) in the referenced [Firewall-](#page-42-0)

<span id="page-20-2"></span>**[AP\_SWS\_Fw\_40001]** dIf a [FirewallRule](#page-41-0) is a match and [FirewallRuleProps](#page-42-0)[.](#page-42-3) [action](#page-42-3) in the referenced [FirewallRuleProps](#page-42-0) is set to allow, the firewall shall allow the network packet to continue its flow within the network stackc*[\(FO\\_RS\\_Fw\\_00004\)](#page-10-6)*

<span id="page-20-3"></span>**[AP\_SWS\_Fw\_40002]** dIf a [FirewallRule](#page-41-0) is a match and [FirewallRuleProps](#page-42-0)[.](#page-42-3) [action](#page-42-3) in the referenced [FirewallRuleProps](#page-42-0) is set to block, the firewall shall drop

In addition, it has to be defined how the Firewall shall behave in the case that no

<span id="page-20-4"></span>**[AP\_SWS\_Fw\_40003]** dIf no [FirewallRule](#page-41-0) matches the network packet, the firewall shall drop the network packet if [StateDependentFirewall](#page-48-5).[defaultAction](#page-49-6) is set

The [FC Firewall](#page-5-4) allows also for mixed Allow-/Blocklist Firewalls: it is possible to define [FirewallRule](#page-41-0)s that block a network packet upon a pattern match together with [FirewallRule](#page-41-0)s that allow a network packet to pass upon a pattern match. This seems redundant at first, since network packets that provide no match are caught by the Firewalls default behaviour, but there is one specific reason for this design: The explicit definition of network packet patterns allows for the usage of the pattern matching algorithm, which in turn allows for a dedicated mapping of IDS security events

21 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

to block and let it pass if it is set to allow.c*[\(FO\\_RS\\_Fw\\_00004\)](#page-10-6)*

for these network packets. See Sec. [7.6](#page-23-0) for more details.

filtering mechanism based on configurable [Firewall State](#page-5-5)s.

<span id="page-20-0"></span>**7.4 Network packet filtering**

<span id="page-20-1"></span>**7.4.1 Allowlists and Blocklists**

allowed to pass the firewall.

the network packetc*[\(FO\\_RS\\_Fw\\_00004\)](#page-10-6)*

[FirewallRule](#page-41-0) generated a match:

[RuleProps](#page-42-0).

The firewall supports rate limiting based on the pattern matching algorithm to identify off-frequency cyclic messages, that can be caused by, e.g., a man-in-the-middle attack or a faulty ECU. To realize this, the [FC Firewall](#page-5-4) implements the leaky bucket

<span id="page-21-2"></span>**[AP\_SWS\_Fw\_40004]** dIf the parameters [FirewallRule](#page-41-0).[bucketSize](#page-41-4) and [Fire](#page-41-0)[wallRule](#page-41-0).[refillAmount](#page-42-4) are configured for a [FirewallRule](#page-41-0), the [FC Firewall](#page-5-4) shall keep track of the number of pattern matches by means of a leaky bucket algorithm, where [FirewallRule](#page-41-0).[refillAmount](#page-42-4) defines the decrement rate of the leaky bucket algorithm and the counter is increased by one for every pattern matchc*[\(FO\\_-](#page-10-7)*

<span id="page-21-3"></span>**[AP\_SWS\_Fw\_40005]** dIn the case of a pattern match and if the leaky bucket counter is bigger than [FirewallRule](#page-41-0).[bucketSize](#page-41-4), the firewall shall drop the net-

The in-vehicle traffic can strongly depend on the vehicle's situation (e.g. driving, parking, in a diagnostic session etc.), which also renders the expected network packets to be different depending on the current vehicle state. The [FC Firewall](#page-5-4) supports this use-case by being state-dependent: [FirewallRule](#page-41-0)s can be associated with specific [Firewall State](#page-5-5)s, that are pre-configured on a project-specific basis by the integrator and that can be managed by a user application. Within the AUTOSAR Meta Model, this feature is realized by [StateDependentFirewall](#page-48-5)s that aggregate a set of [FirewallRule](#page-41-0)s. Only one of the [StateDependentFirewall](#page-48-5)s can be active, which means that only the [FirewallRule](#page-41-0)s associated with that [StateDependent-](#page-48-5)

<span id="page-21-4"></span>**[AP\_SWS\_Fw\_40006]**{DRAFT} dThe [FC Firewall](#page-5-4) shall ensure that only one [Stat-](#page-48-5)

<span id="page-21-5"></span>**[AP\_SWS\_Fw\_40007]**{DRAFT} dOnly the [FirewallRule](#page-41-0)s referenced by the currently active [StateDependentFirewall](#page-48-5) shall be taken into account for the network packet inspection. [FirewallRule](#page-41-0)s that are not referenced by the currently active

<span id="page-21-6"></span>**[AP\_SWS\_Fw\_40008]**{DRAFT} dFor no-match cases, the [StateDependentFire](#page-48-5)[wall](#page-48-5).[defaultAction](#page-49-6) defined in the currently active [StateDependentFirewall](#page-48-5)

The [FC Firewall](#page-5-4) provides the [ara::fw::FirewallStateSwitchInterface](#page-34-4)

22 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

[eDependentFirewall](#page-48-5) is activec*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

[StateDependentFirewall](#page-48-5) shall be ignoredc*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

API to switch the currently active [StateDependentFirewall](#page-48-5).

algorithm, which is also supported on HW side by some products.

<span id="page-21-0"></span>**7.4.2 Rate limiting**

*[RS\\_Fw\\_00006\)](#page-10-7)*

work packet.c*[\(FO\\_RS\\_Fw\\_00006\)](#page-10-7)*

<span id="page-21-1"></span>**7.4.3 State dependent filtering**

shall be usedc*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

[Firewall](#page-48-5) are active

<span id="page-22-1"></span>**[AP\_SWS\_Fw\_40009]**{DRAFT} dIf a [ModeDeclaration](#page-45-1) is reported to the [FC Fire](#page-5-4)[wall](#page-5-4) by means of [ara::fw::FirewallStateSwitchInterface::Switch-](#page-36-4)[FirewallState](#page-36-4), the referenced [StateDependentFirewall](#page-48-5) shall be considered

<span id="page-22-2"></span>**[AP\_SWS\_Fw\_40010]**{DRAFT} dIf a [ModeDeclaration](#page-45-1) is reported to the [FC Firewall](#page-5-4) by means of [ara::fw::FirewallStateSwitchInterface::](#page-36-4) [SwitchFirewallState](#page-36-4) and the referenced [StateDependentFirewall](#page-48-5) is empty (i.e. not configured or no [FirewallRuleProps](#page-42-0) aggregated), the [FC Firewall](#page-5-4) shall keep the currently active [StateDependentFirewall](#page-48-5) and return ara::fw:: FirewallStateSwitchInterface::SwitchFirewallState.kServiceNo-

<span id="page-22-3"></span>**[AP\_SWS\_Fw\_40011]**{DRAFT} dIf no [ModeDeclaration](#page-45-1) has been reported to the [FC Firewall](#page-5-4), the [FC Firewall](#page-5-4) shall consider the [StateDependentFirewall](#page-48-5) as active where the referenced [ModeDeclaration](#page-45-1) is referenced as [initialMode](#page-45-2)

<span id="page-22-4"></span>**[AP\_SWS\_Fw\_40012]**{DRAFT} dIf the [ara::fw::FirewallStateSwitchInter](#page-36-4)[face::SwitchFirewallState](#page-36-4) API is called and the [FC Firewall](#page-5-4) has lost the connection to the daemon that runs the firewall engine, the [FC Firewall](#page-5-4) shall return ara::fw::FirewallStateSwitchInterface::SwitchFirewallState.-

After their initial deployment, the [FirewallRule](#page-41-0)s need to be managed to address certain changes within the lifetime of the vehicle, e.g. newly deployed applications that should be added to the [Allowlist](#page-5-10) or changes in the threat landscape that would require specific network packets to be blocked. While the first example can be thoroughly planned and rolled out over a longer time, the latter one might be more pressing, e.g. if an attacker is currently attacking the vehicle, a newly added block rule could help mitigating the attack. The [FC Firewall](#page-5-4) supports two ways of managing [Firewall-](#page-41-0)[Rule](#page-41-0)s: By performing an OTA update or by (de-)activating [FirewallRule](#page-41-0)s during

The [FC Firewall](#page-5-4) configuration including the [FirewallRule](#page-41-0)s are deployed to the AUTOSAR Adaptive Platform by means of the respective manifests. Hence, in order to add new rules, change existing ones or remove them completely, the firewall configuration can be updated by means of an OTA update using [UCM](#page-5-12). This is the preferred way of adding new rules that account for newly deployed applications, for instance, that require a new allow rule. Since these applications are also installed using [UCM](#page-5-12), it is recommended to add the changed firewall configuration to the vehicle update campaign.

As an alternative way, the [FC Firewall](#page-5-4) also offers an interface that allows to dynamically activate or deactivate [FirewallRule](#page-41-0)s during runtime. This interface can be used by an Intrusion Prevention System to manage the available [FirewallRule](#page-41-0)s,

23 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

as active.c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

tAvailable.c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

by the [ModeDeclarationGroup](#page-45-3).c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

kServiceNotAvailable.c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

<span id="page-22-0"></span>**7.5 Firewall Rule Management**

runtime (not supported in this release).

e.g. to block malicious communication by activating a block rule or deactivating an allow rule. The interface can only be used to manage already configured firewall rules,

For this release, only the management mechanism via [UCM](#page-5-12) is supported. The management mechanisms for (de-)activating individual rules during runtime is not supported

Firewalls are a crucial part of Intrusion Detection Systems ([IDS](#page-5-13)), as they are monitoring the complete network traffic and are thus able to identify attacks within the in-vehicle network. AUTOSAR specifies the vehicle part of an [IDS](#page-5-13) within the [IdsM](#page-5-14) (IDS Manager), which aggregates and qualifies security events raised by IDS sensors and forwards them to the configured sink, either the persistent memory or the vehicle-central

The [FC Firewall](#page-5-4) supports the [IDS](#page-5-13) by acting as an IDS sensor and raising security events ([SEv](#page-5-16)s) to the [IdsM](#page-5-14). To this end, the [FC Firewall](#page-5-4) specifies a set of [SEv](#page-5-16)s (see

The [IdsM](#page-5-14) specifies [SEv](#page-5-16)s to consist of a unique SEv ID and associated context data, that provides more details about the nature of the incident. The [IdsM](#page-5-14) qualifies these [SEv](#page-5-16)s by running them through a filter chain. During this process, the [IdsM](#page-5-14) can also aggregate multiple [SEv](#page-5-16)s with the same SEv IDs, where only the context data of one SEv is kept. This behaviour can cause information loss and needs to be reflected when designing the [SEv](#page-5-16)s raised by the [FC Firewall](#page-5-4) - the [SEv](#page-5-16)s need to be finegrained enough to limit information loss as much as possible while still being precise and clear in their specification. To this end, the [FC Firewall](#page-5-4) specifies a set of [SEv](#page-5-16)s

Sec. [7.6.1\)](#page-23-1) as well as conditions on when to raise them (see Sec. [7.6.2\)](#page-29-0).

that is focusing on the individual protocols that are inspected by the firewall:

*Name Description ID*

data link layer.

IPv4 layer.

IPv6 layer.

within the ICMP protocol.

5

24 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

A network packet was blocked due to a rule mismatch on

A network packet was blocked due to a rule mismatch on

A network packet was blocked due to a rule mismatch on

A network packet was blocked due to a rule mismatch

77

51

52

53

<span id="page-23-2"></span>**[AP\_SWS\_Fw\_61000] Security events for firewall (AP)** d

new rules can only be deployed using the OTA mechanism described above.

for this release.

<span id="page-23-0"></span>**7.6 Security Events**

IDS instance ([IdsR](#page-5-15) in the AUTOSAR IDS concept).

<span id="page-23-1"></span>**7.6.1 SEvs raised by the firewall**

SEV\_FW\_PACKET\_BLOCKED\_ DATALINKLAYER\_MISMATCH

MISMATCH

MISMATCH

MISMATCH

SEV\_FW\_PACKET\_BLOCKED\_IPV4\_

SEV\_FW\_PACKET\_BLOCKED\_IPV6\_

SEV\_FW\_PACKET\_BLOCKED\_ICMP\_

A network packet was blocked due to a rule mismatch on

A network packet was blocked due to a rule mismatch on

A network packet was blocked due to a rule mismatch in

A network packet was blocked due to a rule mismatch in

A network packet was blocked due to a rule mismatch in

A network packet was blocked due to a rule mismatch in

A network packet was blocked due to a rule mismatch on

A network packet was blocked due to the maximal number

A network packet was blocked due to an invalid TCP state

4

the SOME/IP protocol.

the SOME/IP SD protocol.

the DDS-RTPS protocol.

generic inspection level.

of open TCP connections was reached.

the DoIP protocol.

SEV\_FW\_PACKET\_BLOCKED\_TCP\_TIMEOUT A network packet was blocked due to TCP timeout. 62

transition.

Name SEV\_FW\_PACKET\_BLOCKED\_DATALINKLAYER\_MISMATCH

• Complete Ethernet header

Name SEV\_FW\_PACKET\_BLOCKED\_IPV4\_MISMATCH

• Complete IPv4 header

Description A network packet was blocked due to a rule mismatch on data link layer

**Table 7.2: Data link layer SEV**

Description A network packet was blocked due to a rule mismatch on IPv4 layer

**Table 7.3: IPv4 SEV**

25 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

SEV\_FW\_PACKET\_BLOCKED\_RATELIMIT A network packet was blocked due to the rate limit was reached.

*Name Description ID*

TCP layer.

UDP layer.

SEV\_FW\_PACKET\_BLOCKED\_TCP\_

SEV\_FW\_PACKET\_BLOCKED\_UDP\_

SEV\_FW\_PACKET\_BLOCKED\_DDS\_

SEV\_FW\_PACKET\_BLOCKED\_DOIP\_

SEV\_FW\_PACKET\_BLOCKED\_TCP\_

SEV\_FW\_PACKET\_BLOCKED\_TCP\_

SEV\_FW\_PACKET\_BLOCKED\_GENERIC\_

SEV\_FW\_PACKET\_BLOCKED\_SOMEIP\_

SEV\_FW\_PACKET\_BLOCKED\_SOMEIPSD\_

MISMATCH

MISMATCH

MISMATCH

MISMATCH

MISMATCH

MISMATCH

MISMATCH

MAXCONNECTIONS

STATETRANSITION

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-24-0"></span>**[AP\_SWS\_Fw\_60001]** d

SEV ID 77

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-24-1"></span>**[AP\_SWS\_Fw\_60020]** d

SEV ID 51

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

*SEV component Description*

*SEV component Description*

Context Data • [FirewallRule](#page-41-0) Shortname

Context Data • [FirewallRule](#page-41-0) Shortname

AUTOSAR AP R23-11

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

<span id="page-25-0"></span>**[AP\_SWS\_Fw\_60021]** d

SEV ID 52

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-25-1"></span>**[AP\_SWS\_Fw\_60022]** d

SEV ID 53

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-25-2"></span>**[AP\_SWS\_Fw\_60023]** d

SEV ID 54

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

*SEV component Description*

*SEV component Description*

*SEV component Description*

Context Data • [FirewallRule](#page-41-0) Shortname

protocol

Context Data • [FirewallRule](#page-41-0) Shortname

Context Data • [FirewallRule](#page-41-0) Shortname

Name SEV\_FW\_PACKET\_BLOCKED\_IPV6\_MISMATCH

• Complete IPv6 header

Name SEV\_FW\_PACKET\_BLOCKED\_ICMP\_MISMATCH

Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_MISMATCH

• Complete TCP header

Description A network packet was blocked due to a rule mismatch on IPv6 layer

**Table 7.4: IPv6 SEV**

Description A network packet was blocked due to a rule mismatch within the ICMP

• Complete ICMP header (type, code, checksum) **Table 7.5: ICMP SEV**

Description A network packet was blocked due to a rule mismatch on TCP layer

**Table 7.6: TCP SEV**

26 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-26-0"></span>**[AP\_SWS\_Fw\_60024]** d

SEV ID 55

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-26-1"></span>**[AP\_SWS\_Fw\_60025]** d

SEV ID 56

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-26-2"></span>**[AP\_SWS\_Fw\_60026]** d

SEV ID 57

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

*SEV component Description*

*SEV component Description*

*SEV component Description*

Context Data • [FirewallRule](#page-41-0) Shortname

protocol

Context Data • [FirewallRule](#page-41-0) Shortname

SD protocol

Context Data • [FirewallRule](#page-41-0) Shortname

Name SEV\_FW\_PACKET\_BLOCKED\_UDP\_MISMATCH

• Complete UDP header

Name SEV\_FW\_PACKET\_BLOCKED\_SOMEIP\_MISMATCH

• Complete SOME/IP header

Name SEV\_FW\_PACKET\_BLOCKED\_SOMEIPSD\_MISMATCH

• Complete SOME/IP SD header

Description A network packet was blocked due to a rule mismatch on UDP layer

**Table 7.7: UDP SEV**

Description A network packet was blocked due to a rule mismatch in the SOME/IP

**Table 7.8: SOME/IP SEV**

Description A network packet was blocked due to a rule mismatch in the SOME/IP

**Table 7.9: SOME/IP SD SEV**

27 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-27-0"></span>**[AP\_SWS\_Fw\_60027]** d

SEV ID 58

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-27-1"></span>**[AP\_SWS\_Fw\_60028]** d

SEV ID 59

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-27-2"></span>**[AP\_SWS\_Fw\_60029]** d

SEV ID 60

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

*SEV component Description*

*SEV component Description*

*SEV component Description*

Name SEV\_FW\_PACKET\_BLOCKED\_DDS\_MISMATCH

• Complete DDS-RTPS Header

Name SEV\_FW\_PACKET\_BLOCKED\_DOIP\_MISMATCH

• Complete DoIP header

Name SEV\_FW\_PACKET\_BLOCKED\_GENERIC\_MISMATCH

Description A network packet was blocked due to a rule mismatch on generic

**Table 7.12: Generic SEV**

Additionally, the [FC Firewall](#page-5-4) also specifies a set of [SEv](#page-5-16)s that are focusing on the

28 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

[DDS-RTPS](#page-5-9) protocol

Context Data • [FirewallRule](#page-41-0) Shortname

protocol

Context Data • [FirewallRule](#page-41-0) Shortname

inspection level

Context Data • [FirewallRule](#page-41-0) Shortname

stateful properties of TCP connections:

Description A network packet was blocked due to a rule mismatch in the

**Table 7.10: DDS SEV**

Description A network packet was blocked due to a rule mismatch in the DoIP

**Table 7.11: DoIP SEV**

<span id="page-28-0"></span>**[AP\_SWS\_Fw\_60002]** d

SEV ID 61

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-28-1"></span>**[AP\_SWS\_Fw\_60030]** d

SEV ID 62

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-28-2"></span>**[AP\_SWS\_Fw\_60031]** d

SEV ID 63

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

limiting feature:

*SEV component Description*

*SEV component Description*

*SEV component Description*

Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_MAXCONNECTIONS

TCP connections was reached

• Complete TCP Header

Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_TIMEOUT Description A network packet was blocked due to TCP timeout

• Complete TCP header

Context Data • [FirewallRule](#page-41-0) Shortname

Context Data • [FirewallRule](#page-41-0) Shortname

Context Data • FirewallRule Shortname

Description A network packet was blocked due to the maximal number of open

**Table 7.13: TCP Max Connections SEV**

**Table 7.14: TCP Timeout SEV**

Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_STATETRANSITION

Description A network packet was blocked due to an invalid TCP state transition

**Table 7.15: TCP state machine SEV**

Finally, a separate [SEv](#page-5-16) is defined for network packets that are dropped due to the rate

29 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-29-1"></span>**[AP\_SWS\_Fw\_60003]** d

SEV ID 64

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-29-0"></span>**7.6.2 Raising SEvs**

as follows:

*SEV component Description*

Name SEV\_FW\_PACKET\_BLOCKED\_RATELIMIT

• Source MAC address

configured to block unspecified network packets as default action.

to match the [FirewallRule](#page-41-0)s.c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

The following example illustrates the mechanism

Context Data • [FirewallRule](#page-41-0) Shortname

Description A network packet was blocked due to the rate limit was reached

**Table 7.16: Rate limit SEV**

With regards to the general pattern matching process, the [FC Firewall](#page-5-4) can raise [SEv](#page-5-16)s in two cases: Either the network packet does not match any [FirewallRule](#page-41-0) and the default action is performed or the network packet matches a defined [Firewall-](#page-41-0)[Rule](#page-41-0) and the respective action is performed. In this release, [SEv](#page-5-16)s are only raised in the first case, i.e. if no [FirewallRule](#page-41-0) matches. The second case will be added in a later release. In the no-match case, [SEv](#page-5-16)s make only sense when the firewall is

In this case, the [FC Firewall](#page-5-4) has to identify on which network protocol the violation occurred to raise the corresponding [SEv](#page-5-16). To this end, the [FC Firewall](#page-5-4) has to identify the rule that fits the no-matched network packet best by calculating the least distance

<span id="page-29-2"></span>**[AP\_SWS\_Fw\_60004]** dIf a network packet is blocked by the default action, the [FC](#page-5-4) [Firewall](#page-5-4) shall identify the network protocol that was not matching the [Firewall-](#page-41-0)[Rule](#page-41-0)s. To this end, the [FC Firewall](#page-5-4) shall iterate over all [FirewallRule](#page-41-0)s and identify the rules for which the most succeeding protocols starting from the lowest ISO [OSI Layer](#page-5-17) and going the ISO [OSI Layer](#page-5-17) upwards are matching the network packet. The protocol on the next OSI [OSI Layer](#page-5-17) is the network protocol that is considered not

30 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**SOME/IP** *Service ID*

**Protocol** *Field*

*[RS\\_Fw\\_00008\)](#page-10-9)*

*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

[IdsM](#page-5-14).c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

**IP**  *IP addr* **TCP** *Port*

Network Packet 1.2.3.4 1000 0xABCD FW Rule #1 1.2.3.4 1000 0x1234 FW Rule #2 1.2.3.4 1000 0x3456 FW Rule #3 1.2.3.4 2000 0x5678 FW Rule #4 5.6.7.8 3000 0x5678 FW Rule #5 5.6.7.8 3000 0xABCD

**Figure 7.3: SEV protocol matching process**

The incoming network packet matches none of the defined rules, so the default action applies here. The network packet matches the [Ipv4Rule](#page-43-0) and [TcpRule](#page-49-2) for rule number 1 and 2, only [Ipv4Rule](#page-43-0) for rule number 3 and only [SomeipProtocolRule](#page-47-0) for rule number 5. Rule 1 and 2 have the most succeeding matching ISO [OSI Layer](#page-5-17)s starting from the lowest network layer (in contrast to Rule 5, for example, that has a match on SOME/IP layer but no matches on lower layers.). The rule mismatch is hence

<span id="page-30-0"></span>**[AP\_SWS\_Fw\_60005]** dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-41-0)s is Ethernet, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) SEV\_FW\_PACKET\_BLOCKED\_DATALINKLAYER\_MISMATCH to the [IdsM](#page-5-14).c*[\(FO\\_-](#page-10-9)*

<span id="page-30-1"></span>**[AP\_SWS\_Fw\_60006]** dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-41-0)s is IPv4, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) SEV\_FW\_PACKET\_BLOCKED\_IPV4\_MISMATCH to the [IdsM](#page-5-14).c

<span id="page-30-2"></span>**[AP\_SWS\_Fw\_60007]** dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-41-0)s is IPv6, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) SEV\_FW\_PACKET\_BLOCKED\_IPV6\_MISMATCH to the [IdsM](#page-5-14).c

<span id="page-30-3"></span>**[AP\_SWS\_Fw\_60008]** dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-41-0)s is ICMP, the [FC Fire](#page-5-4)[wall](#page-5-4) shall raise the [SEv](#page-5-16) SEV\_FW\_PACKET\_BLOCKED\_ICMP\_MISMATCH to the

<span id="page-30-4"></span>**[AP\_SWS\_Fw\_60009]** dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-41-0)s is TCP, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) SEV\_FW\_PACKET\_BLOCKED\_TCP\_MISMATCH to the [IdsM](#page-5-14).c

31 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

occurring on the SOME/IP layer and a [SEv](#page-5-16) shall be raised for this protocol.

<span id="page-31-0"></span>**[AP\_SWS\_Fw\_60010]** dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-41-0)s is UDP, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) SEV\_FW\_PACKET\_BLOCKED\_UDP\_MISMATCH to the [IdsM](#page-5-14).c

<span id="page-31-1"></span>**[AP\_SWS\_Fw\_60011]** dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-41-0)s is SOME/IP, the [FC Fire](#page-5-4)[wall](#page-5-4) shall raise the [SEv](#page-5-16) SEV\_FW\_PACKET\_BLOCKED\_SOMEIP\_MISMATCH to the

<span id="page-31-2"></span>**[AP\_SWS\_Fw\_60012]** dIf a network packet is blocked by the default action and the network protocol that was not matching the [Fire](#page-41-0)[wallRule](#page-41-0)s is SOME/IP-SD, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) SEV\_FW\_PACKET\_BLOCKED\_SOMEIPSD\_MISMATCH to the [IdsM](#page-5-14).c*[\(FO\\_RS\\_-](#page-10-9)*

<span id="page-31-3"></span>**[AP\_SWS\_Fw\_60013]** dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-41-0)s is DDS, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) SEV\_FW\_PACKET\_BLOCKED\_DDS\_MISMATCH to the [IdsM](#page-5-14).c

<span id="page-31-4"></span>**[AP\_SWS\_Fw\_60014]** dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-41-0)s is DoIP, the [FC Fire](#page-5-4)[wall](#page-5-4) shall raise the [SEv](#page-5-16) SEV\_FW\_PACKET\_BLOCKED\_DOIP\_MISMATCH to the

<span id="page-31-5"></span>**[AP\_SWS\_Fw\_60015]** dIf a network packet is blocked by the default action and no network protocol that was not matching the [FirewallRule](#page-41-0)s could be identified (e.g. because there was a mismatch in the payload using a [PayloadBytePatternRule](#page-46-1)), the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) SEV\_FW\_PACKET\_BLOCKED\_GENERIC\_MISMATCH to the [IdsM](#page-5-14).c*[\(FO\\_RS\\_Fw\\_-](#page-10-9)*

In addition to pattern mismatches, the [FC Firewall](#page-5-4) shall also raise [SEv](#page-5-16)s for network

<span id="page-31-6"></span>**[AP\_SWS\_Fw\_60016]** dIf a network packet is blocked due to the maximum number of connections reached (described in [\[AP\\_SWS\\_Fw\\_30013\]](#page-16-3)), the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) SEV\_FW\_PACKET\_BLOCKED\_TCP\_MAXCONNECTIONS to the

<span id="page-31-7"></span>**[AP\_SWS\_Fw\_60017]** dIf a network packet is blocked due to the TCP timeout filter described in [\[AP\\_SWS\\_Fw\\_30011\]](#page-15-6), the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) SEV\_FW\_PACKET\_BLOCKED\_TCP\_TIMEOUT to the [IdsM](#page-5-14).c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-31-8"></span>**[AP\_SWS\_Fw\_60018]** dIf a network packet is blocked due to the TCP state transition filter described in [\[AP\\_SWS\\_Fw\\_30014\]](#page-16-4), the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) SEV\_FW\_PACKET\_BLOCKED\_TCP\_STATETRANSITION to the [IdsM](#page-5-14).c*[\(FO\\_-](#page-10-9)*

32 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

packets that have been blocked due to the stateful nature of TCP

*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

*[Fw\\_00008\)](#page-10-9)*

*[00008\)](#page-10-9)*

*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

[IdsM](#page-5-14).c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

[IdsM](#page-5-14).c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

*[RS\\_Fw\\_00008\)](#page-10-9)*

[IdsM](#page-5-14).c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

Finally, network packets can also be dropped due to the rate limiting feature described

<span id="page-32-0"></span>**[AP\_SWS\_Fw\_60019]** dIf a network packet is blocked due to the rate limiting feature described in [\[AP\\_SWS\\_Fw\\_40005\]](#page-21-3), the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16)

33 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

SEV\_FW\_PACKET\_BLOCKED\_RATELIMIT to the [IdsM](#page-5-14).c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

in Sec. [7.4.2](#page-21-0)

<span id="page-33-3"></span>**[AP\_SWS\_Fw\_80001] Generated header files for [FirewallStateSwitchIn](#page-34-5)[terface](#page-34-5)** dThe [FC Firewall](#page-5-4) shall provide a header file for each [Firewall-](#page-42-5)[StateSwitchInterface](#page-42-5) by using the file name <name>.h, where <name> is the [FirewallStateSwitchInterface](#page-42-5).[shortName](#page-47-2). This header file shall be provided

This chapter describes the standardized types provided by the ara::fw API. The

The [FC Firewall](#page-5-4) offers the possibility to switch between user-defined [Firewall](#page-5-5) [State](#page-5-5)s. The types used by these states are generated based on the input generation.

An Enumeration is not a plain primitive data type, but a structural description defined with a set of custom identifiers known as *enumerators* representing the possible values. In C++, an enumeration is a first-class object and can take any of these enumerators

For each [FirewallStateSwitchInterface](#page-34-5), an enumeration is generated contain-

<span id="page-33-4"></span>**[AP\_SWS\_Fw\_81001] Enumeration for [FirewallStateSwitchInterface](#page-34-5)** dFor each [FirewallStateSwitchInterface](#page-34-5), there shall exist the corresponding type

enum class FirewallStateSwitchInterface.shortName : std::uint32\_t {

where <enumerator-list> are the enumerators as defined by [\[AP\\_SWS\\_Fw\\_81002\]](#page-33-5). It shall be provided in the namespace ara::fw::states.c

<span id="page-33-5"></span>**[AP\_SWS\_Fw\_81002] Definition of enumerators of [FirewallStateSwitchIn](#page-34-5)[terface](#page-34-5)** dFor each [ModeDeclaration](#page-45-1) contained in the [FirewallStateSwitch-](#page-42-5)[Interface](#page-42-5), there shall exist the corresponding enumeration nested in the declaration

34 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-33-0"></span>**8 API specification**

in the folder: ara/fw/states.c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

ara::fw API is based on the ara::core types defined in [\[4\]](#page-6-6).

<span id="page-33-2"></span>**8.2 API Common Data Types**

ing the corresponding [Firewall State](#page-5-5)s.

<span id="page-33-1"></span>**8.1 API Header Files**

as a value.

declaration as:

};

where:

<enumerator-list>

defined by [\[AP\\_SWS\\_Fw\\_81001\]](#page-33-4) as:

<enumeratorLiteral> = <initializer><suffix>,

**<enumeratorLiteral>** is the [ModeDeclaration](#page-45-1).[shortName](#page-47-2)

*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

**<initializer>** is the [ModeDeclaration](#page-45-1).[value](#page-45-4)

enum class FirewallStates : std::uint32\_t

The [Firewall State](#page-5-5)s can be switched by using the [FirewallStateSwitchIn-](#page-34-5)

<span id="page-34-2"></span>**[AP\_SWS\_Fw\_82001]**{DRAFT} **Definition of API class ara::fw::FirewallState**

class FirewallStateSwitchInterface {...}; *Template param:* typename EnumT An enum type that contains a list of firewall states

*Symbol:* FirewallStateSwitchInterface(const ara::core::InstanceSpecifier &instance)

*Syntax:* explicit FirewallStateSwitchInterface (const ara::core::Instance

*Parameters (in):* instance Instance specifier of the Port typed with FirewallStateSwitch Interface. 5

35 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-34-3"></span>**[AP\_SWS\_Fw\_82002]**{DRAFT} **Definition of API function ara::fw::FirewallState**

DefaultState = 0U, DrivingState = 1U, DiagnosticState = 2U

<span id="page-34-5"></span><span id="page-34-1"></span>**8.3.1 FirewallStateSwitchInterface**

*Header file:* #include "ara/fw/firewall\_state.h" *Forwarding header file:* #include "ara/fw/fw\_fwd.h" *Scope:* namespace ara::fw

<span id="page-34-4"></span>*Symbol:* FirewallStateSwitchInterface *Syntax:* template <typename EnumT>

*Description:* FirewallStateSwitchInterface Class.

*Header file:* #include "ara/fw/firewall\_state.h"

**SwitchInterface::FirewallStateSwitchInterface** d

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-34-4)

Specifier &instance);

**<suffix>** shall be "U".

<span id="page-34-0"></span>**8.3 API Reference**

For example, this can generate:

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

{

};

[terface](#page-34-5)

**SwitchInterface** d

*Kind:* class

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

*Kind:* function

4

<span id="page-35-0"></span>**[AP\_SWS\_Fw\_82003]**{DRAFT} **Definition of API function ara::fw::FirewallState**

<span id="page-35-1"></span>**[AP\_SWS\_Fw\_82004]**{DRAFT} **Definition of API function ara::fw::FirewallState**

*Exception Safety:* not exception safe

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

**SwitchInterface::operator=** d

*Kind:* function

*Description:* Creation of a FirewallStateSwitchInterface.

**SwitchInterface::~FirewallStateSwitchInterface** d

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-34-4)

*Description:* Destructor of a FirewallStateSwitchInterface.

**SwitchInterface::FirewallStateSwitchInterface** d

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-34-4)

&se)=delete;

*Symbol:* FirewallStateSwitchInterface(const FirewallStateSwitchInterface &se)

*Description:* The copy constructor for FirewallStateSwitchInterface shall not be used.

*Syntax:* FirewallStateSwitchInterface (const FirewallStateSwitchInterface

<span id="page-35-2"></span>**[AP\_SWS\_Fw\_82005]**{DRAFT} **Definition of API function ara::fw::FirewallState**

*Syntax:* [FirewallStateSwitchInterface](#page-34-4) & operator= (const [FirewallStateSwitch](#page-34-4)

36 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

*Description:* The copy assignment operator for FirewallStateSwitchInterface shall not be used.

*Header file:* #include "ara/fw/firewall\_state.h"

*Header file:* #include "ara/fw/firewall\_state.h"

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-34-4) *Symbol:* operator=(const FirewallStateSwitchInterface &se)

[Interface](#page-34-4) &se)=delete;

*Syntax:* ~FirewallStateSwitchInterface () noexcept;

*Header file:* #include "ara/fw/firewall\_state.h"

*Symbol:* ~FirewallStateSwitchInterface()

<span id="page-36-1"></span>**[AP\_SWS\_Fw\_82006]**{DRAFT} **Definition of API function ara::fw::FirewallState**

*Syntax:* FirewallStateSwitchInterface (FirewallStateSwitchInterface &&se)

<span id="page-36-2"></span>**[AP\_SWS\_Fw\_82007]**{DRAFT} **Definition of API function ara::fw::FirewallState**

*Syntax:* [FirewallStateSwitchInterface](#page-34-4) & operator= [\(FirewallStateSwitchInterface](#page-34-4)

<span id="page-36-3"></span>**[AP\_SWS\_Fw\_82008]**{DRAFT} **Definition of API function ara::fw::FirewallState**

*Syntax:* ara::core::Future< void > SwitchFirewallState (EnumT firewallState)

<span id="page-36-4"></span>5

37 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

The moved FirewallStateSwitchInterface object.

*Parameters (in):* se The FirewallStateSwitchInterface object to be moved.

*Parameters (in):* se The FirewallStateSwitchInterface object to be moved.

**SwitchInterface::FirewallStateSwitchInterface** d

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-34-4)

noexcept;

*Description:* Move constructor for FirewallStateSwitchInterface.

*Symbol:* FirewallStateSwitchInterface(FirewallStateSwitchInterface &&se)

*Header file:* #include "ara/fw/firewall\_state.h"

*Header file:* #include "ara/fw/firewall\_state.h"

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-34-4) *Symbol:* operator=(FirewallStateSwitchInterface &&se)

Interface &

&&se) noexcept;

*Description:* Move assignment operator for FirewallStateSwitchInterface.

*Kind:* function

*Exception Safety:* noexcept

**SwitchInterface::operator=** d

*Return value:* FirewallStateSwitch

*Exception Safety:* noexcept

<span id="page-36-0"></span>**8.3.1.1 SwitchFirewallState**

*Kind:* function

*Exception Safety:* noexcept

**SwitchInterface::SwitchFirewallState** d

*Header file:* #include "ara/fw/firewall\_state.h"

*Return value:* ara::core::Future< void > –

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-34-4) *Symbol:* SwitchFirewallState(EnumT firewallState)

noexcept;

*Parameters (in):* firewallState The FirewallState to be set.

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

*Kind:* function

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

Communication to Firewall daemon is broken, i.e. state is not

This firewallState is not used by any StateDependentFirewall

4

switched

rule-sets

38 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

FirewallErrorDomain::Fw Errc::kServiceNot Available

FirewallErrorDomain::Fw Errc::kInvalidState DependentFirewall

*Description:* This method sets the FirewallState for the FC Firewall.

*Errors:*

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

39 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-38-0"></span>**9 Service Interfaces**

No content

<span id="page-39-0"></span>**A Mentioned Manifest Elements**

*Note* Configuration of filter rules on the DataLink layer **Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

Chapter is generated.

*Base ARObject*

destinationMac Address

destinationMac AddressMask

sourceMac Address

sourceMac AddressMask

*Class* **DdsRule**

*Base ARObject*

*Aggregated by* [FirewallRule](#page-41-0)[.ddsRule](#page-41-6)

*Note* Configuration of a DDS firewall rule

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Class* **DataLinkLayerRule**

*Aggregated by* [FirewallRule](#page-41-0)[.dataLinkLayerRule](#page-41-5)

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

<span id="page-39-1"></span>MacAddressString 0..1 attr Filter to match packets with the destination MAC address.

<span id="page-39-4"></span>MacAddressString 0..1 attr Filter to match packets with the destination MAC address

MacAddressString 0..1 attr Filter to match packets with the source MAC address.

<span id="page-39-3"></span>MacAddressString 0..1 attr Filter to match packets with the source MAC address

<span id="page-39-5"></span>etherType PositiveInteger 0..1 attr Filter to match packets based on the EtherType field in the

vlanId PositiveInteger 0..1 attr Filter of packets with a specific VlanId.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

vlanPriority PositiveInteger 0..1 attr Filter of packets with a specific Vlan priority.

<span id="page-39-2"></span>**Table A.1: DataLinkLayerRule**

5

40 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

range. The destinationMacAddress with the destination MacAddressMask defines the MAC address range.

Ethernet frame. The EtherType is used to indicate which protocol is encapsulated in the payload of the frame.

range. The sourceMacAddress with the sourceMac AddressMask defines the MAC address range.

DDSI-RTPS header and the INFO\_DST (0x0E)

DDSI-RTPS header and the INFO\_DST (0x0E)

the DDSI-RTPS header and the INFO\_DST (0x0E)

ProtocolVersion in the DDSI-RTPS header matches.

ProtocolVersion in the DDSI-RTPS header matches.

submessage matches. **Tags:** atp.Status=candidate

submessage matches. **Tags:** atp.Status=candidate

submessage matches. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

the DDSI-RTPS header matches. **Tags:** atp.Status=candidate

the DDSI-RTPS header matches. **Tags:** atp.Status=candidate

ID in a DDSI-RTPS submessage matches

ID in a DDSI-RTPS submessage matches

Address is smaller or equal than destinationMaxAddress.

4

appId PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the appId in the

hostId PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the hostId in the

instanceId PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the instanceId in

productId PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the productId in

readerEntityId PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the readerEntity

vendorId PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the vendorId in

writerEntityId PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the writerEntity

**Table A.2: DdsRule**

5

41 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the major

PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the minor

PositiveInteger 0..1 attr Defines the allowed submessage type in the DDSI-RTPS message

PositiveInteger 0..1 attr Filter to match DoIP messages in which the destination

*Class* **DdsRule**

majorProtocol Version

minorProtocol Version

submessage Type

*Class* **DoIpRule**

*Base ARObject*

<span id="page-40-1"></span>destinationMax Address

*Aggregated by* [FirewallRule](#page-41-0)[.doIpRule](#page-41-7)

*Note* Configuration of a generic firewall rule

<span id="page-40-0"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

Address is greater or equal than destinationMinAddress.

inverseprotocolVersion in the DoIP header matches.

Address is smaller or equal than sourceMaxAddress.

Address is greater or equal than sourceMinAddress..

4

PositiveInteger 0..1 attr Filter to match DoIP messages in which the

payloadLength PositiveInteger 0..1 attr Filter to match DoIP messages in which the payload

protocolVersion PositiveInteger 0..1 attr Filter to match DoIP messages in which the protocol

udsService PositiveInteger 0..1 attr Filter to match DoIP messages that contain the uds

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-46-2)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-41-4"></span>bucketSize PositiveInteger 0..1 attr This attribute defines the capacity of the queue for rate

[DataLinkLayerRule](#page-39-1) 0..1 aggr Configuration of rules on the Data Link Layer

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

<span id="page-41-6"></span>ddsRule [DdsRule](#page-39-2) 0..1 aggr Configuration of firewall rules for DDS.

<span id="page-41-7"></span>doIpRule [DoIpRule](#page-40-0) 0..1 aggr Configuration of firewall rules for DoIP messages

5

42 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

*Note* Firewall Rule that defines the control information in individual packets.

atp.recommendedPackage=FirewallRules

*Attribute Type Mult. Kind Note*

<span id="page-41-0"></span>**Table A.3: DoIpRule**

payloadType PositiveInteger 0..1 attr Filter to match DoIP messages in which the payloadType

PositiveInteger 0..1 attr Filter to match DoIP messages in which the source

PositiveInteger 0..1 attr Filter to match DoIP messages in which the source

Service.

PositiveInteger 0..1 attr Filter to match DoIP messages in which the destination

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

in the DoIP header matches. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

limitation (leaky-bucket Algorithm). **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

Length in the DoIP header matches.

Version in the DoIP header matches.

*Class* **DoIpRule**

<span id="page-41-3"></span>destinationMin Address

inverseProtocol Version

<span id="page-41-2"></span>sourceMax Address

<span id="page-41-1"></span>sourceMin Address

*Class* **FirewallRule**

**Tags:**

*Aggregated by* ARPackage.element

<span id="page-41-5"></span>dataLinkLayer Rule

atp.Status=candidate

many packets leave the queue per second (leaky-bucket

4

refillAmount PositiveInteger 0..1 attr This attribute defines the output rate that describes how

<span id="page-42-8"></span>someipRule [SomeipProtocolRule](#page-47-0) 0..1 aggr Configuration of firewall rules for SOME/IP messages

someipSdRule [SomeipSdRule](#page-48-0) 0..1 aggr Configuration of firewall rules for SOME/IP Service

<span id="page-42-9"></span>[TransportLayerRule](#page-49-0) 0..1 aggr Configuration of rules on the Transport Layer

<span id="page-42-0"></span>**Table A.4: FirewallRule**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=FirewallStateSwitchPortInterfaces

*Note* Firewall rule that is defined by an action that is performed if the referenced pattern matches.

<span id="page-42-3"></span>action FirewallActionEnum 0..1 attr Action that is performed by the firewall if the matching

<span id="page-42-5"></span>**Table A.5: FirewallRuleProps**

*Note* This meta-class provides the ability to implement a PortInterface for interaction with the Firewall mode.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-46-2)*

5

43 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

[NetworkLayerRule](#page-46-0) 0..1 aggr Configuration of rules on the Network Layer

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

Discovery messages **Tags:** atp.Status=candidate

Rule is fulfilled.

[FirewallRule](#page-41-0) \* ref This element defines an egress rule expression against

<span id="page-42-1"></span>[FirewallRule](#page-41-0) \* ref This element defines an ingress rule expression against

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

which the network traffic is matched.

which the network traffic is matched.

\* aggr Configuration of generic firewall rules **Tags:** atp.Status=candidate

Algorithm).

*Class* **FirewallRule**

[PayloadBytePattern](#page-46-1)

<span id="page-42-7"></span><span id="page-42-4"></span>[Rule](#page-46-1)

*Class* **FirewallRuleProps**

*Base ARObject*

<span id="page-42-2"></span>matchingEgress Rule (ordered)

matching IngressRule (ordered)

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* [StateDependentFirewall](#page-48-5)[.firewallRuleProps](#page-49-7)

*Class* **FirewallStateSwitchInterface**

atp.Status=candidate

**Tags:**

*Aggregated by* ARPackage.element

<span id="page-42-6"></span>networkLayer Rule

payloadByte PatternRule

<span id="page-42-10"></span>transportLayer Rule

\* aggr The state machine of this firewall interface. **Tags:** atp.Status=candidate

4

<span id="page-43-3"></span>**Table A.6: FirewallStateSwitchInterface**

<span id="page-43-4"></span>Boolean 0..1 attr Defines whether a Icmp header checksum verification is performed or not.

<span id="page-43-2"></span>Boolean 0..1 attr Defines whether a Ipv4 header checksum verification is performed or not.

Ip4AddressString 0..1 attr Filter to match packets with the destination IPv4 address.

<span id="page-43-1"></span>Ip4AddressString 0..1 attr Filter to match packets with the destination IPv4 address

PositiveInteger 0..1 attr Filter to match packets with a DSCP value.

doNotFragment Boolean 0..1 attr Filter to match packets that have the doNotFragment bit in

5

44 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

the Header set.

range. The destinationIpAddress with the destination NetworkMask defines the IP address range.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

code PositiveInteger 0..1 attr Filter to match packets with the Icmp code.

type PositiveInteger 0..1 attr Filter to match packets with the Icmp type.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

<span id="page-43-0"></span>**Table A.7: IcmpRule**

*Note* Configuration of filter rules for ICMP (Internet Control Message Protocol).

*Class* **FirewallStateSwitchInterface**

Prototype

firewallState Machine

checksum Verification

checksum Verification

destinationIp Address

destination NetworkMask

differentiated ServiceCode Point

*Class* **IcmpRule**

*Base ARObject*

*Class* **Ipv4Rule**

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* [Ipv4Rule](#page-43-0)[.icmpRule,](#page-44-5) [Ipv6Rule](#page-44-1)[.icmpRule](#page-45-5)

*Note* Configuration of filter rules on IPv4 level. **Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[NetworkLayerRule](#page-46-0) Aggregated by* [FirewallRule](#page-41-0)[.networkLayerRule](#page-42-6)

4

<span id="page-44-5"></span>icmpRule [IcmpRule](#page-43-3) 0..1 aggr Configuration of filter rules for ICMP (Internet Control

moreFragments Boolean 0..1 attr Filter to match packets that have the moreFragments flag

<span id="page-44-4"></span>ttlMax PositiveInteger 0..1 attr Filter to match packets with a maximum ttl value (TimeTo

<span id="page-44-3"></span>ttlMin PositiveInteger 0..1 attr Filter to match packets with a minimum ttl value (TimeTo

<span id="page-44-1"></span>**Table A.8: Ipv4Rule**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

flowLabel PositiveInteger 0..1 attr Filter to match packets with a defined flow label.

hopLimit PositiveInteger 0..1 attr Filter to match packets with a minimum hop limit.

5

45 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

protocol PositiveInteger 0..1 attr Filter to match packets with a IP protocol number .

PositiveInteger 0..1 attr Filter to match packets with a ECN code point.

PositiveInteger 0..1 attr Filter to match packets with a minimum ipv4 header length.

Ip4AddressString 0..1 attr Filter to match packets with the source IPv4 address.

Ip4AddressString 0..1 attr Filter to match packets with the source IPv4 address

Ip6AddressString 0..1 attr Filter to match packets with the destination IPv6 address.

<span id="page-44-2"></span>Ip6AddressString 0..1 attr Filter to match packets with the destination IPv6 address

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

range. The destinationIpAddress with the destination NetworkMask defines the MAC address range.

Mask defines the IP address range. **Tags:** atp.Status=candidate

range. The sourceIpAddress with the sourceNetwork

Live defines the lifetime of data on the network).

Live defines the lifetime of data on the network).

Message Protocol).

in the Header set.

*Class* **Ipv4Rule**

explicit Congestion Notification

internetHeader Length

sourceIp Address

<span id="page-44-0"></span>sourceNetwork Mask

*Class* **Ipv6Rule**

destinationIp Address

destination NetworkMask

*Note* Configuration of filter rules on IPv6 level. **Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[NetworkLayerRule](#page-46-0) Aggregated by* [FirewallRule](#page-41-0)[.networkLayerRule](#page-42-6)

range. The sourceIpAddress with the sourceNetwork

generating the source code representation of this Mode

mode is active before any mode switches occurred.

4

Message Protocol).

extension header.

Ip6AddressString 0..1 attr Filter to match packets with the source IPv6 address.

Ip6AddressString 0..1 attr Filter to match packets with the source IPv6 address

priority.

Declaration.

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-46-2)*, *UploadableDesignElement*,

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

Mask defines the IP address range. **Tags:** atp.Status=candidate

<span id="page-45-5"></span>icmpRule [IcmpRule](#page-43-3) 0..1 aggr Configuration of filter rules for ICMP (Internet Control

nextHeader PositiveInteger 0..1 attr Filter to match packets with a defined type of an

trafficClass PositiveInteger 0..1 attr Filter to match packets with a defined traffic class or

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Aggregated by AtpClassifier*.atpFeature, [ModeDeclarationGroup.](#page-45-3)[modeDeclaration](#page-46-3)

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified. **Tags:** atp.recommendedPackage=ModeDeclarationGroups

*Attribute Type Mult. Kind Note*

<span id="page-45-1"></span>**Table A.9: Ipv6Rule**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

<span id="page-45-3"></span>**Table A.10: ModeDeclaration**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-45-2"></span>initialMode [ModeDeclaration](#page-45-1) 0..1 ref The initial mode of the ModeDeclarationGroup. This

5

46 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-45-4"></span>value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

*Class* **Ipv6Rule**

*Class* **ModeDeclaration**

*[Referrable](#page-46-2)*

*Class* **ModeDeclarationGroup**

*Aggregated by* ARPackage.element

sourceIp Address

<span id="page-45-0"></span>sourceNetwork Mask

**Stereotypes:** atpSplitable; atpVariation

Declaration.variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=modeDeclaration.shortName, mode

4

<span id="page-46-0"></span>**Table A.11: ModeDeclarationGroup**

<span id="page-46-1"></span>**Table A.12: NetworkLayerRule**

*Note* Configuration of a generic firewall rule that defines the individual bytes of a message that shall match.

<span id="page-46-2"></span>**Table A.13: PayloadBytePatternRule**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

5

47 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

\* aggr Configuration of bytes in the message, **Tags:** atp.Status=candidate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-46-3"></span>[ModeDeclaration](#page-45-1) \* aggr The ModeDeclarations collected in this ModeDeclaration Group.

**Tags:**

*Class* **ModeDeclarationGroup**

*Class NetworkLayerRule* (abstract)

*Aggregated by* [FirewallRule](#page-41-0)[.networkLayerRule](#page-42-6)

*Class* **PayloadBytePatternRule**

*Base ARObject*

*Base ARObject*

payloadByte PatternRulePart

*Subclasses* [Ipv4Rule,](#page-43-0) [Ipv6Rule](#page-44-1)

*Note* Configuration of filter rules on the Network layer **Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note* – – – – –

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Aggregated by* [FirewallRule](#page-41-0)[.payloadBytePatternRule](#page-42-7)

PayloadBytePattern

RulePart

*Class Referrable* (abstract)

*Base ARObject*

mode Declaration

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

SOME/IP header matches. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

in the SOME/IP header matches. **Tags:** atp.Status=candidate

in the SOME/IP header matches. **Tags:** atp.Status=candidate

the SOME/IP header matches. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

the SOME/IP header matches. **Tags:** atp.Status=candidate

Version in the SOME/IP header matches.

InterfaceId in the SOME/IP header matches.

<span id="page-47-1"></span>Boolean 0..1 attr Defines whether length verification is performed or not.

4

<span id="page-47-2"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-47-0"></span>**Table A.14: Referrable**

clientId PositiveInteger 0..1 attr Filter for SOME/IP messages in which the clientId in the

majorVersion PositiveInteger 0..1 attr Filter for SOME/IP messages in which the majorVersion

messageType PositiveInteger 0..1 attr Filter for SOME/IP messages in which the messageType

methodId PositiveInteger 0..1 attr Filter for SOME/IP messages in which the methodId in

protocolVersion PositiveInteger 0..1 attr Filter for SOME/IP messages in which the protocol

returnCode PositiveInteger 0..1 attr Filter for SOME/IP messages in which the returnCode in

**Table A.15: SomeipProtocolRule**

48 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

PositiveInteger 0..1 attr Filter for SOME/IP messages in which the service

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

*Class Referrable* (abstract)

*Class* **SomeipProtocolRule**

*Aggregated by* [FirewallRule](#page-41-0)[.someipRule](#page-42-8)

*Base ARObject*

*Note* Configuration of SOME/IP firewall rules

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

shortName Fragment

length Verification

serviceInterface

Id

in the SOME/IP header matches. **Tags:** atp.Status=candidate

Id in the SOME/IP header matches. **Tags:** atp.Status=candidate

Version in the SOME/IP header is smaller or equal than

Version in the SOME/IP header is smaller or equal than

Version in the SOME/IP header is greater or equal than

Version in the SOME/IP header is greater or equal than

InstanceId in the SOME/IP header matches.

InterfaceId in the SOME/IP header matches.

*Class* **SomeipSdRule**

*Base ARObject*

<span id="page-48-4"></span>maxMajor Version

<span id="page-48-2"></span>maxMinor Version

<span id="page-48-3"></span>minMajor Version

<span id="page-48-1"></span>minMinor Version

Id

Id

serviceInstance

serviceInterface

*Class* **StateDependentFirewall**

**Tags:**

*Aggregated by* ARPackage.element

*Note* Firewall rules that are defined in a firewall state

*Attribute Type Mult. Kind Note*

atp.Status=candidate

*Aggregated by* [FirewallRule](#page-41-0)[.someipSdRule](#page-42-9)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

entryType PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the entryType

eventGroupId PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the eventGroup

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the Major

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the Minor

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the Major

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the Minor

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the service

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the service

<span id="page-48-5"></span>**Table A.16: SomeipSdRule**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

atp.recommendedPackage=StateDependentFirewallRules

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-46-2)*, *UploadableDesignElement*, *UploadablePackageElement*

5

49 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

maxMajorVersion.

maxMinorVersion.

minMajorVersion.

minMinorVersion.

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

*Note* Configuration of SOME/IP Service Discovery firewall rules

<span id="page-48-0"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

If one of the referenced ModeDeclarations is the current firewall state then the firewall rule shall be considered as

**InstanceRef implemented by:** FirewallStateInFirwall

Sessions that are allowed to be established.

**Tags:** atp.Status=candidate

based on TCP flags or not. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

VehicleMode is not yet set. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

StateSwitchInterfaceInstanceRef

[FirewallRuleProps](#page-42-0) \* aggr Collection of firewall rules that apply in the vehicle mode

active.

PositiveInteger 0..1 attr This attribute defines the maximal number of TCP

<span id="page-49-5"></span>timeoutCheck PositiveInteger 0..1 attr This attribute defines the TCP Session timeout in seconds

<span id="page-49-0"></span>**Table A.18: TcpRule**

<span id="page-49-3"></span>Boolean 0..1 attr This attribute defines whether the StateManagement is

<span id="page-49-1"></span>Boolean 0..1 attr Defines whether checksum verification is performed or not.

5

50 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

4

firewallState [ModeDeclaration](#page-45-1) \* iref Reference to firewall states in which the Firewall is active.

<span id="page-49-2"></span>**Table A.17: StateDependentFirewall**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

<span id="page-49-6"></span>defaultAction FirewallActionEnum 0..1 attr This attribute defines a defaultAction in case that the

*Class* **StateDependentFirewall**

<span id="page-49-7"></span>firewallRule Props (ordered)

<span id="page-49-4"></span>numberOf ParallelTcp Sessions

state Management BasedOnTcp Flags

*Class* **TcpRule**

*Note* Configuration of TCP filter rules.

*Base ARObject*, *[TransportLayerRule](#page-49-0) Aggregated by* [FirewallRule](#page-41-0)[.transportLayerRule](#page-42-10)

*Class TransportLayerRule* (abstract)

*Aggregated by* [FirewallRule](#page-41-0)[.transportLayerRule](#page-42-10)

*Base ARObject*

checksum Verification

*Subclasses* [TcpRule,](#page-49-2) UdpRule

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Note* Configuration of filter rules on Transport Layer level. **Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

4

<span id="page-50-3"></span>PositiveInteger 0..1 attr Filter to match packets with the maximum destination

PositiveInteger 0..1 attr Filter to match packets with the maximum source UDP/

<span id="page-50-2"></span>PositiveInteger 0..1 attr Filter to match packets with the minimum destination

PositiveInteger 0..1 attr Filter to match packets with the minimum source UDP/

**Table A.19: TransportLayerRule**

51 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

UDP/TCP port number. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

UDP/TCP port number. **Tags:** atp.Status=candidate

TCP port number.

TCP port number.

*Class TransportLayerRule* (abstract)

maxDestination PortNumber

<span id="page-50-1"></span>maxSourcePort Number

minDestination PortNumber

<span id="page-50-0"></span>minSourcePort Number

<span id="page-51-0"></span>**B Platform Extension API (normative)**

The focus of the APIs in this section are for OEM-specific platform extensions. The abstraction of the interfaces is lower which could lead to a higher machine dependency.

52 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-52-0"></span>**C Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-33-0) and [9\)](#page-38-0) can also be

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

53 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

provider. Additional interfaces, parameters and return values can be added.

<span id="page-52-1"></span>**C.1 Overview**

<span id="page-52-2"></span>**C.2 Interface Tables**

No content.

might depend e.g. on the used Operating System.

used for interaction between Functional Clusters.

<span id="page-53-0"></span>**D History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**TOSAR Release R22-11**

**Number Heading**

[\[AP\\_SWS\\_Fw\\_-](#page-13-3)

[\[AP\\_SWS\\_Fw\\_-](#page-13-4)

[\[AP\\_SWS\\_Fw\\_-](#page-13-2)

[\[AP\\_SWS\\_Fw\\_-](#page-14-4)

[\[AP\\_SWS\\_Fw\\_-](#page-14-1)

[\[AP\\_SWS\\_Fw\\_-](#page-14-2)

[\[AP\\_SWS\\_Fw\\_-](#page-14-3)

[\[AP\\_SWS\\_Fw\\_-](#page-15-1)

[\[AP\\_SWS\\_Fw\\_-](#page-15-2)

[\[AP\\_SWS\\_Fw\\_-](#page-15-3)

[\[AP\\_SWS\\_Fw\\_-](#page-15-4)

[\[AP\\_SWS\\_Fw\\_-](#page-15-5)

[\[AP\\_SWS\\_Fw\\_-](#page-15-6)

[\[AP\\_SWS\\_Fw\\_-](#page-16-2)

[\[AP\\_SWS\\_Fw\\_-](#page-16-3)

[00001\]](#page-13-3)

[00002\]](#page-13-4)

[30001\]](#page-13-2)

[30002\]](#page-14-4)

[30003\]](#page-14-1)

[30004\]](#page-14-2)

[30005\]](#page-14-3)

[30006\]](#page-15-1)

[30007\]](#page-15-2)

[30008\]](#page-15-3)

[30009\]](#page-15-4)

[30010\]](#page-15-5)

[30011\]](#page-15-6)

[30012\]](#page-16-2)

[30013\]](#page-16-3)

<span id="page-53-2"></span>**D.1.1 Added Specification Items in R22-11**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-53-1"></span>**D.1 Traceable item history of this document according to AU-**

5

54 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

4

5

55 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**Number Heading**

[\[AP\\_SWS\\_Fw\\_-](#page-16-4)

[\[AP\\_SWS\\_Fw\\_-](#page-17-1)

[\[AP\\_SWS\\_Fw\\_-](#page-17-2)

[\[AP\\_SWS\\_Fw\\_-](#page-17-3)

[\[AP\\_SWS\\_Fw\\_-](#page-17-4)

[\[AP\\_SWS\\_Fw\\_-](#page-18-1)

[\[AP\\_SWS\\_Fw\\_-](#page-18-2)

[\[AP\\_SWS\\_Fw\\_-](#page-18-3)

[\[AP\\_SWS\\_Fw\\_-](#page-18-4)

[\[AP\\_SWS\\_Fw\\_-](#page-18-5)

[\[AP\\_SWS\\_Fw\\_-](#page-19-2)

[\[AP\\_SWS\\_Fw\\_-](#page-19-3)

[\[AP\\_SWS\\_Fw\\_-](#page-19-4)

[\[AP\\_SWS\\_Fw\\_-](#page-20-2)

[\[AP\\_SWS\\_Fw\\_-](#page-20-3)

[\[AP\\_SWS\\_Fw\\_-](#page-20-4)

[\[AP\\_SWS\\_Fw\\_-](#page-21-2)

[\[AP\\_SWS\\_Fw\\_-](#page-21-3)

[\[AP\\_SWS\\_Fw\\_-](#page-21-4)

[\[AP\\_SWS\\_Fw\\_-](#page-21-5)

[\[AP\\_SWS\\_Fw\\_-](#page-21-6)

[\[AP\\_SWS\\_Fw\\_-](#page-22-1)

[30014\]](#page-16-4)

[30015\]](#page-17-1)

[30016\]](#page-17-2)

[30017\]](#page-17-3)

[30018\]](#page-17-4)

[30019\]](#page-18-1)

[30020\]](#page-18-2)

[30021\]](#page-18-3)

[30022\]](#page-18-4)

[30023\]](#page-18-5)

[30024\]](#page-19-2)

[30025\]](#page-19-3)

[30026\]](#page-19-4)

[40001\]](#page-20-2)

[40002\]](#page-20-3)

[40003\]](#page-20-4)

[40004\]](#page-21-2)

[40005\]](#page-21-3)

[40006\]](#page-21-4)

[40007\]](#page-21-5)

[40008\]](#page-21-6)

[40009\]](#page-22-1)

4

5

56 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**Number Heading**

[\[AP\\_SWS\\_Fw\\_-](#page-22-2)

[\[AP\\_SWS\\_Fw\\_-](#page-22-3)

[\[AP\\_SWS\\_Fw\\_-](#page-22-4)

[\[AP\\_SWS\\_Fw\\_-](#page-24-0)

[\[AP\\_SWS\\_Fw\\_-](#page-28-0)

[\[AP\\_SWS\\_Fw\\_-](#page-29-1)

[\[AP\\_SWS\\_Fw\\_-](#page-29-2)

[\[AP\\_SWS\\_Fw\\_-](#page-30-0)

[\[AP\\_SWS\\_Fw\\_-](#page-30-1)

[\[AP\\_SWS\\_Fw\\_-](#page-30-2)

[\[AP\\_SWS\\_Fw\\_-](#page-30-3)

[\[AP\\_SWS\\_Fw\\_-](#page-30-4)

[\[AP\\_SWS\\_Fw\\_-](#page-31-0)

[\[AP\\_SWS\\_Fw\\_-](#page-31-1)

[\[AP\\_SWS\\_Fw\\_-](#page-31-2)

[\[AP\\_SWS\\_Fw\\_-](#page-31-3)

[\[AP\\_SWS\\_Fw\\_-](#page-31-4)

[\[AP\\_SWS\\_Fw\\_-](#page-31-5)

[\[AP\\_SWS\\_Fw\\_-](#page-31-6)

[\[AP\\_SWS\\_Fw\\_-](#page-31-7)

[\[AP\\_SWS\\_Fw\\_-](#page-31-8)

[\[AP\\_SWS\\_Fw\\_-](#page-32-0)

[40010\]](#page-22-2)

[40011\]](#page-22-3)

[40012\]](#page-22-4)

[60001\]](#page-24-0)

[60002\]](#page-28-0)

[60003\]](#page-29-1)

[60004\]](#page-29-2)

[60005\]](#page-30-0)

[60006\]](#page-30-1)

[60007\]](#page-30-2)

[60008\]](#page-30-3)

[60009\]](#page-30-4)

[60010\]](#page-31-0)

[60011\]](#page-31-1)

[60012\]](#page-31-2)

[60013\]](#page-31-3)

[60014\]](#page-31-4)

[60015\]](#page-31-5)

[60016\]](#page-31-6)

[60017\]](#page-31-7)

[60018\]](#page-31-8)

[60019\]](#page-32-0)

4

Generated header files for [FirewallStateSwitchInterface](#page-34-5)

Definition of enumerators of [FirewallStateSwitchInterface](#page-34-5)

Enumeration for [FirewallStateSwitchInterface](#page-34-5)

5

57 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**Number Heading**

[\[AP\\_SWS\\_Fw\\_-](#page-24-1)

[\[AP\\_SWS\\_Fw\\_-](#page-25-0)

[\[AP\\_SWS\\_Fw\\_-](#page-25-1)

[\[AP\\_SWS\\_Fw\\_-](#page-25-2)

[\[AP\\_SWS\\_Fw\\_-](#page-26-0)

[\[AP\\_SWS\\_Fw\\_-](#page-26-1)

[\[AP\\_SWS\\_Fw\\_-](#page-26-2)

[\[AP\\_SWS\\_Fw\\_-](#page-27-0)

[\[AP\\_SWS\\_Fw\\_-](#page-27-1)

[\[AP\\_SWS\\_Fw\\_-](#page-27-2)

[\[AP\\_SWS\\_Fw\\_-](#page-28-1)

[\[AP\\_SWS\\_Fw\\_-](#page-28-2)

[\[AP\\_SWS\\_Fw\\_-](#page-33-3)

[\[AP\\_SWS\\_Fw\\_-](#page-33-4)

[\[AP\\_SWS\\_Fw\\_-](#page-33-5)

[\[AP\\_SWS\\_Fw\\_-](#page-34-2)

[\[AP\\_SWS\\_Fw\\_-](#page-34-3)

[\[AP\\_SWS\\_Fw\\_-](#page-35-0)

[\[AP\\_SWS\\_Fw\\_-](#page-35-1)

[\[AP\\_SWS\\_Fw\\_-](#page-35-2)

[\[AP\\_SWS\\_Fw\\_-](#page-36-1)

[\[AP\\_SWS\\_Fw\\_-](#page-36-2)

[60020\]](#page-24-1)

[60021\]](#page-25-0)

[60022\]](#page-25-1)

[60023\]](#page-25-2)

[60024\]](#page-26-0)

[60025\]](#page-26-1)

[60026\]](#page-26-2)

[60027\]](#page-27-0)

[60028\]](#page-27-1)

[60029\]](#page-27-2)

[60030\]](#page-28-1)

[60031\]](#page-28-2)

[80001\]](#page-33-3)

[81001\]](#page-33-4)

[81002\]](#page-33-5)

[82001\]](#page-34-2)

[82002\]](#page-34-3)

[82003\]](#page-35-0)

[82004\]](#page-35-1)

[82005\]](#page-35-2)

[82006\]](#page-36-1)

[82007\]](#page-36-2)

4

**Table D.1: Added Specification Items in R22-11**

<span id="page-57-2"></span>**D.2 Constraint and Specification Item History of this document**

[\[AP\\_SWS\\_Fw\\_00001\]](#page-13-3) [\[AP\\_SWS\\_Fw\\_00002\]](#page-13-4) [\[AP\\_SWS\\_Fw\\_30001\]](#page-13-2) [\[AP\\_SWS\\_-](#page-14-4) [Fw\\_30002\]](#page-14-4) [\[AP\\_SWS\\_Fw\\_30003\]](#page-14-1) [\[AP\\_SWS\\_Fw\\_30004\]](#page-14-2) [\[AP\\_SWS\\_Fw\\_30005\]](#page-14-3) [\[AP\\_SWS\\_Fw\\_30006\]](#page-15-1) [\[AP\\_SWS\\_Fw\\_30007\]](#page-15-2) [\[AP\\_SWS\\_Fw\\_30008\]](#page-15-3) [\[AP\\_SWS\\_-](#page-15-4) [Fw\\_30009\]](#page-15-4) [\[AP\\_SWS\\_Fw\\_30010\]](#page-15-5) [\[AP\\_SWS\\_Fw\\_30011\]](#page-15-6) [\[AP\\_SWS\\_Fw\\_30012\]](#page-16-2) [\[AP\\_SWS\\_Fw\\_30013\]](#page-16-3) [\[AP\\_SWS\\_Fw\\_30014\]](#page-16-4) [\[AP\\_SWS\\_Fw\\_30015\]](#page-17-1) [\[AP\\_SWS\\_-](#page-17-2) [Fw\\_30016\]](#page-17-2) [\[AP\\_SWS\\_Fw\\_30017\]](#page-17-3) [\[AP\\_SWS\\_Fw\\_30018\]](#page-17-4) [\[AP\\_SWS\\_Fw\\_30019\]](#page-18-1) [\[AP\\_SWS\\_Fw\\_30020\]](#page-18-2) [\[AP\\_SWS\\_Fw\\_30021\]](#page-18-3) [\[AP\\_SWS\\_Fw\\_30022\]](#page-18-4) [\[AP\\_SWS\\_-](#page-18-5) [Fw\\_30023\]](#page-18-5) [\[AP\\_SWS\\_Fw\\_30024\]](#page-19-2) [\[AP\\_SWS\\_Fw\\_30025\]](#page-19-3) [\[AP\\_SWS\\_Fw\\_30026\]](#page-19-4) [\[AP\\_SWS\\_Fw\\_40001\]](#page-20-2) [\[AP\\_SWS\\_Fw\\_40002\]](#page-20-3) [\[AP\\_SWS\\_Fw\\_40003\]](#page-20-4) [\[AP\\_SWS\\_-](#page-21-2) [Fw\\_40004\]](#page-21-2) [\[AP\\_SWS\\_Fw\\_40005\]](#page-21-3) [\[AP\\_SWS\\_Fw\\_40010\]](#page-22-2) [\[AP\\_SWS\\_Fw\\_40012\]](#page-22-4) [\[AP\\_SWS\\_Fw\\_60001\]](#page-24-0) [\[AP\\_SWS\\_Fw\\_60002\]](#page-28-0) [\[AP\\_SWS\\_Fw\\_60003\]](#page-29-1) [\[AP\\_SWS\\_-](#page-29-2) [Fw\\_60004\]](#page-29-2) [\[AP\\_SWS\\_Fw\\_60005\]](#page-30-0) [\[AP\\_SWS\\_Fw\\_60006\]](#page-30-1) [\[AP\\_SWS\\_Fw\\_60007\]](#page-30-2) [\[AP\\_SWS\\_Fw\\_60008\]](#page-30-3) [\[AP\\_SWS\\_Fw\\_60009\]](#page-30-4) [\[AP\\_SWS\\_Fw\\_60010\]](#page-31-0) [\[AP\\_SWS\\_-](#page-31-1) [Fw\\_60011\]](#page-31-1) [\[AP\\_SWS\\_Fw\\_60012\]](#page-31-2) [\[AP\\_SWS\\_Fw\\_60013\]](#page-31-3) [\[AP\\_SWS\\_Fw\\_60014\]](#page-31-4) [\[AP\\_SWS\\_Fw\\_60015\]](#page-31-5) [\[AP\\_SWS\\_Fw\\_60016\]](#page-31-6) [\[AP\\_SWS\\_Fw\\_60017\]](#page-31-7) [\[AP\\_SWS\\_-](#page-31-8) [Fw\\_60018\]](#page-31-8) [\[AP\\_SWS\\_Fw\\_60019\]](#page-32-0) [\[AP\\_SWS\\_Fw\\_60020\]](#page-24-1) [\[AP\\_SWS\\_Fw\\_60021\]](#page-25-0)

58 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**Number Heading**

<span id="page-57-0"></span>**D.1.2 Changed Specification Items in R22-11**

<span id="page-57-1"></span>**D.1.3 Deleted Specification Items in R22-11**

<span id="page-57-3"></span>**D.2.1 Added Specification Items in R23-11**

<span id="page-57-4"></span>**D.2.2 Changed Specification Items in R23-11**

**according to AUTOSAR Release 23-11**

[\[AP\\_SWS\\_Fw\\_31001\]](#page-14-5) [\[AP\\_SWS\\_Fw\\_31002\]](#page-14-6) [\[AP\\_SWS\\_Fw\\_61000\]](#page-23-2)

[\[AP\\_SWS\\_Fw\\_-](#page-36-3)

[82008\]](#page-36-3)

none

none

[\[AP\\_SWS\\_Fw\\_60022\]](#page-25-1) [\[AP\\_SWS\\_Fw\\_60023\]](#page-25-2) [\[AP\\_SWS\\_Fw\\_60024\]](#page-26-0) [\[AP\\_SWS\\_-](#page-26-1) [Fw\\_60025\]](#page-26-1) [\[AP\\_SWS\\_Fw\\_60026\]](#page-26-2) [\[AP\\_SWS\\_Fw\\_60027\]](#page-27-0) [\[AP\\_SWS\\_Fw\\_60028\]](#page-27-1) [\[AP\\_SWS\\_Fw\\_60029\]](#page-27-2) [\[AP\\_SWS\\_Fw\\_60030\]](#page-28-1) [\[AP\\_SWS\\_Fw\\_60031\]](#page-28-2) [\[AP\\_SWS\\_-](#page-33-3) [Fw\\_80001\]](#page-33-3) [\[AP\\_SWS\\_Fw\\_81001\]](#page-33-4) [\[AP\\_SWS\\_Fw\\_81002\]](#page-33-5) [\[AP\\_SWS\\_Fw\\_82001\]](#page-34-2) [\[AP\\_SWS\\_Fw\\_82002\]](#page-34-3) [\[AP\\_SWS\\_Fw\\_82003\]](#page-35-0) [\[AP\\_SWS\\_Fw\\_82004\]](#page-35-1) [\[AP\\_SWS\\_Fw\\_-](#page-35-2)

59 of 59 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

[82005\]](#page-35-2) [\[AP\\_SWS\\_Fw\\_82006\]](#page-36-1) [\[AP\\_SWS\\_Fw\\_82007\]](#page-36-2) [\[AP\\_SWS\\_Fw\\_82008\]](#page-36-3)

<span id="page-58-0"></span>**D.2.3 Deleted Specification Items in R23-11**

none