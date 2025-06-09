Service for Classic Platform

• EcuC model refactoring

queue management

• Initial release

• API renaming and clarification

• Improved description of safety requirements and management

• Added details on Tx and Rx path and

**Document Title** Specification of Data Distribution

**Document Change History**

1 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1069

Classic Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Classic Platform

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-13-0) 14

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-17-0) 18

3 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[7.1 Overview](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.1 QoS Management](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.1.1 TRANSPORT\\_PRIORITY QoS mapping](#page-18-1) . . . . . . . 19 [7.1.2 Security Mechanisms](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.3 Safety Mechanisms](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2 General Requirements](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [\[CP\\_SWS\\_Dds\\_CONSTR\\_00712\] Topic name uniqueness](#page-22-1) . . . . . . . 23 [7.2.1 Communication requirements](#page-22-2) . . . . . . . . . . . . . . . . . . 23 [7.2.1.1 Serialization requirements](#page-22-3) . . . . . . . . . . . . . . . 23 [7.2.1.2 Deserialization requirements](#page-24-0) . . . . . . . . . . . . . 25 [7.2.1.3 Transmission Queue management](#page-24-1) . . . . . . . . . . 25 [7.2.1.4 Transmission requirements](#page-25-0) . . . . . . . . . . . . . . 26 [7.2.1.5 Reception Queue management](#page-26-0) . . . . . . . . . . . . 27 [7.2.1.6 Reception requirements](#page-26-1) . . . . . . . . . . . . . . . . 27 [7.2.1.7 Timing requirements](#page-27-0) . . . . . . . . . . . . . . . . . . 28

[5.1 RTE \(BSW Scheduler\)](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 PDU Router](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.3 StbM](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.4 Default Error Tracer](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.5 Crypto Service Manager](#page-13-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.6 Cyclic Redundancy Check](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . 15

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Constraints and assumptions](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.1 Assumptions](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.2 Limitations](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.3 Constraints](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13

[1.1 DDS protocol overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[2.1 Acronyms](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Abbreviations](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.3 Glossary](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

Classic Platform

[7.2.2 Security requirements](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . 28 [\[CP\\_SWS\\_Dds\\_00750\] DDS-security](#page-27-2) . . . . . . . . . . . . . . . . 28 [\[CP\\_SWS\\_Dds\\_00752\] MAC usage](#page-27-3) . . . . . . . . . . . . . . . . . 28 [\[CP\\_SWS\\_Dds\\_00753\] CSM library usage](#page-27-4) . . . . . . . . . . . . . 28 [\[CP\\_SWS\\_Dds\\_CONSTR\\_00754\] CSM job configuration](#page-27-5) . . . . . 28 [\[CP\\_SWS\\_Dds\\_CONSTR\\_00743\] CSM key configuration](#page-28-0) . . . . . 29 [\[CP\\_SWS\\_Dds\\_00756\] MAC calculation failure](#page-28-1) . . . . . . . . . . . 29 [\[CP\\_SWS\\_Dds\\_00758\] MAC check failure](#page-28-2) . . . . . . . . . . . . . . 29 [7.2.3 Safety requirements](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . 29 [\[CP\\_SWS\\_Dds\\_00761\] Repetition or Insertion of Information](#page-28-4) . . . 29 [\[CP\\_SWS\\_Dds\\_00762\] Loss or Incorrect sequence of Information](#page-28-5) 29 [\[CP\\_SWS\\_Dds\\_00763\] Delay of Information - sending checks](#page-29-0) . . 30 [\[CP\\_SWS\\_Dds\\_00764\] Delay of Information - receiving checks](#page-29-1) . . 30 [\[CP\\_SWS\\_Dds\\_00766\] Corruption of Information](#page-29-2) . . . . . . . . . . 30 [\[CP\\_SWS\\_Dds\\_00769\] CRC check failure](#page-29-3) . . . . . . . . . . . . . . 30

[7.3 Error Classification](#page-29-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.3.1 Development Errors](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31 [\[CP\\_SWS\\_Dds\\_00772\] Definiton of development errors in module](#page-30-1)

[8 API specification](#page-31-0) 32

[8.1 Imported types](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [\[CP\\_SWS\\_Dds\\_00801\] Definition of imported datatypes of module Dds](#page-31-2) 32 [8.2 Type definitions](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2.1 Dds\\_ConfigType](#page-31-4) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [\[CP\\_SWS\\_Dds\\_00802\] Definition of datatype Dds\\_ConfigType](#page-31-5) . . 32

[8.3 Function definitions](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.1 Dds\\_Init](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [\[CP\\_SWS\\_Dds\\_00810\] Definition of API function Dds\\_Init](#page-32-2) . . . . . 33 [\[CP\\_SWS\\_Dds\\_00811\] Dds\\_Init behaviour](#page-32-3) . . . . . . . . . . . . . 33 [\[CP\\_SWS\\_Dds\\_00812\] Dds\\_Init - Entity state](#page-32-4) . . . . . . . . . . . . 33 [\[CP\\_SWS\\_Dds\\_00813\] Dds\\_Init - Queue state](#page-32-5) . . . . . . . . . . . 33 [8.3.2 Dds\\_GetVersionInfo](#page-32-6) . . . . . . . . . . . . . . . . . . . . . . . 33 [\[CP\\_SWS\\_Dds\\_00820\] Definition of API function Dds\\_GetVersion](#page-32-7)

[7.3.2 Runtime Errors](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [\[CP\\_SWS\\_Dds\\_00773\] Definiton of runtime errors in module Dds](#page-30-3) 31 [7.3.3 Production Errors](#page-30-4) . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.3.4 Extended Production Errors](#page-30-5) . . . . . . . . . . . . . . . . . . . 31

[Dds](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[Info](#page-32-7) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[DDS\\_E\\_U\\_PDUID\\_REJECTED](#page-34-0) . . . . . . . . . . . . 35

[\[CP\\_SWS\\_Dds\\_00821\] Dds\\_GetVersion - Null VersionInfoPtr](#page-33-0) . . . 34 [8.3.3 Dds\\_Transmit](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [\[CP\\_SWS\\_Dds\\_00831\] Definition of API function Dds\\_Transmit](#page-33-2) . . 34 [\[CP\\_SWS\\_Dds\\_00852\] Dds\\_Transmit - Error conditions](#page-33-3) . . . . . . 34

[\[CP\\_SWS\\_Dds\\_00855\] Dds\\_Transmit - E\\_OK](#page-34-1) . . . . . . . . . . . 35

[\[CP\\_SWS\\_Dds\\_00854\] Dds\\_Transmit -](#page-34-0)

4 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Classic Platform

[cation](#page-34-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[DDS\\_E\\_L\\_PDUID\\_IGNORED](#page-35-1) . . . . . . . . . . . . . 36

[firmation](#page-35-4) . . . . . . . . . . . . . . . . . . . . . . . . . 36

[Transmit](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . 37

[Function\\_Rx](#page-37-5) . . . . . . . . . . . . . . . . . . . . . . 38

[Function\\_Tx](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . 39

[ule Dds](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . 40

[Dds](#page-39-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[8.4 Callback notifications](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.4.1 Dds\\_RxIndication](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . . . 35 [\[CP\\_SWS\\_Dds\\_00841\] Definition of callback function Dds\\_RxIndi-](#page-34-4)

[\[CP\\_SWS\\_Dds\\_00861\] Dds\\_RxIndication - Error conditions](#page-35-0) . . . . 36

[\[CP\\_SWS\\_Dds\\_00863\] Dds\\_RxIndication - OK condition](#page-35-2) . . . . . 36 [8.4.2 Dds\\_TxConfirmation](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . . 36 [\[CP\\_SWS\\_Dds\\_00843\] Definition of callback function Dds\\_TxCon-](#page-35-4)

[\[CP\\_SWS\\_Dds\\_00871\] Dds\\_TxConfirmation - Error conditions](#page-35-5) . . 36 [\[CP\\_SWS\\_Dds\\_00872\] Dds\\_TxConfirmation behaviour](#page-36-0) . . . . . . 37 [8.4.3 Dds\\_TriggerTransmit](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . 37 [\[CP\\_SWS\\_Dds\\_00835\] Definition of callback function Dds\\_Trigger](#page-36-2)

[\[CP\\_SWS\\_Dds\\_00881\] Dds\\_TriggerTransmit - Error conditions](#page-36-3) . . 37 [\[CP\\_SWS\\_Dds\\_00882\] Dds\\_TriggerTransmit behaviour](#page-37-0) . . . . . . 38 [\[CP\\_SWS\\_Dds\\_00883\] Dds\\_TriggerTransmit - Error conditions](#page-37-1) . . 38 [\[CP\\_SWS\\_Dds\\_CONSTR\\_00884\] Dds\\_TriggerTransmit limitation](#page-37-2) . 38

[\[CP\\_SWS\\_Dds\\_00826\] Dds\\_MainFunction\\_Rx - Error conditions](#page-37-6) . 38 [\[CP\\_SWS\\_Dds\\_00827\] Dds\\_MainFunction\\_Rx - OK conditions](#page-37-7) . . 38 [8.5.2 Dds\\_MainFunction\\_Tx](#page-38-0) . . . . . . . . . . . . . . . . . . . . . 39 [\[CP\\_SWS\\_Dds\\_00824\] Definition of scheduled function Dds\\_Main](#page-38-1)

[\[CP\\_SWS\\_Dds\\_00829\] Dds\\_MainFunction\\_Tx - Error conditions](#page-38-2) . 39 [\[CP\\_SWS\\_Dds\\_00830\] Dds\\_MainFunction\\_Tx - OK conditions](#page-38-3) . . 39

[8.5 Scheduled functions](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.5.1 Dds\\_MainFunction\\_Rx](#page-37-4) . . . . . . . . . . . . . . . . . . . . . 38 [\[CP\\_SWS\\_Dds\\_00823\] Definition of scheduled function Dds\\_Main](#page-37-5)

[8.6 Expected interfaces](#page-38-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.6.1 Mandatory interfaces](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . 40 [\[CP\\_SWS\\_Dds\\_00832\] Definition of mandatory interfaces in mod-](#page-39-1)

[8.6.2 Optional interfaces](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . 40 [\[CP\\_SWS\\_Dds\\_00833\] Definition of optional interfaces in module](#page-39-3)

[8.6.3 Configurable interfaces](#page-39-4) . . . . . . . . . . . . . . . . . . . . . 40

[9 Sequence diagrams](#page-40-0) 41

5 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[9.1 Transmission](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [9.1.1 Dds message transmission](#page-40-2) . . . . . . . . . . . . . . . . . . . 41 [9.1.2 Dds message transmission confirmation](#page-41-0) . . . . . . . . . . . . 42 [9.2 Reception](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [9.2.1 Dds received indication event](#page-41-2) . . . . . . . . . . . . . . . . . . 42

[\[CP\\_SWS\\_Dds\\_00862\] Dds\\_RxIndication -](#page-35-1)

Classic Platform

[10 Configuration specification](#page-42-0) 43

[10.1 How to read this chapter](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [10.2 Containers and configuration parameters](#page-42-2) . . . . . . . . . . . . . . . . . 43 [10.2.1 Dds](#page-42-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [10.2.2 Dds General](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.2.3 Dds Config](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [10.2.3.1 DdsAppDataPduCollection](#page-46-0) . . . . . . . . . . . . . . 47 [10.2.3.2 DdsQueueCollection](#page-50-0) . . . . . . . . . . . . . . . . . . 51 [10.2.3.3 DdsDomainParticipantCollection](#page-58-0) . . . . . . . . . . . 59 [10.2.3.4 DdsQoSPolicies](#page-91-0) . . . . . . . . . . . . . . . . . . . . 92

[10.3 Published Information](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 113

[lease R22-11](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [B.1.1 Added Specification Items in R22-11](#page-114-2) . . . . . . . . . . . . . . 115 [B.1.2 Changed Specification Items in R22-11](#page-117-0) . . . . . . . . . . . . 118 [B.1.3 Deleted Specification Items in R22-11](#page-117-1) . . . . . . . . . . . . . 118

[lease R23-11](#page-117-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [B.2.1 Added Specification Items in R23-11](#page-117-3) . . . . . . . . . . . . . . 118 [B.2.2 Changed Specification Items in R23-11](#page-118-0) . . . . . . . . . . . . 119 [B.2.3 Deleted Specification Items in R23-11](#page-120-0) . . . . . . . . . . . . . 121 [B.2.4 Added Constraints in R23-11](#page-120-1) . . . . . . . . . . . . . . . . . . 121 [B.2.5 Changed Constraints in R23-11](#page-120-2) . . . . . . . . . . . . . . . . 121 [B.2.6 Deleted Constraints in R23-11](#page-121-0) . . . . . . . . . . . . . . . . . 122

[A Not applicable requirements](#page-113-0) 114

[B Change history of AUTOSAR traceable items](#page-114-0) 115

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-114-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-117-2)

6 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Classic Platform

7 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Known Limitations**

None.

Classic Platform

<span id="page-7-0"></span>**1 Introduction and functional overview**

<span id="page-7-1"></span>**1.1 DDS protocol overview**

the Object Management Group (OMG).

referring directly the OMG standard [\[1\]](#page-9-3).

**tribution Service AUTOSAR Basic Software module (Dds BSW)** .

This specification specifies the functionality, API and the configuration of the **Data Dis-**

The **Data Distribution Service (DDS)** is a middleware protocol and API standard from

A preliminary overview of DDS can be found into chapter 4 of AUTOSAR\_RS\_DDS or

8 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Classic Platform

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

For acronyms and abbreviations refer to [\[2,](#page-9-4) AUTOSAR glossary].

• **DDS/non-DDS PDU:** PDU containing/NOT containing DDS data (e.g., PDU listed/not listed into [DdsAppDataTxPduCollection](#page-47-0) or [DdsAppDataRxP](#page-49-0)[duCollection](#page-49-0) or [DdsDomainParticipantUnicastRtpsPduCollection](#page-63-0) or [DdsDomainParticipantMulticastRtpsPduCollection](#page-66-0) containers).

9 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-8-1"></span>**2.1 Acronyms**

<span id="page-8-2"></span>**2.2 Abbreviations**

<span id="page-8-3"></span>**2.3 Glossary**

None.

Classic Platform

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-3"></span>[1] Data Distribution Service (DDS), Version 1.4

<span id="page-9-5"></span>[3] General Specification of Basic Software Modules

<span id="page-9-8"></span>[6] DDS Interoperability Wire Protocol, Version 2.2 <http://www.omg.org/spec/DDSI-RTPS/2.2>

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_CryptoServiceManager

AUTOSAR\_FO\_RS\_DataDistributionService

<https://www.omg.org/spec/DDS-SECURITY/1.1>

<https://www.omg.org/spec/DDS-XTypes/1.2>

AUTOSAR\_CP\_SWS\_PlatformTypes

<span id="page-9-16"></span>[14] Specification of Platform Types for Classic Platform

<span id="page-9-14"></span>[12] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

AUTOSAR provides a General Specification on Basic Software modules [\[3\]](#page-9-5), which is

10 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-9-15"></span>[13] Extensible and Dynamic Topic Types for DDS, Version 1.2

<span id="page-9-10"></span>[8] Specification of Crypto Service Manager

AUTOSAR\_CP\_SWS\_CRCLibrary

<span id="page-9-12"></span>[10] Requirements on Data Distribution Service

<http://www.omg.org/spec/DDS/1.4>

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-9-9"></span>[7] Specification of Default Error Tracer

<span id="page-9-11"></span>[9] Specification of CRC Routines

<span id="page-9-13"></span>[11] DDS Security, Version 1.1

<https://www.iso.org>

<span id="page-9-2"></span>**3.2 Related specification**

also valid for the Dds BSW.

AUTOSAR\_FO\_TR\_Glossary

<span id="page-9-6"></span>[4] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-9-7"></span>[5] Specification of PDU Router

<span id="page-9-4"></span>[2] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

Classic Platform

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

quired specification for Dds.

Classic Platform

<span id="page-11-0"></span>**4 Constraints and assumptions**

PDUs by IpduM is out of the scope of this concept.

• **DDS Dynamic Discovery [\[1\]](#page-9-3):** Not supported.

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

12 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

single partition (no multiple sets of Tx/Rx main functions per partition).

<span id="page-11-1"></span>**4.1 Constraints and assumptions**

<span id="page-11-2"></span>**4.1.1 Assumptions**

<span id="page-11-3"></span>**4.1.2 Limitations**

nication paths.

Classic Platform

• **DDS-related Transformation:** Since Dds needs to access to data and data type directly, no transformation is performed at RTE level (see [CP\_SWS\_Dds\_CONSTR\_00725]). Also no BSW module "DDS Transformer"

• **DDS-SOME/IP network interaction:** Dds and SOME/IP share the same bus type, so some mechanism to assure they don't interfere would be provided. This mechanism will mostly consist on UDP port choice: SOME/IP and DDS shall

• **DDS-SOME/IP SoAd resource sharing:** Shall not be mix of DDS and SOME/IP (or any other potential protocol) communication on the same socket connection.

• **DDS/non-DDS PDU concatenation:** DDS and SOME/IP shall not share the same socket connection. A socket (or a set of sockets) shall be reserved to

• **UDP Usage:** According to the OMG specification [\[1\]](#page-9-3), the UDP/IP PSM shall be

This module is applicable all domains where DDS communication is required and/or

13 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

(transformer dedicated for DDS communication stack) exists.

A socket (or a set of sockets) is reserved for DDS only.

never share reception port numbers.

used for inter-ecu communications.

<span id="page-12-1"></span>**4.2 Applicability to car domains**

<span id="page-12-0"></span>**4.1.3 Constraints**

DDS only.

beneficial.

Classic Platform

<span id="page-13-0"></span>**5 Dependencies to other modules**

<span id="page-13-1"></span>**5.1 RTE (BSW Scheduler)**

<span id="page-13-2"></span>**5.2 PDU Router**

<span id="page-13-3"></span>**5.3 StbM**

8.3.5.8, 9.4.2.9).

<span id="page-13-4"></span>**5.4 Default Error Tracer**

<span id="page-13-5"></span>**5.5 Crypto Service Manager**

API [\[8\]](#page-9-10): The Dds requires:

messages to be sent;

essary for the cyclic processes of the Dds.

This section describes the relations to other modules and files within the AUTOSAR basic software architecture. It contains brief descriptions of configuration information

The RTE BSW Scheduler [\[4\]](#page-9-6) calls the main functions of the Dds BSW, which are nec-

OMG Standard states that each RTPS message sent by the originating Participant can include a timestamp. ([\[6\]](#page-9-8) 8.3.2.2). It may be used by the receiving application to estimate the time offset between the clocks of the sending and receiving Participants (for instance in DESTINATION\_ORDER QoS policy handling). The StbM\_GetCurrentTime() API shall be used to guarantee the needed precision ([\[6\]](#page-9-8)

In order to be able to report development or runtime errors, the Dds module has to

In order to support Security capabilities (e.g., Key management, Message Authentication Code generation and verification), the Dds shall use the Crypto Service Module

- the MAC-generate interface *(Csm\_MacGenerate)* to generate MAC to be added to

14 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

- the MAC-verify interface *(Csm\_MacVerify)* to check MAC of received messages.

and services, which are required by the Dds module from other modules.

The Dds module uses the PDU Router [\[5\]](#page-9-7) as middle layer module.

have access to the error hook of the Default Error Tracer [\[7\]](#page-9-9).

Classic Platform

<span id="page-14-0"></span>**5.6 Cyclic Redundancy Check**

In order to support Safety capabilities, Dds uses the CRC Library [\[9\]](#page-9-11).

The Dds requires the *Crc\_CalculateCRC32* or the *Crc\_CalculateCRC64* APIs to calculate CRC to be added to messages to be sent or to be checked for received messages.

15 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Classic Platform

[\[CP\\_SWS\\_Dds\\_00859\]](#page-27-6)

[\[CP\\_SWS\\_Dds\\_00736\]](#page-24-2)

[\[CP\\_SWS\\_Dds\\_00802\]](#page-31-5)

[\[CP\\_SWS\\_Dds\\_00833\]](#page-39-3)

[\[CP\\_SWS\\_Dds\\_00883\]](#page-37-1)

[\[CP\\_SWS\\_Dds\\_CONSTR\\_00865\]](#page-25-4) [\[CP\\_SWS\\_Dds\\_CONSTR\\_00866\]](#page-25-5) [\[CP\\_SWS\\_Dds\\_CONSTR\\_00884\]](#page-37-2)

[\[CP\\_SWS\\_Dds\\_CONSTR\\_00725\]](#page-22-5)

[\[CP\\_SWS\\_Dds\\_CONSTR\\_00725\]](#page-22-5) [\[CP\\_SWS\\_Dds\\_CONSTR\\_00732\]](#page-24-4) [\[CP\\_SWS\\_Dds\\_CONSTR\\_00733\]](#page-24-5)

[\[CP\\_SWS\\_Dds\\_CONSTR\\_00725\]](#page-22-5)

[\[CP\\_SWS\\_Dds\\_CONSTR\\_00732\]](#page-24-4) [\[CP\\_SWS\\_Dds\\_CONSTR\\_00733\]](#page-24-5)

[\[CP\\_SWS\\_Dds\\_CONSTR\\_00743\]](#page-28-0) [\[CP\\_SWS\\_Dds\\_CONSTR\\_00754\]](#page-27-5)

[\[CP\\_SWS\\_Dds\\_00730\]](#page-23-2) [\[CP\\_SWS\\_Dds\\_00731\]](#page-23-3) [\[CP\\_SWS\\_Dds\\_00734\]](#page-22-4) [\[CP\\_SWS\\_Dds\\_00735\]](#page-24-3)

[\[CP\\_SWS\\_Dds\\_00773\]](#page-30-3) [\[CP\\_SWS\\_Dds\\_00832\]](#page-39-1) [\[CP\\_SWS\\_Dds\\_00833\]](#page-39-3) [\[CP\\_SWS\\_Dds\\_01001\]](#page-91-1)

[\[CP\\_SWS\\_Dds\\_00730\]](#page-23-2) [\[CP\\_SWS\\_Dds\\_00731\]](#page-23-3) [\[CP\\_SWS\\_Dds\\_00735\]](#page-24-3) [\[CP\\_SWS\\_Dds\\_00801\]](#page-31-2)

[\[CP\\_SWS\\_Dds\\_00753\]](#page-27-4) [\[CP\\_SWS\\_Dds\\_00756\]](#page-28-1) [\[CP\\_SWS\\_Dds\\_00758\]](#page-28-2) [\[CP\\_SWS\\_Dds\\_00773\]](#page-30-3) [\[CP\\_SWS\\_Dds\\_00832\]](#page-39-1) [\[CP\\_SWS\\_Dds\\_00833\]](#page-39-3)

[\[CP\\_SWS\\_Dds\\_00763\]](#page-29-0) [\[CP\\_SWS\\_Dds\\_00764\]](#page-29-1) [\[CP\\_SWS\\_Dds\\_00766\]](#page-29-2) [\[CP\\_SWS\\_Dds\\_00769\]](#page-29-3) [\[CP\\_SWS\\_Dds\\_00773\]](#page-30-3) [\[CP\\_SWS\\_Dds\\_00832\]](#page-39-1)

[\[CP\\_SWS\\_Dds\\_00828\]](#page-25-1) [\[CP\\_SWS\\_Dds\\_00829\]](#page-38-2) [\[CP\\_SWS\\_Dds\\_00830\]](#page-38-3) [\[CP\\_SWS\\_Dds\\_00832\]](#page-39-1) [\[CP\\_SWS\\_Dds\\_00835\]](#page-36-2) [\[CP\\_SWS\\_Dds\\_00837\]](#page-25-2) [\[CP\\_SWS\\_Dds\\_00838\]](#page-25-3) [\[CP\\_SWS\\_Dds\\_00843\]](#page-35-4) [\[CP\\_SWS\\_Dds\\_00851\]](#page-24-6) [\[CP\\_SWS\\_Dds\\_00852\]](#page-33-3) [\[CP\\_SWS\\_Dds\\_00854\]](#page-34-0) [\[CP\\_SWS\\_Dds\\_00855\]](#page-34-1) [\[CP\\_SWS\\_Dds\\_00859\]](#page-27-6) [\[CP\\_SWS\\_Dds\\_00871\]](#page-35-5) [\[CP\\_SWS\\_Dds\\_00872\]](#page-36-0) [\[CP\\_SWS\\_Dds\\_00873\]](#page-27-7) [\[CP\\_SWS\\_Dds\\_00881\]](#page-36-3) [\[CP\\_SWS\\_Dds\\_00882\]](#page-37-0)

The following tables reference the requirements specified in [\[10,](#page-9-12) RS-DDS] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

<span id="page-15-2"></span>**[FO\_RS\_Dds\_00001]** DDS Compliance [\[CP\\_SWS\\_Dds\\_00734\]](#page-22-4) [\[CP\\_SWS\\_Dds\\_00736\]](#page-24-2)

<span id="page-15-3"></span>**[FO\_RS\_Dds\_00004]** DDS payload serialization rules [\[CP\\_SWS\\_Dds\\_00728\]](#page-23-0) [\[CP\\_SWS\\_Dds\\_00729\]](#page-23-1)

<span id="page-15-10"></span>**[FO\_RS\_Dds\_00005]** DDS Quality of Service [\[CP\\_SWS\\_Dds\\_00763\]](#page-29-0) [\[CP\\_SWS\\_Dds\\_00764\]](#page-29-1)

<span id="page-15-6"></span>**[FO\_RS\_Dds\_00007]** Type Definition [\[CP\\_SWS\\_Dds\\_00728\]](#page-23-0) [\[CP\\_SWS\\_Dds\\_00729\]](#page-23-1)

<span id="page-15-8"></span>**[FO\_RS\_Dds\_00009]** Security mechanism [\[CP\\_SWS\\_Dds\\_00750\]](#page-27-2) [\[CP\\_SWS\\_Dds\\_00752\]](#page-27-3)

<span id="page-15-9"></span>**[FO\_RS\_Dds\_00010]** Safety mechanism [\[CP\\_SWS\\_Dds\\_00761\]](#page-28-4) [\[CP\\_SWS\\_Dds\\_00762\]](#page-28-5)

<span id="page-15-7"></span>**[FO\_RS\_Dds\_00015]** Publish [\[CP\\_SWS\\_Dds\\_00772\]](#page-30-1) [\[CP\\_SWS\\_Dds\\_00773\]](#page-30-3)

5

16 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-15-1"></span>**[FO\_RS\_Dds\_00008]** Customization [\[CP\\_SWS\\_Dds\\_CONSTR\\_00712\]](#page-22-1)

**Requirement Description Satisfied by**

receive unserialized data

<span id="page-15-5"></span>**[FO\_RS\_Dds\_00002]** DDS standard serialization rules [\[CP\\_SWS\\_Dds\\_00726\]](#page-22-6)

<span id="page-15-0"></span>**6 Requirements Tracing**

<span id="page-15-4"></span>**[FO\_RS\_Dds\_00006]** The DDS AUTOSAR components

Classic Platform

[\[CP\\_SWS\\_Dds\\_00825\]](#page-26-2) [\[CP\\_SWS\\_Dds\\_00826\]](#page-37-6) [\[CP\\_SWS\\_Dds\\_00827\]](#page-37-7) [\[CP\\_SWS\\_Dds\\_00832\]](#page-39-1) [\[CP\\_SWS\\_Dds\\_00834\]](#page-26-3) [\[CP\\_SWS\\_Dds\\_00836\]](#page-26-4) [\[CP\\_SWS\\_Dds\\_00841\]](#page-34-4) [\[CP\\_SWS\\_Dds\\_00861\]](#page-35-0) [\[CP\\_SWS\\_Dds\\_00862\]](#page-35-1) [\[CP\\_SWS\\_Dds\\_00863\]](#page-35-2) [\[CP\\_SWS\\_Dds\\_00864\]](#page-26-5) [\[CP\\_SWS\\_Dds\\_00873\]](#page-27-7)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-32-7) [\[CP\\_SWS\\_Dds\\_00821\]](#page-33-0)

[\[CP\\_SWS\\_Dds\\_00810\]](#page-32-2) [\[CP\\_SWS\\_Dds\\_00811\]](#page-32-3) [\[CP\\_SWS\\_Dds\\_00812\]](#page-32-4) [\[CP\\_SWS\\_Dds\\_00813\]](#page-32-5)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-32-7) [\[CP\\_SWS\\_Dds\\_00831\]](#page-33-2)

[\[CP\\_SWS\\_Dds\\_00823\]](#page-37-5) [\[CP\\_SWS\\_Dds\\_00824\]](#page-38-1)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-32-7) [\[CP\\_SWS\\_Dds\\_00831\]](#page-33-2)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-32-7) [\[CP\\_SWS\\_Dds\\_00831\]](#page-33-2)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-32-7) [\[CP\\_SWS\\_Dds\\_00831\]](#page-33-2)

[\[CP\\_SWS\\_Dds\\_00802\]](#page-31-5) [\[CP\\_SWS\\_Dds\\_00810\]](#page-32-2)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-32-7) [\[CP\\_SWS\\_Dds\\_00831\]](#page-33-2)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-32-7) [\[CP\\_SWS\\_Dds\\_00831\]](#page-33-2)

[\[CP\\_SWS\\_Dds\\_00823\]](#page-37-5) [\[CP\\_SWS\\_Dds\\_00824\]](#page-38-1)

[\[CP\\_SWS\\_Dds\\_00823\]](#page-37-5) [\[CP\\_SWS\\_Dds\\_00824\]](#page-38-1)

[\[CP\\_SWS\\_Dds\\_00810\]](#page-32-2)

[\[CP\\_SWS\\_Dds\\_CONSTR\\_00867\]](#page-27-8) [\[CP\\_SWS\\_Dds\\_CONSTR\\_00868\]](#page-27-9)

[\[CP\\_SWS\\_Dds\\_00736\]](#page-24-2)

[\[CP\\_SWS\\_Dds\\_00736\]](#page-24-2)

[\[CP\\_SWS\\_Dds\\_00831\]](#page-33-2)

4

<span id="page-16-3"></span>**[FO\_RS\_Dds\_00016]** Subscribe [\[CP\\_SWS\\_Dds\\_00772\]](#page-30-1) [\[CP\\_SWS\\_Dds\\_00773\]](#page-30-3)

<span id="page-16-0"></span>**[FO\_RS\_Dds\_00019]** RTPS message encapsulation [\[CP\\_SWS\\_Dds\\_00726\]](#page-22-6) [\[CP\\_SWS\\_Dds\\_00734\]](#page-22-4)

<span id="page-16-1"></span>**[FO\_RS\_Dds\_00020]** RTPS message decapsulation [\[CP\\_SWS\\_Dds\\_00726\]](#page-22-6) [\[CP\\_SWS\\_Dds\\_00734\]](#page-22-4)

**Requirement Description Satisfied by**

<span id="page-16-2"></span>**[FO\_RS\_Dds\_00017]** Transport protocol [\[CP\\_SWS\\_Dds\\_00726\]](#page-22-6)

version and identification information

able to initialize variables and hardware in a separate initialization

Module file shall provide version numbers in the header file

AUTOSAR Basic Software Module shall be named according the defined

provide a readable module vendor

module identifier in the header file and in the module XML description

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

functions shall not be allowed to enter

allowed to be called from task bodies provided by the BSW Scheduler

**Table 6.1: RequirementsTracing**

17 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

configuration structure as single

<span id="page-16-12"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-16-5"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-16-16"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

identification

<span id="page-16-11"></span>**[SRS\_BSW\_00379]** All software modules shall provide a

file.

<span id="page-16-7"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-16-4"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-16-8"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-16-9"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-16-14"></span>**[SRS\_BSW\_00424]** BSW module main processing

the API

<span id="page-16-6"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

a wait state

<span id="page-16-15"></span>**[SRS\_BSW\_00433]** Main processing functions are only

implementation

<span id="page-16-10"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

<span id="page-16-13"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

Classic Platform

<span id="page-17-0"></span>**7 Functional specification**

middleware composed by several functional aspects:

The Dds module implements all the interface logic (Entity management, QoS, etc.) and the DDSI-RTPS standard layer [\[6\]](#page-9-8) for DDS communication. It is a full-fledged

From the transmission path point of view, Dds interacts with the PDU Router only offering a PDU-based interface for the incoming (e.g., **Upper layer PDUs**) and outgoing

Basically, at sender side, DDS Data is created in the application layer and passed to RTE directly (as unserialized data), and then forwarded to LdCom, PduR and then Dds as a PDU without any modification nor transformation (and vice versa at receiver side). RTE, LdCom and PduR (as upper-layer) act simply as pass-through modules. Serialization is performed inside the Dds BSW and it is completely opaque to the AUTOSAR

**Note:** no transformation nor serialization would be performed at RTE, even for composite data type: the data would be copied to the ISignal (in the LdCom buffer) from where the PduR routes the information to the DDS module, where the data arrives

The Dds module is able to process the data through its **type** mapped to the PDU (see [10.2\)](#page-42-2). The lower layer PDU contains the DDSI-RTPS protocol packet ready to be

The **transport layer** provides a set connections suitable to enable the Dds communication. For instance, let's consider a simple publishing SW-C using some Publishers/DataWriters under some DomainParticipants. If dynamic discovery is not supported on local DomainParticipant, for each DataWriter it is necessary to statically configure proper RemoteDataReader reachability information. Similar thing shall happen at the receiving side: the local DataReader shall known the information about reachability of the related Data Writer. This information shall be used to proper configure underlying

18 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

stack. The Dds BSW shall know the exact data type of the copied data.

<span id="page-17-1"></span>**7.1 Overview**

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

transport protocol. For details about remote configuration, refer to [DdsRemoteDo-](#page-89-0)

**Figure 7.1: Dds full transmission path**

The Dds BSW could support a subset (even empty) of QoS policies. There is no mandatory QoS to be implemented. It is vendor-specific which QoS policy is actually

Each entity could define its own set of supported QoS policy, by static configuration.

The DDS standard defines the TRANSPORT\_PRIORITY QoS for a certain DataWriter. Its purpose is to allow the application to take advantage of transports capable of sending messages with different priorities (any value within the range of a 32-bit signed

19 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[mainParticipant](#page-89-0).

<span id="page-18-0"></span>**7.1.1 QoS Management**

**END\_CONC\_707\_AR114488**

<span id="page-18-1"></span>**7.1.1.1 TRANSPORT\_PRIORITY QoS mapping**

supported.

Classic Platform

integer may be chosen; higher values indicate higher priority). In AUTOSAR CP the information closest to the concept of transport priority is the value of **SoAdSocket-FramePriority** defined in **SoAdSocketConnectionGroup** parent object of the **SoAd** module. This specifies the priority of the Ethernet frame handled for all the **SoAdSock-**

Unfortunately there is no direct link between the application level of the Dds module (e.g., the upper layer PDU and the DdsDataWriter) and its transport level (e.g., the

In other words: the Dds module selects at runtime the lower layer PDU based on the configuration of the according [DdsDataWriter](#page-75-0). If any, the Dds module should select a [DdsRtpsDataTxPdu](#page-65-0) that belongs to a **SoAdSocketConnectionGroup** configured

Note: the TRANSPORT\_PRIORITY QoS is considered just an hint for the underlying transport protocol. The policy depends on the ability of the underlying transports to set

**Figure 7.2: DataWriter Transport priority QoS value**

Opening up a communication path between AP and CP, and even between CP and non-AUTOSAR platforms, could involve security risks, so it may require the usage of

The Dds BSW Module guarantees some security mechanism by the usage of DDS Security Specification [\[11\]](#page-9-13). The usage of this specification is necessary to guarantee the interoperability with other DDS systems, both with AP (where DDS- Security is already

20 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**etConnections** owned by the related **SoAdConnectionGroup**.

with the needed **SoAdSocketFramePriority**.

a priority on the messages they send.

<span id="page-19-0"></span>**7.1.2 Security Mechanisms**

some security mechanisms.

lower layer PDU).

Classic Platform

in use) and in non-AUTOSAR systems. Implementing this specification, however, could be really resource consuming. In particular, to be used on a slow microcontroller, these features would need hardware acceleration. To overcome this issue, a subset of DDSsecurity functionalities which guarantee a minimum security level has been selected.

At this stage, implementing DDS-Security aims to guarantee message authentication, data integrity and group authentication. Security mechanism can be enabled or disabled at configuration time. If enabled, all security parameters must be statically configured at pre-compile time. For details on security parameters configuration, please

If configured, a Message Authentication Code (MAC) of the entire RTPS message is added. The AUTOSAR CSM is used for key management and MAC calculation. Which

The keys used for hash algorithms are symmetric keys shared between entities associated to a DomainParticipant, so authentication is done at DomainParticipant level (not of single Publisher/Subscriber, not of single DataWriter/DataReader). The symmetric key to be used for a specific DomainParticipant shall be managed directly by CSM,

For the above mentioned purposes, the DDS **Cryptographic Plugin** is used, which offers an interface to protect the whole RTPS message. The resulting RTPS message,

<span id="page-20-0"></span>**Figure 7.3: Dds RTPS message encoding**

21 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

algorithm to be used is configurable (choosing from supported ones).

which should provide a handle to DDS to use its services.

after security is applied, is shown in the picture [Figure](#page-20-0) [7.3](#page-20-0) below.

refer to [subparagraph](#page-69-0) [10.2.3.3.1.4.](#page-69-0)

Classic Platform

According to ISO 26262, there is a set of faults that can be considered on communication link between senders and receivers executed in different software partitions or

The concept of end-to-end protection assumes that safety-related data exchange shall be protected at runtime against the effects of faults within the communication link.

The DDS Specification has intrinsic safety mechanisms (Counters, CRCs, QoS poli-

The following is a list of possible faults, as defined in [\[12\]](#page-9-14), to be addressed in the pursuit

• **Repetition, loss, insertion, incorrect sequence, information from a sender received by only a subset of receivers, and blocking access to a communication channel:** submessage 64-bit sequence number, as defined in [\[6\]](#page-9-8) section 8 3.5.4 "SequenceNumber", and additional SequenceNumber-typed fields in section 8.3.7 "RTPS Submessages". Those mechanisms can be useful only to detect losses at receiver side; if detection is required also to sender side, the RELIABIL-ITY DDS QoS (defined in [\[1\]](#page-9-3), section 2.2.3.14 "RELIABILITY") shall be used in

• **Delay of information and blocking access to a communication channel:** LATENCY\_BUDGET, DEADLINE and LIFESPAN Quality of Service policies, as defined respectively in [\[1\]](#page-9-3), 2.2.3.8 "LATENCY\_BUDGET", 2.2.3.7 "DEADLINE"

• **Masquerade or incorrect addressing of information:** DDS Security authentication plugin, as defined in [\[11\]](#page-9-13) section 8.3 "Authentication Plugin". In this concept, only Autentication at DomainParticipant level could be achieved, since all entities belonging to the same DomainParticipant level share the same symmetric key. This prevent entities external to DomainParticipant to have access to the DomainParticipant communication, but it does prevent to distinguish 2 different

entities that are authorized to communicate inside the DomainParticipant.

• **Corruption of information, asymmetric information sent from a sender to multiple receivers (effective only for resulting invalid CRC):** rtpsMessageChecksum under HeaderExtension submessage ([RTPS 2.5 or higher]). In absence of this feature, [\[11\]](#page-9-13) also provides message integrity verification built into its message authentication protocol. For CRC calculation, the AUTOSAR CRC

• **Notification of these fault conditions errors:** In case of any communication errors or faults (even timeout errors), the Dds BSW should notify the Det module.

22 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Specific safety-related error codes are detailed into [subsection](#page-28-3) [7.2.3](#page-28-3)

of functional safety, and the mechanisms DDS offers to support them:

<span id="page-21-0"></span>**7.1.3 Safety Mechanisms**

conjuction.

library is used.

cies) that can be used to support a safety argument.

and 2.2.3.16 "LIFESPAN" sections.

ECUs.

Classic Platform

Inside the same DDS Domain Participant, topic names shall be unique according to

<span id="page-22-1"></span>**[CP\_SWS\_Dds\_CONSTR\_00712]**{DRAFT} **Topic name uniqueness** dDuring validation of the configuration, a validation error shall be raised if different [DdsTopic](#page-84-0)s belonging to the same [DdsDomainParticipant](#page-61-0) share the same name.c*[\(FO\\_RS\\_-](#page-15-1)*

During transmission, the Dds BSW module receives data produced by an upper layer module as [DdsAppDataTxPdu](#page-48-0). The upper layer module forwards raw data (e.g. byte stream) to the Dds BSW module, i.e. no data serialization or data transformation is performed before the Dds BSW Module is invoked. The Dds BSW knows the exact data type of the received data, by means of the ImplementationDataType, and it performs a cast from raw data to ImplementationDataType, in order to have structured data. By using this structured data, the DDS performs its own processing, serializes resulting data into an RTPS packet and then saves the final RTPS packet into the lower PDU to

<span id="page-22-5"></span>**[CP\_SWS\_Dds\_CONSTR\_00725]**{DRAFT} **No data serialization** dThe validation of the Dds configuration shall consider other transformer configuration. Any ISignal that is mapped at the same time to a DdsTopic and to a transformer shall be rejected and considered as invalid.c*[\(FO\\_RS\\_Dds\\_00001,](#page-15-2) [FO\\_RS\\_Dds\\_00004,](#page-15-3) [FO\\_RS\\_Dds\\_-](#page-15-4)*

The Dds BSW module serializes a given [DdsAppDataTxPdu](#page-48-0) to an DDS Wire Interoperability protocol message ([\[6\]](#page-9-8)). The DDS serialized [DdsAppDataTxPdu](#page-48-0) is provided into a [DdsRtpsDataTxPdu](#page-65-0) or [DdsRtpsMulticastDataTxPdu](#page-67-0). Thereby the DDS

<span id="page-22-4"></span>**[CP\_SWS\_Dds\_00734]**{DRAFT} **DDS Data serialization** dThe Dds BSW shall perform the serialization of a [DdsAppDataTxPdu](#page-48-0) into a [DdsRtpsDataTxPdu](#page-65-0) or a [DdsRtpsMulticastDataTxPdu](#page-67-0). The PDU, which is used by the [DdsDataWriter](#page-75-0) (either [DdsRtpsDataTxPdu](#page-65-0) or [DdsRtpsMulticastDataTxPdu](#page-67-0)), shall be selected at runtime according to the DDS middleware internal policies.c*[\(FO\\_RS\\_Dds\\_00001,](#page-15-2)*

<span id="page-22-6"></span>**[CP\_SWS\_Dds\_00726]**{DRAFT} **DDS-RTPS compliance** dData produced into a [DdsRtpsDataTxPdu](#page-65-0) or into a [DdsRtpsMulticastDataTxPdu](#page-67-0) shall be compliant with the DDS Wire Interoperability protocol (RTPS) defined in [\[6\]](#page-9-8). To guarantee such compliance, the Dds BSW module shall serialize the payload according to the DDS standard serialization rules defined in section 7.4.3.5 of above mentioned doc-

23 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

middleware internal policies decide which target PDU is used.

*[FO\\_RS\\_Dds\\_00004,](#page-15-3) [FO\\_RS\\_Dds\\_00019,](#page-16-0) [FO\\_RS\\_Dds\\_00020\)](#page-16-1)*

<span id="page-22-0"></span>**7.2 General Requirements**

<span id="page-22-2"></span>**7.2.1 Communication requirements**

<span id="page-22-3"></span>**7.2.1.1 Serialization requirements**

be forwarded to the PduR.

*[00006\)](#page-15-4)*

[\[1\]](#page-9-3).

*[Dds\\_00008\)](#page-15-1)*

Classic Platform

ument ([\[13\]](#page-9-15)).c*[\(FO\\_RS\\_Dds\\_00002,](#page-15-5) [FO\\_RS\\_Dds\\_00017,](#page-16-2) [FO\\_RS\\_Dds\\_00019,](#page-16-0) [FO\\_-](#page-16-1)*

<span id="page-23-0"></span>**[CP\_SWS\_Dds\_00728]**{DRAFT} **DDS serialization of primitive types** dThe Dds BSW module shall serialize AUTOSAR primitive data types according to the standard serialization rules for the equivalent DDS PRIMITIVE\_TYPE defined in section 7.2.2.2

Table [7.1](#page-23-4) provides the equivalent DDS PRIMITIVE\_TYPEs for the primitive AUTOSAR CP platform data types. For AUTOSAR CP platform data types, please refer to [\[14\]](#page-9-16),

**Table 7.1: Serialization of primitive AUTOSAR CP platform data types**

<span id="page-23-1"></span>**[CP\_SWS\_Dds\_00729]**{DRAFT} **DDS serialization of enumeration data types** dThe Dds BSW module shall serialize ImplementationDataType of category ENUMERATION (refer to chapter 5.5.4 of [\[4\]](#page-9-6)) according to the standard serialization rules for DDS ENUM\_TYPE defined in section 7.2.2.4.1.1 of [\[13\]](#page-9-15).c*[\(FO\\_RS\\_Dds\\_00004,](#page-15-3) [FO\\_RS\\_-](#page-15-6)*

<span id="page-23-2"></span>**[CP\_SWS\_Dds\_00730]**{DRAFT} **DDS serialization of ARRAY data type** dThe Dds BSW module shall serialize ImplementationDataType of category ARRAY (refer to chapter 5.3.4.4 of [\[4\]](#page-9-6)) according to the standard serialization rules for DDS AR-RAY\_TYPE defined in section 7.2.2.4.3 of [\[13\]](#page-9-15).c*[\(FO\\_RS\\_Dds\\_00004,](#page-15-3) [FO\\_RS\\_Dds\\_-](#page-15-6)*

<span id="page-23-3"></span>**[CP\_SWS\_Dds\_00731]**{DRAFT} **DDS serialization of STRUCTURE data type** dThe Dds BSW module shall serialize ImplementationDataType of category STRUCTURE (refer to chapter 7.2.2.4.4.1 of [\[4\]](#page-9-6)) according to the standard serialization rules for DDS STRUCT\_TYPE defined in section 7.4.3.5 of [\[13\]](#page-9-15). The Dds BSW module shall mark as optional all optional members of the structure (refer to section 7.2.2.4.4.5 of [\[13\]](#page-9-15).)c

24 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

of [\[13\]](#page-9-15)c*[\(FO\\_RS\\_Dds\\_00004,](#page-15-3) [FO\\_RS\\_Dds\\_00007\)](#page-15-6)*

<span id="page-23-4"></span>**Type DDS Type Remark**

*[\(FO\\_RS\\_Dds\\_00004,](#page-15-3) [FO\\_RS\\_Dds\\_00007\)](#page-15-6)*

boolean Boolean uint8 Byte uint16 UInt16 uint32 UInt32 uint64 UInt64 sint8 Byte sint16 Int16 sint32 Int32 sint64 Int64 uint8\_least Byte uint16\_least UInt16 uint32\_least UInt32 sint8\_least Byte sint16\_least Int16 sint32\_least Int32 float32 Float32 float64 Float64

*[RS\\_Dds\\_00020\)](#page-16-1)*

chapter 8.2

*[Dds\\_00007\)](#page-15-6)*

*[00007\)](#page-15-6)*

Classic Platform

<span id="page-24-4"></span>**[CP\_SWS\_Dds\_CONSTR\_00732]**{DRAFT} **DDS serialization of UNION data type** dImplementationDataType of category UNION (refer to chapter 7.2.2.4.4.2 of [\[4\]](#page-9-6)) are

The Dds BSW configuration validation shall fail in case a DdsTopic links an ImplementationDataType which contains a union.c*[\(FO\\_RS\\_Dds\\_00004,](#page-15-3) [FO\\_RS\\_Dds\\_00007\)](#page-15-6)*

<span id="page-24-5"></span>**[CP\_SWS\_Dds\_CONSTR\_00733]**{DRAFT} **DDS serialization of POINTER data type** dImplementationDataType of category POINTER (refer to chapter 7.2.2.4.6 of [\[4\]](#page-9-6))

The Dds BSW configuration validation shall fail in case a DdsTopic links an ImplementationDataType which contains a pointer.c*[\(FO\\_RS\\_Dds\\_00004,](#page-15-3) [FO\\_RS\\_Dds\\_00007\)](#page-15-6)*

<span id="page-24-3"></span>**[CP\_SWS\_Dds\_00735]**{DRAFT} **Encoding Format and Endianness of Strings in DDS** dThe Dds BSW module shall encode Strings according to Section 7.4.1.1.2 of

On reception side, the lower layer module forwards DDS data, serialized into a RTPS packet, to the Dds BSW module. The Dds BSW module receives DDS serialized data from the lower layer module as [DdsRtpsDataRxPdu](#page-64-0) or [DdsRtpsMulticas](#page-68-0)[tDataRxPdu](#page-68-0). The Dds BSW module constructs the structured data, by means of the configured ImplementationDataType, performs its own processing, and then it saves

On receiving side, the Dds BSW module shall deserialize a given [DdsRtpsDataRxPdu](#page-64-0) according the DDS Wire Interoperability protocol ([\[6\]](#page-9-8)) to an AUTOSAR compliant PDU. The DDS deserialized [DdsRtpsDataRxPdu](#page-64-0) or [DdsRtpsMulticastDataRxPdu](#page-68-0) is then provided as [DdsAppDataRxPdu](#page-49-1) to upper layers.c*[\(FO\\_RS\\_Dds\\_00001,](#page-15-2) [FO\\_RS\\_-](#page-15-3)*

The Dds module shall provide a Dds\_Transmit function so that the PDU Router is able to initiate the transmission of a upper layer [DdsAppDataTxPdu](#page-48-0). When called, the

For Dds\_Transmit API specific requirements refer to the specific API [subsection](#page-33-1) [8.3.3.](#page-33-1)

<span id="page-24-6"></span>**[CP\_SWS\_Dds\_00851]**{DRAFT} **Internal transmission queues** dThe Dds module shall manage an internal set of queues where incoming transmission upper layer PDUs

25 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Dds\_Transmit function saves the received PDU into the queue and then returns.

not managed by the Dds BSW.

are not managed by the Dds BSW.

[\[13\]](#page-9-15).c*[\(FO\\_RS\\_Dds\\_00004,](#page-15-3) [FO\\_RS\\_Dds\\_00007\)](#page-15-6)*

raw data into the upper layer PDU to be sent to upper modules.

<span id="page-24-2"></span>**[CP\_SWS\_Dds\_00736]**{DRAFT} **DDS Data deserialization** d

*[Dds\\_00004,](#page-15-3) [FO\\_RS\\_Dds\\_00019,](#page-16-0) [FO\\_RS\\_Dds\\_00020\)](#page-16-1)*

<span id="page-24-1"></span>**7.2.1.3 Transmission Queue management**

shall be stored.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

<span id="page-24-0"></span>**7.2.1.2 Deserialization requirements**

Classic Platform

Note: The properties of the queue are configurable by DdsTxQueueSize and

<span id="page-25-1"></span>**[CP\_SWS\_Dds\_00828]**{DRAFT} **Tx queues set processing order** dThe Transmission function (e.g., Dds\_MainFunction\_Tx()) shall establish the tx queues processing order based on the queue specific period. If some queue has the same period value,

<span id="page-25-3"></span>**[CP\_SWS\_Dds\_00838]**{DRAFT} **Tx queue processing rules** dFor each queue the Transmission function shall perform all the DDS Middleware processing (QoS management, safety and security tasks, se-rialization) on received data, according to the

The transmission queue shall have its own processing period. The queue specific

<span id="page-25-2"></span>**[CP\_SWS\_Dds\_00837]**{DRAFT} **Tx queue processing algorithm** dThe order of the

• **FIFO:** the oldest received transmission upper layer PDU present in queue shall

• **LIFO:** the latest received transmission upper layer PDU present in queue shall

The Dds module shall provide a Dds\_MainFunction\_Tx() function to perform the actual DDS Middleware processing (and subsequent PDU transmission). For Dds\_MainFunction\_Tx() specific requirements refer to the specific [subsection](#page-38-0) [8.5.2.](#page-38-0)

DDSI-RTPS [\[6\]](#page-9-8) supports both UDP unicast and UDP multicast when sending RTPS messages. Also, they aren't mutually exclusive: just one or both can be used in the same domain according to the system's communications design constraints (network architecture, performance, safety, security, etc.). To support both unicast and multicast

<span id="page-25-4"></span>**[CP\_SWS\_Dds\_CONSTR\_00865]**{DRAFT} **Unicast transmission** dDuring validation of the configuration, a validation error shall be raised if a [DdsRtpsDataTxPdu](#page-65-0) belongs to a **SoAdSocketConnection** configured with a multicast **SoAdSocketRemoteIpAd-**

<span id="page-25-5"></span>**[CP\_SWS\_Dds\_CONSTR\_00866]**{DRAFT} **Multicast transmission** dDuring validation of the configuration, a validation error shall be raised if a [DdsRtpsMulticast-](#page-67-0)[DataTxPdu](#page-67-0) belongs to a **SoAdSocketConnection** configured with a unicast **SoAd-**

26 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

queue processing shall depend by the configurated DdsQueueAlgorithm:

• **VENDOR\_SPECIFIC:** the order of processing is not specified

DdsTxQueueUnicastPduRef/DdsTxQueueMulticastPduRef.

their mutual order is not defined.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

configurated processing algorithm.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

period shall be a multiple of the DdsTxMainFunctionPeriod.

be processed first

be processed first

**dress**.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

<span id="page-25-0"></span>**7.2.1.4 Transmission requirements**

address, the SoAd shall be properly configured.

**SocketRemoteIpAddress**.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

Classic Platform

<span id="page-26-0"></span>**7.2.1.5 Reception Queue management**

DdsRxQueueUnicastPduRef/DdsRxQueueMulticastPduRef

their mutual order is not defined.c*[\(FO\\_RS\\_Dds\\_00016\)](#page-16-3)*

configurated processing algorithm.c*[\(FO\\_RS\\_Dds\\_00016\)](#page-16-3)*

queue processing shall depend by the configurated algorithm:

• **VENDOR\_SPECIFIC:** the order of processing is not specified

Dds reception interface invoking the Dds\_RxIndication callback.

shall be a multiple of the DdsRxMainFunctionPeriod.

stored.c*[\(FO\\_RS\\_Dds\\_00016\)](#page-16-3)*

first

first

[8.4.1.](#page-34-3)

c*[\(FO\\_RS\\_Dds\\_00016\)](#page-16-3)*

<span id="page-26-1"></span>**7.2.1.6 Reception requirements**

<span id="page-26-5"></span>**[CP\_SWS\_Dds\_00864]**{DRAFT} **Internal reception queues** dThe Dds module shall manage an internal set of queues where incoming reception lower layer PDUs shall be

Note: The properties of the queue are configurable by DdsRxQueueSize and

<span id="page-26-2"></span>**[CP\_SWS\_Dds\_00825]**{DRAFT} **Rx queues set processing order** dThe reception function (e.g., Dds\_MainFunction\_Rx) shall establish the Rx queues processing order based on the queue period. If some queue has the same DdsRxQueuePeriod value,

<span id="page-26-3"></span>**[CP\_SWS\_Dds\_00834]**{DRAFT} **Rx queue processing rules** dFor each queue the reception function shall perform all the DDS Middleware operations (QoS management, safety and security tasks, de-serialization) on received data, according to the

The reception queue shall have its own processing period. The queue specific period

<span id="page-26-4"></span>**[CP\_SWS\_Dds\_00836]**{DRAFT} **Rx queue processing algorithm** dThe order of the

• **FIFO:** the oldest received lower layer PDU present in queue shall be processed

• **LIFO:** the latest received lower layer PDU present in queue shall be processed

Every reception lower layer PDU which is received by the Ethernet Interface is given to the PDU Router by means of the SoAd. The PDU Router routes those PDUs to the

For Dds\_RxIndication API specific requirements refer to the specific API [subsection](#page-34-3)

Similar to transmission, DDSI-RTPS [\[6\]](#page-9-8) supports both UDP unicast and UDP multicast also when receiving RTPS messages. Also, they aren't mutually exclusive: just one or both can be used in the same domain according to the system's communications

To support both unicast and multicast address, the SoAd shall be properly configured.

27 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

design constraints (network architecture, performance, safety, security, etc.).

Classic Platform

<span id="page-27-8"></span>**[CP\_SWS\_Dds\_CONSTR\_00867]**{DRAFT} **Unicast reception** dDuring validation of the configuration, a validation error shall be raised if a [DdsRtpsDataRxPdu](#page-64-0) belongs to a **SoAdSocketConnectionGroup** configured with a multicast **SoAdSocketLocal-**

<span id="page-27-9"></span>**[CP\_SWS\_Dds\_CONSTR\_00868]**{DRAFT} **Multicast reception** dDuring validation of the configuration, a validation error shall be raised if a [DdsRtpsMulticastDataRx-](#page-68-0)[Pdu](#page-68-0) belongs to a **SoAdSocketConnectionGroup** configured with a unicast **SoAd-**

<span id="page-27-7"></span>**[CP\_SWS\_Dds\_00873]**{DRAFT}**Processing timestamp** dIf needed, the DDS middleware shall obtain the timestamp by invoking the **StbM\_GetCurrentTime()** API.c*[\(FO\\_-](#page-15-7)*

<span id="page-27-6"></span>**[CP\_SWS\_Dds\_00859]**{DRAFT} **RTPS Timestamp** dThe Timestamp needed for the RTPS packet shall be provided by the StbM\_GetCurrentTime() StbM API.c*[\(FO\\_RS\\_-](#page-15-2)*

**Note:** The AUTOSAR Dds module is not responsible to time stamp received or trans-

<span id="page-27-2"></span>**[CP\_SWS\_Dds\_00750]**{DRAFT} **DDS-security** dIn order to be compliant and to intercommunicate with other DDS systems, the Dds BSW module shall implement security

<span id="page-27-3"></span>**[CP\_SWS\_Dds\_00752]**{DRAFT} **MAC usage** dThe Dds BSW module shall guarantee data-integrity and message authentication at DomainParticipant level by adding a Message Authentication Code (MAC) to the message to be sent, calculated by using symmetric key algorithms. The resulting message shall still be DDSI-RTPS compliant.c

<span id="page-27-4"></span>**[CP\_SWS\_Dds\_00753]**{DRAFT} **CSM library usage** dThe Dds BSW shall configure, for each DomainParticipant, one reference to each CSM job needed: one job to calculate MAC (DdsDomainParticipantCsmAuthenticateJob) and one to check MAC of received messages (DdsDomainParticipantCsmVerifyJob). For configuration details, refer to [DdsDomainParticipantCryptoInfo](#page-70-0). At sender side, the Dds BSW shall add the resulting MAC of DdsDomainParticipantCsmAuthenticateJob to each message of this DomainParticipant. At receiving side, the Dds BSW shall check the result of the

<span id="page-27-5"></span>**[CP\_SWS\_Dds\_CONSTR\_00754]**{DRAFT} **CSM job configuration** dThe CSM **DdsDomainParticipantCsmAuthenticateJob** shall be configured to

28 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

mechanisms by using DDS-Security Specification [\[11\]](#page-9-13).c*[\(FO\\_RS\\_Dds\\_00009\)](#page-15-8)*

mitted PDUs. The responsibility is bound to the DDS middleware.

DdsDomainParticipantCsmVerifyJob.c*[\(FO\\_RS\\_Dds\\_00009\)](#page-15-8)*

**AddressRef**.c*[\(FO\\_RS\\_Dds\\_00016\)](#page-16-3)*

<span id="page-27-0"></span>**7.2.1.7 Timing requirements**

*[RS\\_Dds\\_00015,](#page-15-7) [FO\\_RS\\_Dds\\_00016\)](#page-16-3)*

*[Dds\\_00001,](#page-15-2) [FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

<span id="page-27-1"></span>**7.2.2 Security requirements**

*[\(FO\\_RS\\_Dds\\_00009\)](#page-15-8)*

**SocketLocalAddressRef**.c*[\(FO\\_RS\\_Dds\\_00016\)](#page-16-3)*

Classic Platform

call Csm\_MacGenerate and the **DdsDomainParticipantCsmVerifyJob** to call

The Dds BSW configuration validation shall fail in case the DdsDomainParticipantCsmAuthenticateJob/DdsDomainParticipantCsmVerifyJob related to the same [DdsDo](#page-61-0)[mainParticipant](#page-61-0) link CSM jobs that are not configured with Csm\_MacGenerate

For configuration details, refer to [DdsDomainParticipantCryptoInfo](#page-70-0).c*[\(FO\\_RS\\_-](#page-15-8)*

<span id="page-28-0"></span>**[CP\_SWS\_Dds\_CONSTR\_00743]**{DRAFT} **CSM key configuration** dEach CSM authenticate/verify pair, related to a single DomainParticipant, shall use the same keys (only simmetric-key algorithms are supported). For each DomainParticipant, the CSM

The Dds BSW configuration validation shall fail in case the DdsDomainParticipantCsmAuthenticateJob/DdsDomainParticipantCsmVerifyJob related to the same DdsDo-

For configuration details, refer to [DdsDomainParticipantCryptoInfo](#page-70-0).c*[\(FO\\_RS\\_-](#page-15-8)*

<span id="page-28-1"></span>**[CP\_SWS\_Dds\_00756]**{DRAFT} **MAC calculation failure** dIf the MAC calculation fails (e.g., the Csm\_MacGenerate() or Csm\_MacVerify() return any error), the Dds BSW module shall call the API Det\_ReportRuntimeError() with the DDS\_E\_CSM\_LIBRARY\_ERROR runtime error code and discard the message to be

In this case, during transmission the Dds BSW shall call the PduR\_DdsTxConfirmation

<span id="page-28-2"></span>**[CP\_SWS\_Dds\_00758]**{DRAFT} **MAC check failure** dAt receiving side, if the MAC check fails, the Dds BSW module shall call the API Det\_ReportRuntimeError() with the DDS\_E\_CSM\_CHECK\_FAILED rutime error code and discard the message.c*[\(FO\\_-](#page-15-8)*

<span id="page-28-4"></span>**[CP\_SWS\_Dds\_00761]**{DRAFT} **Repetition or Insertion of Information** dThe Dds BSW module shall use submessages which have counters, e.g., AckNack, Data and DataFrag, etc., to guarantee safety mechanisms against Repetition or Insertion of Information faults. At receiving side, if a message with a duplicated counter is received, the Dds BSW module shall discard the message and call the API Det\_ReportRuntimeError() with the DDS\_E\_SAMPLE\_REJECTED runtime error

<span id="page-28-5"></span>**[CP\_SWS\_Dds\_00762]**{DRAFT} **Loss or Incorrect sequence of Information** dThe Dds BSW module shall use submessages which have counters, e.g., AckNack, Data

29 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

mainParticipant link CSM jobs that are not configured with the same key.

Csm\_MacVerify.

*[Dds\\_00009\)](#page-15-8)*

*[Dds\\_00009\)](#page-15-8)*

*[RS\\_Dds\\_00009\)](#page-15-8)*

<span id="page-28-3"></span>**7.2.3 Safety requirements**

code.c*[\(FO\\_RS\\_Dds\\_00010\)](#page-15-9)*

sent.

and Csm\_MacVerify respectly.

used jobs shall be configured with the same keys.

function with result = E\_NOT\_OK.c*[\(FO\\_RS\\_Dds\\_00009\)](#page-15-8)*

Classic Platform

and DataFrag, etc., to guarantee safety mechanisms against Loss or Incorrect sequence of Information faults. At receiving side, if a message with a non-consecutive counter is received, the Dds BSW module shall discard the message and call the API Det\_ReportRuntimeError() with the DDS\_E\_SAMPLE\_LOST runtime error code.c

The Dds BSW module shall use QoSs able to monitor timeouts, such as DEADLINE, LATENCY\_BUDGET, LIFESPAN and TIME\_BASED\_FILTER (refer respectively to [DdsDeadline](#page-99-0), [DdsLatencyBudget](#page-99-1), [DdsLifespan](#page-106-0) and [DdsTimeBasedFilter](#page-103-0)) to guarantee safety mechanisms against Delay of Information fault (take [\[1\]](#page-9-3) for details

<span id="page-29-0"></span>**[CP\_SWS\_Dds\_00763]**{DRAFT} **Delay of Information - sending checks** dAt sending side, if some timing constraint is not fulfilled, the Dds BSW module shall discard the message and call the API Det\_ReportRuntimeError() with the DDS\_E\_SENDER\_TIMING\_MISSED runtime error code.c*[\(FO\\_RS\\_Dds\\_00005,](#page-15-10) [FO\\_-](#page-15-9)*

<span id="page-29-1"></span>**[CP\_SWS\_Dds\_00764]**{DRAFT} **Delay of Information - receiving checks** dAt receiving side, if some timing constraint is not fulfilled, the Dds BSW module shall discard the message and call the API Det\_ReportRuntimeError() with the DDS\_E\_RECEIVER\_TIMING\_MISSED runtime error code.c*[\(FO\\_RS\\_Dds\\_00005,](#page-15-10)*

<span id="page-29-2"></span>**[CP\_SWS\_Dds\_00766]**{DRAFT} **Corruption of Information** dThe Dds BSW module shall use CRC check to guarantee safety mechanisms against Corruption of Informa-

<span id="page-29-3"></span>**[CP\_SWS\_Dds\_00769]**{DRAFT} **CRC check failure** dOn received side, if the CRC check fails, the Dds BSW module shall call the API Det\_ReportRuntimeError() with the DDS\_E\_CRC\_CHECK\_FAILED runtime error code and discard the message.c*[\(FO\\_-](#page-15-9)*

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[3\]](#page-9-5) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

30 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

*[\(FO\\_RS\\_Dds\\_00010\)](#page-15-9)*

on those QoS policies).

*[RS\\_Dds\\_00010\)](#page-15-9)*

*[FO\\_RS\\_Dds\\_00010\)](#page-15-9)*

*[RS\\_Dds\\_00010\)](#page-15-9)*

BSW modules.

tion fault.c*[\(FO\\_RS\\_Dds\\_00010\)](#page-15-9)*

<span id="page-29-4"></span>**7.3 Error Classification**

the respective subsections below.

Classic Platform

<span id="page-30-1"></span>**[CP\_SWS\_Dds\_00772]**{DRAFT} **Definiton of development errors in module Dds** d

*Type of error Related error code Error value* Module not initialized DDS\_E\_UNINIT 0x00 Null pointer has been passed as an argument DDS\_E\_PARAM\_POINTER 0x02 Invalid Upper Layer PduId DDS\_E\_U\_PDUID\_INVALID 0x03 Invalid Lower Layer PduId DDS\_E\_L\_PDUID\_INVALID 0x04

<span id="page-30-3"></span>**[CP\_SWS\_Dds\_00773]**{DRAFT} **Definiton of runtime errors in module Dds** d

*Type of error Related error code Error value* Upper layer module request rejected DDS\_E\_U\_PDUID\_REJECTED 0x10 Lower layer notify ignored DDS\_E\_L\_PDUID\_IGNORED 0x11 CSM library error DDS\_E\_CSM\_LIBRARY\_ERROR 0x30 CSM check error DDS\_E\_CSM\_CHECK\_FAILED 0x40 CRC check failed DDS\_E\_CRC\_CHECK\_FAILED 0x41 Sample rejected DDS\_E\_SAMPLE\_REJECTED 0x42 Sample lost DDS\_E\_SAMPLE\_LOST 0x43 Timing constraints missed at receiver side DDS\_E\_RECEIVER\_TIMING\_MISSED 0x44 Timing constraints missed at sender side DDS\_E\_SENDER\_TIMING\_MISSED 0x45 Internal error DDS\_INTERNAL\_ERROR 0x46

c*[\(FO\\_RS\\_Dds\\_00005,](#page-15-10) [FO\\_RS\\_Dds\\_00009,](#page-15-8) [FO\\_RS\\_Dds\\_00010,](#page-15-9) [FO\\_RS\\_Dds\\_-](#page-15-7)*

31 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-30-0"></span>**7.3.1 Development Errors**

<span id="page-30-2"></span>**7.3.2 Runtime Errors**

*[00015,](#page-15-7) [FO\\_RS\\_Dds\\_00016\)](#page-16-3)*

<span id="page-30-4"></span>**7.3.3 Production Errors**

There are no production errors.

<span id="page-30-5"></span>**7.3.4 Extended Production Errors**

There are no extended production errors.

c*[\(FO\\_RS\\_Dds\\_00015,](#page-15-7) [FO\\_RS\\_Dds\\_00016\)](#page-16-3)*

Classic Platform

<span id="page-31-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

Csm Rte\_Csm\_Type.h Crypto\_OperationModeType

ComStack\_Types.h PduLengthType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

StbM.h StbM\_VirtualLocalTimeType

Std\_Types.h Std\_VersionInfoType

<span id="page-31-5"></span>**[CP\_SWS\_Dds\_00802]**{DRAFT} **Definition of datatype Dds\_ConfigType** d

<span id="page-31-6"></span>specific

32 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

*Description* This is the type of the data structure containing the initialization data for Dds.

*Comment* The content of the initialization data structure is implementation

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

implementation specific *Type* –

**Tags:** atp.Status=draft

c*[\(FO\\_RS\\_Dds\\_00007,](#page-15-6) [SRS\\_BSW\\_00405\)](#page-16-4)*

<span id="page-31-2"></span>**[CP\_SWS\_Dds\_00801]**{DRAFT} **Definition of imported datatypes of module Dds**

<span id="page-31-1"></span>**8.1 Imported types**

d

StbM

ComStack\_Types

c*[\(FO\\_RS\\_Dds\\_00007\)](#page-15-6)*

<span id="page-31-3"></span>**8.2 Type definitions**

<span id="page-31-4"></span>**8.2.1 Dds\_ConfigType**

*Kind* Structure

*Available via* Dds.h

*Elements*

*Name* Dds\_ConfigType (draft)

Classic Platform

<span id="page-32-0"></span>**8.3 Function definitions**

*Service Name* Dds\_Init (draft) *Syntax* void Dds\_Init (

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dds.h

<span id="page-32-6"></span>**8.3.2 Dds\_GetVersionInfo**

*Service ID [hex]* 0x01

*Sync/Async* Synchronous *Reentrancy* Reentrant

*[\(SRS\\_BSW\\_00101\)](#page-16-5)*

)

<span id="page-32-1"></span>**8.3.1 Dds\_Init**

This is a list of functions provided for upper layer modules.

<span id="page-32-2"></span>**[CP\_SWS\_Dds\_00810]**{DRAFT} **Definition of API function Dds\_Init** d

*Parameters (in)* Dds\_ConfigPtr Pointer to a selected configuration structure

*Description* This service initializes interfaces and variables of the AUTOSAR Dds layer.

<span id="page-32-3"></span>**[CP\_SWS\_Dds\_00811]**{DRAFT} **Dds\_Init behaviour** dThe function Dds\_Init shall initialize all module-related variables and constants according to the configuration.c

<span id="page-32-4"></span>**[CP\_SWS\_Dds\_00812]**{DRAFT} **Dds\_Init - Entity state** dThe function Dds\_Init shall

<span id="page-32-5"></span>**[CP\_SWS\_Dds\_00813]**{DRAFT} **Dds\_Init - Queue state** dThe function Dds\_Init shall

<span id="page-32-7"></span>**[CP\_SWS\_Dds\_00820]**{DRAFT} **Definition of API function Dds\_GetVersionInfo** d

5

33 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Std\_VersionInfoType\* versioninfo

**Tags:** atp.Status=draft

c*[\(SRS\\_BSW\\_00405,](#page-16-4) [SRS\\_BSW\\_00101,](#page-16-5) [SRS\\_BSW\\_00414\)](#page-16-6)*

initialize all Entities to "enabled" state.c*[\(SRS\\_BSW\\_00101\)](#page-16-5)*

empty all internal queues.c*[\(SRS\\_BSW\\_00101\)](#page-16-5)*

*Service Name* Dds\_GetVersionInfo (draft) *Syntax* void Dds\_GetVersionInfo (

)

[const Dds\\_ConfigType\\*](#page-31-6) Dds\_ConfigPtr

Classic Platform

4

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

c*[\(SRS\\_BSW\\_00402,](#page-16-7) [SRS\\_BSW\\_00407,](#page-16-8) [SRS\\_BSW\\_00411,](#page-16-9) [SRS\\_BSW\\_00374,](#page-16-10)*

<span id="page-33-0"></span>**[CP\_SWS\_Dds\_00821]**{DRAFT} **Dds\_GetVersion - Null VersionInfoPtr** dIf development error detection for the Dds module is enabled, then the function Dds\_GetVersionInfo shall check whether the parameter VersioninfoPtr is a NULL pointer (NULL\_PTR). If VersioninfoPtr is a NULL pointer, then the function Dds\_GetVersionInfo shall raise the development error DDS\_E\_PARAM\_POINTER.c

<span id="page-33-2"></span>**[CP\_SWS\_Dds\_00831]**{DRAFT} **Definition of API function Dds\_Transmit** d

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

c*[\(SRS\\_BSW\\_00402,](#page-16-7) [SRS\\_BSW\\_00407,](#page-16-8) [SRS\\_BSW\\_00411,](#page-16-9) [SRS\\_BSW\\_00374,](#page-16-10)*

<span id="page-33-3"></span>**[CP\_SWS\_Dds\_00852]**{DRAFT} **Dds\_Transmit - Error conditions** dThe function Dds\_Transmit shall call the Det\_ReportError, if development error detection is enabled

34 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* Dds.h

*[\(SRS\\_BSW\\_00003\)](#page-16-12)*

<span id="page-33-1"></span>**8.3.3 Dds\_Transmit**

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dds.h

*Sync/Async* Synchronous

*Service Name* Dds\_Transmit (draft)

*Syntax* Std\_ReturnType Dds\_Transmit (

)

*Description* Request for transmitting a message.

**Tags:** atp.Status=draft

*[SRS\\_BSW\\_00379,](#page-16-11) [SRS\\_BSW\\_00003,](#page-16-12) [SRS\\_BSW\\_00318\)](#page-16-13)*

and if function call has failed because of the following reasons:

• Dds module is not initialized (DDS\_E\_UNINIT)

PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

*[SRS\\_BSW\\_00379,](#page-16-11) [SRS\\_BSW\\_00003,](#page-16-12) [SRS\\_BSW\\_00318\)](#page-16-13)*

Classic Platform

• PduInfoPtr equals NULL\_PTR (DDS\_E\_PARAM\_POINTER).

<span id="page-34-0"></span>**[CP\_SWS\_Dds\_00854]**{DRAFT} **Dds\_Transmit - DDS\_E\_U\_PDUID\_REJECTED** dIf upper layer module transmission request cannot be accepted or the proper transmission queue is full, Dds\_Transmit shall call the API Det\_ReportRuntimeError with the

<span id="page-34-1"></span>**[CP\_SWS\_Dds\_00855]**{DRAFT} **Dds\_Transmit - E\_OK** dIf upper layer module transmission request can be accepted, Dds\_Transmit shall store the transmission upper layer PDU into the proper transmission queue, update the queue offset which indicates

<span id="page-34-4"></span>**[CP\_SWS\_Dds\_00841]**{DRAFT} **Definition of callback function Dds\_RxIndication**

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

35 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

to a buffer (SduDataPtr) containing the PDU, and the MetaData

runtime error code DDS\_E\_U\_PDUID\_REJECTED and then return E\_NOT\_OK.

• Invalid upper layer TxPduId (DDS\_E\_U\_PDUID\_INVALID).

where to store new PDUs and return E\_OK.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

<span id="page-34-2"></span>**8.4 Callback notifications**

*Service Name* Dds\_RxIndication (draft) *Syntax* void Dds\_RxIndication (

)

<span id="page-34-3"></span>**8.4.1 Dds\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dds.h

c*[\(FO\\_RS\\_Dds\\_00016\)](#page-16-3)*

*Sync/Async* Synchronous

d

This is a list of functions provided for other modules.

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Description* Indication of a received PDU from the PDU Router interface module.

*Parameters (in)* RxPduId ID of the received PDU.

**Tags:** atp.Status=draft

const PduInfoType\* PduInfoPtr

Classic Platform

<span id="page-35-0"></span>**[CP\_SWS\_Dds\_00861]**{DRAFT} **Dds\_RxIndication - Error conditions** dThe function Dds\_RxIndication shall call the Det\_ReportError, if development error detection is

<span id="page-35-1"></span>**[CP\_SWS\_Dds\_00862]**{DRAFT} **Dds\_RxIndication - DDS\_E\_L\_PDUID\_IGNORED** dIf the reception lower layer PDU cannot be accepted or the proper internal queue is full, Dds\_RxIndication shall call the API Det\_ReportRuntimeError with the runtime error

<span id="page-35-2"></span>**[CP\_SWS\_Dds\_00863]**{DRAFT} **Dds\_RxIndication - OK condition** dIf the reception lower layer PDU can be accepted, the Dds\_RxIndication shall store this PDU into the

<span id="page-35-4"></span>**[CP\_SWS\_Dds\_00843]**{DRAFT} **Definition of callback function Dds\_TxConfirma-**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The PDU Router interface module confirms the transmission of a PDU, or the failure to transmit

<span id="page-35-5"></span>**[CP\_SWS\_Dds\_00871]**{DRAFT}**Dds\_TxConfirmation - Error conditions** dThe function Dds\_TxConfirmation() shall call the Det\_ReportError(), if development error detec-

36 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

tion is enabled and if function call has failed because of the following reasons:

enabled and if function call has failed because of the following reasons:

• PduInfoPtr equals NULL\_PTR (DDS\_E\_PARAM\_POINTER).

code DDS\_E\_L\_PDUID\_IGNORED and return.c*[\(FO\\_RS\\_Dds\\_00016\)](#page-16-3)*

• Invalid lower layer RxPduId (DDS\_E\_L\_PDUID\_INVALID).

• Dds module is not initialized (DDS\_E\_UNINIT)

proper internal queue and return.c*[\(FO\\_RS\\_Dds\\_00016\)](#page-16-3)*

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

c*[\(FO\\_RS\\_Dds\\_00016\)](#page-16-3)*

<span id="page-35-3"></span>**8.4.2 Dds\_TxConfirmation**

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dds.h

c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

*Sync/Async* Synchronous

*Service Name* Dds\_TxConfirmation (draft) *Syntax* void Dds\_TxConfirmation (

)

a PDU.

**Tags:** atp.Status=draft

• Dds module is not initialized (DDS\_E\_UNINIT)

**tion** d

Classic Platform

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

• Invalid lower layer TxPduId (DDS\_E\_L\_PDUID\_INVALID).

input parameters and return.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

*Syntax* Std\_ReturnType Dds\_TriggerTransmit (

**Tags:** atp.Status=draft

• Dds module is not initialized (DDS\_E\_UNINIT)

• PduInfoPtr equals NULL\_PTR (DDS\_E\_PARAM\_POINTER).

• Invalid lower layer TxPduId (DDS\_E\_L\_PDUID\_INVALID).

PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

<span id="page-36-3"></span>**[CP\_SWS\_Dds\_00881]**{DRAFT} **Dds\_TriggerTransmit - Error conditions** dThe function Dds\_TriggerTransmit() shall call the Det\_ReportError(), if development error detection is enabled and if function call has failed because of the following reasons:

37 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

<span id="page-36-0"></span>**[CP\_SWS\_Dds\_00872]**{DRAFT} **Dds\_TxConfirmation behaviour** dDds\_TxConfirmation shall call the API PduR\_DdsTxConfirmation with the same

<span id="page-36-2"></span>**[CP\_SWS\_Dds\_00835]**{DRAFT} **Definition of callback function Dds\_TriggerTrans-**

c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

<span id="page-36-1"></span>**8.4.3 Dds\_TriggerTransmit**

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* Dds.h

c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

*Sync/Async* Synchronous

*Service Name* Dds\_TriggerTransmit (draft)

)

**mit** d

Classic Platform

<span id="page-37-0"></span>**[CP\_SWS\_Dds\_00882]**{DRAFT} **Dds\_TriggerTransmit behaviour** dWithin the function Dds\_TriggerTransmit(), the Dds BSW shall copy the contents of its PDU transmit buffer to the PDU buffer given by PduInfoPtr->SduDataPtr and update PduInfoPtr-

<span id="page-37-1"></span>**[CP\_SWS\_Dds\_00883]**{DRAFT} **Dds\_TriggerTransmit - Error conditions** dIf another Dds\_TriggerTransmit() request on the same PduId is not yet completed, the function Dds\_TriggerTransmit() shall call the Det\_ReportRuntimeError() with the code

<span id="page-37-2"></span>**[CP\_SWS\_Dds\_CONSTR\_00884]**{DRAFT} **Dds\_TriggerTransmit limitation** dThe validation of the Dds configuration shall consider the LdCom configuration. If any PDU belonging to Dds BSW has a non NULL value for LdComTxTriggerTransmit, the con-

**Rationale**: The Dds\_TriggerTransmit function can be called only by lower-layer mod-

Following functions are called directly by Basic Software Scheduler. They have no

<span id="page-37-5"></span>**[CP\_SWS\_Dds\_00823]**{DRAFT} **Definition of scheduled function Dds\_MainFunc-**

<span id="page-37-6"></span>**[CP\_SWS\_Dds\_00826]**{DRAFT} **Dds\_MainFunction\_Rx - Error conditions** dIf, during processing of the Dds\_MainFunction\_Rx() any error or violation occurred, the Dds\_MainFunction\_Rx shall call the Det\_ReportRuntimeError() with the DDS\_INTERNAL\_ERROR code, drop received data and return.c*[\(FO\\_RS\\_Dds\\_00016\)](#page-16-3)*

<span id="page-37-7"></span>**[CP\_SWS\_Dds\_00827]**{DRAFT} **Dds\_MainFunction\_Rx - OK conditions** dIf, during processing of the Dds\_MainFunction\_Rx(), everything is ok, the Dds\_MainFunction\_Rx shall find the proper readers to manage the reception of

38 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

return value and no parameter. All functions shall be non-reentrant

*Description* Scheduled function of the Dds module for reception purpose

c*[\(SRS\\_BSW\\_00424,](#page-16-14) [SRS\\_BSW\\_00433,](#page-16-15) [SRS\\_BSW\\_00373\)](#page-16-16)*

**Tags:** atp.Status=draft

>SduLength with length of the copied data accordingly.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

DDS\_E\_L\_PDUID\_IGNORED.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

figuration shall be rejected as invalid.

<span id="page-37-3"></span>**8.5 Scheduled functions**

<span id="page-37-4"></span>**8.5.1 Dds\_MainFunction\_Rx**

*Service ID [hex]* 0x10

*Available via* SchM\_Dds.h

*Service Name* Dds\_MainFunction\_Rx (draft) *Syntax* void Dds\_MainFunction\_Rx ( void )

**tion\_Rx** d

ule.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

Classic Platform

data and shall call the API PduR\_SoAdRxIndication with the resulting upper layer PDU

Into the Dds\_MainFunction\_Tx function all the DDS Middleware processing for trasmission shall be performed. Internal DDS processing is out of the scope of the SWS: it is vendor-specific (as soon as the implementation is compliant with DDS OMG Specification ([\[1\]](#page-9-3)). In the following section there are requirements needed to specify AUTOSAR

<span id="page-38-1"></span>**[CP\_SWS\_Dds\_00824]**{DRAFT} **Definition of scheduled function Dds\_MainFunc-**

<span id="page-38-2"></span>**[CP\_SWS\_Dds\_00829]**{DRAFT} **Dds\_MainFunction\_Tx - Error conditions** dIf, during processing of the Dds\_MainFunction\_Tx() any error or violation occurred, the Dds\_MainFunction\_Tx shall call the Det\_ReportRuntimeError() with the DDS\_INTERNAL\_ERROR code, shall call the PduR\_DdsTxConfirmation with result =

<span id="page-38-3"></span>**[CP\_SWS\_Dds\_00830]**{DRAFT} **Dds\_MainFunction\_Tx - OK conditions** dIf, during processing of the Dds\_MainFunction\_Tx(), everything is ok, the Dds\_MainFunction\_Tx shall find the proper writers to manage the transmission of data and shall call the API PduR\_DdsTransmit with the resulting lower layer PDU as input parameter.c*[\(FO\\_RS\\_-](#page-15-7)*

39 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

as input parameter.c*[\(FO\\_RS\\_Dds\\_00016\)](#page-16-3)*

*Service Name* Dds\_MainFunction\_Tx (draft) *Syntax* void Dds\_MainFunction\_Tx ( void )

*Description* Scheduled function of the Dds module for transmission purpose

**Tags:** atp.Status=draft

c*[\(SRS\\_BSW\\_00424,](#page-16-14) [SRS\\_BSW\\_00433,](#page-16-15) [SRS\\_BSW\\_00373\)](#page-16-16)*

E\_NOT\_OK, shall drop received data and return.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-15-7)*

In this chapter all interfaces required from other modules are listed.

*Service ID [hex]* 0x11

*Available via* SchM\_Dds.h

<span id="page-38-4"></span>**8.6 Expected interfaces**

<span id="page-38-0"></span>**8.5.2 Dds\_MainFunction\_Tx**

APIs.

**tion\_Tx** d

*[Dds\\_00015\)](#page-15-7)*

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

<span id="page-39-1"></span>**[CP\_SWS\_Dds\_00832]**{DRAFT} **Definition of mandatory interfaces in module Dds**

Det\_ReportError Det.h Service to report development errors.

PduR\_DdsTransmit (draft) PduR\_Dds.h Requests transmission of a PDU.

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

PduR\_DdsRxIndication (draft) PduR\_Dds.h Indication of a received PDU from a lower layer

PduR\_DdsTxConfirmation (draft) PduR\_Dds.h The lower layer communication interface module

c*[\(FO\\_RS\\_Dds\\_00005,](#page-15-10) [FO\\_RS\\_Dds\\_00009,](#page-15-8) [FO\\_RS\\_Dds\\_00010,](#page-15-9) [FO\\_RS\\_Dds\\_-](#page-15-7)*

<span id="page-39-3"></span>**[CP\_SWS\_Dds\_00833]**{DRAFT} **Definition of optional interfaces in module Dds** d

Crc\_CalculateCRC32 Crc.h This service makes a CRC32 calculation on Crc\_

Crc\_CalculateCRC64 Crc.h This service makes a CRC64 calculation on Crc\_

Csm\_MacGenerate Csm.h Uses the given data to perform a MAC generation

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is

StbM\_GetCurrentTime StbM.h Returns a time tuple (Local time, Global time and

40 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

c*[\(FO\\_RS\\_Dds\\_00005,](#page-15-10) [FO\\_RS\\_Dds\\_00009,](#page-15-8) [FO\\_RS\\_Dds\\_00010\)](#page-15-9)*

*API Function Header File Description*

*API Function Header File Description*

<span id="page-39-0"></span>**8.6.1 Mandatory interfaces**

*[00015,](#page-15-7) [FO\\_RS\\_Dds\\_00016\)](#page-16-3)*

<span id="page-39-2"></span>**8.6.2 Optional interfaces**

<span id="page-39-4"></span>**8.6.3 Configurable interfaces**

None.

d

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

41 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-40-0"></span>**9 Sequence diagrams**

<span id="page-40-2"></span>**9.1.1 Dds message transmission**

LdCom\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

«module» LdCom

<span id="page-40-1"></span>**9.1 Transmission**

«module» Rte

alt Publish data

Classic Platform

«module» SoAd

«module» Dds

PduR\_SoAdTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_DdsTxConfirmation(PduIdType, Std\_ReturnType) Dds\_TxConfirmation(PduIdType, Std\_ReturnType)

> «module» Dds

PduR\_DdsRxIndication(PduIdType, const PduInfoType\*)

Dds\_RxIndication(PduIdType, const PduInfoType\*)

PduR\_SoAdRxIndication(PduIdType, const PduInfoType\*)

«module» PduR

**Figure 9.2: Dds transmission confirmation path**

«module» PduR

alt Dds\_MainFunction\_Rx event

**Figure 9.3: Dds reception path**

42 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

alt

LdCom\_RxIndication(PduIdType, const PduInfoType\*)

<span id="page-41-0"></span>**9.1.2 Dds message transmission confirmation**

Rte\_LdComCbkTxConfirmation\_<sn>(Std\_ReturnType)

<span id="page-41-2"></span>**9.2.1 Dds received indication event**

Rte\_LdComCbkRxIndication\_<sn>(const PduInfoType\*)

«module» LdCom

«module» Rte

<span id="page-41-1"></span>**9.2 Reception**

«module» Rte

alt Callback

«module» LdCom

> LdCom\_TxConfirmation (PduIdType, Std\_ReturnType)

Classic Platform

«module» SoAd

«module» SoAd

 

 

-

<span id="page-42-0"></span>**10 Configuration specification**

<span id="page-42-1"></span>**10.1 How to read this chapter**

**SWS Item [ECUC\_Dds\_00001]**

**Description** Configuration of the Dds module.

**Container Name Multiplicity Scope / Dependency**

In the picture below, the UML diagram of Dds BSW is shown:

**Module Name** Dds

**Post-Build Variant Support** true

SWS\_BSWGeneral.

<span id="page-42-3"></span>**10.2.1 Dds**

**Included Containers**

Dds.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-42-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-42-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

intend to leave Chapter [10.1](#page-42-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-112-0) specifies published information of the module Dds.

<span id="page-42-2"></span>**10.2 Containers and configuration parameters**

The following chapters summarize all configuration parameters.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[DdsConfig](#page-45-1) 1 This container contains the configuration parameters and sub

[DdsGeneral](#page-43-1) 1 This container lists the general configuration parameters for the Dds module.

43 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-42-4"></span>containers of the AUTOSAR Dds module.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Classic Platform

DdsGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

+container

**Figure 10.1: Dds model**

**Description** This container lists the general configuration parameters for the Dds module.

<span id="page-43-1"></span>**Tags:** atp.Status=draft

**Description** Switches the development error detection and notification on or off.

**Tags:** atp.Status=draft

Function\_Rx.

**Tags:** atp.Status=draft

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** This parameter defines the cycle time in seconds of the periodic call of the Dds\_Main

5

44 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Pre-compile time** X All Variants

DdsConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

Dds: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-43-0"></span>**10.2.2 Dds General**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DdsGeneral](#page-43-1)

**Multiplicity** 1

**Range** ]0 .. INF[ **Default value** –

**SWS Item [ECUC\_Dds\_00004] Parameter Name** DdsMainRxFunctionPeriod

**Type** EcucFloatParamDef

**SWS Item [ECUC\_Dds\_00002]**

**SWS Item [ECUC\_Dds\_00003] Parameter Name** DdsDevErrorDetect **Parent Container** [DdsGeneral](#page-43-1)

**Type** EcucBooleanParamDef

**Container Name** DdsGeneral **Parent Container** [Dds](#page-42-4)

Classic Platform

4

**Link time** –

**Post-build time** –

**Description** This parameter defines the cycle time in seconds of the periodic call of the Dds\_Main

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

45 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Function\_Tx.

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DdsGeneral](#page-43-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DdsGeneral](#page-43-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Dds\_00128]**

**Parameter Name** DdsSynchronizedTimeBaseRef

**Description** Reference to a StbM Synchronized Time Base.

**Tags:** atp.Status=draft

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**SWS Item [ECUC\_Dds\_00127] Parameter Name** DdsMainTxFunctionPeriod

**Type** EcucFloatParamDef

**Value Configuration Class**

Classic Platform

DdsGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-45-0"></span>**10.2.3 Dds Config**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Dds\_00005]**

**Container Name** DdsConfig **Parent Container** [Dds](#page-42-4)

+container

Dds: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> DdsDevErrorDetect: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

DdsMainRxFunctionPeriod: EcucFloatParamDef

DdsMainTxFunctionPeriod: EcucFloatParamDef

DdsSynchronizedTimeBaseRef: EcucReferenceDef

requiresSymbolicNameValue = true

**Figure 10.2: Dds General**

lowerMultiplicity = 0 upperMultiplicity = 1

**Description** This container contains the configuration parameters and sub containers of the

[DdsAppDataRxPduCollection](#page-49-0) 0..1 Collection of upper layer Rx PDUs towards the application layer.

[DdsAppDataTxPduCollection](#page-47-0) 0..1 Collection of upper layer Tx PDUs towards the application layer.

5

46 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-45-1"></span>AUTOSAR Dds module. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1 Classic Platform

AUTOSAR CP R23-11

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMSynchronizedTimeBaseIdentifier: EcucIntegerParamDef

symbolicNameValue = true

+parameter

min = 0 max = 65535

+destination

4

DdsAppDataTxPduCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsDomainParticipantCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsRxQueueCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsTxQueueCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsAppDataRxPduCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: Dds Config**

The [DdsAppDataTxPduCollection](#page-47-0) and [DdsAppDataRxPduCollection](#page-49-0) containers model the pool of all the upper layer PDUs (respectively Tx and Rx) used for interaction between application layers and the Dds module. They are used just to have a unique definition points for all the upper layer PDUs (they are simply containers of

47 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

[DdsRxQueueCollection](#page-50-1) 0..1 Collection of Rx queues.

[DdsTxQueueCollection](#page-54-0) 0..1 Collection of Tx queues.

+subContainer

+subContainer

+subContainer

+subContainer

<span id="page-46-0"></span>**10.2.3.1 DdsAppDataPduCollection**

containers).

+subContainer

[DdsDomainParticipantCollection](#page-58-1) 0..1 Collection of DDS Domain Participants.

**Included Containers**

Dds: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

DdsConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

Classic Platform

AUTOSAR CP R23-11

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

DdsRxQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DdsTxQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DdsAppDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsAppDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

In the picture below, the UML diagram of [DdsAppDataTxPduCollection](#page-47-0) and

DdsAppDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsAppDataTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+reference

**Description** Collection of upper layer Tx PDUs towards the application layer. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

[DdsAppDataTxPdu](#page-48-0) 0..65535 The upper layer PDU used to transmit data from Application to DDS itself.

48 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

DdsAppDataRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsAppDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

**Figure 10.4: Dds Upper layer Pdus**

<span id="page-47-0"></span>**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

[DdsAppDataRxPduCollection](#page-49-0) is shown:

+subContainer

+subContainer

**10.2.3.1.1 DdsAppDataTxPduCollection**

**SWS Item [ECUC\_Dds\_00131]**

**Parent Container** [DdsConfig](#page-45-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**Container Name** DdsAppDataTxPduCollection

**Container Name Multiplicity Scope / Dependency**

DdsConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsAppDataRxPduCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

DdsAppDataTxPduCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Classic Platform

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

DdsAppDataRxPduId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 65535

DdsAppDataTxPduId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 65535

+parameter

+destination

+destination

+parameter

**10.2.3.1.1.1 DdsAppDataTxPdu**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00134] Parameter Name** DdsAppDataTxPduRef **Parent Container** [DdsAppDataTxPdu](#page-48-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00132] Container Name** DdsAppDataTxPdu

**SWS Item [ECUC\_Dds\_00133] Parameter Name** DdsAppDataTxPduId **Parent Container** [DdsAppDataTxPdu](#page-48-0) **Description** The current pdu local id.

**Parent Container** [DdsAppDataTxPduCollection](#page-47-0)

**Description** The upper layer PDU used to transmit data from Application to DDS itself.

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

<span id="page-48-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

**Link time** –

**Post-build time** –

49 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

This reference will be used by the Dds module to derive the PDU Id.

**Pre-compile time** X All Variants

Configuration Specification.

**Tags:** atp.Status=draft

Classic Platform

**10.2.3.1.2 DdsAppDataRxPduCollection**

**SWS Item [ECUC\_Dds\_00178]**

**Parent Container** [DdsConfig](#page-45-1)

**10.2.3.1.2.1 DdsAppDataRxPdu**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Range** 0 .. 65535

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00135] Container Name** DdsAppDataRxPdu

**SWS Item [ECUC\_Dds\_00136] Parameter Name** DdsAppDataRxPduId **Parent Container** [DdsAppDataRxPdu](#page-49-1) **Description** The current pdu local id.

**Parent Container** [DdsAppDataRxPduCollection](#page-49-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**Container Name** DdsAppDataRxPduCollection

**Container Name Multiplicity Scope / Dependency**

**Description** Collection of upper layer Rx PDUs towards the application layer. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

[DdsAppDataRxPdu](#page-49-1) 0..65535 The upper layer PDU used to send received data from DDS to Application.

**Description** The upper layer PDU used to send received data from DDS to Application.

**Link time** –

<span id="page-49-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

5

50 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-49-0"></span>**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Classic Platform

4

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

**Link time** –

**Post-build time** –

The [DdsTxQueueCollection](#page-54-0) and [DdsRxQueueCollection](#page-50-1) containers model the

• [DdsRtpsDataRxPdu](#page-64-0)s or [DdsRtpsMulticastDataRxPdu](#page-68-0)s from PduR (as

There are used just to have a unique definition points for all the queues (they are simply

<span id="page-50-1"></span>5

51 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

The [DdsRxQueueCollection](#page-50-1) container is used to collect [DdsRxQueue](#page-52-0)s.

**Tags:** atp.Status=draft

This reference will be used by the Dds module to derive the PDU Id.

**Pre-compile time** X All Variants

Configuration Specification.

**Tags:** atp.Status=draft

**Post-build time** –

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**SWS Item [ECUC\_Dds\_00137] Parameter Name** DdsAppDataRxPduRef **Parent Container** [DdsAppDataRxPdu](#page-49-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-50-0"></span>**10.2.3.2 DdsQueueCollection**

lower) to DDS.

containers of containers).

**10.2.3.2.1 DdsRxQueueCollection**

**Parent Container** [DdsConfig](#page-45-1)

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Dds\_00180] Container Name** DdsRxQueueCollection

**Description** Collection of Rx queues.

pool of all the queue used respectively to store:

• [DdsAppDataTxPdu](#page-48-0)s from PduR (as upper) to DDS

Classic Platform

One single queue can be used to save one or more DdsRtps

4

**Link time** –

**Post-build time** –

[DdsRxQueue](#page-52-0) 1..65535 The queue used to save DdsRtpsDataRxPdus from PduR (as

The [DdsRxQueue](#page-52-0) contaniner models the queues used to store [DdsRtpsDataRxPdu](#page-64-0)s

**Note:** One single queue can be used to save one or more [DdsRtpsDataRxPdu](#page-64-0)s or

The processing of those queues is up to DDS middleware, according its own internal

52 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

or [DdsRtpsMulticastDataRxPdu](#page-68-0)s from PduR (as lower) to DDS.

In the picture below, the UML diagram of [DdsRxQueue](#page-52-0) template is shown:

policies (QoS policies, DdsDataReaders subscribed etc.).

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**10.2.3.2.1.1 DdsRxQueue**

[DdsRtpsMulticastDataRxPdu](#page-68-0).

**Configuration Parameters**

**Included Containers**

**Pre-compile time** X All Variants

lower) to DDS.

DataRxPdus.

**Tags:** atp.Status=draft

Classic Platform

FIFO: EcucEnumerationLiteralDef

LIFO: EcucEnumerationLiteralDef

+literal

+literal

+destination

+destination

+literal

VENDOR\_SPECIFIC: EcucEnumerationLiteralDef

> DdsRtpsMulticastDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> DdsRtpsDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsRxQueueSize: EcucIntegerParamDef

DdsQueueAlgorithm: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> DdsRxQueuePeriod: EcucFloatParamDef

DdsRxQueueUnicastPduRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsRxQueueMulticastPduRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 65535

<span id="page-52-0"></span>**Figure 10.5: DdsRxQueue**

One single queue can be used to save one or more DdsRtpsDataRxPdus.

**Pre-compile time** X All Variants

**Description** The queue used to save DdsRtpsDataRxPdus from PduR (as lower) to DDS.

**Link time** –

**Post-build time** –

5

53 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Tags:** atp.Status=draft

min = 0 max = 65.534

min = 0 max = 65535

+parameter

+parameter

+parameter

+reference

**SWS Item [ECUC\_Dds\_00167] Container Name** DdsRxQueue

**Parent Container** [DdsRxQueueCollection](#page-50-1)

**SWS Item [ECUC\_Dds\_00170] Parameter Name** DdsQueueAlgorithm **Parent Container** [DdsRxQueue](#page-52-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

+reference

DdsRxQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+subContainer

DdsRxQueueCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Classic Platform

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

FIFO FIFO

LIFO LIFO

**Link time** –

**Post-build time** –

VENDOR\_SPECIFIC VENDOR\_SPECIFIC

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

54 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Link time** –

**Post-build time** –

**Description** Single queue scheduling algorithm

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00168] Parameter Name** DdsRxQueueSize **Parent Container** [DdsRxQueue](#page-52-0) **Description** Queue size in bytes

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00169] Parameter Name** DdsRxQueuePeriod **Parent Container** [DdsRxQueue](#page-52-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Description** Scheduling period of the single queue.

Time given in seconds. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Value Configuration Class**

**Range**

**Tags:** atp.Status=draft

Classic Platform

**SWS Item [ECUC\_Dds\_00172]**

**Parent Container** [DdsRxQueue](#page-52-0)

**Multiplicity** 0..65535

**Scope / Dependency** scope: ECU

**Parent Container** [DdsRxQueue](#page-52-0)

**Multiplicity** 0..65535

**Scope / Dependency** scope: ECU

**10.2.3.2.2 DdsTxQueueCollection**

**Parent Container** [DdsConfig](#page-45-1)

**SWS Item [ECUC\_Dds\_00181] Container Name** DdsTxQueueCollection

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Dds\_00171] Parameter Name** DdsRxQueueUnicastPduRef

**Type** Reference to [DdsRtpsDataRxPdu](#page-64-0)

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** DdsRxQueueMulticastPduRef

**Type** Reference to [DdsRtpsMulticastDataRxPdu](#page-68-0)

**Description** Reference to a reception multicast lower layer PDU to be stored in the given queue.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a reception unicast lower layer Pdu to be stored in the given queue.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

The [DdsTxQueueCollection](#page-54-0) container is used to collect [DdsTxQueue](#page-56-0)s.

<span id="page-54-0"></span>5

55 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

Classic Platform

One single queue can be used to save one or more DdsAppData

4

**Link time** –

**Post-build time** –

[DdsTxQueue](#page-56-0) 1..65535 The queue used to save DdsAppDataTxPdus from PduR (as

**Pre-compile time** X All Variants

upper) to DDS.

**Tags:** atp.Status=draft

TxPdus.

The [DdsTxQueue](#page-56-0) contaniner models the queues used to save [DdsAppDataTxPdu](#page-48-0)s

**Note:** One single [DdsTxQueue](#page-56-0) can be used to save one or more [DdsAppDataTx-](#page-48-0)

The processing of those queues is up to DDS middleware, according its own internal

56 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

In the picture below, the UML diagram of [DdsTxQueue](#page-56-0) template is shown:

**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

policies (QoS policies, DdsDataWriters to be published etc.).

**Description** Collection of Tx queues.

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**10.2.3.2.2.1 DdsTxQueue**

from PduR (as upper) to DDS.

**Configuration Parameters**

**Included Containers**

[Pdu](#page-48-0)s.

Classic Platform

FIFO: EcucEnumerationLiteralDef

+literal

+literal

+literal

+destination

LIFO: EcucEnumerationLiteralDef

VENDOR\_SPECIFIC: EcucEnumerationLiteralDef

> DdsAppDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsTxQueueSize: EcucIntegerParamDef

DdsQueueAlgorithm: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> DdsTxQueuePeriod: EcucFloatParamDef

DdsTxQueuePduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 65535

<span id="page-56-0"></span>**Figure 10.6: DdsTxQueue**

One single queue can be used to save one or more DdsAppDataTxPdus.

**Pre-compile time** X All Variants

min = 0 max = 65.534

**Description** The queue used to save DdsAppDataTxPdus from PduR (as upper) to DDS.

**Link time** –

**Post-build time** –

5

57 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

+parameter

+parameter

+parameter

+reference

**SWS Item [ECUC\_Dds\_00173] Container Name** DdsTxQueue

**Parent Container** [DdsTxQueueCollection](#page-54-0)

**SWS Item [ECUC\_Dds\_00170] Parameter Name** DdsQueueAlgorithm **Parent Container** [DdsTxQueue](#page-56-0)

**Description** Single queue scheduling algorithm

**Type** EcucEnumerationParamDef

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Configuration Parameters**

min = 0 max = 65535

DdsTxQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+subContainer

DdsTxQueueCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Classic Platform

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4 FIFO FIFO

VENDOR\_SPECIFIC VENDOR\_SPECIFIC

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

58 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Link time** –

**Post-build time** –

LIFO LIFO

**Link time** –

**Post-build time** –

**Range**

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00176] Parameter Name** DdsTxQueuePduRef **Parent Container** [DdsTxQueue](#page-56-0)

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00174] Parameter Name** DdsTxQueueSize **Parent Container** [DdsTxQueue](#page-56-0) **Description** Queue size in bytes

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00175] Parameter Name** DdsTxQueuePeriod **Parent Container** [DdsTxQueue](#page-56-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Description** Scheduling period of the single queue.

Time given in seconds. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Value Configuration Class**

Classic Platform

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to a transmission upper layer PDU to be stored in the given queue.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

The [DdsDomainParticipantCollection](#page-58-1) container models the pool of all the [Dds-](#page-61-0)[DomainParticipant](#page-61-0). It is used just to have a unique definition points for all the

In the picture below, the UML diagram of [DdsDomainParticipantCollection](#page-58-1) con-

**Pre-compile time** X All Variants

same Domain Participant. **Tags:** atp.Status=draft

"Domain Participant" to which the current node belongs. One node can belong to more than one Domain Participant. One node can communicate only with other nodes belonging to the

**Link time** –

**Post-build time** –

[DdsDomainParticipant](#page-61-0) 1..65535 This container represents the configuration of one single

59 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[DdsDomainParticipant](#page-61-0)s (it is simply a container of containers).

<span id="page-58-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Multiplicity** 1..65535

**Scope / Dependency** scope: ECU

<span id="page-58-0"></span>**10.2.3.3 DdsDomainParticipantCollection**

**SWS Item [ECUC\_Dds\_00179]**

**Parent Container** [DdsConfig](#page-45-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**Container Name** DdsDomainParticipantCollection

**Description** Collection of DDS Domain Participants.

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

tainer is shown.

**Type** Reference to [DdsAppDataTxPdu](#page-48-0)

Classic Platform

In the picture below, the UML diagram of [DdsDomainParticipant](#page-61-0) container is

60 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**10.2.3.3.1 DdsDomainParticipant**

shown.

Classic Platform

+subContainer

DdsDomainParticipantQoS: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsDomainId: EcucIntegerParamDef

DdsDomainParticipantId: EcucIntegerParamDef

min = 0 max = 65535

min = 0 max = 65535

DdsDomainParticipantCryptoInfo: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsPublisher: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+subContainer +subContainer

DdsSubscriber: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsTopic: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 65535

DdsDomainParticipantUnicastRtpsPduCollection: EcucParamConfContainerDef

DdsRemoteDomainParticipantCollection: EcucParamConfContainerDef

**Figure 10.7: Dds Domain Participant**

61 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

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

AUTOSAR CP R23-11

DdsDataWriter: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

DdsDataReader: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

+subContainer

+subContainer

**SWS Item [ECUC\_Dds\_00012] Container Name** DdsDomainParticipant

**SWS Item [ECUC\_Dds\_00138] Parameter Name** DdsDomainId **Parent Container** [DdsDomainParticipant](#page-61-0)

**Type** EcucIntegerParamDef

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00014] Parameter Name** DdsDomainParticipantId **Parent Container** [DdsDomainParticipant](#page-61-0)

**Type** EcucIntegerParamDef

**Description** Identifier of a Dds Domain Participant.

**Tags:** atp.Status=draft

**Configuration Parameters**

**Parent Container** [DdsDomainParticipantCollection](#page-58-1)

Participant.

**Tags:** atp.Status=draft

**Description** The ID of the Domain to which this DDS node belongs. **Tags:** atp.Status=draft

**Description** This container represents the configuration of one single "Domain Participant" to which

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: inter-ECU - this value shall be shared between configurations.

**Link time** –

**Post-build time** –

62 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Only entities that belong to the same domain participant can communicate each other.

**Link time** –

**Post-build time** –

<span id="page-61-0"></span>the current node belongs. One node can belong to more than one Domain Participant. One node can communicate only with other nodes belonging to the same Domain

Classic Platform

**Included Containers**

[DdsDomainParticipantMulticast](#page-66-0)

[DdsDomainParticipantUnicastRtps](#page-63-0)

[DdsRemoteDomainParticipant](#page-88-0)

is simply a container of containers).

[RtpsPduCollection](#page-66-0)

[PduCollection](#page-63-0)

[Collection](#page-88-0)

**Container Name Multiplicity Scope / Dependency**

[DdsDataReceiver](#page-72-0) 0..65535 Container useful to usability: it defines a DDS DataReader linked

[DdsDataSender](#page-71-0) 0..65535 Container useful to usability: it defines a DDS DataWriter linked

[DdsDomainParticipantCryptoInfo](#page-70-0) 0..1 This container contains the configuration of the Crypto service to

supported.

layers.

[DdsDomainParticipantQoS](#page-69-1) 0..1 This container represents the configuration of QoS supported by

layers.

[DdsPublisher](#page-73-0) 0..65535 This container represents the configuration of one Publisher.

[DdsSubscriber](#page-79-0) 0..65535 This container represents the configuration of a Subscriber.

[DdsTopic](#page-84-0) 0..65535 This container represents the configuration of one Topic.

The [DdsDomainParticipantUnicastRtpsPduCollection](#page-63-0) container models the pool of all the unicast lower layer PDUs (both Tx and Rx) towards lower network layers.

It is used just to have a unique definition points for all the unicast lower layer PDUs (it

63 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**10.2.3.3.1.1 DdsDomainParticipantUnicastRtpsPduCollection**

to a Sender/ReceiverInterface.

to a Sender/ReceiverInterface.

be used by Entities belonging to this DomainParticipant. If it is not present, it means that not security mechanism is

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

0..65535 Collection of Remote Domain Participants. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

the Dds DomainParticipant. **Tags:** atp.Status=draft

0..1 The pool of multicast lower layer PDUs towards lower network

0..1 Collection of unicast lower layer PDUs towards lower network

Classic Platform

In the picture below, the UML diagram of [DdsDomainPar](#page-63-0)[ticipantUnicastRtpsPduCollection](#page-63-0) container is shown.

+subContainer

DdsRtpsDataTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

DdsRtpsDataRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsRtpsDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +parameter

+reference

**Figure 10.8: DdsDomainParticipantUnicastRtpsPduCollection**

**Pre-compile time** X All Variants

DdsRtpsDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DdsDomainParticipantUnicastRtpsPduCollection: EcucParamConfContainerDef

**SWS Item [ECUC\_Dds\_00143]**

**Parent Container** [DdsDomainParticipant](#page-61-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**DdsRtpsDataRxPdu**

**Included Containers**

**Container Name** DdsDomainParticipantUnicastRtpsPduCollection

**Container Name Multiplicity Scope / Dependency**

**Description** Collection of unicast lower layer PDUs towards lower network layers. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

[DdsRtpsDataRxPdu](#page-64-0) 0..1 The unicast reception lower layer pdu used to send data from the

[DdsRtpsDataTxPdu](#page-65-0) 0..65535 The unicast transmission lower layer pdu used to transmit data

64 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

lower network layer to DDS itself.

from DDS to lower network layer.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

Classic Platform

AUTOSAR CP R23-11

DdsRtpsDataTxPduId: EcucIntegerParamDef symbolicNameValue = true

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

DdsRtpsDataRxPduId: EcucIntegerParamDef symbolicNameValue = true

<span id="page-63-0"></span>min = 0 max = 65535

min = 0 max = 65535

+destination

+destination

+parameter

**SWS Item [ECUC\_Dds\_00148] Container Name** DdsRtpsDataRxPdu

**SWS Item [ECUC\_Dds\_00149] Parameter Name** DdsRtpsDataRxPduId **Parent Container** [DdsRtpsDataRxPdu](#page-64-0) **Description** The current pdu local id.

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**DdsRtpsDataTxPdu**

**Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00150] Parameter Name** DdsRtpsDataRxPduRef **Parent Container** [DdsRtpsDataRxPdu](#page-64-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Configuration Parameters**

**Parent Container** [DdsDomainParticipantUnicastRtpsPduCollection](#page-63-0)

<span id="page-64-0"></span>DDS itself.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

**Link time** –

**Post-build time** –

65 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

This reference will be used by the Dds module to derive the PDU Id.

**Pre-compile time** X All Variants

Configuration Specification.

**Tags:** atp.Status=draft

**Description** The unicast reception lower layer pdu used to send data from the lower network layer to

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

Classic Platform

**SWS Item [ECUC\_Dds\_00145] Container Name** DdsRtpsDataTxPdu

**SWS Item [ECUC\_Dds\_00146] Parameter Name** DdsRtpsDataTxPduId **Parent Container** [DdsRtpsDataTxPdu](#page-65-0) **Description** The current pdu local id

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00147] Parameter Name** DdsRtpsDataTxPduRef **Parent Container** [DdsRtpsDataTxPdu](#page-65-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Configuration Parameters**

**Parent Container** [DdsDomainParticipantUnicastRtpsPduCollection](#page-63-0)

<span id="page-65-0"></span>network layer.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

**Link time** –

**Post-build time** –

66 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

This reference will be used by the Dds module to derive the PDU Id.

**Pre-compile time** X All Variants

Configuration Specification.

**Tags:** atp.Status=draft

**Description** The unicast transmission lower layer pdu used to transmit data from DDS to lower

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

Classic Platform

**10.2.3.3.1.2 DdsDomainParticipantMulticastRtpsCollection**

(it is simply a container of containers).

layers.

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

> lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

DdsDomainParticipantMulticastRtpsPduCollection: EcucParamConfContainerDef

**SWS Item [ECUC\_Dds\_00144]**

**Parent Container** [DdsDomainParticipant](#page-61-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

The [DdsDomainParticipantMulticastRtpsPduCollection](#page-66-0) container models the pool of all the multicast lower layer PDUs (both Tx and Rx) towards lower network

It is used just to have a unique definition points for all the Multicast lower layer PDUs

In the picture below, the UML diagram of [DdsDomainPar](#page-66-0)[ticipantMulticastRtpsPduCollection](#page-66-0) container is shown.

+subContainer

+subContainer

**Description** The pool of multicast lower layer PDUs towards lower network layers.

**Link time** –

**Post-build time** –

67 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Tags:** atp.Status=draft

**Container Name** DdsDomainParticipantMulticastRtpsPduCollection

DdsRtpsMulticastDataTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

DdsRtpsMulticastDataRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsRtpsMulticastDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

**Figure 10.9: DdsDomainParticipantMulticastRtpsPduCollection**

**Pre-compile time** X All Variants

DdsRtpsMulticastDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Classic Platform

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

DdsRtpsMulticastDataRxPduId: EcucIntegerParamDef symbolicNameValue = true

> <span id="page-66-0"></span>min = 0 max = 65535

+parameter

+destination

+destination

+parameter

DdsRtpsMulticastDataTxPduId: EcucIntegerParamDef symbolicNameValue = true

> min = 0 max = 65535

**Included Containers**

**DdsRtpsMulticastDataTxPdu**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00153]**

**Type** Reference to Pdu

**Parameter Name** DdsRtpsMulticastDataTxPduRef **Parent Container** [DdsRtpsMulticastDataTxPdu](#page-67-0)

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00151] Container Name** DdsRtpsMulticastDataTxPdu

**SWS Item [ECUC\_Dds\_00152]**

**Parameter Name** DdsRtpsMulticastDataTxPduId **Parent Container** [DdsRtpsMulticastDataTxPdu](#page-67-0) **Description** The current pdu local id

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [DdsDomainParticipantMulticastRtpsPduCollection](#page-66-0)

network layer.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

5

68 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

This reference will be used by the Dds module to derive the PDU Id.

Configuration Specification.

**Tags:** atp.Status=draft

[DdsRtpsMulticastDataRxPdu](#page-68-0) 0..1 The multicast reception lower layer pdu used to send data from

[DdsRtpsMulticastDataTxPdu](#page-67-0) 0..1 The multicast lower layer transmission PDU used to transmit

**Description** The multicast lower layer transmission PDU used to transmit data from DDS to lower

**Link time** –

the lower network layer to DDS itself.

data from DDS to lower network layer.

**Tags:** atp.Status=draft

<span id="page-67-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

Classic Platform

4

**Description** The multicast reception lower layer pdu used to send data from the lower network layer

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00154] Container Name** DdsRtpsMulticastDataRxPdu

**SWS Item [ECUC\_Dds\_00155]**

**Parameter Name** DdsRtpsMulticastDataRxPduId **Parent Container** [DdsRtpsMulticastDataRxPdu](#page-68-0) **Description** The current pdu local id.

**Parent Container** [DdsDomainParticipantMulticastRtpsPduCollection](#page-66-0)

<span id="page-68-0"></span>to DDS itself.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

5

69 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

This reference will be used by the Dds module to derive the PDU Id.

Configuration Specification.

**Tags:** atp.Status=draft

**DdsRtpsMulticastDataRxPdu**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00156]**

**Type** Reference to Pdu

**Parameter Name** DdsRtpsMulticastDataRxPduRef **Parent Container** [DdsRtpsMulticastDataRxPdu](#page-68-0)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Pre-compile time** X All Variants

Classic Platform

4

**Link time** –

**Post-build time** –

**Description** This container represents the configuration of QoS supported by the Dds Domain

**Link time** –

**Post-build time** –

[DdsEntityFactory](#page-110-0) 0..1 If present, this container indicates that Dds ENTITY\_FACTORY

[DdsUserData](#page-92-0) 0..1 If present, this container indicates that Dds USER\_DATA QoS is

**DdsUserData** For description of this subcontainer, please refer to [paragraph](#page-91-2) [10.2.3.4.1](#page-91-2)

**DdsEntityFactory** For description of this subcontainer, please refer to [paragraph](#page-110-1)

In the picture below, the UML diagram of DdsDomainParticipantCryptoInfo container is

70 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

QoS is supported by this DomainParticipant.

supported by this DomainParticipant.

<span id="page-69-1"></span>Participant.

**Container Name Multiplicity Scope / Dependency**

<span id="page-69-0"></span>**10.2.3.3.1.4 DdsDomainParticipantCryptoInfo**

**Tags:** atp.Status=draft

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: ECU

**10.2.3.3.1.3 DdsDomainParticipantQoS**

**SWS Item [ECUC\_Dds\_00013] Container Name** DdsDomainParticipantQoS **Parent Container** [DdsDomainParticipant](#page-61-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

[10.2.3.4.20](#page-110-1)

shown

**Pre-compile time** X All Variants

Classic Platform

DdsDomainParticipantCsmAuthenticateJob: EcucReferenceDef

+reference +destination

DdsDomainParticipantCsmVerifyJob: EcucReferenceDef

**Figure 10.10: Dds DomainParticipant Crypto Info**

**Description** This container contains the configuration of the Crypto service to be used by Entities

If it is not present, it means that not security mechanism is supported.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

belonging to this DomainParticipant.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

71 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Tags:** atp.Status=draft

**Description** The reference to the CSM job to be used to authenticate data. **Tags:** atp.Status=draft

+reference +destination

lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-70-0"></span>lowerMultiplicity = 1 upperMultiplicity = 1

DdsDomainParticipantCryptoInfo: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**SWS Item [ECUC\_Dds\_00015]**

**Parent Container** [DdsDomainParticipant](#page-61-0)

**SWS Item [ECUC\_Dds\_00020]**

**Type** Reference to CsmJob

**Parameter Name** DdsDomainParticipantCsmAuthenticateJob

**Parent Container** [DdsDomainParticipantCryptoInfo](#page-70-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Configuration Parameters**

**Container Name** DdsDomainParticipantCryptoInfo

+subContainer

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535 Classic Platform

AUTOSAR CP R23-11

CsmJobId: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true (from Csm)

+parameter

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from Csm)

**SWS Item [ECUC\_Dds\_00021]**

**Type** Reference to CsmJob

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

face.

**Post-Build Variant Value** false

**10.2.3.3.1.5 DdsDataSender**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Dds\_00157] Container Name** DdsDataSender **Parent Container** [DdsDomainParticipant](#page-61-0)

**SWS Item [ECUC\_Dds\_00158] Parameter Name** DdsSenderDataWriterRef

**Type** Reference to [DdsDataWriter](#page-75-0)

**Parent Container** [DdsDataSender](#page-71-0)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-71-0"></span>Interface.

**Description** Reference to the dataWriter used by the sender

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Scope / Dependency** scope: ECU

**Parameter Name** DdsDomainParticipantCsmVerifyJob **Parent Container** [DdsDomainParticipantCryptoInfo](#page-70-0)

**Description** The reference to the CSM job to be used to verify data. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

The [DdsDataSender](#page-71-0) is used to model a DdsWriter linked to a Sender/Receiver inter-

**Description** Container useful to usability: it defines a DDS DataWriter linked to a Sender/Receiver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

72 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Classic Platform

The [DdsDataReceiver](#page-72-0) is used to model a DdsReader linked to a Sender/Receiver

**Description** Container useful to usability: it defines a DDS DataReader linked to a Sender/Receiver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

In the picture below, the UML diagram of DdsPublisher container is shown

73 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**10.2.3.3.1.6 DdsDataReceiver**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**10.2.3.3.1.7 DdsPublisher**

**Scope / Dependency** scope: ECU

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Dds\_00159] Container Name** DdsDataReceiver **Parent Container** [DdsDomainParticipant](#page-61-0)

**SWS Item [ECUC\_Dds\_00160] Parameter Name** DdsReceiverDataReaderRef

**Type** Reference to [DdsDataReader](#page-81-0)

**Parent Container** [DdsDataReceiver](#page-72-0)

<span id="page-72-0"></span>Interface.

**Description** Reference to the dataReader used by the receiver

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

interface.

Classic Platform

+subContainer

+subContainer

+subContainer

One publisher can refer to one or more writer, but a writer can

+subContainer

DdsPublisherQoS: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsDataWriter: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

<span id="page-73-0"></span>**Figure 10.11: Dds Publisher**

**Pre-compile time** X All Variants

belong to one single publisher. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

related to the current Dds Publisher.

**Link time** –

**Post-build time** –

[DdsDataWriter](#page-75-0) 1..65535 This container represents the configuration of one data writer.

[DdsPublisherQoS](#page-73-1) 0..1 This container represents the configuration of QoS Profiles

<span id="page-73-1"></span>5

74 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

+subContainer

**Container Name Multiplicity Scope / Dependency**

**Description** This container represents the configuration of one Publisher. **Tags:** atp.Status=draft

**SWS Item [ECUC\_Dds\_00016] Container Name** DdsPublisher

**Parent Container** [DdsDomainParticipant](#page-61-0)

**SWS Item [ECUC\_Dds\_00022] Container Name** DdsPublisherQoS **Parent Container** [DdsPublisher](#page-73-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**DdsPublisherQoS**

+subContainer

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DdsPublisher: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+subContainer

Classic Platform

AUTOSAR CP R23-11

DdsGroupData: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsPresentation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsEntityFactory: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

4 **Description** This container represents the configuration of QoS Profiles related to the current Dds

**Link time** –

**Post-build time** –

[DdsEntityFactory](#page-110-0) 0..1 If present, this container indicates that Dds ENTITY\_FACTORY

[DdsGroupData](#page-93-0) 0..1 If present, this container indicates that Dds GROUP\_DATA QoS is supported.

[DdsPartition](#page-103-1) 0..1 If present, this container indicates that Dds PARTITION QoS is supported.

[DdsPresentation](#page-97-0) 0..1 If present, this container indicates that Dds PRESENTATION Qo

**DdsGroupData** For description of this subcontainer, please refer to [paragraph](#page-93-1)

**DdsPresentation** For description of this subcontainer, please refer to [paragraph](#page-97-1)

**DdsPartition** For description of this subcontainer, please refer to [paragraph](#page-103-2)

**DdsEntityFactory** For description of this subcontainer, please refer to [paragraph](#page-110-1)

75 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

In the picture below, the UML diagram of [DdsDataWriter](#page-75-0) container is shown

**Pre-compile time** X All Variants

QoS is supported. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

S is supported. **Tags:** atp.Status=draft

Publisher.

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

[10.2.3.4.3](#page-93-1)

[10.2.3.4.6](#page-97-1)

[10.2.3.4.13](#page-103-2)

[10.2.3.4.20](#page-110-1)

**DdsDataWriter**

**Tags:** atp.Status=draft

Classic Platform

+destination

+destination

DdsDataWriterQoS: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-75-0"></span>**Figure 10.12: Dds DataWriter**

**Description** This container represents the configuration of one data writer. One publisher can refer

**Link time** –

**Post-build time** –

**Description** This reference refers to the DdsAppDataTxPdu which is used by the upper layer of the

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

5

76 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Tags:** atp.Status=draft

DDS serialized data. **Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

to one or more writer, but a writer can belong to one single publisher.

Dds module to transfer data which is requested to be transmitted on the network as

**Pre-compile time** X All Variants

DdsDataWriterRemoteDataReaders: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 65535

+reference +destination

DdsDataWriterTopicRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+reference

+subContainer

**SWS Item [ECUC\_Dds\_00023] Container Name** DdsDataWriter **Parent Container** [DdsPublisher](#page-73-0)

**SWS Item [ECUC\_Dds\_00139]**

**Parent Container** [DdsDataWriter](#page-75-0)

**Multiplicity** 1..65535

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parameter Name** DdsDataWriterAppDataTxPduRef

**Type** Reference to [DdsAppDataTxPdu](#page-48-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

DdsDataWriterAppDataTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 65535

DdsDataWriter: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

Classic Platform

AUTOSAR CP R23-11

DdsTopic: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsAppDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsRemoteDataReader: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

4

**Description** Reference to the remote DdsDataReaders that the current DdsDataWriters has to send

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

related to the current DdsDataWriter.

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This reference selects the Topic on which the current Dds Writer wants to publish.

**Link time** –

**Post-build time** –

[DdsDataWriterQoS](#page-76-0) 1 This container represents the configuration of QoS Profiles

<span id="page-76-0"></span>5

77 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [DdsDataWriter,](#page-75-0) [DdsRemoteDataWriter](#page-90-1)

For each remote DdsDataReader configured, the local DdsDataWriter shall send data by using the DdsDataReaderRemotePdu configured for the given remote DataReader.

**Post-build time** –

**Scope / Dependency** scope: ECU

**Parent Container** [DdsDataWriter](#page-75-0)

**Multiplicity** 0..65535

**Scope / Dependency** scope: ECU

**Parent Container** [DdsDataWriter](#page-75-0)

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**DdsDataWriterQoS**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00028] Container Name** DdsDataWriterQoS

**SWS Item [ECUC\_Dds\_00029] Parameter Name** DdsDataWriterTopicRef

**Type** Reference to [DdsTopic](#page-84-0)

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Dds\_00140]**

**Parameter Name** DdsDataWriterRemoteDataReaders

**Type** Reference to [DdsRemoteDataReader](#page-90-0)

data to.

**Tags:** atp.Status=draft

Classic Platform

4 **Description** This container represents the configuration of QoS Profiles related to the current Dds

[DdsDeadline](#page-99-0) 0..1 If present, this container indicates that Dds DEADLINE QoS is supported.

[DdsDestinationOrder](#page-107-0) 0..1 If present, this container indicates that Dds DESTINATION\_

[DdsDurabilityService](#page-95-0) 0..1 If present, this container indicates that Dds DURABILITY\_

[DdsHistory](#page-108-0) 0..1 If present, this container indicates that Dds HISTORY QoS is

[DdsLatencyBudget](#page-99-1) 0..1 If present, this container indicates that Dds LATENCY\_BUDGET

[DdsLifespan](#page-106-0) 0..1 If present, this container indicates that Dds LIFESPAN QoS is supported.

[DdsLiveliness](#page-102-0) 0..1 If present, this container indicates that Dds LIVELINESS QoS is supported.

[DdsOwnership](#page-100-0) 0..1 If present, this container indicates that Dds OWNERSHIP QoS is supported.

[DdsOwnershipStrength](#page-101-0) 0..1 Describes the DDS [\[1\]](#page-9-3) OWNERSHIP\_STRENGTH QoS policy.

[DdsReliability](#page-104-0) 0..1 If present, this container indicates that Dds RELIABILITY QoS is supported.

[DdsResourceLimits](#page-109-0) 0..1 If present, this container indicates that Dds RESOURCE\_LIMITS

[DdsTransportPriority](#page-105-0) 0..1 If present, this container indicates that Dds TRANSPORT\_

[DdsUserData](#page-92-0) 0..1 If present, this container indicates that Dds USER\_DATA QoS is supported.

[DdsWriterDataLifecycle](#page-111-0) 0..1 Describes the DDS [\[1\]](#page-9-3) WRITER\_DATA\_LIFECYCLE QoS policy.

78 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

supported.

[DdsDurability](#page-94-0) 0..1 If present, this container indicates that Dds DURABILITY QoS is supported.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

PRIORITY QoS is supported. **Tags:** atp.Status=draft

QoS is supported. **Tags:** atp.Status=draft

QoS is supported. **Tags:** atp.Status=draft

SERVICE QoS is supported. **Tags:** atp.Status=draft

ORDER QoS is supported. **Tags:** atp.Status=draft

DataWriter.

**Container Name Multiplicity Scope / Dependency**

**Configuration Parameters**

**Included Containers**

**Tags:** atp.Status=draft

Classic Platform

**DdsUserData** For description of this subcontainer, please refer to [paragraph](#page-91-2) [10.2.3.4.1](#page-91-2)

**DdsDurability** For description of this subcontainer, please refer to [paragraph](#page-94-1)

**DdsDurabilityService** For description of this subcontainer, please refer to [paragraph](#page-95-1)

**DdsDeadline** For description of this subcontainer, please refer to [paragraph](#page-99-2) [10.2.3.4.7](#page-99-2)

**DdsLatencyBudget** For description of this subcontainer, please refer to [paragraph](#page-99-3)

**DdsOwnership** For description of this subcontainer, please refer to [paragraph](#page-100-1)

**DdsOwnershipStrength** For description of this subcontainer, please refer to [para-](#page-101-1)

**DdsLiveliness** For description of this subcontainer, please refer to [paragraph](#page-102-1)

**DdsReliability** For description of this subcontainer, please refer to [paragraph](#page-104-1)

**DdsTransportPriority** For description of this subcontainer, please refer to [paragraph](#page-105-1)

**DdsLifespan** For description of this subcontainer, please refer to [paragraph](#page-106-1)

**DdsDestinationOrder** For description of this subcontainer, please refer to [paragraph](#page-107-1)

**DdsHistory** For description of this subcontainer, please refer to [paragraph](#page-108-1) [10.2.3.4.18](#page-108-1)

**DdsResourceLimits** For description of this subcontainer, please refer to [paragraph](#page-109-1)

**DdsWriterDataLifecycle** For description of this subcontainer, please refer to [para-](#page-111-1)

79 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

In the picture below, the UML diagram of DdsSubscriber container is shown

[10.2.3.4.4](#page-94-1)

[10.2.3.4.5](#page-95-1)

[10.2.3.4.8](#page-99-3)

[10.2.3.4.9](#page-100-1)

[10.2.3.4.11](#page-102-1)

[10.2.3.4.14](#page-104-1)

[10.2.3.4.15](#page-105-1)

[10.2.3.4.16](#page-106-1)

[10.2.3.4.17](#page-107-1)

[10.2.3.4.19](#page-109-1)

[graph](#page-111-1) [10.2.3.4.21](#page-111-1)

**10.2.3.3.1.8 DdsSubscriber**

[graph](#page-101-1) [10.2.3.4.10](#page-101-1)

Classic Platform

+subContainer

+subContainer

+subContainer

+subContainer

One subscriber can refer to one or more readers, but a reader

can belong to one single subscriber.

related to the current Dds Subscriber.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

DdsDataReader: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

<span id="page-79-0"></span>**Figure 10.13: Dds Subscriber**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[DdsDataReader](#page-81-0) 1..65535 This container represents the configuration of one data reader.

[DdsSubscriberQoS](#page-80-0) 0..1 This container represents the configuration of QoS Profiles

80 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

+subContainer

**Container Name Multiplicity Scope / Dependency**

**Description** This container represents the configuration of a Subscriber. **Tags:** atp.Status=draft

**SWS Item [ECUC\_Dds\_00017] Container Name** DdsSubscriber **Parent Container** [DdsDomainParticipant](#page-61-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**DdsSubscriberQoS**

**Included Containers**

+subContainer

DdsSubscriberQoS: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DdsSubscriber: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+subContainer

Classic Platform

AUTOSAR CP R23-11

DdsGroupData: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsPresentation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsEntityFactory: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**SWS Item [ECUC\_Dds\_00074] Container Name** DdsSubscriberQoS **Parent Container** [DdsSubscriber](#page-79-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

[10.2.3.4.3](#page-93-1)

[10.2.3.4.6](#page-97-1)

[10.2.3.4.13](#page-103-2)

[10.2.3.4.20](#page-110-1)

**DdsDataReader**

<span id="page-80-0"></span>Subscriber.

**Container Name Multiplicity Scope / Dependency**

**Tags:** atp.Status=draft

**Description** This container represents the configuration of QoS Profiles related to the current Dds

**Link time** –

**Post-build time** –

[DdsEntityFactory](#page-110-0) 0..1 If present, this container indicates that Dds ENTITY\_FACTORY

[DdsGroupData](#page-93-0) 0..1 If present, this container indicates that Dds GROUP\_DATA QoS is supported.

[DdsPartition](#page-103-1) 0..1 If present, this container indicates that Dds PARTITION QoS is supported.

[DdsPresentation](#page-97-0) 0..1 If present, this container indicates that Dds PRESENTATION Qo

**DdsGroupData** For description of this subcontainer, please refer to [paragraph](#page-93-1)

**DdsPresentation** For description of this subcontainer, please refer to [paragraph](#page-97-1)

**DdsPartition** For description of this subcontainer, please refer to [paragraph](#page-103-2)

**DdsEntityFactory** For description of this subcontainer, please refer to [paragraph](#page-110-1)

81 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

In the picture below, the UML diagram of DdsDataReader container is shown

**Pre-compile time** X All Variants

QoS is supported. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

S is supported. **Tags:** atp.Status=draft Classic Platform

+destination

+destination

+destination

DdsDataReaderTopicRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsDataReaderAppDataRxPduRef: EcucReferenceDef

DdsDataReaderRemoteDataWriters: EcucReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 65535

lowerMultiplicity = 0 upperMultiplicity = 65535

DdsDataReaderQoS: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-81-0"></span>**Figure 10.14: Dds DataReader**

**Description** This container represents the configuration of one data reader. One subscriber can

**Link time** –

**Post-build time** –

**Description** This reference refers to the DdsAppDataRxPdu which is used by Dds module to

**Link time** –

**Post-build time** –

**Link time** –

5

82 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Pre-compile time** X All Variants

forward de-serialized DDS data to the upper layer of the DDS module.

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

refer to one or more readers, but a reader can belong to one single subscriber.

+subContainer

**SWS Item [ECUC\_Dds\_00075] Container Name** DdsDataReader **Parent Container** [DdsSubscriber](#page-79-0)

**SWS Item [ECUC\_Dds\_00141]**

**Parent Container** [DdsDataReader](#page-81-0)

**Multiplicity** 1..65535

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parameter Name** DdsDataReaderAppDataRxPduRef

**Type** Reference to [DdsAppDataRxPdu](#page-49-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

+reference

+reference

+reference

DdsDataReader: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DdsTopic: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

> DdsAppDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsRemoteDataWriter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

Classic Platform

4

**Post-build time** –

**Description** Reference to the remote DdsDataWriters from which the current DdsDataReaders

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

related to the current DdsDataReader.

**Tags:** atp.Status=draft

by the given DdsRemoteDataWriter.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This reference selects the Topic on which the current Dds Reader wants to publish.

**Link time** –

**Post-build time** –

[DdsDataReaderQoS](#page-82-0) 1 This container represents the configuration of QoS Profiles

<span id="page-82-0"></span>5

83 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [DdsDataReader,](#page-81-0) [DdsRemoteDataReader](#page-90-0)

Data from a remote writer is received by using the DdsRemoteDataWriterPdu referred

would like to receive data.

**Tags:** atp.Status=draft

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00142]**

**Parent Container** [DdsDataReader](#page-81-0)

**Multiplicity** 0..65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00076] Parameter Name** DdsDataReaderTopicRef

**Type** Reference to [DdsTopic](#page-84-0)

**Parent Container** [DdsDataReader](#page-81-0)

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**DdsDataReaderQoS**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00079] Container Name** DdsDataReaderQoS

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** DdsDataReaderRemoteDataWriters

**Type** Reference to [DdsRemoteDataWriter](#page-90-1)

Classic Platform

4 **Description** This container represents the configuration of QoS Profiles related to the current Dds

[DdsDeadline](#page-99-0) 0..1 If present, this container indicates that Dds DEADLINE QoS is supported.

[DdsDestinationOrder](#page-107-0) 0..1 If present, this container indicates that Dds DESTINATION\_

[DdsHistory](#page-108-0) 0..1 If present, this container indicates that Dds HISTORY QoS is

[DdsLatencyBudget](#page-99-1) 0..1 If present, this container indicates that Dds LATENCY\_BUDGET

[DdsLiveliness](#page-102-0) 0..1 If present, this container indicates that Dds LIVELINESS QoS is supported.

[DdsOwnership](#page-100-0) 0..1 If present, this container indicates that Dds OWNERSHIP QoS is supported.

[DdsReaderDataLifecycle](#page-111-2) 0..1 Describes the DDS [\[1\]](#page-9-3) READER\_DATA\_LIFECYCLE QoS policy.

[DdsReliability](#page-104-0) 0..1 If present, this container indicates that Dds RELIABILITY QoS is supported.

[DdsResourceLimits](#page-109-0) 0..1 If present, this container indicates that Dds RESOURCE\_LIMITS

[DdsUserData](#page-92-0) 0..1 If present, this container indicates that Dds USER\_DATA QoS is supported.

**DdsUserData** For description of this subcontainer, please refer to [paragraph](#page-91-2) [10.2.3.4.1](#page-91-2)

**DdsDurability** For description of this subcontainer, please refer to [paragraph](#page-94-1)

**DdsDeadline** For description of this subcontainer, please refer to [paragraph](#page-99-2) [10.2.3.4.7](#page-99-2)

**DdsLatencyBudget** For description of this subcontainer, please refer to [paragraph](#page-99-3)

**DdsOwnership** For description of this subcontainer, please refer to [paragraph](#page-100-1)

84 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[DdsTimeBasedFilter](#page-103-0) 0..1 Describes the DDS [\[1\]](#page-9-3) TIME\_BASED\_FILTER QoS policy.

supported.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

QoS is supported. **Tags:** atp.Status=draft

QoS is supported. **Tags:** atp.Status=draft

ORDER QoS is supported. **Tags:** atp.Status=draft

DataReader.

**Container Name Multiplicity Scope / Dependency**

**Configuration Parameters**

**Included Containers**

[10.2.3.4.4](#page-94-1)

[10.2.3.4.8](#page-99-3)

[10.2.3.4.9](#page-100-1)

**Tags:** atp.Status=draft

Classic Platform

**DdsLiveliness** For description of this subcontainer, please refer to [paragraph](#page-102-1)

**DdsTimeBasedFilter** For description of this subcontainer, please refer to [paragraph](#page-103-3)

**DdsReliability** For description of this subcontainer, please refer to [paragraph](#page-104-1)

**DdsDestinationOrder** For description of this subcontainer, please refer to [paragraph](#page-107-1)

**DdsHistory** For description of this subcontainer, please refer to [paragraph](#page-108-1) [10.2.3.4.18](#page-108-1)

**DdsResourceLimits** For description of this subcontainer, please refer to [paragraph](#page-109-1)

**DdsReaderDataLifecycle** For description of this subcontainer, please refer to [para-](#page-111-3)

DdsTopicImplementationType: EcucForeignReferenceDef

destinationType = IMPLEMENTATION-DATA-TYPE

<span id="page-84-0"></span>**Figure 10.15: Dds Topic**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

85 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

In the picture below, the UML diagram of DdsTopic container is shown

DdsTopicName: EcucStringParamDef lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

**Description** This container represents the configuration of one Topic. **Tags:** atp.Status=draft

+reference

+subContainer

**SWS Item [ECUC\_Dds\_00018]**

**Parent Container** [DdsDomainParticipant](#page-61-0)

**Container Name** DdsTopic

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

+parameter

DdsTopicQoS: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

[10.2.3.4.11](#page-102-1)

[10.2.3.4.12](#page-103-3)

[10.2.3.4.14](#page-104-1)

[10.2.3.4.17](#page-107-1)

[10.2.3.4.19](#page-109-1)

[graph](#page-111-3) [10.2.3.4.22](#page-111-3)

**10.2.3.3.1.9 DdsTopic**

DdsTopic: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

Classic Platform

AUTOSAR CP R23-11

AbstractImplementationDataType ImplementationDataType

4

**Description** Identify the name of the Topic. Publishers and subscribers intercommunication is based

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: inter-ECU - this value shall be shared between configurations.

to publish a well-defined data type, described by the referenced ImplementationData

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This reference selects the ImplementationDataType the topic is related. A Topic is used

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

by the DdsTopic **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[DdsTopicQoS](#page-86-0) 1 This container contains the configuration of the QoS supported

86 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

on topic name: only entities that share the same topic can communicate with each

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [DdsTopic](#page-84-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_Dds\_00104]**

**Parameter Name** DdsTopicImplementationType

Type.

**Container Name Multiplicity Scope / Dependency**

**Tags:** atp.Status=draft

**Type** Foreign reference to IMPLEMENTATION-DATA-TYPE

**Value Configuration Class**

**SWS Item [ECUC\_Dds\_00103] Parameter Name** DdsTopicName **Parent Container** [DdsTopic](#page-84-0)

**Type** EcucStringParamDef

other.

**Tags:** atp.Status=draft

Classic Platform

**DdsTopicQos**

**Configuration Parameters**

**Included Containers**

[10.2.3.4.2](#page-92-2)

**SWS Item [ECUC\_Dds\_00102] Container Name** DdsTopicQoS **Parent Container** [DdsTopic](#page-84-0)

**Description** This container contains the configuration of the QoS supported by the DdsTopic

[DdsDeadline](#page-99-0) 0..1 If present, this container indicates that Dds DEADLINE QoS is supported.

[DdsDestinationOrder](#page-107-0) 0..1 If present, this container indicates that Dds DESTINATION\_

[DdsDurabilityService](#page-95-0) 0..1 If present, this container indicates that Dds DURABILITY\_

[DdsHistory](#page-108-0) 0..1 If present, this container indicates that Dds HISTORY QoS is

[DdsLatencyBudget](#page-99-1) 0..1 If present, this container indicates that Dds LATENCY\_BUDGET

[DdsLifespan](#page-106-0) 0..1 If present, this container indicates that Dds LIFESPAN QoS is supported.

[DdsLiveliness](#page-102-0) 0..1 If present, this container indicates that Dds LIVELINESS QoS is supported.

[DdsOwnership](#page-100-0) 0..1 If present, this container indicates that Dds OWNERSHIP QoS is supported.

[DdsReliability](#page-104-0) 0..1 If present, this container indicates that Dds RELIABILITY QoS is supported.

[DdsResourceLimits](#page-109-0) 0..1 If present, this container indicates that Dds RESOURCE\_LIMITS

[DdsTopicData](#page-92-1) 0..1 Describes the DDS [\[1\]](#page-9-3) TOPIC\_DATA QoS policy.

[DdsTransportPriority](#page-105-0) 0..1 If present, this container indicates that Dds TRANSPORT\_

**DdsTopicData** For description of this subcontainer, please refer to [paragraph](#page-92-2)

87 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

supported.

[DdsDurability](#page-94-0) 0..1 If present, this container indicates that Dds DURABILITY QoS is supported.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

PRIORITY QoS is supported. **Tags:** atp.Status=draft

QoS is supported. **Tags:** atp.Status=draft

QoS is supported. **Tags:** atp.Status=draft

SERVICE QoS is supported. **Tags:** atp.Status=draft

ORDER QoS is supported. **Tags:** atp.Status=draft

<span id="page-86-0"></span>**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

Classic Platform

**DdsDurability** For description of this subcontainer, please refer to [paragraph](#page-94-1)

**DdsDurabilityService** For description of this subcontainer, please refer to [paragraph](#page-95-1)

**DdsDeadline** For description of this subcontainer, please refer to [paragraph](#page-99-2) [10.2.3.4.7](#page-99-2)

**DdsLatencyBudget** For description of this subcontainer, please refer to [paragraph](#page-99-3)

**DdsOwnership** For description of this subcontainer, please refer to [paragraph](#page-100-1)

**DdsLiveliness** For description of this subcontainer, please refer to [paragraph](#page-102-1)

**DdsReliability** For description of this subcontainer, please refer to [paragraph](#page-104-1)

**DdsTransportPriority** For description of this subcontainer, please refer to [paragraph](#page-105-1)

**DdsLifespan** For description of this subcontainer, please refer to [paragraph](#page-106-1)

**DdsDestinationOrder** For description of this subcontainer, please refer to [paragraph](#page-107-1)

**DdsHistory** For description of this subcontainer, please refer to [paragraph](#page-108-1) [10.2.3.4.18](#page-108-1)

**DdsResourceLimits** For description of this subcontainer, please refer to [paragraph](#page-109-1)

The Dds BSW shall support complete static configuration of remotes DdsDomainParticipants of each local DdsDomainParticipant, in order to be able to correctly work also in environments where Dynamic discovery is not supported. The [DdsRemoteDomain-](#page-89-0)

In the picture below, the UML diagram of DdsRemoteDomainParticipant template is

88 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

[Participant](#page-89-0) is used to statically configure remote DdsDomainParticipants.

**10.2.3.3.1.10 DdsRemoteDomainParticipantCollection**

[10.2.3.4.4](#page-94-1)

[10.2.3.4.5](#page-95-1)

[10.2.3.4.8](#page-99-3)

[10.2.3.4.9](#page-100-1)

[10.2.3.4.11](#page-102-1)

[10.2.3.4.14](#page-104-1)

[10.2.3.4.15](#page-105-1)

[10.2.3.4.16](#page-106-1)

[10.2.3.4.17](#page-107-1)

[10.2.3.4.19](#page-109-1)

shown:

Classic Platform

DdsRtpsRemoteDomainParticipantId: EcucIntegerParamDef

DdsRemoteDataWriter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsDataWriterQoS: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

DdsRemoteDataReader: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

<span id="page-88-0"></span>DdsDataReaderQoS: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.16: DdsRemoteDomainParticipant**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

89 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

+subContainer

min = 0 max = 65535

+subContainer

+parameter

+subContainer

**SWS Item [ECUC\_Dds\_00182]**

**Parent Container** [DdsDomainParticipant](#page-61-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** DdsRemoteDomainParticipantCollection

**Description** Collection of Remote Domain Participants.

**Tags:** atp.Status=draft

DdsRemoteDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

lowerMultiplicity = 0 upperMultiplicity = 65535

+subContainer

DdsRemoteDomainParticipantCollection: EcucParamConfContainerDef

Classic Platform

AUTOSAR CP R23-11

DdsRemoteDataWriterPdu: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsRtpsMulticastDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+reference

+reference

DdsRtpsDataRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsRtpsDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

DdsRemoteDataReaderPdu: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsRtpsMulticastDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

information about reachability and QoS parameters of remote

**Included Containers**

**DdsRemoteDomainParticipant**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Included Containers**

**DdsRemoteDataWriter**

[DdsRemoteDataWriter](#page-90-1).

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00161]**

**SWS Item [ECUC\_Dds\_00162]**

**Type** EcucIntegerParamDef

**Parameter Name** DdsRtpsRemoteDomainParticipantId **Parent Container** [DdsRemoteDomainParticipant](#page-89-0)

**Description** The DomainParticipant ID of the remote DDS node

**Container Name Multiplicity Scope / Dependency**

**Tags:** atp.Status=draft

**Container Name** DdsRemoteDomainParticipant

**Parent Container** [DdsRemoteDomainParticipantCollection](#page-88-0)

**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

[DdsRemoteDomainParticipant](#page-89-0) 0..65535 Static configuration of remote endpoints. This container contains

**Description** Static configuration of remote endpoints. This container contains information about reachability and QoS parameters of remote endpoints.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

[DdsRemoteDataReader](#page-90-0) 0..65535 The configuration of a specific remote DataReader.

[DdsRemoteDataWriter](#page-90-1) 0..65535 The configuration of a specific remote DataWriter.

The [DdsRemoteDataWriter](#page-90-1) container is used to configure remotes DdsDataWriters for a given local DdsDataReader. The **DdsRemoteDataWriterPdu** is the lower layer pdu to be used by the local [DdsDataReader](#page-81-0) to receive data from the referred

90 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

endpoints.

<span id="page-89-0"></span>**Tags:** atp.Status=draft

Classic Platform

**SWS Item [ECUC\_Dds\_00163] Container Name** DdsRemoteDataWriter **Parent Container** [DdsRemoteDomainParticipant](#page-89-0)

**SWS Item [ECUC\_Dds\_00164] Parameter Name** DdsRemoteDataWriterPdu **Parent Container** [DdsRemoteDataWriter](#page-90-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**DdsRemoteDataReader**

[DdsRemoteDataReader](#page-90-0).

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Dds\_00165] Container Name** DdsRemoteDataReader **Parent Container** [DdsRemoteDomainParticipant](#page-89-0)

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name Multiplicity Scope / Dependency**

**Description** The configuration of a specific remote DataReader.

<span id="page-90-0"></span>**Tags:** atp.Status=draft

**Configuration Parameters**

**Description** The configuration of a specific remote DataWriter.

<span id="page-90-1"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

related to the current DdsDataWriter.

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Description** The Pdu used to receive data from the given remote DataWriter. It could refer both a

unicast and a multicast Pdu **Tags:** atp.Status=draft

**Type** Choice reference to [ [DdsRtpsDataRxPdu,](#page-64-0) [DdsRtpsMulticastDataRxPdu](#page-68-0) ]

**Link time** –

**Post-build time** –

[DdsDataWriterQoS](#page-76-0) 1 This container represents the configuration of QoS Profiles

The [DdsRemoteDataReader](#page-90-0) container is used to configure remotes DdsDataReaders for a given local DdsDataWriter. The **DdsRemoteDataReaderPdu** is the lower layer pdu to be used by the local [DdsDataWriter](#page-75-0) to transmit data to the referred

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

91 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Classic Platform

4

**Description** The Pdu used to transmit data to the given remote DataReader. It could refer both a

**Pre-compile time** X All Variants

related to the current DdsDataReader.

**Tags:** atp.Status=draft

unicast and a multicast Pdu **Tags:** atp.Status=draft

**Type** Choice reference to [ [DdsRtpsDataTxPdu,](#page-65-0) [DdsRtpsMulticastDataTxPdu](#page-67-0) ]

**Link time** –

**Post-build time** –

[DdsDataReaderQoS](#page-82-0) 1 This container represents the configuration of QoS Profiles

**Note:** This chapter is intended to describe all the possible QoS policies. Each of them

The container DdsQoSPolicies does not exist actually, there is a specific Dds<Entity\_type>QoS subcontainer for each entity type that supports QoS policies. For each entity type, in the related chapter, the correct Dds<Entity\_type>QoS is de-

**Note:** For description of specific QoS policies, refer to "Supported QoS" chapter of

<span id="page-91-1"></span>**[CP\_SWS\_Dds\_01001]**{DRAFT} **DDS USER\_DATA semantics** dIf DdsUserData (the container used for DDS USER\_DATA QoS policy) is configured for a specific entity (DdsDomainParticipants, DdsDataReaders or DdsDataWriters), the Dds BSW shall provide user defined information for this entity to other entities in the same DdsDomainParticipant. User data information would be distributed in the context of a DomainParticipant only by means of build-in topics, not with every exchanged message.

92 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Configuration Parameters**

**Multiplicity** 1

<span id="page-91-0"></span>**10.2.3.4 DdsQoSPolicies**

DDS OMG specification ([\[1\]](#page-9-3)).

<span id="page-91-2"></span>**10.2.3.4.1 DdsUserData**

can be applied only to specific entity types.

**Value Configuration Class**

**Included Containers**

scribed.

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_Dds\_00166] Parameter Name** DdsRemoteDataReaderPdu **Parent Container** [DdsRemoteDataReader](#page-90-0)

Classic Platform

The DdsUserDataValue buffer shall be statically configured according an external agreement between parties and it will be never modified at runtime. Being statically configured and not accessible from the application, which can not modify its content,

**Note:** the configuration and meaning of USER\_DATA QoS is vendor specific, it can be used to exchange any kind of information between entities. For any details on this

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-92-1"></span>5

93 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

QoS topic, the "USER\_DATA" chapter of [\[1\]](#page-9-3) shall be taken as reference.

**Parent Container** [DdsDataReaderQoS,](#page-82-0) [DdsDataWriterQoS,](#page-76-0) [DdsDomainParticipantQoS](#page-69-1)

**Link time** –

**Post-build time** –

<span id="page-92-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** Describes the DDS [\[1\]](#page-9-3) USER\_DATA QoS policy.

no API is required.

c*[\(FO\\_RS\\_Dds\\_00005\)](#page-15-10)*

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

<span id="page-92-2"></span>**10.2.3.4.2 DdsTopicData**

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00019] Container Name** DdsUserData

**SWS Item [ECUC\_Dds\_00124] Parameter Name** DdsUserDataValue **Parent Container** [DdsUserData](#page-92-0)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00106] Container Name** DdsTopicData **Parent Container** [DdsTopicQoS](#page-86-0)

**Description** See "USER\_DATA" chapter of DDS [\[1\]](#page-9-3).

Classic Platform

4

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

94 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Link time** –

**Post-build time** –

**Description** Describes the DDS [\[1\]](#page-9-3) TOPIC\_DATA QoS policy.

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Dds\_00126] Parameter Name** DdsTopicDataValue **Parent Container** [DdsTopicData](#page-92-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00024] Container Name** DdsGroupData

**SWS Item [ECUC\_Dds\_00125] Parameter Name** DdsGroupDataValue **Parent Container** [DdsGroupData](#page-93-0)

**Parent Container** [DdsPublisherQoS,](#page-73-1) [DdsSubscriberQoS](#page-80-0)

**Description** See "GROUP\_DATA" chapter of DDS [\[1\]](#page-9-3).

**Description** Describes the DDS [\[1\]](#page-9-3) GROUP\_DATA QoS policy.

<span id="page-93-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** See "TOPIC\_DATA" chapter of DDS [\[1\]](#page-9-3).

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

<span id="page-93-1"></span>**10.2.3.4.3 DdsGroupData**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Classic Platform

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

PERSISTENT See "DURABILITY" chapter of DDS[\[1\]](#page-9-3).

TRANSIENT See "DURABILITY" chapter of DDS [\[1\]](#page-9-3).

TRANSIENT\_LOCAL See "DURABILITY" chapter of DDS [\[1\]](#page-9-3).

<span id="page-94-2"></span>VOLATILE See "DURABILITY" chapter of DDS [\[1\]](#page-9-3).

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

<span id="page-94-1"></span>**10.2.3.4.4 DdsDurability**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** [VOLATILE](#page-94-2) **Post-Build Variant Value** false

**Configuration Parameters**

**Range**

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00034] Container Name** DdsDurability

**SWS Item [ECUC\_Dds\_00035] Parameter Name** DdsDurabilityKind **Parent Container** [DdsDurability](#page-94-0)

**Description** See "DURABILITY" chapter of DDS [\[1\]](#page-9-3).

**Type** EcucEnumerationParamDef

**Parent Container** [DdsDataWriterQoS,](#page-76-0) [DdsTopicQoS](#page-86-0)

**Description** Describes the DDS [\[1\]](#page-9-3) DURABILITY QoS policy.

<span id="page-94-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

5

95 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Classic Platform

4

<span id="page-95-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

96 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Link time** –

**Post-build time** –

**Link time** – **Post-build time** –

**Scope / Dependency** scope: ECU

<span id="page-95-1"></span>**10.2.3.4.5 DdsDurabilityService**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00119]**

**Parent Container** [DdsDurabilityService](#page-95-0)

**Type** EcucIntegerParamDef

**Parameter Name** DdsDurabilityServiceHistoryDepth

**Description** See "DURABILITY\_SERVICE" chapter of DDS [\[1\]](#page-9-3).

**Tags:** atp.Status=draft

**Value Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00036] Container Name** DdsDurabilityService

**SWS Item [ECUC\_Dds\_00037]**

**Parent Container** [DdsDurabilityService](#page-95-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Parameter Name** DdsDurabilityServiceCleanupDelay

**Description** See "DURABILITY\_SERVICE" chapter of DDS [\[1\]](#page-9-3).

Time given in seconds. **Tags:** atp.Status=draft

**Parent Container** [DdsDataWriterQoS,](#page-76-0) [DdsTopicQoS](#page-86-0)

**Description** Describes the DDS [\[1\]](#page-9-3) DURABILITY\_SERVICE QoS policy. **Tags:** atp.Status=draft

**No Included Containers**

Classic Platform

4

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

97 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Link time** –

**Post-build time** –

KEEP\_ALL See "DURABILITY\_SERVICE" chapter of DDS [\[1\]](#page-9-3).

<span id="page-96-0"></span>KEEP\_LAST See "DURABILITY\_SERVICE" chapter of DDS [\[1\]](#page-9-3).

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Default value** 1 **Post-Build Variant Value** false

**Multiplicity** 1

**Range**

**Scope / Dependency** scope: ECU

**Default value** [KEEP\\_LAST](#page-96-0) **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00120]**

**Parent Container** [DdsDurabilityService](#page-95-0)

**Parameter Name** DdsDurabilityServiceMaxSamples

**SWS Item [ECUC\_Dds\_00121]**

**Parent Container** [DdsDurabilityService](#page-95-0)

**Type** EcucIntegerParamDef

**Parameter Name** DdsDurabilityServiceMaxInstances

**Description** See "DURABILITY\_SERVICE" chapter of DDS [\[1\]](#page-9-3).

**Tags:** atp.Status=draft

**Value Configuration Class**

**SWS Item [ECUC\_Dds\_00038]**

**Parent Container** [DdsDurabilityService](#page-95-0)

**Parameter Name** DdsDurabilityServiceHistoryKind

**Type** EcucEnumerationParamDef

**Description** See "DURABILITY\_SERVICE" chapter of DDS [\[1\]](#page-9-3).

**Tags:** atp.Status=draft

**Value Configuration Class**

Classic Platform

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

98 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** See "DURABILITY\_SERVICE" chapter of DDS [\[1\]](#page-9-3).

**Parameter Name** DdsDurabilityServiceMaxSamplesPerInstance

**Description** See "DURABILITY\_SERVICE" chapter of DDS [\[1\]](#page-9-3).

**Tags:** atp.Status=draft

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

<span id="page-97-1"></span>**10.2.3.4.6 DdsPresentation**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00025] Container Name** DdsPresentation

**Parent Container** [DdsPublisherQoS,](#page-73-1) [DdsSubscriberQoS](#page-80-0)

**Description** Describes the DDS [\[1\]](#page-9-3) PRESENTATION QoS policy.

<span id="page-97-0"></span>**Tags:** atp.Status=draft

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00122]**

**Parent Container** [DdsDurabilityService](#page-95-0)

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

**Tags:** atp.Status=draft

Classic Platform

GROUP See "PRESENTATION" chapter of DDS [\[1\]](#page-9-3).

INSTANCE See "PRESENTATION" chapter of DDS [\[1\]](#page-9-3).

TOPIC See "PRESENTATION" chapter of DDS [\[1\]](#page-9-3).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

99 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**SWS Item [ECUC\_Dds\_00069]**

**Parent Container** [DdsPresentation](#page-97-0)

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Dds\_00071]**

**Type** EcucBooleanParamDef

**Parent Container** [DdsPresentation](#page-97-0)

**Parameter Name** DdsPresentationOrderedAccess

**Description** See "PRESENTATION" chapter of DDS [\[1\]](#page-9-3).

**Tags:** atp.Status=draft

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00070]**

**Type** EcucBooleanParamDef

**Parent Container** [DdsPresentation](#page-97-0)

**Parameter Name** DdsPresentationCoherentAccess

**Description** See "PRESENTATION" chapter of DDS [\[1\]](#page-9-3).

**Tags:** atp.Status=draft

**Value Configuration Class**

**Range**

**Parameter Name** DdsPresentationAccessScope

**Type** EcucEnumerationParamDef

**Description** See "PRESENTATION" chapter of DDS [\[1\]](#page-9-3).

**Tags:** atp.Status=draft

Classic Platform

<span id="page-99-2"></span>**10.2.3.4.7 DdsDeadline**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-99-3"></span>**10.2.3.4.8 DdsLatencyBudget**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00041] Container Name** DdsLatencyBudget

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00039] Container Name** DdsDeadline

**SWS Item [ECUC\_Dds\_00040] Parameter Name** DdsDeadlinePeriod **Parent Container** [DdsDeadline](#page-99-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Description** See "DEADLINE" chapter of DDS [\[1\]](#page-9-3).

**Parent Container** [DdsDataReaderQoS,](#page-82-0) [DdsDataWriterQoS,](#page-76-0) [DdsTopicQoS](#page-86-0)

<span id="page-99-0"></span>**Tags:** atp.Status=draft

Time given in seconds. **Tags:** atp.Status=draft

**Parent Container** [DdsDataReaderQoS,](#page-82-0) [DdsDataWriterQoS,](#page-76-0) [DdsTopicQoS](#page-86-0) **Description** Describes the DDS [\[1\]](#page-9-3) LATENCY\_BUDGET QoS policy. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-99-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

100 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Describes the DDS [\[1\]](#page-9-3) DEADLINE QoS policy.

Classic Platform

**SWS Item [ECUC\_Dds\_00042] Parameter Name** DdsLatencyBudgetDuration

**Parent Container** [DdsLatencyBudget](#page-99-1)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

<span id="page-100-1"></span>**10.2.3.4.9 DdsOwnership**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** [SHARED](#page-100-2)

**Configuration Parameters**

**Range**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00043] Container Name** DdsOwnership

**SWS Item [ECUC\_Dds\_00044] Parameter Name** DdsOwnershipKind **Parent Container** [DdsOwnership](#page-100-0)

**Type** EcucEnumerationParamDef

**Description** See "OWNERSHIP" chapter of DDS [\[1\]](#page-9-3).

**Value Configuration Class**

**No Included Containers**

**Description** See "LATENCY\_BUDGET" chapter of DDS [\[1\]](#page-9-3).

Time given in seconds. **Tags:** atp.Status=draft

**Parent Container** [DdsDataReaderQoS,](#page-82-0) [DdsDataWriterQoS,](#page-76-0) [DdsTopicQoS](#page-86-0) **Description** Describes the DDS [\[1\]](#page-9-3) OWNERSHIP QoS policy.

<span id="page-100-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

EXCLUSIVE See "OWNERSHIP" chapter of DDS [\[1\]](#page-9-3).

<span id="page-100-2"></span>SHARED See "OWNERSHIP" chapter of DDS [\[1\]](#page-9-3).

5

101 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Classic Platform

4

**Link time** –

**Post-build time** –

**Description** Describes the DDS [\[1\]](#page-9-3) OWNERSHIP\_STRENGTH QoS policy. **Tags:** atp.Status=draft

**Description** See "OWNERSHIP\_STRENGTH" chapter of DDS [\[1\]](#page-9-3). **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-101-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

102 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-101-1"></span>**10.2.3.4.10 DdsOwnershipStrength**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00045] Container Name** DdsOwnershipStrength **Parent Container** [DdsDataWriterQoS](#page-76-0)

**SWS Item [ECUC\_Dds\_00046] Parameter Name** DdsOwnershipStrengthValue **Parent Container** [DdsOwnershipStrength](#page-101-0)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**No Included Containers**

Classic Platform

<span id="page-102-1"></span>**10.2.3.4.11 DdsLiveliness**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00047] Container Name** DdsLiveliness

**SWS Item [ECUC\_Dds\_00049] Parameter Name** DdsLivelinessLeaseDuration

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Description** See "LIVELINESS" chapter of DDS [\[1\]](#page-9-3).

**Parent Container** [DdsLiveliness](#page-102-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Range**

**Scope / Dependency** scope: ECU

**Default value** [AUTOMATIC](#page-102-2) **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Dds\_00048] Parameter Name** DdsLivenessKind **Parent Container** [DdsLiveliness](#page-102-0)

**Description** See "LIVELINESS" chapter of DDS [\[1\]](#page-9-3).

**Type** EcucEnumerationParamDef

**Tags:** atp.Status=draft

**Value Configuration Class**

**Parent Container** [DdsDataReaderQoS,](#page-82-0) [DdsDataWriterQoS,](#page-76-0) [DdsTopicQoS](#page-86-0)

<span id="page-102-0"></span>**Tags:** atp.Status=draft

Time given in seconds. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-102-2"></span>AUTOMATIC See "LIVELINESS" chapter of DDS [\[1\]](#page-9-3).

MANUAL\_BY\_PARTICIPANT See "LIVELINESS" chapter of DDS [\[1\]](#page-9-3).

MANUAL\_BY\_TOPIC See "LIVELINESS" chapter of DDS [\[1\]](#page-9-3).

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

103 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Describes the DDS [\[1\]](#page-9-3) LIVELINESS QoS policy.

Classic Platform

4

<span id="page-103-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-103-1"></span>5

104 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Link time** –

**Post-build time** –

**Scope / Dependency** scope: ECU

<span id="page-103-3"></span>**10.2.3.4.12 DdsTimeBasedFilter**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00026]**

**Parent Container** [DdsPublisherQoS,](#page-73-1) [DdsSubscriberQoS](#page-80-0)

**Container Name** DdsPartition

**Value Configuration Class**

**No Included Containers**

<span id="page-103-2"></span>**10.2.3.4.13 DdsPartition**

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00087] Container Name** DdsTimeBasedFilter **Parent Container** [DdsDataReaderQoS](#page-82-0)

**SWS Item [ECUC\_Dds\_00088]**

**Parent Container** [DdsTimeBasedFilter](#page-103-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Parameter Name** DdsTimeBasedFilterMinimumSeparation

**Description** See "TIME\_BASED\_FILTER" chapter of DDS [\[1\]](#page-9-3).

Time given in seconds. **Tags:** atp.Status=draft

**Description** Describes the DDS [\[1\]](#page-9-3) TIME\_BASED\_FILTER QoS policy. **Tags:** atp.Status=draft

**No Included Containers**

Classic Platform

4

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

105 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parent Container** [DdsDataReaderQoS,](#page-82-0) [DdsDataWriterQoS,](#page-76-0) [DdsTopicQoS](#page-86-0) **Description** Describes the DDS [\[1\]](#page-9-3) RELIABILITY QoS policy.

<span id="page-104-0"></span>**Tags:** atp.Status=draft

**Description** Describes the DDS [\[1\]](#page-9-3) PARTITION QoS policy.

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Dds\_00072] Parameter Name** DdsPartitionName **Parent Container** [DdsPartition](#page-103-1)

**Type** EcucStringParamDef

**Multiplicity** 1..65534

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00050] Container Name** DdsReliability

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-104-1"></span>**10.2.3.4.14 DdsReliability**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description** See "PARTITION" chapter of DDS [\[1\]](#page-9-3).

**Multiplicity Configuration Class**

**Configuration Parameters**

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Classic Platform

BEST\_EFFORT See "RELIABILITY" chapter of DDS [\[1\]](#page-9-3).

RELIABLE See "RELIABILITY" chapter of DDS [\[1\]](#page-9-3).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**SWS Item [ECUC\_Dds\_00051] Parameter Name** DdsReliabilityKind **Parent Container** [DdsReliability](#page-104-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [DdsReliability](#page-104-0)

**Multiplicity** 1

**Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-105-1"></span>**10.2.3.4.15 DdsTransportPriority**

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Dds\_00053] Container Name** DdsTransportPriority

**Parent Container** [DdsDataWriterQoS,](#page-76-0) [DdsTopicQoS](#page-86-0)

**Description** Describes the DDS [\[1\]](#page-9-3) TRANSPORT\_PRIORITY QoS policy. **Tags:** atp.Status=draft

<span id="page-105-0"></span>5

106 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Dds\_00052]**

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Parameter Name** DdsReliabilityMaxBlockingTime

**Description** See "RELIABILITY" chapter of DDS [\[1\]](#page-9-3).

Time given in seconds. **Tags:** atp.Status=draft

**Value Configuration Class**

**Range**

**Description** See "RELIABILITY" chapter of DDS [\[1\]](#page-9-3).

**Tags:** atp.Status=draft

Classic Platform

4

**Link time** –

**Post-build time** –

**Description** See "TRANSPORT\_PRIORITY" chapter of DDS [\[1\]](#page-9-3).

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

<span id="page-106-1"></span>**10.2.3.4.16 DdsLifespan**

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00055]**

**SWS Item [ECUC\_Dds\_00056] Parameter Name** DdsLifespanDuration

**Type** EcucFloatParamDef

**Description** See "LIFESPAN" chapter of DDS [\[1\]](#page-9-3).

**Parent Container** [DdsLifespan](#page-106-0)

**Multiplicity** 1

**Parent Container** [DdsDataWriterQoS,](#page-76-0) [DdsTopicQoS](#page-86-0)

**Description** Describes the DDS [\[1\]](#page-9-3) LIFESPAN QoS policy.

<span id="page-106-0"></span>**Tags:** atp.Status=draft

Time given in seconds. **Tags:** atp.Status=draft

**Container Name** DdsLifespan

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00054] Parameter Name** DdsTransportPriorityValue **Parent Container** [DdsTransportPriority](#page-105-0)

**Type** EcucIntegerParamDef

**Configuration Parameters**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

107 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Link time** –

**Post-build time** –

Classic Platform

4

**Link time** –

**Post-build time** –

**Parent Container** [DdsDataReaderQoS,](#page-82-0) [DdsDataWriterQoS,](#page-76-0) [DdsTopicQoS](#page-86-0) **Description** Describes the DDS [\[1\]](#page-9-3) DESTINATION\_ORDER QoS policy. **Tags:** atp.Status=draft

**Description** See "DESTINATION\_ORDER" chapter of DDS [\[1\]](#page-9-3).

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

<span id="page-107-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

108 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

BY\_RECEPTION\_TIMESTAMP See "DESTINATION\_ORDER" chapter of DDS [\[1\]](#page-9-3).

BY\_SOURCE\_TIMESTAMP See "DESTINATION\_ORDER" chapter of DDS [\[1\]](#page-9-3).

<span id="page-107-2"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Range** [0 .. 65.534]

**Scope / Dependency** scope: ECU

<span id="page-107-1"></span>**10.2.3.4.17 DdsDestinationOrder**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Range**

**SWS Item [ECUC\_Dds\_00057] Container Name** DdsDestinationOrder

**SWS Item [ECUC\_Dds\_00058] Parameter Name** DdsDestinationOrderKind **Parent Container** [DdsDestinationOrder](#page-107-0)

**Type** EcucEnumerationParamDef

**Default value** [BY\\_RECEPTION\\_TIMESTAMP](#page-107-2)

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

Classic Platform

<span id="page-108-1"></span>**10.2.3.4.18 DdsHistory**

**SWS Item [ECUC\_Dds\_00059]**

**SWS Item [ECUC\_Dds\_00060] Parameter Name** DdsHistoryKind **Parent Container** [DdsHistory](#page-108-0)

**Description** See "HISTORY" chapter of DDS [\[1\]](#page-9-3).

**Type** EcucEnumerationParamDef

**Parent Container** [DdsDataReaderQoS,](#page-82-0) [DdsDataWriterQoS,](#page-76-0) [DdsTopicQoS](#page-86-0)

<span id="page-108-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

KEEP\_ALL See "HISTORY" chapter of DDS [\[1\]](#page-9-3).

<span id="page-108-2"></span>KEEP\_LAST See "HISTORY" chapter of DDS [\[1\]](#page-9-3).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

109 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Description** Describes the DDS [\[1\]](#page-9-3) HISTORY QoS policy.

**Container Name** DdsHistory

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Default value** [KEEP\\_LAST](#page-108-2) **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [DdsHistory](#page-108-0)

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** 1 **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Dds\_00063] Parameter Name** DdsHistoryOrderDepth

**Type** EcucIntegerParamDef

**Description** See "HISTORY" chapter of DDS [\[1\]](#page-9-3).

**Tags:** atp.Status=draft

**Configuration Parameters**

**Range**

Classic Platform

<span id="page-109-1"></span>**10.2.3.4.19 DdsResourceLimits**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Range** 0 .. 65534 **Default value** 65534 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65534 **Default value** 65534 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00065]**

**Parent Container** [DdsResourceLimits](#page-109-0)

**SWS Item [ECUC\_Dds\_00062]**

**Parent Container** [DdsResourceLimits](#page-109-0)

**Type** EcucIntegerParamDef

**Parameter Name** DdsResouceLimitsMaxSamples

**Description** See "RESOURCE\_LIMITS" chapter of DDS [\[1\]](#page-9-3).

**Parameter Name** DdsResouceLimitsMaxSamplesPerInstance

**Tags:** atp.Status=draft

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_Dds\_00061] Container Name** DdsResourceLimits

**SWS Item [ECUC\_Dds\_00064]**

**Parent Container** [DdsResourceLimits](#page-109-0)

**Type** EcucIntegerParamDef

**Parameter Name** DdsResouceLimitsMaxInstances

**Description** See "RESOURCE\_LIMITS" chapter of DDS [\[1\]](#page-9-3).

**Tags:** atp.Status=draft

**Parent Container** [DdsDataReaderQoS,](#page-82-0) [DdsDataWriterQoS,](#page-76-0) [DdsTopicQoS](#page-86-0) **Description** Describes the DDS [\[1\]](#page-9-3) RESOURCE\_LIMITS QoS policy. **Tags:** atp.Status=draft

<span id="page-109-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

110 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Classic Platform

4

**Pre-compile time** X All Variants

<span id="page-110-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Parent Container** [DdsDomainParticipantQoS,](#page-69-1) [DdsPublisherQoS,](#page-73-1) [DdsSubscriberQoS](#page-80-0)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

111 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Description** Describes the DDS [\[1\]](#page-9-3) ENTITY\_FACTORY QoS policy. **Tags:** atp.Status=draft

**Parameter Name** DdsEntityFactoryAutoenableCreatedEntities

**Description** See "ENTITY\_FACTORY" chapter of DDS [\[1\]](#page-9-3).

**Tags:** atp.Status=draft

**Description** See "RESOURCE\_LIMITS" chapter of DDS [\[1\]](#page-9-3).

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65534 **Default value** 65534 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-110-1"></span>**10.2.3.4.20 DdsEntityFactory**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00027] Container Name** DdsEntityFactory

**SWS Item [ECUC\_Dds\_00073]**

**Type** EcucBooleanParamDef

**Parent Container** [DdsEntityFactory](#page-110-0)

**Type** EcucIntegerParamDef

**Tags:** atp.Status=draft

Classic Platform

<span id="page-111-1"></span>**10.2.3.4.21 DdsWriterDataLifecycle**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-111-3"></span>**10.2.3.4.22 DdsReaderDataLifecycle**

**SWS Item [ECUC\_Dds\_00095] Container Name** DdsReaderDataLifecycle **Parent Container** [DdsDataReaderQoS](#page-82-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00066] Container Name** DdsWriterDataLifecycle **Parent Container** [DdsDataWriterQoS](#page-76-0)

**SWS Item [ECUC\_Dds\_00067]**

**Parent Container** [DdsWriterDataLifecycle](#page-111-0)

**Type** EcucBooleanParamDef

**Parameter Name** DdsAutodisposeUnregisteredInstances

**Description** See "WRITER\_DATA\_LIFECYCLE" chapter of DDS [\[1\]](#page-9-3). **Tags:** atp.Status=draft

**Description** Describes the DDS [\[1\]](#page-9-3) WRITER\_DATA\_LIFECYCLE QoS policy. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Describes the DDS [\[1\]](#page-9-3) READER\_DATA\_LIFECYCLE QoS policy. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

112 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

<span id="page-111-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-111-2"></span>**Pre-compile time** X All Variants

Classic Platform

**SWS Item [ECUC\_Dds\_00097]**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65534 **Default value** 65534 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65534 **Default value** 65534 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-112-0"></span>**10.3 Published Information**

**SWS Item [ECUC\_Dds\_00096]**

**Parent Container** [DdsReaderDataLifecycle](#page-111-2)

**Type** EcucIntegerParamDef

**Parameter Name** DdsAutopurgeNowriterSamplesDelay

**Description** See "READER\_DATA\_LIFECYCLE" chapter of DDS [\[1\]](#page-9-3). **Tags:** atp.Status=draft

**Parent Container** [DdsReaderDataLifecycle](#page-111-2)

**Type** EcucIntegerParamDef

**Parameter Name** DdsAutopurgeDisposedSamplesDelay

**Description** See "READER\_DATA\_LIFECYCLE" chapter of DDS [\[1\]](#page-9-3). **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

113 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Link time** –

**Post-build time** –

Classic Platform

<span id="page-113-0"></span>**A Not applicable requirements**

114 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Na

Classic Platform

<span id="page-114-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R22-11**

<span id="page-114-2"></span>**B.1.1 Added Specification Items in R22-11**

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

115 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

DDS serialization of primitive types

DDS serialization of ARRAY data type

DDS serialization of enumeration data types

DDS serialization of STRUCTURE data type

Encoding Format and Endianness of Strings in DDS

**Number Heading**

[\[CP\\_SWS\\_Dds\\_-](#page-22-6)

[CP\_SWS\_Dds\_-

[\[CP\\_SWS\\_Dds\\_-](#page-23-0)

[\[CP\\_SWS\\_Dds\\_-](#page-23-1)

[\[CP\\_SWS\\_Dds\\_-](#page-23-2)

[\[CP\\_SWS\\_Dds\\_-](#page-23-3)

[\[CP\\_SWS\\_Dds\\_-](#page-22-4)

[\[CP\\_SWS\\_Dds\\_-](#page-24-3)

[\[CP\\_SWS\\_Dds\\_-](#page-27-2)

[\[CP\\_SWS\\_Dds\\_-](#page-27-3)

[\[CP\\_SWS\\_Dds\\_-](#page-27-4)

[\[CP\\_SWS\\_Dds\\_-](#page-28-1)

[\[CP\\_SWS\\_Dds\\_-](#page-28-2)

[\[CP\\_SWS\\_Dds\\_-](#page-28-4)

[\[CP\\_SWS\\_Dds\\_-](#page-28-5)

[00726\]](#page-22-6)

[00728\]](#page-23-0)

[00729\]](#page-23-1)

[00730\]](#page-23-2)

[00731\]](#page-23-3)

[00734\]](#page-22-4)

[00735\]](#page-24-3)

[00750\]](#page-27-2)

[00752\]](#page-27-3)

[00753\]](#page-27-4)

[00756\]](#page-28-1)

[00758\]](#page-28-2)

[00761\]](#page-28-4)

[00762\]](#page-28-5)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-114-1"></span>**B.1 Traceable item history of this document according to**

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

116 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Corruption of Information

**Number Heading**

[\[CP\\_SWS\\_Dds\\_-](#page-29-0)

[\[CP\\_SWS\\_Dds\\_-](#page-29-2)

[\[CP\\_SWS\\_Dds\\_-](#page-29-3)

[\[CP\\_SWS\\_Dds\\_-](#page-30-1)

[\[CP\\_SWS\\_Dds\\_-](#page-30-3)

[\[CP\\_SWS\\_Dds\\_-](#page-31-2)

[\[CP\\_SWS\\_Dds\\_-](#page-31-5)

[\[CP\\_SWS\\_Dds\\_-](#page-32-2)

[\[CP\\_SWS\\_Dds\\_-](#page-32-3)

[\[CP\\_SWS\\_Dds\\_-](#page-32-4)

[\[CP\\_SWS\\_Dds\\_-](#page-32-5)

[\[CP\\_SWS\\_Dds\\_-](#page-32-7)

[\[CP\\_SWS\\_Dds\\_-](#page-33-0)

[\[CP\\_SWS\\_Dds\\_-](#page-37-5)

[\[CP\\_SWS\\_Dds\\_-](#page-38-1)

[\[CP\\_SWS\\_Dds\\_-](#page-26-2)

[\[CP\\_SWS\\_Dds\\_-](#page-37-6)

[\[CP\\_SWS\\_Dds\\_-](#page-37-7)

[\[CP\\_SWS\\_Dds\\_-](#page-25-1)

[\[CP\\_SWS\\_Dds\\_-](#page-38-2)

[\[CP\\_SWS\\_Dds\\_-](#page-38-3)

[\[CP\\_SWS\\_Dds\\_-](#page-33-2)

[00763\]](#page-29-0)

[00766\]](#page-29-2)

[00769\]](#page-29-3)

[00772\]](#page-30-1)

[00773\]](#page-30-3)

[00801\]](#page-31-2)

[00802\]](#page-31-5)

[00810\]](#page-32-2)

[00811\]](#page-32-3)

[00812\]](#page-32-4)

[00813\]](#page-32-5)

[00820\]](#page-32-7)

[00821\]](#page-33-0)

[00823\]](#page-37-5)

[00824\]](#page-38-1)

[00825\]](#page-26-2)

[00826\]](#page-37-6)

[00827\]](#page-37-7)

[00828\]](#page-25-1)

[00829\]](#page-38-2)

[00830\]](#page-38-3)

[00831\]](#page-33-2)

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

117 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Dds\_Transmit - E\_OK

**Number Heading**

[\[CP\\_SWS\\_Dds\\_-](#page-39-1)

[\[CP\\_SWS\\_Dds\\_-](#page-39-3)

[\[CP\\_SWS\\_Dds\\_-](#page-36-2)

[\[CP\\_SWS\\_Dds\\_-](#page-34-4)

[\[CP\\_SWS\\_Dds\\_-](#page-35-4)

[\[CP\\_SWS\\_Dds\\_-](#page-24-6)

[\[CP\\_SWS\\_Dds\\_-](#page-33-3)

[\[CP\\_SWS\\_Dds\\_-](#page-34-0)

[\[CP\\_SWS\\_Dds\\_-](#page-34-1)

[\[CP\\_SWS\\_Dds\\_-](#page-35-0)

[\[CP\\_SWS\\_Dds\\_-](#page-35-1)

[\[CP\\_SWS\\_Dds\\_-](#page-35-2)

[\[CP\\_SWS\\_Dds\\_-](#page-26-5)

[\[CP\\_SWS\\_Dds\\_-](#page-35-5)

[\[CP\\_SWS\\_Dds\\_-](#page-36-0)

[\[CP\\_SWS\\_Dds\\_-](#page-36-3)

[\[CP\\_SWS\\_Dds\\_-](#page-37-0)

[\[CP\\_SWS\\_Dds\\_-](#page-37-1)

[CP\_SWS\_Dds\_-

[\[CP\\_SWS\\_Dds\\_-](#page-91-1)

[\[CP\\_SWS\\_Dds\\_-](#page-22-1) [CONSTR\\_00712\]](#page-22-1)

[\[CP\\_SWS\\_Dds\\_-](#page-22-5) [CONSTR\\_00725\]](#page-22-5)

[00832\]](#page-39-1)

[00833\]](#page-39-3)

[00835\]](#page-36-2)

[00841\]](#page-34-4)

[00843\]](#page-35-4)

[00851\]](#page-24-6)

[00852\]](#page-33-3)

[00854\]](#page-34-0)

[00855\]](#page-34-1)

[00861\]](#page-35-0)

[00862\]](#page-35-1)

[00863\]](#page-35-2)

[00864\]](#page-26-5)

[00871\]](#page-35-5)

[00872\]](#page-36-0)

[00881\]](#page-36-3)

[00882\]](#page-37-0)

[00883\]](#page-37-1)

[01001\]](#page-91-1)

Classic Platform

4

**Table B.1: Added Specification Items in R22-11**

<span id="page-117-2"></span>**B.2 Traceable item history of this document according to**

DDS serialization of UNION data type

CSM key configuration

CSM job configuration

<span id="page-117-0"></span>**B.1.2 Changed Specification Items in R22-11**

<span id="page-117-1"></span>**B.1.3 Deleted Specification Items in R22-11**

**AUTOSAR Release R23-11**

<span id="page-117-3"></span>**B.2.1 Added Specification Items in R23-11**

DDS Data deserialization

Rx queue processing rules

Rx queue processing algorithm

Tx queue processing algorithm

Tx queue processing rules

Delay of Information - receiving checks

5

118 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Number Heading**

[\[CP\\_SWS\\_Dds\\_-](#page-24-2)

[\[CP\\_SWS\\_Dds\\_-](#page-29-1)

[\[CP\\_SWS\\_Dds\\_-](#page-26-3)

[\[CP\\_SWS\\_Dds\\_-](#page-26-4)

[\[CP\\_SWS\\_Dds\\_-](#page-25-2)

[\[CP\\_SWS\\_Dds\\_-](#page-25-3)

[00736\]](#page-24-2)

[00764\]](#page-29-1)

[00834\]](#page-26-3)

[00836\]](#page-26-4)

[00837\]](#page-25-2)

[00838\]](#page-25-3)

DDS serialization of POINTER data type

**Number Heading**

[\[CP\\_SWS\\_Dds\\_-](#page-24-4) [CONSTR\\_00732\]](#page-24-4)

[\[CP\\_SWS\\_Dds\\_-](#page-24-5) [CONSTR\\_00733\]](#page-24-5)

[\[CP\\_SWS\\_Dds\\_-](#page-28-0) [CONSTR\\_00743\]](#page-28-0)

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

<span id="page-118-0"></span>**B.2.2 Changed Specification Items in R23-11**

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

119 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Definiton of runtime errors in module Dds

Definition of datatype Dds\_ConfigType

[\[CP\\_SWS\\_Dds\\_-](#page-27-6)

[\[CP\\_SWS\\_Dds\\_-](#page-27-7)

[\[CP\\_SWS\\_Dds\\_-](#page-22-6)

[\[CP\\_SWS\\_Dds\\_-](#page-22-4)

[\[CP\\_SWS\\_Dds\\_-](#page-24-3)

[\[CP\\_SWS\\_Dds\\_-](#page-27-4)

[\[CP\\_SWS\\_Dds\\_-](#page-28-1)

[\[CP\\_SWS\\_Dds\\_-](#page-28-4)

[\[CP\\_SWS\\_Dds\\_-](#page-28-5)

[\[CP\\_SWS\\_Dds\\_-](#page-29-0)

[\[CP\\_SWS\\_Dds\\_-](#page-29-2)

[\[CP\\_SWS\\_Dds\\_-](#page-30-1)

[\[CP\\_SWS\\_Dds\\_-](#page-30-3)

[\[CP\\_SWS\\_Dds\\_-](#page-31-2)

[\[CP\\_SWS\\_Dds\\_-](#page-31-5)

[\[CP\\_SWS\\_Dds\\_-](#page-32-3)

[\[CP\\_SWS\\_Dds\\_-](#page-32-5)

[\[CP\\_SWS\\_Dds\\_-](#page-37-5)

[00726\]](#page-22-6)

[00734\]](#page-22-4)

[00735\]](#page-24-3)

[00753\]](#page-27-4)

[00756\]](#page-28-1)

[00761\]](#page-28-4)

[00762\]](#page-28-5)

[00763\]](#page-29-0)

[00766\]](#page-29-2)

[00772\]](#page-30-1)

[00773\]](#page-30-3)

[00801\]](#page-31-2)

[00802\]](#page-31-5)

[00811\]](#page-32-3)

[00813\]](#page-32-5)

[00823\]](#page-37-5)

[00859\]](#page-27-6)

[00873\]](#page-27-7)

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

**Table B.3: Changed Specification Items in R23-11**

120 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

Internal transmission queues

Dds\_Transmit - E\_OK

Dds\_Transmit - Error conditions

Dds\_RxIndication - OK condition

Dds\_TriggerTransmit behaviour

DDS USER\_DATA semantics

Internal reception queues

Definition of optional interfaces in module Dds

**Number Heading**

[\[CP\\_SWS\\_Dds\\_-](#page-38-1)

[\[CP\\_SWS\\_Dds\\_-](#page-26-2)

[\[CP\\_SWS\\_Dds\\_-](#page-37-6)

[\[CP\\_SWS\\_Dds\\_-](#page-37-7)

[\[CP\\_SWS\\_Dds\\_-](#page-25-1)

[\[CP\\_SWS\\_Dds\\_-](#page-38-2)

[\[CP\\_SWS\\_Dds\\_-](#page-38-3)

[\[CP\\_SWS\\_Dds\\_-](#page-33-2)

[\[CP\\_SWS\\_Dds\\_-](#page-39-1)

[\[CP\\_SWS\\_Dds\\_-](#page-39-3)

[\[CP\\_SWS\\_Dds\\_-](#page-36-2)

[\[CP\\_SWS\\_Dds\\_-](#page-34-4)

[\[CP\\_SWS\\_Dds\\_-](#page-35-4)

[\[CP\\_SWS\\_Dds\\_-](#page-24-6)

[\[CP\\_SWS\\_Dds\\_-](#page-33-3)

[\[CP\\_SWS\\_Dds\\_-](#page-34-0)

[\[CP\\_SWS\\_Dds\\_-](#page-34-1)

[\[CP\\_SWS\\_Dds\\_-](#page-35-1)

[\[CP\\_SWS\\_Dds\\_-](#page-35-2)

[\[CP\\_SWS\\_Dds\\_-](#page-26-5)

[\[CP\\_SWS\\_Dds\\_-](#page-37-0)

[\[CP\\_SWS\\_Dds\\_-](#page-91-1)

[00824\]](#page-38-1)

[00825\]](#page-26-2)

[00826\]](#page-37-6)

[00827\]](#page-37-7)

[00828\]](#page-25-1)

[00829\]](#page-38-2)

[00830\]](#page-38-3)

[00831\]](#page-33-2)

[00832\]](#page-39-1)

[00833\]](#page-39-3)

[00835\]](#page-36-2)

[00841\]](#page-34-4)

[00843\]](#page-35-4)

[00851\]](#page-24-6)

[00852\]](#page-33-3)

[00854\]](#page-34-0)

[00855\]](#page-34-1)

[00862\]](#page-35-1)

[00863\]](#page-35-2)

[00864\]](#page-26-5)

[00882\]](#page-37-0)

[01001\]](#page-91-1)

Classic Platform

<span id="page-120-0"></span>**B.2.3 Deleted Specification Items in R23-11**

00884] Dds\_TriggerTransmit limitation

Unicast transmission

Multicast transmission

Unicast reception

Multicast reception

<span id="page-120-2"></span>**B.2.5 Changed Constraints in R23-11**

Topic name uniqueness

**Number Heading**

Dds\_TriggerTransmit limitation

<span id="page-120-1"></span>**B.2.4 Added Constraints in R23-11**

**Number Heading**

[\[CP\\_SWS\\_-](#page-25-4) [Dds\\_-](#page-25-4) [CONSTR\\_-](#page-25-4) [00865\]](#page-25-4)

[\[CP\\_SWS\\_-](#page-25-5) [Dds\\_-](#page-25-5) [CONSTR\\_-](#page-25-5) [00866\]](#page-25-5)

[\[CP\\_SWS\\_-](#page-27-8) [Dds\\_-](#page-27-8) [CONSTR\\_-](#page-27-8) [00867\]](#page-27-8)

[\[CP\\_SWS\\_-](#page-27-9) [Dds\\_-](#page-27-9) [CONSTR\\_-](#page-27-9) [00868\]](#page-27-9)

[\[CP\\_SWS\\_-](#page-37-2) [Dds\\_-](#page-37-2) [CONSTR\\_-](#page-37-2) [00884\]](#page-37-2)

[\[CP\\_SWS\\_-](#page-22-1) [Dds\\_-](#page-22-1) [CONSTR\\_-](#page-22-1) [00712\]](#page-22-1)

00727] DDS standard serialization/deserialization rules

**Table B.4: Deleted Specification Items in R23-11**

**Table B.5: Added Constraints in R23-11**

5

121 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Number Heading**

[CP\_SWS\_Dds\_-

[CP\_SWS\_Dds\_-

Classic Platform

4

**Table B.6: Changed Constraints in R23-11**

122 of 122 Document ID 1069: AUTOSAR\_CP\_SWS\_DataDistributionService

**Number Heading**

No data serialization

CSM key configuration

CSM job configuration

<span id="page-121-0"></span>**B.2.6 Deleted Constraints in R23-11**

DDS serialization of UNION data type

[\[CP\\_SWS\\_-](#page-22-5) [Dds\\_-](#page-22-5) [CONSTR\\_-](#page-22-5) [00725\]](#page-22-5)

[\[CP\\_SWS\\_-](#page-24-4) [Dds\\_-](#page-24-4) [CONSTR\\_-](#page-24-4) [00732\]](#page-24-4)

[\[CP\\_SWS\\_-](#page-28-0) [Dds\\_-](#page-28-0) [CONSTR\\_-](#page-28-0) [00743\]](#page-28-0)

[\[CP\\_SWS\\_-](#page-27-5) [Dds\\_-](#page-27-5) [CONSTR\\_-](#page-27-5) [00754\]](#page-27-5)

none

Classic Platform