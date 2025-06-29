• Various API changes (specification of error domain, thread-safety, error

• Updated SEv context data specification

• Migration to new SW template

recoverability, ...)

table

• Minor bugfixes

• Initial release

<span id="page-0-0"></span>**Document Title** Specification of Firewall for

**Document Change History**

1 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1063

Adaptive Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other Functional Clusters](#page-10-0) 11

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-14-0) 15

[7.1 Architecture Overview](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Network packet inspection](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.1 Stateless packet inspection](#page-17-0) . . . . . . . . . . . . . . . . . . . . 18 [7.2.1.1 Inspection of not modeled protocols](#page-19-0) . . . . . . . . . . 20 [7.2.2 Stateful packet inspection](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21 [7.2.3 Deep packet inspection](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.3.1 SOME/IP](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.3.2 DDS](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.3.3 DoIP](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.3.4 Generic inspection](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25

[7.3 Network packet filtering](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.1 Allowlists and Blocklists](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.2 Rate limiting](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3.3 State dependent filtering](#page-26-1) . . . . . . . . . . . . . . . . . . . . . 27 [7.4 Firewall Rule Management](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.5 Functional cluster life-cycle](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.5.1 Startup](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.5.2 Shutdown](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.5.3 Daemon crash](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.6 Reporting](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.6.1 Security Events](#page-29-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.6.1.1 SEvs raised by the firewall](#page-30-0) . . . . . . . . . . . . . . . . 31 [7.6.1.2 Raising SEvs](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . 37 [7.6.2 Log Messages](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.6.3 Violation Messages](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . 41

3 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

[2.1 Acronyms](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Abbreviations](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . . 8 [3.2 Further applicable specification](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Known limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Provided Interfaces](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.2 Required Interfaces](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[7.6.4 Production Errors](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . 41

[8.3.2.3 ara::fw::MakeErrorCode overload for](#page-48-0)

[9 Service Interfaces](#page-52-0) 53

[10 Configuration](#page-53-0) 54

[A Mentioned Manifest Elements](#page-54-0) 55

[B Demands and constraints on Base Software \(normative\)](#page-66-0) 67

[C Platform Extension Interfaces \(normative\)](#page-67-0) 68

[D Not implemented requirements](#page-68-0) 69

[E History of Constraints and Specification Items](#page-69-0) 70

[lease R22-11](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [E.1.1 Added Specification Items in R22-11](#page-69-2) . . . . . . . . . . . . . . . 70 [E.1.2 Changed Specification Items in R22-11](#page-73-0) . . . . . . . . . . . . . 74 [E.1.3 Deleted Specification Items in R22-11](#page-73-1) . . . . . . . . . . . . . . 74

[to AUTOSAR Release 23-11](#page-73-2) . . . . . . . . . . . . . . . . . . . . . . . . . 74 [E.2.1 Added Specification Items in R23-11](#page-73-3) . . . . . . . . . . . . . . . 74 [E.2.2 Changed Specification Items in R23-11](#page-73-4) . . . . . . . . . . . . . 74 [E.2.3 Deleted Specification Items in R23-11](#page-74-0) . . . . . . . . . . . . . . 75

[to AUTOSAR Release 24-11](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . 75 [E.3.1 Added Specification Items in R24-11](#page-74-2) . . . . . . . . . . . . . . . 75 [E.3.2 Changed Specification Items in R24-11](#page-74-3) . . . . . . . . . . . . . 75 [E.3.3 Deleted Specification Items in R24-11](#page-74-4) . . . . . . . . . . . . . . 75 [E.3.4 Added Constraints in R24-11](#page-75-0) . . . . . . . . . . . . . . . . . . . 76 [E.3.5 Changed Constraints in R24-11](#page-75-1) . . . . . . . . . . . . . . . . . 76 [E.3.6 Deleted Constraints in R24-11](#page-75-2) . . . . . . . . . . . . . . . . . . 76

[E.1 Traceable item history of this document according to AUTOSAR Re-](#page-69-1)

[E.2 Constraint and Specification Item History of this document according](#page-73-2)

[E.3 Constraint and Specification Item History of this document according](#page-74-1)

4 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

[10.1 Default Values](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [10.2 Semantic Constraints](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54

[8.3.2.4 ara::fw::FwException](#page-48-1) . . . . . . . . . . . . . . . . . . . 49 [8.3.2.5 ara::fw::FwErrorDomain](#page-49-0) . . . . . . . . . . . . . . . . . 50

[ara::fw::GetFwErrorDomain](#page-48-0) . . . . . . . . . . . . . . . 49

[8 API specification](#page-41-0) 42

[8.1 API Header Files](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.2 API Common Data Types](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.3 API Reference](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.3.1 FirewallStateSwitchInterface](#page-43-1) . . . . . . . . . . . . . . . . . . . 44 [8.3.2 FirewallErrorDomain](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.2.1 ara::fw::FwErrc](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.2.2 ara::fw::GetFwErrorDomain](#page-47-2) . . . . . . . . . . . . . . . 48

<span id="page-4-0"></span>**1 Introduction and functional overview**

Firewall.

Intrusion Prevention Systems.

This specification describes the functionality, API and the configuration for the FC

The FC Firewall manages and configures the host-based firewall on the ECU where the Adaptive Platform is deployed on. To this end, the FC Firewall configures the underlying Firewall engine according to the Firewall Rule configuration deployed with the manifests. Additionally, the FC Firewall offers interfaces to adapt the Firewall rule configuration during runtime, e.g. to adapt for different vehicle contexts or to support

5 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

**Acronym: Description:**

AUTOSAR glossary].

<span id="page-5-1"></span>**2.1 Acronyms**

The glossary below includes acronyms and abbreviations that are only relevant to the FC Firewall. A general list of acronyms and abbreviations is available in the [\[1,](#page-7-2)

Firewall An automotive Ethernet firewall is a network security device that monitors

<span id="page-5-2"></span>Firewall Rule Pattern of expected values for a network packet together with an associated

<span id="page-5-4"></span>Firewall State The Firewall State reflects the current state of the vehicle (e.g. driving, in a

<span id="page-5-5"></span>current vehicle state is active. Allowlist Collection of Firewall Rules where the network packet is allowed in case of a

<span id="page-5-6"></span>Blocklist Collection of Firewall Rules where the network packet is blocked in case of a

<span id="page-5-7"></span>OSI Layer Network layer according to the ISO OSI model as specified in ISO/IEC 7498. **Table 2.1: Acronyms used in the scope of this Document**

6 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-5-3"></span>zones). FC Firewall Abbreviation for the Functional Cluster Firewall.

network packet).

pattern match.

pattern match.

incoming and outgoing network traffic and grants or rejects network access between two or more Electronic Control Units (ECU) or between network zones (e.g. vehicle domain (ADAS, infotainment, diagnostics etc), trusted/non-trusted

action in case a network packet matches the pattern (e.g., block or allow the

diagnostic session, ...) and can be set by a user application. Based on the currently active Firewall State, a specific set of [Firewall Rule](#page-5-2)s matching the

<span id="page-6-0"></span>**2.2 Abbreviations**

**Abbreviation: Description:**

<span id="page-6-8"></span><span id="page-6-7"></span>IdsM IDS Manager IdsR IDS Reporter IP Internet Protocol SEv Security Event

<span id="page-6-2"></span>DDS Data Distribution Service

<span id="page-6-6"></span><span id="page-6-3"></span>DoIP Diagnostics over IP IDS Intrusion Detection System

<span id="page-6-4"></span>DDS-RTPS DDS Real-Time Publish Subscribe Protocol

<span id="page-6-9"></span><span id="page-6-1"></span>SOME/IP Service oriented Middleware over IP TCP Transmission control protocol UCM Update & Configuration Management

**Table 2.2: Abbreviations used in the scope of this Document**

7 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-6-5"></span>UDP User datagram protocol

This document provides the software specification for the [FC Firewall](#page-5-3). The follow-

• **RS\_Firewall** [\[2\]](#page-7-3): Requirement specification of the AUTOSAR firewall on Founda-

• **TPS\_ManifestSpecification** [\[3\]](#page-7-4): Specification of the Adaptive AUTOSAR Meta-

<span id="page-7-0"></span>**3 Related documentation**

ing document complement this specification:

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Firewall

AUTOSAR\_AP\_SWS\_Core

<span id="page-7-7"></span>[6] IEEE Standard for Ethernet

lease 2019-12)

<span id="page-7-8"></span>[7] SOME/IP Protocol Specification

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-7-6"></span>[5] Explanation of Adaptive Platform Software Architecture

<https://ieeexplore.ieee.org/document/7428776>

<span id="page-7-9"></span>[8] SOME/IP Service Discovery Protocol Specification

<span id="page-7-10"></span>[9] DDS Interoperability Wire Protocol, Version 2.2 <http://www.omg.org/spec/DDSI-RTPS/2.2>

<https://www.iso.org/standard/74785.html>

AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-7-11"></span>[10] ISO 13400-2:2019 – Road vehicles – Diagnostic communication over Internet Protocol (DoIP) – Part 2: Network and transport layer requirements and services (Re-

8 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-7-5"></span>[4] Specification of Adaptive Platform Core

AUTOSAR\_AP\_EXP\_SWArchitecture

AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-7-3"></span>[2] Requirements on Firewall

<span id="page-7-4"></span>[3] Specification of Manifest

Model, including the modeling of the [FC Firewall](#page-5-3).

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

tion level.

<span id="page-7-2"></span>[1] Glossary

<span id="page-8-0"></span>**3.2 Further applicable specification**

of the [FC Firewall](#page-5-3).

AUTOSAR provides a core specification [\[4\]](#page-7-5) which is also applicable for the [FC Fire](#page-5-3)[wall](#page-5-3). The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required specification for implementation

9 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-9-0"></span>**4 Constraints and assumptions**

• Firewall rule (de-)activation during runtime

10 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-9-1"></span>**4.1 Known limitations**

Features not supported for this release:

• Support for OEM-defined SEVs

<span id="page-10-0"></span>**5 Dependencies to other Functional Clusters**

might depend e.g. on the used Operating System.

wall.

form is provided in [\[5\]](#page-7-6).

No provided interfaces

<span id="page-10-1"></span>**5.1 Provided Interfaces**

<span id="page-10-2"></span>**5.2 Required Interfaces**

*Interface Functional Cluster Purpose*

daemon-based

+ ReportEvent()

<span id="page-10-3"></span>daemon-based

within the AUTOSAR Adaptive Platform.

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides an informative guideline of the interaction of Firewall with other Functional Clusters in the AUTOSAR Adaptive Platform. Section [5.1](#page-10-1) ["Provided](#page-10-1) [Interfaces"](#page-10-1) lists the public interfaces provided by Firewall to other Functional Clusters. Section [5.2](#page-10-2) ["Required Interfaces"](#page-10-2) lists the public interfaces required by Fire-

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of internal interfaces are up to the platform provider. Additional internal interfaces, parameters and return values can be added.

A detailed technical architecture documentation of the overall AUTOSAR Adaptive Plat-

**Table 5.1: Interfaces provided to other Functional Clusters**

«aapFunctionalCluster» Firewall

**Figure 5.1: Interfaces required by Firewall from other Functional Clusters**

Figure [5.1](#page-10-3) shows the interfaces required by Firewall from other Functional Clusters

11 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

«use» «use»

«aapInternal» TCP/IP Stack

Operating System

«aapPortInterface,aapAPI» EventReporter

«aapFunctionalCluster» Intrusion Detection System Manager

EventReporter The Firewall uses this interface to report standardized security events.

**Table 5.2: Interfaces required from other Functional Clusters**

12 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

*Functional Cluster Interface Purpose*

Intrusion Detection System Manager

[\[AP\\_SWS\\_Fw\\_30005\]](#page-17-3) [\[AP\\_SWS\\_Fw\\_30006\]](#page-18-0) [\[AP\\_SWS\\_Fw\\_30007\]](#page-18-1) [\[AP\\_SWS\\_Fw\\_30008\]](#page-18-2) [\[AP\\_SWS\\_Fw\\_30009\]](#page-18-3) [\[AP\\_SWS\\_Fw\\_30010\]](#page-18-4)

[\[AP\\_SWS\\_Fw\\_30015\]](#page-21-1) [\[AP\\_SWS\\_Fw\\_30016\]](#page-21-2) [\[AP\\_SWS\\_Fw\\_30017\]](#page-21-3) [\[AP\\_SWS\\_Fw\\_30018\]](#page-22-1) [\[AP\\_SWS\\_Fw\\_30019\]](#page-22-2) [\[AP\\_SWS\\_Fw\\_30020\]](#page-22-3) [\[AP\\_SWS\\_Fw\\_30021\]](#page-22-4) [\[AP\\_SWS\\_Fw\\_30022\]](#page-23-1) [\[AP\\_SWS\\_Fw\\_30023\]](#page-23-2) [\[AP\\_SWS\\_Fw\\_30024\]](#page-23-3) [\[AP\\_SWS\\_Fw\\_30025\]](#page-24-3) [\[AP\\_SWS\\_Fw\\_30026\]](#page-24-4)

[\[AP\\_SWS\\_Fw\\_31001\]](#page-16-2) [\[AP\\_SWS\\_Fw\\_31002\]](#page-17-5)

[\[AP\\_SWS\\_Fw\\_40008\]](#page-27-1) [\[AP\\_SWS\\_Fw\\_40009\]](#page-27-2) [\[AP\\_SWS\\_Fw\\_40010\]](#page-27-3) [\[AP\\_SWS\\_Fw\\_40011\]](#page-27-4) [\[AP\\_SWS\\_Fw\\_40012\]](#page-27-5) [\[AP\\_SWS\\_Fw\\_80001\]](#page-42-2) [\[AP\\_SWS\\_Fw\\_81002\]](#page-43-2) [\[AP\\_SWS\\_Fw\\_82001\]](#page-43-3) [\[AP\\_SWS\\_Fw\\_82002\]](#page-44-0) [\[AP\\_SWS\\_Fw\\_82003\]](#page-44-1) [\[AP\\_SWS\\_Fw\\_82004\]](#page-45-0) [\[AP\\_SWS\\_Fw\\_82005\]](#page-45-1) [\[AP\\_SWS\\_Fw\\_82006\]](#page-45-2) [\[AP\\_SWS\\_Fw\\_82007\]](#page-46-0)

[\[AP\\_SWS\\_Fw\\_60003\]](#page-36-1) [\[AP\\_SWS\\_Fw\\_60004\]](#page-36-2) [\[AP\\_SWS\\_Fw\\_60005\]](#page-37-0) [\[AP\\_SWS\\_Fw\\_60006\]](#page-37-1) [\[AP\\_SWS\\_Fw\\_60007\]](#page-37-2) [\[AP\\_SWS\\_Fw\\_60008\]](#page-38-0) [\[AP\\_SWS\\_Fw\\_60009\]](#page-38-1) [\[AP\\_SWS\\_Fw\\_60010\]](#page-38-2) [\[AP\\_SWS\\_Fw\\_60011\]](#page-38-3) [\[AP\\_SWS\\_Fw\\_60012\]](#page-38-4) [\[AP\\_SWS\\_Fw\\_60013\]](#page-38-5) [\[AP\\_SWS\\_Fw\\_60014\]](#page-39-0) [\[AP\\_SWS\\_Fw\\_60015\]](#page-39-1) [\[AP\\_SWS\\_Fw\\_60016\]](#page-39-2) [\[AP\\_SWS\\_Fw\\_60017\]](#page-39-3) [\[AP\\_SWS\\_Fw\\_60018\]](#page-39-4) [\[AP\\_SWS\\_Fw\\_60019\]](#page-40-3) [\[AP\\_SWS\\_Fw\\_60020\]](#page-31-1) [\[AP\\_SWS\\_Fw\\_60021\]](#page-31-2) [\[AP\\_SWS\\_Fw\\_60022\]](#page-32-0) [\[AP\\_SWS\\_Fw\\_60023\]](#page-32-1) [\[AP\\_SWS\\_Fw\\_60024\]](#page-32-2) [\[AP\\_SWS\\_Fw\\_60025\]](#page-33-0) [\[AP\\_SWS\\_Fw\\_60026\]](#page-33-1) [\[AP\\_SWS\\_Fw\\_60027\]](#page-33-2) [\[AP\\_SWS\\_Fw\\_60028\]](#page-34-1) [\[AP\\_SWS\\_Fw\\_60029\]](#page-34-2) [\[AP\\_SWS\\_Fw\\_60030\]](#page-35-0) [\[AP\\_SWS\\_Fw\\_60031\]](#page-35-1) [\[AP\\_SWS\\_Fw\\_61000\]](#page-30-1)

[\[AP\\_SWS\\_Fw\\_83005\]](#page-49-1) [\[AP\\_SWS\\_Fw\\_83007\]](#page-49-2) [\[AP\\_SWS\\_Fw\\_83008\]](#page-50-0) [\[AP\\_SWS\\_Fw\\_83009\]](#page-50-1) [\[AP\\_SWS\\_Fw\\_83010\]](#page-50-2) [\[AP\\_SWS\\_Fw\\_83011\]](#page-51-0)

[\[AP\\_SWS\\_Fw\\_83011\]](#page-51-0) [\[AP\\_SWS\\_Fw\\_83012\]](#page-51-1)

[\[AP\\_SWS\\_Fw\\_30011\]](#page-19-1)

[\[AP\\_SWS\\_Fw\\_30014\]](#page-20-4)

[\[AP\\_SWS\\_Fw\\_40003\]](#page-25-2)

[\[AP\\_SWS\\_Fw\\_82008\]](#page-46-1)

[\[AP\\_SWS\\_Fw\\_83012\]](#page-51-1)

The following tables reference the requirements specified in [\[2\]](#page-7-3) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

<span id="page-12-2"></span>**[FO\_RS\_Fw\_00001]** Stateless filtering of network traffic [\[AP\\_SWS\\_Fw\\_30003\]](#page-17-1) [\[AP\\_SWS\\_Fw\\_30004\]](#page-17-2)

<span id="page-12-3"></span>**[FO\_RS\_Fw\_00002]** Stateful filtering of network traffic [\[AP\\_SWS\\_Fw\\_30012\]](#page-20-2) [\[AP\\_SWS\\_Fw\\_30013\]](#page-20-3)

<span id="page-12-5"></span>**[FO\_RS\_Fw\_00004]** Allow list and block list configuration [\[AP\\_SWS\\_Fw\\_40001\]](#page-25-0) [\[AP\\_SWS\\_Fw\\_40002\]](#page-25-1)

<span id="page-12-1"></span>**[FO\_RS\_Fw\_00005]** Rule-Based filtering of network traffic [\[AP\\_SWS\\_Fw\\_30001\]](#page-16-1) [\[AP\\_SWS\\_Fw\\_30002\]](#page-17-4)

<span id="page-12-7"></span><span id="page-12-6"></span>**[FO\_RS\_Fw\_00006]** Rate Limiting [\[AP\\_SWS\\_Fw\\_40004\]](#page-26-2) [\[AP\\_SWS\\_Fw\\_40005\]](#page-26-3) **[FO\_RS\_Fw\_00007]** State-dependent Filtering [\[AP\\_SWS\\_Fw\\_40006\]](#page-26-4) [\[AP\\_SWS\\_Fw\\_40007\]](#page-27-0)

<span id="page-12-9"></span>**[FO\_RS\_Fw\_00008]** Raising of security Alerts [\[AP\\_SWS\\_Fw\\_60001\]](#page-31-0) [\[AP\\_SWS\\_Fw\\_60002\]](#page-34-0)

<span id="page-12-10"></span><span id="page-12-8"></span>**[FO\_RS\_Fw\_00010]** Initialization of the Firewall [\[AP\\_SWS\\_Fw\\_00001\]](#page-29-5) [\[AP\\_SWS\\_Fw\\_00002\]](#page-29-6) **[RS\_AP\_00120]** Method and Function names [\[AP\\_SWS\\_Fw\\_83002\]](#page-47-3) [\[AP\\_SWS\\_Fw\\_83003\]](#page-48-2)

<span id="page-12-11"></span>**[RS\_AP\_00121]** Parameter names [\[AP\\_SWS\\_Fw\\_83003\]](#page-48-2) [\[AP\\_SWS\\_Fw\\_83005\]](#page-49-1)

5

13 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-4"></span>**[FO\_RS\_Fw\_00003]** Deep Packet Inspection of network traffic

[\[AP\\_SWS\\_Fw\\_83004\]](#page-48-3) [\[AP\\_SWS\\_Fw\\_83006\]](#page-49-3)

[\[AP\\_SWS\\_Fw\\_83004\]](#page-48-3) [\[AP\\_SWS\\_Fw\\_83006\]](#page-49-3)

[\[AP\\_SWS\\_Fw\\_81001\]](#page-42-3) [\[AP\\_SWS\\_Fw\\_83001\]](#page-47-4) [\[AP\\_SWS\\_Fw\\_83002\]](#page-47-3) [\[AP\\_SWS\\_Fw\\_83003\]](#page-48-2) [\[AP\\_SWS\\_Fw\\_83004\]](#page-48-3) [\[AP\\_SWS\\_Fw\\_83005\]](#page-49-1) [\[AP\\_SWS\\_Fw\\_83006\]](#page-49-3) [\[AP\\_SWS\\_Fw\\_83007\]](#page-49-2) [\[AP\\_SWS\\_Fw\\_83008\]](#page-50-0) [\[AP\\_SWS\\_Fw\\_83009\]](#page-50-1) [\[AP\\_SWS\\_Fw\\_83010\]](#page-50-2) [\[AP\\_SWS\\_Fw\\_83011\]](#page-51-0)

[\[AP\\_SWS\\_Fw\\_83005\]](#page-49-1) [\[AP\\_SWS\\_Fw\\_83007\]](#page-49-2) [\[AP\\_SWS\\_Fw\\_83008\]](#page-50-0) [\[AP\\_SWS\\_Fw\\_83009\]](#page-50-1) [\[AP\\_SWS\\_Fw\\_83010\]](#page-50-2) [\[AP\\_SWS\\_Fw\\_83011\]](#page-51-0)

[\[AP\\_SWS\\_Fw\\_83012\]](#page-51-1)

4

<span id="page-13-1"></span>**[RS\_AP\_00122]** Type names [\[AP\\_SWS\\_Fw\\_81001\]](#page-42-3) [\[AP\\_SWS\\_Fw\\_83001\]](#page-47-4)

<span id="page-13-2"></span>**[RS\_AP\_00127]** Usage of ara::core types [\[AP\\_SWS\\_Fw\\_81001\]](#page-42-3) [\[AP\\_SWS\\_Fw\\_83001\]](#page-47-4)

<span id="page-13-3"></span>**[RS\_AP\_00132]** noexcept behavior of API functions [\[AP\\_SWS\\_Fw\\_83002\]](#page-47-3) [\[AP\\_SWS\\_Fw\\_83003\]](#page-48-2)

**Table 6.1: Requirements Tracing**

14 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**Requirement Description Satisfied by**

represent a rich and modern programming environment

<span id="page-13-0"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform shall

<span id="page-14-0"></span>**7 Functional specification**

case), the firewall carries out a default action.

Network packet

Network packet pattern

Network packet pattern

The [FC Firewall](#page-5-3) serves as a management cluster that abstracts the underlying firewall engine and configures it according to the firewall filter rules provided by the manifests. The actual filtering of the network traffic is carried out by the firewall engine, which can be realized in different ways on different levels, e.g. by inspecting traffic within the TCP/IP stack provided by the operating system, by leveraging hardware inspection capabilities and performing the inspection on hardware level or by inspecting different aspects on different layers and perform deep packet inspection at higher level closer to the application, for instance. The functional cluster firewall does not mandate a specific solution but lets the implementer choose the best solution for their use-case.

The general behaviour of a firewall can be described as follows: The [FC Firewall](#page-5-3) manages a list of expected network packet patterns, where each pattern is associated with a respective action (e.g. allow or block the network packet). The combination of network packet pattern and action is called a [FirewallRule](#page-56-0). For every network packet that passes the network stack (ingress and egress), the firewall compares the network packet against the list of patterns. In case of a pattern match, the firewall carries out the action associated with the pattern. If no pattern matches (no-match

#1 Network packet pattern Firewall action

#2 Firewall action

Pattern match

#3 Firewall action

**Figure 7.1: Pattern matching mechanism**

15 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

Pattern no-match

Default Firewall action

<span id="page-14-1"></span>**7.1 Architecture Overview**

Firewall State

application

The [FirewallRule](#page-56-0)s are deployed to the Machine via the Machine Manifest. The [FC Firewall](#page-5-3) uses these [FirewallRule](#page-56-0)s to configure the underlying firewall engine. The [FirewallRule](#page-56-0)s are generally static, but the [FC Firewall](#page-5-3) offers a mechanism to dynamically enable/disable [FirewallRule](#page-56-0)s during runtime: The [FC Fire](#page-5-3)[wall](#page-5-3) offers an API to set the [Firewall State](#page-5-4) to allow for dynamic firewall behaviour based on the current vehicle state (e.g. driving, parking, in a diagnostic session). More details can be found in Section [7.3.3.](#page-26-1) Furthermore, the [FC Firewall](#page-5-3) supports also the intrusion detection system by raising security events. The architecture of the FC

> Provides firewall configuration

**Figure 7.2: Architecture of the FC Firewall**

• Sec. [7.2](#page-16-0) describes the network packet inspection, i.e. the pattern-matching part

• Sec. [7.3](#page-24-1) describes the filtering aspect of the Firewall, i.e. which actions to carry out in case of a pattern match. This section also contains the use-cases of rate

• Sec. [7.4](#page-28-0) describes the management of Firewall rules, i.e., how to add/re-

16 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

Firewall can hence be represented as

Machine Manifest Filter rule Filter rule Filter rule

This chapter is structured as follows:

of the FirewallRules

• Sec. [7.5](#page-28-1) describes the lifecycle of the FC Firewall

limiting and filtering based on the vehicle state

move/change rules and (de-)activate rules during runtime

• Sec. [7.6.1](#page-29-4) describes the security events raised by the Firewall

AUTOSAR AP R24-11

FC Firewall

IdsM OEM

Configures firewall engine

Raise SEvs

Firewall Engine

The [FC Firewall](#page-5-3) manages a list of firewall rules, which consist of an expected network packet pattern and actions to be carried out in case of a pattern match. The firewall rules are modeled as [FirewallRule](#page-56-0)s in the AUTOSAR methodology. For every network packet that passes the network stack, the firewall compares the network packet with all configured expected patterns and carries out the action associated with the [FirewallRule](#page-56-0) in case of a pattern match. The [FirewallRule](#page-56-0)s are ordered based on the Metamodel configuration and the firewall shall iterate through the [Fire-](#page-56-0)

dThe firewall shall inspect every network packet and compare it against the ordered list of expected patterns defined in [FirewallRule](#page-56-0)s. In case of a pattern match, the firewall stops with the comparison against the expected patterns and carries out the

• **Stateless filtering:** Inspection of field values (e.g. header fields) and comparison

• **Stateful filtering:** Filtering on specific aspects of the stateful nature of the underlying protocol (e.g. allowed state transitions, number of open connections)

• **Deep packet inspection:** Inspection of application layer protocols (e.g. SOME/IP, DDS, DoIP). This can also include generic inspection of the network

The firewall performs the inspection on the complete network packet. Hence, the pattern description is comprised of expected patterns for different protocols. This is modeled by individual configuration parts for every OSI Layer ([DataLinkLayerRule](#page-54-1), [NetworkLayerRule](#page-61-0), [TransportLayerRule](#page-65-0) etc.) that are aggregated by [Fire-](#page-56-0)

dFor ingress traffic, only [FirewallRule](#page-56-0)s that are referenced by [Firewall-](#page-57-0)[RuleProps](#page-57-0).[matchingIngressRule](#page-57-1) shall be considered for network traffic inspec-

17 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

The possible actions in case of a pattern match are described in Sec. [7.3.](#page-24-1)

[wallRule](#page-56-0)s in the configured order until the first pattern match.

<span id="page-16-0"></span>**7.2 Network packet inspection**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00005](#page-12-1)

action associated with the matching rule.c

against statically defined values

[wallRule](#page-56-0)s in the AUTOSAR Metamodel.

*Upstream requirements:* [FO\\_RS\\_Fw\\_00005](#page-12-1)

<span id="page-16-2"></span>**[AP\_SWS\_Fw\_31001]**

tion.c

The firewall supports different filtering mechanisms:

packet payload based on offset and expected value

<span id="page-16-1"></span>**[AP\_SWS\_Fw\_30001]**

<span id="page-17-5"></span>**[AP\_SWS\_Fw\_31002]**

<span id="page-17-4"></span>**[AP\_SWS\_Fw\_30002]**

<span id="page-17-1"></span>**[AP\_SWS\_Fw\_30003]**

<span id="page-17-2"></span>**[AP\_SWS\_Fw\_30004]**

is considered a no-matchc

<span id="page-17-3"></span>**[AP\_SWS\_Fw\_30005]**

tion.c

*Upstream requirements:* [FO\\_RS\\_Fw\\_00005](#page-12-1)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00005](#page-12-1)

ate a match for their respective protocol.c

to OSI layer 4 and compares them against expected values.

<span id="page-17-0"></span>**7.2.1 Stateless packet inspection**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

[erRule](#page-65-0) is considered a no-matchc

[Rule](#page-54-1) is considered a no-matchc

dFor egress traffic, only [FirewallRule](#page-56-0)s that are referenced by [Firewall-](#page-57-0)[RuleProps](#page-57-0).[matchingEgressRule](#page-57-2) shall be considered for network traffic inspec-

dA [FirewallRule](#page-56-0) is considered a match if all aggregated [DataLinkLayer-](#page-54-1)[Rule](#page-54-1)s, [NetworkLayerRule](#page-61-0)s, [TransportLayerRule](#page-65-0)s, [SomeipProtocolRule](#page-62-0)s, [SomeipSdRule](#page-63-0)s, [DdsRule](#page-55-0)s, [DoIpRule](#page-55-1)s and [PayloadBytePatternRule](#page-61-1)s gener-

For stateless packet inspection, the firewall inspects the network protocol headers up

dThe firewall shall compare the expected values defined in [DataLinkLayerRule](#page-54-1) of every FirewallRule against the header fields in the network packet. If all values match, the [DataLinkLayerRule](#page-54-1) is considered a match. Otherwise the [DataLinkLayer-](#page-54-1)

dThe firewall shall compare the expected values defined in [NetworkLayerRule](#page-61-0) of every FirewallRule against the header fields in the network packet. If all values match, the [NetworkLayerRule](#page-61-0) is considered a match. Otherwise the [NetworkLayerRule](#page-61-0)

dThe firewall shall compare the expected values defined in [TransportLayerRule](#page-65-0) of every FirewallRule against the header fields in the network packet. If all values match, the [TransportLayerRule](#page-65-0) is considered a match. Otherwise the [TransportLay-](#page-65-0)

18 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

The firewall shall only inspect the parameters that were configured within a [Fire](#page-56-0)[wallRule](#page-56-0). Parameters that are available within the Metamodel but are not configured

In some cases, it is useful to not limit the expected pattern to specific values, but to also allow for values to be in a specific range. Ranges can either be defined by subnets (e.g. for MAC and IP addresses) or by defining the minimal and maximal value of the

dIf a [DataLinkLayerRule](#page-54-1) defines a subnet by means of [DataLinkLayerRule](#page-54-1)[.](#page-54-2) [sourceMacAddressMask](#page-54-2) or [DataLinkLayerRule](#page-54-1).[destinationMacAddress-](#page-54-3)[Mask](#page-54-3), all addresses within the network packet that fall within this subnet are considered

dIf an [Ipv4Rule](#page-58-0) defines a subnet by means of [Ipv4Rule](#page-58-0).[sourceNetworkMask](#page-59-0) or [Ipv4Rule](#page-58-0).[destinationNetworkMask](#page-58-1), all addresses within the network packet that

dIf an [Ipv6Rule](#page-59-1) defines a subnet by means of [Ipv6Rule](#page-59-1).[sourceNetworkMask](#page-60-0) or [Ipv6Rule](#page-59-1).[destinationNetworkMask](#page-59-2), all addresses within the network packet that

dIf an [Ipv4Rule](#page-58-0) defines a range by means of [Ipv4Rule](#page-58-0).[ttlMin](#page-59-3) and [Ipv4Rule](#page-58-0)[.](#page-59-4) [ttlMax](#page-59-4), all values within the network packet that fall within this range (including the

dIf a [TransportLayerRule](#page-65-0) defines a range by means of [TransportLayer-](#page-65-0)[Rule](#page-65-0).[minSourcePortNumber](#page-65-1) and [TransportLayerRule](#page-65-0).[maxSourcePortNum](#page-65-2)[ber](#page-65-2) or by means of [TransportLayerRule](#page-65-0).[minDestinationPortNumber](#page-65-3) and [TransportLayerRule](#page-65-0).[maxDestinationPortNumber](#page-65-4), all values within the network packet that fall within this range (including the minimal and maximal value) are

19 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

fall within this subnet are considered a match for this [Ipv4Rule](#page-58-0)c

fall within this subnet are considered a match for this [Ipv6Rule](#page-59-1)c

minimal and maximal value) are considered a match for this [Ipv4Rule](#page-58-0)c

shall be ignored.

parameter (e.g. for ports).

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

a match for this [DataLinkLayerRule](#page-54-1)c

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

considered a match for this [TransportLayerRule](#page-65-0)c

<span id="page-18-0"></span>**[AP\_SWS\_Fw\_30006]**

<span id="page-18-1"></span>**[AP\_SWS\_Fw\_30007]**

<span id="page-18-2"></span>**[AP\_SWS\_Fw\_30008]**

<span id="page-18-3"></span>**[AP\_SWS\_Fw\_30009]**

<span id="page-18-4"></span>**[AP\_SWS\_Fw\_30010]**

The firewall shall also be able to verify if the checksum of the respective protocol is

dIf [Ipv4Rule](#page-58-0).[checksumVerification](#page-58-2), [IcmpRule](#page-58-3).[checksumVerification](#page-58-4) or [TransportLayerRule](#page-65-0).[checksumVerification](#page-65-5) is set to true, the firewall shall check if the checksum field for the respective protocol is available in the network packet. If the checksum is available, the respective [Ipv4Rule](#page-58-0), [IcmpRule](#page-58-3) or [TransportLay-](#page-65-0)

For stateless packet inspection, the [FC Firewall](#page-5-3) natively supports the modeled protocols Ethernet, IPv4, IPv6, ICMP, TCP and UDP. Additional protocols can be added

**EtherType inspection:** Many protocols can already be identified on data link layer by means of the EtherType (as defined in IEEE 802.3 [\[6\]](#page-7-7)). These protocols can therefore be blocked by the [FC Firewall](#page-5-3) by configuring [DataLinkLayerRule](#page-54-1).[ether-](#page-54-4)[Type](#page-54-4) within a [FirewallRule](#page-56-0). Examples for protocols that can be identified based on

valid.

<span id="page-19-1"></span>**[AP\_SWS\_Fw\_30011]**

by two mechanisms:

*Upstream requirements:* [FO\\_RS\\_Fw\\_00001](#page-12-2)

<span id="page-19-0"></span>**7.2.1.1 Inspection of not modeled protocols**

0x0806 Address Resolution protocol over IPv4 (ARP)

Elimination for Reliability)

0x88F7 Precision Time Protocol (PTP) over IEEE 802.3 Ethernet

0xF1C1 Redundancy Tag (as defined in IEEE 802.1CB Frame Replication and

**Table 7.1: EtherType examples**

**Generic inspection based on byte pattern:** The [FC Firewall](#page-5-3) supports generic inspection of network packets based on expected byte-values at given offsets. This feature is specified in Sec. [7.2.3.4](#page-24-0) and allows for detailed inspection of protocols that

20 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

are not modeled within the [FC Firewall](#page-5-3) as well as inspection of payload data.

0x22EA Stream Reservation Protocol (SRP) 0x22F0 Audio Video Transport Protocol (AVTP)

[erRule](#page-65-0) is considered a match.c

EtherTypes can be found in Table [7.1.](#page-0-0)

*EtherType Protocol*

0x88E5 MACsec

In stateful packet inspection, the [FC Firewall](#page-5-3) takes into account the stateful nature of TCP and performs additional checks to identify timeouts, limit the number of open

dIf the parameter [TcpRule](#page-65-6).[timeoutCheck](#page-65-7) is set, the firewall shall store the time of the latest network packet for the respective communication peer. If the time between the latest and current network packet is smaller than the value of [TcpRule](#page-65-6).[time-](#page-65-7)

dIf the parameter [TcpRule](#page-65-6).[numberOfParallelTcpSessions](#page-65-8) is set, the firewall shall keep track of the number of open TCP connections. If a network packet wants to open a new TCP session and the number of open TCP sessions including the newly opened TCP session is smaller than [TcpRule](#page-65-6).[numberOfParallelTcpSessions](#page-65-8),

dIf the parameter [TcpRule](#page-65-6).[stateManagementBasedOnTcpFlags](#page-65-9) is set to true, the firewall shall check whether the network packet wants to perform an allowed TCP state transition according to RFC 793. If this state transition is allowed, the [TcpRule](#page-65-6) is

The firewall also supports inspection of application layer protocols to perform deep packet inspection of network packets. To this end, the firewall supports deep packet

21 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

connections and perform checks against the TCP statemachine.

<span id="page-20-0"></span>**7.2.2 Stateful packet inspection**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00002](#page-12-3)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00002](#page-12-3)

the [TcpRule](#page-65-6) is considered a match.c

*Upstream requirements:* [FO\\_RS\\_Fw\\_00002](#page-12-3)

[outCheck](#page-65-7), the [TcpRule](#page-65-6) is considered a match.c

<span id="page-20-2"></span>**[AP\_SWS\_Fw\_30012]**

<span id="page-20-3"></span>**[AP\_SWS\_Fw\_30013]**

<span id="page-20-4"></span>**[AP\_SWS\_Fw\_30014]**

considered a match.c

• [DDS](#page-6-2)

• [DoIP](#page-6-3)

<span id="page-20-1"></span>**7.2.3 Deep packet inspection**

inspection of the following protocols:

• [SOME/IP](#page-6-1) (including SOME/IP-SD)

• Generic deep packet inspection

For [SOME/IP](#page-6-1) [\[7\]](#page-7-8) the inspection focuses on the [SOME/IP](#page-6-1) header fields. The header fields also include service-specific information like Service ID, Method ID etc., so the deep packet inspection of [SOME/IP](#page-6-1) packets can be used to perform access control to

It is possible that multiple [SOME/IP](#page-6-1) messages are transported within one TCP frame. Within the [FC Firewall](#page-5-3) metamodel, every [FirewallRule](#page-56-0) can aggregate at most one [SOME/IP](#page-6-1) message. If a network packet contains more than one [SOME/IP](#page-6-1) message, the [FC Firewall](#page-5-3) has thus to check that for every [SOME/IP](#page-6-1) message within the

dIf the network packet to be inspected contains one or multiple [SOME/IP](#page-6-1) messages, the [FC Firewall](#page-5-3) shall find the subset of [FirewallRule](#page-56-0)s, where the respective [DataLinkLayerRule](#page-54-1), [NetworkLayerRule](#page-61-0) and [TransportLayerRule](#page-65-0) have pro-

dFor this subset, the [FC Firewall](#page-5-3) shall compare their expected values against the [SOME/IP](#page-6-1) header fields of the [SOME/IP](#page-6-1) messages in the network packet. If all values match and if for all [FirewallRule](#page-56-0)s the [FirewallRuleProps](#page-57-0).[action](#page-57-3) from the referenced [FirewallRuleProps](#page-57-0) is the same, the respective [FirewallRule](#page-56-0)s are

Additionally, the [FC Firewall](#page-5-3) supports length verification, i.e. to check whether the TCP payload length matches the combined length of all included [SOME/IP](#page-6-1) messages

dIf the parameter [SomeipProtocolRule](#page-62-0).[lengthVerification](#page-62-1) is set to true, the firewall shall compare the TCP payload size with the cumulative length of all included [SOME/IP](#page-6-1) messages. If both values match, the [SomeipProtocolRule](#page-62-0) is considered

The [FC Firewall](#page-5-3) also supports inspection of the [SOME/IP](#page-6-1) service discovery protocol [\[8\]](#page-7-9). Similar to regular [SOME/IP](#page-6-1) inspection, it is also possible to group multiple SOME/IP-SD messages within one network packet. Hence, the [FC Firewall](#page-5-3) implements a similar logic to inspect network packets with multiple SOME/IP-SD messages.

22 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

a match. Otherwise the [SomeipProtocolRule](#page-62-0) is considered a no-matchc

<span id="page-21-0"></span>**7.2.3.1 SOME/IP**

individual services.

<span id="page-21-1"></span>**[AP\_SWS\_Fw\_30015]**

<span id="page-21-2"></span>**[AP\_SWS\_Fw\_30016]**

considered to be matches.c

<span id="page-21-3"></span>**[AP\_SWS\_Fw\_30017]**

network packet a valid [FirewallRule](#page-56-0) exists.

vided a match and a [SomeipProtocolRule](#page-62-0) is aggregated.c

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

<span id="page-22-1"></span>**[AP\_SWS\_Fw\_30018]**

<span id="page-22-2"></span>**[AP\_SWS\_Fw\_30019]**

<span id="page-22-3"></span>**[AP\_SWS\_Fw\_30020]**

considered a no-matchc

<span id="page-22-4"></span>**[AP\_SWS\_Fw\_30021]**

<span id="page-22-0"></span>**7.2.3.2 DDS**

match

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

considered a match for this [SomeipSdRule](#page-63-0)c

are considered to be matches.c

provided a match and a [SomeipSdRule](#page-63-0) is aggregated.c

dIf the network packet to be inspected contains one or multiple SOME/IP-SD messages, the [FC Firewall](#page-5-3) shall find the subset of [FirewallRule](#page-56-0)s, where the respective [DataLinkLayerRule](#page-54-1), [NetworkLayerRule](#page-61-0) and [TransportLayerRule](#page-65-0) have

dFor this subset, the [FC Firewall](#page-5-3) shall compare their expected values against the SOME/IP-SD header fields of the SOME/IP-SD messages in the network packet. If all values match and if for all [FirewallRule](#page-56-0)s the [FirewallRuleProps](#page-57-0).[action](#page-57-3) from the referenced [FirewallRuleProps](#page-57-0) is the same, the respective [FirewallRule](#page-56-0)s

dIf a [SomeipSdRule](#page-63-0) is aggregated in a [FirewallRule](#page-56-0), the firewall shall compare the [SOME/IP](#page-6-1) header fields of all SOME/IP-SD messages within the network packet against the default values defined in PRS\_SOMEIPServiceDiscoveryProtocol [\[8\]](#page-7-9). If all values match, the [SomeipSdRule](#page-63-0) is considered a match. Otherwise the [SomeipSdRule](#page-63-0) is

Similar to the stateless network packet inspection on lower layers, it is also possible to define ranges of allowed values by using minimal and maximal values. In case such a range is defined, all values from the network packet that fall within this range are a

dIf a [SomeipSdRule](#page-63-0) defines a range by means of [SomeipSdRule](#page-63-0).[minMinorVer](#page-63-1)[sion](#page-63-1) and [SomeipSdRule](#page-63-0).[maxMinorVersion](#page-63-2) or by means of [SomeipSdRule](#page-63-0).[min-](#page-63-3)[MajorVersion](#page-63-3) and [SomeipSdRule](#page-63-0).[maxMajorVersion](#page-63-4), all values within the network packet that fall within this range (including the minimal and maximal value) are

Deep packet inspection of DDS messages is based on the DDS Interoperability Wire Protocol ([DDS-RTPS](#page-6-4) [\[9\]](#page-7-10)), which specifies the representation of DDS messages within

23 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

network packets: [DDS-RTPS](#page-6-4) defines a packet format that consists of a RTPS header and multiple RTPS submessages that can be accumulated within one RTPS message. Additionally, DDS allows also for multiple RTPS messages within one TCP or UDP packet. In analogy to [SOME/IP](#page-6-1), the [FC Firewall](#page-5-3) allows only the configuration of a single RTPS header and submessage within a [FirewallRule](#page-56-0) and the [FC Firewall](#page-5-3)

dIf the network packet to be inspected contains one or multiple DDSI-RTPS messages, the [FC Firewall](#page-5-3) shall find the subset of [FirewallRule](#page-56-0)s, where the respective [DataLinkLayerRule](#page-54-1), [NetworkLayerRule](#page-61-0) and [TransportLayerRule](#page-65-0) have pro-

dFor this subset, the [FC Firewall](#page-5-3) shall compare their expected values against the fields of the DDS-RTPS messages and submessages in the network packet. If all values match and if for all [FirewallRule](#page-56-0)s the [FirewallRuleProps](#page-57-0).[action](#page-57-3) from the referenced [FirewallRuleProps](#page-57-0) is the same, the respective [FirewallRule](#page-56-0)s

The [FC Firewall](#page-5-3) supports deep packet inspection of [DoIP](#page-6-3) messages [\[10\]](#page-7-11), where the firewall inspects the [DoIP](#page-6-3) header as well as parts of the payload (DoIP source/destination address, UDS services). The [FC Firewall](#page-5-3) does not, however, perform deep packet inspection of the UDS protocol, i.e., inspection on the level of individual DIDs, RIDs etc. Nevertheless, these kind of checks are still possible to implement by means

dThe firewall shall compare the expected values defined in [DoIpRule](#page-55-1) of every [Fire](#page-56-0)[wallRule](#page-56-0) against the [DoIP](#page-6-3) header fields in the network packet. If all values match, the [DoIpRule](#page-55-1) is considered a match. Otherwise the [DoIpRule](#page-55-1) is considered a no-

Similar to the stateless network packet inspection on lower layers, it is also possible to define ranges of allowed values by using minimal and maximal values. In case such

24 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

of the generic inspection feature described in Sec. [7.2.3.4.](#page-24-0)

has hence to compare the network packet against all configured RTPS rules.

<span id="page-23-1"></span>**[AP\_SWS\_Fw\_30022]**

<span id="page-23-2"></span>**[AP\_SWS\_Fw\_30023]**

<span id="page-23-0"></span>**7.2.3.3 DoIP**

<span id="page-23-3"></span>**[AP\_SWS\_Fw\_30024]**

matchc

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

are considered to be matches.c

vided a match and a [DdsRule](#page-55-0) is aggregated.c

a range is defined, all values from the network packet that fall within this range are a

dIf a [DoIpRule](#page-55-1) defines a range by means of [DoIpRule](#page-55-1).[sourceMinAddress](#page-56-1) and [DoIpRule](#page-55-1).[sourceMaxAddress](#page-56-2) or by means of [DoIpRule](#page-55-1).[destinationMinAd](#page-56-3)[dress](#page-56-3) and [DoIpRule](#page-55-1).[destinationMaxAddress](#page-56-4), all values within the network packet that fall within this range (including the minimal and maximal value) are con-

The [FC Firewall](#page-5-3) allows for generic inspection of the network packets (e.g. to perform payload inspection or to inspect protocols that are not natively supported by the firewall). To this end, every [FirewallRule](#page-56-0) can aggregate multiple [Payload-](#page-61-1)[BytePatternRule](#page-61-1)s, which specify the expected byte values at a specific offset within

dThe firewall shall compare the expected values defined in the [PayloadBytePat](#page-61-1)[ternRule](#page-61-1)s of every [FirewallRule](#page-56-0) against the values at the specified offsets in the network packet. If all values match, the [PayloadBytePatternRule](#page-61-1)s are considered

After describing the rule-based network packet inspection process based on patternmatching in chapter [7.2,](#page-16-0) this chapter specifies the associated filtering mechanisms supported by the [FC Firewall](#page-5-3). Section [7.3.1](#page-24-2) describes the pattern-matching-based filtering approach using [Allowlist](#page-5-5)s and [Blocklist](#page-5-6)s, section [7.3.2](#page-26-0) specifies the rate limiting feature of the [FC Firewall](#page-5-3) and section [7.3.3](#page-26-1) outlines the state-dependent

Firewalls can generally be categorized into two groups: [Allowlist](#page-5-5) and [Blocklist](#page-5-6) firewalls. In an [Allowlist](#page-5-5) firewall, all network traffic that is allowed to pass the firewall

25 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

filtering mechanism based on configurable [Firewall State](#page-5-4)s.

match

<span id="page-24-3"></span>**[AP\_SWS\_Fw\_30025]**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

sidered a match for this [DoIpRule](#page-55-1)c

<span id="page-24-0"></span>**7.2.3.4 Generic inspection**

the network packet.

matches.c

<span id="page-24-4"></span>**[AP\_SWS\_Fw\_30026]**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00003](#page-12-4)

<span id="page-24-1"></span>**7.3 Network packet filtering**

<span id="page-24-2"></span>**7.3.1 Allowlists and Blocklists**

is specified (i.e. patterns are defined), all network packets without a matching pattern are blocked. [Blocklist](#page-5-6) firewalls implement the inverse approach: Only explicitly defined network packets are blocked, whereas traffic without a matching pattern is

The action to be carried out in the case of a match of a [FirewallRule](#page-56-0) is defined by the parameter [FirewallRuleProps](#page-57-0).[action](#page-57-3) in the referenced [Firewall-](#page-57-0)

dIf a [FirewallRule](#page-56-0) is a match and [FirewallRuleProps](#page-57-0).[action](#page-57-3) in the referenced [FirewallRuleProps](#page-57-0) is set to allow, the firewall shall allow the network packet to

dIf a [FirewallRule](#page-56-0) is a match and [FirewallRuleProps](#page-57-0).[action](#page-57-3) in the referenced

In addition, it has to be defined how the Firewall shall behave in the case that no

dIf no [FirewallRule](#page-56-0) matches the network packet, the firewall shall drop the network packet if [StateDependentFirewall](#page-64-0).[defaultAction](#page-64-1) is set to block and let it pass

The [FC Firewall](#page-5-3) allows also for mixed Allow-/Blocklist Firewalls: it is possible to define [FirewallRule](#page-56-0)s that block a network packet upon a pattern match together with [FirewallRule](#page-56-0)s that allow a network packet to pass upon a pattern match. This seems redundant at first, since network packets that provide no match are caught by the Firewalls default behaviour, but there is one specific reason for this design: The explicit definition of network packet patterns allows for the usage of the pattern matching algorithm, which in turn allows for a dedicated mapping of IDS security events

26 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

[FirewallRuleProps](#page-57-0) is set to block, the firewall shall drop the network packetc

allowed to pass the firewall.

<span id="page-25-0"></span>**[AP\_SWS\_Fw\_40001]**

<span id="page-25-1"></span>**[AP\_SWS\_Fw\_40002]**

<span id="page-25-2"></span>**[AP\_SWS\_Fw\_40003]**

if it is set to allow.c

*Upstream requirements:* [FO\\_RS\\_Fw\\_00004](#page-12-5)

continue its flow within the network stackc

*Upstream requirements:* [FO\\_RS\\_Fw\\_00004](#page-12-5)

[FirewallRule](#page-56-0) generated a match:

*Upstream requirements:* [FO\\_RS\\_Fw\\_00004](#page-12-5)

for these network packets. See Sec. [7.6.1](#page-29-4) for more details.

[RuleProps](#page-57-0).

The firewall supports rate limiting based on the pattern matching algorithm to identify off-frequency cyclic messages, that can be caused by, e.g., a man-in-the-middle attack or a faulty ECU. To realize this, the [FC Firewall](#page-5-3) implements the leaky bucket

dIf the parameters [FirewallRule](#page-56-0).[bucketSize](#page-56-5) and [FirewallRule](#page-56-0).[refillAm](#page-57-4)[ount](#page-57-4) are configured for a [FirewallRule](#page-56-0), the [FC Firewall](#page-5-3) shall keep track of the number of pattern matches by means of a leaky bucket algorithm, where [Firewall-](#page-56-0)[Rule](#page-56-0).[refillAmount](#page-57-4) defines the decrement rate of the leaky bucket algorithm and

dIn the case of a pattern match and if the leaky bucket counter is bigger than [Fire-](#page-56-0)

The in-vehicle traffic can strongly depend on the vehicle's situation (e.g. driving, parking, in a diagnostic session etc.), which also renders the expected network packets to be different depending on the current vehicle state. The [FC Firewall](#page-5-3) supports this use-case by being state-dependent: [FirewallRule](#page-56-0)s can be associated with specific [Firewall State](#page-5-4)s, that are pre-configured on a project-specific basis by the integrator and that can be managed by a user application. Within the AUTOSAR Meta Model, this feature is realized by [StateDependentFirewall](#page-64-0)s that aggregate a set of [FirewallRule](#page-56-0)s. Only one of the [StateDependentFirewall](#page-64-0)s can be active, which means that only the [FirewallRule](#page-56-0)s associated with that [StateDependent-](#page-64-0)

dThe [FC Firewall](#page-5-3) shall ensure that only one [StateDependentFirewall](#page-64-0) is ac-

27 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

[wallRule](#page-56-0).[bucketSize](#page-56-5), the firewall shall drop the network packet.c

algorithm, which is also supported on HW side by some products.

the counter is increased by one for every pattern matchc

<span id="page-26-0"></span>**7.3.2 Rate limiting**

<span id="page-26-2"></span>**[AP\_SWS\_Fw\_40004]**

<span id="page-26-3"></span>**[AP\_SWS\_Fw\_40005]**

[Firewall](#page-64-0) are active

<span id="page-26-4"></span>**[AP\_SWS\_Fw\_40006]**

tivec

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00006](#page-12-6)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00006](#page-12-6)

<span id="page-26-1"></span>**7.3.3 State dependent filtering**

<span id="page-27-0"></span>**[AP\_SWS\_Fw\_40007]**

shall be ignoredc

<span id="page-27-1"></span>**[AP\_SWS\_Fw\_40008]**

<span id="page-27-2"></span>**[AP\_SWS\_Fw\_40009]**

<span id="page-27-3"></span>**[AP\_SWS\_Fw\_40010]**

<span id="page-27-4"></span>**[AP\_SWS\_Fw\_40011]**

<span id="page-27-5"></span>**[AP\_SWS\_Fw\_40012]**

[tionGroup](#page-60-3).c

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

dOnly the [FirewallRule](#page-56-0)s referenced by the currently active [StateDependent-](#page-64-0)[Firewall](#page-64-0) shall be taken into account for the network packet inspection. [Firewall-](#page-56-0)[Rule](#page-56-0)s that are not referenced by the currently active [StateDependentFirewall](#page-64-0)

dFor no-match cases, the [StateDependentFirewall](#page-64-0).[defaultAction](#page-64-1) defined in

The [FC Firewall](#page-5-3) provides the [ara::fw::FirewallStateSwitchInterface](#page-43-4)

dIf a [ModeDeclaration](#page-60-1) is reported to the [FC Firewall](#page-5-3) by means of [ara::fw::](#page-46-2) [FirewallStateSwitchInterface::SwitchFirewallState](#page-46-2), the referenced

dIf a [ModeDeclaration](#page-60-1) is reported to the [FC Firewall](#page-5-3) by means of [ara::](#page-46-2) [fw::FirewallStateSwitchInterface::SwitchFirewallState](#page-46-2) and the referenced [StateDependentFirewall](#page-64-0) is empty (i.e. not configured or no [Firewall-](#page-57-0)[RuleProps](#page-57-0) aggregated), the [FC Firewall](#page-5-3) shall keep the currently active [StateDe](#page-64-0)[pendentFirewall](#page-64-0) and return ara::fw::FirewallStateSwitchInterface::

dIf no [ModeDeclaration](#page-60-1) has been reported to the [FC Firewall](#page-5-3), the [FC Fire](#page-5-3)[wall](#page-5-3) shall consider the [StateDependentFirewall](#page-64-0) as active where the referenced [ModeDeclaration](#page-60-1) is referenced as [initialMode](#page-60-2) by the [ModeDeclara-](#page-60-3)

dIf the [ara::fw::FirewallStateSwitchInterface::SwitchFire](#page-46-2)[wallState](#page-46-2) API is called and the [FC Firewall](#page-5-3) has lost the connection

28 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

the currently active [StateDependentFirewall](#page-64-0) shall be usedc

API to switch the currently active [StateDependentFirewall](#page-64-0).

[StateDependentFirewall](#page-64-0) shall be considered as active.c

SwitchFirewallState.kServiceNotAvailable.c

to the daemon that runs the firewall engine, the [FC Firewall](#page-5-3) shall return ara::fw::FirewallStateSwitchInterface::SwitchFirewall-

After their initial deployment, the [FirewallRule](#page-56-0)s need to be managed to address certain changes within the lifetime of the vehicle, e.g. newly deployed applications that should be added to the [Allowlist](#page-5-5) or changes in the threat landscape that would require specific network packets to be blocked. While the first example can be thoroughly planned and rolled out over a longer time, the latter one might be more pressing, e.g. if an attacker is currently attacking the vehicle, a newly added block rule could help mitigating the attack. The [FC Firewall](#page-5-3) supports two ways of managing [Firewall-](#page-56-0)[Rule](#page-56-0)s: By performing an OTA update or by (de-)activating [FirewallRule](#page-56-0)s during

The [FC Firewall](#page-5-3) configuration including the [FirewallRule](#page-56-0)s are deployed to the AUTOSAR Adaptive Platform by means of the respective manifests. Hence, in order to add new rules, change existing ones or remove them completely, the firewall configuration can be updated by means of an OTA update using [UCM](#page-6-5). This is the preferred way of adding new rules that account for newly deployed applications, for instance, that require a new allow rule. Since these applications are also installed using [UCM](#page-6-5), it is recommended to add the changed firewall configuration to the vehicle update campaign.

As an alternative way, the [FC Firewall](#page-5-3) also offers an interface that allows to dynamically activate or deactivate [FirewallRule](#page-56-0)s during runtime. This interface can be used by an Intrusion Prevention System to manage the available [FirewallRule](#page-56-0)s, e.g. to block malicious communication by activating a block rule or deactivating an allow rule. The interface can only be used to manage already configured firewall rules,

For this release, only the management mechanism via [UCM](#page-6-5) is supported. The management mechanisms for (de-)activating individual rules during runtime is not supported

Using ara::core::Initialize and ara::core::Deinitialize, the applica-

Applications are expected not to call any API of the [FC Firewall](#page-5-3) before ara::

29 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

new rules can only be deployed using the OTA mechanism described above.

State.kServiceNotAvailable.c

<span id="page-28-0"></span>**7.4 Firewall Rule Management**

runtime (not supported in this release).

<span id="page-28-1"></span>**7.5 Functional cluster life-cycle**

tion can initialize and deinitialize the [FC Firewall](#page-5-3).

core::Initialize or after ara::core::Deinitialize.

for this release.

<span id="page-29-0"></span>**7.5.1 Startup**

<span id="page-29-5"></span>**[AP\_SWS\_Fw\_00001]**

with applications.c

<span id="page-29-1"></span>**7.5.2 Shutdown**

<span id="page-29-6"></span>**[AP\_SWS\_Fw\_00002]**

<span id="page-29-2"></span>**7.5.3 Daemon crash**

<span id="page-29-3"></span>**7.6 Reporting**

<span id="page-29-4"></span>**7.6.1 Security Events**

No content.

firewall.

*Upstream requirements:* [FO\\_RS\\_Fw\\_00010](#page-12-8)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00010](#page-12-8)

quired handles and free all access structures.c

IDS instance ([IdsR](#page-6-8) in the AUTOSAR IDS concept).

dWhen ara::core::Initialize is called, the [FC Firewall](#page-5-3) shall read in the manifest information and prepare the access structures necessary to communicate

Access structures may encompass the communication channel between the application process and the stack process (if there is any) or other resource required by the

dWhen ara::core::Deinitialize is called, the [FC Firewall](#page-5-3) shall close all ac-

Firewalls are a crucial part of Intrusion Detection Systems ([IDS](#page-6-6)), as they are monitoring the complete network traffic and are thus able to identify attacks within the in-vehicle network. AUTOSAR specifies the vehicle part of an [IDS](#page-6-6) within the [IdsM](#page-6-7) (IDS Manager), which aggregates and qualifies security events raised by IDS sensors and forwards them to the configured sink, either the persistent memory or the vehicle-central

The [FC Firewall](#page-5-3) supports the [IDS](#page-6-6) by acting as an IDS sensor and raising security events ([SEv](#page-6-9)s) to the [IdsM](#page-6-7). To this end, the [FC Firewall](#page-5-3) specifies a set of [SEv](#page-6-9)s (see

30 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

Sec. [7.6.1.1\)](#page-30-0) as well as conditions on when to raise them (see Sec. [7.6.1.2\)](#page-36-0).

The [IdsM](#page-6-7) specifies [SEv](#page-6-9)s to consist of a unique SEv ID and associated context data, that provides more details about the nature of the incident. The [IdsM](#page-6-7) qualifies these [SEv](#page-6-9)s by running them through a filter chain. During this process, the [IdsM](#page-6-7) can also aggregate multiple [SEv](#page-6-9)s with the same SEv IDs, where only the context data of one SEv is kept. This behaviour can cause information loss and needs to be reflected when designing the [SEv](#page-6-9)s raised by the [FC Firewall](#page-5-3) - the [SEv](#page-6-9)s need to be finegrained enough to limit information loss as much as possible while still being precise and clear in their specification. To this end, the [FC Firewall](#page-5-3) specifies a set of [SEv](#page-6-9)s

that is focusing on the individual protocols that are inspected by the firewall:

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

of open TCP connections was reached.

the DoIP protocol.

SEV\_FW\_PACKET\_BLOCKED\_TCP\_TIMEOUT A network packet was blocked due to TCP timeout. 62

transition.

data link layer.

31 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

SEV\_FW\_PACKET\_BLOCKED\_RATELIMIT A network packet was blocked due to the rate limit was reached.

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

A network packet was blocked due to a rule mismatch

<span id="page-30-1"></span>**[AP\_SWS\_Fw\_61000] Security events for firewall (AP)**

<span id="page-30-0"></span>**7.6.1.1 SEvs raised by the firewall**

*Status:* DRAFT

SEV\_FW\_PACKET\_BLOCKED\_IPV4\_

SEV\_FW\_PACKET\_BLOCKED\_IPV6\_

SEV\_FW\_PACKET\_BLOCKED\_ICMP\_

SEV\_FW\_PACKET\_BLOCKED\_TCP\_

SEV\_FW\_PACKET\_BLOCKED\_UDP\_

SEV\_FW\_PACKET\_BLOCKED\_DDS\_

SEV\_FW\_PACKET\_BLOCKED\_DOIP\_

SEV\_FW\_PACKET\_BLOCKED\_TCP\_

SEV\_FW\_PACKET\_BLOCKED\_TCP\_

SEV\_FW\_PACKET\_BLOCKED\_ DATALINKLAYER\_MISMATCH

SEV\_FW\_PACKET\_BLOCKED\_GENERIC\_

SEV\_FW\_PACKET\_BLOCKED\_SOMEIP\_

SEV\_FW\_PACKET\_BLOCKED\_SOMEIPSD\_

d

MISMATCH

MISMATCH

MISMATCH

MISMATCH

MISMATCH

MISMATCH

MISMATCH

MISMATCH

MISMATCH

MISMATCH

c

MAXCONNECTIONS

STATETRANSITION

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

AUTOSAR AP R24-11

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

<span id="page-31-0"></span>**[AP\_SWS\_Fw\_60001] Security event context data definition: SEV\_FW\_PACKET\_**

<span id="page-31-1"></span>**[AP\_SWS\_Fw\_60020] Security event context data definition: SEV\_FW\_PACKET\_**

<span id="page-31-2"></span>**[AP\_SWS\_Fw\_60021] Security event context data definition: SEV\_FW\_PACKET\_**

32 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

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

<span id="page-32-0"></span>**[AP\_SWS\_Fw\_60022] Security event context data definition: SEV\_FW\_PACKET\_**

*Description* A network packet was blocked due to a rule mismatch within the ICMP protocol.

<span id="page-32-1"></span>**[AP\_SWS\_Fw\_60023] Security event context data definition: SEV\_FW\_PACKET\_**

<span id="page-32-2"></span>**[AP\_SWS\_Fw\_60024] Security event context data definition: SEV\_FW\_PACKET\_**

33 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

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

<span id="page-33-0"></span>**[AP\_SWS\_Fw\_60025] Security event context data definition: SEV\_FW\_PACKET\_**

*Description* A network packet was blocked due to a rule mismatch in the SOME/IP protocol.

<span id="page-33-1"></span>**[AP\_SWS\_Fw\_60026] Security event context data definition: SEV\_FW\_PACKET\_**

*Description* A network packet was blocked due to a rule mismatch in the SOME/IP SD protocol.

<span id="page-33-2"></span>**[AP\_SWS\_Fw\_60027] Security event context data definition: SEV\_FW\_PACKET\_**

*Description* A network packet was blocked due to a rule mismatch in the DDS-RTPS protocol.

34 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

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

<span id="page-34-1"></span>**[AP\_SWS\_Fw\_60028] Security event context data definition: SEV\_FW\_PACKET\_**

<span id="page-34-2"></span>**[AP\_SWS\_Fw\_60029] Security event context data definition: SEV\_FW\_PACKET\_**

*Description* A network packet was blocked due to a rule mismatch on generic inspection level.

Additionally, the [FC Firewall](#page-5-3) also specifies a set of [SEv](#page-6-9)s that are focusing on the

<span id="page-34-0"></span>**[AP\_SWS\_Fw\_60002] Security event context data definition: SEV\_FW\_PACKET\_**

*Description* A network packet was blocked due to the maximal number of open TCP connections was

5

35 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**BLOCKED\_DOIP\_MISMATCH** *Status:* DRAFT

*ID* 59

*Context Data Version* 1

FirewallRuleId uint16 CompleteDOIPHeader uint8 [4]

*ID* 60

*Context Data Version* 1

FirewallRuleId uint16

**BLOCKED\_GENERIC\_MISMATCH** *Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

stateful properties of TCP connections:

**BLOCKED\_TCP\_MAXCONNECTIONS**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Status:* DRAFT

*ID* 61

*Context Data Version* 1

d

c

d

c

d

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_DOIP\_MISMATCH*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_GENERIC\_MISMATCH*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_MAXCONNECTIONS*

reached.

*Context Data Data Type Allowed Values*

*Description* A network packet was blocked due to a rule mismatch in the DoIP protocol.

4

<span id="page-35-0"></span>**[AP\_SWS\_Fw\_60030] Security event context data definition: SEV\_FW\_PACKET\_**

<span id="page-35-1"></span>**[AP\_SWS\_Fw\_60031] Security event context data definition: SEV\_FW\_PACKET\_**

Finally, a separate [SEv](#page-6-9) is defined for network packets that are dropped due to the rate

36 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_MAXCONNECTIONS*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_TIMEOUT*

*Description* A network packet was blocked due to TCP timeout.

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_STATETRANSITION*

*Context Data Data Type Allowed Values*

*Description* A network packet was blocked due to an invalid TCP state transition.

FirewallRuleId uint16 CompleteTCPHeader uint8 [24]

**BLOCKED\_TCP\_TIMEOUT** *Status:* DRAFT

*ID* 62

*Context Data Version* 1

FirewallRuleId uint16 CompleteTCPHeader uint8 [24]

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

**BLOCKED\_TCP\_STATETRANSITION**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Status:* DRAFT

*ID* 63

*Context Data Version* 1

limiting feature:

FirewallRuleId uint16

c

d

c

d

c

<span id="page-36-1"></span>**[AP\_SWS\_Fw\_60003] Security event context data definition: SEV\_FW\_PACKET\_**

With regards to the general pattern matching process, the [FC Firewall](#page-5-3) can raise [SEv](#page-6-9)s in two cases: Either the network packet does not match any [FirewallRule](#page-56-0) and the default action is performed or the network packet matches a defined [Firewall-](#page-56-0)[Rule](#page-56-0) and the respective action is performed. In this release, [SEv](#page-6-9)s are only raised in the first case, i.e. if no [FirewallRule](#page-56-0) matches. The second case will be added in a later release. In the no-match case, [SEv](#page-6-9)s make only sense when the firewall is

In this case, the [FC Firewall](#page-5-3) has to identify on which network protocol the violation occurred to raise the corresponding [SEv](#page-6-9). To this end, the [FC Firewall](#page-5-3) has to identify the rule that fits the no-matched network packet best by calculating the least distance

dIf a network packet is blocked by the default action, the [FC Firewall](#page-5-3) shall identify the network protocol that was not matching the [FirewallRule](#page-56-0)s. To this end, the [FC Firewall](#page-5-3) shall iterate over all [FirewallRule](#page-56-0)s and identify the rules for which the most succeeding protocols starting from the lowest ISO [OSI Layer](#page-5-7) and going the ISO [OSI Layer](#page-5-7) upwards are matching the network packet. The protocol on the next OSI [OSI Layer](#page-5-7) is the network protocol that is considered not to match the

37 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**BLOCKED\_RATELIMIT**

*ID* 64

*Context Data Version* 1

<span id="page-36-0"></span>**7.6.1.2 Raising SEvs**

as follows:

<span id="page-36-2"></span>**[AP\_SWS\_Fw\_60004]**

[FirewallRule](#page-56-0)s.c

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

The following example illustrates the mechanism

FirewallRuleId uint16 MAC\_Address uint8 [6]

d

c

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_RATELIMIT*

*Context Data Data Type Allowed Values*

*Description* A network packet was blocked due to the rate limit was reached.

configured to block unspecified network packets as default action.

**SOME/IP** *Service ID*

**Protocol** *Field*

<span id="page-37-0"></span>**[AP\_SWS\_Fw\_60005]**

<span id="page-37-1"></span>**[AP\_SWS\_Fw\_60006]**

<span id="page-37-2"></span>**[AP\_SWS\_Fw\_60007]**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

**IP**  *IP addr* **TCP** *Port*

Network Packet 1.2.3.4 1000 0xABCD FW Rule #1 1.2.3.4 1000 0x1234 FW Rule #2 1.2.3.4 1000 0x3456 FW Rule #3 1.2.3.4 2000 0x5678 FW Rule #4 5.6.7.8 3000 0x5678 FW Rule #5 5.6.7.8 3000 0xABCD

**Figure 7.3: SEV protocol matching process**

The incoming network packet matches none of the defined rules, so the default action applies here. The network packet matches the [Ipv4Rule](#page-58-0) and [TcpRule](#page-65-6) for rule number 1 and 2, only [Ipv4Rule](#page-58-0) for rule number 3 and only [SomeipProtocolRule](#page-62-0) for rule number 5. Rule 1 and 2 have the most succeeding matching ISO [OSI Layer](#page-5-7)s starting from the lowest network layer (in contrast to Rule 5, for example, that has a match on SOME/IP layer but no matches on lower layers.). The rule mismatch is hence

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-56-0)s is Ethernet, the [FC Firewall](#page-5-3) shall raise the [SEv](#page-6-9)

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-56-0)s is IPv4, the [FC Firewall](#page-5-3) shall raise the [SEv](#page-6-9)

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-56-0)s is IPv6, the [FC Firewall](#page-5-3) shall raise the [SEv](#page-6-9)

38 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

occurring on the SOME/IP layer and a [SEv](#page-6-9) shall be raised for this protocol.

SEV\_FW\_PACKET\_BLOCKED\_DATALINKLAYER\_MISMATCH to the [IdsM](#page-6-7).c

SEV\_FW\_PACKET\_BLOCKED\_IPV4\_MISMATCH to the [IdsM](#page-6-7).c

SEV\_FW\_PACKET\_BLOCKED\_IPV6\_MISMATCH to the [IdsM](#page-6-7).c

<span id="page-38-0"></span>**[AP\_SWS\_Fw\_60008]**

<span id="page-38-1"></span>**[AP\_SWS\_Fw\_60009]**

<span id="page-38-2"></span>**[AP\_SWS\_Fw\_60010]**

<span id="page-38-3"></span>**[AP\_SWS\_Fw\_60011]**

<span id="page-38-4"></span>**[AP\_SWS\_Fw\_60012]**

<span id="page-38-5"></span>**[AP\_SWS\_Fw\_60013]**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-56-0)s is ICMP, the [FC Firewall](#page-5-3) shall raise the [SEv](#page-6-9)

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-56-0)s is TCP, the [FC Firewall](#page-5-3) shall raise the [SEv](#page-6-9)

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-56-0)s is UDP, the [FC Firewall](#page-5-3) shall raise the [SEv](#page-6-9)

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-56-0)s is SOME/IP, the [FC Firewall](#page-5-3) shall raise the [SEv](#page-6-9)

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-56-0)s is SOME/IP-SD, the [FC Firewall](#page-5-3) shall raise the

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-56-0)s is DDS, the [FC Firewall](#page-5-3) shall raise the [SEv](#page-6-9)

39 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

[SEv](#page-6-9) SEV\_FW\_PACKET\_BLOCKED\_SOMEIPSD\_MISMATCH to the [IdsM](#page-6-7).c

SEV\_FW\_PACKET\_BLOCKED\_ICMP\_MISMATCH to the [IdsM](#page-6-7).c

SEV\_FW\_PACKET\_BLOCKED\_TCP\_MISMATCH to the [IdsM](#page-6-7).c

SEV\_FW\_PACKET\_BLOCKED\_UDP\_MISMATCH to the [IdsM](#page-6-7).c

SEV\_FW\_PACKET\_BLOCKED\_SOMEIP\_MISMATCH to the [IdsM](#page-6-7).c

SEV\_FW\_PACKET\_BLOCKED\_DDS\_MISMATCH to the [IdsM](#page-6-7).c

<span id="page-39-0"></span>**[AP\_SWS\_Fw\_60014]**

<span id="page-39-1"></span>**[AP\_SWS\_Fw\_60015]**

<span id="page-39-2"></span>**[AP\_SWS\_Fw\_60016]**

<span id="page-39-3"></span>**[AP\_SWS\_Fw\_60017]**

<span id="page-39-4"></span>**[AP\_SWS\_Fw\_60018]**

in Sec. [7.3.2](#page-26-0)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

dIf a network packet is blocked by the default action and the network protocol that was not matching the [FirewallRule](#page-56-0)s is DoIP, the [FC Firewall](#page-5-3) shall raise the [SEv](#page-6-9)

dIf a network packet is blocked by the default action and no network protocol that was not matching the [FirewallRule](#page-56-0)s could be identified (e.g. because there was a mismatch in the payload using a [PayloadBytePatternRule](#page-61-1)), the [FC Firewall](#page-5-3) shall raise the [SEv](#page-6-9) SEV\_FW\_PACKET\_BLOCKED\_GENERIC\_MISMATCH to the [IdsM](#page-6-7).c

In addition to pattern mismatches, the [FC Firewall](#page-5-3) shall also raise [SEv](#page-6-9)s for network

dIf a network packet is blocked due to the maximum number of connections reached (described in [\[AP\\_SWS\\_Fw\\_30013\]](#page-20-3)), the [FC Firewall](#page-5-3) shall raise the [SEv](#page-6-9)

dIf a network packet is blocked due to the TCP timeout filter described in [\[AP\\_SWS\\_Fw\\_30011\]](#page-19-1), the [FC Firewall](#page-5-3) shall raise the [SEv](#page-6-9)

dIf a network packet is blocked due to the TCP state transition filter described in [\[AP\\_SWS\\_Fw\\_30014\]](#page-20-4), the [FC Firewall](#page-5-3) shall raise the [SEv](#page-6-9)

Finally, network packets can also be dropped due to the rate limiting feature described

40 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

SEV\_FW\_PACKET\_BLOCKED\_TCP\_STATETRANSITION to the [IdsM](#page-6-7).c

SEV\_FW\_PACKET\_BLOCKED\_TCP\_MAXCONNECTIONS to the [IdsM](#page-6-7).c

SEV\_FW\_PACKET\_BLOCKED\_DOIP\_MISMATCH to the [IdsM](#page-6-7).c

packets that have been blocked due to the stateful nature of TCP

SEV\_FW\_PACKET\_BLOCKED\_TCP\_TIMEOUT to the [IdsM](#page-6-7).c

<span id="page-40-3"></span>**[AP\_SWS\_Fw\_60019]**

<span id="page-40-0"></span>**7.6.2 Log Messages**

<span id="page-40-1"></span>**7.6.3 Violation Messages**

<span id="page-40-2"></span>**7.6.4 Production Errors**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00008](#page-12-9)

SEV\_FW\_PACKET\_BLOCKED\_RATELIMIT to the [IdsM](#page-6-7).c

Currently the FC Firewall does not produce Log Messages.

Currently the FC Firewall has not defined any Violation Messages.

Currently the FC Firewall does not have defined Production Errors.

41 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

dIf a network packet is blocked due to the rate limiting feature described in [\[AP\\_SWS\\_Fw\\_40005\]](#page-26-3), the [FC Firewall](#page-5-3) shall raise the [SEv](#page-6-9)

This chapter provides a reference of the APIs defined by this functional cluster. The API is described in the following chapters in tables. Table [8.1](#page-0-0) explains the content that

*Kind:* Defines the kind of the declaration that this API table describes. The following values are

• function (Declaration of a member or non-member function)

*Scope:* Defines the scope that may be a namespace (in case of a class or non-member function) or a

*Exception Safety:* Defines whether a function is exception-safe, not exception safe or conditionally exception safe

*Errors:* Error type (0..\*) List of defined error codes that may be returned by the function with

**Table 8.1: Explanation of an API table**

42 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

*Thread Safety:* Defines whether a function is thread-safe, not thread-safe, or conditional according to [SWS\_CORE\_13200] and [SWS\_CORE\_13202]

Defines the forwarding header file to be included according to [SWS\_CORE\_90001]

Template parameter(s) used to parametrize the template

their recoverability class defined in [RS\_AP\_00160]. APIs can be extended with vendor-specific error codes. These are not part of

Parameter(s) that are passed to the function

Parameter(s) that are returned to the caller

the AUTOSAR SWS specifications

<span id="page-41-0"></span>**8 API specification**

is described in such an API table.

*Forwarding Header*

*Symbol:* Entity name

*Syntax:* Description of C++ syntax *Template Param:* Template parameter

*Parameters (in):* Parameter declaration

*Parameters (out):* Parameter declaration

(0..\*)

(0..\*)

(0..\*)

*Description:* Brief description of the function

*File:*

supported:

• class (Declaration of a class)

• struct (Declaration of a structure) • type alias (Declaration of a type alias) • enumeration (Declaration of an enumeration)

• variable (Declaration of a variable) *Header File:* Defines the header file to be included according to [SWS\_CORE\_90001]

class declaration (in case of a member)

*Return Value:* Return type Type of the value that the function returns

*Exceptions:* List of exceptions that may be thrown from the function

*Violations:* List of violations that may occur in the function

<span id="page-42-0"></span>**8.1 API Header Files**

*Kind:* Header File

d

*Example:*

c

d

c

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Syntax:* ara/fw/states[/{<fwssi-sn>}.](#page-42-4)h

...

<span id="page-42-1"></span>**8.2 API Common Data Types**

*Kind:* enumeration

*Symbol:* [{<fwssi-sn>}](#page-42-5) *Underlying type:* std::uint32\_t

<span id="page-42-2"></span>**[AP\_SWS\_Fw\_80001] File name, includes and multiple inclusion guard**

*Description:* For each modeled [FirewallStateSwitchInterface](#page-57-5) a header file shall be generated

<span id="page-42-3"></span>**[AP\_SWS\_Fw\_81001] Definition of API enum ara::fw::states::[{<fwssi-sn>}](#page-42-5)**

// File=ara/fw/states/{<fwssi-sn>}.h #ifndef ARA\_FW\_STATES\_STATE\_H\_ #define ARA\_FW\_STATES\_STATE\_H\_

#endif // ARA\_FW\_STATES\_STATE\_H\_

<span id="page-42-5"></span>*Upstream requirements:* [RS\\_AP\\_00130,](#page-13-0) [RS\\_AP\\_00122,](#page-13-1) [RS\\_AP\\_00127](#page-13-2)

*Syntax:* enum class [{<fwssi-sn>}](#page-42-5) : std::uint32\_t {...};

*Description:* Defines the firewall states for the [ara::fw::FirewallStateSwitchInterface](#page-43-4)

*Descriptors:* [{<fw-state-list>}](#page-42-6) *Shown as "..." in Syntax*. The list of enumerations (firewall states)

applied.

43 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-42-6"></span>for the [FirewallStateSwitchInterface](#page-57-5). For each firewall state in [{<fw-state-list>}](#page-42-6), [\[AP\\_SWS\\_Fw\\_81002\]](#page-43-2) shall be

*Header file:* #include "ara/fw/states/[{<fwssi-sn>}](#page-42-5).h" *Forwarding header file:* #include "ara/fw/states/[{<fwssi-sn>}](#page-42-5)\_fwd.h"

*Scope:* namespace ara::fw::states

*Values:* [{<fw-state-list>}](#page-42-6) --

placed around the whole header file as per [SWS\_CORE\_90002]. *Descriptors:* [{<fwssi-sn>}](#page-42-4) The file name as given by [FirewallStateSwitchInterface](#page-57-5)[.](#page-62-2) [shortName](#page-62-2)

<span id="page-42-4"></span>according to this directory and path/file name convention - a multiple inclusion guard shall be

The firewall state enumerator symbol name as given by

[<fw-state-value>}](#page-43-6) value for the enumerator.

[ModeDeclaration](#page-60-1). [value](#page-60-4). If omitted, there shall be no [{](#page-43-6)

<span id="page-43-6"></span>[ModeDeclaration](#page-60-1). [shortName](#page-62-2).

[{<fw-state-value>}](#page-43-6) The firewall state enumerator value as given by

<span id="page-43-2"></span>**[AP\_SWS\_Fw\_81002] Definition of API variable ara::fw::states::[{<symbol-fw-](#page-43-5)**

*Description:* For each enumeration in [{<fw-state-list>}](#page-42-6) in [\[AP\\_SWS\\_Fw\\_81001\]](#page-42-3) there shall exist a

enum class MyFwIfStates : std::uint32\_t {

<span id="page-43-3"></span>**[AP\_SWS\_Fw\_82001] Definition of API class ara::fw::FirewallStateSwitchInter-**

<span id="page-43-4"></span>class FirewallStateSwitchInterface final {...}; 5

44 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**[state>}](#page-43-5)**

*Descriptors:*

*Example:*

c

**face**

d

d

<span id="page-43-5"></span>*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Symbol:* [{<symbol-fw-state>}](#page-43-5)

[}](#page-43-5)

};

<span id="page-43-7"></span><span id="page-43-1"></span>**8.3.1 FirewallStateSwitchInterface**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Header file:* #include "ara/fw/firewall\_state.h" *Forwarding header file:* #include "ara/fw/fw\_fwd.h" *Scope:* namespace ara::fw *Symbol:* FirewallStateSwitchInterface *Syntax:* template <typename EnumT>

*Header file:* #include "ara/fw/states/{<fwssi-sn>}.h" *Scope:* namespace ara::fw::states

*Syntax:* [{<symbol-fw-state>}](#page-43-5) = [{<fw-state-value>};](#page-43-6)

C++ enumerator declaration. [{<symbol-fw-state>](#page-43-5)

kDefaultState = 0, kDrivingState = 1, kDiagnosticState = 2,

*Kind:* variable

*Type:* --

<span id="page-43-0"></span>**8.3 API Reference**

*Kind:* class

4

<span id="page-44-0"></span>**[AP\_SWS\_Fw\_82002] Definition of API function ara::fw::FirewallStateSwitchIn-**

*Syntax:* explicit FirewallStateSwitchInterface (const ara::core::Instance

<span id="page-44-1"></span>**[AP\_SWS\_Fw\_82003] Definition of API function ara::fw::FirewallStateSwitchIn-**

45 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

[FirewallStateSwitchInterface](#page-57-5).

*Description:* Interface to switch between firewall states, i.e., between different sets of firewall filter rules.

*Template param:* typename EnumT An enum type that contains a list of firewall states

**terface::FirewallStateSwitchInterface** *Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Header file:* #include "ara/fw/firewall\_state.h"

**terface::~FirewallStateSwitchInterface** *Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Header file:* #include "ara/fw/firewall\_state.h"

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-43-4)

*Description:* Construct from an ara::core::InstanceSpecifier

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-43-4) *Syntax:* ~FirewallStateSwitchInterface () noexcept;

Specifier &instance) noexcept; *Parameters (in):* instance Instance specifier of the Port typed with

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe *Description:* Destructor

c

d

c

d

c

<span id="page-45-0"></span>**[AP\_SWS\_Fw\_82004] Definition of API function ara::fw::FirewallStateSwitchIn-**

*Syntax:* FirewallStateSwitchInterface (const FirewallStateSwitchInterface

<span id="page-45-1"></span>**[AP\_SWS\_Fw\_82005] Definition of API function ara::fw::FirewallStateSwitchIn-**

*Syntax:* [FirewallStateSwitchInterface](#page-43-4) & operator= (const [FirewallStateSwitch](#page-43-4)

<span id="page-45-2"></span>**[AP\_SWS\_Fw\_82006] Definition of API function ara::fw::FirewallStateSwitchIn-**

*Syntax:* FirewallStateSwitchInterface (FirewallStateSwitchInterface &&se)

*Parameters (in):* se The [ara::fw::FirewallStateSwitchInterface](#page-43-4) object to be moved.

46 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**terface::FirewallStateSwitchInterface** *Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Header file:* #include "ara/fw/firewall\_state.h"

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Header file:* #include "ara/fw/firewall\_state.h"

*Description:* Copy assignment constructor

**terface::FirewallStateSwitchInterface** *Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Header file:* #include "ara/fw/firewall\_state.h"

noexcept;

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-43-4)

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-43-4)

[Interface](#page-43-4) &se)=delete;

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-43-4)

&se)=delete;

*Kind:* function

**terface::operator=**

*Kind:* function

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined *Description:* Move constructor

*Description:* Copy constructor

d

c

d

c

d

c

The moved [ara::fw::FirewallStateSwitchInterface](#page-43-4)

<span id="page-46-0"></span>**[AP\_SWS\_Fw\_82007] Definition of API function ara::fw::FirewallStateSwitchIn-**

*Syntax:* [FirewallStateSwitchInterface](#page-43-4) & operator= [\(FirewallStateSwitchInterface](#page-43-4)

*Parameters (in):* se The [ara::fw::FirewallStateSwitchInterface](#page-43-4) object to be moved.

object.

<span id="page-46-1"></span>**[AP\_SWS\_Fw\_82008] Definition of API function ara::fw::FirewallStateSwitchIn-**

*Syntax:* ara::core::Future< void > SwitchFirewallState (EnumT firewallState)

*Return value:* ara::core::Future< void > Void if state switch was successful, otherwise it returns one of the

switched

rule-sets

47 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

ara::fw::FwErrc::kService no\_rollback\_semantics

errors specified below

rollback\_semantics

NotAvailable Communication to Firewall daemon is broken, i.e. state is not

StateDependentFirewall This firewallState is not used by any StateDependentFirewall

**terface::operator=**

*Kind:* function

d

c

d

*Errors:*

c

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Header file:* #include "ara/fw/firewall\_state.h"

*Return value:* FirewallStateSwitch

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

**terface::SwitchFirewallState**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-43-4)

&&se) noexcept;

Interface &

*Description:* Move assignment constructor

*Upstream requirements:* [FO\\_RS\\_Fw\\_00007](#page-12-7)

*Header file:* #include "ara/fw/firewall\_state.h"

*Description:* Switch between firewall states

<span id="page-46-2"></span>noexcept;

*Scope:* [class ara::fw::FirewallStateSwitchInterface](#page-43-4)

*Parameters (in):* firewallState The FirewallState to be set.

ara::fw::FwErrc::kInvalid

<span id="page-47-0"></span>**8.3.2 FirewallErrorDomain**

*Kind:* enumeration

*Symbol:* FwErrc

*Header file:* #include "ara/fw/fw\_error\_domain.h"

*Underlying type:* ara::core::ErrorDomain::CodeType

Firewall= 2

kInvalidStateDependent

*Description:* Defines the error codes for the [ara::fw::FwErrorDomain](#page-49-4)

*Upstream requirements:* [RS\\_AP\\_00120,](#page-12-10) [RS\\_AP\\_00130,](#page-13-0) [RS\\_AP\\_00132](#page-13-3)

*Description:* Returns a reference to the [ara::fw::FwErrorDomain](#page-49-4) object

*Forwarding header file:* #include "ara/fw/fw\_fwd.h" *Scope:* namespace ara::fw

<span id="page-47-2"></span>**8.3.2.2 ara::fw::GetFwErrorDomain**

*Header file:* #include "ara/fw/fw\_error\_domain.h"

Domain &

*Scope:* namespace ara::fw

*Return value:* const ara::core::Error

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Kind:* function

<span id="page-47-4"></span>**[AP\_SWS\_Fw\_83001] Definition of API enum ara::fw::FwErrc** *Upstream requirements:* [RS\\_AP\\_00130,](#page-13-0) [RS\\_AP\\_00122,](#page-13-1) [RS\\_AP\\_00127](#page-13-2)

*Syntax:* enum class FwErrc : ara::core::ErrorDomain::CodeType {...};

switched

rule-sets

<span id="page-47-3"></span>**[AP\_SWS\_Fw\_83002] Definition of API function ara::fw::GetFwErrorDomain**

*Syntax:* constexpr const ara::core::ErrorDomain & GetFwErrorDomain () noexcept;

48 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-47-5"></span>kServiceNotAvailable= 1 Communication to Firewall daemon is broken, i.e. state is not

This firewallState is not used by any StateDependentFirewall

Reference to the [ara::fw::FwErrorDomain](#page-49-4) object

<span id="page-47-1"></span>**8.3.2.1 ara::fw::FwErrc**

d

*Values:*

c

d

c

<span id="page-48-0"></span>**8.3.2.3 ara::fw::MakeErrorCode overload for ara::fw::GetFwErrorDomain**

<span id="page-48-2"></span>**[AP\_SWS\_Fw\_83003] Definition of API function ara::fw::MakeErrorCode** *Upstream requirements:* [RS\\_AP\\_00120,](#page-12-10) [RS\\_AP\\_00121,](#page-12-11) [RS\\_AP\\_00130,](#page-13-0) [RS\\_AP\\_00132](#page-13-3)

*Syntax:* constexpr ara::core::ErrorCode MakeErrorCode [\(ara::fw::FwErrc](#page-47-5) code,

ara::core::ErrorDomain::SupportDataType data) noexcept;

data Vendor defined data associated with the error

d

c

d

c

*Kind:* function

*Header file:* #include "ara/fw/fw\_error\_domain.h"

*Parameters (in):* code Error code number.

*Description:* Creates an instance of ara::core::ErrorCode

*Return value:* ara::core::ErrorCode An ara::core::ErrorCode object.

<span id="page-48-3"></span>**[AP\_SWS\_Fw\_83004] Definition of API class ara::fw::FwException**

*Syntax:* class FwException : public ara::core::Exception {...};

49 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

*Description:* Defines a class for exceptions to be thrown by the API.

*Upstream requirements:* [RS\\_AP\\_00130,](#page-13-0) [RS\\_AP\\_00122,](#page-13-1) [RS\\_AP\\_00127](#page-13-2)

*Scope:* namespace ara::fw

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-48-1"></span>**8.3.2.4 ara::fw::FwException**

*Kind:* class

<span id="page-48-4"></span>*Symbol:* FwException *Base class:* ara::core::Exception

*Header file:* #include "ara/fw/fw\_error\_domain.h"

*Forwarding header file:* #include "ara/fw/fw\_fwd.h" *Scope:* namespace ara::fw

<span id="page-49-1"></span>**[AP\_SWS\_Fw\_83005] Definition of API function ara::fw::FwException::FwExcep-**

*Upstream requirements:* [RS\\_AP\\_00120,](#page-12-10) [RS\\_AP\\_00121,](#page-12-11) [RS\\_AP\\_00130,](#page-13-0) [RS\\_AP\\_00132](#page-13-3)

*Syntax:* explicit FwException (ara::core::ErrorCode errorCode) noexcept;

*Description:* Constructs a new [ara::fw::FwException](#page-48-4) containing an ara::core::ErrorCode

<span id="page-49-3"></span>**[AP\_SWS\_Fw\_83006] Definition of API class ara::fw::FwErrorDomain**

*Syntax:* class FwErrorDomain final : public ara::core::ErrorDomain {...};

<span id="page-49-2"></span>**[AP\_SWS\_Fw\_83007] Definition of API type ara::fw::FwErrorDomain::Errc**

5

50 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

*Upstream requirements:* [RS\\_AP\\_00130,](#page-13-0) [RS\\_AP\\_00122,](#page-13-1) [RS\\_AP\\_00127](#page-13-2)

*Unique ID:* As per [ara::fw::FwErrorDomain](#page-49-4) [SWS\_CORE\_90023] *Description:* Defines a class representing the firewall error domain.

*Upstream requirements:* [RS\\_AP\\_00120,](#page-12-10) [RS\\_AP\\_00130,](#page-13-0) [RS\\_AP\\_00132](#page-13-3)

**tion**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-49-0"></span>**8.3.2.5 ara::fw::FwErrorDomain**

*Header file:* #include "ara/fw/fw\_error\_domain.h"

*Header file:* #include "ara/fw/fw\_error\_domain.h" *Scope:* [class ara::fw::FwErrorDomain](#page-49-4)

<span id="page-49-4"></span>*Forwarding header file:* #include "ara/fw/fw\_fwd.h" *Scope:* namespace ara::fw *Symbol:* FwErrorDomain *Base class:* ara::core::ErrorDomain

*Kind:* class

*Kind:* type alias

*Header file:* #include "ara/fw/fw\_error\_domain.h" *Scope:* [class ara::fw::FwException](#page-48-4)

*Parameters (in):* errorCode The error code.

d

c

d

c

d

4

<span id="page-50-0"></span>**[AP\_SWS\_Fw\_83008] Definition of API type ara::fw::FwErrorDomain::Exception**

<span id="page-50-1"></span>**[AP\_SWS\_Fw\_83009] Definition of API function ara::fw::FwErrorDomain::FwEr-**

<span id="page-50-2"></span>**[AP\_SWS\_Fw\_83010] Definition of API function ara::fw::FwErrorDomain::Name**

*Return value:* const char \* Returns a string constant associated with the [ara::fw::](#page-49-4)

[FwErrorDomain](#page-49-4)

5

51 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

*Symbol:* Errc

*Kind:* type alias

*Symbol:* Exception

*Kind:* function

*Kind:* function

*Exception Safety:* exception safe

c

d

c

d

c

d

**rorDomain**

*Syntax:* using Errc = FwErrc;

*Description:* Alias for the error code value enumeration

*Header file:* #include "ara/fw/fw\_error\_domain.h" *Scope:* [class ara::fw::FwErrorDomain](#page-49-4)

*Syntax:* using Exception = FwException; *Description:* Alias for the exception base class

*Header file:* #include "ara/fw/fw\_error\_domain.h" *Scope:* [class ara::fw::FwErrorDomain](#page-49-4) *Syntax:* FwErrorDomain ()=delete;

*Header file:* #include "ara/fw/fw\_error\_domain.h" *Scope:* [class ara::fw::FwErrorDomain](#page-49-4)

*Upstream requirements:* [RS\\_AP\\_00120,](#page-12-10) [RS\\_AP\\_00130,](#page-13-0) [RS\\_AP\\_00132](#page-13-3)

*Upstream requirements:* [RS\\_AP\\_00120,](#page-12-10) [RS\\_AP\\_00130,](#page-13-0) [RS\\_AP\\_00132](#page-13-3)

*Description:* Constructs a new [ara::fw::FwErrorDomain](#page-49-4) object

*Upstream requirements:* [RS\\_AP\\_00120,](#page-12-10) [RS\\_AP\\_00130,](#page-13-0) [RS\\_AP\\_00132](#page-13-3)

*Syntax:* const char \* Name () const noexcept override;

4

<span id="page-51-0"></span>**[AP\_SWS\_Fw\_83011] Definition of API function ara::fw::FwErrorDo-**

*Upstream requirements:* [RS\\_AP\\_00120,](#page-12-10) [RS\\_AP\\_00121,](#page-12-11) [RS\\_AP\\_00130,](#page-13-0) [RS\\_AP\\_00132](#page-13-3)

*Syntax:* const char \* Message (CodeType errorCode) const noexcept override;

<span id="page-51-1"></span>**[AP\_SWS\_Fw\_83012] Definition of API function ara::fw::FwErrorDomain::Throw**

*Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

*Description:* Creates a new instance of [ara::fw::FwException](#page-48-4) from errorCode and throws it. As per

52 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

exceptions are disabled in the compiler toolchain.

[SWS\_CORE\_10304], this function does not participate in overload resolution when C++

*Return value:* const char \* The message associated with the errorCode

*Thread Safety:* thread-safe

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Kind:* function

*Return value:* None

*Exception Safety:* not exception safe *Thread Safety:* thread-safe

c

d

c

d

c

**AsException**

**main::Message**

*Description:* Retrieve the name of the error domain

*Header file:* #include "ara/fw/fw\_error\_domain.h" *Scope:* [class ara::fw::FwErrorDomain](#page-49-4)

*Header file:* #include "ara/fw/fw\_error\_domain.h" *Scope:* [class ara::fw::FwErrorDomain](#page-49-4)

*Parameters (in):* errorCode The error to throw.

*Parameters (in):* errorCode The error code number.

*Description:* Returns the message associated with errorCode

*Upstream requirements:* [RS\\_AP\\_00120,](#page-12-10) [RS\\_AP\\_00121,](#page-12-11) [RS\\_AP\\_00130](#page-13-0)

noexcept(false) override;

<span id="page-52-0"></span>**9 Service Interfaces**

There are no provided or required service interfaces of the FC Firewall.

53 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

The configuration structure of FC Firewall is described in TPS\_Manifest by [Adap](#page-54-5)[tiveFirewallModuleInstantiation](#page-54-5). This chapter defines default values and se-

This section defines semantic constraints for the configuration elements of the FC

<span id="page-53-3"></span>**[AP\_SWS\_Fw\_CONSTR\_00001] Configurable Namespace for Firewall** d[Fire-](#page-57-5)

54 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

[wallStateSwitchInterface](#page-57-5).[namespace](#page-62-3) shall never exist.c

This section defines the default values for attributes defined in TPS\_Manifest.

<span id="page-53-0"></span>**10 Configuration**

<span id="page-53-1"></span>**10.1 Default Values**

mantic constraints for this configuration model.

No default values defined for the FC Firewall.

<span id="page-53-2"></span>**10.2 Semantic Constraints**

Firewall defined in TPS\_Manifest.

<span id="page-54-0"></span>**A Mentioned Manifest Elements**

*Class* **AdaptiveFirewallModuleInstantiation**

**Tags:** atp.Status=candidate

*Note* Configuration of filter rules on the DataLink layer **Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by AtpClassifier*.atpFeature, Machine.moduleInstantiation *Attribute Type Mult. Kind Note*

Chapter is generated.

*Class* **DataLinkLayerRule**

*Aggregated by* [FirewallRule](#page-56-0)[.dataLinkLayerRule](#page-56-6)

*Base ARObject*

destinationMac Address

destinationMac AddressMask

sourceMac Address

sourceMac AddressMask

stateDep Firewall

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall *Note* This meta-class defines the attributes for the Firewall configuration on a specific machine.

*MultilanguageReferrable*, *NonOsModuleInstantiation*, *[Referrable](#page-62-4)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*,

<span id="page-54-1"></span>**Table A.1: AdaptiveFirewallModuleInstantiation**

<span id="page-54-4"></span>etherType PositiveInteger 0..1 attr Filter to match packets based on the EtherType field in the

vlanId PositiveInteger 0..1 attr Filter of packets with a specific VlanId.

vlanPriority PositiveInteger 0..1 attr Filter of packets with a specific Vlan priority.

**Table A.2: DataLinkLayerRule**

55 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

[StateDependentFirewall](#page-64-0) \* ref Firewall rules that are defined in a firewall state.

MacAddressString 0..1 attr Filter to match packets with the destination MAC address.

<span id="page-54-3"></span>MacAddressString 0..1 attr Filter to match packets with the destination MAC address

MacAddressString 0..1 attr Filter to match packets with the source MAC address.

<span id="page-54-2"></span>MacAddressString 0..1 attr Filter to match packets with the source MAC address

<span id="page-54-5"></span>**Tags:** atp.Status=candidate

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

the DDSI-RTPS header matches. **Tags:** atp.Status=candidate

the DDSI-RTPS header matches. **Tags:** atp.Status=candidate

ID in a DDSI-RTPS submessage matches

ID in a DDSI-RTPS submessage matches

*Class* **DdsRule**

*Base ARObject*

majorProtocol Version

minorProtocol Version

submessage Type

*Class* **DoIpRule**

*Base ARObject*

*Aggregated by* [FirewallRule](#page-56-0)[.doIpRule](#page-57-6)

*Note* Configuration of a generic firewall rule

<span id="page-55-1"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* [FirewallRule](#page-56-0)[.ddsRule](#page-56-7)

*Note* Configuration of a DDS firewall rule

<span id="page-55-0"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

appId PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the appId in the

hostId PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the hostId in the

instanceId PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the instanceId in

productId PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the productId in

readerEntityId PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the readerEntity

vendorId PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the vendorId in

writerEntityId PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the writerEntity

**Table A.3: DdsRule**

5

56 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the major

PositiveInteger 0..1 attr Filter for DDSI-RTPS messages in which the minor

PositiveInteger 0..1 attr Defines the allowed submessage type in the DDSI-RTPS message

Address is smaller or equal than destinationMaxAddress.

Address is greater or equal than destinationMinAddress.

inverseprotocolVersion in the DoIP header matches.

Address is smaller or equal than sourceMaxAddress.

Address is greater or equal than sourceMinAddress..

4

PositiveInteger 0..1 attr Filter to match DoIP messages in which the destination

PositiveInteger 0..1 attr Filter to match DoIP messages in which the destination

PositiveInteger 0..1 attr Filter to match DoIP messages in which the

payloadLength PositiveInteger 0..1 attr Filter to match DoIP messages in which the payload

protocolVersion PositiveInteger 0..1 attr Filter to match DoIP messages in which the protocol

udsService PositiveInteger 0..1 attr Filter to match DoIP messages that contain the uds

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-62-4)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-56-5"></span>bucketSize PositiveInteger 0..1 attr This attribute defines the capacity of the queue for rate

[DataLinkLayerRule](#page-54-1) 0..1 aggr Configuration of rules on the Data Link Layer

5

57 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

<span id="page-56-7"></span>ddsRule [DdsRule](#page-55-0) 0..1 aggr Configuration of firewall rules for DDS.

*Note* Firewall Rule that defines the control information in individual packets.

atp.recommendedPackage=FirewallRules

*Attribute Type Mult. Kind Note*

<span id="page-56-0"></span>**Table A.4: DoIpRule**

payloadType PositiveInteger 0..1 attr Filter to match DoIP messages in which the payloadType

PositiveInteger 0..1 attr Filter to match DoIP messages in which the source

PositiveInteger 0..1 attr Filter to match DoIP messages in which the source

Service.

**Tags:** atp.Status=candidate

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

Length in the DoIP header matches.

Version in the DoIP header matches.

*Class* **DoIpRule**

<span id="page-56-4"></span>destinationMax Address

<span id="page-56-3"></span>destinationMin Address

inverseProtocol Version

<span id="page-56-2"></span>sourceMax Address

<span id="page-56-1"></span>sourceMin Address

*Class* **FirewallRule**

**Tags:**

*Aggregated by* ARPackage.element

<span id="page-56-6"></span>dataLinkLayer Rule

atp.Status=candidate

many packets leave the queue per second (leaky-bucket

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

Discovery messages **Tags:** atp.Status=candidate

Rule is fulfilled.

[FirewallRule](#page-56-0) \* ref This element defines an egress rule expression against

<span id="page-57-1"></span>[FirewallRule](#page-56-0) \* ref This element defines an ingress rule expression against

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

which the network traffic is matched.

which the network traffic is matched.

\* aggr Configuration of generic firewall rules **Tags:** atp.Status=candidate

Algorithm).

4

[NetworkLayerRule](#page-61-0) 0..1 aggr Configuration of rules on the Network Layer

refillAmount PositiveInteger 0..1 attr This attribute defines the output rate that describes how

<span id="page-57-9"></span>someipRule [SomeipProtocolRule](#page-62-0) 0..1 aggr Configuration of firewall rules for SOME/IP messages

someipSdRule [SomeipSdRule](#page-63-0) 0..1 aggr Configuration of firewall rules for SOME/IP Service

<span id="page-57-10"></span>[TransportLayerRule](#page-65-0) 0..1 aggr Configuration of rules on the Transport Layer

<span id="page-57-0"></span>**Table A.5: FirewallRule**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=FirewallStateSwitchPortInterfaces

*Note* Firewall rule that is defined by an action that is performed if the referenced pattern matches.

<span id="page-57-3"></span>action FirewallActionEnum 0..1 attr Action that is performed by the firewall if the matching

<span id="page-57-5"></span>**Table A.6: FirewallRuleProps**

*Note* This meta-class provides the ability to implement a PortInterface for interaction with the Firewall mode.

5

58 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-57-6"></span>doIpRule [DoIpRule](#page-55-1) 0..1 aggr Configuration of firewall rules for DoIP messages

*Class* **FirewallRule**

[PayloadBytePattern](#page-61-1)

<span id="page-57-8"></span><span id="page-57-4"></span>[Rule](#page-61-1)

*Class* **FirewallRuleProps**

*Base ARObject*

<span id="page-57-2"></span>matchingEgress Rule (ordered)

matching IngressRule (ordered)

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* [StateDependentFirewall](#page-64-0)[.firewallRuleProps](#page-64-2)

*Class* **FirewallStateSwitchInterface**

atp.Status=candidate

**Tags:**

<span id="page-57-7"></span>networkLayer Rule

payloadByte PatternRule

<span id="page-57-11"></span>transportLayer Rule

\* aggr The state machine of this firewall interface. **Tags:** atp.Status=candidate

4

<span id="page-58-3"></span>**Table A.7: FirewallStateSwitchInterface**

<span id="page-58-4"></span>Boolean 0..1 attr Defines whether a Icmp header checksum verification is performed or not.

<span id="page-58-2"></span>Boolean 0..1 attr Defines whether a Ipv4 header checksum verification is performed or not.

Ip4AddressString 0..1 attr Filter to match packets with the destination IPv4 address.

<span id="page-58-1"></span>Ip4AddressString 0..1 attr Filter to match packets with the destination IPv4 address

PositiveInteger 0..1 attr Filter to match packets with a DSCP value.

5

59 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

range. The destinationIpAddress with the destination NetworkMask defines the IP address range.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

code PositiveInteger 0..1 attr Filter to match packets with the Icmp code.

type PositiveInteger 0..1 attr Filter to match packets with the Icmp type.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

<span id="page-58-0"></span>**Table A.8: IcmpRule**

*Note* Configuration of filter rules for ICMP (Internet Control Message Protocol).

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-61-2)*, *[Referrable](#page-62-4)*

*Class* **FirewallStateSwitchInterface**

Prototype

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* [Ipv4Rule](#page-58-0)[.icmpRule,](#page-59-5) [Ipv6Rule](#page-59-1)[.icmpRule](#page-60-5)

*Note* Configuration of filter rules on IPv4 level. **Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[NetworkLayerRule](#page-61-0) Aggregated by* [FirewallRule](#page-56-0)[.networkLayerRule](#page-57-7)

*Aggregated by* ARPackage.element

*Class* **IcmpRule**

*Base ARObject*

*Class* **Ipv4Rule**

firewallState Machine

checksum Verification

checksum Verification

destinationIp Address

destination NetworkMask

differentiated ServiceCode Point

4

doNotFragment Boolean 0..1 attr Filter to match packets that have the doNotFragment bit in

<span id="page-59-5"></span>icmpRule [IcmpRule](#page-58-3) 0..1 aggr Configuration of filter rules for ICMP (Internet Control

moreFragments Boolean 0..1 attr Filter to match packets that have the moreFragments flag

<span id="page-59-4"></span>ttlMax PositiveInteger 0..1 attr Filter to match packets with a maximum ttl value (TimeTo

<span id="page-59-3"></span>ttlMin PositiveInteger 0..1 attr Filter to match packets with a minimum ttl value (TimeTo

<span id="page-59-1"></span>**Table A.9: Ipv4Rule**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

flowLabel PositiveInteger 0..1 attr Filter to match packets with a defined flow label.

5

60 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

protocol PositiveInteger 0..1 attr Filter to match packets with a IP protocol number .

PositiveInteger 0..1 attr Filter to match packets with a ECN code point.

PositiveInteger 0..1 attr Filter to match packets with a minimum ipv4 header length.

Ip4AddressString 0..1 attr Filter to match packets with the source IPv4 address.

Ip4AddressString 0..1 attr Filter to match packets with the source IPv4 address

Ip6AddressString 0..1 attr Filter to match packets with the destination IPv6 address.

<span id="page-59-2"></span>Ip6AddressString 0..1 attr Filter to match packets with the destination IPv6 address

the Header set.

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

<span id="page-59-0"></span>sourceNetwork Mask

*Class* **Ipv6Rule**

destinationIp Address

destination NetworkMask

*Note* Configuration of filter rules on IPv6 level. **Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[NetworkLayerRule](#page-61-0) Aggregated by* [FirewallRule](#page-56-0)[.networkLayerRule](#page-57-7)

range. The sourceIpAddress with the sourceNetwork

generating the source code representation of this Mode

mode is active before any mode switches occurred.

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

Mask defines the IP address range. **Tags:** atp.Status=candidate

Message Protocol).

extension header.

Ip6AddressString 0..1 attr Filter to match packets with the source IPv6 address.

Ip6AddressString 0..1 attr Filter to match packets with the source IPv6 address

priority.

Declaration.

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-62-4)*, *UploadableDesignElement*,

4

hopLimit PositiveInteger 0..1 attr Filter to match packets with a minimum hop limit.

nextHeader PositiveInteger 0..1 attr Filter to match packets with a defined type of an

trafficClass PositiveInteger 0..1 attr Filter to match packets with a defined traffic class or

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Aggregated by AtpClassifier*.atpFeature, [ModeDeclarationGroup.](#page-60-3)[modeDeclaration](#page-61-3)

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified. **Tags:** atp.recommendedPackage=ModeDeclarationGroups

*Attribute Type Mult. Kind Note*

<span id="page-60-1"></span>**Table A.10: Ipv6Rule**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

<span id="page-60-3"></span>**Table A.11: ModeDeclaration**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-60-2"></span>initialMode [ModeDeclaration](#page-60-1) 0..1 ref The initial mode of the ModeDeclarationGroup. This

5

61 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-60-4"></span>value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

<span id="page-60-5"></span>icmpRule [IcmpRule](#page-58-3) 0..1 aggr Configuration of filter rules for ICMP (Internet Control

*Class* **Ipv6Rule**

sourceIp Address

<span id="page-60-0"></span>sourceNetwork Mask

*Class* **ModeDeclaration**

*[Referrable](#page-62-4)*

*Class* **ModeDeclarationGroup**

*Aggregated by* ARPackage.element

**Stereotypes:** atpSplitable; atpVariation

Declaration.variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=modeDeclaration.shortName, mode

4

<span id="page-61-0"></span>**Table A.12: ModeDeclarationGroup**

<span id="page-61-1"></span>**Table A.13: NetworkLayerRule**

*Note* Configuration of a generic firewall rule that defines the individual bytes of a message that shall match.

<span id="page-61-2"></span>**Table A.14: PayloadBytePatternRule**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-62-4) Subclasses AbstractRawDataStreamInterface*, *AbstractSynchronizedTimeBaseInterface*, ClientServerInterface,

5

62 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

*CryptoInterface*, *DataInterface*, *DiagnosticPortInterface*, [FirewallStateSwitchInterface,](#page-57-5) *IdsmAbstractPort Interface*, LogAndTraceInterface, ModeSwitchInterface, NetworkManagementPortInterface, *Persistency Interface*, *PlatformHealthManagementInterface*, ServiceInterface, *StateManagementPortInterface*,

\* aggr Configuration of bytes in the message, **Tags:** atp.Status=candidate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

<span id="page-61-3"></span>[ModeDeclaration](#page-60-1) \* aggr The ModeDeclarations collected in this ModeDeclaration Group.

**Tags:**

*Class* **ModeDeclarationGroup**

*Class NetworkLayerRule* (abstract)

*Aggregated by* [FirewallRule](#page-56-0)[.networkLayerRule](#page-57-7)

*Class* **PayloadBytePatternRule**

*Base ARObject*

*Base ARObject*

payloadByte PatternRulePart

*Subclasses* [Ipv4Rule,](#page-58-0) [Ipv6Rule](#page-59-1)

*Note* Configuration of filter rules on the Network layer **Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note* – – – – –

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Aggregated by* [FirewallRule](#page-56-0)[.payloadBytePatternRule](#page-57-8)

PayloadBytePattern

RulePart

*Class PortInterface* (abstract)

TriggerInterface

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

mode Declaration

of a hierarchical namespace applicable for the generation of code artifacts out of the definition of a ServiceInterface.

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

SOME/IP header matches. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

in the SOME/IP header matches. **Tags:** atp.Status=candidate

<span id="page-62-1"></span>Boolean 0..1 attr Defines whether length verification is performed or not.

4

<span id="page-62-4"></span>**Table A.15: PortInterface**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-62-2"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-62-0"></span>**Table A.16: Referrable**

clientId PositiveInteger 0..1 attr Filter for SOME/IP messages in which the clientId in the

majorVersion PositiveInteger 0..1 attr Filter for SOME/IP messages in which the majorVersion

5

63 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

<span id="page-62-3"></span>SymbolProps \* aggr This represents the SymbolProps used for the definition

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=namespace.shortName

*Class PortInterface* (abstract)

*Class Referrable* (abstract)

*Class* **SomeipProtocolRule**

*Aggregated by* [FirewallRule](#page-56-0)[.someipRule](#page-57-9)

*Base ARObject*

*Note* Configuration of SOME/IP firewall rules

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Base ARObject*

namespace (ordered)

shortName Fragment

length Verification

in the SOME/IP header matches. **Tags:** atp.Status=candidate

the SOME/IP header matches. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

in the SOME/IP header matches. **Tags:** atp.Status=candidate

Id in the SOME/IP header matches. **Tags:** atp.Status=candidate

Version in the SOME/IP header is smaller or equal than

Version in the SOME/IP header is smaller or equal than

Version in the SOME/IP header is greater or equal than

Version in the SOME/IP header is greater or equal than

the SOME/IP header matches. **Tags:** atp.Status=candidate

Version in the SOME/IP header matches.

InterfaceId in the SOME/IP header matches.

4

messageType PositiveInteger 0..1 attr Filter for SOME/IP messages in which the messageType

methodId PositiveInteger 0..1 attr Filter for SOME/IP messages in which the methodId in

protocolVersion PositiveInteger 0..1 attr Filter for SOME/IP messages in which the protocol

returnCode PositiveInteger 0..1 attr Filter for SOME/IP messages in which the returnCode in

<span id="page-63-0"></span>**Table A.17: SomeipProtocolRule**

entryType PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the entryType

eventGroupId PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the eventGroup

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the Major

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the Minor

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the Major

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the Minor

5

64 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

maxMajorVersion.

maxMinorVersion.

minMajorVersion.

minMinorVersion.

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

*Note* Configuration of SOME/IP Service Discovery firewall rules

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

PositiveInteger 0..1 attr Filter for SOME/IP messages in which the service

*Class* **SomeipProtocolRule**

serviceInterface

*Class* **SomeipSdRule**

*Base ARObject*

<span id="page-63-4"></span>maxMajor Version

<span id="page-63-2"></span>maxMinor Version

<span id="page-63-3"></span>minMajor Version

<span id="page-63-1"></span>minMinor Version

*Aggregated by* [FirewallRule](#page-56-0)[.someipSdRule](#page-57-10)

Id

InstanceId in the SOME/IP header matches.

InterfaceId in the SOME/IP header matches.

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

VehicleMode is not yet set. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

StateSwitchInterfaceInstanceRef

If one of the referenced ModeDeclarations is the current firewall state then the firewall rule shall be considered as

**InstanceRef implemented by:** FirewallStateInFirwall

[FirewallRuleProps](#page-57-0) \* aggr Collection of firewall rules that apply in the vehicle mode

active.

4

<span id="page-64-0"></span>**Table A.18: SomeipSdRule**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

atp.recommendedPackage=StateDependentFirewallRules

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-62-4)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-64-1"></span>defaultAction FirewallActionEnum 0..1 attr This attribute defines a defaultAction in case that the

firewallState [ModeDeclaration](#page-60-1) \* iref Reference to firewall states in which the Firewall is active.

**Table A.19: StateDependentFirewall**

65 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the service

PositiveInteger 0..1 attr Filter for SOME/IP SD messages in which the service

*Class* **SomeipSdRule**

*Class* **StateDependentFirewall**

**Tags:**

*Aggregated by* ARPackage.element

*Note* Firewall rules that are defined in a firewall state

*Attribute Type Mult. Kind Note*

atp.Status=candidate

serviceInstance

serviceInterface

<span id="page-64-2"></span>firewallRule Props (ordered)

Id

Id

Sessions that are allowed to be established.

**Tags:** atp.Status=candidate

based on TCP flags or not. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

UDP/TCP port number. **Tags:** atp.Status=candidate

UDP/TCP port number. **Tags:** atp.Status=candidate

TCP port number.

TCP port number.

*Class* **TcpRule**

<span id="page-65-8"></span>numberOf ParallelTcp Sessions

state Management BasedOnTcp Flags

*Note* Configuration of TCP filter rules.

*Base ARObject*, *[TransportLayerRule](#page-65-0) Aggregated by* [FirewallRule](#page-56-0)[.transportLayerRule](#page-57-11)

*Class TransportLayerRule* (abstract)

*Aggregated by* [FirewallRule](#page-56-0)[.transportLayerRule](#page-57-11)

*Base ARObject*

checksum Verification

maxDestination PortNumber

<span id="page-65-2"></span>maxSourcePort Number

minDestination PortNumber

<span id="page-65-1"></span>minSourcePort Number

*Subclasses* [TcpRule,](#page-65-6) UdpRule

<span id="page-65-6"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Note* Configuration of filter rules on Transport Layer level. **Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

PositiveInteger 0..1 attr This attribute defines the maximal number of TCP

<span id="page-65-9"></span>timeoutCheck PositiveInteger 0..1 attr This attribute defines the TCP Session timeout in seconds

<span id="page-65-0"></span>**Table A.20: TcpRule**

<span id="page-65-7"></span>Boolean 0..1 attr This attribute defines whether the StateManagement is

<span id="page-65-5"></span>Boolean 0..1 attr Defines whether checksum verification is performed or not.

<span id="page-65-4"></span>PositiveInteger 0..1 attr Filter to match packets with the maximum destination

PositiveInteger 0..1 attr Filter to match packets with the maximum source UDP/

<span id="page-65-3"></span>PositiveInteger 0..1 attr Filter to match packets with the minimum destination

PositiveInteger 0..1 attr Filter to match packets with the minimum source UDP/

**Table A.21: TransportLayerRule**

66 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-66-0"></span>**B Demands and constraints on Base Software**

67 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

There are currently no demands or constraints on base software.

**(normative)**

<span id="page-67-0"></span>**C Platform Extension Interfaces (normative)**

This functional cluster does not specify any Platform Extension Interface.

68 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-68-0"></span>**D Not implemented requirements**

of Firewall filter rule (de-)activation during runtime.

vides a rationale.

This chapter lists all functional requirements specified in the corresponding requirement specifications that are not implemented or violated by this specification and pro-

• **FO\_RS\_Fw\_00009:** This document does not provide specification for the feature

69 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

<span id="page-69-0"></span>**E History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**TOSAR Release R22-11**

**Number Heading**

[\[AP\\_SWS\\_Fw\\_-](#page-29-5)

[\[AP\\_SWS\\_Fw\\_-](#page-29-6)

[\[AP\\_SWS\\_Fw\\_-](#page-16-1)

[\[AP\\_SWS\\_Fw\\_-](#page-17-4)

[\[AP\\_SWS\\_Fw\\_-](#page-17-1)

[\[AP\\_SWS\\_Fw\\_-](#page-17-2)

[\[AP\\_SWS\\_Fw\\_-](#page-17-3)

[\[AP\\_SWS\\_Fw\\_-](#page-18-0)

[\[AP\\_SWS\\_Fw\\_-](#page-18-1)

[\[AP\\_SWS\\_Fw\\_-](#page-18-2)

[\[AP\\_SWS\\_Fw\\_-](#page-18-3)

[\[AP\\_SWS\\_Fw\\_-](#page-18-4)

[\[AP\\_SWS\\_Fw\\_-](#page-19-1)

[\[AP\\_SWS\\_Fw\\_-](#page-20-2)

[\[AP\\_SWS\\_Fw\\_-](#page-20-3)

[00001\]](#page-29-5)

[00002\]](#page-29-6)

[30001\]](#page-16-1)

[30002\]](#page-17-4)

[30003\]](#page-17-1)

[30004\]](#page-17-2)

[30005\]](#page-17-3)

[30006\]](#page-18-0)

[30007\]](#page-18-1)

[30008\]](#page-18-2)

[30009\]](#page-18-3)

[30010\]](#page-18-4)

[30011\]](#page-19-1)

[30012\]](#page-20-2)

[30013\]](#page-20-3)

<span id="page-69-2"></span>**E.1.1 Added Specification Items in R22-11**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-69-1"></span>**E.1 Traceable item history of this document according to AU-**

5

70 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

4

5

71 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**Number Heading**

[\[AP\\_SWS\\_Fw\\_-](#page-20-4)

[\[AP\\_SWS\\_Fw\\_-](#page-21-1)

[\[AP\\_SWS\\_Fw\\_-](#page-21-2)

[\[AP\\_SWS\\_Fw\\_-](#page-21-3)

[\[AP\\_SWS\\_Fw\\_-](#page-22-1)

[\[AP\\_SWS\\_Fw\\_-](#page-22-2)

[\[AP\\_SWS\\_Fw\\_-](#page-22-3)

[\[AP\\_SWS\\_Fw\\_-](#page-22-4)

[\[AP\\_SWS\\_Fw\\_-](#page-23-1)

[\[AP\\_SWS\\_Fw\\_-](#page-23-2)

[\[AP\\_SWS\\_Fw\\_-](#page-23-3)

[\[AP\\_SWS\\_Fw\\_-](#page-24-3)

[\[AP\\_SWS\\_Fw\\_-](#page-24-4)

[\[AP\\_SWS\\_Fw\\_-](#page-25-0)

[\[AP\\_SWS\\_Fw\\_-](#page-25-1)

[\[AP\\_SWS\\_Fw\\_-](#page-25-2)

[\[AP\\_SWS\\_Fw\\_-](#page-26-2)

[\[AP\\_SWS\\_Fw\\_-](#page-26-3)

[\[AP\\_SWS\\_Fw\\_-](#page-26-4)

[\[AP\\_SWS\\_Fw\\_-](#page-27-0)

[\[AP\\_SWS\\_Fw\\_-](#page-27-1)

[\[AP\\_SWS\\_Fw\\_-](#page-27-2)

[30014\]](#page-20-4)

[30015\]](#page-21-1)

[30016\]](#page-21-2)

[30017\]](#page-21-3)

[30018\]](#page-22-1)

[30019\]](#page-22-2)

[30020\]](#page-22-3)

[30021\]](#page-22-4)

[30022\]](#page-23-1)

[30023\]](#page-23-2)

[30024\]](#page-23-3)

[30025\]](#page-24-3)

[30026\]](#page-24-4)

[40001\]](#page-25-0)

[40002\]](#page-25-1)

[40003\]](#page-25-2)

[40004\]](#page-26-2)

[40005\]](#page-26-3)

[40006\]](#page-26-4)

[40007\]](#page-27-0)

[40008\]](#page-27-1)

[40009\]](#page-27-2)

4

5

72 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**Number Heading**

[\[AP\\_SWS\\_Fw\\_-](#page-27-3)

[\[AP\\_SWS\\_Fw\\_-](#page-27-4)

[\[AP\\_SWS\\_Fw\\_-](#page-27-5)

[\[AP\\_SWS\\_Fw\\_-](#page-31-0)

[\[AP\\_SWS\\_Fw\\_-](#page-34-0)

[\[AP\\_SWS\\_Fw\\_-](#page-36-1)

[\[AP\\_SWS\\_Fw\\_-](#page-36-2)

[\[AP\\_SWS\\_Fw\\_-](#page-37-0)

[\[AP\\_SWS\\_Fw\\_-](#page-37-1)

[\[AP\\_SWS\\_Fw\\_-](#page-37-2)

[\[AP\\_SWS\\_Fw\\_-](#page-38-0)

[\[AP\\_SWS\\_Fw\\_-](#page-38-1)

[\[AP\\_SWS\\_Fw\\_-](#page-38-2)

[\[AP\\_SWS\\_Fw\\_-](#page-38-3)

[\[AP\\_SWS\\_Fw\\_-](#page-38-4)

[\[AP\\_SWS\\_Fw\\_-](#page-38-5)

[\[AP\\_SWS\\_Fw\\_-](#page-39-0)

[\[AP\\_SWS\\_Fw\\_-](#page-39-1)

[\[AP\\_SWS\\_Fw\\_-](#page-39-2)

[\[AP\\_SWS\\_Fw\\_-](#page-39-3)

[\[AP\\_SWS\\_Fw\\_-](#page-39-4)

[\[AP\\_SWS\\_Fw\\_-](#page-40-3)

[40010\]](#page-27-3)

[40011\]](#page-27-4)

[40012\]](#page-27-5)

[60001\]](#page-31-0)

[60002\]](#page-34-0)

[60003\]](#page-36-1)

[60004\]](#page-36-2)

[60005\]](#page-37-0)

[60006\]](#page-37-1)

[60007\]](#page-37-2)

[60008\]](#page-38-0)

[60009\]](#page-38-1)

[60010\]](#page-38-2)

[60011\]](#page-38-3)

[60012\]](#page-38-4)

[60013\]](#page-38-5)

[60014\]](#page-39-0)

[60015\]](#page-39-1)

[60016\]](#page-39-2)

[60017\]](#page-39-3)

[60018\]](#page-39-4)

[60019\]](#page-40-3)

4

Generated header files for [FirewallStateSwitchInterface](#page-43-7)

Definition of enumerators of [FirewallStateSwitchInterface](#page-43-7)

Enumeration for [FirewallStateSwitchInterface](#page-43-7)

5

73 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**Number Heading**

[\[AP\\_SWS\\_Fw\\_-](#page-31-1)

[\[AP\\_SWS\\_Fw\\_-](#page-31-2)

[\[AP\\_SWS\\_Fw\\_-](#page-32-0)

[\[AP\\_SWS\\_Fw\\_-](#page-32-1)

[\[AP\\_SWS\\_Fw\\_-](#page-32-2)

[\[AP\\_SWS\\_Fw\\_-](#page-33-0)

[\[AP\\_SWS\\_Fw\\_-](#page-33-1)

[\[AP\\_SWS\\_Fw\\_-](#page-33-2)

[\[AP\\_SWS\\_Fw\\_-](#page-34-1)

[\[AP\\_SWS\\_Fw\\_-](#page-34-2)

[\[AP\\_SWS\\_Fw\\_-](#page-35-0)

[\[AP\\_SWS\\_Fw\\_-](#page-35-1)

[\[AP\\_SWS\\_Fw\\_-](#page-42-2)

[\[AP\\_SWS\\_Fw\\_-](#page-42-3)

[\[AP\\_SWS\\_Fw\\_-](#page-43-2)

[\[AP\\_SWS\\_Fw\\_-](#page-43-3)

[\[AP\\_SWS\\_Fw\\_-](#page-44-0)

[\[AP\\_SWS\\_Fw\\_-](#page-44-1)

[\[AP\\_SWS\\_Fw\\_-](#page-45-0)

[\[AP\\_SWS\\_Fw\\_-](#page-45-1)

[\[AP\\_SWS\\_Fw\\_-](#page-45-2)

[\[AP\\_SWS\\_Fw\\_-](#page-46-0)

[60020\]](#page-31-1)

[60021\]](#page-31-2)

[60022\]](#page-32-0)

[60023\]](#page-32-1)

[60024\]](#page-32-2)

[60025\]](#page-33-0)

[60026\]](#page-33-1)

[60027\]](#page-33-2)

[60028\]](#page-34-1)

[60029\]](#page-34-2)

[60030\]](#page-35-0)

[60031\]](#page-35-1)

[80001\]](#page-42-2)

[81001\]](#page-42-3)

[81002\]](#page-43-2)

[82001\]](#page-43-3)

[82002\]](#page-44-0)

[82003\]](#page-44-1)

[82004\]](#page-45-0)

[82005\]](#page-45-1)

[82006\]](#page-45-2)

[82007\]](#page-46-0)

4

**Table E.1: Added Specification Items in R22-11**

<span id="page-73-2"></span>**E.2 Constraint and Specification Item History of this document**

[\[AP\\_SWS\\_Fw\\_00001\]](#page-29-5) [\[AP\\_SWS\\_Fw\\_00002\]](#page-29-6) [\[AP\\_SWS\\_Fw\\_30001\]](#page-16-1) [\[AP\\_SWS\\_-](#page-17-4) [Fw\\_30002\]](#page-17-4) [\[AP\\_SWS\\_Fw\\_30003\]](#page-17-1) [\[AP\\_SWS\\_Fw\\_30004\]](#page-17-2) [\[AP\\_SWS\\_Fw\\_30005\]](#page-17-3) [\[AP\\_SWS\\_Fw\\_30006\]](#page-18-0) [\[AP\\_SWS\\_Fw\\_30007\]](#page-18-1) [\[AP\\_SWS\\_Fw\\_30008\]](#page-18-2) [\[AP\\_SWS\\_-](#page-18-3) [Fw\\_30009\]](#page-18-3) [\[AP\\_SWS\\_Fw\\_30010\]](#page-18-4) [\[AP\\_SWS\\_Fw\\_30011\]](#page-19-1) [\[AP\\_SWS\\_Fw\\_30012\]](#page-20-2) [\[AP\\_SWS\\_Fw\\_30013\]](#page-20-3) [\[AP\\_SWS\\_Fw\\_30014\]](#page-20-4) [\[AP\\_SWS\\_Fw\\_30015\]](#page-21-1) [\[AP\\_SWS\\_-](#page-21-2) [Fw\\_30016\]](#page-21-2) [\[AP\\_SWS\\_Fw\\_30017\]](#page-21-3) [\[AP\\_SWS\\_Fw\\_30018\]](#page-22-1) [\[AP\\_SWS\\_Fw\\_30019\]](#page-22-2) [\[AP\\_SWS\\_Fw\\_30020\]](#page-22-3) [\[AP\\_SWS\\_Fw\\_30021\]](#page-22-4) [\[AP\\_SWS\\_Fw\\_30022\]](#page-23-1) [\[AP\\_SWS\\_-](#page-23-2) [Fw\\_30023\]](#page-23-2) [\[AP\\_SWS\\_Fw\\_30024\]](#page-23-3) [\[AP\\_SWS\\_Fw\\_30025\]](#page-24-3) [\[AP\\_SWS\\_Fw\\_30026\]](#page-24-4) [\[AP\\_SWS\\_Fw\\_40001\]](#page-25-0) [\[AP\\_SWS\\_Fw\\_40002\]](#page-25-1) [\[AP\\_SWS\\_Fw\\_40003\]](#page-25-2) [\[AP\\_SWS\\_-](#page-26-2) [Fw\\_40004\]](#page-26-2) [\[AP\\_SWS\\_Fw\\_40005\]](#page-26-3) [\[AP\\_SWS\\_Fw\\_40010\]](#page-27-3) [\[AP\\_SWS\\_Fw\\_40012\]](#page-27-5) [\[AP\\_SWS\\_Fw\\_60001\]](#page-31-0) [\[AP\\_SWS\\_Fw\\_60002\]](#page-34-0) [\[AP\\_SWS\\_Fw\\_60003\]](#page-36-1) [\[AP\\_SWS\\_-](#page-36-2) [Fw\\_60004\]](#page-36-2) [\[AP\\_SWS\\_Fw\\_60005\]](#page-37-0) [\[AP\\_SWS\\_Fw\\_60006\]](#page-37-1) [\[AP\\_SWS\\_Fw\\_60007\]](#page-37-2) [\[AP\\_SWS\\_Fw\\_60008\]](#page-38-0) [\[AP\\_SWS\\_Fw\\_60009\]](#page-38-1) [\[AP\\_SWS\\_Fw\\_60010\]](#page-38-2) [\[AP\\_SWS\\_-](#page-38-3) [Fw\\_60011\]](#page-38-3) [\[AP\\_SWS\\_Fw\\_60012\]](#page-38-4) [\[AP\\_SWS\\_Fw\\_60013\]](#page-38-5) [\[AP\\_SWS\\_Fw\\_60014\]](#page-39-0) [\[AP\\_SWS\\_Fw\\_60015\]](#page-39-1) [\[AP\\_SWS\\_Fw\\_60016\]](#page-39-2) [\[AP\\_SWS\\_Fw\\_60017\]](#page-39-3) [\[AP\\_SWS\\_-](#page-39-4) [Fw\\_60018\]](#page-39-4) [\[AP\\_SWS\\_Fw\\_60019\]](#page-40-3) [\[AP\\_SWS\\_Fw\\_60020\]](#page-31-1) [\[AP\\_SWS\\_Fw\\_60021\]](#page-31-2)

74 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**Number Heading**

<span id="page-73-0"></span>**E.1.2 Changed Specification Items in R22-11**

<span id="page-73-1"></span>**E.1.3 Deleted Specification Items in R22-11**

<span id="page-73-3"></span>**E.2.1 Added Specification Items in R23-11**

<span id="page-73-4"></span>**E.2.2 Changed Specification Items in R23-11**

**according to AUTOSAR Release 23-11**

[\[AP\\_SWS\\_Fw\\_31001\]](#page-16-2) [\[AP\\_SWS\\_Fw\\_31002\]](#page-17-5) [\[AP\\_SWS\\_Fw\\_61000\]](#page-30-1)

[\[AP\\_SWS\\_Fw\\_-](#page-46-1)

[82008\]](#page-46-1)

none

none

[\[AP\\_SWS\\_Fw\\_60022\]](#page-32-0) [\[AP\\_SWS\\_Fw\\_60023\]](#page-32-1) [\[AP\\_SWS\\_Fw\\_60024\]](#page-32-2) [\[AP\\_SWS\\_-](#page-33-0) [Fw\\_60025\]](#page-33-0) [\[AP\\_SWS\\_Fw\\_60026\]](#page-33-1) [\[AP\\_SWS\\_Fw\\_60027\]](#page-33-2) [\[AP\\_SWS\\_Fw\\_60028\]](#page-34-1) [\[AP\\_SWS\\_Fw\\_60029\]](#page-34-2) [\[AP\\_SWS\\_Fw\\_60030\]](#page-35-0) [\[AP\\_SWS\\_Fw\\_60031\]](#page-35-1) [\[AP\\_SWS\\_-](#page-42-2) [Fw\\_80001\]](#page-42-2) [\[AP\\_SWS\\_Fw\\_81001\]](#page-42-3) [\[AP\\_SWS\\_Fw\\_81002\]](#page-43-2) [\[AP\\_SWS\\_Fw\\_82001\]](#page-43-3) [\[AP\\_SWS\\_Fw\\_82002\]](#page-44-0) [\[AP\\_SWS\\_Fw\\_82003\]](#page-44-1) [\[AP\\_SWS\\_Fw\\_82004\]](#page-45-0) [\[AP\\_SWS\\_Fw\\_-](#page-45-1)

<span id="page-74-1"></span>**E.3 Constraint and Specification Item History of this document**

[\[AP\\_SWS\\_Fw\\_61000\]](#page-30-1) [\[AP\\_SWS\\_Fw\\_83001\]](#page-47-4) [\[AP\\_SWS\\_Fw\\_83002\]](#page-47-3) [\[AP\\_SWS\\_-](#page-48-2) [Fw\\_83003\]](#page-48-2) [\[AP\\_SWS\\_Fw\\_83004\]](#page-48-3) [\[AP\\_SWS\\_Fw\\_83005\]](#page-49-1) [\[AP\\_SWS\\_Fw\\_83006\]](#page-49-3) [\[AP\\_SWS\\_Fw\\_83007\]](#page-49-2) [\[AP\\_SWS\\_Fw\\_83008\]](#page-50-0) [\[AP\\_SWS\\_Fw\\_83009\]](#page-50-1) [\[AP\\_SWS\\_Fw\\_-](#page-50-2)

[\[AP\\_SWS\\_Fw\\_60001\]](#page-31-0) [\[AP\\_SWS\\_Fw\\_60002\]](#page-34-0) [\[AP\\_SWS\\_Fw\\_60003\]](#page-36-1) [\[AP\\_SWS\\_-](#page-31-1) [Fw\\_60020\]](#page-31-1) [\[AP\\_SWS\\_Fw\\_60021\]](#page-31-2) [\[AP\\_SWS\\_Fw\\_60022\]](#page-32-0) [\[AP\\_SWS\\_Fw\\_60023\]](#page-32-1) [\[AP\\_SWS\\_Fw\\_60024\]](#page-32-2) [\[AP\\_SWS\\_Fw\\_60025\]](#page-33-0) [\[AP\\_SWS\\_Fw\\_60026\]](#page-33-1) [\[AP\\_SWS\\_-](#page-33-2) [Fw\\_60027\]](#page-33-2) [\[AP\\_SWS\\_Fw\\_60028\]](#page-34-1) [\[AP\\_SWS\\_Fw\\_60029\]](#page-34-2) [\[AP\\_SWS\\_Fw\\_60030\]](#page-35-0) [\[AP\\_SWS\\_Fw\\_60031\]](#page-35-1) [\[AP\\_SWS\\_Fw\\_80001\]](#page-42-2) [\[AP\\_SWS\\_Fw\\_81001\]](#page-42-3) [\[AP\\_SWS\\_-](#page-43-2) [Fw\\_81002\]](#page-43-2) [\[AP\\_SWS\\_Fw\\_82002\]](#page-44-0) [\[AP\\_SWS\\_Fw\\_82003\]](#page-44-1) [\[AP\\_SWS\\_Fw\\_82004\]](#page-45-0) [\[AP\\_SWS\\_Fw\\_82005\]](#page-45-1) [\[AP\\_SWS\\_Fw\\_82006\]](#page-45-2) [\[AP\\_SWS\\_Fw\\_82007\]](#page-46-0) [\[AP\\_SWS\\_Fw\\_-](#page-46-1)

75 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

[82005\]](#page-45-1) [\[AP\\_SWS\\_Fw\\_82006\]](#page-45-2) [\[AP\\_SWS\\_Fw\\_82007\]](#page-46-0) [\[AP\\_SWS\\_Fw\\_82008\]](#page-46-1)

<span id="page-74-0"></span>**E.2.3 Deleted Specification Items in R23-11**

<span id="page-74-2"></span>**E.3.1 Added Specification Items in R24-11**

[83010\]](#page-50-2) [\[AP\\_SWS\\_Fw\\_83011\]](#page-51-0) [\[AP\\_SWS\\_Fw\\_83012\]](#page-51-1)

<span id="page-74-3"></span>**E.3.2 Changed Specification Items in R24-11**

<span id="page-74-4"></span>**E.3.3 Deleted Specification Items in R24-11**

**according to AUTOSAR Release 24-11**

none

[82008\]](#page-46-1)

none

<span id="page-75-0"></span>**E.3.4 Added Constraints in R24-11**

<span id="page-75-1"></span>**E.3.5 Changed Constraints in R24-11**

<span id="page-75-2"></span>**E.3.6 Deleted Constraints in R24-11**

Configurable Namespace for Firewall

**Table E.2: Added Constraints in R24-11**

76 of 76 Document ID 1063: AUTOSAR\_AP\_SWS\_Firewall

**Number Heading**

[\[AP\\_SWS\\_-](#page-53-3) [Fw\\_-](#page-53-3) [CONSTR\\_-](#page-53-3) [00001\]](#page-53-3)

none

none