Service in Classic Platform

**Document Title** Specification of Data Distribution

**Document Change History**

1 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1069

Classic Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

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

[7.1 Overview](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.1 QoS Management](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.2 Security Mechanisms](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.3 Safety Mechanisms](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 General Requirements](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [\[CP\\_SWS\\_Dds\\_CONSTR\\_00712\] Topic name uniqueness](#page-19-2) . . . . . . . 20 [7.2.1 Communication requirements](#page-20-0) . . . . . . . . . . . . . . . . . . 21 [\[CP\\_SWS\\_Dds\\_CONSTR\\_00725\] No data serialization](#page-20-1) . . . . . . 21 [\[CP\\_SWS\\_Dds\\_00734\] DDS Data serialization](#page-20-2) . . . . . . . . . . . 21 [\[CP\\_SWS\\_Dds\\_00726\] RTPS compliance](#page-20-3) . . . . . . . . . . . . . . 21

[\[CP\\_SWS\\_Dds\\_00727\] DDS standard serialization/deserialization](#page-20-4)

3 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

[\[CP\\_SWS\\_Dds\\_00728\] DDS serialization of primitive types](#page-20-5) . . . . 21 [\[CP\\_SWS\\_Dds\\_00729\] DDS serialization of enumeration data types](#page-21-0) 22 [\[CP\\_SWS\\_Dds\\_00730\] DDS serialization of ARRAY data type](#page-21-1) . . 22 [\[CP\\_SWS\\_Dds\\_00731\] DDS serialization of STRUCTURE data type](#page-21-2) 22

[rules](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[5.1 RTE \(BSW Scheduler\)](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 Pdu Router](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.3 StbM](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.4 Default Error Tracer](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.5 Crypto Service Manager](#page-12-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.6 Cyclic Redundancy Check](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . 14

[1.1 DDS protocol overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[2.1 Acronyms](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2 Abbreviations](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Constraints and assumptions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.1 Assumptions](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.2 Limitations](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.3 Constraints](#page-10-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

Classic Platform

[data type](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . 22

[data type](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . . . 22

[Strings in DDS](#page-21-5) . . . . . . . . . . . . . . . . . . . . . 22

[\[CP\\_SWS\\_Dds\\_CONSTR\\_00732\] DDS serialization of UNION](#page-21-3)

[\[CP\\_SWS\\_Dds\\_CONSTR\\_00733\] DDS serialization of POINTER](#page-21-4)

[\[CP\\_SWS\\_Dds\\_00735\] Encoding Format and Endianness of](#page-21-5)

[7.2.2 Security requirements](#page-21-6) . . . . . . . . . . . . . . . . . . . . . . 22 [\[CP\\_SWS\\_Dds\\_00750\] DDS-security](#page-21-7) . . . . . . . . . . . . . . . . 22 [\[CP\\_SWS\\_Dds\\_00752\] MAC usage](#page-22-0) . . . . . . . . . . . . . . . . . 23 [\[CP\\_SWS\\_Dds\\_00753\] CSM library usage](#page-22-1) . . . . . . . . . . . . . 23 [\[CP\\_SWS\\_Dds\\_CONSTR\\_00754\] CSM job configuration](#page-22-2) . . . . . 23 [\[CP\\_SWS\\_Dds\\_CONSTR\\_00743\] CSM key configuration](#page-22-3) . . . . . 23 [\[CP\\_SWS\\_Dds\\_00756\] MAC calculation failure](#page-22-4) . . . . . . . . . . . 23 [\[CP\\_SWS\\_Dds\\_00758\] MAC check failure](#page-22-5) . . . . . . . . . . . . . . 23 [7.2.3 Safety requirements](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . 24 [\[CP\\_SWS\\_Dds\\_00761\] Repetition or Insertion of Information](#page-23-1) . . . 24 [\[CP\\_SWS\\_Dds\\_00762\] Loss or Incorrect sequence of Information](#page-23-2) 24 [\[CP\\_SWS\\_Dds\\_00763\] Delay of Information](#page-23-3) . . . . . . . . . . . . 24 [\[CP\\_SWS\\_Dds\\_00766\] Corruption of Information](#page-23-4) . . . . . . . . . . 24 [\[CP\\_SWS\\_Dds\\_00769\] CRC check failure](#page-23-5) . . . . . . . . . . . . . . 24

[7.3 Error Classification](#page-23-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3.1 Development Errors](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.2 Runtime Errors](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.3 Production Errors](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.4 Extended Production Errors](#page-24-3) . . . . . . . . . . . . . . . . . . . 25

[8 API specification](#page-25-0) 26

[8.1 Imported types](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2 Type definitions](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.1 Dds\\_ConfigType](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3 Function definitions](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.1 Dds\\_Init](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [\[CP\\_SWS\\_Dds\\_00811\] Dds\\_Init behaviour](#page-26-2) . . . . . . . . . . . . . 27 [\[CP\\_SWS\\_Dds\\_00812\] Dds\\_Init - Entity state](#page-26-3) . . . . . . . . . . . . 27 [\[CP\\_SWS\\_Dds\\_00813\] Dds\\_Init - Buffer state](#page-26-4) . . . . . . . . . . . 27 [8.3.2 Dds\\_GetVersionInfo](#page-26-5) . . . . . . . . . . . . . . . . . . . . . . . 27 [\[CP\\_SWS\\_Dds\\_00821\] Dds\\_GetVersion - Null VersionInfoPtr](#page-27-0) . . . 28 [8.3.3 Dds\\_Transmit](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [\[CP\\_SWS\\_Dds\\_00851\] Internal transmission buffer presence](#page-28-0) . . . 29 [\[CP\\_SWS\\_Dds\\_00852\] Dds\\_Transmit - Error conditions](#page-28-1) . . . . . . 29

[\[CP\\_SWS\\_Dds\\_00854\] Dds\\_Transmit -](#page-28-2)

[8.4 Callback notifications](#page-28-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.4.1 Dds\\_RxIndication](#page-28-5) . . . . . . . . . . . . . . . . . . . . . . . . 29 [\[CP\\_SWS\\_Dds\\_00864\] Internal reception buffer presence](#page-29-0) . . . . . 30

4 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

[\[CP\\_SWS\\_Dds\\_00855\] Dds\\_Transmit - E\\_OK](#page-28-3) . . . . . . . . . . . 29

[DDS\\_E\\_U\\_PDUID\\_REJECTED](#page-28-2) . . . . . . . . . . . . 29

Classic Platform

[\[CP\\_SWS\\_Dds\\_00861\] Dds\\_RxIndication - Error conditions](#page-29-1) . . . . 30

[\[CP\\_SWS\\_Dds\\_00863\] Dds\\_RxIndication - OK condition](#page-29-3) . . . . . 30 [8.4.2 Dds\\_TxConfirmation](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31 [\[CP\\_SWS\\_Dds\\_00871\] Dds\\_TxConfirmation - Error conditions](#page-30-1) . . 31 [\[CP\\_SWS\\_Dds\\_00872\] Dds\\_TxConfirmation behaviour](#page-30-2) . . . . . . 31 [8.4.3 Dds\\_TriggerTransmit](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . 31 [\[CP\\_SWS\\_Dds\\_00881\] Dds\\_TriggerTransmit - Error conditions](#page-31-0) . . 32 [\[CP\\_SWS\\_Dds\\_00882\] Dds\\_TriggerTransmit behaviour](#page-31-1) . . . . . . 32 [\[CP\\_SWS\\_Dds\\_00883\] Dds\\_TriggerTransmit - Error conditions](#page-31-2) . . 32 [\[CP\\_SWS\\_Dds\\_00884\] Dds\\_TriggerTransmit limitation](#page-31-3) . . . . . . . 32

[DDS\\_E\\_L\\_PDUID\\_IGNORED](#page-29-2) . . . . . . . . . . . . . 30

[\[CP\\_SWS\\_Dds\\_00862\] Dds\\_RxIndication -](#page-29-2)

[8.5 Scheduled functions](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.5.1 Dds\\_RxMainFunction](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . 33 [\[CP\\_SWS\\_Dds\\_00825\] Dds\\_RxMainFunction](#page-32-2) . . . . . . . . . . . . 33 [\[CP\\_SWS\\_Dds\\_00826\] Dds\\_RxMainFunction - Error conditions](#page-32-3) . 33 [\[CP\\_SWS\\_Dds\\_00827\] Dds\\_RxMainFunction - OK conditions](#page-32-4) . . 33 [8.5.2 Dds\\_TxMainFunction](#page-32-5) . . . . . . . . . . . . . . . . . . . . . . 33 [\[CP\\_SWS\\_Dds\\_00828\] Dds\\_TxMainFunction](#page-33-0) . . . . . . . . . . . . 34 [\[CP\\_SWS\\_Dds\\_00829\] Dds\\_TxMainFunction - Error conditions](#page-33-1) . . 34 [\[CP\\_SWS\\_Dds\\_00830\] Dds\\_TxMainFunction - OK conditions](#page-33-2) . . . 34

[8.6 Expected interfaces](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.6.1 Mandatory interfaces](#page-33-4) . . . . . . . . . . . . . . . . . . . . . . 34 [8.6.2 Optional interfaces](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.6.3 Configurable interfaces](#page-34-1) . . . . . . . . . . . . . . . . . . . . . 35

[9 Sequence diagrams](#page-35-0) 36

[10 Configuration specification](#page-37-0) 38

[10.1 How to read this chapter](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.2 Containers and configuration parameters](#page-37-2) . . . . . . . . . . . . . . . . . 38 [10.2.1 Dds](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.2.2 Dds General](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [10.2.3 Dds Config](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.2.3.1 DdsIPdu](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . 43 [10.2.3.2 DdsDomainParticipant](#page-45-0) . . . . . . . . . . . . . . . . . 46 [10.2.3.3 DdsQoSPolicies](#page-64-0) . . . . . . . . . . . . . . . . . . . . 65

[10.3 Published Information](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 89

[A Not applicable requirements](#page-89-0) 90

5 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

[9.1 Transmission](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [9.1.1 Dds message transmission](#page-35-2) . . . . . . . . . . . . . . . . . . . 36 [9.1.2 Dds message transmission confirmation](#page-35-3) . . . . . . . . . . . . 36 [9.2 Reception](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.2.1 Dds received indication event](#page-36-1) . . . . . . . . . . . . . . . . . . 37

Classic Platform

6 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Known Limitations**

None.

Classic Platform

<span id="page-6-0"></span>**1 Introduction and functional overview**

<span id="page-6-1"></span>**1.1 DDS protocol overview**

the Object Management Group (OMG).

referring directly the OMG standard [\[1\]](#page-8-3).

**tribution Service AUTOSAR Basic Software module (Dds BSW)** .

This specification specifies the functionality, API and the configuration of the **Data Dis-**

The **Data Distribution Service (DDS)** is a middleware protocol and API standard from

A preliminary overview of DDS can be found into chapter 4 of AUTOSAR\_RS\_DDS or

7 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

Classic Platform

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

For acronyms and abbreviations refer to [\[2,](#page-8-4) AUTOSAR glossary].

8 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

<span id="page-7-1"></span>**2.1 Acronyms**

<span id="page-7-2"></span>**2.2 Abbreviations**

None.

Classic Platform

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-3"></span>[1] Data Distribution Service (DDS), Version 1.4

<span id="page-8-5"></span>[3] General Specification of Basic Software Modules

<span id="page-8-8"></span>[6] DDS Interoperability Wire Protocol, Version 2.2 <http://www.omg.org/spec/DDSI-RTPS/2.2>

<http://www.omg.org/spec/DDS/1.4>

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_TR\_Glossary

<span id="page-8-6"></span>[4] Specification of RTE Software AUTOSAR\_SWS\_RTE

<span id="page-8-7"></span>[5] Specification of PDU Router

AUTOSAR\_SWS\_PDURouter

<span id="page-8-9"></span>[7] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-8-11"></span>[9] Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

<span id="page-8-13"></span>[11] DDS Security, Version 1.1

<http://www.iso.org>

<span id="page-8-16"></span>[14] Specification of Platform Types

<span id="page-8-2"></span>**3.2 Related specification**

also valid for the Dds BSW.

AUTOSAR\_SWS\_PlatformTypes

<span id="page-8-10"></span>[8] Specification of Crypto Service Manager AUTOSAR\_SWS\_CryptoServiceManager

<span id="page-8-12"></span>[10] Requirements on Data Distribution Service AUTOSAR\_RS\_DataDistributionService

<https://www.omg.org/spec/DDS-SECURITY/1.1>

<https://www.omg.org/spec/DDS-XTypes/1.2>

<span id="page-8-14"></span>[12] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

AUTOSAR provides a General Specification on Basic Software modules [\[3\]](#page-8-5), which is

9 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

<span id="page-8-15"></span>[13] Extensible and Dynamic Topic Types for DDS, Version 1.2

<span id="page-8-4"></span>[2] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

Classic Platform

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

quired specification for Dds.

Classic Platform

<span id="page-10-0"></span>**4 Constraints and assumptions**

PDU by IpduM is out of the scope of this concept.

• **DDS Dynamic Discovery [\[1\]](#page-8-3):** Not supported.

• **DDS/CAN Data gateway:** Not supported

• **System configuration:** Not supported.

• **Immediate transmission:** Not supported.

• **Immediate reception:** Not supported.

Short name: Y/N Signal-based Yes Service-oriented No Diagnostic No DLT No XCP No Mirror No

formation has to be performed at RTE level.

• **Service Oriented Architecture (SOA):** Not supported.

• **Shared-memory communication:** Not supported.

• **Dds\_TriggerTransmit:** Only supported if called by lower-layer.

• **DDS/non DDS PDU concatenation.** Concatenating DDS PDU and non-DDS

• **AP/CP Interoperability by means of SOA communication:** Not supported.

• **Communication use cases:** Below a table summarizing the supported Commu-

**Table 4.1: DDS supported Communication paths**

• **DDS Transformer:** Since DDS needs to access to data and data type, no trans-

• **DDS-SOME/IP network interaction:** Dds and SOME/IP share the same bus type, so some mechanism to assure they don't interfere would be provided. This

11 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

<span id="page-10-1"></span>**4.1 Constraints and assumptions**

<span id="page-10-2"></span>**4.1.1 Assumptions**

<span id="page-10-3"></span>**4.1.2 Limitations**

nication paths.

<span id="page-10-4"></span>**4.1.3 Constraints**

Classic Platform

mechanism will mostly consist on UDP port choice: SOME/IP and DDS shall

• **DDS-SOME/IP SoAd resource sharing:** Shall not be mix of DDS and SOME/IP (or any other potential protocol) communication on the same socket connection.

• **DDS/non DDS PDU concatenation:** DDS and SOME/IP shall not share the same socket connection. A socket (or a set of sockets) shall be reserved to DDS

• **UDP Usage:** According to the OMG specification [\[1\]](#page-8-3), the UDP/IP PSM shall be

This module is applicable all domains where DDS communication is required and/or

12 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

never share reception port numbers.

used for inter-ecu communications.

<span id="page-11-0"></span>**4.2 Applicability to car domains**

only.

benefitial.

A socket (or a set of sockets) is reserved for DDS only.

Classic Platform

<span id="page-12-0"></span>**5 Dependencies to other modules**

The Dds module uses the PduR [\[5\]](#page-8-7) as middle layer module.

<span id="page-12-1"></span>**5.1 RTE (BSW Scheduler)**

<span id="page-12-2"></span>**5.2 Pdu Router**

<span id="page-12-3"></span>**5.3 StbM**

8.3.5.8, 9.4.2.9).

<span id="page-12-4"></span>**5.4 Default Error Tracer**

<span id="page-12-5"></span>**5.5 Crypto Service Manager**

API [\[8\]](#page-8-10): The Dds requires:

messages to be sent;

to the error hook of the Default Error Tracer [\[7\]](#page-8-9).

essary for the cyclic processes of the Dds.

This section describes the relations to other modules and files within the AUTOSAR basic software architecture. It contains brief descriptions of configuration information

The RTE BSW Scheduler [\[4\]](#page-8-6) calls the main functions of the Dds BSW, which are nec-

OMG Standard states that each RTPS message sent by the originating Participant can include a timestamp. ([\[6\]](#page-8-8) 8.3.2.2). It may be used by the receiving application to estimate the time offset between the clocks of the sending and receiving Participants (for instance in DESTINATION\_ORDER QoS policy handling). The StbM\_GetCurrentTime() API shall be used to guarantee the needed precision ([\[6\]](#page-8-8)

In order to be able to report development errors, the Dds module has to have access

In order to support Security capabilities (e.g. Key management, Message Authentication Code generation and verification), the Dds shall use the Crypto Service Module

- the MAC-generate interface *(Csm\_MacGenerate)* to generate MAC to be added to

13 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

- the MAC-verify interface *(Csm\_MacVerify)* to check MAC of received messages.

and services, which are required by the Dds module from other modules.

Classic Platform

<span id="page-13-0"></span>**5.6 Cyclic Redundancy Check**

In order to support Safety capabilities, Dds uses the CRC Library [\[9\]](#page-8-11).

The Dds requires the *Crc\_CalculateCRC32* or the *Crc\_CalculateCRC64* APIs to calculate CRC to be added to messages to be sent or to be checked for received messages.

14 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

Classic Platform

[\[CP\\_SWS\\_Dds\\_CONSTR\\_00725\]](#page-20-1)

[\[CP\\_SWS\\_Dds\\_CONSTR\\_00725\]](#page-20-1) [\[CP\\_SWS\\_Dds\\_CONSTR\\_00732\]](#page-21-3) [\[CP\\_SWS\\_Dds\\_CONSTR\\_00733\]](#page-21-4)

[\[CP\\_SWS\\_Dds\\_CONSTR\\_00732\]](#page-21-3) [\[CP\\_SWS\\_Dds\\_CONSTR\\_00733\]](#page-21-4)

[\[CP\\_SWS\\_Dds\\_CONSTR\\_00743\]](#page-22-3) [\[CP\\_SWS\\_Dds\\_CONSTR\\_00754\]](#page-22-2)

[\[CP\\_SWS\\_Dds\\_00735\]](#page-21-5)

[\[CP\\_SWS\\_Dds\\_00758\]](#page-22-5)

[\[CP\\_SWS\\_Dds\\_00769\]](#page-23-5)

[\[CP\\_SWS\\_Dds\\_00734\]](#page-20-2)

[\[CP\\_SWS\\_Dds\\_00734\]](#page-20-2)

[\[CP\\_SWS\\_Dds\\_00831\]](#page-27-2)

[\[CP\\_SWS\\_Dds\\_CONSTR\\_00725\]](#page-20-1)

[\[CP\\_SWS\\_Dds\\_00729\]](#page-21-0) [\[CP\\_SWS\\_Dds\\_00730\]](#page-21-1) [\[CP\\_SWS\\_Dds\\_00731\]](#page-21-2) [\[CP\\_SWS\\_Dds\\_00734\]](#page-20-2)

[\[CP\\_SWS\\_Dds\\_00729\]](#page-21-0) [\[CP\\_SWS\\_Dds\\_00730\]](#page-21-1) [\[CP\\_SWS\\_Dds\\_00731\]](#page-21-2) [\[CP\\_SWS\\_Dds\\_00735\]](#page-21-5)

[\[CP\\_SWS\\_Dds\\_00753\]](#page-22-1) [\[CP\\_SWS\\_Dds\\_00756\]](#page-22-4)

[\[CP\\_SWS\\_Dds\\_00763\]](#page-23-3) [\[CP\\_SWS\\_Dds\\_00766\]](#page-23-4)

[\[CP\\_SWS\\_Dds\\_00851\]](#page-28-0) [\[CP\\_SWS\\_Dds\\_00852\]](#page-28-1) [\[CP\\_SWS\\_Dds\\_00854\]](#page-28-2) [\[CP\\_SWS\\_Dds\\_00855\]](#page-28-3) [\[CP\\_SWS\\_Dds\\_00871\]](#page-30-1) [\[CP\\_SWS\\_Dds\\_00872\]](#page-30-2) [\[CP\\_SWS\\_Dds\\_00881\]](#page-31-0) [\[CP\\_SWS\\_Dds\\_00882\]](#page-31-1) [\[CP\\_SWS\\_Dds\\_00883\]](#page-31-2) [\[CP\\_SWS\\_Dds\\_00884\]](#page-31-3)

[\[CP\\_SWS\\_Dds\\_00827\]](#page-32-4) [\[CP\\_SWS\\_Dds\\_00828\]](#page-33-0) [\[CP\\_SWS\\_Dds\\_00861\]](#page-29-1) [\[CP\\_SWS\\_Dds\\_00862\]](#page-29-2) [\[CP\\_SWS\\_Dds\\_00863\]](#page-29-3) [\[CP\\_SWS\\_Dds\\_00864\]](#page-29-0)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-26-6) [\[CP\\_SWS\\_Dds\\_00821\]](#page-27-0)

[\[CP\\_SWS\\_Dds\\_00810\]](#page-26-7) [\[CP\\_SWS\\_Dds\\_00811\]](#page-26-2) [\[CP\\_SWS\\_Dds\\_00812\]](#page-26-3) [\[CP\\_SWS\\_Dds\\_00813\]](#page-26-4)

<span id="page-14-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[10,](#page-8-12) RS-DDS] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

<span id="page-14-3"></span>**[FO\_RS\_Dds\_00004]** DDS payload serialization rules [\[CP\\_SWS\\_Dds\\_00727\]](#page-20-4) [\[CP\\_SWS\\_Dds\\_00728\]](#page-20-5)

<span id="page-14-12"></span><span id="page-14-9"></span>**[FO\_RS\_Dds\_00005]** DDS Quality of Service [\[CP\\_SWS\\_Dds\\_00763\]](#page-23-3) [\[CP\\_SWS\\_Dds\\_01001\]](#page-64-1) **[FO\_RS\_Dds\_00007]** Type Definition [\[CP\\_SWS\\_Dds\\_00727\]](#page-20-4) [\[CP\\_SWS\\_Dds\\_00728\]](#page-20-5)

<span id="page-14-10"></span>**[FO\_RS\_Dds\_00009]** Security mechanism [\[CP\\_SWS\\_Dds\\_00750\]](#page-21-7) [\[CP\\_SWS\\_Dds\\_00752\]](#page-22-0)

<span id="page-14-11"></span>**[FO\_RS\_Dds\_00010]** Safety mechanism [\[CP\\_SWS\\_Dds\\_00761\]](#page-23-1) [\[CP\\_SWS\\_Dds\\_00762\]](#page-23-2)

<span id="page-14-15"></span>**[FO\_RS\_Dds\_00015]** Publish [\[CP\\_SWS\\_Dds\\_00829\]](#page-33-1) [\[CP\\_SWS\\_Dds\\_00830\]](#page-33-2)

<span id="page-14-16"></span>**[FO\_RS\_Dds\_00016]** Subscribe [\[CP\\_SWS\\_Dds\\_00825\]](#page-32-2) [\[CP\\_SWS\\_Dds\\_00826\]](#page-32-3)

<span id="page-14-5"></span>**[FO\_RS\_Dds\_00019]** RTPS message encapsulation [\[CP\\_SWS\\_Dds\\_00726\]](#page-20-3) [\[CP\\_SWS\\_Dds\\_00727\]](#page-20-4)

<span id="page-14-6"></span>**[FO\_RS\_Dds\_00020]** RTPS message decapsulation [\[CP\\_SWS\\_Dds\\_00726\]](#page-20-3) [\[CP\\_SWS\\_Dds\\_00727\]](#page-20-4)

5

15 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

<span id="page-14-8"></span>**[FO\_RS\_Dds\_00017]** Transport protocol [\[CP\\_SWS\\_Dds\\_00726\]](#page-20-3)

The DDS AUTOSAR components receive unserialized data

version and identification information

able to initialize variables and hardware in a separate initialization

<span id="page-14-14"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-14-13"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-14-4"></span>**[FO\_RS\_Dds\_- CONSTR\_00006]**

<span id="page-14-1"></span>**[FO\_RS\_Dds\_00008]** Customization [\[CP\\_SWS\\_Dds\\_CONSTR\\_00712\]](#page-19-2)

**Requirement Description Satisfied by**

<span id="page-14-2"></span>**[FO\_RS\_Dds\_00001]** DDS Compliance [\[CP\\_SWS\\_Dds\\_00734\]](#page-20-2)

<span id="page-14-7"></span>**[FO\_RS\_Dds\_00002]** DDS standard serialization rules [\[CP\\_SWS\\_Dds\\_00726\]](#page-20-3)

Classic Platform

[\[CP\\_SWS\\_Dds\\_00820\]](#page-26-6) [\[CP\\_SWS\\_Dds\\_00831\]](#page-27-2)

[\[CP\\_SWS\\_Dds\\_00823\]](#page-32-6) [\[CP\\_SWS\\_Dds\\_00824\]](#page-32-7)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-26-6) [\[CP\\_SWS\\_Dds\\_00831\]](#page-27-2)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-26-6) [\[CP\\_SWS\\_Dds\\_00831\]](#page-27-2)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-26-6) [\[CP\\_SWS\\_Dds\\_00831\]](#page-27-2)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-26-6) [\[CP\\_SWS\\_Dds\\_00831\]](#page-27-2)

[\[CP\\_SWS\\_Dds\\_00820\]](#page-26-6) [\[CP\\_SWS\\_Dds\\_00831\]](#page-27-2)

[\[CP\\_SWS\\_Dds\\_00823\]](#page-32-6) [\[CP\\_SWS\\_Dds\\_00824\]](#page-32-7)

[\[CP\\_SWS\\_Dds\\_00823\]](#page-32-6) [\[CP\\_SWS\\_Dds\\_00824\]](#page-32-7)

[\[CP\\_SWS\\_Dds\\_00810\]](#page-26-7)

[\[CP\\_SWS\\_Dds\\_00810\]](#page-26-7)

4

**Requirement Description Satisfied by**

Module file shall provide version numbers in the header file

AUTOSAR Basic Software Module shall be named according the defined

provide a readable module vendor

module identifier in the header file and in the module XML description

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

functions shall not be allowed to enter

allowed to be called from task bodies provided by the BSW Scheduler

**Table 6.1: RequirementsTracing**

16 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

configuration structure as single

<span id="page-15-7"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-15-10"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

identification

<span id="page-15-6"></span>**[SRS\_BSW\_00379]** All software modules shall provide a

file.

<span id="page-15-2"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-15-0"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-15-3"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-15-4"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-15-8"></span>**[SRS\_BSW\_00424]** BSW module main processing

the API

<span id="page-15-1"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

a wait state

<span id="page-15-9"></span>**[SRS\_BSW\_00433]** Main processing functions are only

implementation

<span id="page-15-5"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

Classic Platform

<span id="page-16-0"></span>**7 Functional specification**

middleware composed by several functional aspects:

The Dds module implements all the interface logic (Entity management, QoS, etc.) and the DDSI-RTPS standard layer [\[6\]](#page-8-8) for DDS communication. It is a full-fledged

From the transmission path point of view, Dds interacts with the Pdu Router only offering a PDU-based interface for the incoming (e.g. **upper layer PDU** ) and outgoing (e.g. **lower layer PDU**) PDUs. Basically, upper layer PDU contains the unserialised data coming from the application layer, by means of the Rte, LdCom, PduR. The Dds module is able to process the data through its **type** mapped to the PDU (see [10.2\)](#page-37-2). The lower layer PDU contains the DDSI-RTPS protocol packet ready to be delivered to

The **transport layer** provides a set connections suitable to enable the Dds communication. For instance, let's consider a simple publishing SW-C using some Publishers/DataWriters under some DomainParticipants. There is no need to create the Subscribers/DataReaders configuration on local Ecu at Dds level, but transport layer shall guarantee they are reachable by the lower PDUs. Similar thing shall happen at the receiving side, the remote transport configuration shall guarantee that received PDUs

17 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

reach the proper DataReaders/Subscribers and subscribing applications.

<span id="page-16-1"></span>**7.1 Overview**

• Serialization

• Data filtering

• Security

the transport layer.

• Data reordering

• Data persistency

• E2E protection

• Data re-transmission

• PDU Router interaction

Classic Platform

**Figure 7.1: Dds full transmission path**

The Dds BSW could support a subset (even empty) of QoS policies. There is no mandatory QoS to be implemented to be still compliant: which QoS policy is actually

Each entity could define its own set of supported QoS policy, by static configuration.

Opening up a communication path between AP and CP, and even between CP and non-AUTOSAR platforms, could involve security risks, so it may require the usage of

The Dds BSW Module guarantees some security mechanism by the usage of DDS Security Specification [\[11\]](#page-8-13). The usage of this specification is necessary to guarantee the interoperability with other DDS systems, both with AP (where DDS- Security is already in use) and in non-AUTOSAR systems. Implementing this specification, however,

18 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

<span id="page-17-0"></span>**7.1.1 QoS Management**

supported is vendor-specific.

<span id="page-17-1"></span>**7.1.2 Security Mechanisms**

some security mechanisms.

Classic Platform

could be really resource consuming. In particular, to be used on a slow microcontroller, these features would need hardware acceleration. To overcome to this issue, a subset of DDS-security functionalities which guarantee a minimum security level has been

At this stage, implementing DDS-Security aims to guarantee message authentication, data integrity and group authentication. Security mechanism can be enabled or disabled at configuration time. If enabled, all security parameters must been statically configured at pre-compile time. For details on security parameters configuration, please

If configured, a Message Authentication Code (MAC) of the entire RTPS message is added. The AUTOSAR CSM is used for key management and MAC calculation. Which

The key used for hash algorithms are symmetric keys shared between entities associated to a DomainParticipant, so authentication is done at DomainParticipant level (not of single Publisher/Subscriber, not of single DataWriter/DataReader). The symmetric key to be used for a specific DomainParticipant shall be managed directly by CSM,

For the above mentioned purposes, the DDS **Cryptographic Plugin** is used, which offers an interface to protect the whole RTPS message. The resulting RTPS message,

**Figure 7.2**

19 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

algorithm to be used is configurable (choosing from supported ones).

which should provide a handle to DDS to use its services.

after security is applied, is shown in the picture below.

selected.

refer to [paragraph](#page-47-0) [10.2.3.2.2.](#page-47-0)

Classic Platform

According to ISO 26262, there is a set of faults that can be considered on communication link between senders and receivers executed in different software partitions or

The concept of end-to-end protection assumes that safety-related data exchange shall be protected at runtime against the effects of faults within the communication link.

The DDS Specification has intrinsic safety mechanisms(Counters, CRCs, QoS poli-

The following is a list of possible faults, as defined in [\[12\]](#page-8-14), to be addressed in the pursuit

• **Repetition, loss, insertion, incorrect sequence, information from a sender received by only a subset of receivers, and blocking access to a communication channel:** submessage 64-bit sequence number, as defined in [\[6\]](#page-8-8) section 8 3.5.4 "SequenceNumber", and additional SequenceNumber-typed fields in sec-

• **Delay of information and blocking access to a communication channel:** LATENCY\_BUDGET Quality of Service policy, as defined in [\[1\]](#page-8-3) section 2.2.3.8

• **Masquerade or incorrect addressing of information:** DDS Security authentication plugin, as defined in [\[11\]](#page-8-13) section 8.3 "Authentication Plugin". In this concept, only Autentication at DomainParticipant level could be achieved, since all entities belonging to the same DomainParticipant level share the same symmetric key. This prevent entities external to DomainParticipant to have access to the DomainParticipant communication, but it does prevent to distinguish 2 different

entities that are authorized to communicate inside the DomainParticipant.

calculation, the AUTOSAR CRC library is used.

mainParticipant share the same name.c*[\(FO\\_RS\\_Dds\\_00008\)](#page-14-1)*

errors or fault, the Dds BSW should notify the Det module.

• **Corruption of information, asymmetric information sent from a sender to multiple receivers:** rtpsMessageChecksum under HeaderExtension submessage ([RTPS 2.5 or higher]). In absence of this feature, [\[11\]](#page-8-13) also provides message integrity verification built into its message authentication protocol. For CRC

• **Translation of these fault conditions errors:** In case of any communication

<span id="page-19-2"></span>**[CP\_SWS\_Dds\_CONSTR\_00712]**{DRAFT} **Topic name uniqueness** dThe Dds BSW module shall reject a configuration where different Topics belonging to the same Do-

20 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

of functional safety, and the mechanisms DDS offers to support them:

<span id="page-19-0"></span>**7.1.3 Safety Mechanisms**

cies) that can be used to support a safety argument.

tion 8.3.7 "RTPS Submessages"

"LATENCY\_BUDGET"

<span id="page-19-1"></span>**7.2 General Requirements**

ECUs.

Classic Platform

<span id="page-20-0"></span>**7.2.1 Communication requirements**

*[RS\\_Dds\\_00020\)](#page-14-6)*

*[RS\\_Dds\\_00020\)](#page-14-6)*

<span id="page-20-1"></span>**[CP\_SWS\_Dds\_CONSTR\_00725]**{DRAFT} **No data serialization** dThe Dds Bsw Module shall receive data as produced by applications into a DdsUpperLayerIPdu. No data serialization or data transformation shall be performed before the Dds BSW Mod-

During validation of configuration, the RTE configuration shall be checked. If any ISignal belonging to Dds BSW is linked to a Transformer, the validation shall return an error.c*[\(FO\\_RS\\_Dds\\_00001,](#page-14-2) [FO\\_RS\\_Dds\\_00004,](#page-14-3) [FO\\_RS\\_Dds\\_CONSTR\\_00006\)](#page-14-4)*

<span id="page-20-2"></span>**[CP\_SWS\_Dds\_00734]**{DRAFT} **DDS Data serialization** dThe Dds BSW shall perform the actual serialization of data into a DdsLowerLayerIPdu (refer to [Dds-](#page-51-0)[DataWriter](#page-51-0), field DdsLowerLayerIPduRef). On receiving side, the Dds BSW shall deserialize data to a DdsUpperLayerIPdu (refer to [DdsDataReader](#page-57-0), field DdsUpper-LayerIPdu) .c*[\(FO\\_RS\\_Dds\\_00001,](#page-14-2) [FO\\_RS\\_Dds\\_00004,](#page-14-3) [FO\\_RS\\_Dds\\_00019,](#page-14-5) [FO\\_-](#page-14-6)*

<span id="page-20-3"></span>**[CP\_SWS\_Dds\_00726]**{DRAFT} **RTPS compliance** dData produced into the DdsLowerLayerIPdu shall be compliant with the DDS Wire Interoperability protocol (RTPS) defined in [\[6\]](#page-8-8).c*[\(FO\\_RS\\_Dds\\_00002,](#page-14-7) [FO\\_RS\\_Dds\\_00017,](#page-14-8) [FO\\_RS\\_Dds\\_00019,](#page-14-5) [FO\\_-](#page-14-6)*

<span id="page-20-4"></span>**[CP\_SWS\_Dds\_00727]**{DRAFT} **DDS standard serialization/deserialization rules** dThe Dds BSW module shall serialize the payload according to the DDS standard serialization rules defined in section 7.4.3.5 of [\[13\]](#page-8-15).c*[\(FO\\_RS\\_Dds\\_00004,](#page-14-3) [FO\\_RS\\_-](#page-14-9)*

<span id="page-20-5"></span>**[CP\_SWS\_Dds\_00728]**{DRAFT} **DDS serialization of primitive types** dThe Dds BSW module shall serialize AUTOSAR primitive data types according to the standard serialization rules for the equivalent DDS PRIMITIVE\_TYPE defined in section 7.2.2.2

Table [7.1](#page-20-6) provides the equivalent DDS PRIMITIVE\_TYPEs for the primitive AUTOSAR

21 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

data type . For AUTOSAR CP data types, please refer to [\[14\]](#page-8-16), chapter 8.2

*[Dds\\_00007,](#page-14-9) [FO\\_RS\\_Dds\\_00019,](#page-14-5) [FO\\_RS\\_Dds\\_00020\)](#page-14-6)*

of [\[13\]](#page-8-15)c*[\(FO\\_RS\\_Dds\\_00004,](#page-14-3) [FO\\_RS\\_Dds\\_00007\)](#page-14-9)*

<span id="page-20-6"></span>**Type DDS Type Remark**

boolean Boolean uint8 Byte uint16 UInt16 uint32 UInt32 uint64 UInt64 sint8 Byte sint16 Int16 sint32 Int32 sint64 Int64 uint8\_least Byte uint16\_least UInt16 uint32\_least UInt32 sint8\_least Byte sint16\_least Int16

ule is invoked. (refer to [DdsDataWriter](#page-51-0), field DdsUpperLayerIPduRef).

Classic Platform

**Table 7.1: Serialization of primitive data types**

<span id="page-21-0"></span>**[CP\_SWS\_Dds\_00729]**{DRAFT} **DDS serialization of enumeration data types** dThe Dds BSW module shall serialize ImplementationDataType of category ENUMERATION (refer to chapter 5.5.4 of [\[4\]](#page-8-6)) according to the standard serialization rules for DDS ENUM\_TYPE defined in section 7.2.2.4.1.1 of [\[13\]](#page-8-15).c*[\(FO\\_RS\\_Dds\\_00004,](#page-14-3) [FO\\_RS\\_-](#page-14-9)*

<span id="page-21-1"></span>**[CP\_SWS\_Dds\_00730]**{DRAFT} **DDS serialization of ARRAY data type** dThe Dds BSW module shall serialize ImplementationDataType of category ARRAY (refer to chapter 5.3.4.4 of [\[4\]](#page-8-6)) according to the standard serialization rules for DDS AR-RAY\_TYPE defined in section 7.2.2.4.3 of [\[13\]](#page-8-15).c*[\(FO\\_RS\\_Dds\\_00004,](#page-14-3) [FO\\_RS\\_Dds\\_-](#page-14-9)*

<span id="page-21-2"></span>**[CP\_SWS\_Dds\_00731]**{DRAFT} **DDS serialization of STRUCTURE data type** dThe Dds BSW module shall serialize ImplementationDataType of category STRUCTURE (refer to chapter 7.2.2.4.4.1 of [\[4\]](#page-8-6)) according to the standard serialization rules for DDS STRUCT\_TYPE defined in section 7.4.3.5 of [\[13\]](#page-8-15). The Dds BSW module shall mark as optional all optional members of the structure (refer to section 7.2.2.4.4.5 of [\[13\]](#page-8-15).)c

<span id="page-21-3"></span>**[CP\_SWS\_Dds\_CONSTR\_00732]**{DRAFT} **DDS serialization of UNION data type** dImplementationDataType of category UNION (refer to chapter 7.2.2.4.4.2 of [\[4\]](#page-8-6)) are

The Dds BSW configuration validation shall fail in case a DdsTopic links an ImplementationDataType which contains an union.c*[\(FO\\_RS\\_Dds\\_00004,](#page-14-3) [FO\\_RS\\_Dds\\_00007\)](#page-14-9)*

<span id="page-21-4"></span>**[CP\_SWS\_Dds\_CONSTR\_00733]**{DRAFT} **DDS serialization of POINTER data type** dImplementationDataType of category POINTER (refer to chapter 7.2.2.4.6 of [\[4\]](#page-8-6))

The Dds BSW configuration validation shall fail in case a DdsTopic links an ImplementationDataType which contains a pointer.c*[\(FO\\_RS\\_Dds\\_00004,](#page-14-3) [FO\\_RS\\_Dds\\_00007\)](#page-14-9)*

<span id="page-21-5"></span>**[CP\_SWS\_Dds\_00735]**{DRAFT} **Encoding Format and Endianness of Strings in DDS** dThe Dds BSW module shall encode Strings according Section 7.4.1.1.2 of [\[13\]](#page-8-15).c

<span id="page-21-7"></span>**[CP\_SWS\_Dds\_00750]**{DRAFT} **DDS-security** dIn order to be compliant and to intercommunicate with other DDS systems, the Dds BSW module shall implement security

22 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

mechanisms by using DDS-Security Specification [\[11\]](#page-8-13).c*[\(FO\\_RS\\_Dds\\_00009\)](#page-14-10)*

sint32\_least Int32 float32 Float32 float64 Float64

*[Dds\\_00007\)](#page-14-9)*

*[00007\)](#page-14-9)*

*[\(FO\\_RS\\_Dds\\_00004,](#page-14-3) [FO\\_RS\\_Dds\\_00007\)](#page-14-9)*

not managed by the Dds BSW.

are not managed by the Dds BSW.

<span id="page-21-6"></span>**7.2.2 Security requirements**

*[\(FO\\_RS\\_Dds\\_00004,](#page-14-3) [FO\\_RS\\_Dds\\_00007\)](#page-14-9)*

Classic Platform

<span id="page-22-0"></span>**[CP\_SWS\_Dds\_00752]**{DRAFT} **MAC usage** dThe Dds BSW module shall guarantee data-integrity and message authentication at DomainParticipant level by adding a Message Authentication Code (MAC) to the message to be sent, calculated by using symmetric key algorithms. The resulting message shall still be DDSI-RTPS compliant.c

<span id="page-22-1"></span>**[CP\_SWS\_Dds\_00753]**{DRAFT} **CSM library usage** dThe Dds BSW shall configure, for each DomainParticipant, one reference to each CSM job needed: one job to calculate MAC (DdsDomainParticipantCsmAuthenticateJob) and one to check MAC of received messages (DdsDomainParticipantCsmVerifyJob). For configuration details, refer to DdsCryptoInfo. At sender side, the Dds BSW shall add the resulting MAC of DdsDomainParticipantCsmAuthenticateJob to each message of this DomainParticipant. At receiving side, the Dds BSW shall check the result of the DdsDomainPartici-

<span id="page-22-2"></span>**[CP\_SWS\_Dds\_CONSTR\_00754]**{DRAFT} **CSM job configuration** dThe CSM Dds-DomainParticipantCsmAuthenticateJob shall be configured to call CSM\_MacGenerate

The Dds BSW configuration validation shall fail in case the DdsDomainParticipantCsmAuthenticateJob/DdsDomainParticipantCsmVerifyJob related to the same DdsDomainParticipant link CSM jobs that are not configured with CSM\_MacGenerate and

<span id="page-22-3"></span>**[CP\_SWS\_Dds\_CONSTR\_00743]**{DRAFT} **CSM key configuration** dEach CSM authenticate/verify pair, related to a single DomainParticipant, shall use the same keys (only simmetric-key algorithms are supported). For each DomainParticipant, the CSM

The Dds BSW configuration validation shall fail in case the DdsDomainParticipantCsmAuthenticateJob/DdsDomainParticipantCsmVerifyJob related to the same DdsDo-

<span id="page-22-4"></span>**[CP\_SWS\_Dds\_00756]**{DRAFT} **MAC calculation failure** dIf the MAC calculation fails (e.g. the Csm\_MacGenerate() or Csm\_MacVerify() return any error), the Dds BSW module shall call the API Det\_ReportRuntimeError() with the DDS\_E\_CSM\_LIBRARY\_ERROR runtime error code and discard the message to be

In this case, during transmission the Dds BSW shall call the PduR\_DdsTxConfirmation

<span id="page-22-5"></span>**[CP\_SWS\_Dds\_00758]**{DRAFT} **MAC check failure** dAt receiving side, if the MAC check fails, the Dds BSW module shall call the API Det\_ReportRuntimeError() with the DDS\_E\_CSM\_CHECK\_FAILED rutime error code and discard the message.c*[\(FO\\_-](#page-14-10)*

23 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

and the DdsDomainParticipantCsmVerifyJob to call CSM\_MacVerify.

For configuration details, refer to DdsCryptoInfo.c*[\(FO\\_RS\\_Dds\\_00009\)](#page-14-10)*

mainParticipant link CSM jobs that are not configured with the same key.

For configuration details, refer to DdsCryptoInfo.c*[\(FO\\_RS\\_Dds\\_00009\)](#page-14-10)*

*[\(FO\\_RS\\_Dds\\_00009\)](#page-14-10)*

CSM\_MacVerify respectly.

sent.

*[RS\\_Dds\\_00009\)](#page-14-10)*

pantCsmVerifyJob.c*[\(FO\\_RS\\_Dds\\_00009\)](#page-14-10)*

used jobs shall be configured with the same keys.

function with result = E\_NOT\_OK.c*[\(FO\\_RS\\_Dds\\_00009\)](#page-14-10)*

Classic Platform

<span id="page-23-1"></span>**[CP\_SWS\_Dds\_00761]**{DRAFT} **Repetition or Insertion of Information** dThe Dds BSW module shall use submessages which have counters, e.g AckNack, Data and DataFrag, etc., to guarantee safety mechanisms against Repetition or Insertion of Information faults. At receiving side, if a message with a duplicated counter is received, the Dds BSW module shall discard the message and call the API Det\_ReportRuntimeError() with the DDS\_E\_SAMPLE\_REJECTED runtime error

<span id="page-23-2"></span>**[CP\_SWS\_Dds\_00762]**{DRAFT} **Loss or Incorrect sequence of Information** dThe Dds BSW module shall use submessages which have counters, e.g AckNack, Data and DataFrag, etc., to guarantee safety mechanisms against Loss or Incorrect sequence of Information faults. At receiving side, if a message with a non-consecutive counter is received, the Dds BSW module shall discard the message and call the API Det\_ReportRuntimeError() with the DDS\_E\_SAMPLE\_LOST runtime error code.c

<span id="page-23-3"></span>**[CP\_SWS\_Dds\_00763]**{DRAFT} **Delay of Information** dThe Dds BSW module shall use QoSs able to monitor timeouts, such as DEADLINE, LATENCY\_BUDGET, LIFES-PAN and TIME\_BASED\_FILTER (refer respectively to [DdsDeadline](#page-72-0), [DdsLaten](#page-73-0)[cyBudget](#page-73-0), [DdsLifespan](#page-81-0) and [DdsTimeBasedFilter](#page-77-0)) to guarantee safety mechanisms against Delay of Information fault (take [\[1\]](#page-8-3) for details on those QoS policies). At sending side, if some timing contraint is not fullfilled, the Dds BSW module shall discard the message and call the API Det\_ReportRuntimeError() with the DDS\_E\_SENDER\_TIMING\_MISSED runtime error code. At receiving side, if some timing contraint is not fullfilled, the Dds BSW module shall discard the message and call the API Det\_ReportRuntimeError() with the DDS\_E\_RECEIVER\_TIMING\_MISSED

<span id="page-23-4"></span>**[CP\_SWS\_Dds\_00766]**{DRAFT} **Corruption of Information** dThe Dds BSW module use CRC check to guarantee safety mechanisms against Corruption of Information

<span id="page-23-5"></span>**[CP\_SWS\_Dds\_00769]**{DRAFT} **CRC check failure** dOn received side, if the CRC check fails, the Dds BSW module shall call the API Det\_ReportRuntimeError() with the DDS\_E\_CRC\_CHECK\_FAILED runtime error code and discard the message.c*[\(FO\\_-](#page-14-11)*

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[3\]](#page-8-5) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

24 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

runtime error code.c*[\(FO\\_RS\\_Dds\\_00005,](#page-14-12) [FO\\_RS\\_Dds\\_00010\)](#page-14-11)*

<span id="page-23-0"></span>**7.2.3 Safety requirements**

code.c*[\(FO\\_RS\\_Dds\\_00010\)](#page-14-11)*

*[\(FO\\_RS\\_Dds\\_00010\)](#page-14-11)*

fault.c*[\(FO\\_RS\\_Dds\\_00010\)](#page-14-11)*

<span id="page-23-6"></span>**7.3 Error Classification**

*[RS\\_Dds\\_00010\)](#page-14-11)*

BSW modules.

Classic Platform

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* Module not initialized DDS\_E\_UNINIT 0x00 Null pointer has been passed as an argument DDS\_E\_PARAM\_POINTER 0x02 Invalid Upper Layer PduId DDS\_E\_U\_PDUID\_INVALID 0x03 Invalid Lower Layer PduId DDS\_E\_L\_PDUID\_INVALID 0x04

*Type of error Related error code Error value* Upper layer module request rejected DDS\_E\_U\_PDUID\_REJECTED 0x10 Lower layer notify ignored DDS\_E\_L\_PDUID\_IGNORED 0x11 CSM library error DDS\_E\_CSM\_LIBRARY\_ERROR 0x30 CSM check error DDS\_E\_CSM\_CHECK\_FAILED 0x40 CRC check failed DDS\_E\_CRC\_CHECK\_FAILED 0x41 Sample rejected DDS\_E\_SAMPLE\_REJECTED 0x42 Sample lost DDS\_E\_SAMPLE\_LOST 0x43 Timing constraints missed at receiver side DDS\_E\_RECEIVER\_TIMING\_MISSED 0x44 Timing constraints missed at sender side DDS\_E\_SENDER\_TIMING\_MISSED 0x45 Internal error DDS\_INTERNAL\_ERROR 0x46

25 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

the respective subsections below.

**[CP\_SWS\_Dds\_00772]**{DRAFT} d

<span id="page-24-0"></span>**7.3.1 Development Errors**

<span id="page-24-1"></span>**7.3.2 Runtime Errors**

<span id="page-24-2"></span>**7.3.3 Production Errors**

There are no production errors.

<span id="page-24-3"></span>**7.3.4 Extended Production Errors**

There are no extended production errors.

**[CP\_SWS\_Dds\_00773]**{DRAFT} d

c*()*

c*()*

Classic Platform

<span id="page-25-0"></span>**8 API specification**

**[CP\_SWS\_Dds\_00801]**{DRAFT} d

In this chapter all types included from the following files are listed.

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

Csm Rte\_Csm\_Type.h Crypto\_OperationModeType

ComStack\_Types.h PduLengthType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

StbM.h StbM\_VirtualLocalTimeType

*Comment* The content of the initialization data structure is implementation

<span id="page-25-4"></span>specific

26 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

*Description* This is the type of the data structure containing the initialization data for Dds.

Std\_Types.h Std\_VersionInfoType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

implementation specific *Type* –

**Tags:** atp.Status=draft

<span id="page-25-1"></span>**8.1 Imported types**

<span id="page-25-2"></span>**8.2 Type definitions**

<span id="page-25-3"></span>**8.2.1 Dds\_ConfigType**

*Kind* Structure

*Available via* Dds.h

*Elements*

c*()*

**[CP\_SWS\_Dds\_00802]**{DRAFT} d

*Name* Dds\_ConfigType (draft)

ComStack\_Types

StbM

c*()*

Classic Platform

<span id="page-26-0"></span>**8.3 Function definitions**

<span id="page-26-7"></span>**[CP\_SWS\_Dds\_00810]**{DRAFT} d

)

*Service Name* Dds\_Init (draft) *Syntax* void Dds\_Init (

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dds.h

<span id="page-26-5"></span>**8.3.2 Dds\_GetVersionInfo**

*Service ID [hex]* 0x01

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-26-6"></span>**[CP\_SWS\_Dds\_00820]**{DRAFT} d

*Service Name* Dds\_GetVersionInfo (draft) *Syntax* void Dds\_GetVersionInfo (

)

*[BSW\\_00101\)](#page-14-13)*

<span id="page-26-1"></span>**8.3.1 Dds\_Init**

This is a list of functions provided for upper layer modules.

[const Dds\\_ConfigType\\*](#page-25-4) Dds\_ConfigPtr

*Parameters (in)* Dds\_ConfigPtr Pointer to a selected configuration structure

*Description* This service initializes interfaces and variables of the AUTOSAR Dds layer.

<span id="page-26-2"></span>**[CP\_SWS\_Dds\_00811]**{DRAFT} **Dds\_Init behaviour** dThe function Dds\_Init shall initialize all module-related variables and constants according configuration.c*[\(SRS\\_-](#page-14-13)*

<span id="page-26-3"></span>**[CP\_SWS\_Dds\_00812]**{DRAFT} **Dds\_Init - Entity state** dThe function Dds\_Init shall

<span id="page-26-4"></span>**[CP\_SWS\_Dds\_00813]**{DRAFT} **Dds\_Init - Buffer state** dThe function Dds\_Init shall

5

27 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

Std\_VersionInfoType\* versioninfo

**Tags:** atp.Status=draft

c*[\(SRS\\_BSW\\_00405,](#page-15-0) [SRS\\_BSW\\_00101,](#page-14-13) [SRS\\_BSW\\_00414\)](#page-15-1)*

initialize all Entities to "enabled" state.c*[\(SRS\\_BSW\\_00101\)](#page-14-13)*

empty all internal buffers.c*[\(SRS\\_BSW\\_00101\)](#page-14-13)*

Classic Platform

4

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

c*[\(SRS\\_BSW\\_00402,](#page-15-2) [SRS\\_BSW\\_00407,](#page-15-3) [SRS\\_BSW\\_00411,](#page-15-4) [SRS\\_BSW\\_00374,](#page-15-5)*

<span id="page-27-0"></span>**[CP\_SWS\_Dds\_00821]**{DRAFT} **Dds\_GetVersion - Null VersionInfoPtr** dIf development error detection for the Dds module is enabled, then the function Dds\_GetVersionInfo shall check whether the parameter VersioninfoPtr is a NULL pointer (NULL\_PTR). If VersioninfoPtr is a NULL pointer, then the function Dds\_GetVersionInfo shall raise the development error DDS\_E\_PARAM\_POINTER.c

The Dds module provides the Dds\_Transmit function so that the PDU Router is able to

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* Dds.h

*[\(SRS\\_BSW\\_00003\)](#page-14-14)*

<span id="page-27-1"></span>**8.3.3 Dds\_Transmit**

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dds.h

*Sync/Async* Synchronous

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

initiate the transmission of a upper layer I-PDU.

*Syntax* Std\_ReturnType Dds\_Transmit (

)

*Description* Request for transmitting a message.

**Tags:** atp.Status=draft

*[SRS\\_BSW\\_00379,](#page-15-6) [SRS\\_BSW\\_00003,](#page-14-14) [SRS\\_BSW\\_00318\)](#page-15-7)*

PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

c*[\(SRS\\_BSW\\_00402,](#page-15-2) [SRS\\_BSW\\_00407,](#page-15-3) [SRS\\_BSW\\_00411,](#page-15-4) [SRS\\_BSW\\_00374,](#page-15-5)*

28 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

<span id="page-27-2"></span>**[CP\_SWS\_Dds\_00831]**{DRAFT} d

*Service Name* Dds\_Transmit (draft)

*[SRS\\_BSW\\_00379,](#page-15-6) [SRS\\_BSW\\_00003,](#page-14-14) [SRS\\_BSW\\_00318\)](#page-15-7)*

Classic Platform

<span id="page-28-0"></span>**[CP\_SWS\_Dds\_00851]**{DRAFT} **Internal transmission buffer presence** dThe Dds module shall manage an internal buffer where to save incoming upper layer I-PDUs.

<span id="page-28-1"></span>**[CP\_SWS\_Dds\_00852]**{DRAFT} **Dds\_Transmit - Error conditions** dThe function Dds\_Transmit shall call the Det\_ReportError, if development error detection is enabled

Besides the function Dds\_Transmit shall call the API PduR\_DdsTxConfirmation

<span id="page-28-2"></span>**[CP\_SWS\_Dds\_00854]**{DRAFT} **Dds\_Transmit - DDS\_E\_U\_PDUID\_REJECTED** dIf upper layer module request cannot be accepted or the internal buffer is full, Dds\_Transmit shall call the API Det\_ReportRuntimeError with the runtime error code

Besides the function Dds\_Transmit shall call the API PduR\_DdsTxConfirmation with

<span id="page-28-3"></span>**[CP\_SWS\_Dds\_00855]**{DRAFT} **Dds\_Transmit - E\_OK** dIf upper layer module request can be accepted, Dds\_Transmit shall store the upper layer I-PDU into the internal buffer, update the buffer offset which indicates where to save new I-PDUs and return

Every lower layer I-PDU which is received by the Ethernet Interface is given to the PDU Router by means of the SoAd. The PDU Router routes those I-PDU to the Dds

29 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

The size of the buffer shall be configurable.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-14-15)*

and if function call has failed because of the following reasons:

• PduInfoPtr equals NULL\_PTR (DDS\_E\_PARAM\_POINTER).

• Invalid upper layer TxPduId (DDS\_E\_U\_PDUID\_INVALID).

DDS\_E\_U\_PDUID\_REJECTED and then return E\_NOT\_OK.

• Dds module is not initialized (DDS\_E\_UNINIT)

with result = E\_NOT\_OK.

result = E\_NOT\_OK.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-14-15)*

This is a list of functions provided for other modules.

reception interface invoking the Dds\_RxIndication callback.

E\_OK.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-14-15)*

<span id="page-28-5"></span>**8.4.1 Dds\_RxIndication**

<span id="page-28-4"></span>**8.4 Callback notifications**

c*[\(FO\\_RS\\_Dds\\_00015\)](#page-14-15)*

Classic Platform

to a buffer (SduDataPtr) containing the PDU, and the MetaData

**[CP\_SWS\_Dds\_00841]**{DRAFT} d

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dds.h

c*[\(FO\\_RS\\_Dds\\_00016\)](#page-14-16)*

c*()*

*Sync/Async* Synchronous

*Service Name* Dds\_RxIndication (draft) *Syntax* void Dds\_RxIndication (

)

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Description* Indication of a received PDU from the PDU Router interface module.

*Parameters (in)* RxPduId ID of the received PDU.

**Tags:** atp.Status=draft

size of the buffer shall be configurable.c*[\(FO\\_RS\\_Dds\\_00016\)](#page-14-16)*

• Dds module is not initialized (DDS\_E\_UNINIT)

enabled and if function call has failed because of the following reasons:

• PduInfoPtr equals NULL\_PTR (DDS\_E\_PARAM\_POINTER).

code DDS\_E\_L\_PDUID\_IGNORED and return.c*[\(FO\\_RS\\_Dds\\_00016\)](#page-14-16)*

layer I-PDU into the internal buffer and return.c*[\(FO\\_RS\\_Dds\\_00016\)](#page-14-16)*

• Invalid lower layer RxPduId (DDS\_E\_L\_PDUID\_INVALID).

const PduInfoType\* PduInfoPtr

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

<span id="page-29-0"></span>**[CP\_SWS\_Dds\_00864]**{DRAFT} **Internal reception buffer presence** dThe Dds module shall manage an internal buffer where to save incoming lower layer I-PDUs. The

<span id="page-29-1"></span>**[CP\_SWS\_Dds\_00861]**{DRAFT} **Dds\_RxIndication - Error conditions** dThe function Dds\_RxIndication shall call the Det\_ReportError, if development error detection is

<span id="page-29-2"></span>**[CP\_SWS\_Dds\_00862]**{DRAFT} **Dds\_RxIndication - DDS\_E\_L\_PDUID\_IGNORED** dIf lower layer module I-PDU reception cannot be accepted or the internal buffer is full, Dds\_RxIndication shall call the API Det\_ReportRuntimeError with the runtime error

<span id="page-29-3"></span>**[CP\_SWS\_Dds\_00863]**{DRAFT} **Dds\_RxIndication - OK condition** dIf lower layer module I-PDU reception can be accepted, the Dds\_RxIndication shall store the lower

30 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

Classic Platform

<span id="page-30-0"></span>**8.4.2 Dds\_TxConfirmation**

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dds.h

c*[\(FO\\_RS\\_Dds\\_00015\)](#page-14-15)*

<span id="page-30-3"></span>**8.4.3 Dds\_TriggerTransmit**

*Service ID [hex]* 0x41

*Sync/Async* Synchronous

**[CP\_SWS\_Dds\_00835]**{DRAFT} d

*Service Name* Dds\_TriggerTransmit (draft)

)

c*()*

*Sync/Async* Synchronous

**[CP\_SWS\_Dds\_00843]**{DRAFT} d

*Service Name* Dds\_TxConfirmation (draft) *Syntax* void Dds\_TxConfirmation (

)

a PDU.

**Tags:** atp.Status=draft

• Dds module is not initialized (DDS\_E\_UNINIT)

input parameters and return.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-14-15)*

*Syntax* Std\_ReturnType Dds\_TriggerTransmit (

PduIdType TxPduId, PduInfoType\* PduInfoPtr

• Invalid lower layer TxPduId (DDS\_E\_L\_PDUID\_INVALID).

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The PDU Router interface module confirms the transmission of a PDU, or the failure to transmit

<span id="page-30-1"></span>**[CP\_SWS\_Dds\_00871]**{DRAFT}**Dds\_TxConfirmation - Error conditions** dThe function Dds\_TxConfirmation() shall call the Det\_ReportError(), if development error detec-

<span id="page-30-2"></span>**[CP\_SWS\_Dds\_00872]**{DRAFT} **Dds\_TxConfirmation behaviour** dDds\_TxConfirmation shall call the API PduR\_DdsTxConfirmation with the same

5

31 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

tion is enabled and if function call has failed because of the following reasons:

Classic Platform

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

4

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

<span id="page-31-0"></span>**[CP\_SWS\_Dds\_00881]**{DRAFT} **Dds\_TriggerTransmit - Error conditions** dThe function Dds\_TriggerTransmit() shall call the Det\_ReportError(), if development error detection is enabled and if function call has failed because of the following reasons:

<span id="page-31-1"></span>**[CP\_SWS\_Dds\_00882]**{DRAFT} **Dds\_TriggerTransmit behaviour** dWithin the function Dds\_TriggerTransmit(), the Dds BSW shall copy the contents of its I-PDU transmit buffer to the PDU buffer given by PduInfoPtr->SduDataPtr and update PduInfoPtr-

<span id="page-31-2"></span>**[CP\_SWS\_Dds\_00883]**{DRAFT} **Dds\_TriggerTransmit - Error conditions** dIf another Dds\_TriggerTransmit() request on the same PduId is not yet completed, the function Dds\_TriggerTransmit() shall call the Det\_ReportRuntimeError() with the code

<span id="page-31-3"></span>**[CP\_SWS\_Dds\_00884]**{DRAFT} **Dds\_TriggerTransmit limitation** dThe Dds\_TriggerTransmit function can be called only by lower-layer module. During validation of configuration, the LdCom configuration shall be checked. If any I-PDU belonging to Dds BSW has a non NULL value for LdComTxTriggerTrasmit, the

32 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

>SduLength with length of the copied data accordingly.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-14-15)*

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

**Tags:** atp.Status=draft

• Dds module is not initialized (DDS\_E\_UNINIT)

DDS\_E\_L\_PDUID\_IGNORED.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-14-15)*

validation shall return an error.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-14-15)*

• PduInfoPtr equals NULL\_PTR (DDS\_E\_PARAM\_POINTER).

• Invalid lower layer TxPduId (DDS\_E\_L\_PDUID\_INVALID).

*Parameters (out)* None

*Available via* Dds.h

c*[\(FO\\_RS\\_Dds\\_00015\)](#page-14-15)*

c*()*

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

Classic Platform

Following functions are called directly by Basic Software Scheduler. They have no

<span id="page-32-2"></span>**[CP\_SWS\_Dds\_00825]**{DRAFT} **Dds\_RxMainFunction** dThe Dds\_RxMainFunction() should check if any PDU is present into internal reception buffer. If so, the Dds\_RxMainFunction() shall perform all the DDS Middleware stuff (deserialization, QoS managment, safety and security tasks) on received data.c*[\(FO\\_RS\\_Dds\\_00016\)](#page-14-16)*

<span id="page-32-3"></span>**[CP\_SWS\_Dds\_00826]**{DRAFT} **Dds\_RxMainFunction - Error conditions** dIf, during processing of the Dds\_RxMainFunction() function any error or violation occurres, the Dds\_RxMainFunction shall call the Det\_ReportRuntimeError() with the DDS\_INTERNAL\_ERROR code, drop received data and return.c*[\(FO\\_RS\\_Dds\\_00016\)](#page-14-16)*

<span id="page-32-4"></span>**[CP\_SWS\_Dds\_00827]**{DRAFT} **Dds\_RxMainFunction - OK conditions** dIf, during processing of the Dds\_RxMainFunction() function, everything is ok, the Dds\_RxMainFunction shall find the proper readers to manage the reception of data and shall call the API PduR\_SoAdRxIndication with the resulting upper layer I-PDU as

5

33 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

return value and no parameter. All functions shall be non-reentrant

*Description* Scheduled function of the Dds module for reception purpose

c*[\(SRS\\_BSW\\_00424,](#page-15-8) [SRS\\_BSW\\_00433,](#page-15-9) [SRS\\_BSW\\_00373\)](#page-15-10)*

**Tags:** atp.Status=draft

<span id="page-32-0"></span>**8.5 Scheduled functions**

<span id="page-32-1"></span>**8.5.1 Dds\_RxMainFunction**

*Service ID [hex]* 0x10

*Available via* SchM\_Dds.h

input parameter.c*[\(FO\\_RS\\_Dds\\_00016\)](#page-14-16)*

<span id="page-32-5"></span>**8.5.2 Dds\_TxMainFunction**

*Service ID [hex]* 0x11

<span id="page-32-7"></span>**[CP\_SWS\_Dds\_00824]**{DRAFT} d

*Service Name* Dds\_TxMainFunction (draft) *Syntax* void Dds\_TxMainFunction ( void )

<span id="page-32-6"></span>**[CP\_SWS\_Dds\_00823]**{DRAFT} d

*Service Name* Dds\_RxMainFunction (draft) *Syntax* void Dds\_RxMainFunction ( void )

Classic Platform

been configured then this callout shall be called.

confirms the transmission of a PDU, or the failure to

communication interface module.

transmit a PDU.

4

<span id="page-33-0"></span>**[CP\_SWS\_Dds\_00828]**{DRAFT} **Dds\_TxMainFunction** dThe Dds\_TxMainFunction() should check if any PDU is present into internal transmission buffer. If so, the Dds\_TxMainFunction() shall perform all the DDS Middleware stuff (QoS managment,

<span id="page-33-1"></span>**[CP\_SWS\_Dds\_00829]**{DRAFT} **Dds\_TxMainFunction - Error conditions** dIf, during processing of the Dds\_TxMainFunction() function any error or violation occurres, the Dds\_TxMainFunction shall call the Det\_ReportRuntimeError() with the DDS\_INTERNAL\_ERROR code, shall call the PduR\_DdsTxConfirmation with result

<span id="page-33-2"></span>**[CP\_SWS\_Dds\_00830]**{DRAFT} **Dds\_TxMainFunction - OK conditions** dIf, during processin of the Dds\_RxMainFunction() function, everything is ok, the Dds\_TxMainFunction shall find the proper writers to manage the transmission of data and shall call the API PduR\_DdsTransmit with the resulting lower layer I-PDU as input

safety and security tasks, serialization) on received data.c*[\(FO\\_RS\\_Dds\\_00016\)](#page-14-16)*

= E\_NOT\_OK, shall drop received data and return.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-14-15)*

In this chapter all interfaces required from other modules are listed.

Det\_ReportError Det.h Service to report development errors.

PduR\_DdsTransmit (draft) PduR\_Dds.h Requests transmission of a PDU.

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

PduR\_DdsRxIndication (draft) PduR\_Dds.h Indication of a received PDU from a lower layer

PduR\_DdsTxConfirmation (draft) PduR\_Dds.h The lower layer communication interface module

34 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

*API Function Header File Description*

*Description* Scheduled function of the Dds module for transmission purpose

**Tags:** atp.Status=draft

c*[\(SRS\\_BSW\\_00424,](#page-15-8) [SRS\\_BSW\\_00433,](#page-15-9) [SRS\\_BSW\\_00373\)](#page-15-10)*

*Available via* SchM\_Dds.h

parameter.c*[\(FO\\_RS\\_Dds\\_00015\)](#page-14-15)*

<span id="page-33-3"></span>**8.6 Expected interfaces**

<span id="page-33-4"></span>**8.6.1 Mandatory interfaces**

c*()*

**[CP\_SWS\_Dds\_00832]**{DRAFT} d

Classic Platform

Length data bytes, using the polynomial

This CRC routine is used by E2E Profile 7.

and stores the MAC in the memory location pointed

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on

Length data bytes.

0x42F0E1EBA9EA3693.

to by the MAC pointer.

generated with the given data.

return of the function call).

Global Time Base) in standard format.

<span id="page-34-0"></span>**8.6.2 Optional interfaces**

c*()*

None.

**[CP\_SWS\_Dds\_00833]**{DRAFT} d

<span id="page-34-1"></span>**8.6.3 Configurable interfaces**

*API Function Header File Description*

Crc\_CalculateCRC32 Crc.h This service makes a CRC32 calculation on Crc\_

Crc\_CalculateCRC64 Crc.h This service makes a CRC64 calculation on Crc\_

Csm\_MacGenerate Csm.h Uses the given data to perform a MAC generation

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is

StbM\_GetCurrentTime StbM.h Returns a time value (Local Time Base derived from

35 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

Classic Platform

<span id="page-35-0"></span>**9 Sequence diagrams**

<span id="page-35-2"></span>**9.1.1 Dds message transmission**

<span id="page-35-3"></span>**9.1.2 Dds message transmission confirmation**

**Figure 9.1: Dds transmission path**

**Figure 9.2: Dds transmission confirmation path**

36 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

<span id="page-35-1"></span>**9.1 Transmission**

Classic Platform

<span id="page-36-0"></span>**9.2 Reception**

<span id="page-36-1"></span>**9.2.1 Dds received indication event**

**Figure 9.3: Dds reception path**

37 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

Classic Platform

<span id="page-37-0"></span>**10 Configuration specification**

<span id="page-37-1"></span>**10.1 How to read this chapter**

**SWS Item [ECUC\_Dds\_00001]**

**Description** Configuration of the Dds module.

**Container Name Multiplicity Scope / Dependency**

In the picture below, the UML diagram of Dds BSW is shown:

**Module Name** Dds

**Post-Build Variant Support** true

SWS\_BSWGeneral.

<span id="page-37-3"></span>**10.2.1 Dds**

**Included Containers**

Dds.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-37-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-37-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

intend to leave Chapter [10.1](#page-37-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-88-0) specifies published information of the module Dds.

<span id="page-37-2"></span>**10.2 Containers and configuration parameters**

The following chapters summarize all configuration parameters.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[DdsConfig](#page-41-1) 1 This container contains the configuration parameters and sub

[DdsGeneral](#page-38-1) 1 This container contains the general configuration parameters of the DDS.

38 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

<span id="page-37-4"></span>containers of the AUTOSAR Dds module.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Classic Platform

+subContainer

+subContainer

DdsGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

+container

DdsConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.1: Dds model**

**Description** This container contains the general configuration parameters of the DDS.

<span id="page-38-1"></span>**Tags:** atp.Status=draft

**Description** Switches the development error detection and notification on or off.

**Tags:** atp.Status=draft

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

39 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

Dds: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-38-0"></span>**10.2.2 Dds General**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DdsGeneral](#page-38-1)

**SWS Item [ECUC\_Dds\_00130]**

**Parameter Name** DdsLowerLayerIPduBufferSize

**SWS Item [ECUC\_Dds\_00002]**

**SWS Item [ECUC\_Dds\_00003] Parameter Name** DdsDevErrorDetect **Parent Container** [DdsGeneral](#page-38-1)

**Type** EcucBooleanParamDef

**Container Name** DdsGeneral **Parent Container** [Dds](#page-37-4)

Classic Platform

AUTOSAR CP R22-11

DdsIPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter defines the cycle time in seconds of the periodic call of the Dds\_Rx

**Link time** –

**Post-build time** –

**Description** This parameter defines the cycle time in seconds of the periodic call of the Dds\_Tx

**Link time** –

**Post-build time** –

5

40 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

MainFunction.

MainFunction.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** This parameter defines the lower layer IPdu buffer size in byte. **Tags:** atp.Status=draft

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DdsGeneral](#page-38-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DdsGeneral](#page-38-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DdsGeneral](#page-38-1)

**SWS Item [ECUC\_Dds\_00129]**

**Parameter Name** DdsUpperLayerIPduBufferSize

**SWS Item [ECUC\_Dds\_00127] Parameter Name** DdsMainTxFunctionPeriod

**Type** EcucFloatParamDef

**SWS Item [ECUC\_Dds\_00004] Parameter Name** DdsMainRxFunctionPeriod

**Type** EcucFloatParamDef

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

Classic Platform

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

41 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Description** This parameter defines the upper layer IPdu buffer size in byte. **Tags:** atp.Status=draft

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DdsGeneral](#page-38-1)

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

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

Classic Platform

DdsGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-41-0"></span>**10.2.3 Dds Config**

**SWS Item [ECUC\_Dds\_00005]**

**Container Name** DdsConfig **Parent Container** [Dds](#page-37-4)

+container

Dds: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> DdsDevErrorDetect: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

DdsMainRxFunctionPeriod: EcucFloatParamDef

DdsMainTxFunctionPeriod: EcucFloatParamDef

DdsSynchronizedTimeBaseRef: EcucReferenceDef

requiresSymbolicNameValue = true

DdsUpperLayerIPduBufferSize: EcucIntegerParamDef

DdsLowerLayerIPduBufferSize: EcucIntegerParamDef

**Figure 10.2: Dds General**

<span id="page-41-1"></span>5

42 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

Classic Platform

AUTOSAR CP R22-11

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMSynchronizedTimeBaseIdentifier: EcucIntegerParamDef

symbolicNameValue = true

+parameter

min = 0 max = 65535

+destination

"Domain Participant" to which the current node belongs. One node can belong to more than one Domain Participant. One node can communicate only with other nodes beloning to the

> DdsIPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

4

**Description** This container contains the configuration parameters and sub containers of the

[DdsDomainParticipant](#page-46-0) 1..\* This container represents the configuration of one single

[DdsIPdu](#page-43-0) 1..\* This container contains the configuration of the IPdus used by

+subContainer

**Figure 10.3: Dds Config**

43 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

In the picture below, the UML diagram of DdsIPdu template is shown:

+subContainer

same Domain Participant. **Tags:** atp.Status=draft

the Dds module **Tags:** atp.Status=draft

AUTOSAR Dds module. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

Dds: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

DdsConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

**Configuration Parameters**

**Included Containers**

<span id="page-42-0"></span>**10.2.3.1 DdsIPdu**

Classic Platform

DdsIPduDirection: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

**SWS Item [ECUC\_Dds\_00006]**

**SWS Item [ECUC\_Dds\_00008] Parameter Name** DdsIPduDirection **Parent Container** [DdsIPdu](#page-43-0)

**Description** Identify the direction of the IPdu.

**Type** EcucEnumerationParamDef

**Container Name** DdsIPdu **Parent Container** [DdsConfig](#page-41-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Multiplicity Configuration Class**

**Configuration Parameters**

DdsIPduSide: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> DdsIPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference +destination

DdsIPduHandleId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 65535

**Description** This container contains the configuration of the IPdus used by the Dds module

**Link time** –

5

44 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-43-0"></span>**Figure 10.4: Dds IPdu**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPdu)

RECEIVE: EcucEnumerationLiteralDef

SEND: EcucEnumerationLiteralDef

UPPER: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

LOWER: EcucEnumerationLiteralDef

DdsConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsIPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

Classic Platform

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

**Range**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [DdsIPdu](#page-43-0)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00009] Parameter Name** DdsIPduSide **Parent Container** [DdsIPdu](#page-43-0)

**Description** Identify the side of the IPdu.

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** DdsIPduRef **Parent Container** [DdsIPdu](#page-43-0)

**SWS Item [ECUC\_Dds\_00010]**

**Value Configuration Class**

**Range**

**Value Configuration Class**

**SWS Item [ECUC\_Dds\_00011] Parameter Name** DdsIPduHandleId

**Value Configuration Class**

RECEIVE IPdu for receiving.

SEND IPdu for sending.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Pdu Identifier assigned by Dds Module. Used by PduR for trasmission/reception APIs.

**Pre-compile time** X All Variants

LOWER Lower layer IPdu for Dds.

UPPER Upper layer IPdu for Dds.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

45 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Classic Platform

4

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

In the picture below, the UML diagram of DdsDomainParticipant container is shown

+subContainer

+subContainer

+subContainer

**Figure 10.5: Dds Domain Participant**

46 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

+subContainer

+subContainer

+parameter

DdsDomainParticipantQoS: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsDomainParticipantId: EcucIntegerParamDef

min = 0 max = 65534

DdsDomainParticipantCryptoInfo: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsPublisher: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

DdsSubscriber: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

DdsTopic: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Tags:** atp.Status=draft

**Description** Reference to the global Pdu.

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-45-0"></span>**10.2.3.2 DdsDomainParticipant**

DdsConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

Classic Platform

**SWS Item [ECUC\_Dds\_00012] Container Name** DdsDomainParticipant

**SWS Item [ECUC\_Dds\_00014] Parameter Name** DdsDomainParticipantId **Parent Container** [DdsDomainParticipant](#page-46-0)

**Type** EcucIntegerParamDef

**Description** Identifier of a Dds Domain Participant.

**Container Name Multiplicity Scope / Dependency**

Participant.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** This container represents the configuration of one single "Domain Participant" to which

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: inter-ECU - this value shall be shared between configurations.

be used by Entities belonging to this DomainParticipant. If it is not present, it means that not security mechanism is

**Link time** –

**Post-build time** –

[DdsDomainParticipantCryptoInfo](#page-48-0) 0..1 This container contains the configuration of the Crypto service to

[DdsDomainParticipantQoS](#page-47-1) 0..1 This container represents the configuration of QoS supported by

[DdsPublisher](#page-49-0) 0..\* This container represents the configuration of one Publisher.

[DdsSubscriber](#page-55-0) 0..\* This container represents the configuration of a Subscriber.

[DdsTopic](#page-61-0) 1..\* This container represents the configuration of one Topic.

47 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

supported.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

the Dds DomainParticipant. **Tags:** atp.Status=draft

<span id="page-46-0"></span>the current node belongs. One node can belong to more than one Domain Participant. One node can communicate only with other nodes beloning to the same Domain

Only entities that belong to the same domain participant can communicate each other.

**Parent Container** [DdsConfig](#page-41-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Included Containers**

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**Configuration Parameters**

Classic Platform

**10.2.3.2.1 DdsDomainParticipantQoS**

**SWS Item [ECUC\_Dds\_00013] Container Name** DdsDomainParticipantQoS **Parent Container** [DdsDomainParticipant](#page-46-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

[paragraph](#page-86-1) [10.2.3.3.20](#page-86-1)

shown

**Included Containers**

**Description** This container represents the configuration of QoS supported by the Dds Domain

**Link time** –

**Post-build time** –

[DdsEntityFactory](#page-86-0) 0..1 If present, this container indicates that Dds ENTITY\_FACTORY

[DdsUserData](#page-64-2) 0..1 If present, this container indicates that Dds USER\_DATA QoS is

**DdsUserData** For description of this subcontainer, please refer to [paragraph](#page-64-3) [10.2.3.3.1](#page-64-3)

**DdsEntityFactory** For description of this subcontainer, please refer to

In the picture below, the UML diagram of DdsDomainParticipantCryptoInfo container is

48 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

QoS is supported by this DomainParticipant.

supported by this DomainParticipant.

<span id="page-47-1"></span>Participant.

**Container Name Multiplicity Scope / Dependency**

<span id="page-47-0"></span>**10.2.3.2.2 DdsDomainParticipantCryptoInfo**

**Tags:** atp.Status=draft

Classic Platform

DdsDomainParticipantCsmAuthenticateJob: EcucReferenceDef

+reference +destination

DdsDomainParticipantCsmVerifyJob: EcucReferenceDef

**Figure 10.6: Dds DomainParticipant Crypto Info**

**Description** This container contains the configuration of the Crypto service to be used by Entities

If it is not present, it means that not security mechanism is supported.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

belonging to this DomainParticipant.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

49 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Tags:** atp.Status=draft

**Description** The reference to the CSM job to be used to authenticate data. **Tags:** atp.Status=draft

+reference +destination

lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-48-0"></span>lowerMultiplicity = 1 upperMultiplicity = 1

DdsDomainParticipantCryptoInfo: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**SWS Item [ECUC\_Dds\_00015]**

**Parent Container** [DdsDomainParticipant](#page-46-0)

**SWS Item [ECUC\_Dds\_00020]**

**Type** Reference to CsmJob

**Parameter Name** DdsDomainParticipantCsmAuthenticateJob

**Parent Container** [DdsDomainParticipantCryptoInfo](#page-48-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Configuration Parameters**

**Container Name** DdsDomainParticipantCryptoInfo

+subContainer

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

Classic Platform

AUTOSAR CP R22-11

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

**10.2.3.2.3 DdsPublisher**

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

DdsPublisher: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** DdsDomainParticipantCsmVerifyJob **Parent Container** [DdsDomainParticipantCryptoInfo](#page-48-0)

**Description** The reference to the CSM job to be used to verify data. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

In the picture below, the UML diagram of DdsPublisher container is shown

+subContainer

+subContainer

**SWS Item [ECUC\_Dds\_00016] Container Name** DdsPublisher

**Parent Container** [DdsDomainParticipant](#page-46-0)

DdsPublisherQoS: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsDataWriter: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.7: Dds Publisher**

<span id="page-49-0"></span>5

50 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

Classic Platform

AUTOSAR CP R22-11

DdsGroupData: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

DdsPresentation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsEntityFactory: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

One publisher can refer to one or more writer, but a writer can

4

**Link time** –

**Post-build time** –

[DdsDataWriter](#page-51-0) 1..\* This container represents the configuration of one data writer.

[DdsPublisherQoS](#page-50-0) 0..1 This container represents the configuration of QoS Profiles

**Description** This container represents the configuration of QoS Profiles related to the current Dds

**Link time** –

**Post-build time** –

[DdsEntityFactory](#page-86-0) 0..1 If present, this container indicates that Dds ENTITY\_FACTORY

[DdsGroupData](#page-66-0) 0..1 If present, this container indicates that Dds GROUP\_DATA QoS is supported.

[DdsPartition](#page-78-0) 0..1 If present, this container indicates that Dds PARTITION QoS is supported.

[DdsPresentation](#page-70-0) 0..1 If present, this container indicates that Dds PRESENTATION Qo

51 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Pre-compile time** X All Variants

QoS is supported. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

S is supported. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

belong to one single publisher. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

related to the current Dds Publisher.

**Description** This container represents the configuration of one Publisher. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

<span id="page-50-0"></span>Publisher.

**Container Name Multiplicity Scope / Dependency**

**Tags:** atp.Status=draft

**Post-Build Variant Multiplicity** false

**10.2.3.2.3.1 DdsPublisherQoS**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Dds\_00022] Container Name** DdsPublisherQoS **Parent Container** [DdsPublisher](#page-49-0)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

Classic Platform

**DdsGroupData** For description of this subcontainer, please refer to

**DdsPresentation** For description of this subcontainer, please refer to

**DdsPartition** For description of this subcontainer, please refer to

**DdsEntityFactory** For description of this subcontainer, please refer to

DdsDataWriterTopicRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsDataWriterUpperLayerIPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

DdsDataWriterLowerLayerIPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsDataWriterQoS: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-51-0"></span>**Figure 10.8: Dds DataWriter**

**Description** This container represents the configuration of one data writer. One publisher can refer

**Link time** –

**Post-build time** –

52 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

to one or more writer, but a writer can belong to one single publisher.

**Pre-compile time** X All Variants

+subContainer

**Tags:** atp.Status=draft

**SWS Item [ECUC\_Dds\_00023] Container Name** DdsDataWriter **Parent Container** [DdsPublisher](#page-49-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

+reference

+reference

+reference

In the picture below, the UML diagram of DdsDataWriter container is shown

[paragraph](#page-66-1) [10.2.3.3.3](#page-66-1)

[paragraph](#page-70-1) [10.2.3.3.6](#page-70-1)

[paragraph](#page-78-1) [10.2.3.3.13](#page-78-1)

[paragraph](#page-86-1) [10.2.3.3.20](#page-86-1)

**10.2.3.2.3.2 DdsDataWriter**

DdsDataWriter: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

Classic Platform

AUTOSAR CP R22-11

DdsTopic: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

DdsIPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

+destination

**SWS Item [ECUC\_Dds\_00031]**

**Type** Reference to [DdsIPdu](#page-43-0)

**SWS Item [ECUC\_Dds\_00029] Parameter Name** DdsDataWriterTopicRef

**Type** Reference to [DdsTopic](#page-61-0)

**Parent Container** [DdsDataWriter](#page-51-0)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [DdsDataWriter](#page-51-0)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [DdsDataWriter](#page-51-0)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_Dds\_00030]**

**Type** Reference to [DdsIPdu](#page-43-0)

**Parameter Name** DdsDataWriterUpperLayerIPduRef

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** DdsDataWriterLowerLayerIPduRef

**Description** This reference selects the IPdu that the writer would use for lower layer.

**Link time** –

**Post-build time** –

**Description** This reference selects the Topic on which the current Dds Writer wants to publish.

**Link time** –

**Post-build time** –

**Description** This reference selects the IPdu that the writer would use for upper layer.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[DdsDataWriterQoS](#page-53-0) 1 This container represents the configuration of QoS Profiles

53 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

related to the current DdsDataWriter.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Classic Platform

**DdsDataWriterQoS**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Dds\_00028] Container Name** DdsDataWriterQoS **Parent Container** [DdsDataWriter](#page-51-0)

<span id="page-53-0"></span>DataWriter.

**Container Name Multiplicity Scope / Dependency**

**Tags:** atp.Status=draft

**Description** This container represents the configuration of QoS Profiles related to the current Dds

[DdsDeadline](#page-72-0) 0..1 If present, this container indicates that Dds DEADLINE QoS is supported.

[DdsDestinationOrder](#page-82-0) 0..1 If present, this container indicates that Dds DESTINATION\_

[DdsDurabilityService](#page-68-0) 0..1 If present, this container indicates that Dds DURABILITY\_

[DdsHistory](#page-83-0) 0..1 If present, this container indicates that Dds HISTORY QoS is

[DdsLatencyBudget](#page-73-0) 0..1 If present, this container indicates that Dds LATENCY\_BUDGET

[DdsLifespan](#page-81-0) 0..1 If present, this container indicates that Dds LIFESPAN QoS is supported.

[DdsLiveliness](#page-75-0) 0..1 If present, this container indicates that Dds LIVELINESS QoS is supported.

[DdsOwnership](#page-74-0) 0..1 If present, this container indicates that Dds OWNERSHIP QoS is supported.

[DdsOwnershipStrength](#page-75-1) 0..1 It describes the DDS OWNERSHIP\_STRENGTH QoS policy.

supported.

[DdsDurability](#page-66-2) 0..1 If present, this container indicates that Dds DURABILITY QoS is supported.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

EXCLUSIVE.

"Exclusive".

5

54 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Tags:** atp.Status=draft

This policy specifies the value of the "strength" used to arbitrate among multiple DataWriter objects that attempt to modify the same instance of a data-object (identified by Topic + key). This policy only applies if the OWNERSHIP QoS policy is of kind

The support of this policy is optional. It is mandatory if the OWNERSHIP QoS is supported and configured with kind =

This policy can be enabled only for DataWriters.

QoS is supported. **Tags:** atp.Status=draft

SERVICE QoS is supported. **Tags:** atp.Status=draft

ORDER QoS is supported. **Tags:** atp.Status=draft

Classic Platform

It specifies the behavior of the DataWriter with regards to the

lifecycle of the datainstances it manages. This policy can be enabled only for DataWriter.

4

[DdsReliability](#page-79-0) 0..1 If present, this container indicates that Dds RELIABILITY QoS is supported.

[DdsResourceLimits](#page-84-0) 0..1 If present, this container indicates that Dds RESOURCE\_LIMITS

[DdsTransportPriority](#page-80-0) 0..1 If present, this container indicates that Dds TRANSPORT\_

[DdsUserData](#page-64-2) 0..1 If present, this container indicates that Dds USER\_DATA QoS is supported.

[DdsWriterDataLifecycle](#page-86-2) 0..1 It describes the DDS WRITER\_DATA\_LIFECYCLE QoS policy.

**DdsUserData** For description of this subcontainer, please refer to [paragraph](#page-64-3) [10.2.3.3.1](#page-64-3)

**DdsDurability** For description of this subcontainer, please refer to

**DdsDurabilityService** For description of this subcontainer, please refer to

**DdsDeadline** For description of this subcontainer, please refer to [paragraph](#page-72-1) [10.2.3.3.7](#page-72-1)

**DdsLatencyBudget** For description of this subcontainer, please refer to

**DdsOwnership** For description of this subcontainer, please refer to

**DdsOwnershipStrength** For description of this subcontainer, please refer to

**DdsLiveliness** For description of this subcontainer, please refer to

**DdsReliability** For description of this subcontainer, please refer to

**DdsTransportPriority** For description of this subcontainer, please refer to

**DdsLifespan** For description of this subcontainer, please refer to

55 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

PRIORITY QoS is supported. **Tags:** atp.Status=draft

QoS is supported. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

[paragraph](#page-66-3) [10.2.3.3.4](#page-66-3)

[paragraph](#page-68-1) [10.2.3.3.5](#page-68-1)

[paragraph](#page-73-1) [10.2.3.3.8](#page-73-1)

[paragraph](#page-74-1) [10.2.3.3.9](#page-74-1)

[paragraph](#page-75-2) [10.2.3.3.10](#page-75-2)

[paragraph](#page-75-3) [10.2.3.3.11](#page-75-3)

[paragraph](#page-79-1) [10.2.3.3.14](#page-79-1)

[paragraph](#page-80-1) [10.2.3.3.15](#page-80-1)

[paragraph](#page-81-1) [10.2.3.3.16](#page-81-1)

Classic Platform

**DdsDestinationOrder** For description of this subcontainer, please refer to

**DdsHistory** For description of this subcontainer, please refer to [paragraph](#page-83-1) [10.2.3.3.18](#page-83-1)

**DdsResourceLimits** For description of this subcontainer, please refer to

**DdsWriterDataLifecycle** For description of this subcontainer, please refer to

DdsSubscriberQoS: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +subContainer

In the picture below, the UML diagram of DdsSubscriber container is shown

DdsDataReader: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-55-0"></span>**Figure 10.9: Dds Subscriber**

5

56 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

+subContainer

**Description** This container represents the configuration of a Subscriber. **Tags:** atp.Status=draft

**SWS Item [ECUC\_Dds\_00017] Container Name** DdsSubscriber **Parent Container** [DdsDomainParticipant](#page-46-0)

**Post-Build Variant Multiplicity** false

[paragraph](#page-82-1) [10.2.3.3.17](#page-82-1)

[paragraph](#page-84-1) [10.2.3.3.19](#page-84-1)

[paragraph](#page-86-3) [10.2.3.3.21](#page-86-3)

**10.2.3.2.4 DdsSubscriber**

DdsDomainParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

DdsSubscriber: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

Classic Platform

AUTOSAR CP R22-11

DdsGroupData: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

DdsPresentation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DdsEntityFactory: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

One subscriber can refer to one or more readers, but a reader

can belong to one single subscriber.

related to the current Dds Subscriber.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

[DdsDataReader](#page-57-0) 1..\* This container represents the configuration of one data reader.

[DdsSubscriberQoS](#page-56-0) 0..1 This container represents the configuration of QoS Profiles

**Description** This container represents the configuration of QoS Profiles related to the current Dds

**Link time** –

**Post-build time** –

[DdsEntityFactory](#page-86-0) 0..1 If present, this container indicates that Dds ENTITY\_FACTORY

[DdsGroupData](#page-66-0) 0..1 If present, this container indicates that Dds GROUP\_DATA QoS is supported.

[DdsPartition](#page-78-0) 0..1 If present, this container indicates that Dds PARTITION QoS is supported.

[DdsPresentation](#page-70-0) 0..1 If present, this container indicates that Dds PRESENTATION Qo

**DdsGroupData** For description of this subcontainer, please refer to

57 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Pre-compile time** X All Variants

QoS is supported. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

S is supported. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Container Name Multiplicity Scope / Dependency**

<span id="page-56-0"></span>Subscriber.

**Container Name Multiplicity Scope / Dependency**

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**10.2.3.2.4.1 DdsSubscriberQoS**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

[paragraph](#page-66-1) [10.2.3.3.3](#page-66-1)

**Included Containers**

**SWS Item [ECUC\_Dds\_00074] Container Name** DdsSubscriberQoS **Parent Container** [DdsSubscriber](#page-55-0)

**Configuration Parameters**

**Included Containers**

**Pre-compile time** X All Variants

Classic Platform

**DdsPresentation** For description of this subcontainer, please refer to

**DdsPartition** For description of this subcontainer, please refer to

**DdsEntityFactory** For description of this subcontainer, please refer to

DdsDataReaderTopicRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsDataReaderUpperLayerIPduRef: EcucReferenceDef

+reference +destination

DdsDataReaderLowerLayerIPduRef: EcucReferenceDef

lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

DdsDataReaderQoS: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-57-0"></span>**Figure 10.10: Dds DataReader**

**Description** This container represents the configuration of one data reader. One subscriber can

**Link time** –

**Post-build time** –

58 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

refer to one or more readers, but a reader can belong to one single subscriber.

In the picture below, the UML diagram of DdsDataReader container is shown

+reference

+reference

+subContainer

**SWS Item [ECUC\_Dds\_00075] Container Name** DdsDataReader **Parent Container** [DdsSubscriber](#page-55-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

[paragraph](#page-70-1) [10.2.3.3.6](#page-70-1)

[paragraph](#page-78-1) [10.2.3.3.13](#page-78-1)

[paragraph](#page-86-1) [10.2.3.3.20](#page-86-1)

**10.2.3.2.4.2 DdsDataReader**

DdsDataReader: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

Classic Platform

AUTOSAR CP R22-11

DdsIPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

DdsTopic: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**SWS Item [ECUC\_Dds\_00078]**

**Type** Reference to [DdsIPdu](#page-43-0)

**SWS Item [ECUC\_Dds\_00076] Parameter Name** DdsDataReaderTopicRef

**Type** Reference to [DdsTopic](#page-61-0)

**Parent Container** [DdsDataReader](#page-57-0)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00077]**

**Type** Reference to [DdsIPdu](#page-43-0)

**Parent Container** [DdsDataReader](#page-57-0)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Parameter Name** DdsDataReaderUpperLayerIPduRef

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [DdsDataReader](#page-57-0)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** DdsDataReaderLowerLayerIPduRef

**Description** This reference selects the IPdu that the reader would use for lower layer.

**Link time** –

**Post-build time** –

**Description** This reference selects the Topic on which the current Dds Reader wants to publish.

**Link time** –

**Post-build time** –

**Description** This reference selects the IPdu that the reader would use for upper layer.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[DdsDataReaderQoS](#page-59-0) 1 This container represents the configuration of QoS Profiles

59 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

related to the curret DdsDataReader.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Classic Platform

**DdsDataReaderQoS**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Dds\_00079] Container Name** DdsDataReaderQoS **Parent Container** [DdsDataReader](#page-57-0)

**Description** This container represents the configuration of QoS Profiles related to the curret Dds

[DdsDeadline](#page-72-0) 0..1 If present, this container indicates that Dds DEADLINE QoS is supported.

[DdsDestinationOrder](#page-82-0) 0..1 If present, this container indicates that Dds DESTINATION\_

[DdsHistory](#page-83-0) 0..1 If present, this container indicates that Dds HISTORY QoS is

[DdsLatencyBudget](#page-73-0) 0..1 If present, this container indicates that Dds LATENCY\_BUDGET

[DdsLiveliness](#page-75-0) 0..1 If present, this container indicates that Dds LIVELINESS QoS is supported.

[DdsOwnership](#page-74-0) 0..1 If present, this container indicates that Dds OWNERSHIP QoS is supported.

[DdsReaderDataLifecycle](#page-87-0) 0..1 It describes the DDS READER\_DATA\_LIFECYCLE QoS policy.

[DdsReliability](#page-79-0) 0..1 If present, this container indicates that Dds RELIABILITY QoS is supported.

[DdsResourceLimits](#page-84-0) 0..1 If present, this container indicates that Dds RESOURCE\_LIMITS

[DdsUserData](#page-64-2) 0..1 If present, this container indicates that Dds USER\_DATA QoS is supported.

60 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

[DdsTimeBasedFilter](#page-77-0) 0..1 It describes the DDS TIME\_BASED\_FILTER QoS policy.

supported.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

every minimum\_separation period.

QoS is supported. **Tags:** atp.Status=draft

It specifies the behavior of the DataReader with regards to the

This policy allows a DataReader to indicate that it does not necessarily want to see all values of each instance published under the Topic. Rather, it wants to see at most one change

This policy can be enabled only for DataReaders.

lifecycle of the data-instances it manages. This policy can be enabled only for DataReader.

QoS is supported. **Tags:** atp.Status=draft

ORDER QoS is supported. **Tags:** atp.Status=draft

<span id="page-59-0"></span>DataReader.

**Container Name Multiplicity Scope / Dependency**

**Tags:** atp.Status=draft

Classic Platform

**DdsUserData** For description of this subcontainer, please refer to [paragraph](#page-64-3) [10.2.3.3.1](#page-64-3)

**DdsDurability** For description of this subcontainer, please refer to

**DdsDeadline** For description of this subcontainer, please refer to [paragraph](#page-72-1) [10.2.3.3.7](#page-72-1)

**DdsLatencyBudget** For description of this subcontainer, please refer to

**DdsOwnership** For description of this subcontainer, please refer to

**DdsLiveliness** For description of this subcontainer, please refer to

**DdsTimeBasedFilter** For description of this subcontainer, please refer to

**DdsReliability** For description of this subcontainer, please refer to

**DdsDestinationOrder** For description of this subcontainer, please refer to

**DdsHistory** For description of this subcontainer, please refer to [paragraph](#page-83-1) [10.2.3.3.18](#page-83-1)

**DdsResourceLimits** For description of this subcontainer, please refer to

**DdsReaderDataLifecycle** For description of this subcontainer, please refer to

DdsTopicImplementationType: EcucForeignReferenceDef destinationType = IMPLEMENTATION-DATA-TYPE

**Figure 10.11: Dds Topic**

61 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

In the picture below, the UML diagram of DdsTopic container is shown

DdsTopicName: EcucStringParamDef lowerMultiplicity = 1 upperMultiplicity = 1

DdsTopicQoS: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+parameter

+reference

[paragraph](#page-66-3) [10.2.3.3.4](#page-66-3)

[paragraph](#page-73-1) [10.2.3.3.8](#page-73-1)

[paragraph](#page-74-1) [10.2.3.3.9](#page-74-1)

[paragraph](#page-75-3) [10.2.3.3.11](#page-75-3)

[paragraph](#page-77-1) [10.2.3.3.12](#page-77-1)

[paragraph](#page-79-1) [10.2.3.3.14](#page-79-1)

[paragraph](#page-82-1) [10.2.3.3.17](#page-82-1)

[paragraph](#page-84-1) [10.2.3.3.19](#page-84-1)

[paragraph](#page-87-1) [10.2.3.3.22](#page-87-1)

**10.2.3.2.5 DdsTopic**

DdsTopic: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

Classic Platform

AbstractImplementationDataType ImplementationDataType

**SWS Item [ECUC\_Dds\_00018]**

**Parent Container** [DdsDomainParticipant](#page-46-0)

**SWS Item [ECUC\_Dds\_00103] Parameter Name** DdsTopicName **Parent Container** [DdsTopic](#page-61-0)

**Type** EcucStringParamDef

**Description** This container represents the configuration of one Topic. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-61-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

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

**Link time** –

**Post-build time** –

62 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

on topic name: only enteties that share the same topic can communicate each others.

**Container Name** DdsTopic

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [DdsTopic](#page-61-0)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00104]**

**Parameter Name** DdsTopicImplementationType

Type.

**Tags:** atp.Status=draft

**Type** Foreign reference to IMPLEMENTATION-DATA-TYPE

**Value Configuration Class**

**Configuration Parameters**

Classic Platform

**Included Containers**

**10.2.3.2.5.1 DdsTopicQoS**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Dds\_00102] Container Name** DdsTopicQoS **Parent Container** [DdsTopic](#page-61-0)

**Container Name Multiplicity Scope / Dependency**

[DdsTopicQoS](#page-62-0) 1 This container contains the configuration of the QoS supported

**Description** This container contains the configuration of the QoS supported by the DdsTopic

[DdsDeadline](#page-72-0) 0..1 If present, this container indicates that Dds DEADLINE QoS is supported.

[DdsDestinationOrder](#page-82-0) 0..1 If present, this container indicates that Dds DESTINATION\_

[DdsDurabilityService](#page-68-0) 0..1 If present, this container indicates that Dds DURABILITY\_

[DdsHistory](#page-83-0) 0..1 If present, this container indicates that Dds HISTORY QoS is

[DdsLatencyBudget](#page-73-0) 0..1 If present, this container indicates that Dds LATENCY\_BUDGET

[DdsLifespan](#page-81-0) 0..1 If present, this container indicates that Dds LIFESPAN QoS is supported.

[DdsLiveliness](#page-75-0) 0..1 If present, this container indicates that Dds LIVELINESS QoS is supported.

[DdsOwnership](#page-74-0) 0..1 If present, this container indicates that Dds OWNERSHIP QoS is supported.

[DdsReliability](#page-79-0) 0..1 If present, this container indicates that Dds RELIABILITY QoS is supported.

5

63 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

supported.

[DdsDurability](#page-66-2) 0..1 If present, this container indicates that Dds DURABILITY QoS is supported.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

QoS is supported. **Tags:** atp.Status=draft

SERVICE QoS is supported. **Tags:** atp.Status=draft

ORDER QoS is supported. **Tags:** atp.Status=draft

<span id="page-62-0"></span>**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

by the DdsTopic **Tags:** atp.Status=draft Classic Platform

The purpose of this QoS is to allow the application to attach

additional information to the created Topic. This policy can be enabled only for Topic entities.

4

[DdsResourceLimits](#page-84-0) 0..1 If present, this container indicates that Dds RESOURCE\_LIMITS

[DdsTransportPriority](#page-80-0) 0..1 If present, this container indicates that Dds TRANSPORT\_

**DdsTopicData** For description of this subcontainer, please refer to

**DdsDurability** For description of this subcontainer, please refer to

**DdsDurabilityService** For description of this subcontainer, please refer to

**DdsDeadline** For description of this subcontainer, please refer to [paragraph](#page-72-1) [10.2.3.3.7](#page-72-1)

**DdsLatencyBudget** For description of this subcontainer, please refer to

**DdsOwnership** For description of this subcontainer, please refer to

**DdsLiveliness** For description of this subcontainer, please refer to

**DdsReliability** For description of this subcontainer, please refer to

**DdsTransportPriority** For description of this subcontainer, please refer to

**DdsLifespan** For description of this subcontainer, please refer to

**DdsDestinationOrder** For description of this subcontainer, please refer to

**DdsHistory** For description of this subcontainer, please refer to [paragraph](#page-83-1) [10.2.3.3.18](#page-83-1)

**DdsResourceLimits** For description of this subcontainer, please refer to

64 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

[DdsTopicData](#page-65-0) 0..1 It describes the DDS TOPIC\_DATA QoS policy.

QoS is supported. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

PRIORITY QoS is supported. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

[paragraph](#page-65-1) [10.2.3.3.2](#page-65-1)

[paragraph](#page-66-3) [10.2.3.3.4](#page-66-3)

[paragraph](#page-68-1) [10.2.3.3.5](#page-68-1)

[paragraph](#page-73-1) [10.2.3.3.8](#page-73-1)

[paragraph](#page-74-1) [10.2.3.3.9](#page-74-1)

[paragraph](#page-75-3) [10.2.3.3.11](#page-75-3)

[paragraph](#page-79-1) [10.2.3.3.14](#page-79-1)

[paragraph](#page-80-1) [10.2.3.3.15](#page-80-1)

[paragraph](#page-81-1) [10.2.3.3.16](#page-81-1)

[paragraph](#page-82-1) [10.2.3.3.17](#page-82-1)

[paragraph](#page-84-1) [10.2.3.3.19](#page-84-1)

Classic Platform

**Note:** This chapter is intendend to describe all the possible QoS policies. Each of them

The container DdsQoSPolicies does not exist actually, there is a specific Dds<Entity\_type>QoS subcontainer for each entity type that supports QoS policies. For each entity type, in the related chapter, the correct Dds<Entity\_type>QoS is de-

<span id="page-64-1"></span>**[CP\_SWS\_Dds\_01001]**{DRAFT} **DDS USER\_DATA semantics** dIf DdsUserData (the container used for DDS USER\_DATA QoS policy) is configured for a specific entity (DdsDomainParticipants, DdsDataReaders or DdsDataWriters), the Dds BSW shall provide user defined information for this entity to other entities in the same DdsDomainParticipant. User data information would be distributed in the context of a DomainParticipant only by means of build-in topics, not with every exchanged message.

The DdsUserDataValue buffer shall be statically configured according an external agreement between parties and it will be never modified at runtime. Being statically configured and not accessible from the application, which can not modify its content,

Note: the configuration and meaning of USER\_DATA QoS is vendor specific, it can be used to exchange any kind of information between entities. For any details on this QoS

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

65 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

<span id="page-64-2"></span>The purpose of this QoS is to allow the application to attach additional information to the related object. One possible use of this QoS is (but not limited to) to attach security credentials or some other information that can be used by the remote application to authenticate the source. This policy can be enabled only for DomainParticipants, Data

topic, the "USER\_DATA" paragraph of [\[1\]](#page-8-3) shall be taken as reference.

**Parent Container** [DdsDataReaderQoS,](#page-59-0) [DdsDataWriterQoS,](#page-53-0) [DdsDomainParticipantQoS](#page-47-1)

Readers or DataWriters. **Tags:** atp.Status=draft

**Description** It describes the DDS USER\_DATA QoS policy.

<span id="page-64-0"></span>**10.2.3.3 DdsQoSPolicies**

<span id="page-64-3"></span>**10.2.3.3.1 DdsUserData**

no API is required.

c*[\(FO\\_RS\\_Dds\\_00005\)](#page-14-12)*

**Container Name** DdsUserData

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item**

scribed.

can be applied only to specific entity types.

Classic Platform

**SWS Item [ECUC\_Dds\_00124] Parameter Name** DdsUserDataValue **Parent Container** [DdsUserData](#page-64-2)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00106] Container Name** DdsTopicData **Parent Container** [DdsTopicQoS](#page-62-0)

**SWS Item [ECUC\_Dds\_00126] Parameter Name** DdsTopicDataValue **Parent Container** [DdsTopicData](#page-65-0)

**Type** EcucStringParamDef

**Description** It describes the DDS TOPIC\_DATA QoS policy.

**Description** Defines the string used as TOPIC\_DATA value.

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

the created Topic.

**Tags:** atp.Status=draft

This policy can be enabled only for Topic entities.

5

66 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

<span id="page-65-1"></span>**10.2.3.3.2 DdsTopicData**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Configuration Parameters**

**Description** Defines the string used as USER\_DATA value.

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

<span id="page-65-0"></span>The purpose of this QoS is to allow the application to attach additional information to

**Link time** –

**Post-build time** –

Classic Platform

4

**Link time** – **Post-build time** –

**Description** If present, this container indicates that Dds GROUP\_DATA QoS is supported.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-66-2"></span>5

67 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

<span id="page-66-0"></span>**Tags:** atp.Status=draft

**Description** Defines the string used as GROUP\_DATA value.

**Tags:** atp.Status=draft

**Scope / Dependency** scope: ECU

**Container Name** DdsGroupData

**SWS Item [ECUC\_Dds\_00125] Parameter Name** DdsGroupDataValue **Parent Container** [DdsGroupData](#page-66-0)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Container Name** DdsDurability

**Parent Container** [DdsDataWriterQoS,](#page-53-0) [DdsTopicQoS](#page-62-0)

**Parent Container** [DdsPublisherQoS,](#page-50-0) [DdsSubscriberQoS](#page-56-0)

**No Included Containers**

**SWS Item**

<span id="page-66-1"></span>**10.2.3.3.3 DdsGroupData**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**SWS Item**

<span id="page-66-3"></span>**10.2.3.3.4 DdsDurability**

**Configuration Parameters**

Classic Platform

4

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This reference selects the Topic on which the current Dds Writer wants to publish.

DURABILITY\_SERVICE QoS policy is mandatory.

This policy can be enabled only for Topic, DataReaders or DataWriters entities This QoS policy controls whether the Service will actually make data available to

Note: The value offered is considered compatible with the value requested if and only if the inequality "offered kind >= requested kind" evaluates to 'TRUE.' For the purposes of this inequality, the values of DURABILITY kind are considered ordered such that

PERSISTENT Data is kept on permanent storage, so that they

TRANSIENT The service is only required to keep the data in

TRANSIENT\_LOCAL The service is only required to keep the data in

Writer.

<span id="page-67-0"></span>VOLATILE The Service does not need to keep any samples

can outlive a system session.

and will, in general, survive it.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

existing subscribers. **Tags:** atp.Status=draft

Support for PERSISTENT is optional.

memory and not in permanent storage; but the data is not tied to the lifecycle of the DataWriter

the memory of the DataWriter that wrote the data and the data is not required to survive the Data

of data-instances on behalf of any DataReader that is not known by the DataWriter at the time the instance is written. In other words the Service will only attempt to provide the data to

Support for TRANSIENT kind is optional.

VOLATILE < TRANSIENT\_LOCAL < TRANSIENT < PERSISTENT.

If kind = TRANSIENT\_LOCAL, TRANSIENT or PERSISTENT, the presence of

**Description** It describes the DDS DURABILITY QoS policy.

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Dds\_00035] Parameter Name** DdsDurabilityKind **Parent Container** [DdsDurability](#page-66-2)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** [VOLATILE](#page-67-0) **Post-Build Variant Value** false

**Range**

**Configuration Parameters**

late-joining readers. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

5

68 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

Classic Platform

4

<span id="page-68-0"></span>This policy can be enabled only for Topic or DataWriters entities

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter controls when the service is able to remove all information regarding a

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter controls the number of sample to store within the durability service.

5

69 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Tags:** atp.Status=draft

implements the DURABILITY kind of TRANSIENT and PERSISTENT.

This policy specifies the configuration of the durability service. That is, the service that

**Post-build time** –

**Scope / Dependency** scope: ECU

<span id="page-68-1"></span>**10.2.3.3.5 DdsDurabilityService**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00119]**

**Parent Container** [DdsDurabilityService](#page-68-0)

**Parameter Name** DdsDurabilityServiceHistoryDepth

**Value Configuration Class**

**Configuration Parameters**

**Container Name** DdsDurabilityService

**SWS Item [ECUC\_Dds\_00037]**

**Parent Container** [DdsDurabilityService](#page-68-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Parameter Name** DdsDurabilityServiceCleanupDelay

data-instance.

Time given in seconds. **Tags:** atp.Status=draft

**Parent Container** [DdsDataWriterQoS,](#page-53-0) [DdsTopicQoS](#page-62-0)

**Description** It describes the DDS DURABILITY\_SERVICE QoS policy.

**Tags:** atp.Status=draft

**No Included Containers**

**SWS Item**

Classic Platform

4

**Link time** –

**Post-build time** –

**Description** This parameter controls the HISTORY QoS of the fictitious DataReader that stores the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

70 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Link time** –

**Post-build time** –

KEEP\_ALL The service is only required to keep the data in

Writer.

<span id="page-69-0"></span>KEEP\_LAST The Service does not need to keep any samples

**Tags:** atp.Status=draft

existing subscribers. **Tags:** atp.Status=draft

the memory of the DataWriter that wrote the data and the data is not required to survive the Data

of data-instances on behalf of any DataReader that is not known by the DataWriter at the time the instance is written. In other words the Service will only attempt to provide the data to

data within the durability service.

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00038]**

**Parent Container** [DdsDurabilityService](#page-68-0)

**Parameter Name** DdsDurabilityServiceHistoryKind

**Type** EcucEnumerationParamDef

**Default value** 1 **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** [KEEP\\_LAST](#page-69-0) **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65534

**SWS Item [ECUC\_Dds\_00121]**

**Parent Container** [DdsDurabilityService](#page-68-0)

**Type** EcucIntegerParamDef

**Parameter Name** DdsDurabilityServiceMaxInstances

**Description** Please refer to chapt 2.2.3.5. of DDS Spec.

**Tags:** atp.Status=draft

**Value Configuration Class**

**Range**

**Value Configuration Class**

Classic Platform

4

**Description** This parameter controls the maximum number of samples to store within the durability

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-70-0"></span>5

71 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Link time** –

**Post-build time** –

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**SWS Item**

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

<span id="page-70-1"></span>**10.2.3.3.6 DdsPresentation**

**Container Name** DdsPresentation

**Parent Container** [DdsPublisherQoS,](#page-50-0) [DdsSubscriberQoS](#page-56-0)

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00122]**

**Parent Container** [DdsDurabilityService](#page-68-0)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Dds\_00120]**

**Parent Container** [DdsDurabilityService](#page-68-0)

**Type** EcucIntegerParamDef

**Parameter Name** DdsDurabilityServiceMaxSamples

service.

**Parameter Name** DdsDurabilityServiceMaxSamplesPerInstance

**Description** Please refer to chapt 2.2.3.5. of DDS Spec.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Classic Platform

4

presented to the subscribing application.

**Link time** –

**Post-build time** –

**Description** This parameter determines the largest scope spanning the entities for which the order and coherency of changes can be preserved.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

This policy specifies how the samples representing changes to data instances are

This policy can be enabled only for Publishers or Subscribers entities. For any details, please refer to chapter 2.2.3.6 of DDS specification

GROUP See 2.2.3.6 of DDS Spec for details.

INSTANCE See 2.2.3.6 of DDS Spec for details.

TOPIC See 2.2.3.6 of DDS Spec for details.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter controls whether coherent access is supported within the scope

**Link time** –

**Post-build time** –

72 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Description** It describes the PRESENTATION QoS policy.

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Dds\_00069]**

**Parent Container** [DdsPresentation](#page-70-0)

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00070]**

**Type** EcucBooleanParamDef

**Parent Container** [DdsPresentation](#page-70-0)

**Parameter Name** DdsPresentationCoherentAccess

access\_scope. **Tags:** atp.Status=draft

**Value Configuration Class**

**Range**

**Parameter Name** DdsPresentationAccessScope

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Configuration Parameters**

Classic Platform

**SWS Item [ECUC\_Dds\_00071]**

**Type** EcucBooleanParamDef

**Parent Container** [DdsPresentation](#page-70-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** DdsDeadline

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Dds\_00040] Parameter Name** DdsDeadlinePeriod **Parent Container** [DdsDeadline](#page-72-0)

**Type** EcucFloatParamDef

**Multiplicity Configuration Class**

**Multiplicity** 1

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**SWS Item**

<span id="page-72-1"></span>**10.2.3.3.7 DdsDeadline**

**Parameter Name** DdsPresentationOrderedAccess

scope.

**Tags:** atp.Status=draft

**Parent Container** [DdsDataReaderQoS,](#page-59-0) [DdsDataWriterQoS,](#page-53-0) [DdsTopicQoS](#page-62-0)

**Tags:** atp.Status=draft

every deadline period.

Time given in seconds. **Tags:** atp.Status=draft

**Description** It describes the DDS DEADLINE QoS policy.

periodically.

**Description** This parameter controls whether ordered access is supported within the scope access\_

**Pre-compile time** X All Variants

<span id="page-72-0"></span>This policy is useful for cases where a Topic is expected to have each instance updated

This policy can be enabled only for Topics, DataReaders and DataWriters.

DataWriter indicates that the application commits to write a new value for each instance managed by the DataWriter at least once every deadline period.

It is inconsistent for a DataReader to have a DEADLINE period less than its TIME\_

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** DataReader expects a new sample updating the value of each instance at least once

5

73 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

BASED\_FILTER's minimum\_separation.

**Link time** –

**Post-build time** –

Classic Platform

4

**Link time** –

**Post-build time** –

**Parent Container** [DdsDataReaderQoS,](#page-59-0) [DdsDataWriterQoS,](#page-53-0) [DdsTopicQoS](#page-62-0) **Description** It describes the DDS LATENCY\_BUDGET QoS policy.

**Tags:** atp.Status=draft

Time given in seconds. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

<span id="page-73-0"></span>This policy provides a means for the application to indicate to the middleware the "urgency" of the data-communication. By having a non-zero duration the Service can optimize its internal operation. This policy is considered a hint. There is no specified

mechanism as to how the service should take advantage of this hint. This policy can be enabled only for Topics, DataReaders and DataWriters.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** The default value of the duration is zero indicating that the delay should be minimized.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

74 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Range** [0 .. 65.534]

**Scope / Dependency** scope: ECU

<span id="page-73-1"></span>**10.2.3.3.8 DdsLatencyBudget**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Container Name** DdsLatencyBudget

**SWS Item [ECUC\_Dds\_00042] Parameter Name** DdsLatencyBudgetDuration

**Parent Container** [DdsLatencyBudget](#page-73-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**SWS Item**

Classic Platform

<span id="page-74-0"></span>This policy specifies whether it is allowed for multiple DataWriters to write the same instance of the data and if so, how these modifications should be arbitrated.

EXCLUSIVE Indicates each instance can only be owned by

policy.

<span id="page-74-2"></span>SHARED Indicates shared ownership for each instance.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

75 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

change dynamically.

currently "active. **Tags:** atp.Status=draft

one DataWriter, but the owner of an nstance can

The selection of the owner is controlled by the setting of the OWNERSHIP\_STRENGTH QoS

Multiple writers are allowed to update the same instance and all the updates are made available to the readers. In other words there is no concept

This is the default behavior if the OWNERSHIP QoS policy is not specified or supported.

of an "owner" for the instances.

**Tags:** atp.Status=draft

The owner is always set to be the highest strength DataWriter object among the ones

This policy can be enabled only for Topics, DataReaders and DataWriters.

**Pre-compile time** X All Variants

<span id="page-74-1"></span>**10.2.3.3.9 DdsOwnership**

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Dds\_00044] Parameter Name** DdsOwnershipKind **Parent Container** [DdsOwnership](#page-74-0)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** [SHARED](#page-74-2) **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Range**

**Container Name** DdsOwnership

**Parent Container** [DdsDataReaderQoS,](#page-59-0) [DdsDataWriterQoS,](#page-53-0) [DdsTopicQoS](#page-62-0)

**Tags:** atp.Status=draft

The support of this policy is optional.

**Link time** –

**Post-build time** –

**Description** It describes the DDS OWNERSHIP QoS policy.

**Description** This parameter determines the kind of ownership.

**Tags:** atp.Status=draft

**SWS Item**

Classic Platform

<span id="page-75-1"></span>This policy specifies the value of the "strength" used to arbitrate among multiple Data Writer objects that attempt to modify the same instance of a data-object (identified by Topic + key). This policy only applies if the OWNERSHIP QoS policy is of kind

The support of this policy is optional. It is mandatory if the OWNERSHIP QoS is

supported and configured with kind = "Exclusive". This policy can be enabled only for DataWriters.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-75-0"></span>5

76 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

<span id="page-75-2"></span>**10.2.3.3.10 DdsOwnershipStrength**

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Dds\_00046] Parameter Name** DdsOwnershipStrengthValue **Parent Container** [DdsOwnershipStrength](#page-75-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

<span id="page-75-3"></span>**10.2.3.3.11 DdsLiveliness**

**Value Configuration Class**

**No Included Containers**

**SWS Item**

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**Container Name** DdsLiveliness

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00045] Container Name** DdsOwnershipStrength **Parent Container** [DdsDataWriterQoS](#page-53-0)

**Description** It describes the DDS OWNERSHIP\_STRENGTH QoS policy.

**Tags:** atp.Status=draft

**Description** This parameters specifies the value of "strength" used. **Tags:** atp.Status=draft

**Parent Container** [DdsDataReaderQoS,](#page-59-0) [DdsDataWriterQoS,](#page-53-0) [DdsTopicQoS](#page-62-0)

EXCLUSIVE.

Classic Platform

4

determine whether an Entity is "active" (alive).

**Link time** –

**Post-build time** –

**Description** The DataReader requests that liveliness of the writers is maintained by the requested

**Pre-compile time** X All Variants

not to exceed the lease\_duration.

**Link time** –

**Post-build time** –

5

77 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

Time given in seconds. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

This policy determines the mechanism and parameters used by the application to

means and loss of liveliness is detected with delay not to exceed the lease\_duration. The DataWriter commits to signalling its liveliness using the stated means at intervals

<span id="page-76-0"></span>AUTOMATIC The infrastructure will automatically signal

MANUAL\_BY\_PARTICIPANT The Service will assume that as long as at least

liveliness for the DataWriters at least as often as

one Entity within the DomainParticipant has asserted its liveliness the other Entities in that same DomainParticipant are also alive.

required by the lease\_duration.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

This policy can be enabled only for Topics, DataReaders and DataWriters.

**Description** It describes the DDS LIVELINESS QoS policy.

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Dds\_00049] Parameter Name** DdsLivelinessLeaseDuration

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Parent Container** [DdsLiveliness](#page-75-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Range**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00048] Parameter Name** DdsLivenessKind **Parent Container** [DdsLiveliness](#page-75-0)

**Type** EcucEnumerationParamDef

**Description** This parameter determines the kind of liveness.

**Tags:** atp.Status=draft

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Tags:** atp.Status=draft

Classic Platform

DataWriter if the application has asserted liveliness of that DataWriter itself.

4

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

change every minimum\_separation period. This policy can be enabled only for DataReaders.

**Link time** –

**Post-build time** –

**Description** The filter states that the DataReader does not want to receive more than one value

each minimum\_separation.

Time given in seconds. **Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

5

78 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Pre-compile time** X All Variants

**Description** It describes the DDS TIME\_BASED\_FILTER QoS policy.

**Tags:** atp.Status=draft

**Default value** [AUTOMATIC](#page-76-0) **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-77-1"></span>**10.2.3.3.12 DdsTimeBasedFilter**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Configuration Parameters**

**SWS Item [ECUC\_Dds\_00087] Container Name** DdsTimeBasedFilter **Parent Container** [DdsDataReaderQoS](#page-59-0)

**SWS Item [ECUC\_Dds\_00088]**

**Parent Container** [DdsTimeBasedFilter](#page-77-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Parameter Name** DdsTimeBasedFilterMinimumSeparation

all values.

**Value Configuration Class**

**No Included Containers**

MANUAL\_BY\_TOPIC The Service will only assume liveliness of the

<span id="page-77-0"></span>This policy allows a DataReader to indicate that it does not necessarily want to see all values of each instance published under the Topic. Rather, it wants to see at most one

By default minimum\_separation=0.0 indicating DataReader is potentially interested in

**Tags:** atp.Status=draft

Classic Platform

4

<span id="page-78-0"></span>This policy allows the introduction of a logical partition concept inside the partition

Publisher and Subscriber. A DataWriter within a Publisher only communicates with a DataReader in a Subscriber if (in addition to matching the Topic and having compatible

The empty string ("") is considered a valid partition that is matched with other partition names using the same rules of string matching and regular-expression matching used

The default value for the PARTITION QoS is a zero-length sequence. The zero-length sequence is treated as a special value equivalent to a equence containing a single

QoS) the Publisher and Subscriber have a common partition name string.

This policy can be enabled only for Publishers or Subscribers.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Set of strings that introduces a logical partition among the topics visible by the

for any other partition name (see 2.2.3.13)

element consisting of the empty string.

**Link time** –

**Post-build time** –

**Link time** –

5

79 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Post-build time** –

**Scope / Dependency** scope: ECU

**Container Name** DdsPartition

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Dds\_00072] Parameter Name** DdsPartitionName **Parent Container** [DdsPartition](#page-78-0)

**Multiplicity** 1..65534

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Type** EcucStringParamDef

**Multiplicity Configuration Class**

**Configuration Parameters**

**Parent Container** [DdsPublisherQoS,](#page-50-0) [DdsSubscriberQoS](#page-56-0) **Description** It describes the DDS PARTITION QoS policy.

induced by a domain.

**Tags:** atp.Status=draft

**No Included Containers**

**SWS Item**

<span id="page-78-1"></span>**10.2.3.3.13 DdsPartition**

Classic Platform

4

<span id="page-79-0"></span>This policy can be enabled only for Topics, DataReaders and DataWriters.

BEST\_EFFORT Indicates that it is acceptable to not retry

RELIABLE Specifies the Service will attempt to deliver all

retried.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

80 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

propagation of any samples. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

samples in its history. Missed samples may be

**Pre-compile time** X All Variants

**Post-build time** –

**Parent Container** [DdsDataReaderQoS,](#page-59-0) [DdsDataWriterQoS,](#page-53-0) [DdsTopicQoS](#page-62-0)

**Tags:** atp.Status=draft

**Description** This parameter determines the kind of reliability.

**Tags:** atp.Status=draft

**Description** It Indicates the level of reliability offered/ requested by the Service.

**Link time** –

**Post-build time** –

**Scope / Dependency** scope: ECU

**Container Name** DdsReliability

**SWS Item [ECUC\_Dds\_00051] Parameter Name** DdsReliabilityKind **Parent Container** [DdsReliability](#page-79-0)

**Type** EcucEnumerationParamDef

**No Included Containers**

**SWS Item**

**Range**

<span id="page-79-1"></span>**10.2.3.3.14 DdsReliability**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [DdsReliability](#page-79-0)

**SWS Item [ECUC\_Dds\_00052]**

**Parameter Name** DdsReliabilityMaxBlockingTime

**Value Configuration Class**

**Configuration Parameters**

Classic Platform

Writer::write is allowed to block if the DataWriter does not have space to store the value

<span id="page-80-0"></span>The purpose of this QoS is to allow the application to take advantage of transports capable of sending messages with different priorities. The policy depends on the ability

of the underlying transports to set a priority on the messages they send.

This policy can be enabled only for Topics and DataWriters.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

4 **Description** The value of the max\_blocking\_time indicates the maximum time the operation Data

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

written.

**Multiplicity** 1

**Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-80-1"></span>**10.2.3.3.15 DdsTransportPriority**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Range** 0 .. 65534

**Configuration Parameters**

**Container Name** DdsTransportPriority

**SWS Item [ECUC\_Dds\_00054] Parameter Name** DdsTransportPriorityValue **Parent Container** [DdsTransportPriority](#page-80-0)

**Type** EcucIntegerParamDef

**Parent Container** [DdsDataWriterQoS,](#page-53-0) [DdsTopicQoS](#page-62-0)

**Description** It describes the DDS TRANSPORT\_PRIORITY QoS policy.

**Tags:** atp.Status=draft

**Description** This parameter represents the priority to be set.

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

5

81 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Value Configuration Class**

**No Included Containers**

**SWS Item**

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

Time given in seconds. **Tags:** atp.Status=draft

Classic Platform

4

<span id="page-81-0"></span>The purpose of this QoS is to allow the application to take advantage of transports capable of sending messages with different priorities. The policy depends on the ability

of the underlying transports to set a priority on the messages they send.

This policy can be enabled only for Topics and DataWriters.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Specifies the maximum duration of validity of the data written by the DataWriter.

**Link time** –

**Post-build time** –

82 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Link time** – **Post-build time** –

**Scope / Dependency** scope: ECU

**Container Name** DdsLifespan

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Dds\_00056] Parameter Name** DdsLifespanDuration

**Type** EcucFloatParamDef **Range** [0 .. 65.534]

**Parent Container** [DdsLifespan](#page-81-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Parent Container** [DdsDataWriterQoS,](#page-53-0) [DdsTopicQoS](#page-62-0)

**Description** It describes the DDS LIFESPAN QoS policy.

**Tags:** atp.Status=draft

Time given in seconds. **Tags:** atp.Status=draft

**No Included Containers**

**SWS Item**

<span id="page-81-1"></span>**10.2.3.3.16 DdsLifespan**

Classic Platform

<span id="page-82-0"></span>This policy controls how each subscriber resolves the final value of a data instance that is written by multiple DataWriter objects (which may be associated with different

made by Publisher entities to the same instance of data (i.e., matching Topic and key).

BY\_RECEPTION\_TIMESTAMP It indicates that data is ordered based on the

BY\_SOURCE\_TIMESTAMP Indicates that data is ordered based on a

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

83 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

seen in the same order.

**Tags:** atp.Status=draft

all subscribers. **Tags:** atp.Status=draft

<span id="page-82-2"></span>reception time at each Subscriber. Since each subscriber may receive the data at different times there is no guaranteed that the changes will be

Consequently, it is possible for each subscriber to end up with a different final value for the data.

timestamp placed at the source (by the Service or by the application). In any case this

guarantees a consistent final value for the data in

<span id="page-82-1"></span>**10.2.3.3.17 DdsDestinationOrder**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

**Range**

**Configuration Parameters**

**Container Name** DdsDestinationOrder

**SWS Item [ECUC\_Dds\_00058] Parameter Name** DdsDestinationOrderKind **Parent Container** [DdsDestinationOrder](#page-82-0)

**Type** EcucEnumerationParamDef

**Default value** [BY\\_RECEPTION\\_TIMESTAMP](#page-82-2)

**Parent Container** [DdsDataReaderQoS,](#page-59-0) [DdsDataWriterQoS,](#page-53-0) [DdsTopicQoS](#page-62-0) **Description** It describes the DDS DESTINATION\_ORDER QoS policy.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Publisher objects) running on different nodes.

**Link time** –

**Post-build time** –

**Description** This parameter controls the criteria used to determine the logical order among changes

This policy can be enabled only for DataWriters and DataReaders.

**Pre-compile time** X All Variants

**SWS Item**

Classic Platform

<span id="page-83-0"></span>Specifies the behavior of the Service in the case where the value of a sample changes (one or more times) before it can be successfully communicated to one or more existing subscribers. This QoS policy controls whether the Service should deliver only the most recent value, attempt to deliver all intermediate values, or do something in between.

made by Publisher entities to the same instance of data (i.e., matching Topic and key).

KEEP\_ALL On the publishing side, the Service will attempt to

**Tags:** atp.Status=draft

<span id="page-83-2"></span>KEEP\_LAST On the publishing side, the Service will only

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

84 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

take operation. **Tags:** atp.Status=draft

keep all samples (representing each value written) of each instance of data (identified by its key) managed by the DataWriter until they can be delivered to all subscribers. On the

subscribing side, the Service will attempt to keep all samples of each instance of data (identified by its key) managed by the DataReader. These samples are kept until the application "takes" them from the Service via the take operation.

attempt to keep the most recent "depth" samples of each instance of data (identified by its key) managed by the DataWriter. On the subscribing side, the DataReader will only attempt to keep the most recent "depth" samples received for each instance (identified by its key) until the application "takes" them via the DataReader's

This policy can be enabled only for DataWriters, DataReaders and Topics.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter controls the criteria used to determine the logical order among changes

<span id="page-83-1"></span>**10.2.3.3.18 DdsHistory**

**Container Name** DdsHistory

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Dds\_00060] Parameter Name** DdsHistoryKind **Parent Container** [DdsHistory](#page-83-0)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** [KEEP\\_LAST](#page-83-2) **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Range**

**Configuration Parameters**

**Parent Container** [DdsDataReaderQoS,](#page-59-0) [DdsDataWriterQoS,](#page-53-0) [DdsTopicQoS](#page-62-0)

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** It describes the DDS HISTORY QoS policy.

**SWS Item**

Classic Platform

**SWS Item [ECUC\_Dds\_00063] Parameter Name** DdsHistoryOrderDepth

**Type** EcucIntegerParamDef

**Description** Specifies the numbers of samples to keep.

**Tags:** atp.Status=draft

**Parent Container** [DdsDataReaderQoS,](#page-59-0) [DdsDataWriterQoS,](#page-53-0) [DdsTopicQoS](#page-62-0) **Description** It describes the DDS RESOURCE\_LIMITS QoS policy.

requested QoS.

**Tags:** atp.Status=draft

If DdsHistoryKind = KEEP\_ALL, this parameter has not effect.

**Pre-compile time** X All Variants

<span id="page-84-0"></span>This QoS specifies the resources that the Service can consume in order to meet the

This policy can be enabled only for Topics, DataReaders and DataWriters.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** It represents the maximum number of instances DataWriter (or DataReader) can

5

85 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Link time** –

**Post-build time** –

**Parent Container** [DdsHistory](#page-83-0)

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

<span id="page-84-1"></span>**10.2.3.3.19 DdsResourceLimits**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Range** 0 .. 65534 **Default value** 65534 **Post-Build Variant Value** false

**Configuration Parameters**

**Container Name** DdsResourceLimits

**SWS Item [ECUC\_Dds\_00064]**

**Parent Container** [DdsResourceLimits](#page-84-0)

**Type** EcucIntegerParamDef

**Parameter Name** DdsResouceLimitsMaxInstances

manage.

**Tags:** atp.Status=draft

**Multiplicity** 1

**Default value** 1 **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**SWS Item**

Classic Platform

4

**Description** It specifies the maximum number of datasamples the DataWriter (or DataReader) can

**Tags:** atp.Status=draft

this value to be less than max\_samples\_per\_instance.

**Pre-compile time** X All Variants

It is inconsistent for this value to be greater than max\_samples.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

86 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Link time** –

**Post-build time** –

**Description** It represents the maximum number of samples of any one instance a DataWriter (or

DataReader) can manage.

**Tags:** atp.Status=draft

manage across all the instances associated with it. Represents the maximum samples the middleware can store for any one DataWriter (or DataReader). It is inconsistent for

**Link time** –

**Post-build time** –

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65534 **Default value** 65534 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65534 **Default value** 65534 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dds\_00065]**

**Parent Container** [DdsResourceLimits](#page-84-0)

**Type** EcucIntegerParamDef

**Parameter Name** DdsResouceLimitsMaxSamplesPerInstance

**SWS Item [ECUC\_Dds\_00062]**

**Parent Container** [DdsResourceLimits](#page-84-0)

**Type** EcucIntegerParamDef

**Parameter Name** DdsResouceLimitsMaxSamples

**Pre-compile time** X All Variants

Classic Platform

<span id="page-86-0"></span>This QoS controls the behavior of the entity when acting as a factory for other entities. In other words, configures the side-effects of the create and delete operations. This policy can be enabled only for DomainParticipantFactory, DomainParticipant,

creates. If autoenable\_created\_entities==TRUE the factory will automatically enable

**Pre-compile time** X All Variants

<span id="page-86-1"></span>**10.2.3.3.20 DdsEntityFactory**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-86-3"></span>**10.2.3.3.21 DdsWriterDataLifecycle**

**SWS Item [ECUC\_Dds\_00066] Container Name** DdsWriterDataLifecycle **Parent Container** [DdsDataWriterQoS](#page-53-0)

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Container Name** DdsEntityFactory

**SWS Item [ECUC\_Dds\_00073]**

**Type** EcucBooleanParamDef

**Parent Container** [DdsEntityFactory](#page-86-0)

**Parameter Name** DdsEntityFactoryAutoenableCreatedEntities

**Parent Container** [DdsDomainParticipantQoS,](#page-47-1) [DdsPublisherQoS,](#page-50-0) [DdsSubscriberQoS](#page-56-0)

Publisher and Subscriber. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Description** It specifies whether the entity acting as a factory automatically enables the instances it

**Pre-compile time** X All Variants

It specifies the behavior of the DataWriter with regards to the lifecycle of the

each created Entity otherwise it will not.

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Description** It describes the DDS WRITER\_DATA\_LIFECYCLE QoS policy.

datainstances it manages.

**Tags:** atp.Status=draft

This policy can be enabled only for DataWriter.

<span id="page-86-2"></span>5

87 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Description** It describes the DDS ENTITY\_FACTORY QoS policy.

**SWS Item**

Classic Platform

4

**Description** It controls whether a DataWriter will automatically dispose instances each time they are

unregistered instances will also be considered disposed.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

unregistered. The setting autodispose\_unregistered\_instances = TRUE indicates that

<span id="page-87-0"></span>It specifies the behavior of the DataReader with regards to the lifecycle of the

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Dds\_00067]**

**Parent Container** [DdsWriterDataLifecycle](#page-86-2)

**Type** EcucBooleanParamDef

**Parameter Name** DdsAutodisposeUnregisteredInstances

**Tags:** atp.Status=draft

**Description** It describes the DDS READER\_DATA\_LIFECYCLE QoS policy.

data-instances it manages.

**Tags:** atp.Status=draft

This policy can be enabled only for DataReader.

5

88 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-87-1"></span>**10.2.3.3.22 DdsReaderDataLifecycle**

**SWS Item [ECUC\_Dds\_00095] Container Name** DdsReaderDataLifecycle **Parent Container** [DdsDataReaderQoS](#page-59-0)

**SWS Item [ECUC\_Dds\_00097]**

**Parent Container** [DdsReaderDataLifecycle](#page-87-0)

**Parameter Name** DdsAutopurgeDisposedSamplesDelay

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

Classic Platform

4 **Description** It indicates the duration the DataReader must retain information regarding instances that have the instance\_state NOT\_ALIVE\_DISPOSED.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** It indicates the duration the DataReader must retain information regarding instances

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

89 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

that have the instance\_state NOT\_ALIVE\_NO\_WRITERS.

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65534 **Default value** 65534 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65534 **Default value** 65534 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-88-0"></span>**10.3 Published Information**

**SWS Item [ECUC\_Dds\_00096]**

**Parent Container** [DdsReaderDataLifecycle](#page-87-0)

**Type** EcucIntegerParamDef

**Parameter Name** DdsAutopurgeNowriterSamplesDelay

**Type** EcucIntegerParamDef

Classic Platform

<span id="page-89-0"></span>**A Not applicable requirements**

90 of 90 Document ID 1069: AUTOSAR\_SWS\_ClassicPlatformDataDistributionService

Na

Classic Platform