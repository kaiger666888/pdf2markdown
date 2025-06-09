• Refinement of some specification item

• Added details on reception and transmission requirements

• Clarification regarding remote

• API renaming and clarification

• Improved description of safety requirements and management

• EcuC model refactoring

queue management

• Validation of all specification items

• Added details on Tx and Rx path and

participants

• Initial release

1 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Service for Classic Platform

**Document Title** Specification of Data Distribution

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1069

Classic Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Classic Platform

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-16-0) 17

3 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[7.1 Overview](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.1 QoS Management](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.1.1 TRANSPORT\\_PRIORITY QoS mapping](#page-17-1) . . . . . . . 18 [7.1.2 Security Mechanisms](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.3 Safety Mechanisms](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2 General Requirements](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1 Communication requirements](#page-20-2) . . . . . . . . . . . . . . . . . . 21 [7.2.1.1 Serialization requirements](#page-20-3) . . . . . . . . . . . . . . . 21 [7.2.1.2 Deserialization requirements](#page-23-0) . . . . . . . . . . . . . 24 [7.2.1.3 Transmission Queue management](#page-23-1) . . . . . . . . . . 24 [7.2.1.4 Transmission requirements](#page-24-0) . . . . . . . . . . . . . . 25 [7.2.1.5 Reception Queue management](#page-25-0) . . . . . . . . . . . . 26 [7.2.1.6 Reception requirements](#page-26-0) . . . . . . . . . . . . . . . . 27 [7.2.1.7 Timing requirements](#page-26-1) . . . . . . . . . . . . . . . . . . 27 [7.2.2 Security requirements](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28

[5.1 RTE \(BSW Scheduler\)](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 PDU Router](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.3 StbM](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.4 Default Error Tracer](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.5 Crypto Service Manager](#page-12-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.6 Cyclic Redundancy Check](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Constraints and assumptions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.1 Assumptions](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.2 Limitations](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.3 Constraints](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12

[1.1 DDS protocol overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[2.1 Acronyms](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2 Abbreviations](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.3 Glossary](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

Classic Platform

[7.2.3 Safety requirements](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29 [7.3 Error Classification](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.3.1 Development Errors](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . 31 [7.3.2 Runtime Errors](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.3.3 Production Errors](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.3.4 Extended Production Errors](#page-31-1) . . . . . . . . . . . . . . . . . . . 32

[8 API specification](#page-32-0) 33

[9 Sequence diagrams](#page-44-0) 45

[10 Configuration specification](#page-47-0) 48

[10.1 How to read this chapter](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.2 Containers and configuration parameters](#page-47-2) . . . . . . . . . . . . . . . . . 48 [10.2.1 Dds](#page-47-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.2.2 Dds General](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.2.3 Dds Config](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.2.3.1 DdsAppDataPduCollection](#page-52-0) . . . . . . . . . . . . . . 53 [10.2.3.2 DdsQueueCollection](#page-57-0) . . . . . . . . . . . . . . . . . . 58 [10.2.3.3 DdsDomainParticipantCollection](#page-65-0) . . . . . . . . . . . 66 [10.2.3.4 DdsQoSPolicies](#page-101-0) . . . . . . . . . . . . . . . . . . . . 102

[10.3 Published Information](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 129

4 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[9.1 Transmission](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [9.1.1 Dds message transmission](#page-44-2) . . . . . . . . . . . . . . . . . . . 45 [9.1.2 Dds message transmission confirmation](#page-45-0) . . . . . . . . . . . . 46 [9.1.3 Dds message trigger transmission](#page-45-1) . . . . . . . . . . . . . . . 46 [9.2 Reception](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [9.2.1 Dds received indication event](#page-46-1) . . . . . . . . . . . . . . . . . . 47

[8.1 Imported types](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2 Type definitions](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.1 Dds\\_ConfigType](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3 Function definitions](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.1 Dds\\_Init](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.2 Dds\\_GetVersionInfo](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.3 Dds\\_Transmit](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.4 Callback notifications](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.4.1 Dds\\_RxIndication](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.4.2 Dds\\_TxConfirmation](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.4.3 Dds\\_TriggerTransmit](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . 39 [8.5 Scheduled functions](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.5.1 Dds\\_MainFunction\\_Rx](#page-40-1) . . . . . . . . . . . . . . . . . . . . . 41 [8.5.2 Dds\\_MainFunction\\_Tx](#page-40-2) . . . . . . . . . . . . . . . . . . . . . 41 [8.6 Expected interfaces](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.6.1 Mandatory interfaces](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43 [8.6.2 Optional interfaces](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.6.3 Configurable interfaces](#page-43-0) . . . . . . . . . . . . . . . . . . . . . 44

Classic Platform

[A Not applicable requirements](#page-129-0) 130

[B Change history of AUTOSAR traceable items](#page-130-0) 131

[lease R22-11](#page-130-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 131 [B.1.1 Added Specification Items in R22-11](#page-130-2) . . . . . . . . . . . . . . 131 [B.1.2 Changed Specification Items in R22-11](#page-133-0) . . . . . . . . . . . . 134 [B.1.3 Deleted Specification Items in R22-11](#page-133-1) . . . . . . . . . . . . . 134

[lease R23-11](#page-133-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [B.2.1 Added Specification Items in R23-11](#page-133-3) . . . . . . . . . . . . . . 134 [B.2.2 Changed Specification Items in R23-11](#page-134-0) . . . . . . . . . . . . 135 [B.2.3 Deleted Specification Items in R23-11](#page-136-0) . . . . . . . . . . . . . 137 [B.2.4 Added Constraints in R23-11](#page-136-1) . . . . . . . . . . . . . . . . . . 137 [B.2.5 Changed Constraints in R23-11](#page-137-0) . . . . . . . . . . . . . . . . 138 [B.2.6 Deleted Constraints in R23-11](#page-137-1) . . . . . . . . . . . . . . . . . 138

[lease R24-11](#page-137-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [B.3.1 Added Specification Items in R24-11](#page-137-3) . . . . . . . . . . . . . . 138 [B.3.2 Changed Specification Items in R24-11](#page-138-0) . . . . . . . . . . . . 139 [B.3.3 Deleted Specification Items in R24-11](#page-144-0) . . . . . . . . . . . . . 145 [B.3.4 Added Constraints in R24-11](#page-144-1) . . . . . . . . . . . . . . . . . . 145 [B.3.5 Changed Constraints in R24-11](#page-145-0) . . . . . . . . . . . . . . . . 146 [B.3.6 Deleted Constraints in R24-11](#page-146-0) . . . . . . . . . . . . . . . . . 147

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-130-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-133-2)

[B.3 Traceable item history of this document according to AUTOSAR Re-](#page-137-2)

5 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Classic Platform

6 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Known Limitations**

None.

Classic Platform

<span id="page-6-0"></span>**1 Introduction and functional overview**

<span id="page-6-1"></span>**1.1 DDS protocol overview**

the Object Management Group (OMG).

referring directly the OMG standard [\[1\]](#page-8-2).

**tribution Service AUTOSAR Basic Software module (Dds BSW)** .

This specification specifies the functionality, API and the configuration of the **Data Dis-**

The **Data Distribution Service (DDS)** is a middleware protocol and API standard from

A preliminary overview of DDS can be found into chapter 4 of AUTOSAR\_RS\_DDS or

7 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Classic Platform

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

For acronyms and abbreviations refer to [\[2,](#page-8-3) AUTOSAR glossary].

• **DDS/non-DDS PDU:** PDU containing/NOT containing DDS data (e.g., PDU listed/not listed into [DdsAppDataTxPduCollection](#page-53-0) or [DdsAppDataRxP](#page-55-0)[duCollection](#page-55-0) or [DdsDomainParticipantUnicastRtpsPduCollection](#page-70-0) or [DdsDomainParticipantMulticastRtpsPduCollection](#page-74-0) containers).

8 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-7-1"></span>**2.1 Acronyms**

<span id="page-7-2"></span>**2.2 Abbreviations**

<span id="page-7-3"></span>**2.3 Glossary**

None.

Classic Platform

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-2"></span>[1] Data Distribution Service (DDS), Version 1.4

<span id="page-8-4"></span>[3] General Specification of Basic Software Modules

<span id="page-8-7"></span>[6] DDS Interoperability Wire Protocol, Version 2.2 <http://www.omg.org/spec/DDSI-RTPS/2.2>

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_CryptoServiceManager

AUTOSAR\_FO\_RS\_DataDistributionService

<https://www.omg.org/spec/DDS-SECURITY/1.1>

<span id="page-8-14"></span>[13] Specification of DDS Service Communication Protocol AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

<https://www.omg.org/spec/DDS-XTypes/1.2>

AUTOSAR\_CP\_SWS\_PlatformTypes

<span id="page-8-16"></span>[15] Specification of Platform Types for Classic Platform

<span id="page-8-15"></span>[14] Extensible and Dynamic Topic Types for DDS, Version 1.2

9 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-8-13"></span>[12] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

<span id="page-8-9"></span>[8] Specification of Crypto Service Manager

AUTOSAR\_CP\_SWS\_CRCLibrary

<span id="page-8-11"></span>[10] Requirements on Data Distribution Service

<http://www.omg.org/spec/DDS/1.4>

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-8-8"></span>[7] Specification of Default Error Tracer

<span id="page-8-10"></span>[9] Specification of CRC Routines

<span id="page-8-12"></span>[11] DDS Security, Version 1.1

<https://www.iso.org>

AUTOSAR\_FO\_TR\_Glossary

<span id="page-8-5"></span>[4] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-8-6"></span>[5] Specification of PDU Router

<span id="page-8-3"></span>[2] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

Classic Platform

AUTOSAR provides a General Specification on Basic Software modules [\[3\]](#page-8-4), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-9-0"></span>**3.2 Related specification**

also valid for the Dds BSW.

quired specification for Dds.

Classic Platform

<span id="page-10-0"></span>**4 Constraints and assumptions**

PDUs by IpduM is out of the scope of this concept.

• **DDS Dynamic Discovery [\[1\]](#page-8-2):** Not supported.

• **Shared-memory communication:** Not supported.

Dds\_Transmit only if to be called by lower layer).

• **Software Cluster Connection Layer (SwCluC):** Not supported.

• **DDS/CAN Data gateway:** Not supported

• **Immediate transmission:** Not supported.

• **Immediate reception:** Not supported.

Short name: Y/N Signal-based with Sender/Receiver interface Yes Signal-based with Client/Server interface No Service-oriented Yes Diagnostic No DLT No XCP No Mirror No

• **PDU Metadata:** Currently not used.

• **DDS/non-DDS PDU concatenation.** Concatenating DDS PDUs and non-DDS

• **AP/CP Interoperability by means of RPC communication:** Not supported.

• **Dds\_Transmit and Dds\_TriggerTransmit:** Both APIs are always available, but only one of them must be used (e.g., Dds\_TriggerTransmit is used instead of

• **Multicore Distribution:** Dds module is assumed to be located and running in a

• **Communication use cases:** Below a table summarizes the supported Commu-

**Table 4.1: DDS supported Communication paths**

11 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

single partition (no multiple sets of Tx/Rx main functions per partition).

<span id="page-10-1"></span>**4.1 Constraints and assumptions**

<span id="page-10-2"></span>**4.1.1 Assumptions**

<span id="page-10-3"></span>**4.1.2 Limitations**

nication paths.

Classic Platform

• **DDS-related Transformation:** Since Dds needs to access to data and data type directly, no transformation is performed at RTE level (see [CP\_SWS\_Dds\_CONSTR\_00725]). Also no BSW module "DDS Transformer"

• **DDS-SOME/IP network interaction:** Dds and SOME/IP share the same bus type, so some mechanism to assure they don't interfere would be provided. This mechanism will mostly consist on UDP port choice: SOME/IP and DDS shall

• **DDS-SOME/IP SoAd resource sharing:** Shall not be mix of DDS and SOME/IP (or any other potential protocol) communication on the same socket connection.

• **DDS/non-DDS PDU concatenation:** DDS and SOME/IP shall not share the same socket connection. A socket (or a set of sockets) shall be reserved to

• **UDP Usage:** According to the OMG specification [\[1\]](#page-8-2), the UDP/IP PSM shall be

This module is applicable all domains where DDS communication is required and/or

12 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

(transformer dedicated for DDS communication stack) exists.

A socket (or a set of sockets) is reserved for DDS only.

never share reception port numbers.

used for inter-ecu communications.

<span id="page-11-1"></span>**4.2 Applicability to car domains**

<span id="page-11-0"></span>**4.1.3 Constraints**

DDS only.

beneficial.

Classic Platform

<span id="page-12-0"></span>**5 Dependencies to other modules**

<span id="page-12-1"></span>**5.1 RTE (BSW Scheduler)**

<span id="page-12-2"></span>**5.2 PDU Router**

<span id="page-12-3"></span>**5.3 StbM**

8.3.5.8, 9.4.2.9).

<span id="page-12-4"></span>**5.4 Default Error Tracer**

<span id="page-12-5"></span>**5.5 Crypto Service Manager**

API [\[8\]](#page-8-9): The Dds requires:

messages to be sent;

essary for the cyclic processes of the Dds.

This section describes the relations to other modules and files within the AUTOSAR basic software architecture. It contains brief descriptions of configuration information

The RTE BSW Scheduler [\[4\]](#page-8-5) calls the main functions of the Dds BSW, which are nec-

OMG Standard states that each RTPS message sent by the originating Participant can include a timestamp. ([\[6\]](#page-8-7) 8.3.2.2). It may be used by the receiving application to estimate the time offset between the clocks of the sending and receiving Participants (for instance in DESTINATION\_ORDER QoS policy handling). The StbM\_GetCurrentTime() API shall be used to guarantee the needed precision ([\[6\]](#page-8-7)

In order to be able to report development or runtime errors, the Dds module has to

In order to support Security capabilities (e.g., Key management, Message Authentication Code generation and verification), the Dds shall use the Crypto Service Module

- the MAC-generate interface *(Csm\_MacGenerate)* to generate MAC to be added to

13 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

- the MAC-verify interface *(Csm\_MacVerify)* to check MAC of received messages.

and services, which are required by the Dds module from other modules.

The Dds module uses the PDU Router [\[5\]](#page-8-6) as middle layer module.

have access to the error hook of the Default Error Tracer [\[7\]](#page-8-8).

Classic Platform

<span id="page-13-0"></span>**5.6 Cyclic Redundancy Check**

In order to support Safety capabilities, Dds uses the CRC Library [\[9\]](#page-8-10).

The Dds requires the *Crc\_CalculateCRC32* or the *Crc\_CalculateCRC64* APIs to calculate CRC to be added to messages to be sent or to be checked for received messages.

14 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Classic Platform

[\[CP\\_SWS\\_Dds\\_00730\]](#page-22-1) [\[CP\\_SWS\\_Dds\\_00731\]](#page-22-2) [\[CP\\_SWS\\_Dds\\_00734\]](#page-21-0) [\[CP\\_SWS\\_Dds\\_00735\]](#page-23-3)

[\[CP\\_SWS\\_Dds\\_00773\]](#page-30-3) [\[CP\\_SWS\\_Dds\\_00832\]](#page-42-2) [\[CP\\_SWS\\_Dds\\_00833\]](#page-42-3) [\[CP\\_SWS\\_Dds\\_01001\]](#page-101-1)

[\[CP\\_SWS\\_Dds\\_00730\]](#page-22-1) [\[CP\\_SWS\\_Dds\\_00731\]](#page-22-2) [\[CP\\_SWS\\_Dds\\_00735\]](#page-23-3) [\[CP\\_SWS\\_Dds\\_00801\]](#page-32-4)

[\[CP\\_SWS\\_Dds\\_00753\]](#page-27-4) [\[CP\\_SWS\\_Dds\\_00756\]](#page-28-1) [\[CP\\_SWS\\_Dds\\_00758\]](#page-28-2) [\[CP\\_SWS\\_Dds\\_00773\]](#page-30-3) [\[CP\\_SWS\\_Dds\\_00832\]](#page-42-2) [\[CP\\_SWS\\_Dds\\_00833\]](#page-42-3)

[\[CP\\_SWS\\_Dds\\_00763\]](#page-29-0) [\[CP\\_SWS\\_Dds\\_00764\]](#page-29-1) [\[CP\\_SWS\\_Dds\\_00766\]](#page-29-3) [\[CP\\_SWS\\_Dds\\_00769\]](#page-29-4) [\[CP\\_SWS\\_Dds\\_00773\]](#page-30-3) [\[CP\\_SWS\\_Dds\\_00832\]](#page-42-2)

[\[CP\\_SWS\\_Dds\\_00828\]](#page-24-1) [\[CP\\_SWS\\_Dds\\_00829\]](#page-41-1) [\[CP\\_SWS\\_Dds\\_00830\]](#page-41-2) [\[CP\\_SWS\\_Dds\\_00832\]](#page-42-2) [\[CP\\_SWS\\_Dds\\_00835\]](#page-38-1) [\[CP\\_SWS\\_Dds\\_00837\]](#page-24-2) [\[CP\\_SWS\\_Dds\\_00838\]](#page-24-3) [\[CP\\_SWS\\_Dds\\_00843\]](#page-37-1) [\[CP\\_SWS\\_Dds\\_00851\]](#page-23-4) [\[CP\\_SWS\\_Dds\\_00852\]](#page-35-1) [\[CP\\_SWS\\_Dds\\_00854\]](#page-35-2) [\[CP\\_SWS\\_Dds\\_00855\]](#page-36-2) [\[CP\\_SWS\\_Dds\\_00859\]](#page-27-1) [\[CP\\_SWS\\_Dds\\_00871\]](#page-38-2) [\[CP\\_SWS\\_Dds\\_00872\]](#page-38-3) [\[CP\\_SWS\\_Dds\\_00873\]](#page-26-2) [\[CP\\_SWS\\_Dds\\_00881\]](#page-39-0) [\[CP\\_SWS\\_Dds\\_00882\]](#page-39-1)

[\[CP\\_SWS\\_Dds\\_00825\]](#page-25-1) [\[CP\\_SWS\\_Dds\\_00826\]](#page-40-3) [\[CP\\_SWS\\_Dds\\_00827\]](#page-40-4) [\[CP\\_SWS\\_Dds\\_00832\]](#page-42-2) [\[CP\\_SWS\\_Dds\\_00834\]](#page-25-2) [\[CP\\_SWS\\_Dds\\_00836\]](#page-25-3) [\[CP\\_SWS\\_Dds\\_00841\]](#page-36-3) [\[CP\\_SWS\\_Dds\\_00861\]](#page-36-4) [\[CP\\_SWS\\_Dds\\_00862\]](#page-37-2) [\[CP\\_SWS\\_Dds\\_00863\]](#page-37-3) [\[CP\\_SWS\\_Dds\\_00864\]](#page-25-4) [\[CP\\_SWS\\_Dds\\_00873\]](#page-26-2)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-34-1) [\[CP\\_SWS\\_Dds\\_00821\]](#page-34-2)

[\[CP\\_SWS\\_Dds\\_00859\]](#page-27-1)

[\[CP\\_SWS\\_Dds\\_00736\]](#page-23-2)

[\[CP\\_SWS\\_Dds\\_00802\]](#page-32-5)

[\[CP\\_SWS\\_Dds\\_00833\]](#page-42-3)

[\[CP\\_SWS\\_Dds\\_00883\]](#page-39-2)

[\[CP\\_SWS\\_Dds\\_00736\]](#page-23-2)

[\[CP\\_SWS\\_Dds\\_00736\]](#page-23-2)

[\[CP\\_SWS\\_Dds\\_00831\]](#page-35-3)

The following tables reference the requirements specified in [\[10,](#page-8-11) RS-DDS] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

<span id="page-14-1"></span>**[FO\_RS\_Dds\_00001]** DDS Compliance [\[CP\\_SWS\\_Dds\\_00734\]](#page-21-0) [\[CP\\_SWS\\_Dds\\_00736\]](#page-23-2)

<span id="page-14-2"></span>**[FO\_RS\_Dds\_00004]** DDS payload serialization rules [\[CP\\_SWS\\_Dds\\_00728\]](#page-21-2) [\[CP\\_SWS\\_Dds\\_00729\]](#page-22-0)

<span id="page-14-12"></span>**[FO\_RS\_Dds\_00005]** DDS Quality of Service [\[CP\\_SWS\\_Dds\\_00763\]](#page-29-0) [\[CP\\_SWS\\_Dds\\_00764\]](#page-29-1)

<span id="page-14-7"></span>**[FO\_RS\_Dds\_00007]** Type Definition [\[CP\\_SWS\\_Dds\\_00728\]](#page-21-2) [\[CP\\_SWS\\_Dds\\_00729\]](#page-22-0)

<span id="page-14-10"></span>**[FO\_RS\_Dds\_00009]** Security mechanism [\[CP\\_SWS\\_Dds\\_00750\]](#page-27-2) [\[CP\\_SWS\\_Dds\\_00752\]](#page-27-3)

<span id="page-14-11"></span>**[FO\_RS\_Dds\_00010]** Safety mechanism [\[CP\\_SWS\\_Dds\\_00761\]](#page-28-3) [\[CP\\_SWS\\_Dds\\_00762\]](#page-29-2)

<span id="page-14-8"></span>**[FO\_RS\_Dds\_00015]** Publish [\[CP\\_SWS\\_Dds\\_00772\]](#page-30-4) [\[CP\\_SWS\\_Dds\\_00773\]](#page-30-3)

<span id="page-14-9"></span>**[FO\_RS\_Dds\_00016]** Subscribe [\[CP\\_SWS\\_Dds\\_00772\]](#page-30-4) [\[CP\\_SWS\\_Dds\\_00773\]](#page-30-3)

<span id="page-14-3"></span>**[FO\_RS\_Dds\_00019]** RTPS message encapsulation [\[CP\\_SWS\\_Dds\\_00726\]](#page-21-1) [\[CP\\_SWS\\_Dds\\_00734\]](#page-21-0)

<span id="page-14-4"></span>**[FO\_RS\_Dds\_00020]** RTPS message decapsulation [\[CP\\_SWS\\_Dds\\_00726\]](#page-21-1) [\[CP\\_SWS\\_Dds\\_00734\]](#page-21-0)

5

15 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-14-6"></span>**[FO\_RS\_Dds\_00017]** Transport protocol [\[CP\\_SWS\\_Dds\\_00726\]](#page-21-1)

version and identification information

<span id="page-14-13"></span>**[SRS\_BSW\_00003]** All software modules shall provide

**Requirement Description Satisfied by**

<span id="page-14-5"></span>**[FO\_RS\_Dds\_00002]** DDS standard serialization rules [\[CP\\_SWS\\_Dds\\_00726\]](#page-21-1)

<span id="page-14-0"></span>**6 Requirements Tracing**

Classic Platform

[\[CP\\_SWS\\_Dds\\_00810\]](#page-33-2) [\[CP\\_SWS\\_Dds\\_00811\]](#page-33-3) [\[CP\\_SWS\\_Dds\\_00812\]](#page-33-4) [\[CP\\_SWS\\_Dds\\_00813\]](#page-34-3)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-34-1) [\[CP\\_SWS\\_Dds\\_00831\]](#page-35-3)

[\[CP\\_SWS\\_Dds\\_00823\]](#page-40-5) [\[CP\\_SWS\\_Dds\\_00824\]](#page-41-3)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-34-1) [\[CP\\_SWS\\_Dds\\_00831\]](#page-35-3)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-34-1) [\[CP\\_SWS\\_Dds\\_00831\]](#page-35-3)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-34-1) [\[CP\\_SWS\\_Dds\\_00831\]](#page-35-3)

[\[CP\\_SWS\\_Dds\\_00802\]](#page-32-5) [\[CP\\_SWS\\_Dds\\_00810\]](#page-33-2)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-34-1) [\[CP\\_SWS\\_Dds\\_00831\]](#page-35-3)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-34-1) [\[CP\\_SWS\\_Dds\\_00831\]](#page-35-3)

[\[CP\\_SWS\\_Dds\\_00823\]](#page-40-5) [\[CP\\_SWS\\_Dds\\_00824\]](#page-41-3)

[\[CP\\_SWS\\_Dds\\_00823\]](#page-40-5) [\[CP\\_SWS\\_Dds\\_00824\]](#page-41-3)

[\[CP\\_SWS\\_Dds\\_00810\]](#page-33-2)

4

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Module file shall provide version numbers in the header file

AUTOSAR Basic Software Module shall be named according the defined

provide a readable module vendor

module identifier in the header file and in the module XML description

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

functions shall not be allowed to enter

allowed to be called from task bodies provided by the BSW Scheduler

**Table 6.1: Requirements Tracing**

16 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

configuration structure as single

<span id="page-15-1"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-15-11"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

identification

<span id="page-15-7"></span>**[SRS\_BSW\_00379]** All software modules shall provide a

file.

<span id="page-15-3"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-15-0"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-15-4"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-15-5"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-15-9"></span>**[SRS\_BSW\_00424]** BSW module main processing

the API

<span id="page-15-2"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

a wait state

<span id="page-15-10"></span>**[SRS\_BSW\_00433]** Main processing functions are only

implementation

<span id="page-15-6"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

<span id="page-15-8"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

Classic Platform

<span id="page-16-0"></span>**7 Functional specification**

middleware composed by several functional aspects:

The Dds module implements all the interface logic (Entity management, QoS, etc.) and the DDSI-RTPS standard layer [\[6\]](#page-8-7) for DDS communication. It is a full-fledged

From the transmission path point of view, Dds interacts with the PDU Router only offering a PDU-based interface for the incoming (e.g., **Upper layer PDUs**) and outgoing

Basically, at sender side, DDS Data is created in the application layer and passed to RTE directly (as unserialized data), and then forwarded to LdCom, PduR and then Dds as a PDU without any modification nor transformation (and vice versa at receiver side). RTE, LdCom and PduR (as upper-layer) act simply as pass-through modules. Serialization is performed inside the Dds BSW and it is completely opaque to the AUTOSAR

**Note:** no transformation nor serialization would be performed at RTE, even for composite data type: the data would be copied to the ISignal (in the LdCom buffer) from where the PduR routes the information to the DDS module, where the data arrives

The Dds module is able to process the data through its **type** mapped to the PDU (see [10.2\)](#page-47-2). The lower layer PDU contains the DDSI-RTPS protocol packet ready to be

The **transport layer** provides a set connections suitable to enable the Dds communication. For instance, let's consider a simple publishing SW-C using some Publishers/DataWriters under some DomainParticipants. If dynamic discovery is not supported on local DomainParticipant, for each DataWriter it is necessary to statically configure proper RemoteDataReader reachability information. Similar thing shall happen at the receiving side: the local DataReader shall known the information about reachability of the related Data Writer. This information shall be used to proper configure underlying

17 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

stack. The Dds BSW shall know the exact data type of the copied data.

<span id="page-16-1"></span>**7.1 Overview**

• Serialization

• Data filtering

• Security

• Deserialization

• Data reordering

• Data persistency

• E2E protection

completely unmodified.

delivered to the transport layer.

• Data re-transmission

(e.g., **Lower layer PDUs**) PDUs.

Classic Platform

transport protocol. For details about remote configuration, refer to [DdsRemoteDo-](#page-98-0)

**Figure 7.1: Dds full transmission path**

The Dds BSW could support a subset (even empty) of QoS policies. There is no mandatory QoS to be implemented. It is vendor-specific which QoS policy is actually

Each entity could define its own set of supported QoS policy, by static configuration.

The DDS standard defines the TRANSPORT\_PRIORITY QoS for a certain DataWriter. Its purpose is to allow the application to take advantage of transports capable of sending messages with different priorities (any value within the range of a 32-bit signed integer may be chosen; higher values indicate higher priority). In AUTOSAR CP the information closest to the concept of transport priority is the value of **SoAdSocket-**

18 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[mainParticipant](#page-98-0).

<span id="page-17-0"></span>**7.1.1 QoS Management**

<span id="page-17-1"></span>**7.1.1.1 TRANSPORT\_PRIORITY QoS mapping**

supported.

Classic Platform

**FramePriority** defined in **SoAdSocketConnectionGroup** parent object of the **SoAd** module. This specifies the priority of the Ethernet frame handled for all the **SoAdSock-**

Unfortunately there is no direct link between the application level of the Dds module (e.g., the upper layer PDU and the DdsDataWriter) and its transport level (e.g., the

In other words: the Dds module selects at runtime the lower layer PDU based on the configuration of the according [DdsDataWriter](#page-84-0). If any, the Dds module should select a [DdsRtpsDataTxPdu](#page-72-0) that belongs to a **SoAdSocketConnectionGroup** configured

Note: the TRANSPORT\_PRIORITY QoS is considered just an hint for the underlying transport protocol. The policy depends on the ability of the underlying transports to set

**Figure 7.2: DataWriter Transport priority QoS value**

Opening up a communication path between AP and CP, and even between CP and non-AUTOSAR platforms, could involve security risks, so it may require the usage of

The Dds BSW Module guarantees some security mechanism by the usage of DDS Security Specification [\[11\]](#page-8-12). The usage of this specification is necessary to guarantee the interoperability with other DDS systems, both with AP (where DDS- Security is already in use) and in non-AUTOSAR systems. Implementing this specification, however, could be really resource consuming. In particular, to be used on a slow microcontroller, these

19 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**etConnections** owned by the related **SoAdConnectionGroup**.

with the needed **SoAdSocketFramePriority**.

a priority on the messages they send.

<span id="page-18-0"></span>**7.1.2 Security Mechanisms**

some security mechanisms.

lower layer PDU).

Classic Platform

features would need hardware acceleration. To overcome this issue, a subset of DDSsecurity functionalities which guarantee a minimum security level has been selected.

At this stage, implementing DDS-Security aims to guarantee message authentication, data integrity and group authentication. Security mechanism can be enabled or disabled at configuration time. If enabled, all security parameters must be statically configured at pre-compile time. For details on security parameters configuration, please

If configured, a Message Authentication Code (MAC) of the entire RTPS message is added. The AUTOSAR CSM is used for key management and MAC calculation. Which

The keys used for hash algorithms are symmetric keys shared between entities associated to a DomainParticipant, so authentication is done at DomainParticipant level (not of single Publisher/Subscriber, not of single DataWriter/DataReader). The symmetric key to be used for a specific DomainParticipant shall be managed directly by CSM,

For the above mentioned purposes, the DDS **Cryptographic Plugin** is used, which offers an interface to protect the whole RTPS message. The resulting RTPS message,

<span id="page-19-0"></span>**Figure 7.3: Dds RTPS message encoding**

20 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

algorithm to be used is configurable (choosing from supported ones).

which should provide a handle to DDS to use its services.

after security is applied, is shown in the picture [Figure](#page-19-0) [7.3](#page-19-0) below.

refer to [Section](#page-78-0) [10.2.3.3.1.4.](#page-78-0)

Classic Platform

According to ISO 26262, there is a set of faults that can be considered on communication link between senders and receivers executed in different software partitions or

The concept of end-to-end protection assumes that safety-related data exchange shall be protected at runtime against the effects of faults within the communication link.

The DDS Specification has intrinsic safety mechanisms (Counters, CRCs, QoS poli-

For a complete list of possible faults as defined in [\[12\]](#page-8-13) to be addressed in the pursuit of functional safety, and the mechanisms DDS offers to support them, please refer to

Inside the same DDS Domain, topic names shall be unique according to "Section

<span id="page-20-4"></span>**[CP\_SWS\_Dds\_CONSTR\_00712] Topic name uniqueness** dDuring the validation of the configuration, a validation error shall be raised if different [DdsTopic](#page-94-0)s within a DDS

During transmission, the Dds BSW module receives data produced by an upper layer module as [DdsAppDataTxPdu](#page-54-0). The upper layer module forwards raw data (e.g. byte stream) to the Dds BSW module, i.e. no data serialization or data transformation is performed before the Dds BSW Module is invoked. The Dds BSW knows the exact data type of the received data, by means of the ImplementationDataType, and it performs a cast from raw data to ImplementationDataType, in order to have structured data. By using this structured data, the DDS performs its own processing, serializes resulting data into an RTPS packet and then saves the final RTPS packet into the lower PDU to

<span id="page-20-5"></span>**[CP\_SWS\_Dds\_CONSTR\_00725] No data serialization** dThe validation of the Dds configuration shall consider other transformer configuration. Any ISignal that is mapped at the same time to a DdsTopic and to a transformer shall be rejected and

21 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-20-0"></span>**7.1.3 Safety Mechanisms**

section 6.12 of [\[13\]](#page-8-14) and [7.2.3.](#page-28-0)

<span id="page-20-1"></span>**7.2 General Requirements**

2.2.1.2 Conceptual Outline" in [\[1\]](#page-8-2).

Domain share the same name.c

<span id="page-20-2"></span>**7.2.1 Communication requirements**

<span id="page-20-3"></span>**7.2.1.1 Serialization requirements**

be forwarded to the PduR.

considered as invalid.c

cies) that can be used to support a safety argument.

ECUs.

Classic Platform

The Dds BSW module serializes a given [DdsAppDataTxPdu](#page-54-0) to an DDS Wire Interoperability protocol message ([\[6\]](#page-8-7)). The DDS serialized [DdsAppDataTxPdu](#page-54-0) is provided into a [DdsRtpsDataTxPdu](#page-72-0) or [DdsRtpsMulticastDataTxPdu](#page-75-0). Thereby the DDS

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-14-1) [FO\\_RS\\_Dds\\_00004,](#page-14-2) [FO\\_RS\\_Dds\\_00019,](#page-14-3) [FO\\_-](#page-14-4)

dThe Dds BSW shall perform the serialization of a [DdsAppDataTxPdu](#page-54-0) into a [DdsRtpsDataTxPdu](#page-72-0) or a [DdsRtpsMulticastDataTxPdu](#page-75-0). The PDU, which is used by the [DdsDataWriter](#page-84-0) (either [DdsRtpsDataTxPdu](#page-72-0) or [DdsRtpsMulticas](#page-75-0)[tDataTxPdu](#page-75-0)), shall be selected at runtime according to the DDS middleware internal

*Upstream requirements:* [FO\\_RS\\_Dds\\_00002,](#page-14-5) [FO\\_RS\\_Dds\\_00017,](#page-14-6) [FO\\_RS\\_Dds\\_00019,](#page-14-3) [FO\\_-](#page-14-4)

dData produced into a [DdsRtpsDataTxPdu](#page-72-0) or into a [DdsRtpsMulticastDataTx-](#page-75-0)[Pdu](#page-75-0) shall be compliant with the DDS Wire Interoperability protocol (RTPS) defined in [\[6\]](#page-8-7). To guarantee such compliance, the Dds BSW module shall serialize the payload according to the DDS standard serialization rules defined in section 7.4.3.5 of above

dThe Dds BSW module shall serialize AUTOSAR primitive data types as described in [FO\_PRS\_DDS\_00501], according to the standard serialization rules for the equivalent

Table [7.1](#page-21-3) provides the equivalent DDS PRIMITIVE\_TYPEs for the primitive AUTOSAR CP platform data types. For AUTOSAR CP platform data types, please refer to [\[15\]](#page-8-16),

22 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

middleware internal policies decide which target PDU is used.

[RS\\_Dds\\_00020](#page-14-4)

[RS\\_Dds\\_00020](#page-14-4)

<span id="page-21-2"></span>**[CP\_SWS\_Dds\_00728] DDS serialization of primitive types** *Upstream requirements:* [FO\\_RS\\_Dds\\_00004,](#page-14-2) [FO\\_RS\\_Dds\\_00007](#page-14-7)

DDS PRIMITIVE\_TYPE defined in section 7.2.2.2 of [\[14\]](#page-8-15)c

<span id="page-21-3"></span>**Type DDS Type Remark**

boolean Boolean uint8 Byte uint16 UInt16 uint32 UInt32 uint64 UInt64 sint8 Byte sint16 Int16 sint32 Int32 sint64 Int64 uint8\_least Byte uint16\_least UInt16 uint32\_least UInt32

<span id="page-21-0"></span>**[CP\_SWS\_Dds\_00734] DDS Data serialization**

<span id="page-21-1"></span>**[CP\_SWS\_Dds\_00726] DDS-RTPS compliance**

mentioned document ([\[14\]](#page-8-15)).c

policies.c

chapter 8.2

Classic Platform

**Table 7.1: Serialization of primitive AUTOSAR CP platform data types**

dThe Dds BSW module shall serialize ImplementationDataType of category ENUMER-ATION (refer to chapter 5.5.4 of [\[4\]](#page-8-5)) as described in [FO\_PRS\_DDS\_00502], according to the standard serialization rules for DDS ENUM\_TYPE defined in section 7.2.2.4.1.1

dThe Dds BSW module shall serialize ImplementationDataType of category ARRAY (refer to chapter 5.3.4.4 of [\[4\]](#page-8-5)) as described in [FO\_PRS\_DDS\_00507], according to the standard serialization rules for DDS ARRAY\_TYPE defined in section 7.2.2.4.3 of

dThe Dds BSW module shall serialize ImplementationDataType of category STRUC-TURE (refer to chapter 7.2.2.4.4.1 of [\[4\]](#page-8-5)) as described in [FO\_PRS\_DDS\_00503], according to the standard serialization rules for DDS STRUCT\_TYPE defined in section 7.4.3.5 of [\[14\]](#page-8-15). The Dds BSW module shall mark as optional all optional members of

<span id="page-22-3"></span>**[CP\_SWS\_Dds\_CONSTR\_00732] DDS serialization of UNION data type** dImplementationDataType of category UNION (refer to chapter 7.2.2.4.4.2 of [\[4\]](#page-8-5)) are

The Dds BSW configuration validation shall fail in case a DdsTopic links an Implemen-

<span id="page-22-4"></span>**[CP\_SWS\_Dds\_CONSTR\_00733] DDS serialization of POINTER data type** dImplementationDataType of category POINTER (refer to chapter 7.2.2.4.6 of [\[4\]](#page-8-5)) are

The Dds BSW configuration validation shall fail in case a DdsTopic links an Implemen-

23 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-22-0"></span>**[CP\_SWS\_Dds\_00729] DDS serialization of enumeration data types**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00004,](#page-14-2) [FO\\_RS\\_Dds\\_00007](#page-14-7)

<span id="page-22-1"></span>**[CP\_SWS\_Dds\_00730] DDS serialization of ARRAY data type**

<span id="page-22-2"></span>**[CP\_SWS\_Dds\_00731] DDS serialization of STRUCTURE data type**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00004,](#page-14-2) [FO\\_RS\\_Dds\\_00007](#page-14-7)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00004,](#page-14-2) [FO\\_RS\\_Dds\\_00007](#page-14-7)

the structure (refer to section 7.2.2.4.4.5 of [\[14\]](#page-8-15).)c

not managed by the Dds BSW.

not managed by the Dds BSW.

tationDataType which contains a union.c

tationDataType which contains a pointer.c

sint8\_least Byte sint16\_least Int16 sint32\_least Int32 float32 Float32 float64 Float64

of [\[14\]](#page-8-15).c

[\[14\]](#page-8-15).c

Classic Platform

<span id="page-23-3"></span>**[CP\_SWS\_Dds\_00735] Encoding Format and Endianness of Strings in DDS**

dThe Dds BSW module shall encode Strings, as described in [FO\_PRS\_DDS\_00504]

On reception side, the lower layer module forwards DDS data, serialized into a RTPS packet, to the Dds BSW module. The Dds BSW module receives DDS serialized data from the lower layer module as [DdsRtpsDataRxPdu](#page-71-0) or [DdsRtpsMulticas](#page-76-0)[tDataRxPdu](#page-76-0). The Dds BSW module constructs the structured data, by means of the configured ImplementationDataType, performs its own processing, and then it saves

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-14-1) [FO\\_RS\\_Dds\\_00004,](#page-14-2) [FO\\_RS\\_Dds\\_00019,](#page-14-3) [FO\\_-](#page-14-4)

On receiving side, the Dds BSW module shall deserialize a given [DdsRtpsDataRxPdu](#page-71-0) according the DDS Wire Interoperability protocol ([\[6\]](#page-8-7)) to an AUTOSAR compliant PDU. The DDS deserialized [DdsRtpsDataRxPdu](#page-71-0) or [DdsRtpsMulticastDataRxPdu](#page-76-0) is

The Dds module shall provide a Dds\_Transmit function so that the PDU Router is able to initiate the transmission of a upper layer [DdsAppDataTxPdu](#page-54-0). When called, the

Dds\_Transmit function saves the received PDU into the queue and then returns.

For Dds\_Transmit API specific requirements refer to the specific API [Section](#page-35-0) [8.3.3.](#page-35-0)

dThe Dds module shall manage an internal set of queues where incoming transmission

24 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

*Upstream requirements:* [FO\\_RS\\_Dds\\_00004,](#page-14-2) [FO\\_RS\\_Dds\\_00007](#page-14-7)

<span id="page-23-0"></span>**7.2.1.2 Deserialization requirements**

d

and [FO\_PRS\_DDS\_00505], according to Section 7.4.1.1.2 of [\[14\]](#page-8-15).c

raw data into the upper layer PDU to be sent to upper modules.

[RS\\_Dds\\_00020](#page-14-4)

then provided as [DdsAppDataRxPdu](#page-56-0) to upper layers.c

<span id="page-23-4"></span>**[CP\_SWS\_Dds\_00851] Internal transmission queues**

<span id="page-23-1"></span>**7.2.1.3 Transmission Queue management**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015](#page-14-8)

upper layer PDUs shall be stored.c

<span id="page-23-2"></span>**[CP\_SWS\_Dds\_00736] DDS Data deserialization**

Classic Platform

<span id="page-24-1"></span>**[CP\_SWS\_Dds\_00828] Tx queues set processing order**

same period value, their mutual order is not defined.c

<span id="page-24-3"></span>**[CP\_SWS\_Dds\_00838] Tx queue processing rules**

according to the configurated processing algorithm.c

period shall be a multiple of the DdsTxMainFunctionPeriod.

<span id="page-24-2"></span>**[CP\_SWS\_Dds\_00837] Tx queue processing algorithm**

dThe Transmission function (e.g., Dds\_MainFunction\_Tx()) shall establish the tx queues processing order based on the queue specific period. If some queue has the

dFor each queue the Transmission function shall perform all the DDS Middleware processing (QoS management, safety and security tasks, se-rialization) on received data,

The transmission queue shall have its own processing period. The queue specific

If more than one DdsAppDataTxPdu are stored in queue then transmission of next PDU from the Tx queue shall be done after the DDS\_TxConfirmation for previous transmis-

dThe order of the queue processing shall depend by the configurated DdsQueueAlgo-

• **FIFO:** the oldest received transmission upper layer PDU present in queue shall

• **LIFO:** the latest received transmission upper layer PDU present in queue shall

• **VENDOR\_SPECIFIC:** Implementation/Vendor specific processing algorithm

The Dds module shall provide a Dds\_MainFunction\_Tx() function to perform the actual DDS Middleware processing (and subsequent PDU transmission). For

DDSI-RTPS [\[6\]](#page-8-7) supports both UDP unicast and UDP multicast when sending RTPS messages. Also, they aren't mutually exclusive: just one or both can be used in the same domain according to the system's communications design constraints (network

25 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Dds\_MainFunction\_Tx() specific requirements refer to the specific [Section](#page-40-2) [8.5.2.](#page-40-2)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015](#page-14-8)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015](#page-14-8)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015](#page-14-8)

be processed first

be processed first

<span id="page-24-0"></span>**7.2.1.4 Transmission requirements**

sion is received.

rithm:

c

Classic Platform

architecture, performance, safety, security, etc.). To support both unicast and multicast

<span id="page-25-5"></span>**[CP\_SWS\_Dds\_CONSTR\_00865] Unicast transmission** dDuring validation of the configuration, a validation error shall be raised if a [DdsRtpsDataTxPdu](#page-72-0) belongs to a **SoAdSocketConnection** configured with a multicast **SoAdSocketRemoteIpAd-**

<span id="page-25-6"></span>**[CP\_SWS\_Dds\_CONSTR\_00866] Multicast transmission** dDuring validation of the configuration, a validation error shall be raised if a [DdsRtpsMulticastDataTx-](#page-75-0)[Pdu](#page-75-0) belongs to a **SoAdSocketConnection** configured with a unicast **SoAdSocke-**

dThe Dds module shall manage an internal set of queues where incoming reception

dThe reception function (e.g., Dds\_MainFunction\_Rx) shall establish the Rx queues processing order based on the queue period. If some queue has the same

dFor each queue the reception function shall perform all the DDS Middleware operations (QoS management, safety and security tasks, de-serialization) on received data,

The reception queue shall have its own processing period. The queue specific period

dThe order of the queue processing shall depend by the configurated algorithm:

26 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

address, the SoAd shall be properly configured.

<span id="page-25-0"></span>**7.2.1.5 Reception Queue management**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00016](#page-14-9)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00016](#page-14-9)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00016](#page-14-9)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00016](#page-14-9)

lower layer PDUs shall be stored.c

<span id="page-25-4"></span>**[CP\_SWS\_Dds\_00864] Internal reception queues**

<span id="page-25-1"></span>**[CP\_SWS\_Dds\_00825] Rx queues set processing order**

DdsRxQueuePeriod value, their mutual order is not defined.c

<span id="page-25-2"></span>**[CP\_SWS\_Dds\_00834] Rx queue processing rules**

according to the configurated processing algorithm.c

shall be a multiple of the DdsRxMainFunctionPeriod.

<span id="page-25-3"></span>**[CP\_SWS\_Dds\_00836] Rx queue processing algorithm**

**dress**.c

**tRemoteIpAddress**.c

Classic Platform

• **FIFO:** the oldest received lower layer PDU present in queue shall be processed

• **LIFO:** the latest received lower layer PDU present in queue shall be processed

Every reception lower layer PDU which is received by the Ethernet Interface is given to the PDU Router by means of the SoAd. The PDU Router routes those PDUs to the

For Dds\_RxIndication API specific requirements refer to the specific API [Section](#page-36-1) [8.4.1.](#page-36-1)

Similar to transmission, DDSI-RTPS [\[6\]](#page-8-7) supports both UDP unicast and UDP multicast also when receiving RTPS messages. Also, they aren't mutually exclusive: just one or both can be used in the same domain according to the system's communications

To support both unicast and multicast address, the SoAd shall be properly configured.

<span id="page-26-3"></span>**[CP\_SWS\_Dds\_CONSTR\_00867] Unicast reception** dDuring validation of the configuration, a validation error shall be raised if a [DdsRtpsDataRxPdu](#page-71-0) belongs to a **SoAdSocketConnectionGroup** configured with a multicast **SoAdSocketLocalAd-**

<span id="page-26-4"></span>**[CP\_SWS\_Dds\_CONSTR\_00868] Multicast reception** dDuring validation of the configuration, a validation error shall be raised if a [DdsRtpsMulticastDataRxPdu](#page-76-0) belongs to a **SoAdSocketConnectionGroup** configured with a unicast **SoAdSocketLo-**

dIf needed, the DDS middleware shall obtain the timestamp by invoking the **StbM\_GetCurrentTime()** API. The Dds module shall call the API Stbm\_GetCurrentTime() with the configured time base reference (see [DdsSyn-](#page-50-0)

27 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[chronizedTimeBaseRef\)](#page-50-0) to get the Timestamp needed for the RTPS packet.c

design constraints (network architecture, performance, safety, security, etc.).

• **VENDOR\_SPECIFIC:** the order of processing is not specified

Dds reception interface invoking the Dds\_RxIndication callback.

first

first

**dressRef**.c

**calAddressRef**.c

<span id="page-26-1"></span>**7.2.1.7 Timing requirements**

<span id="page-26-2"></span>**[CP\_SWS\_Dds\_00873] Processing timestamp**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015,](#page-14-8) [FO\\_RS\\_Dds\\_00016](#page-14-9)

<span id="page-26-0"></span>**7.2.1.6 Reception requirements**

c

Classic Platform

<span id="page-27-1"></span>**[CP\_SWS\_Dds\_00859] RTPS Timestamp**

<span id="page-27-0"></span>**7.2.2 Security requirements**

tion [\[11\]](#page-8-12).c

<span id="page-27-2"></span>**[CP\_SWS\_Dds\_00750] DDS-security** *Upstream requirements:* [FO\\_RS\\_Dds\\_00009](#page-14-10)

<span id="page-27-3"></span>**[CP\_SWS\_Dds\_00752] MAC usage**

shall still be DDSI-RTPS compliant.c

*Upstream requirements:* [FO\\_RS\\_Dds\\_00009](#page-14-10)

<span id="page-27-4"></span>**[CP\_SWS\_Dds\_00753] CSM library usage** *Upstream requirements:* [FO\\_RS\\_Dds\\_00009](#page-14-10)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-14-1) [FO\\_RS\\_Dds\\_00015](#page-14-8)

mitted PDUs. The responsibility is bound to the DDS middleware.

dThe Timestamp needed for the RTPS packet shall be provided by the **StbM\_GetCurrentTime()** StbM API. The Dds module shall call the API Stbm\_GetCurrentTime() with the configured time base reference (see [DdsSyn-](#page-50-0)

**Note:** The AUTOSAR Dds module is not responsible to time stamp received or trans-

dIn order to be compliant and to intercommunicate with other DDS systems, the Dds BSW module shall implement security mechanisms by using DDS-Security Specifica-

dThe Dds BSW module shall guarantee data-integrity and message authentication at DomainParticipant level by adding a Message Authentication Code (MAC) to the message to be sent, calculated by using symmetric key algorithms. The resulting message

dThe Dds BSW shall configure, for each DomainParticipant, one reference to each CSM job needed: one job to calculate MAC (DdsDomainParticipantCsmAuthenticate-Job) and one to check MAC of received messages (DdsDomainParticipantCsmVerifyJob). For configuration details, refer to [DdsDomainParticipantCryptoInfo](#page-79-0). At sender side, the Dds BSW shall add the resulting MAC of DdsDomainParticipantCsmAuthenticateJob to each message of this DomainParticipant. At receiving side, the

<span id="page-27-5"></span>**[CP\_SWS\_Dds\_CONSTR\_00754] CSM job configuration** dThe CSM **DdsDomain-ParticipantCsmAuthenticateJob** shall be configured to call Csm\_MacGenerate and

The Dds BSW configuration validation shall fail in case the DdsDomainParticipantC[s](#page-68-0)mAuthenticateJob/DdsDomainParticipantCsmVerifyJob related to the same [DdsDo-](#page-68-0)

28 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Dds BSW shall check the result of the DdsDomainParticipantCsmVerifyJob.c

the **DdsDomainParticipantCsmVerifyJob** to call Csm\_MacVerify.

[chronizedTimeBaseRef\)](#page-50-0) to get the Timestamp needed for the RTPS packet.c

Classic Platform

[mainParticipant](#page-68-0) link CSM jobs that are not configured with Csm\_MacGenerate

<span id="page-28-4"></span>**[CP\_SWS\_Dds\_CONSTR\_00743] CSM key configuration** dEach CSM authenticate/verify pair, related to a single DomainParticipant, shall use the same keys (only simmetric-key algorithms are supported). For each DomainParticipant, the CSM used

The Dds BSW configuration validation shall fail in case the DdsDomainParticipantCsmAuthenticateJob/DdsDomainParticipantCsmVerifyJob related to the same DdsDo-

dIf the MAC calculation fails (e.g., the Csm\_MacGenerate() or Csm\_MacVerify() return any error), the Dds BSW module shall call the API Det\_ReportRuntimeError() with the DDS\_E\_CSM\_LIBRARY\_ERROR runtime error code and discard the message to be

In this case, during transmission the Dds BSW shall call the PduR\_DdsTxConfirmation

dAt receiving side, if the MAC check fails, the Dds BSW module shall call the API Det\_ReportRuntimeError() with the DDS\_E\_CSM\_CHECK\_FAILED rutime error code

dThe Dds BSW module shall, as described in [FO\_PRS\_DDS\_00601], use submessages which have counters, e.g., AckNack, Data and DataFrag, etc., to guarantee safety mechanisms against Repetition or Insertion of Information faults. At receiving side, if a message with a duplicated counter is received, the Dds BSW module shall discard the message and call the API Det\_ReportRuntimeError() with the

29 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-28-3"></span>**[CP\_SWS\_Dds\_00761] Repetition or Insertion of Information**

For configuration details, refer to [DdsDomainParticipantCryptoInfo](#page-79-0).c

mainParticipant link CSM jobs that are not configured with the same key.

For configuration details, refer to [DdsDomainParticipantCryptoInfo](#page-79-0).c

and Csm\_MacVerify respectly.

jobs shall be configured with the same keys.

<span id="page-28-1"></span>**[CP\_SWS\_Dds\_00756] MAC calculation failure**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00009](#page-14-10)

function with result = E\_NOT\_OK.c

and discard the message.c

<span id="page-28-0"></span>**7.2.3 Safety requirements**

<span id="page-28-2"></span>**[CP\_SWS\_Dds\_00758] MAC check failure** *Upstream requirements:* [FO\\_RS\\_Dds\\_00009](#page-14-10)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00010](#page-14-11)

DDS\_E\_SAMPLE\_REJECTED runtime error code.c

sent.

Classic Platform

<span id="page-29-2"></span>**[CP\_SWS\_Dds\_00762] Loss or Incorrect sequence of Information**

<span id="page-29-0"></span>**[CP\_SWS\_Dds\_00763] Delay of Information - sending checks**

<span id="page-29-1"></span>**[CP\_SWS\_Dds\_00764] Delay of Information - receiving checks**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00005,](#page-14-12) [FO\\_RS\\_Dds\\_00010](#page-14-11)

<span id="page-29-3"></span>**[CP\_SWS\_Dds\_00766] Corruption of Information**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00010](#page-14-11)

<span id="page-29-4"></span>**[CP\_SWS\_Dds\_00769] CRC check failure** *Upstream requirements:* [FO\\_RS\\_Dds\\_00010](#page-14-11)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00005,](#page-14-12) [FO\\_RS\\_Dds\\_00010](#page-14-11)

dThe Dds BSW module shall, as described in [FO\_PRS\_DDS\_00602], use submessages which have counters, e.g., AckNack, Data and DataFrag, etc., to guarantee safety mechanisms against Loss or Incorrect sequence of Information faults. At receiving side, if a message with a non-consecutive counter is received, the Dds BSW module shall discard the message and call the API Det\_ReportRuntimeError() with the

The Dds BSW module shall use QoSs able to monitor timeouts, such as DEADLINE, LATENCY\_BUDGET, LIFESPAN and TIME\_BASED\_FILTER (refer respectively to [DdsDeadline](#page-110-0), [DdsLatencyBudget](#page-111-0), [DdsLifespan](#page-120-0) and [DdsTimeBasedFilter](#page-116-0)) to guarantee safety mechanisms against Delay of Information fault (take [\[1\]](#page-8-2) for details

dAt sending side, if some timing constraint is not fulfilled, the Dds BSW module shall, as described in [FO\_PRS\_DDS\_00603], discard the message and call the API Det\_ReportRuntimeError() with the DDS\_E\_SENDER\_TIMING\_MISSED runtime er-

dAt receiving side, if some timing constraint is not fulfilled, the Dds BSW module shall, as described in [FO\_PRS\_DDS\_00603], discard the message and call the API Det\_ReportRuntimeError() with the DDS\_E\_RECEIVER\_TIMING\_MISSED run-

dThe Dds BSW module shall, as described in [FO\_PRS\_DDS\_00604], use CRC check

dOn received side, if the CRC check fails, the Dds BSW module shall, as described in [FO\_PRS\_DDS\_00604], call the API Det\_ReportRuntimeError() with the

30 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

DDS\_E\_CRC\_CHECK\_FAILED runtime error code and discard the message.c

to guarantee safety mechanisms against Corruption of Information fault.c

*Upstream requirements:* [FO\\_RS\\_Dds\\_00010](#page-14-11)

DDS\_E\_SAMPLE\_LOST runtime error code.c

on those QoS policies).

ror code.c

time error code.c

Classic Platform

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[3\]](#page-8-4) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-30-4"></span>**[CP\_SWS\_Dds\_00772] Definiton of development errors in module Dds**

<span id="page-30-3"></span>**[CP\_SWS\_Dds\_00773] Definiton of runtime errors in module Dds**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00005,](#page-14-12) [FO\\_RS\\_Dds\\_00009,](#page-14-10) [FO\\_RS\\_Dds\\_00010,](#page-14-11) [FO\\_-](#page-14-8)

*Type of error Related error code Error value* Upper layer module request rejected DDS\_E\_U\_PDUID\_REJECTED 0x10 Lower layer notify ignored DDS\_E\_L\_PDUID\_IGNORED 0x11 CSM library error DDS\_E\_CSM\_LIBRARY\_ERROR 0x30 CSM check error DDS\_E\_CSM\_CHECK\_FAILED 0x40 CRC check failed DDS\_E\_CRC\_CHECK\_FAILED 0x41 Sample rejected DDS\_E\_SAMPLE\_REJECTED 0x42 Sample lost DDS\_E\_SAMPLE\_LOST 0x43 Timing constraints missed at receiver side DDS\_E\_RECEIVER\_TIMING\_MISSED 0x44

5

31 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[RS\\_Dds\\_00015,](#page-14-8) [FO\\_RS\\_Dds\\_00016](#page-14-9)

*Type of error Related error code Error value* Module not initialized DDS\_E\_UNINIT 0x00 Null pointer has been passed as an argument DDS\_E\_PARAM\_POINTER 0x02 Invalid Upper Layer PduId DDS\_E\_U\_PDUID\_INVALID 0x03 Invalid Lower Layer PduId DDS\_E\_L\_PDUID\_INVALID 0x04

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015,](#page-14-8) [FO\\_RS\\_Dds\\_00016](#page-14-9)

<span id="page-30-0"></span>**7.3 Error Classification**

the respective subsections below.

<span id="page-30-1"></span>**7.3.1 Development Errors**

<span id="page-30-2"></span>**7.3.2 Runtime Errors**

BSW modules.

d

c

d

Classic Platform

4 *Type of error Related error code Error value* Timing constraints missed at sender side DDS\_E\_SENDER\_TIMING\_MISSED 0x45 Internal error DDS\_INTERNAL\_ERROR 0x46

32 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

c

<span id="page-31-0"></span>**7.3.3 Production Errors**

There are no production errors.

<span id="page-31-1"></span>**7.3.4 Extended Production Errors**

There are no extended production errors.

Classic Platform

<span id="page-32-0"></span>**8 API specification**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00007](#page-14-7)

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

In this chapter all types included from the following files are listed.

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

Csm Rte\_Csm\_Type.h Crypto\_OperationModeType

ComStack\_Types.h PduLengthType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

StbM.h StbM\_VirtualLocalTimeType

5

33 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Std\_Types.h Std\_VersionInfoType

<span id="page-32-5"></span>**[CP\_SWS\_Dds\_00802] Definition of datatype Dds\_ConfigType**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00007,](#page-14-7) [SRS\\_BSW\\_00405](#page-15-0)

<span id="page-32-6"></span>*Type* –

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType

<span id="page-32-4"></span>**[CP\_SWS\_Dds\_00801] Definition of imported datatypes of module Dds**

<span id="page-32-1"></span>**8.1 Imported types**

d

Comtype

StbM

c

d

<span id="page-32-2"></span>**8.2 Type definitions**

<span id="page-32-3"></span>**8.2.1 Dds\_ConfigType**

*Name* Dds\_ConfigType *Kind* Structure

*Elements* implementation specific

Classic Platform

4

specific

*Description* This is the type of the data structure containing the initialization data for Dds.

This is a list of functions provided for upper layer modules.

<span id="page-33-2"></span>**[CP\_SWS\_Dds\_00810] Definition of API function Dds\_Init**

*Upstream requirements:* [SRS\\_BSW\\_00405,](#page-15-0) [SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_BSW\\_00414](#page-15-2)

[const Dds\\_ConfigType\\*](#page-32-6) Dds\_ConfigPtr

*Parameters (in)* Dds\_ConfigPtr Pointer to a selected configuration structure

*Description* This service initializes interfaces and variables of the AUTOSAR Dds layer.

dThe function Dds\_Init shall initialize all Entities to "enabled" state.c

dThe function Dds\_Init shall initialize all module-related variables and constants ac-

34 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

*Available via* Dds.h

<span id="page-33-1"></span>**8.3.1 Dds\_Init**

<span id="page-33-0"></span>**8.3 Function definitions**

*Service Name* Dds\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dds.h

cording to the configuration.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Dds\_Init (

)

<span id="page-33-3"></span>**[CP\_SWS\_Dds\_00811] Dds\_Init behaviour**

<span id="page-33-4"></span>**[CP\_SWS\_Dds\_00812] Dds\_Init - Entity state**

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-15-1)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-15-1)

c

d

c

*Comment* The content of the initialization data structure is implementation

Classic Platform

<span id="page-34-3"></span>**[CP\_SWS\_Dds\_00813] Dds\_Init - Queue state**

dThe function Dds\_Init shall empty all internal queues.c

<span id="page-34-1"></span>**[CP\_SWS\_Dds\_00820] Definition of API function Dds\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

*Upstream requirements:* [SRS\\_BSW\\_00402,](#page-15-3) [SRS\\_BSW\\_00407,](#page-15-4) [SRS\\_BSW\\_00411,](#page-15-5) [SRS\\_BSW\\_-](#page-15-6)

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

dIf development error detection for the Dds module is enabled, then the function Dds\_GetVersionInfo shall check whether the parameter VersioninfoPtr is a NULL pointer (NULL\_PTR). If VersioninfoPtr is a NULL pointer, then the function Dds\_GetVersionInfo shall raise the development error DDS\_E\_PARAM\_POINTER.c

35 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[00374,](#page-15-6) [SRS\\_BSW\\_00379,](#page-15-7) [SRS\\_BSW\\_00003,](#page-14-13) [SRS\\_BSW\\_00318](#page-15-8)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-15-1)

<span id="page-34-0"></span>**8.3.2 Dds\_GetVersionInfo**

*Service Name* Dds\_GetVersionInfo

*Service ID [hex]* 0x01

*Return value* None

*Available via* Dds.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void Dds\_GetVersionInfo (

*Description* Returns the version information of this module.

<span id="page-34-2"></span>**[CP\_SWS\_Dds\_00821] Dds\_GetVersion - Null VersionInfoPtr**

)

*Upstream requirements:* [SRS\\_BSW\\_00003](#page-14-13)

d

c

Classic Platform

<span id="page-35-0"></span>**8.3.3 Dds\_Transmit**

*Service Name* Dds\_Transmit

*Sync/Async* Synchronous

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dds.h

*Syntax* Std\_ReturnType Dds\_Transmit (

)

*Description* Request for transmitting a message.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015](#page-14-8)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015](#page-14-8)

<span id="page-35-1"></span>**[CP\_SWS\_Dds\_00852] Dds\_Transmit - Error conditions**

• Dds module is not initialized (DDS\_E\_UNINIT)

d

c

c

c

<span id="page-35-3"></span>**[CP\_SWS\_Dds\_00831] Definition of API function Dds\_Transmit**

PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

dThe function Dds\_Transmit shall call the Det\_ReportError, if development error detec-

dIf upper layer module transmission request cannot be accepted or the proper transmission queue is full, Dds\_Transmit shall call the API Det\_ReportRuntimeError with the

36 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

runtime error code DDS\_E\_U\_PDUID\_REJECTED and then return E\_NOT\_OK.

tion is enabled and if function call has failed because of the following reasons:

• PduInfoPtr equals NULL\_PTR (DDS\_E\_PARAM\_POINTER).

<span id="page-35-2"></span>**[CP\_SWS\_Dds\_00854] Dds\_Transmit - DDS\_E\_U\_PDUID\_REJECTED**

• Invalid upper layer TxPduId (DDS\_E\_U\_PDUID\_INVALID).

*Upstream requirements:* [SRS\\_BSW\\_00402,](#page-15-3) [SRS\\_BSW\\_00407,](#page-15-4) [SRS\\_BSW\\_00411,](#page-15-5) [SRS\\_BSW\\_-](#page-15-6)

[00374,](#page-15-6) [SRS\\_BSW\\_00379,](#page-15-7) [SRS\\_BSW\\_00003,](#page-14-13) [SRS\\_BSW\\_00318](#page-15-8)

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

Classic Platform

<span id="page-36-2"></span>**[CP\_SWS\_Dds\_00855] Dds\_Transmit - E\_OK**

This is a list of functions provided for other modules.

dIf upper layer module transmission request can be accepted, Dds\_Transmit shall store the transmission upper layer PDU into the proper transmission queue, update

the queue offset which indicates where to store new PDUs and return E\_OK.c

<span id="page-36-3"></span>**[CP\_SWS\_Dds\_00841] Definition of callback function Dds\_RxIndication**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015](#page-14-8)

<span id="page-36-0"></span>**8.4 Callback notifications**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00016](#page-14-9)

*Syntax* void Dds\_RxIndication (

)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00016](#page-14-9)

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Description* Indication of a received PDU from the PDU Router interface module.

<span id="page-36-4"></span>**[CP\_SWS\_Dds\_00861] Dds\_RxIndication - Error conditions**

• PduInfoPtr equals NULL\_PTR (DDS\_E\_PARAM\_POINTER).

• Dds module is not initialized (DDS\_E\_UNINIT)

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

dThe function Dds\_RxIndication shall call the Det\_ReportError, if development error detection is enabled and if function call has failed because of the following reasons:

37 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

to a buffer (SduDataPtr) containing the PDU, and the MetaData

*Service Name* Dds\_RxIndication

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dds.h

*Sync/Async* Synchronous

<span id="page-36-1"></span>**8.4.1 Dds\_RxIndication**

d

c

Classic Platform

• Invalid lower layer RxPduId (DDS\_E\_L\_PDUID\_INVALID).

*Upstream requirements:* [FO\\_RS\\_Dds\\_00016](#page-14-9)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00016](#page-14-9)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015](#page-14-8)

*Syntax* void Dds\_TxConfirmation (

)

a PDU.

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

*Service Name* Dds\_TxConfirmation

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dds.h

*Sync/Async* Synchronous

<span id="page-37-0"></span>**8.4.2 Dds\_TxConfirmation**

code DDS\_E\_L\_PDUID\_IGNORED and return.c

this PDU into the proper internal queue and return.c

<span id="page-37-3"></span>**[CP\_SWS\_Dds\_00863] Dds\_RxIndication - OK condition**

<span id="page-37-2"></span>**[CP\_SWS\_Dds\_00862] Dds\_RxIndication - DDS\_E\_L\_PDUID\_IGNORED**

dIf the reception lower layer PDU cannot be accepted or the proper internal queue is full, Dds\_RxIndication shall call the API Det\_ReportRuntimeError with the runtime error

dIf the reception lower layer PDU can be accepted, the Dds\_RxIndication shall store

<span id="page-37-1"></span>**[CP\_SWS\_Dds\_00843] Definition of callback function Dds\_TxConfirmation**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The PDU Router interface module confirms the transmission of a PDU, or the failure to transmit

38 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

c

d

c

Classic Platform

<span id="page-38-2"></span>**[CP\_SWS\_Dds\_00871] Dds\_TxConfirmation - Error conditions**

• Dds module is not initialized (DDS\_E\_UNINIT)

• Invalid TxPduId (DDS\_E\_L\_PDUID\_INVALID).

<span id="page-38-3"></span>**[CP\_SWS\_Dds\_00872] Dds\_TxConfirmation behaviour**

dThe function Dds\_TxConfirmation() shall call the Det\_ReportError(), if development error detection is enabled and if function call has failed because of the following rea-

dDds\_TxConfirmation shall call the API PduR\_DdsTxConfirmation with the PduId of the upper layer PDU which caused the transmission and the same result parameter

<span id="page-38-1"></span>**[CP\_SWS\_Dds\_00835] Definition of callback function Dds\_TriggerTransmit**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015](#page-14-8)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015](#page-14-8)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015](#page-14-8)

)

*Syntax* Std\_ReturnType Dds\_TriggerTransmit (

PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. 5

39 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

data in SduLength.

number of copied bytes.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

*Service Name* Dds\_TriggerTransmit

*Service ID [hex]* 0x41

*Parameters (out)* None

*Sync/Async* Synchronous

<span id="page-38-0"></span>**8.4.3 Dds\_TriggerTransmit**

sons:

c

d

and return.c

Classic Platform

4 *Description* Within this API, the upper layer module (called module) shall check whether the available data

dThe function Dds\_TriggerTransmit() shall call the Det\_ReportError(), if development error detection is enabled and if function call has failed because of the following rea-

dWithin the function Dds\_TriggerTransmit(), the Dds BSW shall copy the contents of its PDU transmit buffer to the PDU buffer given by PduInfoPtr->SduDataPtr and update

dIf another Dds\_TriggerTransmit() request on the same PduId is not yet completed, the function Dds\_TriggerTransmit() shall call the Det\_ReportRuntimeError() with the code

<span id="page-39-3"></span>**[CP\_SWS\_Dds\_CONSTR\_00884] Dds\_TriggerTransmit limitation** dThe Dds\_TriggerTransmit() function can be called only by lower-layer module. During validation of configuration, the LdCom configuration shall be checked. If any I-PDU belonging to Dds BSW has a non NULL value for LdComTxTriggerTransmit, the

40 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

validation shall return an error and the configuration shall be rejected as invalid.c

<span id="page-39-0"></span>**[CP\_SWS\_Dds\_00881] Dds\_TriggerTransmit - Error conditions**

• PduInfoPtr equals NULL\_PTR (DDS\_E\_PARAM\_POINTER).

• Invalid lower layer TxPduId (DDS\_E\_L\_PDUID\_INVALID).

PduInfoPtr->SduLength with length of the copied data accordingly.c

<span id="page-39-2"></span>**[CP\_SWS\_Dds\_00883] Dds\_TriggerTransmit - Error conditions**

• Dds module is not initialized (DDS\_E\_UNINIT)

<span id="page-39-1"></span>**[CP\_SWS\_Dds\_00882] Dds\_TriggerTransmit behaviour**

*Available via* Dds.h

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015](#page-14-8)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015](#page-14-8)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015](#page-14-8)

DDS\_E\_L\_PDUID\_IGNORED.c

c

sons:

c

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

Classic Platform

Following functions are called directly by Basic Software Scheduler. They have no

<span id="page-40-5"></span>**[CP\_SWS\_Dds\_00823] Definition of scheduled function Dds\_MainFunction\_Rx**

dIf, during processing of the Dds\_MainFunction\_Rx() any error or violation occurred, the Dds\_MainFunction\_Rx shall call the Det\_ReportRuntimeError() with the

dIf, during processing of the Dds\_MainFunction\_Rx(), everything is ok, the Dds\_MainFunction\_Rx shall find the proper readers to manage the reception of data and shall call the API PduR\_DdsRxIndication with the resulting upper layer PDU as

Into the Dds\_MainFunction\_Tx function all the DDS Middleware processing for trasmission shall be performed. Internal DDS processing is out of the scope of the SWS: it is vendor-specific (as soon as the implementation is compliant with DDS OMG Specification ([\[1\]](#page-8-2)). In the following section there are requirements needed to specify AUTOSAR

41 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

*Upstream requirements:* [SRS\\_BSW\\_00424,](#page-15-9) [SRS\\_BSW\\_00433,](#page-15-10) [SRS\\_BSW\\_00373](#page-15-11)

*Description* Scheduled function of the Dds module for reception purpose

<span id="page-40-3"></span>**[CP\_SWS\_Dds\_00826] Dds\_MainFunction\_Rx - Error conditions**

DDS\_INTERNAL\_ERROR code, drop received data and return.c

<span id="page-40-4"></span>**[CP\_SWS\_Dds\_00827] Dds\_MainFunction\_Rx - OK conditions**

return value and no parameter. All functions shall be non-reentrant

<span id="page-40-0"></span>**8.5 Scheduled functions**

<span id="page-40-1"></span>**8.5.1 Dds\_MainFunction\_Rx**

*Service Name* Dds\_MainFunction\_Rx

*Service ID [hex]* 0x10

input parameter.c

APIs.

<span id="page-40-2"></span>**8.5.2 Dds\_MainFunction\_Tx**

*Available via* SchM\_Dds.h

*Syntax* void Dds\_MainFunction\_Rx ( void )

*Upstream requirements:* [FO\\_RS\\_Dds\\_00016](#page-14-9)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00016](#page-14-9)

d

c

Classic Platform

<span id="page-41-3"></span>**[CP\_SWS\_Dds\_00824] Definition of scheduled function Dds\_MainFunction\_Tx**

dIf, during processing of the Dds\_MainFunction\_Tx() any error or violation occurred, the Dds\_MainFunction\_Tx shall call the Det\_ReportRuntimeError() with the DDS\_INTERNAL\_ERROR code, shall call the PduR\_DdsTxConfirmation with result =

dIf, during processing of the Dds\_MainFunction\_Tx(), everything is ok, the Dds\_MainFunction\_Tx shall find the proper writers to manage the transmission of data and shall call the API PduR\_DdsTransmit with the resulting lower layer PDU as input

42 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

*Upstream requirements:* [SRS\\_BSW\\_00424,](#page-15-9) [SRS\\_BSW\\_00433,](#page-15-10) [SRS\\_BSW\\_00373](#page-15-11)

*Description* Scheduled function of the Dds module for transmission purpose

<span id="page-41-1"></span>**[CP\_SWS\_Dds\_00829] Dds\_MainFunction\_Tx - Error conditions**

<span id="page-41-2"></span>**[CP\_SWS\_Dds\_00830] Dds\_MainFunction\_Tx - OK conditions**

In this chapter all interfaces required from other modules are listed.

d

c

parameter.c

*Service Name* Dds\_MainFunction\_Tx

*Service ID [hex]* 0x11

*Available via* SchM\_Dds.h

*Syntax* void Dds\_MainFunction\_Tx ( void )

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015](#page-14-8)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00015](#page-14-8)

<span id="page-41-0"></span>**8.6 Expected interfaces**

E\_NOT\_OK, shall drop received data and return.c

Classic Platform

been configured then this callout shall be called.

confirms the transmission of a PDU, or the failure to

communication interface module.

transmit a PDU.

Length data bytes.

0x42F0E1EBA9EA3693.

to by the MAC pointer.

function call).

generated with the given data.

Length data bytes, using the polynomial

This CRC routine is used by E2E Profile 7.

and stores the MAC in the memory location pointed

Timebase status) and user data details Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

<span id="page-42-2"></span>**[CP\_SWS\_Dds\_00832] Definition of mandatory interfaces required by module**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00005,](#page-14-12) [FO\\_RS\\_Dds\\_00009,](#page-14-10) [FO\\_RS\\_Dds\\_00010,](#page-14-11) [FO\\_-](#page-14-8)

[RS\\_Dds\\_00015,](#page-14-8) [FO\\_RS\\_Dds\\_00016](#page-14-9)

Det\_ReportError Det.h Service to report development errors.

PduR\_DdsTransmit PduR\_Dds.h Requests transmission of a PDU.

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

PduR\_DdsRxIndication PduR\_Dds.h Indication of a received PDU from a lower layer

PduR\_DdsTxConfirmation PduR\_Dds.h The lower layer communication interface module

<span id="page-42-3"></span>**[CP\_SWS\_Dds\_00833] Definition of optional interfaces requested by module Dds**

Crc\_CalculateCRC32 Crc.h This service makes a CRC32 calculation on Crc\_

Crc\_CalculateCRC64 Crc.h This service makes a CRC64 calculation on Crc\_

Csm\_MacGenerate Csm.h Uses the given data to perform a MAC generation

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is

StbM\_GetCurrentTime StbM.h Returns a time tuple (Local time, Global time and

43 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

*Upstream requirements:* [FO\\_RS\\_Dds\\_00005,](#page-14-12) [FO\\_RS\\_Dds\\_00009,](#page-14-10) [FO\\_RS\\_Dds\\_00010](#page-14-11)

*API Function Header File Description*

*API Function Header File Description*

<span id="page-42-0"></span>**8.6.1 Mandatory interfaces**

<span id="page-42-1"></span>**8.6.2 Optional interfaces**

**Dds**

d

c

d

c

Classic Platform

44 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-43-0"></span>**8.6.3 Configurable interfaces**

None.

Classic Platform

«module» Dds

PduR\_DdsTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Dds\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

-

SoAd\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

-

 

«module» PduR

PduR\_LdComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

alt Dds\_MainFunction\_Tx event

**Figure 9.1: Dds transmission path**

45 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-44-0"></span>**9 Sequence diagrams**

<span id="page-44-2"></span>**9.1.1 Dds message transmission**

LdCom\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

«module» LdCom

<span id="page-44-1"></span>**9.1 Transmission**

«module» Rte

alt Publish data

Classic Platform

«module» SoAd

«module» Dds

PduR\_SoAdTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_DdsTxConfirmation(PduIdType, Std\_ReturnType)

Dds\_TxConfirmation(PduIdType, Std\_ReturnType)

«module» Dds

(from Dds)

PduR\_DdsTriggerTransmit(PduIDType,Std\_ReturnType)

Std\_ReturnType Dds\_TriggerTransmit(PduIdType TxPduId, PduInfoType \*PduInfoPtr)

«module» PduR

**Figure 9.2: Dds transmission confirmation path**

«module» PduR

(from PduR)

**Figure 9.3: Dds trigger transmission path**

46 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-45-0"></span>**9.1.2 Dds message transmission confirmation**

Rte\_LdComCbkTxConfirmation\_<sn>(Std\_ReturnType)

<span id="page-45-1"></span>**9.1.3 Dds message trigger transmission**

«module» LdCom

(from LdCom)

«module» Rte

alt Callback

«module» Rte

(from Rte)

alt Callback

«module» LdCom

> LdCom\_TxConfirmation (PduIdType, Std\_ReturnType)

Classic Platform

«module» SoAd

«module» SoAd

(from SoAd)

«module» Dds

PduR\_SoAdRxIndication(PduIdType, const PduInfoType\*)

PduR\_DdsRxIndication(PduIdType, const PduInfoType\*)

Dds\_RxIndication(PduIdType, const PduInfoType\*)

«module» PduR

alt Dds\_MainFunction\_Rx event

**Figure 9.4: Dds reception path**

47 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

alt

LdCom\_RxIndication(PduIdType, const PduInfoType\*)

<span id="page-46-0"></span>**9.2 Reception**

«module» Rte

<span id="page-46-1"></span>**9.2.1 Dds received indication event**

Rte\_LdComCbkRxIndication\_<sn>(const PduInfoType\*)

«module» LdCom

Classic Platform

«module» SoAd

 

 

AUTOSAR CP R24-11

-

<span id="page-47-0"></span>**10 Configuration specification**

<span id="page-47-1"></span>**10.1 How to read this chapter**

**Module Name** Dds

**Post-Build Variant Support** true

SWS\_BSWGeneral.

<span id="page-47-3"></span>**10.2.1 Dds**

**Included Containers**

c

Dds.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-47-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-47-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

intend to leave Chapter [10.1](#page-47-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-128-0) specifies published information of the module Dds.

<span id="page-47-2"></span>**10.2 Containers and configuration parameters**

<span id="page-47-5"></span>**[ECUC\_Dds\_00001] Definition of EcucModuleDef Dds** d

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[DdsConfig](#page-51-1) 1 This container contains the configuration parameters and sub

[DdsGeneral](#page-48-1) 1 This container lists the general configuration parameters for the Dds module.

48 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-47-4"></span>containers of the AUTOSAR Dds module.

**Description** Configuration of the Dds module.

**Container Name Multiplicity Scope / Dependency**

In the picture below, the UML diagram of Dds BSW is shown:

The following chapters summarize all configuration parameters.

Classic Platform

DdsGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

<span id="page-48-1"></span>**Figure 10.1: Dds model**

<span id="page-48-4"></span>**[ECUC\_Dds\_00002] Definition of EcucParamConfContainerDef DdsGeneral** d

**Description** This container lists the general configuration parameters for the Dds module.

<span id="page-48-3"></span>**[ECUC\_Dds\_00003] Definition of EcucBooleanParamDef DdsDevErrorDetect** d

<span id="page-48-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

5

49 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Parameter Name Multiplicity ECUC ID**

[DdsDevErrorDetect](#page-48-2) 1 [\[ECUC\\_Dds\\_00003\]](#page-48-3) [DdsMainRxFunctionPeriod](#page-49-0) 1 [\[ECUC\\_Dds\\_00004\]](#page-49-1) [DdsMainTxFunctionPeriod](#page-49-2) 1 [\[ECUC\\_Dds\\_00127\]](#page-49-3) [DdsSynchronizedTimeBaseRef](#page-50-0) 0..1 [\[ECUC\\_Dds\\_00128\]](#page-50-1)

+container

Dds: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-48-0"></span>**10.2.2 Dds General**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** DdsGeneral **Parent Container** [Dds](#page-47-4)

**Parameter Name** DdsDevErrorDetect **Parent Container** [DdsGeneral](#page-48-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false Classic Platform

4

<span id="page-49-1"></span>**[ECUC\_Dds\_00004] Definition of EcucFloatParamDef DdsMainRxFunctionPeriod**

**Description** This parameter defines the cycle time in seconds of the periodic call of the Dds\_Main

**Link time** –

**Post-build time** –

<span id="page-49-3"></span>**[ECUC\_Dds\_00127] Definition of EcucFloatParamDef DdsMainTxFunctionPeriod**

**Description** This parameter defines the cycle time in seconds of the periodic call of the Dds\_Main

**Link time** –

**Post-build time** –

50 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parent Container** [DdsGeneral](#page-48-1)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DdsGeneral](#page-48-1)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Parameter Name** DdsMainTxFunctionPeriod

**Type** EcucFloatParamDef

<span id="page-49-2"></span>Function\_Tx.

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Parameter Name** DdsMainRxFunctionPeriod

<span id="page-49-0"></span>Function\_Rx.

c

d

c

d

c

Classic Platform

<span id="page-50-1"></span>**[ECUC\_Dds\_00128] Definition of EcucReferenceDef DdsSynchronizedTimeBase**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

DdsDevErrorDetect: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

DdsMainRxFunctionPeriod: EcucFloatParamDef

DdsMainTxFunctionPeriod: EcucFloatParamDef

DdsSynchronizedTimeBaseRef: EcucReferenceDef

requiresSymbolicNameValue = true

**Figure 10.2: Dds General**

51 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+reference

+parameter

+parameter

**Parameter Name** DdsSynchronizedTimeBaseRef

**Description** Reference to a StbM Synchronized Time Base.

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Parent Container** [DdsGeneral](#page-48-1)

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

DdsGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

Dds: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Ref** d

c

Classic Platform

<span id="page-50-0"></span>AUTOSAR CP R24-11

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMSynchronizedTimeBaseIdentifier: EcucIntegerParamDef

symbolicNameValue = true

+parameter

min = 0 max = 65535

+destination

<span id="page-51-2"></span>**[ECUC\_Dds\_00005] Definition of EcucParamConfContainerDef DdsConfig** d

**Description** This container contains the configuration parameters and sub containers of the

[DdsAppDataRxPduCollection](#page-55-0) 0..1 Collection of upper layer Rx PDUs towards the application layer. [DdsAppDataTxPduCollection](#page-53-0) 0..1 Collection of upper layer Tx PDUs towards the application layer.

52 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-51-1"></span>AUTOSAR Dds module.

[DdsDomainParticipantCollection](#page-65-1) 0..1 Collection of DDS Domain Participants.

**Container Name Multiplicity Scope / Dependency**

[DdsRxQueueCollection](#page-57-1) 0..1 Collection of Rx queues. [DdsTxQueueCollection](#page-62-0) 0..1 Collection of Tx queues.

<span id="page-51-0"></span>**10.2.3 Dds Config**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Container Name** DdsConfig **Parent Container** [Dds](#page-47-4)

Classic Platform

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

DdsAppDataTxPduCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

<span id="page-52-0"></span>**10.2.3.1 DdsAppDataPduCollection**

[DdsAppDataRxPduCollection](#page-55-0) is shown:

containers).

+subContainer

+subContainer

+subContainer

DdsDomainParticipantCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsRxQueueCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsTxQueueCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsAppDataRxPduCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: Dds Config**

The [DdsAppDataTxPduCollection](#page-53-0) and [DdsAppDataRxPduCollection](#page-55-0) containers model the pool of all the upper layer PDUs (respectively Tx and Rx) used for interaction between application layers and the Dds module. They are used just to have a unique definition points for all the upper layer PDUs (they are simply containers of

In the picture below, the UML diagram of [DdsAppDataTxPduCollection](#page-53-0) and

53 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Dds: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

DdsConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

Classic Platform

AUTOSAR CP R24-11

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DdsRxQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DdsTxQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DdsAppDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsAppDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsAppDataTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

DdsAppDataRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsAppDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

**Figure 10.4: Dds Upper layer Pdus**

<span id="page-53-1"></span>**[ECUC\_Dds\_00131] Definition of EcucParamConfContainerDef DdsAppDataTx**

<span id="page-53-0"></span>**Pre-compile time** X All Variants

**Description** Collection of upper layer Tx PDUs towards the application layer.

**Link time** –

**Post-build time** –

[DdsAppDataTxPdu](#page-54-0) 0..65535 The upper layer PDU used to transmit data from Application to DDS itself.

54 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

+reference

DdsAppDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+subContainer

+subContainer

**10.2.3.1.1 DdsAppDataTxPduCollection**

**Container Name** DdsAppDataTxPduCollection

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [DdsConfig](#page-51-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

DdsConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsAppDataRxPduCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**PduCollection** d

+subContainer

DdsAppDataTxPduCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Classic Platform

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

DdsAppDataRxPduId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 65535

DdsAppDataTxPduId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 65535

+destination

+parameter

+destination

+parameter

<span id="page-54-3"></span>**[ECUC\_Dds\_00132] Definition of EcucParamConfContainerDef DdsAppDataTx**

<span id="page-54-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** The upper layer PDU used to transmit data from Application to DDS itself.

**Link time** –

**Parameter Name Multiplicity ECUC ID**

[DdsAppDataTxPduId](#page-54-1) 1 [\[ECUC\\_Dds\\_00133\]](#page-54-2) [DdsAppDataTxPduRef](#page-55-1) 1 [\[ECUC\\_Dds\\_00134\]](#page-55-2)

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

55 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-54-2"></span>**[ECUC\_Dds\_00133] Definition of EcucIntegerParamDef DdsAppDataTxPduId** d

<span id="page-54-1"></span>**Pre-compile time** X All Variants

**10.2.3.1.1.1 DdsAppDataTxPdu**

**Container Name** DdsAppDataTxPdu

**Parameter Name** DdsAppDataTxPduId **Parent Container** [DdsAppDataTxPdu](#page-54-0) **Description** The current pdu local id.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Parent Container** [DdsAppDataTxPduCollection](#page-53-0)

**Pdu** d

Classic Platform

<span id="page-55-2"></span>**[ECUC\_Dds\_00134] Definition of EcucReferenceDef DdsAppDataTxPduRef** d

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

**Link time** –

**Post-build time** –

<span id="page-55-3"></span>**[ECUC\_Dds\_00178] Definition of EcucParamConfContainerDef DdsAppDataRx**

<span id="page-55-0"></span>**Pre-compile time** X All Variants

**Description** Collection of upper layer Rx PDUs towards the application layer.

**Link time** –

**Post-build time** –

[DdsAppDataRxPdu](#page-56-0) 0..65535 The upper layer PDU used to send received data from DDS to Application.

56 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

This reference will be used by the Dds module to derive the PDU Id.

**Pre-compile time** X All Variants

<span id="page-55-1"></span>Configuration Specification.

**Parameter Name** DdsAppDataTxPduRef **Parent Container** [DdsAppDataTxPdu](#page-54-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**10.2.3.1.2 DdsAppDataRxPduCollection**

**Container Name** DdsAppDataRxPduCollection

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [DdsConfig](#page-51-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Multiplicity** 1

**Value Configuration Class**

**PduCollection** d

c

**Post-Build Variant Value** false

Classic Platform

<span id="page-56-3"></span>**[ECUC\_Dds\_00135] Definition of EcucParamConfContainerDef DdsAppDataRx**

<span id="page-56-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** The upper layer PDU used to send received data from DDS to Application.

**Link time** –

**Parameter Name Multiplicity ECUC ID**

[DdsAppDataRxPduId](#page-56-1) 1 [\[ECUC\\_Dds\\_00136\]](#page-56-2) [DdsAppDataRxPduRef](#page-57-2) 1 [\[ECUC\\_Dds\\_00137\]](#page-57-3)

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

57 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-56-2"></span>**[ECUC\_Dds\_00136] Definition of EcucIntegerParamDef DdsAppDataRxPduId** d

<span id="page-56-1"></span>**Pre-compile time** X All Variants

**10.2.3.1.2.1 DdsAppDataRxPdu**

**Container Name** DdsAppDataRxPdu

**Parameter Name** DdsAppDataRxPduId **Parent Container** [DdsAppDataRxPdu](#page-56-0) **Description** The current pdu local id.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Parent Container** [DdsAppDataRxPduCollection](#page-55-0)

**Pdu** d

Classic Platform

<span id="page-57-3"></span>**[ECUC\_Dds\_00137] Definition of EcucReferenceDef DdsAppDataRxPduRef** d

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

**Link time** –

**Post-build time** –

The [DdsTxQueueCollection](#page-62-0) and [DdsRxQueueCollection](#page-57-1) containers model the

• [DdsRtpsDataRxPdu](#page-71-0)s or [DdsRtpsMulticastDataRxPdu](#page-76-0)s from PduR (as

There are used just to have a unique definition points for all the queues (they are simply

<span id="page-57-4"></span>**[ECUC\_Dds\_00180] Definition of EcucParamConfContainerDef DdsRxQueueCol-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-57-1"></span>5

58 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

The [DdsRxQueueCollection](#page-57-1) container is used to collect [DdsRxQueue](#page-59-0)s.

This reference will be used by the Dds module to derive the PDU Id.

**Pre-compile time** X All Variants

<span id="page-57-2"></span>Configuration Specification.

**Parameter Name** DdsAppDataRxPduRef **Parent Container** [DdsAppDataRxPdu](#page-56-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-57-0"></span>**10.2.3.2 DdsQueueCollection**

lower) to DDS.

containers of containers).

**lection** d

**10.2.3.2.1 DdsRxQueueCollection**

**Container Name** DdsRxQueueCollection

**Description** Collection of Rx queues.

**Parent Container** [DdsConfig](#page-51-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

pool of all the queue used respectively to store:

• [DdsAppDataTxPdu](#page-54-0)s from PduR (as upper) to DDS

**Multiplicity** 1

**Value Configuration Class**

c

**Post-Build Variant Value** false

Classic Platform

One single queue can be used to save one or more DdsRtps

4

[DdsRxQueue](#page-59-0) 1..65535 The queue used to save DdsRtpsDataRxPdus from PduR (as

The [DdsRxQueue](#page-59-0) contaniner models the queues used to store [DdsRtpsDataRxPdu](#page-71-0)s

**Note:** One single queue can be used to save one or more [DdsRtpsDataRxPdu](#page-71-0)s or

The processing of those queues is up to DDS middleware, according its own internal

59 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

or [DdsRtpsMulticastDataRxPdu](#page-76-0)s from PduR (as lower) to DDS.

In the picture below, the UML diagram of [DdsRxQueue](#page-59-0) template is shown:

policies (QoS policies, DdsDataReaders subscribed etc.).

lower) to DDS.

DataRxPdus.

**Container Name Multiplicity Scope / Dependency**

**Configuration Parameters**

**No Included Parameters**

**10.2.3.2.1.1 DdsRxQueue**

[DdsRtpsMulticastDataRxPdu](#page-76-0).

**Included Containers**

c

Classic Platform

FIFO: EcucEnumerationLiteralDef

LIFO: EcucEnumerationLiteralDef

VENDOR\_SPECIFIC: EcucEnumerationLiteralDef

+literal

+literal

+literal

+destination

DdsRtpsMulticastDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsRtpsDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsRxQueueSize: EcucIntegerParamDef

DdsQueueAlgorithm: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> DdsRxQueuePeriod: EcucFloatParamDef

DdsRxQueueUnicastPduRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsRxQueueMulticastPduRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 65535

**Figure 10.5: DdsRxQueue**

<span id="page-59-1"></span>**[ECUC\_Dds\_00167] Definition of EcucParamConfContainerDef DdsRxQueue** d

<span id="page-59-0"></span>One single queue can be used to save one or more DdsRtpsDataRxPdus.

**Pre-compile time** X All Variants

**Description** The queue used to save DdsRtpsDataRxPdus from PduR (as lower) to DDS.

**Link time** –

**Post-build time** –

60 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

+reference +destination

min = 0 max = 65.534

min = 0 max = 65535

+parameter

+parameter

+reference

**Container Name** DdsRxQueue

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Parent Container** [DdsRxQueueCollection](#page-57-1)

+parameter

DdsRxQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+subContainer

DdsRxQueueCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Classic Platform

**Included Parameters**

**No Included Containers**

**Parameter Name** DdsQueueAlgorithm **Parent Container** [DdsRxQueue,](#page-59-0) [DdsTxQueue](#page-63-0) **Description** Single queue scheduling algorithm

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** DdsRxQueuePeriod **Parent Container** [DdsRxQueue](#page-59-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Description** Scheduling period of the single queue.

<span id="page-60-2"></span>Time given in seconds.

**Value Configuration Class**

c

**rithm** d

**Range**

c

c

**Parameter Name Multiplicity ECUC ID**

[DdsQueueAlgorithm](#page-60-0) 1 [\[ECUC\\_Dds\\_00170\]](#page-60-1) [DdsRxQueuePeriod](#page-60-2) 1 [\[ECUC\\_Dds\\_00169\]](#page-60-3) [DdsRxQueueSize](#page-61-0) 1 [\[ECUC\\_Dds\\_00168\]](#page-61-1) [DdsRxQueueMulticastPduRef](#page-61-2) 0..65535 [\[ECUC\\_Dds\\_00172\]](#page-61-3) [DdsRxQueueUnicastPduRef](#page-61-4) 0..65535 [\[ECUC\\_Dds\\_00171\]](#page-61-5)

<span id="page-60-1"></span>**[ECUC\_Dds\_00170] Definition of EcucEnumerationParamDef DdsQueueAlgo-**

<span id="page-60-0"></span>FIFO FIFO LIFO LIFO

**Link time** –

**Post-build time** –

<span id="page-60-3"></span>**[ECUC\_Dds\_00169] Definition of EcucFloatParamDef DdsRxQueuePeriod** d

**Link time** –

**Post-build time** –

61 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

VENDOR\_SPECIFIC VENDOR\_SPECIFIC

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Classic Platform

<span id="page-61-1"></span>**[ECUC\_Dds\_00168] Definition of EcucIntegerParamDef DdsRxQueueSize** d

**Link time** –

**Post-build time** –

<span id="page-61-3"></span>**[ECUC\_Dds\_00172] Definition of EcucReferenceDef DdsRxQueueMulticastPdu**

**Description** Reference to a reception multicast lower layer PDU to be stored in the given queue.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-61-5"></span>**[ECUC\_Dds\_00171] Definition of EcucReferenceDef DdsRxQueueUnicastPduRef**

**Description** Reference to a reception unicast lower layer Pdu to be stored in the given queue.

<span id="page-61-4"></span>5

62 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-61-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-61-0"></span>**Pre-compile time** X All Variants

**Parameter Name** DdsRxQueueSize **Parent Container** [DdsRxQueue](#page-59-0) **Description** Queue size in bytes

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

d

**Ref** d

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [DdsRxQueue](#page-59-0)

**Multiplicity** 0..65535

**Scope / Dependency** scope: ECU

**Parent Container** [DdsRxQueue](#page-59-0)

**Multiplicity** 0..65535

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Parameter Name** DdsRxQueueUnicastPduRef

**Type** Reference to [DdsRtpsDataRxPdu](#page-71-0)

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** DdsRxQueueMulticastPduRef

**Type** Reference to [DdsRtpsMulticastDataRxPdu](#page-76-0)

Classic Platform

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

The [DdsTxQueueCollection](#page-62-0) container is used to collect [DdsTxQueue](#page-63-0)s.

<span id="page-62-1"></span>**[ECUC\_Dds\_00181] Definition of EcucParamConfContainerDef DdsTxQueueCol-**

<span id="page-62-0"></span>**Pre-compile time** X All Variants

upper) to DDS.

TxPdus.

The [DdsTxQueue](#page-63-0) contaniner models the queues used to save [DdsAppDataTxPdu](#page-54-0)s

**Note:** One single [DdsTxQueue](#page-63-0) can be used to save one or more [DdsAppDataTx-](#page-54-0)

63 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

One single queue can be used to save one or more DdsAppData

**Link time** –

**Post-build time** –

[DdsTxQueue](#page-63-0) 1..65535 The queue used to save DdsAppDataTxPdus from PduR (as

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**10.2.3.2.2 DdsTxQueueCollection**

**Container Name** DdsTxQueueCollection

**Description** Collection of Tx queues.

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [DdsConfig](#page-51-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**10.2.3.2.2.1 DdsTxQueue**

from PduR (as upper) to DDS.

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

[Pdu](#page-54-0)s.

**Value Configuration Class**

c

**lection** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Classic Platform

FIFO: EcucEnumerationLiteralDef

LIFO: EcucEnumerationLiteralDef

+literal

+literal

+destination

+literal

VENDOR\_SPECIFIC: EcucEnumerationLiteralDef

> DdsAppDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

The processing of those queues is up to DDS middleware, according its own internal

DdsTxQueueSize: EcucIntegerParamDef

DdsQueueAlgorithm: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> DdsTxQueuePeriod: EcucFloatParamDef

DdsTxQueuePduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 65535

**Figure 10.6: DdsTxQueue**

<span id="page-63-1"></span>**[ECUC\_Dds\_00173] Definition of EcucParamConfContainerDef DdsTxQueue** d

<span id="page-63-0"></span>One single queue can be used to save one or more DdsAppDataTxPdus.

**Pre-compile time** X All Variants

**Description** The queue used to save DdsAppDataTxPdus from PduR (as upper) to DDS.

**Link time** –

**Post-build time** –

64 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

min = 0 max = 65.534

In the picture below, the UML diagram of [DdsTxQueue](#page-63-0) template is shown:

min = 0 max = 65535

policies (QoS policies, DdsDataWriters to be published etc.).

+parameter

+parameter

+parameter

+reference

**Container Name** DdsTxQueue

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Parent Container** [DdsTxQueueCollection](#page-62-0)

DdsTxQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+subContainer

DdsTxQueueCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Classic Platform

**Included Parameters**

**No Included Containers**

container [DdsRxQueue.](#page-59-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** DdsTxQueueSize **Parent Container** [DdsTxQueue](#page-63-0) **Description** Queue size in bytes

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parameter Name** DdsTxQueuePeriod **Parent Container** [DdsTxQueue](#page-63-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Description** Scheduling period of the single queue.

<span id="page-64-1"></span>Time given in seconds.

c

c

c

**Parameter Name Multiplicity ECUC ID**

[DdsQueueAlgorithm](#page-64-0) 1 [\[ECUC\\_Dds\\_00170\]](#page-60-1) [DdsTxQueuePeriod](#page-64-1) 1 [\[ECUC\\_Dds\\_00175\]](#page-64-2) [DdsTxQueueSize](#page-64-3) 1 [\[ECUC\\_Dds\\_00174\]](#page-64-4) [DdsTxQueuePduRef](#page-65-2) 1..65535 [\[ECUC\\_Dds\\_00176\]](#page-65-3)

<span id="page-64-0"></span>For parameter table [\[ECUC\\_Dds\\_00170\]](#page-60-1) [DdsQueueAlgorithm,](#page-60-0) see definition below

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-64-2"></span>**[ECUC\_Dds\_00175] Definition of EcucFloatParamDef DdsTxQueuePeriod** d

**Link time** –

<span id="page-64-3"></span>**Post-build time** –

<span id="page-64-4"></span>**[ECUC\_Dds\_00174] Definition of EcucIntegerParamDef DdsTxQueueSize** d

**Link time** –

**Post-build time** –

65 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Classic Platform

<span id="page-65-3"></span>**[ECUC\_Dds\_00176] Definition of EcucReferenceDef DdsTxQueuePduRef** d

**Description** Reference to a transmission upper layer PDU to be stored in the given queue.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

The [DdsDomainParticipantCollection](#page-65-1) container models the pool of all the [Dds-](#page-68-0)[DomainParticipant](#page-68-0). It is used just to have a unique definition points for all the

In the picture below, the UML diagram of [DdsDomainParticipantCollection](#page-65-1) con-

<span id="page-65-4"></span>**[ECUC\_Dds\_00179] Definition of EcucParamConfContainerDef DdsDomainPar-**

<span id="page-65-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[DdsDomainParticipant](#page-68-0) 1..65535 This container represents the configuration of one single Domain

66 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Participant hosted within the current node. One node can

contain more than one Domain Participant.

[DdsDomainParticipant](#page-68-0)s (it is simply a container of containers).

<span id="page-65-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** DdsTxQueuePduRef **Parent Container** [DdsTxQueue](#page-63-0)

**Type** Reference to [DdsAppDataTxPdu](#page-54-0)

**Multiplicity** 1..65535

**Scope / Dependency** scope: ECU

<span id="page-65-0"></span>**10.2.3.3 DdsDomainParticipantCollection**

**Container Name** DdsDomainParticipantCollection

**Description** Collection of DDS Domain Participants.

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [DdsConfig](#page-51-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

tainer is shown.

**ticipantCollection** d

c

Classic Platform

c

shown.

**10.2.3.3.1 DdsDomainParticipant**

In the picture below, the UML diagram of [DdsDomainParticipant](#page-68-0) container is

67 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Classic Platform

+subContainer

+subContainer

DdsDomainParticipantQoS: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsDomainId: EcucIntegerParamDef

DdsDomainParticipantId: EcucIntegerParamDef

min = 0 max = 65535

min = 0 max = 65535

+parameter

+subContainer

+subContainer

+parameter

DdsDomainParticipantCryptoInfo: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsPublisher: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+subContainer +subContainer

DdsSubscriber: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsTopic: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 65535

DdsDomainParticipantUnicastRtpsPduCollection: EcucParamConfContainerDef

DdsRemoteDomainParticipantCollection: EcucParamConfContainerDef

**Figure 10.7: Dds Domain Participant**

68 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

DdsDomainParticipantMulticastRtpsPduCollection: EcucParamConfContainerDef

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+subContainer

DdsDomainParticipantCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Classic Platform

DdsDataSender: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsSenderDataWriterRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

DdsDataReceiver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+reference

DdsReceiverDataReaderRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

AUTOSAR CP R24-11

DdsDataWriter: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

DdsDataReader: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

+subContainer

<span id="page-68-1"></span>**[ECUC\_Dds\_00012] Definition of EcucParamConfContainerDef DdsDomainPar-**

**Description** This container represents the configuration of one single Domain Participant hosted

**Link time** –

**Post-build time** –

[DdsDataReceiver](#page-81-0) 0..65535 Container useful to usability: it defines a DDS DataReader linked

[DdsDataSender](#page-80-0) 0..65535 Container useful to usability: it defines a DDS DataWriter linked

[DdsDomainParticipantCryptoInfo](#page-79-0) 0..1 This container contains the configuration of the Crypto service to

supported.

layers. [DdsDomainParticipantQoS](#page-78-1) 0..1 This container represents the configuration of QoS supported by

layers. [DdsPublisher](#page-82-0) 0..65535 This container represents the configuration of one Publisher.

[DdsSubscriber](#page-88-0) 0..65535 This container represents the configuration of a Subscriber. [DdsTopic](#page-94-0) 0..65535 This container represents the configuration of one Topic.

69 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

to a Sender/ReceiverInterface.

to a Sender/ReceiverInterface.

the Dds DomainParticipant.

0..65535 Collection of Remote Domain Participants.

0..1 The pool of multicast lower layer PDUs towards lower network

0..1 Collection of unicast lower layer PDUs towards lower network

be used by Entities belonging to this DomainParticipant. If it is not present, it means that not security mechanism is

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[DdsDomainId](#page-69-0) 1 [\[ECUC\\_Dds\\_00138\]](#page-69-1) [DdsDomainParticipantId](#page-69-2) 1 [\[ECUC\\_Dds\\_00014\]](#page-69-3)

**Pre-compile time** X All Variants

<span id="page-68-0"></span>within the current node. One node can contain more than one Domain Participant.

**ticipant** d

**Container Name** DdsDomainParticipant

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[DdsDomainParticipantMulticast](#page-74-0)

[DdsDomainParticipantUnicastRtps](#page-70-0)

[DdsRemoteDomainParticipant](#page-98-1)

[RtpsPduCollection](#page-74-0)

[PduCollection](#page-70-0)

[Collection](#page-98-1)

c

**Parent Container** [DdsDomainParticipantCollection](#page-65-1)

Classic Platform

<span id="page-69-1"></span>**[ECUC\_Dds\_00138] Definition of EcucIntegerParamDef DdsDomainId** d

**Description** The ID of the Domain to which this DDS node belongs. It unambiguously identifies the DDS Domain to which the DomainParticipant belongs.

**Pre-compile time** X All Variants

**Link time** –

<span id="page-69-2"></span>**Post-build time** –

<span id="page-69-3"></span>**[ECUC\_Dds\_00014] Definition of EcucIntegerParamDef DdsDomainParticipantId**

**Pre-compile time** X All Variants

dependency: inter-ECU - this value shall be shared between configurations.

**Link time** –

**Post-build time** –

The [DdsDomainParticipantUnicastRtpsPduCollection](#page-70-0) container models the pool of all the unicast lower layer PDUs (both Tx and Rx) towards lower network layers.

It is used just to have a unique definition points for all the unicast lower layer PDUs (it

70 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**10.2.3.3.1.1 DdsDomainParticipantUnicastRtpsPduCollection**

<span id="page-69-0"></span>Note: Only entities that belong to the same DDS Domain can communicate with each

**Parameter Name** DdsDomainId **Parent Container** [DdsDomainParticipant](#page-68-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

is simply a container of containers).

**Value Configuration Class**

c

d

c

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** DdsDomainParticipantId **Parent Container** [DdsDomainParticipant](#page-68-0)

**Type** EcucIntegerParamDef

**Description** Identifier of a Dds Domain Participant.

other.

Classic Platform

In the picture below, the UML diagram of [DdsDomainPar](#page-70-0)[ticipantUnicastRtpsPduCollection](#page-70-0) container is shown.

+subContainer

+subContainer

**Description** Collection of unicast lower layer PDUs towards lower network layers.

**Link time** –

**Post-build time** –

[DdsRtpsDataRxPdu](#page-71-0) 0..1 The unicast reception lower layer pdu used to send data from the

[DdsRtpsDataTxPdu](#page-72-0) 0..65535 The unicast transmission lower layer pdu used to transmit data

71 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

lower network layer to DDS itself.

from DDS to lower network layer.

**Container Name** DdsDomainParticipantUnicastRtpsPduCollection

**Container Name Multiplicity Scope / Dependency**

DdsRtpsDataTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+reference

**Figure 10.8: DdsDomainParticipantUnicastRtpsPduCollection**

<span id="page-70-1"></span>**[ECUC\_Dds\_00143] Definition of EcucParamConfContainerDef DdsDomainPar-**

**Pre-compile time** X All Variants

DdsRtpsDataRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsRtpsDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsRtpsDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DdsDomainParticipantUnicastRtpsPduCollection: EcucParamConfContainerDef

**ticipantUnicastRtpsPduCollection** d

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Parent Container** [DdsDomainParticipant](#page-68-0)

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

Classic Platform

AUTOSAR CP R24-11

DdsRtpsDataTxPduId: EcucIntegerParamDef symbolicNameValue = true

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

DdsRtpsDataRxPduId: EcucIntegerParamDef symbolicNameValue = true

<span id="page-70-0"></span>min = 0 max = 65535

min = 0 max = 65535

+destination

+parameter

+destination

+parameter

<span id="page-71-3"></span>**[ECUC\_Dds\_00148] Definition of EcucParamConfContainerDef DdsRtpsDataRx**

**Description** The unicast reception lower layer pdu used to send data from the lower network layer to

<span id="page-71-2"></span>**[ECUC\_Dds\_00149] Definition of EcucIntegerParamDef DdsRtpsDataRxPduId** d

<span id="page-71-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**DdsRtpsDataRxPdu**

**Container Name** DdsRtpsDataRxPdu

**Parameter Name** DdsRtpsDataRxPduId **Parent Container** [DdsRtpsDataRxPdu](#page-71-0) **Description** The current pdu local id.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Parent Container** [DdsDomainParticipantUnicastRtpsPduCollection](#page-70-0)

<span id="page-71-0"></span>DDS itself.

**Parameter Name Multiplicity ECUC ID**

[DdsRtpsDataRxPduId](#page-71-1) 1 [\[ECUC\\_Dds\\_00149\]](#page-71-2) [DdsRtpsDataRxPduRef](#page-72-1) 1 [\[ECUC\\_Dds\\_00150\]](#page-72-2)

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

72 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Pdu** d

Classic Platform

<span id="page-72-2"></span>**[ECUC\_Dds\_00150] Definition of EcucReferenceDef DdsRtpsDataRxPduRef** d

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

**Link time** –

**Post-build time** –

<span id="page-72-5"></span>**[ECUC\_Dds\_00145] Definition of EcucParamConfContainerDef DdsRtpsDataTx**

**Description** The unicast transmission lower layer pdu used to transmit data from DDS to lower

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

This reference will be used by the Dds module to derive the PDU Id.

**Pre-compile time** X All Variants

<span id="page-72-1"></span>Configuration Specification.

**Parameter Name** DdsRtpsDataRxPduRef **Parent Container** [DdsRtpsDataRxPdu](#page-71-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Container Name** DdsRtpsDataTxPdu

**Parameter Name** DdsRtpsDataTxPduId **Parent Container** [DdsRtpsDataTxPdu](#page-72-0) **Description** The current pdu local id

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Parent Container** [DdsDomainParticipantUnicastRtpsPduCollection](#page-70-0)

<span id="page-72-0"></span>network layer.

**Parameter Name Multiplicity ECUC ID**

[DdsRtpsDataTxPduId](#page-72-3) 1 [\[ECUC\\_Dds\\_00146\]](#page-72-4) [DdsRtpsDataTxPduRef](#page-73-0) 1 [\[ECUC\\_Dds\\_00147\]](#page-73-1)

<span id="page-72-4"></span>**[ECUC\_Dds\_00146] Definition of EcucIntegerParamDef DdsRtpsDataTxPduId** d

<span id="page-72-3"></span>5

73 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Multiplicity** 1

**Value Configuration Class**

**DdsRtpsDataTxPdu**

c

**Pdu** d

**Post-Build Variant Value** false

Classic Platform

4

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-73-1"></span>**[ECUC\_Dds\_00147] Definition of EcucReferenceDef DdsRtpsDataTxPduRef** d

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

**Link time** –

**Post-build time** –

The [DdsDomainParticipantMulticastRtpsPduCollection](#page-74-0) container models the pool of all the multicast lower layer PDUs (both Tx and Rx) towards lower network

It is used just to have a unique definition points for all the Multicast lower layer PDUs

74 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

This reference will be used by the Dds module to derive the PDU Id.

**Pre-compile time** X All Variants

<span id="page-73-0"></span>Configuration Specification.

**10.2.3.3.1.2 DdsDomainParticipantMulticastRtpsCollection**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Value Configuration Class**

c

c

layers.

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** DdsRtpsDataTxPduRef **Parent Container** [DdsRtpsDataTxPdu](#page-72-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

(it is simply a container of containers).

Classic Platform

+destination

+parameter

+destination

In the picture below, the UML diagram of [DdsDomainPar](#page-74-0)[ticipantMulticastRtpsPduCollection](#page-74-0) container is shown.

+subContainer

DdsRtpsMulticastDataTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

DdsRtpsMulticastDataRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsRtpsMulticastDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

**Figure 10.9: DdsDomainParticipantMulticastRtpsPduCollection**

<span id="page-74-1"></span>**[ECUC\_Dds\_00144] Definition of EcucParamConfContainerDef DdsDomainPar-**

**Pre-compile time** X All Variants

+subContainer +parameter

DdsRtpsMulticastDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

> lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

DdsDomainParticipantMulticastRtpsPduCollection: EcucParamConfContainerDef

**ticipantMulticastRtpsPduCollection** d

**Parent Container** [DdsDomainParticipant](#page-68-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Container Name** DdsDomainParticipantMulticastRtpsPduCollection

**Container Name Multiplicity Scope / Dependency**

**Description** The pool of multicast lower layer PDUs towards lower network layers.

**Link time** –

**Post-build time** –

[DdsRtpsMulticastDataRxPdu](#page-76-0) 0..1 The multicast reception lower layer pdu used to send data from

75 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[DdsRtpsMulticastDataTxPdu](#page-75-0) 0..1 The multicast lower layer transmission PDU used to transmit

the lower network layer to DDS itself.

data from DDS to lower network layer.

Classic Platform

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

DdsRtpsMulticastDataRxPduId: EcucIntegerParamDef symbolicNameValue = true

<span id="page-74-0"></span>min = 0 max = 65535

DdsRtpsMulticastDataTxPduId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 65535

<span id="page-75-3"></span>**[ECUC\_Dds\_00151] Definition of EcucParamConfContainerDef DdsRtpsMulti-**

**Description** The multicast lower layer transmission PDU used to transmit data from DDS to lower

<span id="page-75-2"></span>**[ECUC\_Dds\_00152] Definition of EcucIntegerParamDef DdsRtpsMulticastDataTx**

<span id="page-75-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**DdsRtpsMulticastDataTxPdu**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

c

c

**PduId** d

**Container Name** DdsRtpsMulticastDataTxPdu

**Parameter Name** DdsRtpsMulticastDataTxPduId **Parent Container** [DdsRtpsMulticastDataTxPdu](#page-75-0) **Description** The current pdu local id

**Parent Container** [DdsDomainParticipantMulticastRtpsPduCollection](#page-74-0)

<span id="page-75-0"></span>network layer.

**Parameter Name Multiplicity ECUC ID**

[DdsRtpsMulticastDataTxPduId](#page-75-1) 1 [\[ECUC\\_Dds\\_00152\]](#page-75-2) [DdsRtpsMulticastDataTxPduRef](#page-76-1) 1 [\[ECUC\\_Dds\\_00153\]](#page-76-2)

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

76 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**castDataTxPdu** d

Classic Platform

<span id="page-76-2"></span>**[ECUC\_Dds\_00153] Definition of EcucReferenceDef DdsRtpsMulticastDataTx**

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

**Link time** –

**Post-build time** –

<span id="page-76-3"></span>**[ECUC\_Dds\_00154] Definition of EcucParamConfContainerDef DdsRtpsMulti-**

**Description** The multicast reception lower layer pdu used to send data from the lower network layer

77 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

This reference will be used by the Dds module to derive the PDU Id.

**Pre-compile time** X All Variants

<span id="page-76-1"></span>Configuration Specification.

**Parameter Name** DdsRtpsMulticastDataTxPduRef **Parent Container** [DdsRtpsMulticastDataTxPdu](#page-75-0)

**PduRef** d

c

**Multiplicity** 1

**Value Configuration Class**

**castDataRxPdu** d

**Post-Build Variant Value** false

**DdsRtpsMulticastDataRxPdu**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Container Name** DdsRtpsMulticastDataRxPdu

**Parent Container** [DdsDomainParticipantMulticastRtpsPduCollection](#page-74-0)

<span id="page-76-0"></span>to DDS itself.

**Parameter Name Multiplicity ECUC ID**

[DdsRtpsMulticastDataRxPduId](#page-77-0) 1 [\[ECUC\\_Dds\\_00155\]](#page-77-1) [DdsRtpsMulticastDataRxPduRef](#page-77-2) 1 [\[ECUC\\_Dds\\_00156\]](#page-77-3)

Classic Platform

<span id="page-77-1"></span>**[ECUC\_Dds\_00155] Definition of EcucIntegerParamDef DdsRtpsMulticastDataRx**

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-77-3"></span>**[ECUC\_Dds\_00156] Definition of EcucReferenceDef DdsRtpsMulticastDataRx**

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

**Link time** –

**Post-build time** –

<span id="page-77-4"></span>**[ECUC\_Dds\_00013] Definition of EcucParamConfContainerDef DdsDomainPar-**

78 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

This reference will be used by the Dds module to derive the PDU Id.

**Pre-compile time** X All Variants

<span id="page-77-2"></span>Configuration Specification.

**Parameter Name** DdsRtpsMulticastDataRxPduId **Parent Container** [DdsRtpsMulticastDataRxPdu](#page-76-0) **Description** The current pdu local id.

**Parameter Name** DdsRtpsMulticastDataRxPduRef **Parent Container** [DdsRtpsMulticastDataRxPdu](#page-76-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**ticipantQoS** d

**Post-Build Variant Value** false

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**10.2.3.3.1.3 DdsDomainParticipantQoS**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**PduId** d

c

c

**PduRef** d

<span id="page-77-0"></span>Classic Platform

**Container Name** DdsDomainParticipantQoS **Parent Container** [DdsDomainParticipant](#page-68-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

[10.2.3.4.20](#page-125-1)

shown

+subContainer

DdsDomainParticipantCryptoInfo: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535 <span id="page-78-1"></span>Participant.

**Container Name Multiplicity Scope / Dependency**

<span id="page-78-0"></span>**10.2.3.3.1.4 DdsDomainParticipantCryptoInfo**

+reference

**Description** This container represents the configuration of QoS supported by the Dds Domain

**Link time** –

**Post-build time** –

[DdsEntityFactory](#page-125-0) 0..1 If present, this container indicates that Dds ENTITY\_FACTORY

[DdsUserData](#page-102-0) 0..1 If present, this container indicates that Dds USER\_DATA QoS is

**DdsUserData** For description of this subcontainer, please refer to [Section](#page-101-2) [10.2.3.4.1](#page-101-2)

**DdsEntityFactory** For description of this subcontainer, please refer to [Section](#page-125-1)

In the picture below, the UML diagram of DdsDomainParticipantCryptoInfo container is

DdsDomainParticipantCsmAuthenticateJob: EcucReferenceDef

DdsDomainParticipantCsmVerifyJob: EcucReferenceDef

**Figure 10.10: Dds DomainParticipant Crypto Info**

79 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

+reference +destination

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

QoS is supported by this DomainParticipant.

supported by this DomainParticipant.

**Pre-compile time** X All Variants

Classic Platform

AUTOSAR CP R24-11

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CsmJobId: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true (from Csm)

+parameter

+destination

(from Csm)

<span id="page-79-5"></span>**[ECUC\_Dds\_00015] Definition of EcucParamConfContainerDef DdsDomainPar-**

**Description** This container contains the configuration of the Crypto service to be used by Entities

If it is not present, it means that not security mechanism is supported.

**Pre-compile time** X All Variants

<span id="page-79-0"></span>belonging to this DomainParticipant.

**Link time** –

**Post-build time** –

<span id="page-79-2"></span>**[ECUC\_Dds\_00020] Definition of EcucReferenceDef DdsDomainParticipantCsm**

<span id="page-79-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-79-4"></span>**[ECUC\_Dds\_00021] Definition of EcucReferenceDef DdsDomainParticipantCsm**

<span id="page-79-3"></span>5

80 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** DdsDomainParticipantCsmAuthenticateJob

**Description** The reference to the CSM job to be used to authenticate data.

**Parent Container** [DdsDomainParticipantCryptoInfo](#page-79-0)

**Parameter Name** DdsDomainParticipantCsmVerifyJob **Parent Container** [DdsDomainParticipantCryptoInfo](#page-79-0)

**Description** The reference to the CSM job to be used to verify data.

**Type** Reference to CsmJob

[DdsDomainParticipantCsmAuthenticateJob](#page-79-1) 1 [\[ECUC\\_Dds\\_00020\]](#page-79-2) [DdsDomainParticipantCsmVerifyJob](#page-79-3) 1 [\[ECUC\\_Dds\\_00021\]](#page-79-4)

**ticipantCryptoInfo** d

**Container Name** DdsDomainParticipantCryptoInfo

**Parent Container** [DdsDomainParticipant](#page-68-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**AuthenticateJob** d

**Value Configuration Class**

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

c

c

**VerifyJob** d

Classic Platform

4

The [DdsDataSender](#page-80-0) is used to model a DdsWriter linked to a Sender/Receiver inter-

<span id="page-80-3"></span>**[ECUC\_Dds\_00157] Definition of EcucParamConfContainerDef DdsDataSender** d

**Description** Container useful to usability: it defines a DDS DataWriter linked to a Sender/Receiver

<span id="page-80-2"></span>**[ECUC\_Dds\_00158] Definition of EcucReferenceDef DdsSenderDataWriterRef** d

<span id="page-80-1"></span>5

81 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Type** Reference to CsmJob

**Post-Build Variant Value** false

**10.2.3.3.1.5 DdsDataSender**

**Container Name** DdsDataSender **Parent Container** [DdsDomainParticipant](#page-68-0)

**Parameter Name** DdsSenderDataWriterRef

**Type** Reference to [DdsDataWriter](#page-84-0)

**Description** Reference to the dataWriter used by the sender

**Value Configuration Class Pre-compile time** X All Variants

**Parent Container** [DdsDataSender](#page-80-0)

**Multiplicity** 1

**Post-Build Variant Value** false

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-80-0"></span>Interface.

**Parameter Name Multiplicity ECUC ID**

[DdsSenderDataWriterRef](#page-80-1) 1 [\[ECUC\\_Dds\\_00158\]](#page-80-2)

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

face.

Classic Platform

4

The [DdsDataReceiver](#page-81-0) is used to model a DdsReader linked to a Sender/Receiver

<span id="page-81-3"></span>**[ECUC\_Dds\_00159] Definition of EcucParamConfContainerDef DdsDataReceiver**

**Description** Container useful to usability: it defines a DDS DataReader linked to a Sender/Receiver

<span id="page-81-2"></span>**[ECUC\_Dds\_00160] Definition of EcucReferenceDef DdsReceiverDataReaderRef**

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Scope / Dependency** scope: ECU

**10.2.3.3.1.6 DdsDataReceiver**

**Container Name** DdsDataReceiver **Parent Container** [DdsDomainParticipant](#page-68-0)

**Parameter Name** DdsReceiverDataReaderRef

**Type** Reference to [DdsDataReader](#page-90-0)

**Description** Reference to the dataReader used by the receiver

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-81-1"></span>5

82 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Parent Container** [DdsDataReceiver](#page-81-0)

**Multiplicity** 1

**Post-Build Variant Value** false

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

<span id="page-81-0"></span>Interface.

**Parameter Name Multiplicity ECUC ID**

[DdsReceiverDataReaderRef](#page-81-1) 1 [\[ECUC\\_Dds\\_00160\]](#page-81-2)

c

d

c

d

interface.

Classic Platform

4

DdsPublisherQoS: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +subContainer

DdsDataWriter: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

<span id="page-82-0"></span>**Figure 10.11: Dds Publisher**

<span id="page-82-1"></span>**[ECUC\_Dds\_00016] Definition of EcucParamConfContainerDef DdsPublisher** d

**Link time** –

**Post-build time** –

83 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Pre-compile time** X All Variants

**Description** This container represents the configuration of one Publisher.

+subContainer

**Post-build time** –

In the picture below, the UML diagram of DdsPublisher container is shown

**Scope / Dependency** scope: ECU

**10.2.3.3.1.7 DdsPublisher**

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DdsPublisher: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

**Container Name** DdsPublisher

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Parent Container** [DdsDomainParticipant](#page-68-0)

+subContainer

c

Classic Platform

AUTOSAR CP R24-11

DdsGroupData: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsPresentation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsEntityFactory: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

One publisher can refer to one or more writer, but a writer can

**Included Containers**

**DdsPublisherQoS**

**Container Name** DdsPublisherQoS **Parent Container** [DdsPublisher](#page-82-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**S** d

c

[10.2.3.4.6](#page-108-0)

[10.2.3.4.20](#page-125-1)

**DdsDataWriter**

**Container Name Multiplicity Scope / Dependency**

<span id="page-83-0"></span>Publisher.

**Container Name Multiplicity Scope / Dependency**

[DdsDataWriter](#page-84-0) 1..65535 This container represents the configuration of one data writer.

[DdsPublisherQoS](#page-83-0) 0..1 This container represents the configuration of QoS Profiles

<span id="page-83-1"></span>**[ECUC\_Dds\_00022] Definition of EcucParamConfContainerDef DdsPublisherQo**

**Description** This container represents the configuration of QoS Profiles related to the current Dds

[DdsEntityFactory](#page-125-0) 0..1 If present, this container indicates that Dds ENTITY\_FACTORY

[DdsGroupData](#page-103-0) 0..1 If present, this container indicates that Dds GROUP\_DATA QoS is supported.

[DdsPartition](#page-116-1) 0..1 If present, this container indicates that Dds PARTITION QoS is supported. [DdsPresentation](#page-109-0) 0..1 If present, this container indicates that Dds PRESENTATION Qo

**DdsGroupData** For description of this subcontainer, please refer to [Section](#page-103-1) [10.2.3.4.3](#page-103-1)

**DdsPresentation** For description of this subcontainer, please refer to [Section](#page-108-0)

**DdsPartition** For description of this subcontainer, please refer to [Section](#page-116-2) [10.2.3.4.13](#page-116-2)

**DdsEntityFactory** For description of this subcontainer, please refer to [Section](#page-125-1)

84 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

QoS is supported.

S is supported.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

belong to one single publisher.

related to the current Dds Publisher.

Classic Platform

+destination

+destination

In the picture below, the UML diagram of [DdsDataWriter](#page-84-0) container is shown

DdsDataWriterTopicRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference +destination

DdsDataWriterAppDataTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 65535

DdsDataWriterQoS: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.12: Dds DataWriter**

<span id="page-84-1"></span>**[ECUC\_Dds\_00023] Definition of EcucParamConfContainerDef DdsDataWriter** d

**Description** This container represents the configuration of one data writer. One publisher can refer

**Link time** –

**Post-build time** –

[DdsDataWriterQoS](#page-86-2) 0..1 This container represents the configuration of QoS Profiles

85 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[DdsDataWriterAppDataTxPduRef](#page-85-0) 1..65535 [\[ECUC\\_Dds\\_00139\]](#page-85-1) [DdsDataWriterRemoteDataReaders](#page-85-2) 0..65535 [\[ECUC\\_Dds\\_00140\]](#page-85-3) [DdsDataWriterTopicRef](#page-86-0) 1 [\[ECUC\\_Dds\\_00029\]](#page-86-1)

<span id="page-84-0"></span>to one or more writer, but a writer can belong to one single publisher.

related to the current DdsDataWriter.

**Pre-compile time** X All Variants

+subContainer

**Container Name** DdsDataWriter **Parent Container** [DdsPublisher](#page-82-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

+reference

+reference

DdsDataWriterRemoteDataReaders: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsDataWriter: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

Classic Platform

AUTOSAR CP R24-11

DdsTopic: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsAppDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsRemoteDataReader: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

<span id="page-85-1"></span>**[ECUC\_Dds\_00139] Definition of EcucReferenceDef DdsDataWriterAppDataTx**

**Description** This reference refers to the DdsAppDataTxPdu which is used by the upper layer of the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-85-3"></span>**[ECUC\_Dds\_00140] Definition of EcucReferenceDef DdsDataWriterRemoteData**

**Description** Reference to the remote DdsDataReaders that the current DdsDataWriters has to send

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

86 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-85-0"></span>Dds module to transfer data which is requested to be transmitted on the network as

For each remote DdsDataReader configured, the local DdsDataWriter shall send data by using the DdsDataReaderRemotePdu configured for the given remote DataReader.

**Parameter Name** DdsDataWriterAppDataTxPduRef

**Type** Reference to [DdsAppDataTxPdu](#page-54-0)

**Parameter Name** DdsDataWriterRemoteDataReaders

**Type** Reference to [DdsRemoteDataReader](#page-100-0)

<span id="page-85-2"></span>data to.

DDS serialized data.

**Parent Container** [DdsDataWriter](#page-84-0)

**Multiplicity** 1..65535

**Scope / Dependency** scope: ECU

**Parent Container** [DdsDataWriter](#page-84-0)

**Multiplicity** 0..65535

**Scope / Dependency** scope: ECU

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Readers** d

**PduRef** d

Classic Platform

<span id="page-86-1"></span>**[ECUC\_Dds\_00029] Definition of EcucReferenceDef DdsDataWriterTopicRef** d

**Description** This reference selects the Topic on which the current Dds Writer wants to publish.

**Link time** –

**Post-build time** –

<span id="page-86-3"></span>**[ECUC\_Dds\_00028] Definition of EcucParamConfContainerDef DdsDataWriterQo**

**Description** This container represents the configuration of QoS Profiles related to the current Dds

[DdsDeadline](#page-110-0) 0..1 If present, this container indicates that Dds DEADLINE QoS is supported.

[DdsDestinationOrder](#page-121-0) 0..1 If present, this container indicates that Dds DESTINATION\_

[DdsDurabilityService](#page-105-0) 0..1 If present, this container indicates that Dds DURABILITY\_

[DdsHistory](#page-122-0) 0..1 If present, this container indicates that Dds HISTORY QoS is

[DdsLifespan](#page-120-0) 0..1 If present, this container indicates that Dds LIFESPAN QoS is supported. [DdsLiveliness](#page-114-0) 0..1 If present, this container indicates that Dds LIVELINESS QoS is supported. [DdsOwnership](#page-112-0) 0..1 If present, this container indicates that Dds OWNERSHIP QoS is supported.

[DdsOwnershipStrength](#page-113-0) 0..1 Describes the DDS [\[1\]](#page-8-2) OWNERSHIP\_STRENGTH QoS policy. 5

87 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

supported. [DdsLatencyBudget](#page-111-0) 0..1 If present, this container indicates that Dds LATENCY\_BUDGET

QoS is supported.

[DdsDurability](#page-104-0) 0..1 If present, this container indicates that Dds DURABILITY QoS is supported.

ORDER QoS is supported.

SERVICE QoS is supported.

<span id="page-86-0"></span>**Pre-compile time** X All Variants

**Parameter Name** DdsDataWriterTopicRef

**Type** Reference to [DdsTopic](#page-94-0)

**Parent Container** [DdsDataWriter](#page-84-0)

**Multiplicity** 1

**Value Configuration Class**

**DdsDataWriterQoS**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**S** d

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** DdsDataWriterQoS

**Parent Container** [DdsDataWriter,](#page-84-0) [DdsRemoteDataWriter](#page-99-0)

<span id="page-86-2"></span>DataWriter.

**Container Name Multiplicity Scope / Dependency**

Classic Platform

4

[DdsReliability](#page-117-0) 0..1 If present, this container indicates that Dds RELIABILITY QoS is supported. [DdsResourceLimits](#page-123-0) 0..1 If present, this container indicates that Dds RESOURCE\_LIMITS

[DdsTransportPriority](#page-119-0) 0..1 If present, this container indicates that Dds TRANSPORT\_

[DdsUserData](#page-102-0) 0..1 If present, this container indicates that Dds USER\_DATA QoS is supported. [DdsWriterDataLifecycle](#page-126-0) 0..1 Describes the DDS [\[1\]](#page-8-2) WRITER\_DATA\_LIFECYCLE QoS policy.

**DdsUserData** For description of this subcontainer, please refer to [Section](#page-101-2) [10.2.3.4.1](#page-101-2)

**DdsDurability** For description of this subcontainer, please refer to [Section](#page-104-1) [10.2.3.4.4](#page-104-1)

**DdsDurabilityService** For description of this subcontainer, please refer to [Section](#page-105-1)

**DdsDeadline** For description of this subcontainer, please refer to [Section](#page-110-1) [10.2.3.4.7](#page-110-1)

**DdsLatencyBudget** For description of this subcontainer, please refer to [Section](#page-111-1)

**DdsOwnership** For description of this subcontainer, please refer to [Section](#page-112-1) [10.2.3.4.9](#page-112-1)

**DdsOwnershipStrength** For description of this subcontainer, please refer to [Section](#page-113-1)

**DdsLiveliness** For description of this subcontainer, please refer to [Section](#page-114-1) [10.2.3.4.11](#page-114-1)

**DdsReliability** For description of this subcontainer, please refer to [Section](#page-117-1) [10.2.3.4.14](#page-117-1)

**DdsTransportPriority** For description of this subcontainer, please refer to [Section](#page-119-1)

**DdsLifespan** For description of this subcontainer, please refer to [Section](#page-120-1) [10.2.3.4.16](#page-120-1)

**DdsDestinationOrder** For description of this subcontainer, please refer to [Section](#page-121-1)

**DdsHistory** For description of this subcontainer, please refer to [Section](#page-122-1) [10.2.3.4.18](#page-122-1)

**DdsResourceLimits** For description of this subcontainer, please refer to [Section](#page-123-1)

**DdsWriterDataLifecycle** For description of this subcontainer, please refer to [Section](#page-125-2)

88 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

QoS is supported.

PRIORITY QoS is supported.

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

c

[10.2.3.4.5](#page-105-1)

[10.2.3.4.8](#page-111-1)

[10.2.3.4.10](#page-113-1)

[10.2.3.4.15](#page-119-1)

[10.2.3.4.17](#page-121-1)

[10.2.3.4.19](#page-123-1)

[10.2.3.4.21](#page-125-2)

Classic Platform

**10.2.3.3.1.8 DdsSubscriber**

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DdsSubscriber: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+subContainer

In the picture below, the UML diagram of DdsSubscriber container is shown

DdsSubscriberQoS: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +subContainer

DdsDataReader: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

**Figure 10.13: Dds Subscriber**

<span id="page-88-1"></span>**[ECUC\_Dds\_00017] Definition of EcucParamConfContainerDef DdsSubscriber** d

**Link time** –

**Post-build time** –

[DdsDataReader](#page-90-0) 1..65535 This container represents the configuration of one data reader.

89 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[DdsSubscriberQoS](#page-89-0) 0..1 This container represents the configuration of QoS Profiles

<span id="page-88-0"></span>**Pre-compile time** X All Variants

+subContainer

**Description** This container represents the configuration of a Subscriber.

**Container Name Multiplicity Scope / Dependency**

**Container Name** DdsSubscriber **Parent Container** [DdsDomainParticipant](#page-68-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

Classic Platform

AUTOSAR CP R24-11

DdsGroupData: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsPresentation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsEntityFactory: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

One subscriber can refer to one or more readers, but a reader

can belong to one single subscriber.

related to the current Dds Subscriber.

+subContainer

+subContainer

<span id="page-89-1"></span>**[ECUC\_Dds\_00074] Definition of EcucParamConfContainerDef DdsSubscriber**

**Description** This container represents the configuration of QoS Profiles related to the current Dds

[DdsEntityFactory](#page-125-0) 0..1 If present, this container indicates that Dds ENTITY\_FACTORY

[DdsGroupData](#page-103-0) 0..1 If present, this container indicates that Dds GROUP\_DATA QoS is supported.

[DdsPartition](#page-116-1) 0..1 If present, this container indicates that Dds PARTITION QoS is supported. [DdsPresentation](#page-109-0) 0..1 If present, this container indicates that Dds PRESENTATION Qo

**DdsGroupData** For description of this subcontainer, please refer to [Section](#page-103-1) [10.2.3.4.3](#page-103-1)

**DdsPresentation** For description of this subcontainer, please refer to [Section](#page-108-0)

**DdsPartition** For description of this subcontainer, please refer to [Section](#page-116-2) [10.2.3.4.13](#page-116-2)

**DdsEntityFactory** For description of this subcontainer, please refer to [Section](#page-125-1)

90 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

In the picture below, the UML diagram of DdsDataReader container is shown

QoS is supported.

S is supported.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

c

**QoS** d

**DdsSubscriberQoS**

**Container Name** DdsSubscriberQoS **Parent Container** [DdsSubscriber](#page-88-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

[10.2.3.4.6](#page-108-0)

[10.2.3.4.20](#page-125-1)

**DdsDataReader**

<span id="page-89-0"></span>Subscriber.

**Container Name Multiplicity Scope / Dependency**

Classic Platform

+destination

+destination

+destination

DdsDataReaderTopicRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsDataReaderAppDataRxPduRef: EcucReferenceDef

DdsDataReaderRemoteDataWriters: EcucReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 65535

+reference

+reference

+reference

+subContainer

**Container Name** DdsDataReader **Parent Container** [DdsSubscriber](#page-88-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

lowerMultiplicity = 0 upperMultiplicity = 65535

DdsDataReaderQoS: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.14: Dds DataReader**

<span id="page-90-1"></span>**[ECUC\_Dds\_00075] Definition of EcucParamConfContainerDef DdsDataReader** d

**Description** This container represents the configuration of one data reader. One subscriber can

**Link time** –

**Post-build time** –

[DdsDataReaderQoS](#page-92-2) 0..1 This container represents the configuration of QoS Profiles

91 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[DdsDataReaderAppDataRxPduRef](#page-91-0) 1..65535 [\[ECUC\\_Dds\\_00141\]](#page-91-1) [DdsDataReaderRemoteDataWriters](#page-91-2) 0..65535 [\[ECUC\\_Dds\\_00142\]](#page-91-3) [DdsDataReaderTopicRef](#page-92-0) 1 [\[ECUC\\_Dds\\_00076\]](#page-92-1)

**Pre-compile time** X All Variants

<span id="page-90-0"></span>refer to one or more readers, but a reader can belong to one single subscriber.

related to the current DdsDataReader.

DdsDataReader: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DdsTopic: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

> DdsAppDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsRemoteDataWriter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

Classic Platform

<span id="page-91-1"></span>**[ECUC\_Dds\_00141] Definition of EcucReferenceDef DdsDataReaderAppDataRx**

**Description** This reference refers to the DdsAppDataRxPdu which is used by Dds module to

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-91-3"></span>**[ECUC\_Dds\_00142] Definition of EcucReferenceDef DdsDataReaderRemoteData**

**Description** Reference to the remote DdsDataWriters from which the current DdsDataReaders

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

by the given DdsRemoteDataWriter.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

92 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Data from a remote writer is received by using the DdsRemoteDataWriterPdu referred

<span id="page-91-2"></span>would like to receive data.

<span id="page-91-0"></span>forward de-serialized DDS data to the upper layer of the DDS module.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** DdsDataReaderAppDataRxPduRef

**Type** Reference to [DdsAppDataRxPdu](#page-56-0)

**Parameter Name** DdsDataReaderRemoteDataWriters

**Type** Reference to [DdsRemoteDataWriter](#page-99-0)

**Parent Container** [DdsDataReader](#page-90-0)

**Multiplicity** 1..65535

**Scope / Dependency** scope: ECU

**Parent Container** [DdsDataReader](#page-90-0)

**Multiplicity** 0..65535

**Scope / Dependency** scope: ECU

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Writers** d

**PduRef** d

Classic Platform

<span id="page-92-1"></span>**[ECUC\_Dds\_00076] Definition of EcucReferenceDef DdsDataReaderTopicRef** d

**Description** This reference selects the Topic on which the current Dds Reader wants to receive.

**Link time** –

**Post-build time** –

<span id="page-92-3"></span>**[ECUC\_Dds\_00079] Definition of EcucParamConfContainerDef DdsDataReader**

**Description** This container represents the configuration of QoS Profiles related to the current Dds

[DdsDeadline](#page-110-0) 0..1 If present, this container indicates that Dds DEADLINE QoS is supported.

[DdsDestinationOrder](#page-121-0) 0..1 If present, this container indicates that Dds DESTINATION\_

[DdsHistory](#page-122-0) 0..1 If present, this container indicates that Dds HISTORY QoS is

[DdsLiveliness](#page-114-0) 0..1 If present, this container indicates that Dds LIVELINESS QoS is supported. [DdsOwnership](#page-112-0) 0..1 If present, this container indicates that Dds OWNERSHIP QoS is supported. [DdsReaderDataLifecycle](#page-126-1) 0..1 Describes the DDS [\[1\]](#page-8-2) READER\_DATA\_LIFECYCLE QoS policy. [DdsReliability](#page-117-0) 0..1 If present, this container indicates that Dds RELIABILITY QoS is supported. [DdsResourceLimits](#page-123-0) 0..1 If present, this container indicates that Dds RESOURCE\_LIMITS

[DdsTimeBasedFilter](#page-116-0) 0..1 Describes the DDS [\[1\]](#page-8-2) TIME\_BASED\_FILTER QoS policy. [DdsUserData](#page-102-0) 0..1 If present, this container indicates that Dds USER\_DATA QoS is supported.

93 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

supported. [DdsLatencyBudget](#page-111-0) 0..1 If present, this container indicates that Dds LATENCY\_BUDGET

QoS is supported.

QoS is supported.

ORDER QoS is supported.

<span id="page-92-0"></span>**Pre-compile time** X All Variants

**Parameter Name** DdsDataReaderTopicRef

**Type** Reference to [DdsTopic](#page-94-0)

**Parent Container** [DdsDataReader](#page-90-0)

**Multiplicity** 1

**Value Configuration Class**

**DdsDataReaderQoS**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**QoS** d

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** DdsDataReaderQoS

**Parent Container** [DdsDataReader,](#page-90-0) [DdsRemoteDataReader](#page-100-0)

**Container Name Multiplicity Scope / Dependency**

<span id="page-92-2"></span>DataReader.

Classic Platform

**DdsUserData** For description of this subcontainer, please refer to [Section](#page-101-2) [10.2.3.4.1](#page-101-2)

**DdsDurability** For description of this subcontainer, please refer to [Section](#page-104-1) [10.2.3.4.4](#page-104-1)

**DdsDeadline** For description of this subcontainer, please refer to [Section](#page-110-1) [10.2.3.4.7](#page-110-1)

**DdsLatencyBudget** For description of this subcontainer, please refer to [Section](#page-111-1)

**DdsOwnership** For description of this subcontainer, please refer to [Section](#page-112-1) [10.2.3.4.9](#page-112-1)

**DdsLiveliness** For description of this subcontainer, please refer to [Section](#page-114-1) [10.2.3.4.11](#page-114-1)

**DdsTimeBasedFilter** For description of this subcontainer, please refer to [Section](#page-115-0)

**DdsReliability** For description of this subcontainer, please refer to [Section](#page-117-1) [10.2.3.4.14](#page-117-1)

**DdsDestinationOrder** For description of this subcontainer, please refer to [Section](#page-121-1)

**DdsHistory** For description of this subcontainer, please refer to [Section](#page-122-1) [10.2.3.4.18](#page-122-1)

**DdsResourceLimits** For description of this subcontainer, please refer to [Section](#page-123-1)

**DdsReaderDataLifecycle** For description of this subcontainer, please refer to [Section](#page-126-2)

DdsTopicImplementationType: EcucForeignReferenceDef

destinationType = IMPLEMENTATION-DATA-TYPE

**Figure 10.15: Dds Topic**

94 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-93-0"></span>**[ECUC\_Dds\_00018] Definition of EcucParamConfContainerDef DdsTopic** d

In the picture below, the UML diagram of DdsTopic container is shown

DdsTopicName: EcucStringParamDef lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

+reference

DdsTopicQoS: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

c

[10.2.3.4.8](#page-111-1)

[10.2.3.4.12](#page-115-0)

[10.2.3.4.17](#page-121-1)

[10.2.3.4.19](#page-123-1)

[10.2.3.4.22](#page-126-2)

**10.2.3.3.1.9 DdsTopic**

DdsTopic: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

Classic Platform

AUTOSAR CP R24-11

AbstractImplementationDataType ImplementationDataType

**Container Name** DdsTopic

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Parent Container** [DdsDomainParticipant](#page-68-0)

**Parameter Name** DdsTopicName **Parent Container** [DdsTopic](#page-94-0)

**Type** EcucStringParamDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Description** This container represents the configuration of one Topic.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[DdsTopicName](#page-94-1) 1 [\[ECUC\\_Dds\\_00103\]](#page-94-2) [DdsTopicImplementationType](#page-95-0) 0..1 [\[ECUC\\_Dds\\_00104\]](#page-95-1)

<span id="page-94-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[DdsTopicQoS](#page-95-2) 0..1 This container contains the configuration of the QoS supported

**Description** Identifies name of the Topic. Communication between publishers and subscribers is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

95 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: inter-ECU - this value shall be shared between configurations.

<span id="page-94-2"></span>**[ECUC\_Dds\_00103] Definition of EcucStringParamDef DdsTopicName** d

<span id="page-94-1"></span>based on the topic name.

by the DdsTopic

Classic Platform

<span id="page-95-1"></span>**[ECUC\_Dds\_00104] Definition of EcucForeignReferenceDef DdsTopicImplemen-**

**Description** This reference selects the ImplementationDataType the topic is related. A Topic is used

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

the ImplementationDataType shall exist

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-95-2"></span>**Post-build time** –

<span id="page-95-3"></span>**[ECUC\_Dds\_00102] Definition of EcucParamConfContainerDef DdsTopicQoS** d

**Description** This container contains the configuration of the QoS supported by the DdsTopic

[DdsDeadline](#page-110-0) 0..1 If present, this container indicates that Dds DEADLINE QoS is supported.

[DdsDestinationOrder](#page-121-0) 0..1 If present, this container indicates that Dds DESTINATION\_

[DdsDurabilityService](#page-105-0) 0..1 If present, this container indicates that Dds DURABILITY\_

[DdsHistory](#page-122-0) 0..1 If present, this container indicates that Dds HISTORY QoS is

5

96 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

supported. [DdsLatencyBudget](#page-111-0) 0..1 If present, this container indicates that Dds LATENCY\_BUDGET

QoS is supported.

[DdsDurability](#page-104-0) 0..1 If present, this container indicates that Dds DURABILITY QoS is supported.

ORDER QoS is supported.

SERVICE QoS is supported.

**Type** Foreign reference to IMPLEMENTATION-DATA-TYPE

<span id="page-95-0"></span>to publish a well-defined data type, described by the referenced ImplementationData Type. Note: if the Topic is related to a SenderReceiver communication, the reference to

**tationType** d

**Parameter Name** DdsTopicImplementationType

**Parent Container** [DdsTopic](#page-94-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** DdsTopicQoS **Parent Container** [DdsTopic](#page-94-0)

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

**DdsTopicQos**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

Classic Platform

4

[DdsLifespan](#page-120-0) 0..1 If present, this container indicates that Dds LIFESPAN QoS is supported. [DdsLiveliness](#page-114-0) 0..1 If present, this container indicates that Dds LIVELINESS QoS is supported. [DdsOwnership](#page-112-0) 0..1 If present, this container indicates that Dds OWNERSHIP QoS is supported. [DdsReliability](#page-117-0) 0..1 If present, this container indicates that Dds RELIABILITY QoS is supported. [DdsResourceLimits](#page-123-0) 0..1 If present, this container indicates that Dds RESOURCE\_LIMITS

[DdsTopicData](#page-103-2) 0..1 Describes the DDS [\[1\]](#page-8-2) TOPIC\_DATA QoS policy.

[DdsTransportPriority](#page-119-0) 0..1 If present, this container indicates that Dds TRANSPORT\_

**DdsTopicData** For description of this subcontainer, please refer to [Section](#page-102-1) [10.2.3.4.2](#page-102-1)

**DdsDurability** For description of this subcontainer, please refer to [Section](#page-104-1) [10.2.3.4.4](#page-104-1)

**DdsDurabilityService** For description of this subcontainer, please refer to [Section](#page-105-1)

**DdsDeadline** For description of this subcontainer, please refer to [Section](#page-110-1) [10.2.3.4.7](#page-110-1)

**DdsLatencyBudget** For description of this subcontainer, please refer to [Section](#page-111-1)

**DdsOwnership** For description of this subcontainer, please refer to [Section](#page-112-1) [10.2.3.4.9](#page-112-1)

**DdsLiveliness** For description of this subcontainer, please refer to [Section](#page-114-1) [10.2.3.4.11](#page-114-1)

**DdsReliability** For description of this subcontainer, please refer to [Section](#page-117-1) [10.2.3.4.14](#page-117-1)

**DdsTransportPriority** For description of this subcontainer, please refer to [Section](#page-119-1)

**DdsLifespan** For description of this subcontainer, please refer to [Section](#page-120-1) [10.2.3.4.16](#page-120-1)

**DdsDestinationOrder** For description of this subcontainer, please refer to [Section](#page-121-1)

**DdsHistory** For description of this subcontainer, please refer to [Section](#page-122-1) [10.2.3.4.18](#page-122-1)

**DdsResourceLimits** For description of this subcontainer, please refer to [Section](#page-123-1)

97 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

QoS is supported.

PRIORITY QoS is supported.

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

c

[10.2.3.4.5](#page-105-1)

[10.2.3.4.8](#page-111-1)

[10.2.3.4.15](#page-119-1)

[10.2.3.4.17](#page-121-1)

[10.2.3.4.19](#page-123-1)

Classic Platform

**10.2.3.3.1.10 DdsRemoteDomainParticipantCollection**

shown:

DdsRemoteDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

**mainParticipantCollection** d

lowerMultiplicity = 0 upperMultiplicity = 65535

+subContainer

DdsRemoteDomainParticipantCollection: EcucParamConfContainerDef

The Dds BSW shall support complete static configuration of remotes DdsDomainParticipants of each local DdsDomainParticipant, in order to be able to correctly work also in environments where Dynamic discovery is not supported. The [DdsRemoteDomain-](#page-98-0)

In the picture below, the UML diagram of DdsRemoteDomainParticipant template is

DdsRtpsRemoteDomainParticipantId: EcucIntegerParamDef

DdsRemoteDataWriter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsDataWriterQoS: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

DdsRemoteDataReader: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+subContainer +reference

DdsDataReaderQoS: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.16: DdsRemoteDomainParticipant**

<span id="page-97-0"></span>**[ECUC\_Dds\_00182] Definition of EcucParamConfContainerDef DdsRemoteDo-**

98 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

+subContainer

[Participant](#page-98-0) is used to statically configure remote DdsDomainParticipants.

min = 0 max = 65535

+parameter

+subContainer

Classic Platform

AUTOSAR CP R24-11

DdsRemoteDataWriterPdu: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+destination

+reference

+destination

DdsRtpsMulticastDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsRtpsDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsRtpsDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsRtpsMulticastDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsRemoteDataReaderPdu: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+destination

+destination

information about reachability and QoS parameters of remote

**Container Name** DdsRemoteDomainParticipantCollection

**Description** Collection of Remote Domain Participants.

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[DdsRemoteDomainParticipant](#page-98-0) 0..65535 Static configuration of remote endpoints. This container contains

<span id="page-98-2"></span>**[ECUC\_Dds\_00161] Definition of EcucParamConfContainerDef DdsRemoteDo-**

**Description** Static configuration of remote endpoints. This container contains information about reachability and QoS parameters of remote endpoints.

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[DdsRtpsRemoteDomainParticipantId](#page-99-1) 1 [\[ECUC\\_Dds\\_00162\]](#page-99-2)

[DdsRemoteDataReader](#page-100-0) 0..65535 The configuration of a specific remote DataReader. [DdsRemoteDataWriter](#page-99-0) 0..65535 The configuration of a specific remote DataWriter.

99 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-98-0"></span>**Pre-compile time** X All Variants

endpoints.

**Parent Container** [DdsDomainParticipant](#page-68-0)

**Post-Build Variant Multiplicity** false

**DdsRemoteDomainParticipant**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** DdsRemoteDomainParticipant

**Parent Container** [DdsRemoteDomainParticipantCollection](#page-98-1)

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**mainParticipant** d

c

<span id="page-98-1"></span>Classic Platform

Note: please refer to chapter "User Traffic" of Data Distribution Service (DDS), Version

<span id="page-99-2"></span>**[ECUC\_Dds\_00162] Definition of EcucIntegerParamDef DdsRtpsRemoteDomain**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

The [DdsRemoteDataWriter](#page-99-0) container is used to configure remotes DdsDataWriters for a given local DdsDataReader. The **DdsRemoteDataWriterPdu** is the lower layer pdu to be used by the local [DdsDataReader](#page-90-0) to receive data from the referred

<span id="page-99-3"></span>**[ECUC\_Dds\_00163] Definition of EcucParamConfContainerDef DdsRemoteData**

<span id="page-99-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[DdsDataWriterQoS](#page-86-2) 0..1 This container represents the configuration of QoS Profiles

100 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

related to the current DdsDataWriter.

**Parameter Name** DdsRtpsRemoteDomainParticipantId **Parent Container** [DdsRemoteDomainParticipant](#page-98-0)

**Description** The DomainParticipant ID of the remote DDS node.

1.4 for details on its usage.

**ParticipantId** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**DdsRemoteDataWriter**

[DdsRemoteDataWriter](#page-99-0).

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** DdsRemoteDataWriter **Parent Container** [DdsRemoteDomainParticipant](#page-98-0)

**Description** The configuration of a specific remote DataWriter.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[DdsRemoteDataWriterPdu](#page-100-1) 1 [\[ECUC\\_Dds\\_00164\]](#page-100-2)

c

**Writer** d

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Type** EcucIntegerParamDef

<span id="page-99-1"></span>Classic Platform

<span id="page-100-2"></span>**[ECUC\_Dds\_00164] Definition of EcucChoiceReferenceDef DdsRemoteData**

**Description** The Pdu used to receive data from the given remote DataWriter. It could refer both a

**Pre-compile time** X All Variants

<span id="page-100-1"></span>unicast and a multicast Pdu

**Type** Choice reference to [ [DdsRtpsDataRxPdu,](#page-71-0) [DdsRtpsMulticastDataRxPdu](#page-76-0) ]

**Link time** –

**Post-build time** –

The [DdsRemoteDataReader](#page-100-0) container is used to configure remotes DdsDataReaders for a given local DdsDataWriter. The **DdsRemoteDataReaderPdu** is the lower layer pdu to be used by the local [DdsDataWriter](#page-84-0) to transmit data to the referred

<span id="page-100-3"></span>**[ECUC\_Dds\_00165] Definition of EcucParamConfContainerDef DdsRemoteData**

<span id="page-100-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[DdsDataReaderQoS](#page-92-2) 0..1 This container represents the configuration of QoS Profiles

101 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

related to the current DdsDataReader.

**WriterPdu** d

**Parameter Name** DdsRemoteDataWriterPdu **Parent Container** [DdsRemoteDataWriter](#page-99-0)

**Multiplicity** 1

**Value Configuration Class**

**DdsRemoteDataReader**

[DdsRemoteDataReader](#page-100-0).

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** DdsRemoteDataReader **Parent Container** [DdsRemoteDomainParticipant](#page-98-0)

**Description** The configuration of a specific remote DataReader.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[DdsRemoteDataReaderPdu](#page-101-3) 1 [\[ECUC\\_Dds\\_00166\]](#page-101-4)

c

**Reader** d

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

Classic Platform

<span id="page-101-4"></span>**[ECUC\_Dds\_00166] Definition of EcucChoiceReferenceDef DdsRemoteData**

**Description** The Pdu used to transmit data to the given remote DataReader. It could refer both a

**Pre-compile time** X All Variants

<span id="page-101-3"></span>unicast and a multicast Pdu

**Type** Choice reference to [ [DdsRtpsDataTxPdu,](#page-72-0) [DdsRtpsMulticastDataTxPdu](#page-75-0) ]

**Link time** –

**Post-build time** –

**Note:** This chapter is intended to describe all the possible QoS policies. Each of them

The container DdsQoSPolicies does not exist actually, there is a specific Dds<Entity\_type>QoS subcontainer for each entity type that supports QoS policies. For each entity type, in the related chapter, the correct Dds<Entity\_type>QoS is de-

**Note:** For description of specific QoS policies and the constraints that apply to them,

dIf DdsUserData (the container used for DDS USER\_DATA QoS policy) is configured for a specific entity (DdsDomainParticipants, DdsDataReaders or DdsDataWriters), the Dds BSW shall provide user defined information for this entity to be exchanged with other entities in the same DDS Domain. User data information would be distributed in the context of a DomainParticipant only by means of build-in topics, not with every

The DdsUserDataValue buffer shall be statically configured according an external agreement between parties and it will be never modified at runtime. Being statically configured and not accessible from the application, which can not modify its content,

102 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

refer to "Supported QoS" chapter of DDS OMG specification ([\[1\]](#page-8-2)).

<span id="page-101-1"></span>**[CP\_SWS\_Dds\_01001] DDS USER\_DATA semantics**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00005](#page-14-12)

**ReaderPdu** d

**Multiplicity** 1

<span id="page-101-0"></span>**10.2.3.4 DdsQoSPolicies**

<span id="page-101-2"></span>**10.2.3.4.1 DdsUserData**

exchanged message.

no API is required.

**Value Configuration Class**

c

scribed.

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

can be applied only to specific entity types.

**Parameter Name** DdsRemoteDataReaderPdu **Parent Container** [DdsRemoteDataReader](#page-100-0)

Classic Platform

**Note:** the configuration and meaning of USER\_DATA QoS is vendor specific, it can be used to exchange any kind of information between entities. Its handling would be done in DDS middleware and it is out of scope of this document. For any details on this QoS

<span id="page-102-4"></span>**[ECUC\_Dds\_00019] Definition of EcucParamConfContainerDef DdsUserData** d

<span id="page-102-0"></span>**Pre-compile time** X All Variants

**Parent Container** [DdsDataReaderQoS,](#page-92-2) [DdsDataWriterQoS,](#page-86-2) [DdsDomainParticipantQoS](#page-78-1)

**Link time** –

**Post-build time** –

<span id="page-102-3"></span>**[ECUC\_Dds\_00124] Definition of EcucStringParamDef DdsUserDataValue** d

**Link time** –

**Post-build time** –

<span id="page-102-5"></span>**[ECUC\_Dds\_00106] Definition of EcucParamConfContainerDef DdsTopicData** d

103 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-102-2"></span>**Pre-compile time** X All Variants

topic, the "USER\_DATA" chapter of [\[1\]](#page-8-2) shall be taken as reference.

**Description** Describes the DDS [\[1\]](#page-8-2) USER\_DATA QoS policy.

**Parameter Name Multiplicity ECUC ID**

[DdsUserDataValue](#page-102-2) 1 [\[ECUC\\_Dds\\_00124\]](#page-102-3)

**Container Name** DdsUserData

**Parameter Name** DdsUserDataValue **Parent Container** [DdsUserData](#page-102-0)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

<span id="page-102-1"></span>**10.2.3.4.2 DdsTopicData**

**Value Configuration Class**

**Description** See "USER\_DATA" chapter of DDS [\[1\]](#page-8-2).

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

c

Classic Platform

**Container Name** DdsTopicData **Parent Container** [DdsTopicQoS](#page-95-2)

**Parameter Name** DdsTopicDataValue **Parent Container** [DdsTopicData](#page-103-2)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Container Name** DdsGroupData

**Post-Build Variant Multiplicity** false

**Parent Container** [DdsPublisherQoS,](#page-83-0) [DdsSubscriberQoS](#page-89-0)

**Description** Describes the DDS [\[1\]](#page-8-2) GROUP\_DATA QoS policy.

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

<span id="page-103-1"></span>**10.2.3.4.3 DdsGroupData**

**Value Configuration Class**

**Description** See "TOPIC\_DATA" chapter of DDS [\[1\]](#page-8-2).

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** Describes the DDS [\[1\]](#page-8-2) TOPIC\_DATA QoS policy.

**Parameter Name Multiplicity ECUC ID**

[DdsTopicDataValue](#page-103-3) 1 [\[ECUC\\_Dds\\_00126\]](#page-103-4)

<span id="page-103-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-103-4"></span>**[ECUC\_Dds\_00126] Definition of EcucStringParamDef DdsTopicDataValue** d

**Link time** –

**Post-build time** –

<span id="page-103-5"></span>**[ECUC\_Dds\_00024] Definition of EcucParamConfContainerDef DdsGroupData** d

<span id="page-103-0"></span>5

104 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-103-3"></span>**Pre-compile time** X All Variants

Classic Platform

4

**Link time** –

**Post-build time** –

<span id="page-104-3"></span>**[ECUC\_Dds\_00125] Definition of EcucStringParamDef DdsGroupDataValue** d

<span id="page-104-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-104-4"></span>**[ECUC\_Dds\_00034] Definition of EcucParamConfContainerDef DdsDurability** d

**Link time** –

**Post-build time** –

105 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-104-0"></span>**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

[DdsGroupDataValue](#page-104-2) 1 [\[ECUC\\_Dds\\_00125\]](#page-104-3)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** DdsGroupDataValue **Parent Container** [DdsGroupData](#page-103-0)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Container Name** DdsDurability

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Parent Container** [DdsDataWriterQoS,](#page-86-2) [DdsTopicQoS](#page-95-2)

**Description** Describes the DDS [\[1\]](#page-8-2) DURABILITY QoS policy.

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

<span id="page-104-1"></span>**10.2.3.4.4 DdsDurability**

**Value Configuration Class**

**Description** See "GROUP\_DATA" chapter of DDS [\[1\]](#page-8-2).

c

c

**Pre-compile time** X All Variants

Classic Platform

**Included Parameters**

**No Included Containers**

**Parameter Name** DdsDurabilityKind **Parent Container** [DdsDurability](#page-104-0)

**Multiplicity** 1

**Default value** [VOLATILE](#page-105-4) **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-105-1"></span>**10.2.3.4.5 DdsDurabilityService**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** DdsDurabilityService

**Parent Container** [DdsDataWriterQoS,](#page-86-2) [DdsTopicQoS](#page-95-2)

**Description** Describes the DDS [\[1\]](#page-8-2) DURABILITY\_SERVICE QoS policy.

**Value Configuration Class**

**Description** See "DURABILITY" chapter of DDS [\[1\]](#page-8-2).

**Type** EcucEnumerationParamDef

c

d

**Range**

c

**Service** d

**Parameter Name Multiplicity ECUC ID**

[DdsDurabilityKind](#page-105-2) 1 [\[ECUC\\_Dds\\_00035\]](#page-105-3)

<span id="page-105-3"></span>**[ECUC\_Dds\_00035] Definition of EcucEnumerationParamDef DdsDurabilityKind**

<span id="page-105-2"></span>PERSISTENT See "DURABILITY" chapter of DDS[\[1\]](#page-8-2). TRANSIENT See "DURABILITY" chapter of DDS [\[1\]](#page-8-2). TRANSIENT\_LOCAL See "DURABILITY" chapter of DDS [\[1\]](#page-8-2).

<span id="page-105-4"></span>VOLATILE See "DURABILITY" chapter of DDS [\[1\]](#page-8-2).

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-105-5"></span>**[ECUC\_Dds\_00036] Definition of EcucParamConfContainerDef DdsDurability**

<span id="page-105-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

106 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Classic Platform

**Included Parameters**

**No Included Containers**

**CleanupDelay** d

c

c

**toryDepth** d

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** DdsDurabilityServiceCleanupDelay

**Parameter Name** DdsDurabilityServiceHistoryDepth

**Description** See "DURABILITY\_SERVICE" chapter of DDS [\[1\]](#page-8-2).

**Parent Container** [DdsDurabilityService](#page-105-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** 1 **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65534

**Description** See "DURABILITY\_SERVICE" chapter of DDS [\[1\]](#page-8-2).

<span id="page-106-0"></span>Time given in seconds.

**Parent Container** [DdsDurabilityService](#page-105-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

[DdsDurabilityServiceCleanupDelay](#page-106-0) 1 [\[ECUC\\_Dds\\_00037\]](#page-106-1) [DdsDurabilityServiceHistoryDepth](#page-106-2) 1 [\[ECUC\\_Dds\\_00119\]](#page-106-3) [DdsDurabilityServiceHistoryKind](#page-107-0) 1 [\[ECUC\\_Dds\\_00038\]](#page-107-1) [DdsDurabilityServiceMaxInstances](#page-107-2) 1 [\[ECUC\\_Dds\\_00121\]](#page-107-3) [DdsDurabilityServiceMaxSamples](#page-108-1) 1 [\[ECUC\\_Dds\\_00120\]](#page-108-2) [DdsDurabilityServiceMaxSamplesPerInstance](#page-108-3) 1 [\[ECUC\\_Dds\\_00122\]](#page-108-4)

<span id="page-106-1"></span>**[ECUC\_Dds\_00037] Definition of EcucFloatParamDef DdsDurabilityService**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-106-3"></span>**[ECUC\_Dds\_00119] Definition of EcucIntegerParamDef DdsDurabilityServiceHis-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-106-2"></span>5

107 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Classic Platform

<span id="page-107-0"></span>4

<span id="page-107-1"></span>**[ECUC\_Dds\_00038] Definition of EcucEnumerationParamDef DdsDurabilitySer-**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-107-2"></span>**Post-build time** –

<span id="page-107-3"></span>**[ECUC\_Dds\_00121] Definition of EcucIntegerParamDef DdsDurabilityService**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

108 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

KEEP\_ALL See "DURABILITY\_SERVICE" chapter of DDS [\[1\]](#page-8-2).

<span id="page-107-4"></span>KEEP\_LAST See "DURABILITY\_SERVICE" chapter of DDS [\[1\]](#page-8-2).

**Scope / Dependency** scope: ECU

**Parameter Name** DdsDurabilityServiceHistoryKind

**Type** EcucEnumerationParamDef

**Parameter Name** DdsDurabilityServiceMaxInstances

**Description** See "DURABILITY\_SERVICE" chapter of DDS [\[1\]](#page-8-2).

**Parent Container** [DdsDurabilityService](#page-105-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**Description** See "DURABILITY\_SERVICE" chapter of DDS [\[1\]](#page-8-2).

**Parent Container** [DdsDurabilityService](#page-105-0)

**Default value** [KEEP\\_LAST](#page-107-4) **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

c

**Range**

c

c

**viceHistoryKind** d

**Value Configuration Class**

**MaxInstances** d

**Multiplicity** 1

Classic Platform

<span id="page-108-2"></span>**[ECUC\_Dds\_00120] Definition of EcucIntegerParamDef DdsDurabilityService**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-108-3"></span>**Post-build time** –

<span id="page-108-4"></span>**[ECUC\_Dds\_00122] Definition of EcucIntegerParamDef DdsDurabilityService**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-108-5"></span>**[ECUC\_Dds\_00025] Definition of EcucParamConfContainerDef DdsPresentation**

109 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**MaxSamples** d

**Parameter Name** DdsDurabilityServiceMaxSamples

**Description** See "DURABILITY\_SERVICE" chapter of DDS [\[1\]](#page-8-2).

**Parameter Name** DdsDurabilityServiceMaxSamplesPerInstance

**Description** See "DURABILITY\_SERVICE" chapter of DDS [\[1\]](#page-8-2).

**Parent Container** [DdsDurabilityService](#page-105-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**MaxSamplesPerInstance** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

<span id="page-108-0"></span>**10.2.3.4.6 DdsPresentation**

**Value Configuration Class**

c

c

d

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**Parent Container** [DdsDurabilityService](#page-105-0)

**Type** EcucIntegerParamDef

<span id="page-108-1"></span>Classic Platform

**Container Name** DdsPresentation

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**AccessScope** d

**Range**

c

**entAccess** d

c

**Parent Container** [DdsPublisherQoS,](#page-83-0) [DdsSubscriberQoS](#page-89-0)

**Parameter Name** DdsPresentationAccessScope

**Type** EcucEnumerationParamDef

**Parameter Name** DdsPresentationCoherentAccess

**Description** See "PRESENTATION" chapter of DDS [\[1\]](#page-8-2).

**Description** See "PRESENTATION" chapter of DDS [\[1\]](#page-8-2).

**Parent Container** [DdsPresentation](#page-109-0)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [DdsPresentation](#page-109-0)

**Multiplicity** 1

**Value Configuration Class**

**Description** Describes the DDS [\[1\]](#page-8-2) PRESENTATION QoS policy.

**Parameter Name Multiplicity ECUC ID**

[DdsPresentationAccessScope](#page-109-1) 1 [\[ECUC\\_Dds\\_00069\]](#page-109-2) [DdsPresentationCoherentAccess](#page-109-3) 1 [\[ECUC\\_Dds\\_00070\]](#page-109-4) [DdsPresentationOrderedAccess](#page-110-2) 1 [\[ECUC\\_Dds\\_00071\]](#page-110-3)

<span id="page-109-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-109-2"></span>**[ECUC\_Dds\_00069] Definition of EcucEnumerationParamDef DdsPresentation**

<span id="page-109-1"></span>GROUP See "PRESENTATION" chapter of DDS [\[1\]](#page-8-2). INSTANCE See "PRESENTATION" chapter of DDS [\[1\]](#page-8-2).

TOPIC See "PRESENTATION" chapter of DDS [\[1\]](#page-8-2).

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-109-4"></span>**[ECUC\_Dds\_00070] Definition of EcucBooleanParamDef DdsPresentationCoher-**

<span id="page-109-3"></span>5

110 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Classic Platform

4

<span id="page-110-3"></span>**[ECUC\_Dds\_00071] Definition of EcucBooleanParamDef DdsPresentationOr-**

<span id="page-110-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-110-4"></span>**[ECUC\_Dds\_00039] Definition of EcucParamConfContainerDef DdsDeadline** d

**Link time** –

**Post-build time** –

111 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-110-0"></span>**Pre-compile time** X All Variants

**Parent Container** [DdsDataReaderQoS,](#page-92-2) [DdsDataWriterQoS,](#page-86-2) [DdsTopicQoS](#page-95-2)

**Parameter Name Multiplicity ECUC ID**

[DdsDeadlinePeriod](#page-111-2) 1 [\[ECUC\\_Dds\\_00040\]](#page-111-3)

**Description** Describes the DDS [\[1\]](#page-8-2) DEADLINE QoS policy.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Parameter Name** DdsPresentationOrderedAccess

**Description** See "PRESENTATION" chapter of DDS [\[1\]](#page-8-2).

**Parent Container** [DdsPresentation](#page-109-0)

**Scope / Dependency** scope: local

**Container Name** DdsDeadline

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

<span id="page-110-1"></span>**10.2.3.4.7 DdsDeadline**

**Value Configuration Class**

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**deredAccess** d

c

c

Classic Platform

<span id="page-111-3"></span>**[ECUC\_Dds\_00040] Definition of EcucFloatParamDef DdsDeadlinePeriod** d

**Link time** –

**Post-build time** –

<span id="page-111-4"></span>**[ECUC\_Dds\_00041] Definition of EcucParamConfContainerDef DdsLatencyBud-**

<span id="page-111-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

112 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Parent Container** [DdsDataReaderQoS,](#page-92-2) [DdsDataWriterQoS,](#page-86-2) [DdsTopicQoS](#page-95-2) **Description** Describes the DDS [\[1\]](#page-8-2) LATENCY\_BUDGET QoS policy.

**Parameter Name Multiplicity ECUC ID**

[DdsLatencyBudgetDuration](#page-112-2) 1 [\[ECUC\\_Dds\\_00042\]](#page-112-3)

**Pre-compile time** X All Variants

<span id="page-111-2"></span>Time given in seconds.

**Parameter Name** DdsDeadlinePeriod **Parent Container** [DdsDeadline](#page-110-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-111-1"></span>**10.2.3.4.8 DdsLatencyBudget**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** DdsLatencyBudget

**Value Configuration Class**

**Description** See "DEADLINE" chapter of DDS [\[1\]](#page-8-2).

c

c

**get** d

Classic Platform

<span id="page-112-3"></span>**[ECUC\_Dds\_00042] Definition of EcucFloatParamDef DdsLatencyBudgetDura-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-112-4"></span>**[ECUC\_Dds\_00043] Definition of EcucParamConfContainerDef DdsOwnership** d

**Link time** –

**Post-build time** –

113 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-112-0"></span>**Pre-compile time** X All Variants

**Parent Container** [DdsDataReaderQoS,](#page-92-2) [DdsDataWriterQoS,](#page-86-2) [DdsTopicQoS](#page-95-2) **Description** Describes the DDS [\[1\]](#page-8-2) OWNERSHIP QoS policy.

**Parameter Name Multiplicity ECUC ID**

[DdsOwnershipKind](#page-113-2) 1 [\[ECUC\\_Dds\\_00044\]](#page-113-3)

**tion** d

c

**Parameter Name** DdsLatencyBudgetDuration

**Description** See "LATENCY\_BUDGET" chapter of DDS [\[1\]](#page-8-2).

<span id="page-112-2"></span>Time given in seconds.

**Parent Container** [DdsLatencyBudget](#page-111-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

<span id="page-112-1"></span>**10.2.3.4.9 DdsOwnership**

**Scope / Dependency** scope: ECU

**Container Name** DdsOwnership

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Value Configuration Class**

Classic Platform

<span id="page-113-3"></span>**[ECUC\_Dds\_00044] Definition of EcucEnumerationParamDef DdsOwnership**

**Range** EXCLUSIVE See "OWNERSHIP" chapter of DDS [\[1\]](#page-8-2).

**Link time** –

**Post-build time** –

<span id="page-113-5"></span>**[ECUC\_Dds\_00045] Definition of EcucParamConfContainerDef DdsOwnership**

<span id="page-113-0"></span>**Pre-compile time** X All Variants

**Description** Describes the DDS [\[1\]](#page-8-2) OWNERSHIP\_STRENGTH QoS policy.

**Parameter Name Multiplicity ECUC ID**

[DdsOwnershipStrengthValue](#page-114-2) 1 [\[ECUC\\_Dds\\_00046\]](#page-114-3)

**Link time** –

**Post-build time** –

114 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-113-4"></span><span id="page-113-2"></span>SHARED See "OWNERSHIP" chapter of DDS [\[1\]](#page-8-2).

**Pre-compile time** X All Variants

**Kind** d

c

**Strength** d

**Parameter Name** DdsOwnershipKind **Parent Container** [DdsOwnership](#page-112-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** [SHARED](#page-113-4) **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-113-1"></span>**10.2.3.4.10 DdsOwnershipStrength**

**Container Name** DdsOwnershipStrength **Parent Container** [DdsDataWriterQoS](#page-86-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Description** See "OWNERSHIP" chapter of DDS [\[1\]](#page-8-2).

Classic Platform

<span id="page-114-3"></span>**[ECUC\_Dds\_00046] Definition of EcucIntegerParamDef DdsOwnershipStrength**

<span id="page-114-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-114-4"></span>**[ECUC\_Dds\_00047] Definition of EcucParamConfContainerDef DdsLiveliness** d

**Link time** –

**Post-build time** –

115 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-114-0"></span>**Pre-compile time** X All Variants

**Parent Container** [DdsDataReaderQoS,](#page-92-2) [DdsDataWriterQoS,](#page-86-2) [DdsTopicQoS](#page-95-2)

**Parameter Name Multiplicity ECUC ID**

[DdsLivelinessLeaseDuration](#page-115-1) 1 [\[ECUC\\_Dds\\_00049\]](#page-115-2) [DdsLivenessKind](#page-115-3) 1 [\[ECUC\\_Dds\\_00048\]](#page-115-4)

**Description** Describes the DDS [\[1\]](#page-8-2) LIVELINESS QoS policy.

**Value** d

c

**Parameter Name** DdsOwnershipStrengthValue **Parent Container** [DdsOwnershipStrength](#page-113-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

<span id="page-114-1"></span>**10.2.3.4.11 DdsLiveliness**

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**Container Name** DdsLiveliness

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Description** See "OWNERSHIP\_STRENGTH" chapter of DDS [\[1\]](#page-8-2).

Classic Platform

<span id="page-115-2"></span>**[ECUC\_Dds\_00049] Definition of EcucFloatParamDef DdsLivelinessLeaseDura-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-115-4"></span>**[ECUC\_Dds\_00048] Definition of EcucEnumerationParamDef DdsLivenessKind**

<span id="page-115-5"></span><span id="page-115-3"></span>AUTOMATIC See "LIVELINESS" chapter of DDS [\[1\]](#page-8-2). MANUAL\_BY\_PARTICIPANT See "LIVELINESS" chapter of DDS [\[1\]](#page-8-2).

MANUAL\_BY\_TOPIC See "LIVELINESS" chapter of DDS [\[1\]](#page-8-2).

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-115-6"></span>**[ECUC\_Dds\_00087] Definition of EcucParamConfContainerDef DdsTimeBased**

116 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Parameter Name** DdsLivelinessLeaseDuration

**Description** See "LIVELINESS" chapter of DDS [\[1\]](#page-8-2).

<span id="page-115-1"></span>Time given in seconds.

**Parent Container** [DdsLiveliness](#page-114-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** DdsLivenessKind **Parent Container** [DdsLiveliness](#page-114-0)

**Default value** [AUTOMATIC](#page-115-5) **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-115-0"></span>**10.2.3.4.12 DdsTimeBasedFilter**

**Multiplicity** 1

**Value Configuration Class**

**Description** See "LIVELINESS" chapter of DDS [\[1\]](#page-8-2).

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**tion** d

c

d

**Range**

c

**Filter** d

Classic Platform

**Container Name** DdsTimeBasedFilter **Parent Container** [DdsDataReaderQoS](#page-92-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**mumSeparation** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

<span id="page-116-2"></span>**10.2.3.4.13 DdsPartition**

**Scope / Dependency** scope: ECU

**Container Name** DdsPartition

**Parent Container** [DdsPublisherQoS,](#page-83-0) [DdsSubscriberQoS](#page-89-0) **Description** Describes the DDS [\[1\]](#page-8-2) PARTITION QoS policy.

**Value Configuration Class**

c

c

**Description** Describes the DDS [\[1\]](#page-8-2) TIME\_BASED\_FILTER QoS policy.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** DdsTimeBasedFilterMinimumSeparation

**Description** See "TIME\_BASED\_FILTER" chapter of DDS [\[1\]](#page-8-2).

<span id="page-116-3"></span>Time given in seconds.

**Parent Container** [DdsTimeBasedFilter](#page-116-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

[DdsTimeBasedFilterMinimumSeparation](#page-116-3) 1 [\[ECUC\\_Dds\\_00088\]](#page-116-4)

<span id="page-116-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-116-4"></span>**[ECUC\_Dds\_00088] Definition of EcucFloatParamDef DdsTimeBasedFilterMini-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-116-5"></span>**[ECUC\_Dds\_00026] Definition of EcucParamConfContainerDef DdsPartition** d

<span id="page-116-1"></span>5

117 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Classic Platform

4

**Link time** –

**Post-build time** –

<span id="page-117-3"></span>**[ECUC\_Dds\_00072] Definition of EcucStringParamDef DdsPartitionName** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-117-4"></span>**[ECUC\_Dds\_00050] Definition of EcucParamConfContainerDef DdsReliability** d

<span id="page-117-0"></span>5

118 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Parent Container** [DdsDataReaderQoS,](#page-92-2) [DdsDataWriterQoS,](#page-86-2) [DdsTopicQoS](#page-95-2) **Description** Describes the DDS [\[1\]](#page-8-2) RELIABILITY QoS policy.

<span id="page-117-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

[DdsPartitionName](#page-117-2) 1..65534 [\[ECUC\\_Dds\\_00072\]](#page-117-3)

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false

**Parameter Name** DdsPartitionName **Parent Container** [DdsPartition](#page-116-1)

**Type** EcucStringParamDef

**Multiplicity** 1..65534

**Scope / Dependency** scope: ECU

**Container Name** DdsReliability

<span id="page-117-1"></span>**10.2.3.4.14 DdsReliability**

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** See "PARTITION" chapter of DDS [\[1\]](#page-8-2).

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

Classic Platform

4

<span id="page-118-1"></span>**[ECUC\_Dds\_00051] Definition of EcucEnumerationParamDef DdsReliabilityKind**

**Range** BEST\_EFFORT See "RELIABILITY" chapter of DDS [\[1\]](#page-8-2).

**Link time** –

**Post-build time** –

<span id="page-118-3"></span>**[ECUC\_Dds\_00052] Definition of EcucFloatParamDef DdsReliabilityMaxBlocking**

5

119 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-118-0"></span>RELIABLE See "RELIABILITY" chapter of DDS [\[1\]](#page-8-2).

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

[DdsReliabilityKind](#page-118-0) 1 [\[ECUC\\_Dds\\_00051\]](#page-118-1) [DdsReliabilityMaxBlockingTime](#page-118-2) 1 [\[ECUC\\_Dds\\_00052\]](#page-118-3)

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false

**Parameter Name** DdsReliabilityKind **Parent Container** [DdsReliability](#page-117-0)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [DdsReliability](#page-117-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Multiplicity** 1

**Default value** 0.1 **Post-Build Variant Value** false

**Value Configuration Class**

**Description** See "RELIABILITY" chapter of DDS [\[1\]](#page-8-2).

**Type** EcucEnumerationParamDef

**Parameter Name** DdsReliabilityMaxBlockingTime

**Description** See "RELIABILITY" chapter of DDS [\[1\]](#page-8-2).

<span id="page-118-2"></span>Time given in seconds.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

**Time** d

Classic Platform

4

<span id="page-119-4"></span>**[ECUC\_Dds\_00053] Definition of EcucParamConfContainerDef DdsTransportPri-**

<span id="page-119-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

**ority** d

**Scope / Dependency** scope: ECU

<span id="page-119-1"></span>**10.2.3.4.15 DdsTransportPriority**

**Container Name** DdsTransportPriority

**Parameter Name** DdsTransportPriorityValue **Parent Container** [DdsTransportPriority](#page-119-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Range** 0 .. 65534

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Value** d

**Parent Container** [DdsDataWriterQoS,](#page-86-2) [DdsTopicQoS](#page-95-2)

**Description** Describes the DDS [\[1\]](#page-8-2) TRANSPORT\_PRIORITY QoS policy.

**Parameter Name Multiplicity ECUC ID**

**Description** See "TRANSPORT\_PRIORITY" chapter of DDS [\[1\]](#page-8-2).

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-119-2"></span>5

120 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[DdsTransportPriorityValue](#page-119-2) 1 [\[ECUC\\_Dds\\_00054\]](#page-119-3)

**Link time** –

**Post-build time** –

<span id="page-119-3"></span>**[ECUC\_Dds\_00054] Definition of EcucIntegerParamDef DdsTransportPriority**

**Pre-compile time** X All Variants

Classic Platform

4

<span id="page-120-4"></span>**[ECUC\_Dds\_00055] Definition of EcucParamConfContainerDef DdsLifespan** d

**Link time** –

**Post-build time** –

<span id="page-120-3"></span>**[ECUC\_Dds\_00056] Definition of EcucFloatParamDef DdsLifespanDuration** d

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

121 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-120-0"></span>**Pre-compile time** X All Variants

**Post-build time** –

**Scope / Dependency** scope: ECU

**Container Name** DdsLifespan

**Parameter Name** DdsLifespanDuration

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Description** See "LIFESPAN" chapter of DDS [\[1\]](#page-8-2).

**Parent Container** [DdsLifespan](#page-120-0)

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Parent Container** [DdsDataWriterQoS,](#page-86-2) [DdsTopicQoS](#page-95-2)

**Description** Describes the DDS [\[1\]](#page-8-2) LIFESPAN QoS policy.

**Parameter Name Multiplicity ECUC ID**

<span id="page-120-2"></span>Time given in seconds.

[DdsLifespanDuration](#page-120-2) 1 [\[ECUC\\_Dds\\_00056\]](#page-120-3)

<span id="page-120-1"></span>**10.2.3.4.16 DdsLifespan**

c

Classic Platform

<span id="page-121-5"></span>**[ECUC\_Dds\_00057] Definition of EcucParamConfContainerDef DdsDestination**

<span id="page-121-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-121-3"></span>**[ECUC\_Dds\_00058] Definition of EcucEnumerationParamDef DdsDestinationOr-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

122 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-121-4"></span><span id="page-121-2"></span>BY\_RECEPTION\_TIMESTAMP See "DESTINATION\_ORDER" chapter of DDS [\[1\]](#page-8-2).

BY\_SOURCE\_TIMESTAMP See "DESTINATION\_ORDER" chapter of DDS [\[1\]](#page-8-2).

**Parent Container** [DdsDataReaderQoS,](#page-92-2) [DdsDataWriterQoS,](#page-86-2) [DdsTopicQoS](#page-95-2) **Description** Describes the DDS [\[1\]](#page-8-2) DESTINATION\_ORDER QoS policy.

**Parameter Name Multiplicity ECUC ID**

**Description** See "DESTINATION\_ORDER" chapter of DDS [\[1\]](#page-8-2).

[DdsDestinationOrderKind](#page-121-2) 1 [\[ECUC\\_Dds\\_00058\]](#page-121-3)

<span id="page-121-1"></span>**10.2.3.4.17 DdsDestinationOrder**

**Container Name** DdsDestinationOrder

**Parameter Name** DdsDestinationOrderKind **Parent Container** [DdsDestinationOrder](#page-121-0)

**Type** EcucEnumerationParamDef

**Default value** [BY\\_RECEPTION\\_TIMESTAMP](#page-121-4)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**derKind** d

**Range**

c

**Order** d

Classic Platform

<span id="page-122-7"></span>**[ECUC\_Dds\_00059] Definition of EcucParamConfContainerDef DdsHistory** d

**Link time** –

**Post-build time** –

<span id="page-122-3"></span>**[ECUC\_Dds\_00060] Definition of EcucEnumerationParamDef DdsHistoryKind** d

<span id="page-122-6"></span><span id="page-122-2"></span>KEEP\_LAST See "HISTORY" chapter of DDS [\[1\]](#page-8-2).

**Pre-compile time** X All Variants

**Range** KEEP\_ALL See "HISTORY" chapter of DDS [\[1\]](#page-8-2).

**Link time** –

**Post-build time** –

<span id="page-122-5"></span>**[ECUC\_Dds\_00063] Definition of EcucIntegerParamDef DdsHistoryOrderDepth** d

<span id="page-122-4"></span>5

123 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-122-0"></span>**Pre-compile time** X All Variants

**Parent Container** [DdsDataReaderQoS,](#page-92-2) [DdsDataWriterQoS,](#page-86-2) [DdsTopicQoS](#page-95-2)

**Parameter Name Multiplicity ECUC ID**

[DdsHistoryKind](#page-122-2) 1 [\[ECUC\\_Dds\\_00060\]](#page-122-3) [DdsHistoryOrderDepth](#page-122-4) 1 [\[ECUC\\_Dds\\_00063\]](#page-122-5)

**Description** Describes the DDS [\[1\]](#page-8-2) HISTORY QoS policy.

<span id="page-122-1"></span>**10.2.3.4.18 DdsHistory**

**Container Name** DdsHistory

**Parameter Name** DdsHistoryKind **Parent Container** [DdsHistory](#page-122-0)

**Default value** [KEEP\\_LAST](#page-122-6) **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [DdsHistory](#page-122-0)

**Parameter Name** DdsHistoryOrderDepth

**Description** See "HISTORY" chapter of DDS [\[1\]](#page-8-2).

**Multiplicity** 1

**Value Configuration Class**

**Description** See "HISTORY" chapter of DDS [\[1\]](#page-8-2).

**Type** EcucEnumerationParamDef

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

Classic Platform

4

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-123-4"></span>**[ECUC\_Dds\_00061] Definition of EcucParamConfContainerDef DdsResource**

<span id="page-123-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-123-3"></span>**[ECUC\_Dds\_00064] Definition of EcucIntegerParamDef DdsResouceLimitsMax**

<span id="page-123-2"></span>5

124 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Parent Container** [DdsDataReaderQoS,](#page-92-2) [DdsDataWriterQoS,](#page-86-2) [DdsTopicQoS](#page-95-2) **Description** Describes the DDS [\[1\]](#page-8-2) RESOURCE\_LIMITS QoS policy.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** DdsResouceLimitsMaxInstances

**Description** See "RESOURCE\_LIMITS" chapter of DDS [\[1\]](#page-8-2).

**Parent Container** [DdsResourceLimits](#page-123-0)

[DdsResouceLimitsMaxInstances](#page-123-2) 1 [\[ECUC\\_Dds\\_00064\]](#page-123-3) [DdsResouceLimitsMaxSamples](#page-124-0) 1 [\[ECUC\\_Dds\\_00062\]](#page-124-1) [DdsResouceLimitsMaxSamplesPerInstance](#page-124-2) 1 [\[ECUC\\_Dds\\_00065\]](#page-124-3)

**Multiplicity** 1

**Default value** 1 **Post-Build Variant Value** false

**Value Configuration Class**

c

**Limits** d

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

<span id="page-123-1"></span>**10.2.3.4.19 DdsResourceLimits**

**Container Name** DdsResourceLimits

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Instances** d

c

**Type** EcucIntegerParamDef

Classic Platform

4

**Pre-compile time** X All Variants

**Link time** –

<span id="page-124-0"></span>**Post-build time** –

<span id="page-124-1"></span>**[ECUC\_Dds\_00062] Definition of EcucIntegerParamDef DdsResouceLimitsMax**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-124-2"></span>**Post-build time** –

<span id="page-124-3"></span>**[ECUC\_Dds\_00065] Definition of EcucIntegerParamDef DdsResouceLimitsMax**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

125 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Multiplicity** 1

**Value Configuration Class**

c

c

c

**Samples** d

**Range** 0 .. 65534 **Default value** 65534 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** DdsResouceLimitsMaxSamples

**Description** See "RESOURCE\_LIMITS" chapter of DDS [\[1\]](#page-8-2).

**Parameter Name** DdsResouceLimitsMaxSamplesPerInstance

**Description** See "RESOURCE\_LIMITS" chapter of DDS [\[1\]](#page-8-2).

**Parent Container** [DdsResourceLimits](#page-123-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**SamplesPerInstance** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65534 **Default value** 65534 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Range** 0 .. 65534 **Default value** 65534 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [DdsResourceLimits](#page-123-0)

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

Classic Platform

<span id="page-125-5"></span>**[ECUC\_Dds\_00027] Definition of EcucParamConfContainerDef DdsEntityFactory**

<span id="page-125-0"></span>**Pre-compile time** X All Variants

**Parent Container** [DdsDomainParticipantQoS,](#page-78-1) [DdsPublisherQoS,](#page-83-0) [DdsSubscriberQoS](#page-89-0)

**Link time** –

**Post-build time** –

<span id="page-125-4"></span>**[ECUC\_Dds\_00073] Definition of EcucBooleanParamDef DdsEntityFactoryAu-**

<span id="page-125-3"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-125-6"></span>**[ECUC\_Dds\_00066] Definition of EcucParamConfContainerDef DdsWriterData**

126 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Description** Describes the DDS [\[1\]](#page-8-2) ENTITY\_FACTORY QoS policy.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** DdsEntityFactoryAutoenableCreatedEntities

**Description** See "ENTITY\_FACTORY" chapter of DDS [\[1\]](#page-8-2).

[DdsEntityFactoryAutoenableCreatedEntities](#page-125-3) 1 [\[ECUC\\_Dds\\_00073\]](#page-125-4)

<span id="page-125-1"></span>**10.2.3.4.20 DdsEntityFactory**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**toenableCreatedEntities** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-125-2"></span>**10.2.3.4.21 DdsWriterDataLifecycle**

**Value Configuration Class**

**Parent Container** [DdsEntityFactory](#page-125-0)

**Type** EcucBooleanParamDef

**Container Name** DdsEntityFactory

d

c

c

**Lifecycle** d

Classic Platform

**Container Name** DdsWriterDataLifecycle **Parent Container** [DdsDataWriterQoS](#page-86-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**isteredInstances** d

**Value Configuration Class**

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-126-2"></span>**10.2.3.4.22 DdsReaderDataLifecycle**

**Container Name** DdsReaderDataLifecycle **Parent Container** [DdsDataReaderQoS](#page-92-2)

**Post-Build Variant Multiplicity** false

c

c

**Lifecycle** d

**Description** Describes the DDS [\[1\]](#page-8-2) WRITER\_DATA\_LIFECYCLE QoS policy.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** DdsAutodisposeUnregisteredInstances

**Description** See "WRITER\_DATA\_LIFECYCLE" chapter of DDS [\[1\]](#page-8-2).

**Parent Container** [DdsWriterDataLifecycle](#page-126-0)

**Type** EcucBooleanParamDef

[DdsAutodisposeUnregisteredInstances](#page-126-3) 1 [\[ECUC\\_Dds\\_00067\]](#page-126-4)

**Link time** –

**Post-build time** –

<span id="page-126-4"></span>**[ECUC\_Dds\_00067] Definition of EcucBooleanParamDef DdsAutodisposeUnreg-**

<span id="page-126-3"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-126-5"></span>**[ECUC\_Dds\_00095] Definition of EcucParamConfContainerDef DdsReaderData**

<span id="page-126-1"></span>5

127 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Description** Describes the DDS [\[1\]](#page-8-2) READER\_DATA\_LIFECYCLE QoS policy.

<span id="page-126-0"></span>**Pre-compile time** X All Variants

Classic Platform

4

<span id="page-127-1"></span>**[ECUC\_Dds\_00097] Definition of EcucIntegerParamDef DdsAutopurgeDisposed**

<span id="page-127-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-127-3"></span>**[ECUC\_Dds\_00096] Definition of EcucIntegerParamDef DdsAutopurgeNowriter**

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** DdsAutopurgeDisposedSamplesDelay

**Parameter Name** DdsAutopurgeNowriterSamplesDelay

**Description** See "READER\_DATA\_LIFECYCLE" chapter of DDS [\[1\]](#page-8-2).

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-127-2"></span>5

128 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Parent Container** [DdsReaderDataLifecycle](#page-126-1)

**Type** EcucIntegerParamDef

**Description** See "READER\_DATA\_LIFECYCLE" chapter of DDS [\[1\]](#page-8-2).

**Parent Container** [DdsReaderDataLifecycle](#page-126-1)

**Type** EcucIntegerParamDef

[DdsAutopurgeDisposedSamplesDelay](#page-127-0) 1 [\[ECUC\\_Dds\\_00097\]](#page-127-1) [DdsAutopurgeNowriterSamplesDelay](#page-127-2) 1 [\[ECUC\\_Dds\\_00096\]](#page-127-3)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**SamplesDelay** d

**Multiplicity** 1

**Value Configuration Class**

**SamplesDelay** d

**Multiplicity** 1

**Range** 0 .. 65534 **Default value** 65534 **Post-Build Variant Value** false

**Range** 0 .. 65534 **Default value** 65534 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

c

c

**Pre-compile time** X All Variants

Classic Platform

4

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

129 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Scope / Dependency** scope: ECU

<span id="page-128-0"></span>**10.3 Published Information**

c

Classic Platform

<span id="page-129-0"></span>**A Not applicable requirements**

130 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Na

Classic Platform

<span id="page-130-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R22-11**

<span id="page-130-2"></span>**B.1.1 Added Specification Items in R22-11**

RTPS compliance

00727] DDS standard serialization/deserialization rules

DDS Data serialization

DDS-security

MAC usage

CSM library usage

MAC check failure

MAC calculation failure

Repetition or Insertion of Information

Loss or Incorrect sequence of Information

5

131 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

DDS serialization of primitive types

DDS serialization of ARRAY data type

DDS serialization of enumeration data types

DDS serialization of STRUCTURE data type

Encoding Format and Endianness of Strings in DDS

**Number Heading**

[\[CP\\_SWS\\_Dds\\_-](#page-21-1)

[CP\_SWS\_Dds\_-

[\[CP\\_SWS\\_Dds\\_-](#page-21-2)

[\[CP\\_SWS\\_Dds\\_-](#page-22-0)

[\[CP\\_SWS\\_Dds\\_-](#page-22-1)

[\[CP\\_SWS\\_Dds\\_-](#page-22-2)

[\[CP\\_SWS\\_Dds\\_-](#page-21-0)

[\[CP\\_SWS\\_Dds\\_-](#page-23-3)

[\[CP\\_SWS\\_Dds\\_-](#page-27-2)

[\[CP\\_SWS\\_Dds\\_-](#page-27-3)

[\[CP\\_SWS\\_Dds\\_-](#page-27-4)

[\[CP\\_SWS\\_Dds\\_-](#page-28-1)

[\[CP\\_SWS\\_Dds\\_-](#page-28-2)

[\[CP\\_SWS\\_Dds\\_-](#page-28-3)

[\[CP\\_SWS\\_Dds\\_-](#page-29-2)

[00726\]](#page-21-1)

[00728\]](#page-21-2)

[00729\]](#page-22-0)

[00730\]](#page-22-1)

[00731\]](#page-22-2)

[00734\]](#page-21-0)

[00735\]](#page-23-3)

[00750\]](#page-27-2)

[00752\]](#page-27-3)

[00753\]](#page-27-4)

[00756\]](#page-28-1)

[00758\]](#page-28-2)

[00761\]](#page-28-3)

[00762\]](#page-29-2)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-130-1"></span>**B.1 Traceable item history of this document according to**

Classic Platform

4

Delay of Information

CRC check failure

Dds\_Init behaviour

Dds\_Init - Entity state

Dds\_Init - Buffer state

Dds\_RxMainFunction

Dds\_TxMainFunction

Dds\_GetVersion - Null VersionInfoPtr

Dds\_RxMainFunction - Error conditions

Dds\_RxMainFunction - OK conditions

Dds\_TxMainFunction - Error conditions

Dds\_TxMainFunction - OK conditions

5

132 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Corruption of Information

**Number Heading**

[\[CP\\_SWS\\_Dds\\_-](#page-29-0)

[\[CP\\_SWS\\_Dds\\_-](#page-29-3)

[\[CP\\_SWS\\_Dds\\_-](#page-29-4)

[\[CP\\_SWS\\_Dds\\_-](#page-30-4)

[\[CP\\_SWS\\_Dds\\_-](#page-30-3)

[\[CP\\_SWS\\_Dds\\_-](#page-32-4)

[\[CP\\_SWS\\_Dds\\_-](#page-32-5)

[\[CP\\_SWS\\_Dds\\_-](#page-33-2)

[\[CP\\_SWS\\_Dds\\_-](#page-33-3)

[\[CP\\_SWS\\_Dds\\_-](#page-33-4)

[\[CP\\_SWS\\_Dds\\_-](#page-34-3)

[\[CP\\_SWS\\_Dds\\_-](#page-34-1)

[\[CP\\_SWS\\_Dds\\_-](#page-34-2)

[\[CP\\_SWS\\_Dds\\_-](#page-40-5)

[\[CP\\_SWS\\_Dds\\_-](#page-41-3)

[\[CP\\_SWS\\_Dds\\_-](#page-25-1)

[\[CP\\_SWS\\_Dds\\_-](#page-40-3)

[\[CP\\_SWS\\_Dds\\_-](#page-40-4)

[\[CP\\_SWS\\_Dds\\_-](#page-24-1)

[\[CP\\_SWS\\_Dds\\_-](#page-41-1)

[\[CP\\_SWS\\_Dds\\_-](#page-41-2)

[\[CP\\_SWS\\_Dds\\_-](#page-35-3)

[00763\]](#page-29-0)

[00766\]](#page-29-3)

[00769\]](#page-29-4)

[00772\]](#page-30-4)

[00773\]](#page-30-3)

[00801\]](#page-32-4)

[00802\]](#page-32-5)

[00810\]](#page-33-2)

[00811\]](#page-33-3)

[00812\]](#page-33-4)

[00813\]](#page-34-3)

[00820\]](#page-34-1)

[00821\]](#page-34-2)

[00823\]](#page-40-5)

[00824\]](#page-41-3)

[00825\]](#page-25-1)

[00826\]](#page-40-3)

[00827\]](#page-40-4)

[00828\]](#page-24-1)

[00829\]](#page-41-1)

[00830\]](#page-41-2)

[00831\]](#page-35-3)

Classic Platform

4

Internal transmission buffer presence

Dds\_Transmit - DDS\_E\_U\_PDUID\_REJECTED

Dds\_RxIndication - DDS\_E\_L\_PDUID\_IGNORED

Dds\_Transmit - Error conditions

Dds\_RxIndication - Error conditions

Dds\_RxIndication - OK condition

Internal reception buffer presence

Dds\_TxConfirmation behaviour

Dds\_TriggerTransmit behaviour

DDS USER\_DATA semantics

Topic name uniqueness

No data serialization

00884] Dds\_TriggerTransmit limitation

Dds\_TxConfirmation - Error conditions

Dds\_TriggerTransmit - Error conditions

Dds\_TriggerTransmit - Error conditions

5

133 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Dds\_Transmit - E\_OK

**Number Heading**

[\[CP\\_SWS\\_Dds\\_-](#page-42-2)

[\[CP\\_SWS\\_Dds\\_-](#page-42-3)

[\[CP\\_SWS\\_Dds\\_-](#page-38-1)

[\[CP\\_SWS\\_Dds\\_-](#page-36-3)

[\[CP\\_SWS\\_Dds\\_-](#page-37-1)

[\[CP\\_SWS\\_Dds\\_-](#page-23-4)

[\[CP\\_SWS\\_Dds\\_-](#page-35-1)

[\[CP\\_SWS\\_Dds\\_-](#page-35-2)

[\[CP\\_SWS\\_Dds\\_-](#page-36-2)

[\[CP\\_SWS\\_Dds\\_-](#page-36-4)

[\[CP\\_SWS\\_Dds\\_-](#page-37-2)

[\[CP\\_SWS\\_Dds\\_-](#page-37-3)

[\[CP\\_SWS\\_Dds\\_-](#page-25-4)

[\[CP\\_SWS\\_Dds\\_-](#page-38-2)

[\[CP\\_SWS\\_Dds\\_-](#page-38-3)

[\[CP\\_SWS\\_Dds\\_-](#page-39-0)

[\[CP\\_SWS\\_Dds\\_-](#page-39-1)

[\[CP\\_SWS\\_Dds\\_-](#page-39-2)

[CP\_SWS\_Dds\_-

[\[CP\\_SWS\\_Dds\\_-](#page-101-1)

[\[CP\\_SWS\\_Dds\\_-](#page-20-4) [CONSTR\\_00712\]](#page-20-4)

[\[CP\\_SWS\\_Dds\\_-](#page-20-5) [CONSTR\\_00725\]](#page-20-5)

[00832\]](#page-42-2)

[00833\]](#page-42-3)

[00835\]](#page-38-1)

[00841\]](#page-36-3)

[00843\]](#page-37-1)

[00851\]](#page-23-4)

[00852\]](#page-35-1)

[00854\]](#page-35-2)

[00855\]](#page-36-2)

[00861\]](#page-36-4)

[00862\]](#page-37-2)

[00863\]](#page-37-3)

[00864\]](#page-25-4)

[00871\]](#page-38-2)

[00872\]](#page-38-3)

[00881\]](#page-39-0)

[00882\]](#page-39-1)

[00883\]](#page-39-2)

[01001\]](#page-101-1)

Classic Platform

4

**Table B.1: Added Specification Items in R22-11**

<span id="page-133-2"></span>**B.2 Traceable item history of this document according to**

DDS serialization of UNION data type

CSM key configuration

CSM job configuration

<span id="page-133-0"></span>**B.1.2 Changed Specification Items in R22-11**

<span id="page-133-1"></span>**B.1.3 Deleted Specification Items in R22-11**

**AUTOSAR Release R23-11**

<span id="page-133-3"></span>**B.2.1 Added Specification Items in R23-11**

DDS Data deserialization

Rx queue processing rules

Rx queue processing algorithm

Tx queue processing algorithm

Tx queue processing rules

Delay of Information - receiving checks

5

134 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Number Heading**

[\[CP\\_SWS\\_Dds\\_-](#page-23-2)

[\[CP\\_SWS\\_Dds\\_-](#page-29-1)

[\[CP\\_SWS\\_Dds\\_-](#page-25-2)

[\[CP\\_SWS\\_Dds\\_-](#page-25-3)

[\[CP\\_SWS\\_Dds\\_-](#page-24-2)

[\[CP\\_SWS\\_Dds\\_-](#page-24-3)

[00736\]](#page-23-2)

[00764\]](#page-29-1)

[00834\]](#page-25-2)

[00836\]](#page-25-3)

[00837\]](#page-24-2)

[00838\]](#page-24-3)

DDS serialization of POINTER data type

**Number Heading**

[\[CP\\_SWS\\_Dds\\_-](#page-22-3) [CONSTR\\_00732\]](#page-22-3)

[\[CP\\_SWS\\_Dds\\_-](#page-22-4) [CONSTR\\_00733\]](#page-22-4)

[\[CP\\_SWS\\_Dds\\_-](#page-28-4) [CONSTR\\_00743\]](#page-28-4)

[\[CP\\_SWS\\_Dds\\_-](#page-27-5) [CONSTR\\_00754\]](#page-27-5)

none

none

Classic Platform

4

**Table B.2: Added Specification Items in R23-11**

Encoding Format and Endianness of Strings in DDS

**Number Heading**

**Number Heading**

RTPS Timestamp

<span id="page-134-0"></span>**B.2.2 Changed Specification Items in R23-11**

Processing timestamp

DDS-RTPS compliance

DDS Data serialization

CSM library usage

MAC calculation failure

Corruption of Information

Dds\_Init behaviour

Dds\_Init - Queue state

Repetition or Insertion of Information

Delay of Information - sending checks

Loss or Incorrect sequence of Information

Definiton of development errors in module Dds

Definition of imported datatypes of module Dds

Definition of scheduled function Dds\_MainFunction\_Rx

5

135 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Definiton of runtime errors in module Dds

Definition of datatype Dds\_ConfigType

[\[CP\\_SWS\\_Dds\\_-](#page-27-1)

[\[CP\\_SWS\\_Dds\\_-](#page-26-2)

[\[CP\\_SWS\\_Dds\\_-](#page-21-1)

[\[CP\\_SWS\\_Dds\\_-](#page-21-0)

[\[CP\\_SWS\\_Dds\\_-](#page-23-3)

[\[CP\\_SWS\\_Dds\\_-](#page-27-4)

[\[CP\\_SWS\\_Dds\\_-](#page-28-1)

[\[CP\\_SWS\\_Dds\\_-](#page-28-3)

[\[CP\\_SWS\\_Dds\\_-](#page-29-2)

[\[CP\\_SWS\\_Dds\\_-](#page-29-0)

[\[CP\\_SWS\\_Dds\\_-](#page-29-3)

[\[CP\\_SWS\\_Dds\\_-](#page-30-4)

[\[CP\\_SWS\\_Dds\\_-](#page-30-3)

[\[CP\\_SWS\\_Dds\\_-](#page-32-4)

[\[CP\\_SWS\\_Dds\\_-](#page-32-5)

[\[CP\\_SWS\\_Dds\\_-](#page-33-3)

[\[CP\\_SWS\\_Dds\\_-](#page-34-3)

[\[CP\\_SWS\\_Dds\\_-](#page-40-5)

[00726\]](#page-21-1)

[00734\]](#page-21-0)

[00735\]](#page-23-3)

[00753\]](#page-27-4)

[00756\]](#page-28-1)

[00761\]](#page-28-3)

[00762\]](#page-29-2)

[00763\]](#page-29-0)

[00766\]](#page-29-3)

[00772\]](#page-30-4)

[00773\]](#page-30-3)

[00801\]](#page-32-4)

[00802\]](#page-32-5)

[00811\]](#page-33-3)

[00813\]](#page-34-3)

[00823\]](#page-40-5)

[00859\]](#page-27-1)

[00873\]](#page-26-2)

Classic Platform

4

Definition of scheduled function Dds\_MainFunction\_Tx

Rx queues set processing order

Tx queues set processing order

Dds\_MainFunction\_Rx - Error conditions

Dds\_MainFunction\_Rx - OK conditions

Dds\_MainFunction\_Tx - Error conditions

Dds\_MainFunction\_Tx - OK conditions

Definition of API function Dds\_Transmit

Definition of mandatory interfaces in module Dds

Definition of callback function Dds\_TriggerTransmit

Definition of callback function Dds\_TxConfirmation

Definition of callback function Dds\_RxIndication

Dds\_Transmit - DDS\_E\_U\_PDUID\_REJECTED

Dds\_RxIndication - DDS\_E\_L\_PDUID\_IGNORED

5

136 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Internal transmission queues

Dds\_Transmit - E\_OK

Dds\_Transmit - Error conditions

Dds\_RxIndication - OK condition

Dds\_TriggerTransmit behaviour

Internal reception queues

Definition of optional interfaces in module Dds

**Number Heading**

[\[CP\\_SWS\\_Dds\\_-](#page-41-3)

[\[CP\\_SWS\\_Dds\\_-](#page-25-1)

[\[CP\\_SWS\\_Dds\\_-](#page-40-3)

[\[CP\\_SWS\\_Dds\\_-](#page-40-4)

[\[CP\\_SWS\\_Dds\\_-](#page-24-1)

[\[CP\\_SWS\\_Dds\\_-](#page-41-1)

[\[CP\\_SWS\\_Dds\\_-](#page-41-2)

[\[CP\\_SWS\\_Dds\\_-](#page-35-3)

[\[CP\\_SWS\\_Dds\\_-](#page-42-2)

[\[CP\\_SWS\\_Dds\\_-](#page-42-3)

[\[CP\\_SWS\\_Dds\\_-](#page-38-1)

[\[CP\\_SWS\\_Dds\\_-](#page-36-3)

[\[CP\\_SWS\\_Dds\\_-](#page-37-1)

[\[CP\\_SWS\\_Dds\\_-](#page-23-4)

[\[CP\\_SWS\\_Dds\\_-](#page-35-1)

[\[CP\\_SWS\\_Dds\\_-](#page-35-2)

[\[CP\\_SWS\\_Dds\\_-](#page-36-2)

[\[CP\\_SWS\\_Dds\\_-](#page-37-2)

[\[CP\\_SWS\\_Dds\\_-](#page-37-3)

[\[CP\\_SWS\\_Dds\\_-](#page-25-4)

[\[CP\\_SWS\\_Dds\\_-](#page-39-1)

[00824\]](#page-41-3)

[00825\]](#page-25-1)

[00826\]](#page-40-3)

[00827\]](#page-40-4)

[00828\]](#page-24-1)

[00829\]](#page-41-1)

[00830\]](#page-41-2)

[00831\]](#page-35-3)

[00832\]](#page-42-2)

[00833\]](#page-42-3)

[00835\]](#page-38-1)

[00841\]](#page-36-3)

[00843\]](#page-37-1)

[00851\]](#page-23-4)

[00852\]](#page-35-1)

[00854\]](#page-35-2)

[00855\]](#page-36-2)

[00862\]](#page-37-2)

[00863\]](#page-37-3)

[00864\]](#page-25-4)

[00882\]](#page-39-1)

Classic Platform

4

**Table B.3: Changed Specification Items in R23-11**

**Table B.4: Deleted Specification Items in R23-11**

**Table B.5: Added Constraints in R23-11**

137 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

DDS USER\_DATA semantics

00727] DDS standard serialization/deserialization rules

**Number Heading**

**Number Heading**

<span id="page-136-0"></span>**B.2.3 Deleted Specification Items in R23-11**

00884] Dds\_TriggerTransmit limitation

Unicast transmission

Multicast transmission

Unicast reception

Multicast reception

Dds\_TriggerTransmit limitation

<span id="page-136-1"></span>**B.2.4 Added Constraints in R23-11**

**Number Heading**

[\[CP\\_SWS\\_-](#page-25-5) [Dds\\_-](#page-25-5) [CONSTR\\_-](#page-25-5) [00865\]](#page-25-5)

[\[CP\\_SWS\\_-](#page-25-6) [Dds\\_-](#page-25-6) [CONSTR\\_-](#page-25-6) [00866\]](#page-25-6)

[\[CP\\_SWS\\_-](#page-26-3) [Dds\\_-](#page-26-3) [CONSTR\\_-](#page-26-3) [00867\]](#page-26-3)

[\[CP\\_SWS\\_-](#page-26-4) [Dds\\_-](#page-26-4) [CONSTR\\_-](#page-26-4) [00868\]](#page-26-4)

[\[CP\\_SWS\\_-](#page-39-3) [Dds\\_-](#page-39-3) [CONSTR\\_-](#page-39-3) [00884\]](#page-39-3)

[\[CP\\_SWS\\_Dds\\_-](#page-101-1)

[CP\_SWS\_Dds\_-

[CP\_SWS\_Dds\_-

[01001\]](#page-101-1)

Classic Platform

<span id="page-137-0"></span>**B.2.5 Changed Constraints in R23-11**

Topic name uniqueness

No data serialization

CSM key configuration

CSM job configuration

<span id="page-137-1"></span>**B.2.6 Deleted Constraints in R23-11**

**AUTOSAR Release R24-11**

<span id="page-137-3"></span>**B.3.1 Added Specification Items in R24-11**

DDS serialization of UNION data type

**Table B.6: Changed Constraints in R23-11**

<span id="page-137-2"></span>**B.3 Traceable item history of this document according to**

138 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Number Heading**

[\[CP\\_SWS\\_-](#page-20-4) [Dds\\_-](#page-20-4) [CONSTR\\_-](#page-20-4) [00712\]](#page-20-4)

[\[CP\\_SWS\\_-](#page-20-5) [Dds\\_-](#page-20-5) [CONSTR\\_-](#page-20-5) [00725\]](#page-20-5)

[\[CP\\_SWS\\_-](#page-22-3) [Dds\\_-](#page-22-3) [CONSTR\\_-](#page-22-3) [00732\]](#page-22-3)

[\[CP\\_SWS\\_-](#page-28-4) [Dds\\_-](#page-28-4) [CONSTR\\_-](#page-28-4) [00743\]](#page-28-4)

[\[CP\\_SWS\\_-](#page-27-5) [Dds\\_-](#page-27-5) [CONSTR\\_-](#page-27-5) [00754\]](#page-27-5)

none

none

Classic Platform

<span id="page-138-0"></span>**B.3.2 Changed Specification Items in R24-11**

DDS-RTPS compliance

DDS Data serialization

DDS Data deserialization

DDS-security

MAC usage

CSM library usage

MAC check failure

MAC calculation failure

Repetition or Insertion of Information

Delay of Information - sending checks

Delay of Information - receiving checks

Definiton of development errors in module Dds

5

139 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Corruption of Information

CRC check failure

Loss or Incorrect sequence of Information

DDS serialization of primitive types

DDS serialization of ARRAY data type

DDS serialization of enumeration data types

DDS serialization of STRUCTURE data type

Encoding Format and Endianness of Strings in DDS

**Number Heading**

[\[CP\\_SWS\\_Dds\\_-](#page-21-1)

[\[CP\\_SWS\\_Dds\\_-](#page-21-2)

[\[CP\\_SWS\\_Dds\\_-](#page-22-0)

[\[CP\\_SWS\\_Dds\\_-](#page-22-1)

[\[CP\\_SWS\\_Dds\\_-](#page-22-2)

[\[CP\\_SWS\\_Dds\\_-](#page-21-0)

[\[CP\\_SWS\\_Dds\\_-](#page-23-3)

[\[CP\\_SWS\\_Dds\\_-](#page-23-2)

[\[CP\\_SWS\\_Dds\\_-](#page-27-2)

[\[CP\\_SWS\\_Dds\\_-](#page-27-3)

[\[CP\\_SWS\\_Dds\\_-](#page-27-4)

[\[CP\\_SWS\\_Dds\\_-](#page-28-1)

[\[CP\\_SWS\\_Dds\\_-](#page-28-2)

[\[CP\\_SWS\\_Dds\\_-](#page-28-3)

[\[CP\\_SWS\\_Dds\\_-](#page-29-2)

[\[CP\\_SWS\\_Dds\\_-](#page-29-0)

[\[CP\\_SWS\\_Dds\\_-](#page-29-1)

[\[CP\\_SWS\\_Dds\\_-](#page-29-3)

[\[CP\\_SWS\\_Dds\\_-](#page-29-4)

[\[CP\\_SWS\\_Dds\\_-](#page-30-4)

[00726\]](#page-21-1)

[00728\]](#page-21-2)

[00729\]](#page-22-0)

[00730\]](#page-22-1)

[00731\]](#page-22-2)

[00734\]](#page-21-0)

[00735\]](#page-23-3)

[00736\]](#page-23-2)

[00750\]](#page-27-2)

[00752\]](#page-27-3)

[00753\]](#page-27-4)

[00756\]](#page-28-1)

[00758\]](#page-28-2)

[00761\]](#page-28-3)

[00762\]](#page-29-2)

[00763\]](#page-29-0)

[00764\]](#page-29-1)

[00766\]](#page-29-3)

[00769\]](#page-29-4)

[00772\]](#page-30-4)

Classic Platform

4

Definiton of runtime errors in module Dds

Definition of datatype Dds\_ConfigType

Definition of API function Dds\_Init

Dds\_Init behaviour

Dds\_Init - Entity state

Dds\_Init - Queue state

Definition of imported datatypes of module Dds

Definition of API function Dds\_GetVersionInfo

Definition of scheduled function Dds\_MainFunction\_Rx

Definition of scheduled function Dds\_MainFunction\_Tx

Dds\_GetVersion - Null VersionInfoPtr

Rx queues set processing order

Tx queues set processing order

Dds\_MainFunction\_Rx - Error conditions

Dds\_MainFunction\_Rx - OK conditions

Dds\_MainFunction\_Tx - Error conditions

Dds\_MainFunction\_Tx - OK conditions

Definition of API function Dds\_Transmit

Rx queue processing rules

Definition of mandatory interfaces required by module Dds

Definition of optional interfaces requested by module Dds

Definition of callback function Dds\_TriggerTransmit 5

140 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Number Heading**

[\[CP\\_SWS\\_Dds\\_-](#page-30-3)

[\[CP\\_SWS\\_Dds\\_-](#page-32-4)

[\[CP\\_SWS\\_Dds\\_-](#page-32-5)

[\[CP\\_SWS\\_Dds\\_-](#page-33-2)

[\[CP\\_SWS\\_Dds\\_-](#page-33-3)

[\[CP\\_SWS\\_Dds\\_-](#page-33-4)

[\[CP\\_SWS\\_Dds\\_-](#page-34-3)

[\[CP\\_SWS\\_Dds\\_-](#page-34-1)

[\[CP\\_SWS\\_Dds\\_-](#page-34-2)

[\[CP\\_SWS\\_Dds\\_-](#page-40-5)

[\[CP\\_SWS\\_Dds\\_-](#page-41-3)

[\[CP\\_SWS\\_Dds\\_-](#page-25-1)

[\[CP\\_SWS\\_Dds\\_-](#page-40-3)

[\[CP\\_SWS\\_Dds\\_-](#page-40-4)

[\[CP\\_SWS\\_Dds\\_-](#page-24-1)

[\[CP\\_SWS\\_Dds\\_-](#page-41-1)

[\[CP\\_SWS\\_Dds\\_-](#page-41-2)

[\[CP\\_SWS\\_Dds\\_-](#page-35-3)

[\[CP\\_SWS\\_Dds\\_-](#page-42-2)

[\[CP\\_SWS\\_Dds\\_-](#page-42-3)

[\[CP\\_SWS\\_Dds\\_-](#page-25-2)

[\[CP\\_SWS\\_Dds\\_-](#page-38-1)

[00773\]](#page-30-3)

[00801\]](#page-32-4)

[00802\]](#page-32-5)

[00810\]](#page-33-2)

[00811\]](#page-33-3)

[00812\]](#page-33-4)

[00813\]](#page-34-3)

[00820\]](#page-34-1)

[00821\]](#page-34-2)

[00823\]](#page-40-5)

[00824\]](#page-41-3)

[00825\]](#page-25-1)

[00826\]](#page-40-3)

[00827\]](#page-40-4)

[00828\]](#page-24-1)

[00829\]](#page-41-1)

[00830\]](#page-41-2)

[00831\]](#page-35-3)

[00832\]](#page-42-2)

[00833\]](#page-42-3)

[00834\]](#page-25-2)

[00835\]](#page-38-1)

Classic Platform

4

Definition of callback function Dds\_RxIndication

Dds\_Transmit - DDS\_E\_U\_PDUID\_REJECTED

Dds\_RxIndication - DDS\_E\_L\_PDUID\_IGNORED

Definition of callback function Dds\_TxConfirmation

Rx queue processing algorithm

Tx queue processing algorithm

Tx queue processing rules

Internal transmission queues

Dds\_Transmit - E\_OK

RTPS Timestamp

Dds\_Transmit - Error conditions

Dds\_RxIndication - Error conditions

Dds\_RxIndication - OK condition

Dds\_TxConfirmation behaviour

Dds\_TriggerTransmit behaviour

DDS USER\_DATA semantics

[\[ECUC\\_Dds\\_00002\]](#page-48-4) Definition of EcucParamConfContainerDef DdsGeneral

[\[ECUC\\_Dds\\_00001\]](#page-47-5) Definition of EcucModuleDef Dds

Dds\_TxConfirmation - Error conditions

Dds\_TriggerTransmit - Error conditions

Dds\_TriggerTransmit - Error conditions

5

141 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Internal reception queues

Processing timestamp

**Number Heading**

[\[CP\\_SWS\\_Dds\\_-](#page-25-3)

[\[CP\\_SWS\\_Dds\\_-](#page-24-2)

[\[CP\\_SWS\\_Dds\\_-](#page-24-3)

[\[CP\\_SWS\\_Dds\\_-](#page-36-3)

[\[CP\\_SWS\\_Dds\\_-](#page-37-1)

[\[CP\\_SWS\\_Dds\\_-](#page-23-4)

[\[CP\\_SWS\\_Dds\\_-](#page-35-1)

[\[CP\\_SWS\\_Dds\\_-](#page-35-2)

[\[CP\\_SWS\\_Dds\\_-](#page-36-2)

[\[CP\\_SWS\\_Dds\\_-](#page-27-1)

[\[CP\\_SWS\\_Dds\\_-](#page-36-4)

[\[CP\\_SWS\\_Dds\\_-](#page-37-2)

[\[CP\\_SWS\\_Dds\\_-](#page-37-3)

[\[CP\\_SWS\\_Dds\\_-](#page-25-4)

[\[CP\\_SWS\\_Dds\\_-](#page-38-2)

[\[CP\\_SWS\\_Dds\\_-](#page-38-3)

[\[CP\\_SWS\\_Dds\\_-](#page-26-2)

[\[CP\\_SWS\\_Dds\\_-](#page-39-0)

[\[CP\\_SWS\\_Dds\\_-](#page-39-1)

[\[CP\\_SWS\\_Dds\\_-](#page-39-2)

[\[CP\\_SWS\\_Dds\\_-](#page-101-1)

[00836\]](#page-25-3)

[00837\]](#page-24-2)

[00838\]](#page-24-3)

[00841\]](#page-36-3)

[00843\]](#page-37-1)

[00851\]](#page-23-4)

[00852\]](#page-35-1)

[00854\]](#page-35-2)

[00855\]](#page-36-2)

[00859\]](#page-27-1)

[00861\]](#page-36-4)

[00862\]](#page-37-2)

[00863\]](#page-37-3)

[00864\]](#page-25-4)

[00871\]](#page-38-2)

[00872\]](#page-38-3)

[00873\]](#page-26-2)

[00881\]](#page-39-0)

[00882\]](#page-39-1)

[00883\]](#page-39-2)

[01001\]](#page-101-1)

Classic Platform

4

[\[ECUC\\_Dds\\_00015\]](#page-79-5) Definition of EcucParamConfContainerDef DdsDomainParticipantCryptoInfo

[\[ECUC\\_Dds\\_00020\]](#page-79-2) Definition of EcucReferenceDef DdsDomainParticipantCsmAuthenticateJob

[\[ECUC\\_Dds\\_00021\]](#page-79-4) Definition of EcucReferenceDef DdsDomainParticipantCsmVerifyJob

[\[ECUC\\_Dds\\_00022\]](#page-83-1) Definition of EcucParamConfContainerDef DdsPublisherQoS [\[ECUC\\_Dds\\_00023\]](#page-84-1) Definition of EcucParamConfContainerDef DdsDataWriter [\[ECUC\\_Dds\\_00024\]](#page-103-5) Definition of EcucParamConfContainerDef DdsGroupData [\[ECUC\\_Dds\\_00025\]](#page-108-5) Definition of EcucParamConfContainerDef DdsPresentation [\[ECUC\\_Dds\\_00026\]](#page-116-5) Definition of EcucParamConfContainerDef DdsPartition [\[ECUC\\_Dds\\_00027\]](#page-125-5) Definition of EcucParamConfContainerDef DdsEntityFactory [\[ECUC\\_Dds\\_00028\]](#page-86-3) Definition of EcucParamConfContainerDef DdsDataWriterQoS

[\[ECUC\\_Dds\\_00029\]](#page-86-1) Definition of EcucReferenceDef DdsDataWriterTopicRef [\[ECUC\\_Dds\\_00034\]](#page-104-4) Definition of EcucParamConfContainerDef DdsDurability [\[ECUC\\_Dds\\_00035\]](#page-105-3) Definition of EcucEnumerationParamDef DdsDurabilityKind [\[ECUC\\_Dds\\_00036\]](#page-105-5) Definition of EcucParamConfContainerDef DdsDurabilityService [\[ECUC\\_Dds\\_00037\]](#page-106-1) Definition of EcucFloatParamDef DdsDurabilityServiceCleanupDelay [\[ECUC\\_Dds\\_00038\]](#page-107-1) Definition of EcucEnumerationParamDef DdsDurabilityServiceHistoryKind

[\[ECUC\\_Dds\\_00039\]](#page-110-4) Definition of EcucParamConfContainerDef DdsDeadline [\[ECUC\\_Dds\\_00040\]](#page-111-3) Definition of EcucFloatParamDef DdsDeadlinePeriod

[\[ECUC\\_Dds\\_00041\]](#page-111-4) Definition of EcucParamConfContainerDef DdsLatencyBudget [\[ECUC\\_Dds\\_00042\]](#page-112-3) Definition of EcucFloatParamDef DdsLatencyBudgetDuration [\[ECUC\\_Dds\\_00043\]](#page-112-4) Definition of EcucParamConfContainerDef DdsOwnership [\[ECUC\\_Dds\\_00044\]](#page-113-3) Definition of EcucEnumerationParamDef DdsOwnershipKind

[\[ECUC\\_Dds\\_00045\]](#page-113-5) Definition of EcucParamConfContainerDef DdsOwnershipStrength [\[ECUC\\_Dds\\_00046\]](#page-114-3) Definition of EcucIntegerParamDef DdsOwnershipStrengthValue

5

142 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[\[ECUC\\_Dds\\_00047\]](#page-114-4) Definition of EcucParamConfContainerDef DdsLiveliness [\[ECUC\\_Dds\\_00048\]](#page-115-4) Definition of EcucEnumerationParamDef DdsLivenessKind [\[ECUC\\_Dds\\_00049\]](#page-115-2) Definition of EcucFloatParamDef DdsLivelinessLeaseDuration [\[ECUC\\_Dds\\_00050\]](#page-117-4) Definition of EcucParamConfContainerDef DdsReliability [\[ECUC\\_Dds\\_00051\]](#page-118-1) Definition of EcucEnumerationParamDef DdsReliabilityKind

[\[ECUC\\_Dds\\_00003\]](#page-48-3) Definition of EcucBooleanParamDef DdsDevErrorDetect [\[ECUC\\_Dds\\_00004\]](#page-49-1) Definition of EcucFloatParamDef DdsMainRxFunctionPeriod

[\[ECUC\\_Dds\\_00005\]](#page-51-2) Definition of EcucParamConfContainerDef DdsConfig

[\[ECUC\\_Dds\\_00012\]](#page-68-1) Definition of EcucParamConfContainerDef DdsDomainParticipant [\[ECUC\\_Dds\\_00013\]](#page-77-4) Definition of EcucParamConfContainerDef DdsDomainParticipantQoS

[\[ECUC\\_Dds\\_00014\]](#page-69-3) Definition of EcucIntegerParamDef DdsDomainParticipantId

[\[ECUC\\_Dds\\_00016\]](#page-82-1) Definition of EcucParamConfContainerDef DdsPublisher [\[ECUC\\_Dds\\_00017\]](#page-88-1) Definition of EcucParamConfContainerDef DdsSubscriber [\[ECUC\\_Dds\\_00018\]](#page-93-0) Definition of EcucParamConfContainerDef DdsTopic [\[ECUC\\_Dds\\_00019\]](#page-102-4) Definition of EcucParamConfContainerDef DdsUserData

**Number Heading**

Classic Platform

4

[\[ECUC\\_Dds\\_00052\]](#page-118-3) Definition of EcucFloatParamDef DdsReliabilityMaxBlockingTime [\[ECUC\\_Dds\\_00053\]](#page-119-4) Definition of EcucParamConfContainerDef DdsTransportPriority [\[ECUC\\_Dds\\_00054\]](#page-119-3) Definition of EcucIntegerParamDef DdsTransportPriorityValue

[\[ECUC\\_Dds\\_00057\]](#page-121-5) Definition of EcucParamConfContainerDef DdsDestinationOrder [\[ECUC\\_Dds\\_00058\]](#page-121-3) Definition of EcucEnumerationParamDef DdsDestinationOrderKind

[\[ECUC\\_Dds\\_00061\]](#page-123-4) Definition of EcucParamConfContainerDef DdsResourceLimits [\[ECUC\\_Dds\\_00062\]](#page-124-1) Definition of EcucIntegerParamDef DdsResouceLimitsMaxSamples

[\[ECUC\\_Dds\\_00064\]](#page-123-3) Definition of EcucIntegerParamDef DdsResouceLimitsMaxInstances

[\[ECUC\\_Dds\\_00066\]](#page-125-6) Definition of EcucParamConfContainerDef DdsWriterDataLifecycle

[\[ECUC\\_Dds\\_00067\]](#page-126-4) Definition of EcucBooleanParamDef DdsAutodisposeUnregisteredInstances [\[ECUC\\_Dds\\_00069\]](#page-109-2) Definition of EcucEnumerationParamDef DdsPresentationAccessScope [\[ECUC\\_Dds\\_00070\]](#page-109-4) Definition of EcucBooleanParamDef DdsPresentationCoherentAccess [\[ECUC\\_Dds\\_00071\]](#page-110-3) Definition of EcucBooleanParamDef DdsPresentationOrderedAccess

Definition of EcucIntegerParamDef DdsResouceLimitsMaxSamplesPer

Definition of EcucBooleanParamDef DdsEntityFactoryAutoenableCreated

[\[ECUC\\_Dds\\_00063\]](#page-122-5) Definition of EcucIntegerParamDef DdsHistoryOrderDepth

[\[ECUC\\_Dds\\_00072\]](#page-117-3) Definition of EcucStringParamDef DdsPartitionName

[\[ECUC\\_Dds\\_00074\]](#page-89-1) Definition of EcucParamConfContainerDef DdsSubscriberQoS [\[ECUC\\_Dds\\_00075\]](#page-90-1) Definition of EcucParamConfContainerDef DdsDataReader [\[ECUC\\_Dds\\_00076\]](#page-92-1) Definition of EcucReferenceDef DdsDataReaderTopicRef

[\[ECUC\\_Dds\\_00079\]](#page-92-3) Definition of EcucParamConfContainerDef DdsDataReaderQoS [\[ECUC\\_Dds\\_00087\]](#page-115-6) Definition of EcucParamConfContainerDef DdsTimeBasedFilter

[\[ECUC\\_Dds\\_00088\]](#page-116-4) Definition of EcucFloatParamDef DdsTimeBasedFilterMinimumSeparation

[\[ECUC\\_Dds\\_00095\]](#page-126-5) Definition of EcucParamConfContainerDef DdsReaderDataLifecycle [\[ECUC\\_Dds\\_00096\]](#page-127-3) Definition of EcucIntegerParamDef DdsAutopurgeNowriterSamplesDelay [\[ECUC\\_Dds\\_00097\]](#page-127-1) Definition of EcucIntegerParamDef DdsAutopurgeDisposedSamplesDelay

[\[ECUC\\_Dds\\_00104\]](#page-95-1) Definition of EcucForeignReferenceDef DdsTopicImplementationType

[\[ECUC\\_Dds\\_00119\]](#page-106-3) Definition of EcucIntegerParamDef DdsDurabilityServiceHistoryDepth [\[ECUC\\_Dds\\_00120\]](#page-108-2) Definition of EcucIntegerParamDef DdsDurabilityServiceMaxSamples [\[ECUC\\_Dds\\_00121\]](#page-107-3) Definition of EcucIntegerParamDef DdsDurabilityServiceMaxInstances 5

143 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[\[ECUC\\_Dds\\_00102\]](#page-95-3) Definition of EcucParamConfContainerDef DdsTopicQoS

[\[ECUC\\_Dds\\_00106\]](#page-102-5) Definition of EcucParamConfContainerDef DdsTopicData

[\[ECUC\\_Dds\\_00103\]](#page-94-2) Definition of EcucStringParamDef DdsTopicName

Instance

Entities

[\[ECUC\\_Dds\\_00055\]](#page-120-4) Definition of EcucParamConfContainerDef DdsLifespan [\[ECUC\\_Dds\\_00056\]](#page-120-3) Definition of EcucFloatParamDef DdsLifespanDuration

[\[ECUC\\_Dds\\_00059\]](#page-122-7) Definition of EcucParamConfContainerDef DdsHistory [\[ECUC\\_Dds\\_00060\]](#page-122-3) Definition of EcucEnumerationParamDef DdsHistoryKind

**Number Heading**

[\[ECUC\\_Dds\\_00065\]](#page-124-3)

[\[ECUC\\_Dds\\_00073\]](#page-125-4)

Classic Platform

4

Definition of EcucIntegerParamDef DdsDurabilityServiceMaxSamplesPer

Definition of EcucParamConfContainerDef DdsDomainParticipantUnicast

Definition of EcucParamConfContainerDef DdsDomainParticipantMulticast

**Number Heading**

Instance

[\[ECUC\\_Dds\\_00124\]](#page-102-3) Definition of EcucStringParamDef DdsUserDataValue [\[ECUC\\_Dds\\_00125\]](#page-104-3) Definition of EcucStringParamDef DdsGroupDataValue [\[ECUC\\_Dds\\_00126\]](#page-103-4) Definition of EcucStringParamDef DdsTopicDataValue

[\[ECUC\\_Dds\\_00127\]](#page-49-3) Definition of EcucFloatParamDef DdsMainTxFunctionPeriod [\[ECUC\\_Dds\\_00128\]](#page-50-1) Definition of EcucReferenceDef DdsSynchronizedTimeBaseRef

[\[ECUC\\_Dds\\_00132\]](#page-54-3) Definition of EcucParamConfContainerDef DdsAppDataTxPdu

[\[ECUC\\_Dds\\_00135\]](#page-56-3) Definition of EcucParamConfContainerDef DdsAppDataRxPdu

[\[ECUC\\_Dds\\_00139\]](#page-85-1) Definition of EcucReferenceDef DdsDataWriterAppDataTxPduRef [\[ECUC\\_Dds\\_00140\]](#page-85-3) Definition of EcucReferenceDef DdsDataWriterRemoteDataReaders [\[ECUC\\_Dds\\_00141\]](#page-91-1) Definition of EcucReferenceDef DdsDataReaderAppDataRxPduRef [\[ECUC\\_Dds\\_00142\]](#page-91-3) Definition of EcucReferenceDef DdsDataReaderRemoteDataWriters

[\[ECUC\\_Dds\\_00145\]](#page-72-5) Definition of EcucParamConfContainerDef DdsRtpsDataTxPdu

[\[ECUC\\_Dds\\_00148\]](#page-71-3) Definition of EcucParamConfContainerDef DdsRtpsDataRxPdu

[\[ECUC\\_Dds\\_00151\]](#page-75-3) Definition of EcucParamConfContainerDef DdsRtpsMulticastDataTxPdu

[\[ECUC\\_Dds\\_00154\]](#page-76-3) Definition of EcucParamConfContainerDef DdsRtpsMulticastDataRxPdu

5

144 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[\[ECUC\\_Dds\\_00152\]](#page-75-2) Definition of EcucIntegerParamDef DdsRtpsMulticastDataTxPduId [\[ECUC\\_Dds\\_00153\]](#page-76-2) Definition of EcucReferenceDef DdsRtpsMulticastDataTxPduRef

[\[ECUC\\_Dds\\_00155\]](#page-77-1) Definition of EcucIntegerParamDef DdsRtpsMulticastDataRxPduId [\[ECUC\\_Dds\\_00156\]](#page-77-3) Definition of EcucReferenceDef DdsRtpsMulticastDataRxPduRef

[\[ECUC\\_Dds\\_00157\]](#page-80-3) Definition of EcucParamConfContainerDef DdsDataSender [\[ECUC\\_Dds\\_00158\]](#page-80-2) Definition of EcucReferenceDef DdsSenderDataWriterRef [\[ECUC\\_Dds\\_00159\]](#page-81-3) Definition of EcucParamConfContainerDef DdsDataReceiver [\[ECUC\\_Dds\\_00160\]](#page-81-2) Definition of EcucReferenceDef DdsReceiverDataReaderRef

[\[ECUC\\_Dds\\_00146\]](#page-72-4) Definition of EcucIntegerParamDef DdsRtpsDataTxPduId [\[ECUC\\_Dds\\_00147\]](#page-73-1) Definition of EcucReferenceDef DdsRtpsDataTxPduRef

[\[ECUC\\_Dds\\_00149\]](#page-71-2) Definition of EcucIntegerParamDef DdsRtpsDataRxPduId [\[ECUC\\_Dds\\_00150\]](#page-72-2) Definition of EcucReferenceDef DdsRtpsDataRxPduRef

[\[ECUC\\_Dds\\_00133\]](#page-54-2) Definition of EcucIntegerParamDef DdsAppDataTxPduId [\[ECUC\\_Dds\\_00134\]](#page-55-2) Definition of EcucReferenceDef DdsAppDataTxPduRef

[\[ECUC\\_Dds\\_00136\]](#page-56-2) Definition of EcucIntegerParamDef DdsAppDataRxPduId [\[ECUC\\_Dds\\_00137\]](#page-57-3) Definition of EcucReferenceDef DdsAppDataRxPduRef

[\[ECUC\\_Dds\\_00138\]](#page-69-1) Definition of EcucIntegerParamDef DdsDomainId

RtpsPduCollection

RtpsPduCollection

[\[ECUC\\_Dds\\_00131\]](#page-53-1) Definition of EcucParamConfContainerDef DdsAppDataTxPduCollection

[\[ECUC\\_Dds\\_00122\]](#page-108-4)

[\[ECUC\\_Dds\\_00143\]](#page-70-1)

[\[ECUC\\_Dds\\_00144\]](#page-74-1)

Classic Platform

4

[\[ECUC\\_Dds\\_00161\]](#page-98-2) Definition of EcucParamConfContainerDef DdsRemoteDomainParticipant [\[ECUC\\_Dds\\_00162\]](#page-99-2) Definition of EcucIntegerParamDef DdsRtpsRemoteDomainParticipantId

[\[ECUC\\_Dds\\_00163\]](#page-99-3) Definition of EcucParamConfContainerDef DdsRemoteDataWriter [\[ECUC\\_Dds\\_00164\]](#page-100-2) Definition of EcucChoiceReferenceDef DdsRemoteDataWriterPdu [\[ECUC\\_Dds\\_00165\]](#page-100-3) Definition of EcucParamConfContainerDef DdsRemoteDataReader [\[ECUC\\_Dds\\_00166\]](#page-101-4) Definition of EcucChoiceReferenceDef DdsRemoteDataReaderPdu

[\[ECUC\\_Dds\\_00167\]](#page-59-1) Definition of EcucParamConfContainerDef DdsRxQueue [\[ECUC\\_Dds\\_00168\]](#page-61-1) Definition of EcucIntegerParamDef DdsRxQueueSize [\[ECUC\\_Dds\\_00169\]](#page-60-3) Definition of EcucFloatParamDef DdsRxQueuePeriod

[\[ECUC\\_Dds\\_00173\]](#page-63-1) Definition of EcucParamConfContainerDef DdsTxQueue [\[ECUC\\_Dds\\_00174\]](#page-64-4) Definition of EcucIntegerParamDef DdsTxQueueSize [\[ECUC\\_Dds\\_00175\]](#page-64-2) Definition of EcucFloatParamDef DdsTxQueuePeriod [\[ECUC\\_Dds\\_00176\]](#page-65-3) Definition of EcucReferenceDef DdsTxQueuePduRef

Collection

<span id="page-144-0"></span>**B.3.3 Deleted Specification Items in R24-11**

<span id="page-144-1"></span>**B.3.4 Added Constraints in R24-11**

[\[ECUC\\_Dds\\_00170\]](#page-60-1) Definition of EcucEnumerationParamDef DdsQueueAlgorithm [\[ECUC\\_Dds\\_00171\]](#page-61-5) Definition of EcucReferenceDef DdsRxQueueUnicastPduRef [\[ECUC\\_Dds\\_00172\]](#page-61-3) Definition of EcucReferenceDef DdsRxQueueMulticastPduRef

[\[ECUC\\_Dds\\_00178\]](#page-55-3) Definition of EcucParamConfContainerDef DdsAppDataRxPduCollection [\[ECUC\\_Dds\\_00179\]](#page-65-4) Definition of EcucParamConfContainerDef DdsDomainParticipantCollection

**Table B.7: Changed Specification Items in R24-11**

145 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Definition of EcucParamConfContainerDef DdsRemoteDomainParticipant

[\[ECUC\\_Dds\\_00180\]](#page-57-4) Definition of EcucParamConfContainerDef DdsRxQueueCollection [\[ECUC\\_Dds\\_00181\]](#page-62-1) Definition of EcucParamConfContainerDef DdsTxQueueCollection

**Number Heading**

[\[ECUC\\_Dds\\_00182\]](#page-97-0)

none

none

Classic Platform

<span id="page-145-0"></span>**B.3.5 Changed Constraints in R24-11**

Topic name uniqueness

No data serialization

CSM key configuration

CSM job configuration

Unicast transmission

Multicast transmission

Unicast reception

Multicast reception

5

146 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

DDS serialization of UNION data type

DDS serialization of POINTER data type

**Number Heading**

[\[CP\\_SWS\\_-](#page-20-4) [Dds\\_-](#page-20-4) [CONSTR\\_-](#page-20-4) [00712\]](#page-20-4)

[\[CP\\_SWS\\_-](#page-20-5) [Dds\\_-](#page-20-5) [CONSTR\\_-](#page-20-5) [00725\]](#page-20-5)

[\[CP\\_SWS\\_-](#page-22-3) [Dds\\_-](#page-22-3) [CONSTR\\_-](#page-22-3) [00732\]](#page-22-3)

[\[CP\\_SWS\\_-](#page-22-4) [Dds\\_-](#page-22-4) [CONSTR\\_-](#page-22-4) [00733\]](#page-22-4)

[\[CP\\_SWS\\_-](#page-28-4) [Dds\\_-](#page-28-4) [CONSTR\\_-](#page-28-4) [00743\]](#page-28-4)

[\[CP\\_SWS\\_-](#page-27-5) [Dds\\_-](#page-27-5) [CONSTR\\_-](#page-27-5) [00754\]](#page-27-5)

[\[CP\\_SWS\\_-](#page-25-5) [Dds\\_-](#page-25-5) [CONSTR\\_-](#page-25-5) [00865\]](#page-25-5)

[\[CP\\_SWS\\_-](#page-25-6) [Dds\\_-](#page-25-6) [CONSTR\\_-](#page-25-6) [00866\]](#page-25-6)

[\[CP\\_SWS\\_-](#page-26-3) [Dds\\_-](#page-26-3) [CONSTR\\_-](#page-26-3) [00867\]](#page-26-3)

[\[CP\\_SWS\\_-](#page-26-4) [Dds\\_-](#page-26-4) [CONSTR\\_-](#page-26-4) [00868\]](#page-26-4)

Classic Platform

4

**Table B.8: Changed Constraints in R24-11**

147 of 147 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Dds\_TriggerTransmit limitation

**Number Heading**

<span id="page-146-0"></span>**B.3.6 Deleted Constraints in R24-11**

[\[CP\\_SWS\\_-](#page-39-3) [Dds\\_-](#page-39-3) [CONSTR\\_-](#page-39-3) [00884\]](#page-39-3)

none

Classic Platform