**Document Title** Specification of Firewall in

**Document Change History**

1 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1063

Adaptive Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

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

[7.1 Architecture Overview](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2 Functional cluster life-cycle](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3 Network packet inspection](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3.1 Stateless packet inspection](#page-14-0) . . . . . . . . . . . . . . . . . . . 15 [7.3.1.1 Inspection of not modeled protocols](#page-15-0) . . . . . . . . . 16 [7.3.2 Stateful packet inspection](#page-16-0) . . . . . . . . . . . . . . . . . . . . 17 [7.3.3 Deep packet inspection](#page-16-1) . . . . . . . . . . . . . . . . . . . . . 17 [7.3.3.1 SOME/IP](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3.3.2 DDS](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3.3.3 DoIP](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.3.4 Generic inspection](#page-19-1) . . . . . . . . . . . . . . . . . . . 20

[7.4 Network packet filtering](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4.1 Allowlists and Blocklists](#page-20-1) . . . . . . . . . . . . . . . . . . . . . 21 [7.4.2 Rate limiting](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.4.3 State dependent filtering](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22 [7.5 Firewall Rule Management](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.6 Security Events](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6.1 SEvs raised by the firewall](#page-23-1) . . . . . . . . . . . . . . . . . . . 24 [7.6.2 Raising SEvs](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[8 API specification](#page-32-0) 33

3 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

[8.1 API Header Files](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2 API Common Data Types](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3 API Reference](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.1 FirewallStateSwitchInterface](#page-33-1) . . . . . . . . . . . . . . . . . . 34

[2.1 Acronyms](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Abbreviations](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . 7 [3.2 Further applicable specification](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Known limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Adaptive Intrusion Detection System Manager](#page-9-1) . . . . . . . . . . . . . . 10 [5.2 Update & Configuration Management](#page-9-2) . . . . . . . . . . . . . . . . . . . 10

**Contents**

[8.3.1.1 SwitchFirewallState](#page-35-0) . . . . . . . . . . . . . . . . . . . 36

[9 Service Interfaces](#page-36-0) 37

[A Mentioned Manifest Elements](#page-37-0) 38

[B Platform Extension API \(normative\)](#page-48-0) 49

[C Interfaces to other Functional Clusters \(informative\)](#page-49-0) 50

[D History of Constraints and Specification Items](#page-50-0) 51

4 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

[D.1 Constraint and Specification Item History of this document according](#page-50-1)

[C.1 Overview](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [C.2 Interface Tables](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50

[to AUTOSAR Release 22-11](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . 51 [D.1.1 Added Traceables in R22-11](#page-50-2) . . . . . . . . . . . . . . . . . . 51 [D.1.2 Changed Traceables in R22-11](#page-50-3) . . . . . . . . . . . . . . . . . 51 [D.1.3 Deleted Traceables in R22-11](#page-51-0) . . . . . . . . . . . . . . . . . 52

<span id="page-4-0"></span>**1 Introduction and functional overview**

Firewall.

Intrusion Prevention Systems.

This specification describes the functionality and services for the functional cluster

The FC Firewall manages and configures the host-based firewall on the ECU where the Adaptive Platform is deployed on. To this end, the FC Firewall configures the underlying Firewall engine according to the Firewall Rule configuration deployed with the manifests. Additionally, the FC Firewall offers interfaces to adapt the Firewall rule configuration during runtime, e.g. to adapt for different vehicle contexts or to support

5 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

**Acronym: Description:**

<span id="page-5-1"></span>**2.1 Acronyms**

<span id="page-5-2"></span>**2.2 Abbreviations**

**Abbreviation: Description:**

<span id="page-5-15"></span><span id="page-5-14"></span>IdsM IDS Manager IdsR IDS Reporter IP Internet Protocol SEv Security Event

<span id="page-5-7"></span>DDS Data Distribution Service

<span id="page-5-13"></span><span id="page-5-8"></span>DoIP Diagnostics over IP IDS Intrusion Detection System

<span id="page-5-9"></span>DDSI-RTPS DDS Real-Time Publish Subscribe Protocol

<span id="page-5-16"></span><span id="page-5-6"></span>SOME/IP Service oriented Middleware over IP TCP Transmission control protocol UCM Update & Configuration Management

<span id="page-5-12"></span>UDP User datagram protocol

wall module that are not included in the [\[1,](#page-6-2) AUTOSAR glossary].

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

6 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

incoming and outgoing network traffic and grants or rejects network access between two or more Electronic Control Units (ECU) or between network zones (e.g. vehicle domain (ADAS, infotainment, diagnostics etc), trusted/non-trusted

action in case a network packet matches the pattern (e.g., block or allow the

diagnostic session, ...) and can be set by a user application. Based on the currently active Firewall State, a specific set of [Firewall Rule](#page-5-3)s matching the

<span id="page-6-0"></span>**3 Related documentation**

ing document complement this specification:

Model, including the modeling of the [FC Firewall](#page-5-4).

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-6-6"></span>[5] Specification of Intrusion Detection System Manager for Adaptive Platform

<span id="page-6-12"></span>[11] Road vehicles – Diagnostic communication over Internet Protocol (DoIP) – Part 2: Network and transport layer requirements and services (Release 2019-12)

7 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

<span id="page-6-7"></span>[6] Specification of Update and Configuration Management AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<https://ieeexplore.ieee.org/document/7428776>

<span id="page-6-10"></span>[9] SOME/IP Service Discovery Protocol Specification

<span id="page-6-11"></span>[10] DDS Interoperability Wire Protocol, Version 2.2 <http://www.omg.org/spec/DDSI-RTPS/2.2>

AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

tion level.

<span id="page-6-2"></span>[1] Glossary

AUTOSAR\_TR\_Glossary

<span id="page-6-3"></span>[2] Requirements on Firewall AUTOSAR\_RS\_Firewall

<span id="page-6-4"></span>[3] Specification of Manifest

<span id="page-6-8"></span>[7] IEEE Standard for Ethernet

<http://www.iso.org>

<span id="page-6-9"></span>[8] SOME/IP Protocol Specification

AUTOSAR\_PRS\_SOMEIPProtocol

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-6-5"></span>[4] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

This document provides the software specification for the [FC Firewall](#page-5-4). The follow-

• **RS\_Firewall** [\[2\]](#page-6-3): Requirement specification of the AUTOSAR firewall on Founda-

• **TPS\_ManifestSpecification** [\[3\]](#page-6-4): Specification of the Adaptive AUTOSAR Meta-

<span id="page-7-0"></span>**3.2 Further applicable specification**

of the [FC Firewall](#page-5-4).

AUTOSAR provides a core specification [\[4\]](#page-6-5) which is also applicable for the [FC Fire](#page-5-4)[wall](#page-5-4). The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required specification for implementation

8 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

<span id="page-8-0"></span>**4 Constraints and assumptions**

• Firewall rule (de-)activation during runtime

9 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

<span id="page-8-1"></span>**4.1 Known limitations**

Features not supported for this release:

• Support for OEM-defined SEVs

<span id="page-9-0"></span>**5 Dependencies to other Functional Clusters**

The FC Firewall generates Security Events (SEvs) and raises them towards the Adaptive Intrusion Detection System Manager (AIdsm). Hence the FC Firewall re-

Update & Configuration Management [\[6\]](#page-6-7) can be used to update the firewall rules by

10 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

<span id="page-9-1"></span>**5.1 Adaptive Intrusion Detection System Manager**

updating the manifests that contain the firewall rule configuration.

<span id="page-9-2"></span>**5.2 Update & Configuration Management**

quires the existence of an AIdsm [\[5\]](#page-6-6).

[\[AP\\_SWS\\_Fw\\_30005\]](#page-14-3) [\[AP\\_SWS\\_Fw\\_30006\]](#page-14-4) [\[AP\\_SWS\\_Fw\\_30007\]](#page-15-1) [\[AP\\_SWS\\_Fw\\_30008\]](#page-15-2) [\[AP\\_SWS\\_Fw\\_30009\]](#page-15-3) [\[AP\\_SWS\\_Fw\\_30010\]](#page-15-4)

[\[AP\\_SWS\\_Fw\\_30015\]](#page-17-1) [\[AP\\_SWS\\_Fw\\_30016\]](#page-17-2) [\[AP\\_SWS\\_Fw\\_30017\]](#page-17-3) [\[AP\\_SWS\\_Fw\\_30018\]](#page-18-1) [\[AP\\_SWS\\_Fw\\_30019\]](#page-18-2) [\[AP\\_SWS\\_Fw\\_30020\]](#page-18-3) [\[AP\\_SWS\\_Fw\\_30021\]](#page-18-4) [\[AP\\_SWS\\_Fw\\_30022\]](#page-18-5) [\[AP\\_SWS\\_Fw\\_30023\]](#page-19-2) [\[AP\\_SWS\\_Fw\\_30024\]](#page-19-3) [\[AP\\_SWS\\_Fw\\_30025\]](#page-19-4) [\[AP\\_SWS\\_Fw\\_30026\]](#page-20-2)

[\[AP\\_SWS\\_Fw\\_40008\]](#page-22-1) [\[AP\\_SWS\\_Fw\\_40009\]](#page-22-2) [\[AP\\_SWS\\_Fw\\_40010\]](#page-22-3) [\[AP\\_SWS\\_Fw\\_40011\]](#page-22-4) [\[AP\\_SWS\\_Fw\\_40012\]](#page-22-5) [\[AP\\_SWS\\_Fw\\_80001\]](#page-32-3) [\[AP\\_SWS\\_Fw\\_81001\]](#page-32-4) [\[AP\\_SWS\\_Fw\\_81002\]](#page-32-5) [\[AP\\_SWS\\_Fw\\_82001\]](#page-33-2) [\[AP\\_SWS\\_Fw\\_82002\]](#page-33-3) [\[AP\\_SWS\\_Fw\\_82003\]](#page-34-0) [\[AP\\_SWS\\_Fw\\_82004\]](#page-34-1) [\[AP\\_SWS\\_Fw\\_82005\]](#page-34-2) [\[AP\\_SWS\\_Fw\\_82006\]](#page-34-3) [\[AP\\_SWS\\_Fw\\_82007\]](#page-35-1) [\[AP\\_SWS\\_Fw\\_82008\]](#page-35-2)

[\[AP\\_SWS\\_Fw\\_60003\]](#page-28-1) [\[AP\\_SWS\\_Fw\\_60004\]](#page-28-2) [\[AP\\_SWS\\_Fw\\_60005\]](#page-29-0) [\[AP\\_SWS\\_Fw\\_60006\]](#page-29-1) [\[AP\\_SWS\\_Fw\\_60007\]](#page-29-2) [\[AP\\_SWS\\_Fw\\_60008\]](#page-29-3) [\[AP\\_SWS\\_Fw\\_60009\]](#page-30-0) [\[AP\\_SWS\\_Fw\\_60010\]](#page-30-1) [\[AP\\_SWS\\_Fw\\_60011\]](#page-30-2) [\[AP\\_SWS\\_Fw\\_60012\]](#page-30-3) [\[AP\\_SWS\\_Fw\\_60013\]](#page-30-4) [\[AP\\_SWS\\_Fw\\_60014\]](#page-30-5) [\[AP\\_SWS\\_Fw\\_60015\]](#page-30-6) [\[AP\\_SWS\\_Fw\\_60016\]](#page-31-0) [\[AP\\_SWS\\_Fw\\_60017\]](#page-31-1) [\[AP\\_SWS\\_Fw\\_60018\]](#page-31-2) [\[AP\\_SWS\\_Fw\\_60019\]](#page-31-3) [\[AP\\_SWS\\_Fw\\_60020\]](#page-24-1) [\[AP\\_SWS\\_Fw\\_60021\]](#page-24-2) [\[AP\\_SWS\\_Fw\\_60022\]](#page-24-3) [\[AP\\_SWS\\_Fw\\_60023\]](#page-25-0) [\[AP\\_SWS\\_Fw\\_60024\]](#page-25-1) [\[AP\\_SWS\\_Fw\\_60025\]](#page-25-2) [\[AP\\_SWS\\_Fw\\_60026\]](#page-26-0) [\[AP\\_SWS\\_Fw\\_60027\]](#page-26-1) [\[AP\\_SWS\\_Fw\\_60028\]](#page-26-2) [\[AP\\_SWS\\_Fw\\_60029\]](#page-27-1) [\[AP\\_SWS\\_Fw\\_60030\]](#page-27-2)

[\[AP\\_SWS\\_Fw\\_30011\]](#page-15-5)

[\[AP\\_SWS\\_Fw\\_30014\]](#page-16-4)

[\[AP\\_SWS\\_Fw\\_40003\]](#page-20-5)

[\[AP\\_SWS\\_Fw\\_60031\]](#page-28-3)

The following tables reference the requirements specified in [\[2\]](#page-6-3) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

<span id="page-10-3"></span>**[FO\_RS\_Fw\_00001]** Stateless filtering of network traffic [\[AP\\_SWS\\_Fw\\_30003\]](#page-14-1) [\[AP\\_SWS\\_Fw\\_30004\]](#page-14-2)

<span id="page-10-4"></span>**[FO\_RS\_Fw\_00002]** Stateful filtering of network traffic [\[AP\\_SWS\\_Fw\\_30012\]](#page-16-2) [\[AP\\_SWS\\_Fw\\_30013\]](#page-16-3)

<span id="page-10-6"></span>**[FO\_RS\_Fw\_00004]** Allow list and block list configuration [\[AP\\_SWS\\_Fw\\_40001\]](#page-20-3) [\[AP\\_SWS\\_Fw\\_40002\]](#page-20-4)

<span id="page-10-8"></span><span id="page-10-7"></span><span id="page-10-2"></span>**[FO\_RS\_Fw\_00005]** Rule-Based filtering of network traffic [\[AP\\_SWS\\_Fw\\_30001\]](#page-13-2) [\[AP\\_SWS\\_Fw\\_30002\]](#page-14-5) **[FO\_RS\_Fw\_00006]** Rate Limiting [\[AP\\_SWS\\_Fw\\_40004\]](#page-21-2) [\[AP\\_SWS\\_Fw\\_40005\]](#page-21-3) **[FO\_RS\_Fw\_00007]** State-dependent Filtering [\[AP\\_SWS\\_Fw\\_40006\]](#page-21-4) [\[AP\\_SWS\\_Fw\\_40007\]](#page-21-5)

<span id="page-10-9"></span>**[FO\_RS\_Fw\_00008]** Raising of security Alerts [\[AP\\_SWS\\_Fw\\_60001\]](#page-24-0) [\[AP\\_SWS\\_Fw\\_60002\]](#page-27-0)

<span id="page-10-1"></span>**[FO\_RS\_Fw\_00010]** Initialization of the Firewall [\[AP\\_SWS\\_Fw\\_00001\]](#page-13-3) [\[AP\\_SWS\\_Fw\\_00002\]](#page-13-4)

**Table 6.1: RequirementsTracing**

11 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

<span id="page-10-0"></span>**6 Requirements Tracing**

<span id="page-10-5"></span>**[FO\_RS\_Fw\_00003]** Deep Packet Inspection of network traffic

<span id="page-11-0"></span>**7 Functional specification**

case), the firewall carries out a default action.

Network packet

Network packet pattern

Network packet pattern

The [FC Firewall](#page-5-4) serves as a management cluster that abstracts the underlying firewall engine and configures it according to the firewall filter rules provided by the manifests. The actual filtering of the network traffic is carried out by the firewall engine, which can be realized in different ways on different levels, e.g. by inspecting traffic within the TCP/IP stack provided by the operating system, by leveraging hardware inspection capabilities and performing the inspection on hardware level or by inspecting different aspects on different layers and perform deep packet inspection at higher level closer to the application, for instance. The functional cluster firewall does not mandate a specific solution buts lets the implementer choose the best solution for their use-case.

The general behavior of a firewall can be described as follows: The [FC Firewall](#page-5-4) manages a list of expected network packet patterns, where each pattern is associated with a respective action (e.g. allow or block the network packet). The combination of network packet pattern and action is called a [FirewallRule](#page-39-0). For every network packet that passes the network stack (ingress and egress), the firewall compares the network packet against the list of patterns. In case of a pattern match, the firewall carries out the action associated with the pattern. If not pattern matches (no-match

#1 Network packet pattern Firewall action

#2 Firewall action

Pattern match

#3 Firewall action

**Figure 7.1: Pattern matching mechanism**

12 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

Pattern no-match

Default Firewall action

<span id="page-11-1"></span>**7.1 Architecture Overview**

Firewall State

application

The [FirewallRule](#page-39-0)s are deployed to the Machine via the Machine Manifest. The [FC Firewall](#page-5-4) uses these [FirewallRule](#page-39-0)s to configure the underlying firewall engine. The [FirewallRule](#page-39-0)s are generally static, but the [FC Firewall](#page-5-4) offers a mechanism to dynamically enable/disable [FirewallRule](#page-39-0)s during runtime: The [FC Fire](#page-5-4)[wall](#page-5-4) offers an API to set the [Firewall State](#page-5-5) to allow for dynamic firewall behavior based on the current vehicle state (e.g. driving, parking, in a diagnostic session). More details can be found in Section [7.4.3.](#page-21-1) Furthermore, the [FC Firewall](#page-5-4) supports also the intrusion detection system by raising security events. The architecture of the FC

> Provides firewall configuration

**Figure 7.2: Architecture of the FC Firewall**

• Sec. [7.3](#page-13-1) describes the network packet inspection, i.e. the pattern-matching part

• Sec. [7.4](#page-20-0) describes the filtering aspect if the Firewall, i.e. which actions to carry out in case of a pattern match. This section also contains the use-cases of rate

• Sec. [7.5](#page-22-0) describes the management of Firewall rules, i.e., how to add/re-

13 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

Firewall can hence be represented as

Machine Manifest Filter rule Filter rule Filter rule

This chapter is structured as follows:

of the FirewallRules

• Sec. [7.2](#page-13-0) describes the lifecycle of the FC Firewall

limiting and filtering based on the vehicle state

move/change rules and (de-)activate rules during runtime

• Sec. [7.6](#page-23-0) describes the security events raised by the Firewall

AUTOSAR AP R22-11

FC Firewall

IdsM OEM

Configures firewall engine

Raise SEvs

Firewall Engine

<span id="page-13-0"></span>**7.2 Functional cluster life-cycle**

<span id="page-13-1"></span>**7.3 Network packet inspection**

firewall.

*[00005\)](#page-10-2)*

*[RS\\_Fw\\_00010\)](#page-10-1)*

tion can initialize and deinitialize the [FC Firewall](#page-5-4).

necessary to communicate with applications.c*[\(FO\\_RS\\_Fw\\_00010\)](#page-10-1)*

core::Intitialize or after ara::core::Deinitialize.

[wallRule](#page-39-0)s in the configured order until the first pattern match.

The firewall supports different filtering mechanisms:

against statically defined values

Using ara::core::Intitialize and ara::core::Deinitialize, the applica-

<span id="page-13-3"></span>**[AP\_SWS\_Fw\_00001]**{DRAFT} dWhen ara::core::Intitialize is called, the [FC](#page-5-4) [Firewall](#page-5-4) shall read in the manifest information and prepare the access structures

Access structures may encompass the communication channel between the application process and the stack process (if there is any) or other resource required by the

<span id="page-13-4"></span>**[AP\_SWS\_Fw\_00002]**{DRAFT} dWhen ara::core::Deinitialize is called, the [FC Firewall](#page-5-4) shall close all accquired handles and free all access structures.c*[\(FO\\_-](#page-10-1)*

Applications are expected not to call any API of the [FC Firewall](#page-5-4) before ara::-

The [FC Firewall](#page-5-4) manages a list of firewall rules, which consist of an expected network packet pattern and actions to be carried out in case of a pattern match. The firewall rules are modeled as [FirewallRule](#page-39-0)s in the AUTOSAR methodology. For every network packet that passes the network stack, the firewall compares the network packet with all configured expected patterns and carries out the action associated with the [FirewallRule](#page-39-0) in case of a pattern match. The [FirewallRule](#page-39-0)s are ordered based on the Metamodel configuration and the firewall shall iterate through the [Fire-](#page-39-0)

<span id="page-13-2"></span>**[AP\_SWS\_Fw\_30001]**{DRAFT} dThe firewall shall inspect every network packet and compare it against the ordered list of expected patterns defined in [FirewallRule](#page-39-0)s. In case of a pattern match, the firewall stops with the comparison against the expected patterns and carries out the action associated with the matching rule.c*[\(FO\\_RS\\_Fw\\_-](#page-10-2)*

• **Stateless filtering:** Inspection of field values (e.g. header fields) and comparison

• **Stateful filtering:** Filtering on specific aspects of the stateful nature of the underlying protocol (e.g. allowed state transitions, number of open connections)

14 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

The possible actions in case of a pattern match are described in Sec. [7.4.](#page-20-0)

• **Deep packet inspection:** Inspection of application layer protocols (e.g. SOME/IP, DDS, DoIP). This can also include generic inspection of the network

The firewall performs the inspection on the complete network packet. Hence, the pattern description is comprised of expected patterns for different protocols. This is modeled by individual configuration parts for every OSI Layer ([DataLinkLayerRule](#page-37-1), [NetworkLayerRule](#page-43-0), [TransportLayerRule](#page-47-0) etc.) that are aggregated by [Fire-](#page-39-0)

<span id="page-14-5"></span>**[AP\_SWS\_Fw\_30002]**{DRAFT} dA [FirewallRule](#page-39-0) is considered a match if all aggregated [DataLinkLayerRule](#page-37-1)s, [NetworkLayerRule](#page-43-0)s, [TransportLayerRule](#page-47-0)s, [SomeipProtocolRule](#page-44-0)s, [SomeipSdRule](#page-45-0)s, [DdsRule](#page-37-2)s, [DoIpRule](#page-38-0)s and [Payload-](#page-44-1)[BytePatternRule](#page-44-1)s generate a match for their respective protocol.c*[\(FO\\_RS\\_Fw\\_-](#page-10-2)*

For stateless packet inspection, the firewall inspects the network protocol headers up

<span id="page-14-1"></span>**[AP\_SWS\_Fw\_30003]**{DRAFT} dThe firewall shall compare the expected values defined in [DataLinkLayerRule](#page-37-1) of every FirewallRule against the header fields in the network packet. If all values match, the [DataLinkLayerRule](#page-37-1) is considered a match. Otherwise the [DataLinkLayerRule](#page-37-1) is considered a no-matchc*[\(FO\\_RS\\_Fw\\_00001\)](#page-10-3)*

<span id="page-14-2"></span>**[AP\_SWS\_Fw\_30004]**{DRAFT} dThe firewall shall compare the expected values defined in [NetworkLayerRule](#page-43-0) of every FirewallRule against the header fields in the network packet. If all values match, the [NetworkLayerRule](#page-43-0) is considered a match. Otherwise the [NetworkLayerRule](#page-43-0) is considered a no-matchc*[\(FO\\_RS\\_Fw\\_00001\)](#page-10-3)*

<span id="page-14-3"></span>**[AP\_SWS\_Fw\_30005]**{DRAFT} dThe firewall shall compare the expected values defined in [TransportLayerRule](#page-47-0) of every FirewallRule against the header fields in the network packet. If all values match, the [TransportLayerRule](#page-47-0) is considered a match. Otherwise the [TransportLayerRule](#page-47-0) is considered a no-matchc*[\(FO\\_RS\\_-](#page-10-3)*

The firewall shall only inspect the parameters that were configured within a [Fire](#page-39-0)[wallRule](#page-39-0). Parameters that are available within the Metamodel but are not configured

In some cases, it is useful to not limit the expected pattern to specific values, but to also allow for values to be in a specific range. Ranges can either be defined by subnets (e.g. for MAC and IP addresses) or by defining the minimal and maximal value of the

<span id="page-14-4"></span>**[AP\_SWS\_Fw\_30006]**{DRAFT} dIf a [DataLinkLayerRule](#page-37-1) defines a subnet by means of [DataLinkLayerRule](#page-37-1).[sourceMacAddressMask](#page-37-3) or [DataLinkLayer-](#page-37-1)[Rule](#page-37-1).[destinationMacAddressMask](#page-37-4), all addresses within the network packet that

15 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

packet payload based on offset and expected value

to OSI layer 4 and compares them against expected values.

[wallRule](#page-39-0)s in the AUTOSAR Metamodel.

<span id="page-14-0"></span>**7.3.1 Stateless packet inspection**

*[00005\)](#page-10-2)*

*[Fw\\_00001\)](#page-10-3)*

shall be ignored.

parameter (e.g. for ports).

fall within this subnet are considered a match for this [DataLinkLayerRule](#page-37-1)c*[\(FO\\_-](#page-10-3)*

<span id="page-15-1"></span>**[AP\_SWS\_Fw\_30007]**{DRAFT} dIf an [Ipv4Rule](#page-41-0) defines a subnet by means of [Ipv4Rule](#page-41-0).[sourceNetworkMask](#page-42-0) or [Ipv4Rule](#page-41-0).[destinationNetworkMask](#page-41-1), all addresses within the network packet that fall within this subnet are considered a match

<span id="page-15-2"></span>**[AP\_SWS\_Fw\_30008]**{DRAFT} dIf an [Ipv6Rule](#page-42-1) defines a subnet by means of [Ipv6Rule](#page-42-1).[sourceNetworkMask](#page-43-1) or [Ipv6Rule](#page-42-1).[destinationNetworkMask](#page-42-2), all addresses within the network packet that fall within this subnet are considered a match

<span id="page-15-3"></span>**[AP\_SWS\_Fw\_30009]**{DRAFT} dIf an [Ipv4Rule](#page-41-0) defines a range by means of [Ipv4Rule](#page-41-0).[ttlMin](#page-42-3) and [Ipv4Rule](#page-41-0).[ttlMax](#page-42-4), all values within the network packet that fall within this range (including the minimal and maximal value) are considered a match

<span id="page-15-4"></span>**[AP\_SWS\_Fw\_30010]**{DRAFT} dIf a [TransportLayerRule](#page-47-0) defines a range by means of [TransportLayerRule](#page-47-0).[minSourcePortNumber](#page-47-1) and [TransportLayer-](#page-47-0)[Rule](#page-47-0).[maxSourcePortNumber](#page-47-2) or by means of [TransportLayerRule](#page-47-0).[minDesti](#page-47-3)[nationPortNumber](#page-47-3) and [TransportLayerRule](#page-47-0).[maxDestinationPortNumber](#page-47-4), all values within the network packet that fall within this range (including the minimal and maximal value) are considered a match for this [TransportLayerRule](#page-47-0)c*[\(FO\\_-](#page-10-3)*

The firewall shall also be able to verify if the checksum of the respective protocol is

<span id="page-15-5"></span>**[AP\_SWS\_Fw\_30011]**{DRAFT} dIf [Ipv4Rule](#page-41-0).[checksumVerification](#page-41-2), [Icm](#page-41-3)[pRule](#page-41-3).[checksumVerification](#page-41-4) or [TransportLayerRule](#page-47-0).[checksumVerifica](#page-47-5)[tion](#page-47-5) is set to true, the firewall shall check if the checksum field for the respective protocol is available in the network packet. If the checksum is available, the respective [Ipv4Rule](#page-41-0), [IcmpRule](#page-41-3) or [TransportLayerRule](#page-47-0) is considered a match.c*[\(FO\\_RS\\_-](#page-10-3)*

For stateless packet inspection, the [FC Firewall](#page-5-4) natively supports the modeled protocols Ethernet, IPv4, IPv6, ICMP, TCP and UDP. Additional protocols can be added

**EtherType inspection:** Many protocols can already be identified on data link layer by means of the EtherType (as defined in IEEE 802.3 [\[7\]](#page-6-8)). These protocols can therefore be blocked by the [FC Firewall](#page-5-4) by configuring [DataLinkLayerRule](#page-37-1).[ether-](#page-37-5)[Type](#page-37-5) within a [FirewallRule](#page-39-0). Examples for protocols that can be identified based on

16 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

*[RS\\_Fw\\_00001\)](#page-10-3)*

*[RS\\_Fw\\_00001\)](#page-10-3)*

valid.

*[Fw\\_00001\)](#page-10-3)*

by two mechanisms:

for this [Ipv4Rule](#page-41-0)c*[\(FO\\_RS\\_Fw\\_00001\)](#page-10-3)*

for this [Ipv6Rule](#page-42-1)c*[\(FO\\_RS\\_Fw\\_00001\)](#page-10-3)*

for this [Ipv4Rule](#page-41-0)c*[\(FO\\_RS\\_Fw\\_00001\)](#page-10-3)*

<span id="page-15-0"></span>**7.3.1.1 Inspection of not modeled protocols**

EtherTypes can be found in Table [7.1.](#page-16-5)

<span id="page-16-5"></span>*EtherType Protocol*

0x88E5 MACsec

<span id="page-16-0"></span>**7.3.2 Stateful packet inspection**

*[\(FO\\_RS\\_Fw\\_00002\)](#page-10-4)*

*[\(FO\\_RS\\_Fw\\_00002\)](#page-10-4)*

<span id="page-16-1"></span>**7.3.3 Deep packet inspection**

inspection of the following protocols:

0x0806 Address Resolution protocol over IPv4 (ARP)

Elimination for Reliability)

connections and perform checks against the TCP statemachine.

0x88F7 Precision Time Protocol (PTP) over IEEE 802.3 Ethernet

0xF1C1 Redundancy Tag (as defined in IEEE 802.1CB Frame Replication and

**Table 7.1: EtherType examples**

**Generic inspection based on byte pattern:** The [FC Firewall](#page-5-4) supports generic inspection of network packets based on expected byte-values at given offsets. This feature is specified in Sec. [7.3.3.4](#page-19-1) and allows for detailed inspection of protocols that

In stateful packet inspection, the [FC Firewall](#page-5-4) takes into account the stateful nature of TCP and performs additional checks to identify timeouts, limit the number of open

<span id="page-16-2"></span>**[AP\_SWS\_Fw\_30012]**{DRAFT} dIf the parameter [TcpRule](#page-47-6).[timeoutCheck](#page-47-7) is set, the firewall shall store the time of the latest network packet for the respective communication peer. If the time between the latest and current network packet is smaller than the value of [TcpRule](#page-47-6).[timeoutCheck](#page-47-7), the [TcpRule](#page-47-6) is considered a match.c

<span id="page-16-3"></span>**[AP\_SWS\_Fw\_30013]**{DRAFT} dIf the parameter [TcpRule](#page-47-6).[numberOfParal](#page-47-8)[lelTcpSessions](#page-47-8) is set, the firewall shall keep track of the number of open TCP connections. If a network packet wants to open a new TCP session and the number of open TCP sessions including the newly opened TCP session is smaller than [TcpRule](#page-47-6).[numberOfParallelTcpSessions](#page-47-8), the [TcpRule](#page-47-6) is considered a match.c

<span id="page-16-4"></span>**[AP\_SWS\_Fw\_30014]**{DRAFT} dIf the parameter [TcpRule](#page-47-6).[stateManagement-](#page-47-9)[BasedOnTcpFlags](#page-47-9) is set to true, the firewall shall check whether the network packet wants to perform an allowed TCP state transition according to RFC 793. If this state

The firewall supports also inspection of application layer protocols to perform deep packet inspection of network packets. To this end, the firewall supports deep packet

17 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

transistion is allowed, the [TcpRule](#page-47-6) is considered a match.c*[\(FO\\_RS\\_Fw\\_00002\)](#page-10-4)*

are not modeled within the [FC Firewall](#page-5-4) as well as inspection of payload data.

0x22EA Stream Reservation Protocol (SRP) 0x22F0 Audio Video Transport Protocol (AVTP)

• [SOME/IP](#page-5-6) (including SOME/IP-SD)

• Generic deep packet inspection

network packet a valid [FirewallRule](#page-39-0) exists.

[Rule](#page-44-0) is considered a no-matchc*[\(FO\\_RS\\_Fw\\_00003\)](#page-10-5)*

gregated.c*[\(FO\\_RS\\_Fw\\_00003\)](#page-10-5)*

For [SOME/IP](#page-5-6) [\[8\]](#page-6-9) the inspection focuses on the [SOME/IP](#page-5-6) header fields. The header fields also include service-specific information like Service ID, Method ID etc., so the deep packet inspection of [SOME/IP](#page-5-6) packets can be used to perform access control to

It is possible that multiple [SOME/IP](#page-5-6) messages are transported within one TCP frame. Within the [FC Firewall](#page-5-4) metamodel, every [FirewallRule](#page-39-0) can aggregate at most one [SOME/IP](#page-5-6) message. If a network packet contains more than one [SOME/IP](#page-5-6) message, the [FC Firewall](#page-5-4) has thus to check that for every [SOME/IP](#page-5-6) message within the

<span id="page-17-1"></span>**[AP\_SWS\_Fw\_30015]**{DRAFT} dIf the network packet to be inspected contains one or multiple [SOME/IP](#page-5-6) messages, the [FC Firewall](#page-5-4) shall find the subset of [Fire](#page-39-0)[wallRule](#page-39-0)s, where the respective [DataLinkLayerRule](#page-37-1), [NetworkLayerRule](#page-43-0) and [TransportLayerRule](#page-47-0) have provided a match and a [SomeipProtocolRule](#page-44-0) is ag-

<span id="page-17-2"></span>**[AP\_SWS\_Fw\_30016]**{DRAFT} dFor this subset, the [FC Firewall](#page-5-4) shall compare their expected values against the [SOME/IP](#page-5-6) header fields of the [SOME/IP](#page-5-6) messages in the network packet. If all values match and if for all [FirewallRule](#page-39-0)s the [Fire](#page-40-0)[wallRuleProps](#page-40-0).[action](#page-40-1) from the referenced [FirewallRuleProps](#page-40-0) is the same, the respective [FirewallRule](#page-39-0)s are considered to be matches.c*[\(FO\\_RS\\_Fw\\_00003\)](#page-10-5)*

Additionally, the [FC Firewall](#page-5-4) supports length verification, i.e. to check whether the TCP payload length matches the combined length of all included [SOME/IP](#page-5-6) messages

<span id="page-17-3"></span>**[AP\_SWS\_Fw\_30017]**{DRAFT} dIf the parameter [SomeipProtocolRule](#page-44-0).[length-](#page-45-1)[Verification](#page-45-1) is set to true, the firewall shall compare the TCP payload size with the cumulative length of all included [SOME/IP](#page-5-6) messages. If both values match, the [SomeipProtocolRule](#page-44-0) is considered a match. Otherwise the [SomeipProtocol-](#page-44-0)

The [FC Firewall](#page-5-4) also supports also inspection of the [SOME/IP](#page-5-6) service discovery protocol [\[9\]](#page-6-10). Similar to regular [SOME/IP](#page-5-6) inspection, it is also possible to group multiple SOME/IP-SD messages within one network packet. Hence, the [FC Firewall](#page-5-4) implements a similar logic to inspect network packets with multiple SOME/IP-SD messages.

18 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

• [DDS](#page-5-7)

• [DoIP](#page-5-8)

<span id="page-17-0"></span>**7.3.3.1 SOME/IP**

individual services.

<span id="page-18-1"></span>**[AP\_SWS\_Fw\_30018]**{DRAFT} dIf the network packet to be inspected contains one or multiple SOME/IP-SD messages, the [FC Firewall](#page-5-4) shall find the subset of [Fire](#page-39-0)[wallRule](#page-39-0)s, where the respective [DataLinkLayerRule](#page-37-1), [NetworkLayerRule](#page-43-0) and [TransportLayerRule](#page-47-0) have provided a match and a [SomeipSdRule](#page-45-0) is aggregated.c

<span id="page-18-2"></span>**[AP\_SWS\_Fw\_30019]**{DRAFT} dFor this subset, the [FC Firewall](#page-5-4) shall compare their expected values against the SOME/IP-SD header fields of the SOME/IP-SD messages in the network packet. If all values match and if for all [FirewallRule](#page-39-0)s the [FirewallRuleProps](#page-40-0).[action](#page-40-1) from the referenced [FirewallRuleProps](#page-40-0) is the same, the respective [FirewallRule](#page-39-0)s are considered to be matches.c*[\(FO\\_RS\\_Fw\\_-](#page-10-5)*

<span id="page-18-3"></span>**[AP\_SWS\_Fw\_30020]**{DRAFT} dIf a [SomeipSdRule](#page-45-0) is aggregated in a [Fire](#page-39-0)[wallRule](#page-39-0), the firewall shall compare the [SOME/IP](#page-5-6) header fields of all SOME/IP-SD messages within the netwock packet against the default values defined in PRS\_SOMEIPServiceDiscoveryProtocol [\[9\]](#page-6-10). If all values match, the [SomeipSdRule](#page-45-0) is considered a match. Otherwise the [SomeipSdRule](#page-45-0) is considered a no-matchc*[\(FO\\_-](#page-10-5)*

Similar to the stateless network packet inspection on lower layers, it is also possible to define ranges of allowed values by using minimal and maximal values. In case such a range is defined, all values from the network packet that fall within this range are a

<span id="page-18-4"></span>**[AP\_SWS\_Fw\_30021]**{DRAFT} dIf a [SomeipSdRule](#page-45-0) defines a range by means of [SomeipSdRule](#page-45-0).[minMinorVersion](#page-46-0) and [SomeipSdRule](#page-45-0).[maxMinorVersion](#page-46-1) or by means of [SomeipSdRule](#page-45-0).[minMajorVersion](#page-46-2) and [SomeipSdRule](#page-45-0).[maxMajorVer](#page-45-2)[sion](#page-45-2), all values within the network packet that fall within this range (including the minimal and maximal value) are considered a match for this [SomeipSdRule](#page-45-0)c*[\(FO\\_-](#page-10-5)*

Deep packet inspection of DDS messages is based on the DDS Interoperability Wire Protocol ([DDSI-RTPS](#page-5-9) [\[10\]](#page-6-11)), which specifies the representation of DDS messages within network packets: [DDSI-RTPS](#page-5-9) defines a packet format that consists of a RTPS header and multiple RTPS submessages that can be accumulated within one RTPS message. Additionally, DDS allows also for multiple RTPS messages within one TCP or UDP packet. In analogy to [SOME/IP](#page-5-6), the [FC Firewall](#page-5-4) allows only the configuration of a single RTPS header and submessage within a [FirewallRule](#page-39-0) and the [FC Firewall](#page-5-4) has hence to compare the network packet against all configured RTPS

<span id="page-18-5"></span>**[AP\_SWS\_Fw\_30022]**{DRAFT} dIf the network packet to be inspected contains one or multiple DDSI-RTPS messages, the [FC Firewall](#page-5-4) shall find the subset of [Fire](#page-39-0)[wallRule](#page-39-0)s, where the respective [DataLinkLayerRule](#page-37-1), [NetworkLayerRule](#page-43-0) and

19 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

*[\(FO\\_RS\\_Fw\\_00003\)](#page-10-5)*

*[00003\)](#page-10-5)*

match

*[RS\\_Fw\\_00003\)](#page-10-5)*

*[RS\\_Fw\\_00003\)](#page-10-5)*

<span id="page-18-0"></span>**7.3.3.2 DDS**

rules.

[TransportLayerRule](#page-47-0) have provided a match and a [DdsRule](#page-37-2) is aggregated.c*[\(FO\\_-](#page-10-5)*

<span id="page-19-2"></span>**[AP\_SWS\_Fw\_30023]**{DRAFT} dFor this subset, the [FC Firewall](#page-5-4) shall compare their expected values against the fields of the DDS-RTPS messages and submessages in the network packet. If all values match and if for all [FirewallRule](#page-39-0)s the [Fire](#page-40-0)[wallRuleProps](#page-40-0).[action](#page-40-1) from the referenced [FirewallRuleProps](#page-40-0) is the same, the respective [FirewallRule](#page-39-0)s are considered to be matches.c*[\(FO\\_RS\\_Fw\\_00003\)](#page-10-5)*

The [FC Firewall](#page-5-4) supports deep packet inspection of [DoIP](#page-5-8) messages [\[11\]](#page-6-12), where the firewall inspects the [DoIP](#page-5-8) header as well as parts of the payload (DoIP source/destination address, UDS services). The [FC Firewall](#page-5-4) does not, however, perform deep packet inspection of the UDS protocol, i.e., inspection on the level of individual DIDs, RIDs etc. Nevertheless, these kind of checks are still possible to implement by means

<span id="page-19-3"></span>**[AP\_SWS\_Fw\_30024]**{DRAFT} dThe firewall shall compare the expected values defined in [DoIpRule](#page-38-0) of every [FirewallRule](#page-39-0) against the [DoIP](#page-5-8) header fields in the network packet. If all values match, the [DoIpRule](#page-38-0) is considered a match. Otherwise

Similar to the stateless network packet inspection on lower layers, it is also possible to define ranges of allowed values by using minimal and maximal values. In case such a range is defined, all values from the network packet that fall within this range are a

<span id="page-19-4"></span>**[AP\_SWS\_Fw\_30025]**{DRAFT} dIf a [DoIpRule](#page-38-0) defines a range by means of [DoIpRule](#page-38-0).[sourceMinAddress](#page-39-1) and [DoIpRule](#page-38-0).[sourceMaxAddress](#page-39-2) or by means of [DoIpRule](#page-38-0).[destinationMinAddress](#page-39-3) and [DoIpRule](#page-38-0).[destinationMinAd](#page-39-3)[dress](#page-39-3), all values within the network packet that fall within this range (including the minimal and maximal value) are considered a match for this [DoIpRule](#page-38-0)c*[\(FO\\_RS\\_-](#page-10-5)*

The [FC Firewall](#page-5-4) allows for generic inspection of the network packets (e.g. to perform payload inspection or to inspect protocols that are not natively supported by the firewall). To this end, every [FirewallRule](#page-39-0) can aggregate multiple [Payload-](#page-44-1)[BytePatternRule](#page-44-1)s, which specify the expected byte values at a specific offset within

20 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

of the generic inspection feature described in Sec. [7.3.3.4.](#page-19-1)

the [DoIpRule](#page-38-0) is considered a no-matchc*[\(FO\\_RS\\_Fw\\_00003\)](#page-10-5)*

*[RS\\_Fw\\_00003\)](#page-10-5)*

<span id="page-19-0"></span>**7.3.3.3 DoIP**

match

*[Fw\\_00003\)](#page-10-5)*

<span id="page-19-1"></span>**7.3.3.4 Generic inspection**

the network packet.

<span id="page-20-2"></span>**[AP\_SWS\_Fw\_30026]**{DRAFT} dThe firewall shall compare the expected values defined in the [PayloadBytePatternRule](#page-44-1)s of every [FirewallRule](#page-39-0) against the values at the specified offsets in the network packet. If all values match, the [Payload-](#page-44-1)

After describing the rule-based network packet inspection process based on patternmatching in chapter [7.3,](#page-13-1) this chapter specifies the associated filtering mechanisms supported by the [FC Firewall](#page-5-4). Section [7.4.1](#page-20-1) describes the pattern-matching-based filtering approach using [Allowlist](#page-5-10)s and [Blocklist](#page-5-11)s, section [7.4.2](#page-21-0) specifies the rate limiting feature of the [FC Firewall](#page-5-4) and section [7.4.3](#page-21-1) outlines the state-dependent

Firewalls can generally be categorized into two groups: [Allowlist](#page-5-10) and [Blocklist](#page-5-11) firewalls. In an [Allowlist](#page-5-10) firewall, all network traffic that is allowed to pass the firewall is specified (i.e. patterns are defined), all network packets without a matching pattern are blocked. [Blocklist](#page-5-11) firewalls implement the inverse approach: Only explicitly defined network packets are blocked, whereas traffic without a matching pattern is

The action to be carried out in the case of a match of a [FirewallRule](#page-39-0) is defined by the parameter [FirewallRuleProps](#page-40-0).[action](#page-40-1) in the referenced [Firewall-](#page-40-0)

<span id="page-20-3"></span>**[AP\_SWS\_Fw\_40001]**{DRAFT} dIf a [FirewallRule](#page-39-0) is a match and [Firewall-](#page-40-0)[RuleProps](#page-40-0).[action](#page-40-1) in the referenced [FirewallRuleProps](#page-40-0) is set to allow, the firewall shall allow the network packet to continue its flow within the network stackc*[\(FO\\_-](#page-10-6)*

<span id="page-20-4"></span>**[AP\_SWS\_Fw\_40002]**{DRAFT} dIf a [FirewallRule](#page-39-0) is a match and [Firewall-](#page-40-0)[RuleProps](#page-40-0).[action](#page-40-1) in the referenced [FirewallRuleProps](#page-40-0) is set to block, the fire-

In addition, it has to be defined how the Firewall shall behave in the case that no

<span id="page-20-5"></span>**[AP\_SWS\_Fw\_40003]**{DRAFT} dIf no [FirewallRule](#page-39-0) matches the network packet, the firewall shall drop the network packet if [StateDependentFirewall](#page-46-3).[default-](#page-46-4)

The [FC Firewall](#page-5-4) allows also for mixed Allow-/Blocklist Firewalls: it is possible to define [FirewallRule](#page-39-0)s that block a network packet upon a pattern match together with [FirewallRule](#page-39-0)s that allow a network packet to pass upon a pattern match. This

21 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

[Action](#page-46-4) is set to block and let it pass if it is set to allow.c*[\(FO\\_RS\\_Fw\\_00004\)](#page-10-6)*

[BytePatternRule](#page-44-1)s are considered matches.c*[\(FO\\_RS\\_Fw\\_00003\)](#page-10-5)*

filtering mechanism based on configurable [Firewall State](#page-5-5)s.

wall shall drop the network packetc*[\(FO\\_RS\\_Fw\\_00004\)](#page-10-6)*

[FirewallRule](#page-39-0) generated a match:

<span id="page-20-0"></span>**7.4 Network packet filtering**

<span id="page-20-1"></span>**7.4.1 Allowlists and Blocklists**

allowed to pass the firewall.

[RuleProps](#page-40-0).

*[RS\\_Fw\\_00004\)](#page-10-6)*

seems redundant at first, since network packets that provide no match are caught by the Firewalls default behavior, but there is one specific reason for this design: The explicit definition of network packet patterns allows for the usage of the pattern matching algorithm, which in turn allows for a dedicated mapping of IDS security events for these

The firewall supports rate limiting based on the pattern matching algorithm to identify off-frequency cyclic messages, that can be caused by, e.g., a man-in-the-middle attack or a faulty ECU. To realize this, the [FC Firewall](#page-5-4) implements the leaky bucket

<span id="page-21-2"></span>**[AP\_SWS\_Fw\_40004]**{DRAFT} dIf the parameters [FirewallRule](#page-39-0).[bucketSize](#page-39-4) and [FirewallRule](#page-39-0).[refillAmount](#page-40-2) are configured for a [FirewallRule](#page-39-0), the [FC Fire](#page-5-4)[wall](#page-5-4) shall keep track of the number of pattern matches by means of a leaky bucket algorithm, where [FirewallRule](#page-39-0).[refillAmount](#page-40-2) defines the decrement rate of the leaky bucket algorithm and the counter is increased by one for every pattern matchc

<span id="page-21-3"></span>**[AP\_SWS\_Fw\_40005]**{DRAFT} dIn the case of a pattern match and if the leaky bucket counter is bigger than [FirewallRule](#page-39-0).[bucketSize](#page-39-4), the firewall shall drop the net-

The in-vehicle traffic can strongly depend on the vehicle's situation (e.g. driving, parking, in a diagnostic session etc.), which also renders the expected network packets to be different depending on the current vehicle state. The [FC Firewall](#page-5-4) supports this use-case by being state-dependent: [FirewallRule](#page-39-0)s can be associated with specific [Firewall State](#page-5-5)s, that are pre-configured on a project-specific basis by the integrator and that can be managed by a user application. Within the AUTOSAR Meta Model, this feature is realized by [StateDependentFirewall](#page-46-3)s that aggregate a set of [FirewallRule](#page-39-0)s. Only one of the [StateDependentFirewall](#page-46-3)s can be active, which means that only the [FirewallRule](#page-39-0)s associated with that [StateDependent-](#page-46-3)

<span id="page-21-4"></span>**[AP\_SWS\_Fw\_40006]**{DRAFT} dThe [FC Firewall](#page-5-4) shall ensure that only one [Stat-](#page-46-3)

<span id="page-21-5"></span>**[AP\_SWS\_Fw\_40007]**{DRAFT} dOnly the [FirewallRule](#page-39-0)s referenced by the currently active [StateDependentFirewall](#page-46-3) shall be taken into account for the network packet inspection. [FirewallRule](#page-39-0)s that are not referenced by the currently active

22 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

[eDependentFirewall](#page-46-3) is activec*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

[StateDependentFirewall](#page-46-3) shall be ignoredc*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

algorithm, which is also supported on HW side by some products.

network packets. See Sec. [7.6](#page-23-0) for more details.

<span id="page-21-0"></span>**7.4.2 Rate limiting**

*[\(FO\\_RS\\_Fw\\_00006\)](#page-10-7)*

[Firewall](#page-46-3) are active

work packet.c*[\(FO\\_RS\\_Fw\\_00006\)](#page-10-7)*

<span id="page-21-1"></span>**7.4.3 State dependent filtering**

<span id="page-22-1"></span>**[AP\_SWS\_Fw\_40008]**{DRAFT} dFor no-match cases, the [StateDependentFire](#page-46-3)[wall](#page-46-3).[defaultAction](#page-46-4) defined in the currently active [StateDependentFirewall](#page-46-3)

The [FC Firewall](#page-5-4) provides the [ara::fw::FirewallStateSwitchInterface](#page-33-4)

<span id="page-22-2"></span>**[AP\_SWS\_Fw\_40009]**{DRAFT} dIf a [ModeDeclaration](#page-43-2) is reported to the [FC Fire](#page-5-4)[wall](#page-5-4) by means of [ara::fw::FirewallStateSwitchInterface::Switch-](#page-35-3)[FirewallState](#page-35-3), the referenced [StateDependentFirewall](#page-46-3) shall be considered

<span id="page-22-3"></span>**[AP\_SWS\_Fw\_40010]**{DRAFT} dIf a [ModeDeclaration](#page-43-2) is reported to the [FC Fire](#page-5-4)[wall](#page-5-4) by means of [ara::fw::FirewallStateSwitchInterface::Switch-](#page-35-3)[FirewallState](#page-35-3) and the referenced [StateDependentFirewall](#page-46-3) is empty (i.e. not configured or no [FirewallRuleProps](#page-40-0) aggregated), the [FC Firewall](#page-5-4) shall keep the currently active [StateDependentFirewall](#page-46-3) and return kInvalidStateDe-

<span id="page-22-4"></span>**[AP\_SWS\_Fw\_40011]**{DRAFT} dIf no [ModeDeclaration](#page-43-2) has been reported to the [FC Firewall](#page-5-4), the [FC Firewall](#page-5-4) shall consider the [StateDependentFirewall](#page-46-3) as active where the referenced [ModeDeclaration](#page-43-2) is referenced as [initialMode](#page-43-3)

<span id="page-22-5"></span>**[AP\_SWS\_Fw\_40012]**{DRAFT} dIf the [ara::fw::FirewallStateSwitchInter](#page-35-3)[face::SwitchFirewallState](#page-35-3) API is called and the [FC Firewall](#page-5-4) has lost the connection to the daemon that runs the firewall engine, the [FC Firewall](#page-5-4) shall return

After their initial deployment, the [FirewallRule](#page-39-0)s need to be managed to address certain changes within the lifetime of the vehicle, e.g. newly deployed applications that should be added to the [Allowlist](#page-5-10) or changes in the threat landscape that would require specific network packets to be blocked. While the first example can be thoroughly planned and rolled out over a longer time, the latter one might be more pressing, e.g. if an attacker is currently attacking the vehicle, a newly added block rule could help mitigating the attack. The [FC Firewall](#page-5-4) supports two ways of managing [Firewall-](#page-39-0)[Rule](#page-39-0)s: By performing an OTA update or by (de-)activating [FirewallRule](#page-39-0)s during

The [FC Firewall](#page-5-4) configuration including the [FirewallRule](#page-39-0)s are deployed to the AUTOSAR Adaptive Platform by means of the respective manifests. Hence, in order to add new rules, change existing ones or remove them completely, the firewall configuration can be updated by means of an OTA update using [UCM](#page-5-12). This is the preferred way of adding new rules that account for newly deployed applications, for instance, that

23 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

API to switch the currently active [StateDependentFirewall](#page-46-3).

shall be usedc*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

as active.c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

pendentFirewall.c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

by the [ModeDeclarationGroup](#page-43-4).c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

kServiceNotAvailable.c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

<span id="page-22-0"></span>**7.5 Firewall Rule Management**

runtime (not supported in this release).

require a new allow rule. Since these applications are also installed using [UCM](#page-5-12), it is recommended to add the changed firewall configuration to the vehicle update campaign.

As an alternative way, the [FC Firewall](#page-5-4) also offers an interface that allows to dynamically activate or deactivate [FirewallRule](#page-39-0)s during runtime. This interface can be used by an Intrusion Prevention System to manage the available [FirewallRule](#page-39-0)s, e.g. to block malicious communication by activating a block rule or deactivating an allow rule. The interface can only be used to manage already configured firewall rules,

For this release, only the management mechanism via [UCM](#page-5-12) is supported. The management mechanisms for (de-)activating individual rules during runtime is not supported

Firewalls are a crucial part of Intrusion Detection Systems ([IDS](#page-5-13)), as they are monitoring the complete network traffic and are thus able to identify attacks within the in-vehicle network. AUTOSAR specifies the vehicle part of an [IDS](#page-5-13) within the [IdsM](#page-5-14) (IDS Manager), which aggregates and qualifies security events raised by IDS sensors and forwards them to the configured sink, either the persistent memory or the vehicle-central

The [FC Firewall](#page-5-4) supports the [IDS](#page-5-13) by acting as an IDS sensor and raising security events ([SEv](#page-5-16)s) to the [IdsM](#page-5-14). To this end, the [FC Firewall](#page-5-4) specifies a set of [SEv](#page-5-16)s (see

The [IdsM](#page-5-14) specifies [SEv](#page-5-16)s to consist of a unique SEv ID and associated context data, that provides more details about the nature of the incident. The [IdsM](#page-5-14) qualifies these [SEv](#page-5-16)s by running them through a filter chain. During this process, the [IdsM](#page-5-14) can also aggregate multiple [SEv](#page-5-16)s with the same SEv IDs, where only the context data of one SEv is kept. This behavior can cause information loss and needs to be reflected when designing the [SEv](#page-5-16)s raised by the [FC Firewall](#page-5-4) - the [SEv](#page-5-16)s need to be fine-grained enough to limit information loss as much as possible while still being precise and clear in their specification. To this end, the [FC Firewall](#page-5-4) specifies a set of [SEv](#page-5-16)s that is

24 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

Sec. [7.6.1\)](#page-23-1) as well as conditions on when to raise them (see Sec. [7.6.2\)](#page-28-0).

focusing on the individual protocols that are inspected by the firewall:

new rules can only be deployed using the OTA mechanism described above.

for this release.

<span id="page-23-0"></span>**7.6 Security Events**

IDS instance ([IdsR](#page-5-15) in the AUTOSAR IDS concept).

<span id="page-23-1"></span>**7.6.1 SEvs raised by the firewall**

Name FIREWALL\_SEV\_PACKET\_BLOCKED\_DATALINKLAYER\_MISMATCH Description A network packet was blocked due to a rule mismatch on data link layer

**Table 7.2: Data link layer SEV**

• Complete Ethernet header

Name FIREWALL\_SEV\_PACKET\_BLOCKED\_IPV4\_MISMATCH

• Complete IPv4 header

Name FIREWALL\_SEV\_PACKET\_BLOCKED\_IPV6\_MISMATCH

• Complete IPv6 header

Name FIREWALL\_SEV\_PACKET\_BLOCKED\_ICMP\_MISMATCH

Description A network packet was blocked due to a rule mismatch on IPv6 layer

**Table 7.4: IPv6 SEV**

Description A network packet was blocked due to a rule mismatch within the ICMP

5

25 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

Description A network packet was blocked due to a rule mismatch on IPv4 layer

**Table 7.3: IPv4 SEV**

<span id="page-24-0"></span>**[AP\_SWS\_Fw\_60001]**{DRAFT} d

*SEV component Description*

<span id="page-24-1"></span>**[AP\_SWS\_Fw\_60020]**{DRAFT} d

*SEV component Description*

<span id="page-24-2"></span>**[AP\_SWS\_Fw\_60021]**{DRAFT} d

*SEV component Description*

<span id="page-24-3"></span>**[AP\_SWS\_Fw\_60022]**{DRAFT} d

*SEV component Description*

Context Data • [FirewallRule](#page-39-0) Shortname

Context Data • [FirewallRule](#page-39-0) Shortname

Context Data • [FirewallRule](#page-39-0) Shortname

protocol

SEV ID 77

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

SEV ID 51

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

SEV ID 52

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

4

**Table 7.5: ICMP SEV**

Name FIREWALL\_SEV\_PACKET\_BLOCKED\_TCP\_MISMATCH

• Complete TCP header

Name FIREWALL\_SEV\_PACKET\_BLOCKED\_UDP\_MISMATCH

• Complete UDP header

Description A network packet was blocked due to a rule mismatch on UDP layer

**Table 7.7: UDP SEV**

Name FIREWALL\_SEV\_PACKET\_BLOCKED\_SOMEIP\_MISMATCH

• Complete SOME/IP header

Description A network packet was blocked due to a rule mismatch in the SOME/IP

**Table 7.8: SOME/IP SEV**

26 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

Description A network packet was blocked due to a rule mismatch on TCP layer

**Table 7.6: TCP SEV**

• Complete ICMP header (type, code, checksum)

SEV ID 53

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

SEV ID 54

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

SEV ID 55

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

SEV ID 56

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-25-0"></span>**[AP\_SWS\_Fw\_60023]**{DRAFT} d

*SEV component Description*

<span id="page-25-1"></span>**[AP\_SWS\_Fw\_60024]**{DRAFT} d

*SEV component Description*

<span id="page-25-2"></span>**[AP\_SWS\_Fw\_60025]**{DRAFT} d

*SEV component Description*

Context Data • [FirewallRule](#page-39-0) Shortname

Context Data • [FirewallRule](#page-39-0) Shortname

Context Data • [FirewallRule](#page-39-0) Shortname

protocol

Context Data • [FirewallRule](#page-39-0) Shortname

<span id="page-26-0"></span>**[AP\_SWS\_Fw\_60026]**{DRAFT} d

*SEV component Description*

SEV ID 57

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

SEV ID 58

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

SEV ID 59

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-26-2"></span>**[AP\_SWS\_Fw\_60028]**{DRAFT} d

*SEV component Description*

<span id="page-26-1"></span>**[AP\_SWS\_Fw\_60027]**{DRAFT} d

*SEV component Description*

SD protocol

Context Data • [FirewallRule](#page-39-0) Shortname

DDS-RTPS protocol

Context Data • [FirewallRule](#page-39-0) Shortname

protocol

Context Data • [FirewallRule](#page-39-0) Shortname

Name FIREWALL\_SEV\_PACKET\_BLOCKED\_SOMEIPSD\_MISMATCH Description A network packet was blocked due to a rule mismatch in the SOME/IP

• Complete SOME/IP SD header

Name FIREWALL\_SEV\_PACKET\_BLOCKED\_DDS\_MISMATCH Description A network packet was blocked due to a rule mismatch in the

• Complete DDS-RTPS Header

Name FIREWALL\_SEV\_PACKET\_BLOCKED\_DOIP\_MISMATCH

• Complete DoIP header

Description A network packet was blocked due to a rule mismatch in the DoIP

**Table 7.11: DoIP SEV**

27 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

**Table 7.10: DDS SEV**

**Table 7.9: SOME/IP SD SEV**

<span id="page-27-1"></span>**[AP\_SWS\_Fw\_60029]**{DRAFT} d

*SEV component Description*

stateful properties of TCP connections:

<span id="page-27-0"></span>**[AP\_SWS\_Fw\_60002]**{DRAFT} d

*SEV component Description*

SEV ID 60

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

SEV ID 61

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

SEV ID 62

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-27-2"></span>**[AP\_SWS\_Fw\_60030]**{DRAFT} d

*SEV component Description*

inspection level

Context Data • [FirewallRule](#page-39-0) Shortname

Context Data • [FirewallRule](#page-39-0) Shortname

Context Data • [FirewallRule](#page-39-0) Shortname

Name FIREWALL\_SEV\_PACKET\_BLOCKED\_GENERIC\_MISMATCH Description A network packet was blocked due to a rule mismatch on generic

**Table 7.12: Generic SEV**

Additionally, the [FC Firewall](#page-5-4) also specifies a set of [SEv](#page-5-16)s that are focusing on the

Name FIREWALL\_SEV\_PACKET\_BLOCKED\_TCP\_MAXCONNECTIONS Description A network packet was blocked due to the maximal number of open

**Table 7.13: TCP Max Connections SEV**

**Table 7.14: TCP Timeout SEV**

28 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

TCP connections was reached

• Complete TCP Header

Name FIREWALL\_SEV\_PACKET\_BLOCKED\_TCP\_TIMEOUT

Description A network packet was blocked due to TCP timeout

• Complete TCP header

<span id="page-28-3"></span>**[AP\_SWS\_Fw\_60031]**{DRAFT} d

*SEV component Description*

<span id="page-28-1"></span>**[AP\_SWS\_Fw\_60003]**{DRAFT} d

*SEV component Description*

Context Data • FirewallRule Shortname

Context Data • [FirewallRule](#page-39-0) Shortname

SEV ID 63

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

SEV ID 64

c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-28-0"></span>**7.6.2 Raising SEvs**

as follows:

limiting feature:

Name FIREWALL\_SEV\_PACKET\_BLOCKED\_TCP\_STATETRANSITION Description A network packet was blocked due to an invalid TCP state transition

**Table 7.15: TCP state machine SEV**

Finally, a separate [SEv](#page-5-16) is defined for network packets that are dropped due to the rate

Name FIREWALL\_SEV\_PACKET\_BLOCKED\_RATELIMIT

• Source MAC address

configured to block unspecified network packets as default action.

Description A network packet was blocked due to the rate limit was reached

**Table 7.16: Rate limit SEV**

With regards to the general pattern matching process, the [FC Firewall](#page-5-4) can raise [SEv](#page-5-16)s in two cases: Either the network packet does not match any [FirewallRule](#page-39-0) and the default action is performed or the network packet matches a defined [Firewall-](#page-39-0)[Rule](#page-39-0) and the respective action is performed. In this release, [SEv](#page-5-16)s are only raised in the first case, i.e. if no [FirewallRule](#page-39-0) matches. The second case will be added in a later release. In the no-match case, [SEv](#page-5-16)s make only sense when the firewall is

In this case, the [FC Firewall](#page-5-4) has to identify on which network protocol the violation occured to raise the corresponding [SEv](#page-5-16). To this end, the [FC Firewall](#page-5-4) has to identify the rule that fits the no-matched network packet best by calculating the least distance

<span id="page-28-2"></span>**[AP\_SWS\_Fw\_60004]**{DRAFT} dIf a network packet is blocked by the default action, the [FC Firewall](#page-5-4) shall identify the network protocol that was not matching the [Fire](#page-39-0)[wallRule](#page-39-0)s. To this end, the [FC Firewall](#page-5-4) shall iterate over all [FirewallRule](#page-39-0)s and identify the rules for which the most succeeding protocols starting from the lowest ISO [OSI Layer](#page-5-17) and going the ISO [OSI Layer](#page-5-17) upwards are matching the network packet.

29 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

**SOME/IP** *Service ID*

The protocol on the next OSI OSI layer is the network protocol that is considered not

**TCP** *Port*

Network Packet 1.2.3.4 1000 0xABCD FW Rule #1 1.2.3.4 1000 0x1234 FW Rule #2 1.2.3.4 1000 0x3456 FW Rule #3 1.2.3.4 2000 0x5678 FW Rule #4 5.6.7.8 3000 0x5678 FW Rule #5 5.6.7.8 3000 0xABCD

**Figure 7.3: SEV protocol matching process**

The incoming network packet matches none of the defined rules, so the default action applies here. The network packet matches the [Ipv4Rule](#page-41-0) and [TcpRule](#page-47-6) for rule number 1 and 2, only [Ipv4Rule](#page-41-0) for rule number 3 and only [SomeipProtocolRule](#page-44-0) for rule number 5. Rule 1 and 2 have the most succeeding matching ISO [OSI Layer](#page-5-17)s starting from the lowest network layer (in contrast to Rule 5, for example, that has a match on SOME/IP layer but no matches on lower layers.). The rule mismatch is hence

<span id="page-29-0"></span>**[AP\_SWS\_Fw\_60005]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [Fire](#page-39-0)[wallRule](#page-39-0)s is Ethernet, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) FIRE-WALL\_SEV\_PACKET\_BLOCKED\_DATALINKLAYER\_MISMATCH to the [IdsM](#page-5-14).c

<span id="page-29-1"></span>**[AP\_SWS\_Fw\_60006]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-39-0)s is IPv4, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) FIRE-WALL\_SEV\_PACKET\_BLOCKED\_IPV4\_MISMATCH to the [IdsM](#page-5-14).c*[\(FO\\_RS\\_Fw\\_-](#page-10-9)*

<span id="page-29-2"></span>**[AP\_SWS\_Fw\_60007]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-39-0)s is IPv6, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) FIRE-WALL\_SEV\_PACKET\_BLOCKED\_IPV6\_MISMATCH to the [IdsM](#page-5-14).c*[\(FO\\_RS\\_Fw\\_-](#page-10-9)*

<span id="page-29-3"></span>**[AP\_SWS\_Fw\_60008]**{DRAFT} dIf a network packet is blocked by the [d](#page-39-0)efault action and the network protocol that was not matching the

30 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

occurring on the SOME/IP layer and a [SEv](#page-5-16) shall be raised for this protocol.

to match the [FirewallRule](#page-39-0)s.c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

**IP**  *IP addr*

The following example illustrates the mechanism

**Protocol** *Field*

*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

*[00008\)](#page-10-9)*

*[00008\)](#page-10-9)*

[FirewallRule](#page-39-0)s is ICMP, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) FIRE-WALL\_SEV\_PACKET\_BLOCKED\_ICMP\_MISMATCH to the [IdsM](#page-5-14).c*[\(FO\\_RS\\_Fw\\_-](#page-10-9)*

<span id="page-30-0"></span>**[AP\_SWS\_Fw\_60009]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-39-0)s is TCP, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) FIRE-WALL\_SEV\_PACKET\_BLOCKED\_TCP\_MISMATCH to the [IdsM](#page-5-14).c*[\(FO\\_RS\\_Fw\\_-](#page-10-9)*

<span id="page-30-1"></span>**[AP\_SWS\_Fw\_60010]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-39-0)s is UDP, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) FIRE-WALL\_SEV\_PACKET\_BLOCKED\_UDP\_MISMATCH to the [IdsM](#page-5-14).c*[\(FO\\_RS\\_Fw\\_-](#page-10-9)*

<span id="page-30-2"></span>**[AP\_SWS\_Fw\_60011]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [Fire](#page-39-0)[wallRule](#page-39-0)s is SOME/IP, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) FIRE-WALL\_SEV\_PACKET\_BLOCKED\_SOMEIP\_MISMATCH to the [IdsM](#page-5-14).c*[\(FO\\_RS\\_-](#page-10-9)*

<span id="page-30-3"></span>**[AP\_SWS\_Fw\_60012]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [Fire](#page-39-0)[wallRule](#page-39-0)s is SOME/IP-SD, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) FIRE-WALL\_SEV\_PACKET\_BLOCKED\_SOMEIPSD\_MISMATCH to the [IdsM](#page-5-14).c*[\(FO\\_RS\\_-](#page-10-9)*

<span id="page-30-4"></span>**[AP\_SWS\_Fw\_60013]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-39-0)s is DDS, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) FIRE-WALL\_SEV\_PACKET\_BLOCKED\_DDS\_MISMATCH to the [IdsM](#page-5-14).c*[\(FO\\_RS\\_Fw\\_-](#page-10-9)*

<span id="page-30-5"></span>**[AP\_SWS\_Fw\_60014]**{DRAFT} dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-39-0)s is DoIP, the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) FIRE-WALL\_SEV\_PACKET\_BLOCKED\_DOIP\_MISMATCH to the [IdsM](#page-5-14).c*[\(FO\\_RS\\_Fw\\_-](#page-10-9)*

<span id="page-30-6"></span>**[AP\_SWS\_Fw\_60015]**{DRAFT} dIf a network packet is blocked by the default action and no network protocol that was not matching the [FirewallRule](#page-39-0)s could be identified (e.g. because there was a mismatch in the payload using a [PayloadBytePatternRule](#page-44-1)), the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) FIRE-WALL\_SEV\_PACKET\_BLOCKED\_GENERIC\_MISMATCH to the [IdsM](#page-5-14).c*[\(FO\\_RS\\_-](#page-10-9)*

In addition to pattern mismatches, the [FC Firewall](#page-5-4) shall also raise [SEv](#page-5-16)s for network

31 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

packets that have been blocked due to the stateful nature of TCP

*[00008\)](#page-10-9)*

*[00008\)](#page-10-9)*

*[00008\)](#page-10-9)*

*[Fw\\_00008\)](#page-10-9)*

*[Fw\\_00008\)](#page-10-9)*

*[00008\)](#page-10-9)*

*[00008\)](#page-10-9)*

*[Fw\\_00008\)](#page-10-9)*

<span id="page-31-0"></span>**[AP\_SWS\_Fw\_60016]**{DRAFT} dIf a network packet is blocked due to the maximum number of connections reached (described in [\[AP\\_SWS\\_Fw\\_30013\]](#page-16-3)), the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) FIRE-WALL\_SEV\_PACKET\_BLOCKED\_TCP\_MAXCONNECTIONS to the [IdsM](#page-5-14).c*[\(FO\\_-](#page-10-9)*

<span id="page-31-1"></span>**[AP\_SWS\_Fw\_60017]**{DRAFT} dIf a network packet is blocked due to the TCP timeout filter described in [\[AP\\_SWS\\_Fw\\_30011\]](#page-15-5), the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) FIRE-WALL\_SEV\_PACKET\_BLOCKED\_TCP\_TIMEOUT to the [IdsM](#page-5-14).c*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

<span id="page-31-2"></span>**[AP\_SWS\_Fw\_60018]**{DRAFT} dIf a network packet is blocked due to the TCP state transition filter described in [\[AP\\_SWS\\_Fw\\_30014\]](#page-16-4), the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) FIREWALL\_SEV\_PACKET\_BLOCKED\_TCP\_STATETRANSITION to the [IdsM](#page-5-14).c

Finally, network packets can also be dropped due to the rate limiting feature described

<span id="page-31-3"></span>**[AP\_SWS\_Fw\_60019]**{DRAFT} dIf a network packet is blocked due to the rate limiting feature described in [\[AP\\_SWS\\_Fw\\_40005\]](#page-21-3), the [FC Firewall](#page-5-4) shall raise the [SEv](#page-5-16) FIREWALL\_SEV\_PACKET\_BLOCKED\_RATELIMIT to the [IdsM](#page-5-14).c*[\(FO\\_RS\\_Fw\\_-](#page-10-9)*

32 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

*[RS\\_Fw\\_00008\)](#page-10-9)*

*[\(FO\\_RS\\_Fw\\_00008\)](#page-10-9)*

in Sec. [7.4.2](#page-21-0)

*[00008\)](#page-10-9)*

<span id="page-32-3"></span>**[AP\_SWS\_Fw\_80001]**{DRAFT} **Generated header files for [Firewall-](#page-33-5)[StateSwitchInterface](#page-33-5)** dThe [FC Firewall](#page-5-4) shall provide a header file for each [FirewallStateSwitchInterface](#page-40-3) by using the file name <name>.h, where <name> is the [FirewallStateSwitchInterface](#page-40-3).shortName. This header file

This chapter describes the standardized types provided by the ara::fw API. The

The [FC Firewall](#page-5-4) offers the possibility to switch between user-defined [Firewall](#page-5-5) [State](#page-5-5)s. The types used by these states are generated based on the input generation.

An Enumeration is not a plain primitive data type, but a structural description defined with a set of custom identifiers known as *enumerators* representing the possible values. In C++, an enumeration is a first-class object and can take any of these enumerators

For each [FirewallStateSwitchInterface](#page-33-5), an enumeration is generated contain-

<span id="page-32-4"></span>**[AP\_SWS\_Fw\_81001]**{DRAFT} **Enumeration for [FirewallStateSwitchInter](#page-33-5)[face](#page-33-5)** dFor each [FirewallStateSwitchInterface](#page-33-5), there shall exist the corre-

enum class FirewallStateSwitchInterface.shortName : std::uint32\_t {

where <enumerator-list> are the enumerators as defined by [\[AP\\_SWS\\_Fw\\_81002\]](#page-32-5). It shall be provided in the namespace ara::fw::states.c

<span id="page-32-5"></span>**[AP\_SWS\_Fw\_81002]**{DRAFT} **Definition of enumerators of [Firewall-](#page-33-5)[StateSwitchInterface](#page-33-5)** dFor each [ModeDeclaration](#page-43-2) contained in the [Fire](#page-40-3)[wallStateSwitchInterface](#page-40-3), there shall exist the corresponding enumeration

33 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

nested in the declaration defined by [\[AP\\_SWS\\_Fw\\_81001\]](#page-32-4) as:

**<enumeratorLiteral>** is the [ModeDeclaration](#page-43-2).[shortName](#page-44-2)

<enumeratorLiteral> = <initializer><suffix>,

shall be provided in the folder: ara/fw/states.c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

ara::fw API is based on the ara::core types defined in [\[4\]](#page-6-5).

<span id="page-32-0"></span>**8 API specification**

<span id="page-32-2"></span>**8.2 API Common Data Types**

ing the corresponding [Firewall State](#page-5-5)s.

sponding type declaration as:

<enumerator-list>

*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

<span id="page-32-1"></span>**8.1 API Header Files**

as a value.

};

where:

**<initializer>** is the [ModeDeclaration](#page-43-2).[value](#page-43-5)

enum class FirewallStates : std::uint32\_t

The [Firewall State](#page-5-5)s can be switched by using the [FirewallStateSwitchIn-](#page-33-5)

class ara::fw::FirewallStateSwitchInterface {...}; *Template param:* typename EnumT An enum type that contains a list of firewall states

*Syntax:* explicit ara::fw::FirewallStateSwitchInterface< EnumT >::FirewallState

34 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

*Parameters (in):* instance Instance specifier of the Port typed with Firewall

SwitchInterface (const ara::core::InstanceSpecifier &instance);

StateSwitchInterface.

*Symbol:* FirewallStateSwitchInterface(const ara::core::InstanceSpecifier &instance)

DefaultState = 0U, DrivingState = 1U, DiagnosticState = 2U

<span id="page-33-5"></span><span id="page-33-1"></span>**8.3.1 FirewallStateSwitchInterface**

<span id="page-33-2"></span>**[AP\_SWS\_Fw\_82001]**{DRAFT} d

*Scope:* namespace ara::fw

<span id="page-33-3"></span>**[AP\_SWS\_Fw\_82002]**{DRAFT} d

*Kind:* function

<span id="page-33-4"></span>*Symbol:* FirewallStateSwitchInterface

*Syntax:* template <typename EnumT>

*Header file:* #include "ara/fw/firewall\_state.h" *Description:* FirewallStateSwitchInterface Class.

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-33-4)

*Description:* Creation of a FirewallStateSwitchInterface.

*Header file:* #include "ara/fw/firewall\_state.h"

*Kind:* class

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

**<suffix>** shall be "U".

<span id="page-33-0"></span>**8.3 API Reference**

For example, this can generate:

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

{

};

[terface](#page-33-5)

<span id="page-34-0"></span>**[AP\_SWS\_Fw\_82003]**{DRAFT} d

*Symbol:* ~FirewallStateSwitchInterface()

*Header file:* #include "ara/fw/firewall\_state.h"

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-33-4)

*Description:* Destructor of a FirewallStateSwitchInterface.

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-33-4)

*Symbol:* operator=(const FirewallStateSwitchInterface &se) *Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-33-4)

*Header file:* #include "ara/fw/firewall\_state.h"

*Header file:* #include "ara/fw/firewall\_state.h"

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-33-4)

*Description:* Move constructor for FirewallStateSwitchInterface.

*Header file:* #include "ara/fw/firewall\_state.h"

Interface () noexcept;

*Symbol:* FirewallStateSwitchInterface(const FirewallStateSwitchInterface &se)

*Description:* The copy constructor for FirewallStateSwitchInterface shall not be used.

*Syntax:* ara::fw::FirewallStateSwitchInterface< EnumT >::~FirewallStateSwitch

*Syntax:* ara::fw::FirewallStateSwitchInterface< EnumT >::FirewallStateSwitch

*Syntax:* [FirewallStateSwitchInterface&](#page-33-4) ara::fw::FirewallStateSwitchInterface<

*Syntax:* ara::fw::FirewallStateSwitchInterface< EnumT >::FirewallStateSwitch

35 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

*Parameters (in):* se The FirewallStateSwitchInterface object to be

Interface (FirewallStateSwitchInterface &&se) noexcept;

moved.

*Description:* The copy assignment operator for FirewallStateSwitchInterface shall not be used.

*Symbol:* FirewallStateSwitchInterface(FirewallStateSwitchInterface &&se)

Interface (const FirewallStateSwitchInterface &se)=delete;

EnumT >::operator= (const [FirewallStateSwitchInterface](#page-33-4) &se)=delete;

*Kind:* function

*Exception Safety:* noexcept

<span id="page-34-1"></span>**[AP\_SWS\_Fw\_82004]**{DRAFT} d

<span id="page-34-2"></span>**[AP\_SWS\_Fw\_82005]**{DRAFT} d

<span id="page-34-3"></span>**[AP\_SWS\_Fw\_82006]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

*Kind:* function

*Kind:* function

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

<span id="page-35-3"></span>Communication to Firewall daemon is broken, i.e.

This firewallState is not used by any State

state is not switched

DependentFirewall rule-sets

<span id="page-35-1"></span>**[AP\_SWS\_Fw\_82007]**{DRAFT} d

*Symbol:* operator=(FirewallStateSwitchInterface &&se) *Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-33-4)

*Description:* Move assignment operator for FirewallStateSwitchInterface.

*Header file:* #include "ara/fw/firewall\_state.h"

*Symbol:* SwitchFirewallState(EnumT firewallState) *Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-33-4)

*Return value:* ara::core::Future< void > –

NotAvailable

*Header file:* #include "ara/fw/firewall\_state.h"

StateDependentFirewall

*Description:* This method sets the FirewallState for the FC Firewall.

*Syntax:* [FirewallStateSwitchInterface&](#page-33-4) ara::fw::FirewallStateSwitchInterface<

*Parameters (in):* se The FirewallStateSwitchInterface object to be

*Return value:* FirewallStateSwitchInterface & The moved FirewallStateSwitchInterface object.

*Syntax:* ara::core::Future<void> ara::fw::FirewallStateSwitchInterface< EnumT

36 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

*Parameters (in):* firewallState The FirewallState to be set.

FirewallErrorDomain::FwErrc::kService

FirewallErrorDomain::FwErrc::kInvalid

>::SwitchFirewallState (EnumT firewallState) noexcept;

EnumT >::operator= [\(FirewallStateSwitchInterface](#page-33-4) &&se) noexcept;

moved.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-35-0"></span>**8.3.1.1 SwitchFirewallState**

*Kind:* function

*Exception Safety:* noexcept

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

*Errors:*

<span id="page-35-2"></span>**[AP\_SWS\_Fw\_82008]**{DRAFT} d

c*[\(FO\\_RS\\_Fw\\_00007\)](#page-10-8)*

37 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

<span id="page-36-0"></span>**9 Service Interfaces**

No content

<span id="page-37-0"></span>**A Mentioned Manifest Elements**

*Note* Configuration of filter rules on the DataLink layer **Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

Chapter is generated.

*Base ARObject*

destinationMac Address

destinationMac AddressMask

sourceMac Address

sourceMac AddressMask

*Class* **DdsRule**

*Base ARObject*

*Aggregated by* [FirewallRule](#page-39-0)[.ddsRule](#page-39-6)

*Note* Configuration of a DDS firewall rule

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Class* **DataLinkLayerRule**

*Aggregated by* [FirewallRule](#page-39-0)[.dataLinkLayerRule](#page-39-5)

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

<span id="page-37-1"></span>MacAddressString 0..1 attr Filter to match packets with the destination MAC address.

<span id="page-37-4"></span>MacAddressString 0..1 attr Filter to match packets with the destination MAC address

MacAddressString 0..1 attr Filter to match packets with the source MAC address.

<span id="page-37-3"></span>MacAddressString 0..1 attr Filter to match packets with the source MAC address

<span id="page-37-5"></span>etherType PositiveInteger 0..1 attr Filter to match packets based on the EtherType field in the

vlanId PositiveInteger 0..1 attr Filter of packets with a specific VlanId.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

vlanPriority PositiveInteger 0..1 attr Filter of packets with a specific Vlan priority.

<span id="page-37-2"></span>**Table A.1: DataLinkLayerRule**

5

38 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

range. The destinationMacAddress with the destination MacAddressMask defines the MAC address range.

Ethernet frame. The EtherType is used to indicate which protocol is encapsulated in the payload of the frame.

range. The sourceMacAddress with the sourceMac AddressMask defines the MAC address range.

DDSI-RTPS header and the INFO\_DST (0x0E)

DDSI-RTPS header and the INFO\_DST (0x0E)

the DDSI-RTPS header and the INFO\_DST (0x0E)

ProtocolVersion in the DDSI-RTPS header matches.

ProtocolVersion in the DDSI-RTPS header matches.

submessage matches. **Tags:**atp.Status=candidate

submessage matches. **Tags:**atp.Status=candidate

submessage matches. **Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

the DDSI-RTPS header matches. **Tags:**atp.Status=candidate

PositiveInteger 0..1 attr Defines the allowed submessage type in the DDSI-RTPS message

PositiveInteger 0..1 attr Filter to match DoIP messages in which the destination

the DDSI-RTPS header matches. **Tags:**atp.Status=candidate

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

39 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the major

PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the minor

*Class* **DdsRule**

majorProtocol Version

minorProtocol Version

submessage Type

*Class* **DoIpRule**

*Base ARObject*

destinationMax Address

*Aggregated by* [FirewallRule](#page-39-0)[.doIpRule](#page-39-7)

*Note* Configuration of a generic firewall rule

<span id="page-38-0"></span>**Tags:**atp.Status=candidate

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

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-39-4"></span>bucketSize PositiveInteger 0..1 attr This attribute defines the capacity of the queue for rate

[DataLinkLayerRule](#page-37-1) 0..1 aggr Configuration of rules on the Data Link Layer

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

<span id="page-39-6"></span>ddsRule [DdsRule](#page-37-2) 0..1 aggr Configuration of firewall rules for DDS.

<span id="page-39-7"></span>doIpRule [DoIpRule](#page-38-0) 0..1 aggr Configuration of firewall rules for DoIP messages

5

40 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

*Note* Firewall Rule that defines the control information in individual packets.

atp.recommendedPackage=FirewallRules

<span id="page-39-0"></span>**Table A.3: DoIpRule**

payloadType PositiveInteger 0..1 attr Filter to match DoIP messages in which the payloadType

PositiveInteger 0..1 attr Filter to match DoIP messages in which the source

PositiveInteger 0..1 attr Filter to match DoIP messages in which the source

Service.

PositiveInteger 0..1 attr Filter to match DoIP messages in which the destination

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

in the DoIP header matches. **Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

limitation (leaky-bucket Algorithm). **Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

Length in the DoIP header matches.

Version in the DoIP header matches.

*Class* **DoIpRule**

<span id="page-39-3"></span>destinationMin Address

inverseProtocol Version

<span id="page-39-2"></span>sourceMax Address

<span id="page-39-1"></span>sourceMin Address

*Class* **FirewallRule**

**Tags:**

*Aggregated by* ARPackage.element

<span id="page-39-5"></span>dataLinkLayer Rule

atp.Status=candidate

*Element*, *[Referrable](#page-44-3)*

*Attribute Type Mult. Kind Note*

many packets leave the queue per second (leaky-bucket

4

refillAmount PositiveInteger 0..1 attr This attribute defines the output rate that describes how

<span id="page-40-6"></span>someipRule [SomeipProtocolRule](#page-44-0) 0..1 aggr Configuration of firewall rules for SOME/IP messages

someipSdRule [SomeipSdRule](#page-45-0) 0..1 aggr Configuration of firewall rules for SOME/IP Service

<span id="page-40-7"></span>[TransportLayerRule](#page-47-0) 0..1 aggr Configuration of rules on the Transport Layer

<span id="page-40-0"></span>**Table A.4: FirewallRule**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=FirewallStateSwitchPortInterfaces

*Note* Firewall rule that is defined by an action that is performed if the referenced pattern matches.

<span id="page-40-1"></span>action FirewallActionEnum 0..1 attr Action that is performed by the firewall if the matching

<span id="page-40-3"></span>**Table A.5: FirewallRuleProps**

*Note* This meta-class provides the ability to implement a PortInterface for interaction with the Firewall mode.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-44-3)*

**Table A.6: FirewallStateSwitchInterface**

41 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

[NetworkLayerRule](#page-43-0) 0..1 aggr Configuration of rules on the Network Layer

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

Discovery messages **Tags:**atp.Status=candidate

Rule is fulfilled.

[FirewallRule](#page-39-0) \* ref This element defines a rule expression against which the

**Tags:**atp.Status=candidate

network traffic is matched. **Tags:**atp.Status=candidate

\* aggr The state machine of this firewall interface. **Tags:**atp.Status=candidate

\* aggr Configuration of generic firewall rules **Tags:**atp.Status=candidate

Algorithm).

*Class* **FirewallRule**

[PayloadBytePattern](#page-44-1)

<span id="page-40-5"></span><span id="page-40-2"></span>[Rule](#page-44-1)

*Class* **FirewallRuleProps**

*Base ARObject*

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* [StateDependentFirewall](#page-46-3)[.firewallRuleProps](#page-46-5)

*Class* **FirewallStateSwitchInterface**

atp.Status=candidate

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

**Tags:**

*Aggregated by* ARPackage.element

Prototype

<span id="page-40-4"></span>networkLayer Rule

payloadByte PatternRule

<span id="page-40-8"></span>transportLayer Rule

matchingRule (ordered)

firewallState Machine

*Class* **IcmpRule**

*Base ARObject*

*Class* **Ipv4Rule**

checksum Verification

checksum Verification

destinationIp Address

destination NetworkMask

differentiated ServiceCode Point

explicit Congestion Notification

internetHeader Length

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

code PositiveInteger 0..1 attr Filter to match packets with the Icmp code.

type PositiveInteger 0..1 attr Filter to match packets with the Icmp type.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

<span id="page-41-0"></span>**Table A.7: IcmpRule**

<span id="page-41-4"></span>Boolean 0..1 attr Defines whether a Icmp header checksum verification is performed or not.

<span id="page-41-2"></span>Boolean 0..1 attr Defines whether a Ipv4 header checksum verification is performed or not.

Ip4AddressString 0..1 attr Filter to match packets with the destination IPv4 address.

<span id="page-41-1"></span>Ip4AddressString 0..1 attr Filter to match packets with the destination IPv4 address

PositiveInteger 0..1 attr Filter to match packets with a DSCP value.

PositiveInteger 0..1 attr Filter to match packets with a ECN code point.

PositiveInteger 0..1 attr Filter to match packets with a minimum ipv4 header length.

doNotFragment Boolean 0..1 attr Filter to match packets that have the doNotFragment bit in

<span id="page-41-5"></span>icmpRule [IcmpRule](#page-41-3) 0..1 aggr Configuration of filter rules for ICMP (Internet Control

5

42 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

Message Protocol). **Tags:**atp.Status=candidate

the Header set.

range. The destinationIpAddress with the destination NetworkMask defines the IP address range.

*Note* Configuration of filter rules for ICMP (Internet Control Message Protocol).

<span id="page-41-3"></span>**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* [Ipv4Rule](#page-41-0)[.icmpRule,](#page-41-5) [Ipv6Rule](#page-42-1)[.icmpRule](#page-42-5)

*Note* Configuration of filter rules on IPv4 level. **Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[NetworkLayerRule](#page-43-0) Aggregated by* [FirewallRule](#page-39-0)[.networkLayerRule](#page-40-4)

range. The sourceIpAddress with the sourceNetwork

Live defines the lifetime of data on the network).

Live defines the lifetime of data on the network).

range. The destinationIpAddress with the destination NetworkMask defines the MAC address range.

4

moreFragments Boolean 0..1 attr Filter to match packets that have the moreFragments flag

<span id="page-42-4"></span>ttlMax PositiveInteger 0..1 attr Filter to match packets with a maximum ttl value (TimeTo

<span id="page-42-3"></span>ttlMin PositiveInteger 0..1 attr Filter to match packets with a minimum ttl value (TimeTo

<span id="page-42-1"></span>**Table A.8: Ipv4Rule**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

flowLabel PositiveInteger 0..1 attr Filter to match packets with a defined flow label.

hopLimit PositiveInteger 0..1 attr Filter to match packets with a minimum hop limit.

nextHeader PositiveInteger 0..1 attr Filter to match packets with a defined type of an

<span id="page-42-5"></span>icmpRule [IcmpRule](#page-41-3) 0..1 aggr Configuration of filter rules for ICMP (Internet Control

5

43 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

protocol PositiveInteger 0..1 attr Filter to match packets with a IP protocol number .

in the Header set.

Ip4AddressString 0..1 attr Filter to match packets with the source IPv4 address.

Ip4AddressString 0..1 attr Filter to match packets with the source IPv4 address

Ip6AddressString 0..1 attr Filter to match packets with the destination IPv6 address.

<span id="page-42-2"></span>Ip6AddressString 0..1 attr Filter to match packets with the destination IPv6 address

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

Message Protocol). **Tags:**atp.Status=candidate

extension header.

Ip6AddressString 0..1 attr Filter to match packets with the source IPv6 address.

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

Mask defines the IP address range.

*Class* **Ipv4Rule**

*Class* **Ipv6Rule**

destinationIp Address

destination NetworkMask

sourceIp Address

*Note* Configuration of filter rules on IPv6 level. **Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[NetworkLayerRule](#page-43-0) Aggregated by* [FirewallRule](#page-39-0)[.networkLayerRule](#page-40-4)

sourceIp Address

<span id="page-42-0"></span>sourceNetwork Mask

range. The sourceIpAddress with the sourceNetwork

generating the source code representation of this Mode

mode is active before any mode switches occurred.

atp.Splitkey=modeDeclaration.shortName, mode

**Stereotypes:** atpSplitable; atpVariation

Declaration.variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

Mask defines the IP address range.

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

4

trafficClass PositiveInteger 0..1 attr Filter to match packets with a defined traffic class or

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Aggregated by AtpClassifier*.atpFeature, [ModeDeclarationGroup.](#page-43-4)[modeDeclaration](#page-43-6)

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Attribute Type Mult. Kind Note*

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified. **Tags:**atp.recommendedPackage=ModeDeclarationGroups

*Attribute Type Mult. Kind Note*

<span id="page-43-2"></span>**Table A.9: Ipv6Rule**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

<span id="page-43-4"></span>**Table A.10: ModeDeclaration**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-44-3)*

<span id="page-43-3"></span>initialMode [ModeDeclaration](#page-43-2) 0..1 ref The initial mode of the ModeDeclarationGroup. This

<span id="page-43-0"></span>**Table A.11: ModeDeclarationGroup**

5

44 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

<span id="page-43-5"></span>value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

Ip6AddressString 0..1 attr Filter to match packets with the source IPv6 address

priority.

Declaration.

<span id="page-43-6"></span>[ModeDeclaration](#page-43-2) \* aggr The ModeDeclarations collected in this ModeDeclaration Group.

**Tags:**

*Class* **Ipv6Rule**

*Class* **ModeDeclaration**

*[Referrable](#page-44-3)*

*Class* **ModeDeclarationGroup**

*Aggregated by* ARPackage.element

*Class NetworkLayerRule* (abstract)

*Base ARObject*

*Note* Configuration of filter rules on the Network layer **Tags:**atp.Status=candidate

mode Declaration

<span id="page-43-1"></span>sourceNetwork Mask

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

4

<span id="page-44-1"></span>**Table A.12: NetworkLayerRule**

*Note* Configuration of a generic firewall rule that defines the individual bytes of a message that shall match.

<span id="page-44-3"></span>**Table A.13: PayloadBytePatternRule**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-44-2"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-44-0"></span>**Table A.14: Referrable**

5

45 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

\* aggr Configuration of bytes in the message, **Tags:**atp.Status=candidate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Class NetworkLayerRule* (abstract)

*Aggregated by* [FirewallRule](#page-39-0)[.networkLayerRule](#page-40-4)

*Class* **PayloadBytePatternRule**

*Base ARObject*

payloadByte PatternRulePart

shortName Fragment

*Attribute Type Mult. Kind Note* – – – – –

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Aggregated by* [FirewallRule](#page-39-0)[.payloadBytePatternRule](#page-40-5)

PayloadBytePattern

RulePart

*Class Referrable* (abstract)

*Class* **SomeipProtocolRule**

*Note* Configuration of SOME/IP firewall rules **Tags:**atp.Status=candidate

*Base ARObject*

*Subclasses* [Ipv4Rule,](#page-41-0) [Ipv6Rule](#page-42-1)

4

clientId PositiveInteger 0..1 attr Filter for SOME/IP messages in which the clientId in the

majorVersion PositiveInteger 0..1 attr Filter for SOME/IP messages in which the majorVersion

messageType PositiveInteger 0..1 attr Filter for SOME/IP messages in which the messageType

methodId PositiveInteger 0..1 attr Filter for SOME/IP messages in which the methodId in

protocolVersion PositiveInteger 0..1 attr Filter for SOME/IP messages in which the protocol

returnCode PositiveInteger 0..1 attr Filter for SOME/IP messages in which the returnCode in

<span id="page-45-0"></span>**Table A.15: SomeipProtocolRule**

entryType PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the entryType

eventGroupId PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the eventGroup

5

46 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the Major

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

*Note* Configuration of SOME/IP Service Discovery firewall rules

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

PositiveInteger 0..1 attr Filter for SOME/IP messages in which the service

SOME/IP header matches. **Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

in the SOME/IP header matches. **Tags:**atp.Status=candidate

in the SOME/IP header matches. **Tags:**atp.Status=candidate

the SOME/IP header matches. **Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

in the SOME/IP header matches. **Tags:**atp.Status=candidate

Id in the SOME/IP header matches.

Version in the SOME/IP header is smaller or equal than

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

maxMajorVersion.

the SOME/IP header matches. **Tags:**atp.Status=candidate

Version in the SOME/IP header matches.

InterfaceId in the SOME/IP header matches.

<span id="page-45-1"></span>Boolean 0..1 attr Defines whether length verification is performed or not.

*Class* **SomeipProtocolRule**

*Aggregated by* [FirewallRule](#page-39-0)[.someipRule](#page-40-6)

*Attribute Type Mult. Kind Note*

*Base ARObject*

length Verification

serviceInterface

*Class* **SomeipSdRule**

*Base ARObject*

<span id="page-45-2"></span>maxMajor Version

*Aggregated by* [FirewallRule](#page-39-0)[.someipSdRule](#page-40-7)

Id

Version in the SOME/IP header is smaller or equal than

Version in the SOME/IP header is greater or equal than

Version in the SOME/IP header is greater or equal than

InstanceId in the SOME/IP header matches.

InterfaceId in the SOME/IP header matches.

4

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the Minor

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the Major

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the Minor

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the service

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the service

<span id="page-46-3"></span>**Table A.16: SomeipSdRule**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

atp.recommendedPackage=StateDependentFirewallRules

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-46-4"></span>defaultAction FirewallActionEnum 0..1 attr This attribute defines a defaultAction in case that the

firewallState [ModeDeclaration](#page-43-2) \* iref Reference to firewall states in which the Firewall is active.

**Table A.17: StateDependentFirewall**

47 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

maxMinorVersion.

minMajorVersion.

minMinorVersion.

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

VehicleMode is not yet set. **Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

StateSwitchInterfaceInstanceRef

If one of the referenced ModeDeclarations is the current firewall state then the firewall rule shall be considered as

**InstanceRef implemented by:**FirewallStateInFirwall

[FirewallRuleProps](#page-40-0) \* aggr Collection of firewall rules that apply in the vehicle mode

active.

*Class* **SomeipSdRule**

<span id="page-46-1"></span>maxMinor Version

<span id="page-46-2"></span>minMajor Version

<span id="page-46-0"></span>minMinor Version

Id

Id

serviceInstance

serviceInterface

<span id="page-46-5"></span>firewallRule Props (ordered)

*Class* **StateDependentFirewall**

**Tags:**

*Aggregated by* ARPackage.element

*Note* Firewall rules that are defined in a firewall state

*Attribute Type Mult. Kind Note*

atp.Status=candidate

*Element*, *[Referrable](#page-44-3)*

Sessions that are allowed to be established.

**Tags:**atp.Status=candidate

based on TCP flags or not. **Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

UDP/TCP port number. **Tags:**atp.Status=candidate

UDP/TCP port number. **Tags:**atp.Status=candidate

TCP port number.

TCP port number.

*Class* **TcpRule**

<span id="page-47-8"></span>numberOf ParallelTcp Sessions

state Management BasedOnTcp Flags

*Note* Configuration of TCP filter rules.

*Base ARObject*, *[TransportLayerRule](#page-47-0) Aggregated by* [FirewallRule](#page-39-0)[.transportLayerRule](#page-40-8)

*Class TransportLayerRule* (abstract)

*Aggregated by* [FirewallRule](#page-39-0)[.transportLayerRule](#page-40-8)

*Base ARObject*

checksum Verification

maxDestination PortNumber

<span id="page-47-2"></span>maxSourcePort Number

minDestination PortNumber

<span id="page-47-1"></span>minSourcePort Number

*Subclasses* [TcpRule,](#page-47-6) UdpRule

<span id="page-47-6"></span>**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Note* Configuration of filter rules on Transport Layer level. **Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

PositiveInteger 0..1 attr This attribute defines the maximal number of TCP

<span id="page-47-9"></span>timeoutCheck PositiveInteger 0..1 attr This attribute defines the TCP Session timeout in seconds

<span id="page-47-0"></span>**Table A.18: TcpRule**

<span id="page-47-7"></span>Boolean 0..1 attr This attribute defines whether the StateManagement is

<span id="page-47-5"></span>Boolean 0..1 attr Defines whether checksum verification is performed or not.

<span id="page-47-4"></span>PositiveInteger 0..1 attr Filter to match packets with the maximum destination

PositiveInteger 0..1 attr Filter to match packets with the maximum source UDP/

<span id="page-47-3"></span>PositiveInteger 0..1 attr Filter to match packets with the minimum destination

PositiveInteger 0..1 attr Filter to match packets with the minimum source UDP/

**Table A.19: TransportLayerRule**

48 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

<span id="page-48-0"></span>**B Platform Extension API (normative)**

The focus of the APIs in this section are for OEM-specific platform extensions. The abstraction of the interfaces is lower which could lead to a higher machine dependency.

49 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

<span id="page-49-0"></span>**C Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-32-0) and [9\)](#page-36-0) can also be

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

50 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

provider. Additional interfaces, parameters and return values can be added.

<span id="page-49-1"></span>**C.1 Overview**

<span id="page-49-2"></span>**C.2 Interface Tables**

No content.

might depend e.g. on the used Operating System.

used for interaction between Functional Clusters.

<span id="page-50-0"></span>**D History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release 22-11**

Document newly introduced in R22-11.

<span id="page-50-2"></span>**D.1.1 Added Traceables in R22-11**

[82007\]](#page-35-1) [\[AP\\_SWS\\_Fw\\_82008\]](#page-35-2)

none

<span id="page-50-3"></span>**D.1.2 Changed Traceables in R22-11**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-50-1"></span>**D.1 Constraint and Specification Item History of this document**

[\[AP\\_SWS\\_Fw\\_00001\]](#page-13-3) [\[AP\\_SWS\\_Fw\\_00002\]](#page-13-4) [\[AP\\_SWS\\_Fw\\_30001\]](#page-13-2) [\[AP\\_SWS\\_-](#page-14-5) [Fw\\_30002\]](#page-14-5) [\[AP\\_SWS\\_Fw\\_30003\]](#page-14-1) [\[AP\\_SWS\\_Fw\\_30004\]](#page-14-2) [\[AP\\_SWS\\_Fw\\_30005\]](#page-14-3) [\[AP\\_SWS\\_Fw\\_30006\]](#page-14-4) [\[AP\\_SWS\\_Fw\\_30007\]](#page-15-1) [\[AP\\_SWS\\_Fw\\_30008\]](#page-15-2) [\[AP\\_SWS\\_-](#page-15-3) [Fw\\_30009\]](#page-15-3) [\[AP\\_SWS\\_Fw\\_30010\]](#page-15-4) [\[AP\\_SWS\\_Fw\\_30011\]](#page-15-5) [\[AP\\_SWS\\_Fw\\_30012\]](#page-16-2) [\[AP\\_SWS\\_Fw\\_30013\]](#page-16-3) [\[AP\\_SWS\\_Fw\\_30014\]](#page-16-4) [\[AP\\_SWS\\_Fw\\_30015\]](#page-17-1) [\[AP\\_SWS\\_-](#page-17-2) [Fw\\_30016\]](#page-17-2) [\[AP\\_SWS\\_Fw\\_30017\]](#page-17-3) [\[AP\\_SWS\\_Fw\\_30018\]](#page-18-1) [\[AP\\_SWS\\_Fw\\_30019\]](#page-18-2) [\[AP\\_SWS\\_Fw\\_30020\]](#page-18-3) [\[AP\\_SWS\\_Fw\\_30021\]](#page-18-4) [\[AP\\_SWS\\_Fw\\_30022\]](#page-18-5) [\[AP\\_SWS\\_-](#page-19-2) [Fw\\_30023\]](#page-19-2) [\[AP\\_SWS\\_Fw\\_30024\]](#page-19-3) [\[AP\\_SWS\\_Fw\\_30025\]](#page-19-4) [\[AP\\_SWS\\_Fw\\_30026\]](#page-20-2) [\[AP\\_SWS\\_Fw\\_40001\]](#page-20-3) [\[AP\\_SWS\\_Fw\\_40002\]](#page-20-4) [\[AP\\_SWS\\_Fw\\_40003\]](#page-20-5) [\[AP\\_SWS\\_-](#page-21-2) [Fw\\_40004\]](#page-21-2) [\[AP\\_SWS\\_Fw\\_40005\]](#page-21-3) [\[AP\\_SWS\\_Fw\\_40006\]](#page-21-4) [\[AP\\_SWS\\_Fw\\_40007\]](#page-21-5) [\[AP\\_SWS\\_Fw\\_40008\]](#page-22-1) [\[AP\\_SWS\\_Fw\\_40009\]](#page-22-2) [\[AP\\_SWS\\_Fw\\_40010\]](#page-22-3) [\[AP\\_SWS\\_-](#page-22-4) [Fw\\_40011\]](#page-22-4) [\[AP\\_SWS\\_Fw\\_40012\]](#page-22-5) [\[AP\\_SWS\\_Fw\\_60001\]](#page-24-0) [\[AP\\_SWS\\_Fw\\_60002\]](#page-27-0) [\[AP\\_SWS\\_Fw\\_60003\]](#page-28-1) [\[AP\\_SWS\\_Fw\\_60004\]](#page-28-2) [\[AP\\_SWS\\_Fw\\_60005\]](#page-29-0) [\[AP\\_SWS\\_-](#page-29-1) [Fw\\_60006\]](#page-29-1) [\[AP\\_SWS\\_Fw\\_60007\]](#page-29-2) [\[AP\\_SWS\\_Fw\\_60008\]](#page-29-3) [\[AP\\_SWS\\_Fw\\_60009\]](#page-30-0) [\[AP\\_SWS\\_Fw\\_60010\]](#page-30-1) [\[AP\\_SWS\\_Fw\\_60011\]](#page-30-2) [\[AP\\_SWS\\_Fw\\_60012\]](#page-30-3) [\[AP\\_SWS\\_-](#page-30-4) [Fw\\_60013\]](#page-30-4) [\[AP\\_SWS\\_Fw\\_60014\]](#page-30-5) [\[AP\\_SWS\\_Fw\\_60015\]](#page-30-6) [\[AP\\_SWS\\_Fw\\_60016\]](#page-31-0) [\[AP\\_SWS\\_Fw\\_60017\]](#page-31-1) [\[AP\\_SWS\\_Fw\\_60018\]](#page-31-2) [\[AP\\_SWS\\_Fw\\_60019\]](#page-31-3) [\[AP\\_SWS\\_-](#page-24-1) [Fw\\_60020\]](#page-24-1) [\[AP\\_SWS\\_Fw\\_60021\]](#page-24-2) [\[AP\\_SWS\\_Fw\\_60022\]](#page-24-3) [\[AP\\_SWS\\_Fw\\_60023\]](#page-25-0) [\[AP\\_SWS\\_Fw\\_60024\]](#page-25-1) [\[AP\\_SWS\\_Fw\\_60025\]](#page-25-2) [\[AP\\_SWS\\_Fw\\_60026\]](#page-26-0) [\[AP\\_SWS\\_-](#page-26-1) [Fw\\_60027\]](#page-26-1) [\[AP\\_SWS\\_Fw\\_60028\]](#page-26-2) [\[AP\\_SWS\\_Fw\\_60029\]](#page-27-1) [\[AP\\_SWS\\_Fw\\_60030\]](#page-27-2) [\[AP\\_SWS\\_Fw\\_60031\]](#page-28-3) [\[AP\\_SWS\\_Fw\\_80001\]](#page-32-3) [\[AP\\_SWS\\_Fw\\_81001\]](#page-32-4) [\[AP\\_SWS\\_-](#page-32-5) [Fw\\_81002\]](#page-32-5) [\[AP\\_SWS\\_Fw\\_82001\]](#page-33-2) [\[AP\\_SWS\\_Fw\\_82002\]](#page-33-3) [\[AP\\_SWS\\_Fw\\_82003\]](#page-34-0) [\[AP\\_SWS\\_Fw\\_82004\]](#page-34-1) [\[AP\\_SWS\\_Fw\\_82005\]](#page-34-2) [\[AP\\_SWS\\_Fw\\_82006\]](#page-34-3) [\[AP\\_SWS\\_Fw\\_-](#page-35-1)

51 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

52 of 52 Document ID 1063: AUTOSAR\_SWS\_AdaptivePlatformFirewall

<span id="page-51-0"></span>**D.1.3 Deleted Traceables in R22-11**

none