Communication Protocol

• Initial release

**Document Title** Specification of DDS Service

**Document Change History**

1 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1110

2024-11-27 R24-11

Protocol

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Protocol

[1 Introduction and overview](#page-4-0) 5

[2 Use Cases](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Protocol Requirements](#page-8-0) 9

[5 Definition of terms and acronyms](#page-11-0) 12

[6 Protocol specification](#page-12-0) 13

[7 Configuration parameters](#page-61-0) 62

3 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Requirements Traceability](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Acronyms and abbreviations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.2 Definition of terms](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[6.1 Introduction](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.2 Message format](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.3 Message types](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.4 Services / Commands](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [6.5 Sequences \(lower layer\)](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [6.6 Error messages](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [6.7 Handling Events](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.8 Handling Triggers](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [6.9 Handling Method Calls](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [6.10 Handling Fields](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [6.11 Serialization of Payload](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [6.11.1 Basic Data Types](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . 56 [6.11.2 Enumeration Data Types](#page-56-0) . . . . . . . . . . . . . . . . . . . . . 57 [6.11.3 Structured Data Types \(structs\)](#page-56-1) . . . . . . . . . . . . . . . . . . 57 [6.11.4 Strings](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [6.11.5 Vectors and Arrays](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . 58 [6.11.6 Associative Maps](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . 58 [6.11.7 Variant](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [6.12 End-to-end communication protection](#page-59-0) . . . . . . . . . . . . . . . . . . . 60

[1.1 Protocol purpose and objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Applicability of the protocol](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Constraints and assumptions](#page-4-3) . . . . . . . . . . . . . . . . . . . 5 [1.2.2 Limitations](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Dependencies](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.1 Dependencies to other protocol layers](#page-5-2) . . . . . . . . . . . . . . 6 [1.3.2 Dependencies to other standards and norms](#page-5-3) . . . . . . . . . . 6 [1.3.3 Dependencies to the Application Layer](#page-5-4) . . . . . . . . . . . . . 6

**Contents**

Protocol

[7.1 Service Oriented Communication](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . 63

[8 Protocol usage and guidelines](#page-64-0) 65

[A Appendix](#page-65-0) 66

[B Change history of AUTOSAR traceable items](#page-66-0) 67

4 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

[lease R24-11](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [B.1.1 Added Specification Items in R24-11](#page-66-2) . . . . . . . . . . . . . . . 67 [B.1.2 Changed Specification Items in R24-11](#page-69-0) . . . . . . . . . . . . . 70 [B.1.3 Deleted Specification Items in R24-11](#page-70-0) . . . . . . . . . . . . . . 71

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-66-1)

Protocol

<span id="page-4-0"></span>**1 Introduction and overview**

Instances and Applications requiring (consuming) them.

Service Instances and Applications requiring (consuming) them.

This protocol applies to DDS Service-Oriented Communication in:

• Non-AUTOSAR platforms targeting AUTOSAR interoperability

The following constraints and assumptions apply to the present document:

Service Interface advertisement and discovery processes

• The OMG <sup>R</sup> DDS <sup>R</sup> family of standards already define wire protocols, data type

• Conversely, in this document "protocols" are described in terms of OMG <sup>R</sup> DDS <sup>R</sup> API interactions, QoS policies configuration and data type definitions involved in

5 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

<span id="page-4-1"></span>**1.1 Protocol purpose and objectives**

<span id="page-4-2"></span>**1.2 Applicability of the protocol**

• The AUTOSAR Classic Platform

• The AUTOSAR Adaptive Platform

<span id="page-4-3"></span>**1.2.1 Constraints and assumptions**

description formats, QoS policies and APIs

tion over DDS.

stances by Applications.

This protocol specification details the OMG <sup>R</sup> DDS <sup>R</sup> data types, QoS policies, sequences and semantics of the AUTOSAR Protocol for Service-Oriented Communica-

AUTOSAR platforms employ, among others, the Service-Oriented Architecture (SOA) communications paradigm. In SOA systems, Service Interfaces cohesively grouping Elements of various kinds are provided, required or both as Service In-

In this context, OMG <sup>R</sup> DDS <sup>R</sup> , as enabled by the Classic Platform Dds Basic Software Module and the Adaptive Platform DDS Network Binding, can be used to exercise Service-Oriented Communication between Applications providing (offering) Service

This protocol defines how the OMG <sup>R</sup> DDS <sup>R</sup> middleware standard can be employed to exercise Service-Oriented Communication between Applications providing (offering)

Protocol

<span id="page-5-0"></span>**1.2.2 Limitations**

<span id="page-5-1"></span>**1.3 Dependencies**

DDS <sup>R</sup> protocol standards:

files defined in [\[2\]](#page-7-4)

files defined in [\[2\]](#page-7-4)

and profiles:

Not applicable.

<span id="page-5-2"></span>**1.3.1 Dependencies to other protocol layers**

<span id="page-5-3"></span>**1.3.2 Dependencies to other standards and norms**

• DDS Minimum Profile defined in [\[3\]](#page-7-5)

<span id="page-5-4"></span>**1.3.3 Dependencies to the Application Layer**

The protocols described in this document rely, indirectly, upon the following OMG <sup>R</sup>

• DDS-XTYPES Minimal Programming Interface and Network Interoperability Pro-

The protocols described in this document target the following OMG <sup>R</sup> DDS <sup>R</sup> standards

• DDS-XTYPES Minimal Programming Interface and Network Interoperability Pro-

6 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

• DDS Wire Interoperability protocol (DDSI-RTPS) defined in [\[1\]](#page-7-3)

• DDS Wire Interoperability protocol (DDSI-RTPS) defined in [\[1\]](#page-7-3)

Not applicable.

Protocol

An Application offers, and publishes samples of, an Event of a Service Interface to other Applications in the network.

An Application subscribes to, and receives samples of, an Event of a Service Interface, possibly offered by other

An Application offers, and publishes samples of, a Trigger of a Service Interface to other Applications in the network.

An Application subscribes to, and receives samples of, a Trigger of a Service Interface, possibly offered by other

An Application offers, by publishing/receiving samples of, a Method of a Service Interface to other Applications in

An Application calls, by publishing/receiving samples of, a Method of a Service Interface, possibly offered by other

An Application offers, by publishing/receiving samples of, a Field of a Service Interface to other Applications in the

An Application calls/subscribes to, by publishing/receiving

samples of, a Field of a Service Interface, possibly

offered by other Applications in the network.

Applications in the network.

Applications in the network.

Applications in the network.

7 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

the network.

network.

<span id="page-6-0"></span>**2 Use Cases**

**UC\_001** Provide

**UC\_002** Require

**UC\_003** Provide

**UC\_004** Require

**UC\_005** Provide

**UC\_006** Require

**UC\_007** Provide

**UC\_008** Require

*ID Name Description*

event-based communica-

event-based communica-

trigger-based communica-

trigger-based communica-

tion

tion

tion

tion

tion

tion

tion

tion

methodbased

methodbased

communica-

communica-

field-based communica-

field-based communicaProtocol

<span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-3"></span>[1] DDS Interoperability Wire Protocol, Version 2.2 <http://www.omg.org/spec/DDSI-RTPS/2.2>

<https://www.omg.org/spec/DDS-XTypes/1.2>

<span id="page-7-5"></span>[3] Data Distribution Service (DDS), Version 1.4

<https://www.omg.org/spec/DDS-RPC/1.0>

<span id="page-7-7"></span>[5] Interface Definition Language (IDL), Version 4.2

<http://www.omg.org/spec/DDS/1.4>

<https://www.omg.org/spec/IDL/4.2>

AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-7-6"></span>[4] RPC over DDS, Version 1.0

<span id="page-7-8"></span>[6] E2E Protocol Specification

<span id="page-7-2"></span>**3.2 Related specification**

Not applicable.

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

8 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

<span id="page-7-4"></span>[2] Extensible and Dynamic Topic Types for DDS, Version 1.2

Protocol

[\[FO\\_PRS\\_DDS\\_00102\]](#page-15-1) [\[FO\\_PRS\\_DDS\\_00103\]](#page-16-0) [\[FO\\_PRS\\_DDS\\_00104\]](#page-16-1) [\[FO\\_PRS\\_DDS\\_00105\]](#page-16-2) [\[FO\\_PRS\\_DDS\\_00106\]](#page-17-0) [\[FO\\_PRS\\_DDS\\_00107\]](#page-17-1) [\[FO\\_PRS\\_DDS\\_00108\]](#page-17-2) [\[FO\\_PRS\\_DDS\\_00109\]](#page-18-0) [\[FO\\_PRS\\_DDS\\_00110\]](#page-18-1) [\[FO\\_PRS\\_DDS\\_00111\]](#page-18-2) [\[FO\\_PRS\\_DDS\\_00112\]](#page-19-0) [\[FO\\_PRS\\_DDS\\_00113\]](#page-19-1) [\[FO\\_PRS\\_DDS\\_00200\]](#page-21-1) [\[FO\\_PRS\\_DDS\\_00201\]](#page-22-0) [\[FO\\_PRS\\_DDS\\_00202\]](#page-22-1) [\[FO\\_PRS\\_DDS\\_00203\]](#page-22-2) [\[FO\\_PRS\\_DDS\\_00204\]](#page-22-3) [\[FO\\_PRS\\_DDS\\_00205\]](#page-23-0) [\[FO\\_PRS\\_DDS\\_00206\]](#page-23-1) [\[FO\\_PRS\\_DDS\\_00207\]](#page-24-0) [\[FO\\_PRS\\_DDS\\_00208\]](#page-24-1) [\[FO\\_PRS\\_DDS\\_00209\]](#page-24-2) [\[FO\\_PRS\\_DDS\\_00210\]](#page-25-0) [\[FO\\_PRS\\_DDS\\_00211\]](#page-25-1) [\[FO\\_PRS\\_DDS\\_00212\]](#page-26-0) [\[FO\\_PRS\\_DDS\\_00300\]](#page-27-1) [\[FO\\_PRS\\_DDS\\_00301\]](#page-29-0) [\[FO\\_PRS\\_DDS\\_00302\]](#page-31-0) [\[FO\\_PRS\\_DDS\\_00303\]](#page-33-0) [\[FO\\_PRS\\_DDS\\_00304\]](#page-34-0) [\[FO\\_PRS\\_DDS\\_00305\]](#page-34-1) [\[FO\\_PRS\\_DDS\\_00306\]](#page-35-0) [\[FO\\_PRS\\_DDS\\_00307\]](#page-35-1) [\[FO\\_PRS\\_DDS\\_00308\]](#page-36-0) [\[FO\\_PRS\\_DDS\\_00309\]](#page-36-1) [\[FO\\_PRS\\_DDS\\_00310\]](#page-37-0) [\[FO\\_PRS\\_DDS\\_00311\]](#page-37-1) [\[FO\\_PRS\\_DDS\\_00312\]](#page-38-0) [\[FO\\_PRS\\_DDS\\_00313\]](#page-38-1) [\[FO\\_PRS\\_DDS\\_00400\]](#page-40-1) [\[FO\\_PRS\\_DDS\\_00401\]](#page-41-0) [\[FO\\_PRS\\_DDS\\_00402\]](#page-41-1) [\[FO\\_PRS\\_DDS\\_00403\]](#page-42-0) [\[FO\\_PRS\\_DDS\\_00404\]](#page-42-1) [\[FO\\_PRS\\_DDS\\_00405\]](#page-42-2) [\[FO\\_PRS\\_DDS\\_00406\]](#page-43-0) [\[FO\\_PRS\\_DDS\\_00407\]](#page-43-1) [\[FO\\_PRS\\_DDS\\_00408\]](#page-45-0) [\[FO\\_PRS\\_DDS\\_00409\]](#page-47-0) [\[FO\\_PRS\\_DDS\\_00410\]](#page-49-0) [\[FO\\_PRS\\_DDS\\_00411\]](#page-49-1) [\[FO\\_PRS\\_DDS\\_00412\]](#page-50-0) [\[FO\\_PRS\\_DDS\\_00413\]](#page-51-0) [\[FO\\_PRS\\_DDS\\_00414\]](#page-51-1) [\[FO\\_PRS\\_DDS\\_00415\]](#page-52-0) [\[FO\\_PRS\\_DDS\\_00416\]](#page-52-1) [\[FO\\_PRS\\_DDS\\_00417\]](#page-53-0) [\[FO\\_PRS\\_DDS\\_00418\]](#page-53-1) [\[FO\\_PRS\\_DDS\\_00419\]](#page-53-2) [\[FO\\_PRS\\_DDS\\_00500\]](#page-55-2) [\[FO\\_PRS\\_DDS\\_00501\]](#page-55-3) [\[FO\\_PRS\\_DDS\\_00502\]](#page-56-3) [\[FO\\_PRS\\_DDS\\_00503\]](#page-56-4) [\[FO\\_PRS\\_DDS\\_00504\]](#page-56-5) [\[FO\\_PRS\\_DDS\\_00505\]](#page-57-2) [\[FO\\_PRS\\_DDS\\_00506\]](#page-57-3) [\[FO\\_PRS\\_DDS\\_00507\]](#page-57-4) [\[FO\\_PRS\\_DDS\\_00508\]](#page-57-5) [\[FO\\_PRS\\_DDS\\_00509\]](#page-58-1) [\[FO\\_PRS\\_DDS\\_00510\]](#page-55-4)

[\[FO\\_PRS\\_DDS\\_00502\]](#page-56-3) [\[FO\\_PRS\\_DDS\\_00503\]](#page-56-4) [\[FO\\_PRS\\_DDS\\_00504\]](#page-56-5) [\[FO\\_PRS\\_DDS\\_00505\]](#page-57-2) [\[FO\\_PRS\\_DDS\\_00506\]](#page-57-3) [\[FO\\_PRS\\_DDS\\_00507\]](#page-57-4) [\[FO\\_PRS\\_DDS\\_00508\]](#page-57-5) [\[FO\\_PRS\\_DDS\\_00509\]](#page-58-1)

[\[FO\\_PRS\\_DDS\\_00510\]](#page-55-4)

<span id="page-8-0"></span>**4 Protocol Requirements**

• DDS Minimum Profile defined in [\[3\]](#page-7-5)

<span id="page-8-1"></span>**4.1 Requirements Traceability**

**Requirement Description Satisfied by**

files defined in [\[2\]](#page-7-4)

supporting:

Implementation of this protocol requires an OMG <sup>R</sup> DDS <sup>R</sup> middleware implementation

• DDS-XTYPES Minimal Programming Interface and Network Interoperability Pro-

<span id="page-8-2"></span>**[FO\_RS\_Dds\_00001]** DDS Compliance [\[FO\\_PRS\\_DDS\\_00100\]](#page-14-1) [\[FO\\_PRS\\_DDS\\_00101\]](#page-15-0)

<span id="page-8-3"></span>**[FO\_RS\_Dds\_00002]** DDS standard serialization rules [\[FO\\_PRS\\_DDS\\_00500\]](#page-55-2) [\[FO\\_PRS\\_DDS\\_00501\]](#page-55-3)

5

9 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

• DDS Wire Interoperability protocol (DDSI-RTPS) defined in [\[1\]](#page-7-3)

Protocol

[\[FO\\_PRS\\_DDS\\_00200\]](#page-21-1) [\[FO\\_PRS\\_DDS\\_00204\]](#page-22-3) [\[FO\\_PRS\\_DDS\\_00300\]](#page-27-1) [\[FO\\_PRS\\_DDS\\_00304\]](#page-34-0) [\[FO\\_PRS\\_DDS\\_00305\]](#page-34-1) [\[FO\\_PRS\\_DDS\\_00306\]](#page-35-0) [\[FO\\_PRS\\_DDS\\_00307\]](#page-35-1) [\[FO\\_PRS\\_DDS\\_00400\]](#page-40-1) [\[FO\\_PRS\\_DDS\\_00404\]](#page-42-1) [\[FO\\_PRS\\_DDS\\_00405\]](#page-42-2) [\[FO\\_PRS\\_DDS\\_00407\]](#page-43-1) [\[FO\\_PRS\\_DDS\\_00410\]](#page-49-0) [\[FO\\_PRS\\_DDS\\_00411\]](#page-49-1) [\[FO\\_PRS\\_DDS\\_00412\]](#page-50-0) [\[FO\\_PRS\\_DDS\\_00413\]](#page-51-0) [\[FO\\_PRS\\_DDS\\_00603\]](#page-59-1)

[\[FO\\_PRS\\_DDS\\_00200\]](#page-21-1) [\[FO\\_PRS\\_DDS\\_00201\]](#page-22-0) [\[FO\\_PRS\\_DDS\\_00301\]](#page-29-0) [\[FO\\_PRS\\_DDS\\_00302\]](#page-31-0) [\[FO\\_PRS\\_DDS\\_00303\]](#page-33-0) [\[FO\\_PRS\\_DDS\\_00401\]](#page-41-0) [\[FO\\_PRS\\_DDS\\_00408\]](#page-45-0) [\[FO\\_PRS\\_DDS\\_00409\]](#page-47-0) [\[FO\\_PRS\\_DDS\\_00501\]](#page-55-3) [\[FO\\_PRS\\_DDS\\_00502\]](#page-56-3) [\[FO\\_PRS\\_DDS\\_00503\]](#page-56-4) [\[FO\\_PRS\\_DDS\\_00504\]](#page-56-5) [\[FO\\_PRS\\_DDS\\_00505\]](#page-57-2) [\[FO\\_PRS\\_DDS\\_00506\]](#page-57-3) [\[FO\\_PRS\\_DDS\\_00507\]](#page-57-4) [\[FO\\_PRS\\_DDS\\_00508\]](#page-57-5) [\[FO\\_PRS\\_DDS\\_00509\]](#page-58-1) [\[FO\\_PRS\\_DDS\\_00510\]](#page-55-4)

[\[FO\\_PRS\\_DDS\\_00105\]](#page-16-2) [\[FO\\_PRS\\_DDS\\_00106\]](#page-17-0) [\[FO\\_PRS\\_DDS\\_00107\]](#page-17-1) [\[FO\\_PRS\\_DDS\\_00108\]](#page-17-2) [\[FO\\_PRS\\_DDS\\_00109\]](#page-18-0) [\[FO\\_PRS\\_DDS\\_00110\]](#page-18-1) [\[FO\\_PRS\\_DDS\\_00111\]](#page-18-2) [\[FO\\_PRS\\_DDS\\_00112\]](#page-19-0) [\[FO\\_PRS\\_DDS\\_00113\]](#page-19-1) [\[FO\\_PRS\\_DDS\\_00200\]](#page-21-1) [\[FO\\_PRS\\_DDS\\_00202\]](#page-22-1) [\[FO\\_PRS\\_DDS\\_00203\]](#page-22-2) [\[FO\\_PRS\\_DDS\\_00204\]](#page-22-3) [\[FO\\_PRS\\_DDS\\_00205\]](#page-23-0) [\[FO\\_PRS\\_DDS\\_00206\]](#page-23-1) [\[FO\\_PRS\\_DDS\\_00207\]](#page-24-0) [\[FO\\_PRS\\_DDS\\_00208\]](#page-24-1) [\[FO\\_PRS\\_DDS\\_00209\]](#page-24-2) [\[FO\\_PRS\\_DDS\\_00210\]](#page-25-0) [\[FO\\_PRS\\_DDS\\_00211\]](#page-25-1) [\[FO\\_PRS\\_DDS\\_00212\]](#page-26-0) [\[FO\\_PRS\\_DDS\\_00300\]](#page-27-1) [\[FO\\_PRS\\_DDS\\_00304\]](#page-34-0) [\[FO\\_PRS\\_DDS\\_00305\]](#page-34-1) [\[FO\\_PRS\\_DDS\\_00306\]](#page-35-0) [\[FO\\_PRS\\_DDS\\_00307\]](#page-35-1) [\[FO\\_PRS\\_DDS\\_00308\]](#page-36-0) [\[FO\\_PRS\\_DDS\\_00309\]](#page-36-1) [\[FO\\_PRS\\_DDS\\_00310\]](#page-37-0) [\[FO\\_PRS\\_DDS\\_00311\]](#page-37-1) [\[FO\\_PRS\\_DDS\\_00312\]](#page-38-0) [\[FO\\_PRS\\_DDS\\_00313\]](#page-38-1) [\[FO\\_PRS\\_DDS\\_00400\]](#page-40-1) [\[FO\\_PRS\\_DDS\\_00402\]](#page-41-1) [\[FO\\_PRS\\_DDS\\_00403\]](#page-42-0) [\[FO\\_PRS\\_DDS\\_00404\]](#page-42-1) [\[FO\\_PRS\\_DDS\\_00405\]](#page-42-2) [\[FO\\_PRS\\_DDS\\_00406\]](#page-43-0) [\[FO\\_PRS\\_DDS\\_00407\]](#page-43-1) [\[FO\\_PRS\\_DDS\\_00410\]](#page-49-0) [\[FO\\_PRS\\_DDS\\_00411\]](#page-49-1) [\[FO\\_PRS\\_DDS\\_00412\]](#page-50-0) [\[FO\\_PRS\\_DDS\\_00413\]](#page-51-0) [\[FO\\_PRS\\_DDS\\_00414\]](#page-51-1) [\[FO\\_PRS\\_DDS\\_00415\]](#page-52-0) [\[FO\\_PRS\\_DDS\\_00416\]](#page-52-1) [\[FO\\_PRS\\_DDS\\_00417\]](#page-53-0) [\[FO\\_PRS\\_DDS\\_00418\]](#page-53-1)

[\[FO\\_PRS\\_DDS\\_00419\]](#page-53-2)

[\[FO\\_PRS\\_DDS\\_00419\]](#page-53-2)

[\[FO\\_PRS\\_DDS\\_00603\]](#page-59-1) [\[FO\\_PRS\\_DDS\\_00604\]](#page-60-0)

[\[FO\\_PRS\\_DDS\\_00304\]](#page-34-0) [\[FO\\_PRS\\_DDS\\_00307\]](#page-35-1) [\[FO\\_PRS\\_DDS\\_00308\]](#page-36-0) [\[FO\\_PRS\\_DDS\\_00309\]](#page-36-1) [\[FO\\_PRS\\_DDS\\_00313\]](#page-38-1) [\[FO\\_PRS\\_DDS\\_00402\]](#page-41-1) [\[FO\\_PRS\\_DDS\\_00414\]](#page-51-1) [\[FO\\_PRS\\_DDS\\_00415\]](#page-52-0)

4

<span id="page-9-0"></span>**[FO\_RS\_Dds\_00005]** DDS Quality of Service [\[FO\\_PRS\\_DDS\\_00100\]](#page-14-1) [\[FO\\_PRS\\_DDS\\_00104\]](#page-16-1)

<span id="page-9-1"></span>**[FO\_RS\_Dds\_00007]** Type Definition [\[FO\\_PRS\\_DDS\\_00100\]](#page-14-1) [\[FO\\_PRS\\_DDS\\_00101\]](#page-15-0)

<span id="page-9-2"></span>**[FO\_RS\_Dds\_00008]** Customization [\[FO\\_PRS\\_DDS\\_00100\]](#page-14-1) [\[FO\\_PRS\\_DDS\\_00104\]](#page-16-1)

<span id="page-9-4"></span>**[FO\_RS\_Dds\_00010]** Safety mechanism [\[FO\\_PRS\\_DDS\\_00601\]](#page-59-2) [\[FO\\_PRS\\_DDS\\_00602\]](#page-59-3)

<span id="page-9-3"></span>**[FO\_RS\_Dds\_00015]** Publish [\[FO\\_PRS\\_DDS\\_00102\]](#page-15-1) [\[FO\\_PRS\\_DDS\\_00202\]](#page-22-1)

5

10 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

**Requirement Description Satisfied by**

Protocol

[\[FO\\_PRS\\_DDS\\_00105\]](#page-16-2) [\[FO\\_PRS\\_DDS\\_00203\]](#page-22-2) [\[FO\\_PRS\\_DDS\\_00204\]](#page-22-3) [\[FO\\_PRS\\_DDS\\_00205\]](#page-23-0) [\[FO\\_PRS\\_DDS\\_00211\]](#page-25-1) [\[FO\\_PRS\\_DDS\\_00212\]](#page-26-0) [\[FO\\_PRS\\_DDS\\_00305\]](#page-34-1) [\[FO\\_PRS\\_DDS\\_00306\]](#page-35-0) [\[FO\\_PRS\\_DDS\\_00310\]](#page-37-0) [\[FO\\_PRS\\_DDS\\_00311\]](#page-37-1) [\[FO\\_PRS\\_DDS\\_00312\]](#page-38-0) [\[FO\\_PRS\\_DDS\\_00403\]](#page-42-0) [\[FO\\_PRS\\_DDS\\_00404\]](#page-42-1) [\[FO\\_PRS\\_DDS\\_00405\]](#page-42-2)

[\[FO\\_PRS\\_DDS\\_00416\]](#page-52-1)

[\[FO\\_PRS\\_DDS\\_00416\]](#page-52-1)

[\[FO\\_PRS\\_DDS\\_00416\]](#page-52-1)

[\[FO\\_PRS\\_DDS\\_00416\]](#page-52-1)

[\[FO\\_PRS\\_DDS\\_00416\]](#page-52-1)

[\[FO\\_PRS\\_DDS\\_00416\]](#page-52-1)

4

**Table 4.1: Requirements Tracing**

11 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

<span id="page-10-0"></span>**[FO\_RS\_Dds\_00016]** Subscribe [\[FO\\_PRS\\_DDS\\_00103\]](#page-16-0) [\[FO\\_PRS\\_DDS\\_00104\]](#page-16-1)

**Requirement Description Satisfied by**

shall map the protocol independent Service Oriented Communication to the configured protocol binding and shall execute the protocol

provide an interface to call methods of other applications synchronously

provide an interface to call service methods asynchronously

trigger the set method of the application which provides the field

trigger the get method of the application which provides the field

<span id="page-10-1"></span>**[RS\_CM\_00204]** The Communication Management

accordingly.

<span id="page-10-2"></span>**[RS\_CM\_00212]** Communication Management shall

<span id="page-10-3"></span>**[RS\_CM\_00213]** Communication Management shall

<span id="page-10-4"></span>**[RS\_CM\_00220]** Communication Management shall

<span id="page-10-5"></span>**[RS\_CM\_00221]** Communication Management shall

Protocol

<span id="page-11-0"></span>**5 Definition of terms and acronyms**

<span id="page-11-1"></span>**5.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

QoS Quality of Service

XTYPES eXtensible Types

**Terms: Description:**

<span id="page-11-2"></span>**5.2 Definition of terms**

OMG Object Management Group

RTPS Real-Time Publish-Subscribe

DDSI Data Distribution Service Interoperability

Entity The base class for all other DDS Entities.

other.

<span id="page-11-3"></span>subscribed. Publisher Provides the actual dissemination of publications.

**Table 5.1: Acronyms and abbreviations used in the scope of this Document**

<span id="page-11-5"></span>DomainParticipant Represents the participation of the application on a communication plane that

<span id="page-11-7"></span>DataWriter Provides the application functionality to set the value of the data to be published

**Table 5.2: Definition of terms in the scope of this Document**

12 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

<span id="page-11-6"></span>Topic Reprepsents the most basic description of the data to be published and

<span id="page-11-4"></span>under a given Topic. Subscriber Provides the actual reception of the data resulting from its subscriptions. DataReader Provides the application with (1) functionality to declare the data it wishes to

<span id="page-11-9"></span><span id="page-11-8"></span>attached Subscriber. QoS Profile Grouping of QoS Policy values applicable to one or more DDS Entities.

isolates applications running on the same set of physical computers from each

receive (i.e., make a subscription) and (2) to access the data received by the

Protocol

In the scope of the Service-Oriented Discovery protocol protocol three distinct Resource Identification Mechanisms can be configured, defining how Service Interfaces and their individual Instances (the "Resources") are uniquely instantiated and

• The Partition -based mechanism, where DDS [Publisher](#page-11-3) and [Subscriber](#page-11-4) Entity PARTITION QoS policy is leveraged to isolate each Service Instance and their consumers into a uniquely named DDS Partition. De-facto choice in:

• The DDS [Topic](#page-11-6) Prefix -based mechanism, where unique Service Instance Identifiers are included in all the DDS [Topic](#page-11-6) names conforming the Service

• The Instance -based mechanism, where in-band (i.e. included in AUTOSAR DDS Data Types) unique Service Instance Identifier Fields are used to uniquely

As shown in the protocol specification items to follow, the choice of Resource Identification Mechanism influences how different Service Instances convey Elements

13 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

**–** DDS [DomainParticipant](#page-11-5) QoS -based discovery protocol.

<span id="page-12-0"></span>**6 Protocol specification**

addressable with a particular DDS Domain:

**–** DDS [Topic](#page-11-6) -based discovery protocol.

**–** DDS [Topic](#page-11-6) -based discovery protocol.

**–** DDS [Topic](#page-11-6) -based discovery protocol.

identify different Service Instances. Available in:

such as Events, Triggers, Methods and Fields over DDS.

Message format is defined by the OMG <sup>R</sup> DDSI-RTPS standard ([\[1\]](#page-7-3)).

Message types are defined by the OMG <sup>R</sup> DDSI-RTPS standard ([\[1\]](#page-7-3)).

But also available in:

Interface. Available in:

<span id="page-12-2"></span>**6.2 Message format**

<span id="page-12-3"></span>**6.3 Message types**

<span id="page-12-1"></span>**6.1 Introduction**

Protocol

<span id="page-13-0"></span>**6.4 Services / Commands**

<span id="page-13-1"></span>**6.5 Sequences (lower layer)**

<span id="page-13-2"></span>**6.6 Error messages**

Sequences are defined by the OMG <sup>R</sup> DDS <sup>R</sup> standard ([\[3\]](#page-7-5)).

Error messages are defined by the OMG <sup>R</sup> DDSI-RTPS standard ([\[1\]](#page-7-3)).

14 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

Not applicable.

Protocol

<span id="page-14-0"></span>**6.7 Handling Events**

*Status:* DRAFT

Name>

terface.

Service Instance.

vice Interface Event.

**–** Where:

[Topic](#page-11-6) shall be configured as follows:

<span id="page-14-1"></span>**[FO\_PRS\_DDS\_00100] Mapping Events to DDS Topics**

[RS\\_Dds\\_00008](#page-9-2)

<svcMinVersion>/<eventTopicName>

icy: ara.com://services/<svcId>/<svcInId>

[jorVersion>](#page-62-4) for the Service Interface.

[norVersion>](#page-62-5) for the Service Interface.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00005,](#page-9-0) [FO\\_RS\\_Dds\\_00007,](#page-9-1) [FO\\_-](#page-9-2)

dEvery Event of a ServiceInterface shall be mapped to a DDS [Topic](#page-11-6). This DDS

**–** If the Service Instance has been advertised with the

[<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION or SER-VICE\_INSTANCE\_RESOURCE\_INSTANCE\_ID, then the DDS [Topic](#page-11-6) name shall be set to ara.com://services/<svcId>/<svcMajVersion>.

**–** Additionally, if the provided or consumed Service Instance has been advertised with the [<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, then samples of this DDS [Topic](#page-11-6) shall be sent and received via DDS [DataWriter](#page-11-7)s and [DataReader](#page-11-8)s whose respective parent DDS [Publisher](#page-11-3) and [Sub](#page-11-4)[scriber](#page-11-4) objects include the following partition in the PARTITION QoS pol-

**–** Finally, if the provided or consumed Service Instance has been advertised with the [<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_TOPIC\_PREFIX, then the topic name shall be set to ara.com://services/<svcId>/<svcInId>/<eventTopic-

**<svcId>** is the value of [<DDSServiceInterfaceID>](#page-62-2) for the Service In-

**<svcInId>** is the stringified value of [<DDSServiceInstanceID>](#page-62-3) for the

**<svcMajVersion>** is the stringified value of [<DDSInterfaceMa-](#page-62-4)

**<svcMinVersion>** is the stringified value of [<DDSInterfaceMi-](#page-62-5)

**<eventTopicName>** is the value of [<DDSEventTopicName>](#page-62-6) for the Ser-

15 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

• The DDS [Topic](#page-11-6) name shall be derived according to the following rules:

Protocol

• The Topic Data Type of the DDS [Topic](#page-11-6) shall be defined as specified in [\[FO\\_PRS\\_DDS\\_00101\]](#page-15-0), and shall be registered under the equivalent data type

dThe data type of the DDS [Topic](#page-11-6) representing an Event shall be constructed accord-

**<EventTypeName>** is the symbol defined for the Implementation Data Type as-

**instance\_id** is a @key member of the type, which identifies all samples with the

**data** is the actual value of the Event, which shall be constructed and encoded ac-

dWhen instructed to send an Event sample, a new sample shall be constructed of the

This sample shall be then passed as a parameter to the write() function of the DDS [DataWriter](#page-11-7) associated with the Event, which shall serialize the sample according

16 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

• The Instance Id field (instance\_id) shall be set to the value of [<DDSServi-](#page-62-3)

cording to the DDS serialization rules. The @external annotation is optionally allowed, for cases where references yield implementation benefits over values.

same instance\_id as samples of the same DDS [Topic](#page-11-6) Instance.

<span id="page-15-0"></span>**[FO\_PRS\_DDS\_00101] DDS [Topic](#page-11-6) data type definition**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00007](#page-9-1)

name.

<sup>4</sup> };

Where:

c

*Status:* DRAFT

ing to the following IDL definition:

sociated with the Event

*Status:* DRAFT

[ceInstanceID>](#page-62-3).

<sup>1</sup> struct <EventTypeName>EventType { <sup>2</sup> @key uint16 instance\_id; <sup>3</sup> <EventTypeName> data;

<span id="page-15-1"></span>**[FO\_PRS\_DDS\_00102] Sending an Event sample**

to the serialization rules, and publish it over DDS.c

The DDS serialization rules are defined in section [6.11.](#page-55-0)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00015](#page-9-3)

equivalent DDS [Topic](#page-11-6) data type according to [\[FO\\_PRS\\_DDS\\_00101\]](#page-15-0).

• The Data field (data) shall be set to the data to be sent.

c

Protocol

<span id="page-16-0"></span>**[FO\_PRS\_DDS\_00103] Subscribing to an Event**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00016](#page-10-0)

PRS\_DDSSD\_00201] and [FO\_PRS\_DDSSD\_00205].c

[RS\\_Dds\\_00008](#page-9-2)

The DDS [DataReader](#page-11-8) shall be configured as follows:

TORY QoS shall be overridden as follows:

[\[FO\\_PRS\\_DDS\\_00105\]](#page-16-2).

*Status:* DRAFT

data type specified in [\[FO\\_PRS\\_DDS\\_00101\]](#page-15-0).

**–** history.kind = KEEP\_LAST\_HISTORY\_QOS

**–** history.depth = <cache size value>

• StatusMask: Shall be set to STATUS\_MASK\_NONE

dWhen instructed to subscribe to an Event with a given cache size, a DDS [DataReader](#page-11-8) (see [\[FO\\_PRS\\_DDS\\_00104\]](#page-16-1)) shall be created using a DDS [Sub](#page-11-4)[scriber](#page-11-4) according to [FO\_PRS\_DDSSD\_00101], [FO\_PRS\_DDSSD\_00105], [FO\_-

<span id="page-16-1"></span>**[FO\_PRS\_DDS\_00104] Creating a DDS [DataReader](#page-11-8) for Event subscription**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00016,](#page-10-0) [FO\\_RS\\_Dds\\_00005,](#page-9-0) [FO\\_-](#page-9-2)

dA DDS [DataReader](#page-11-8) for the DDS [Topic](#page-11-6) associated with the Event of a ServiceInterface (see [\[FO\\_PRS\\_DDS\\_00100\]](#page-14-1)) shall be created. If the provided or consumed Service Instance has been advertised with the identifier\_type attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, to ensure the proxy communicates only with the service instance it is bound to, the DDS DDS [Subscriber](#page-11-4) created in [FO\_PRS\_DDSSD\_00105] or [FO\_PRS\_DDSSD\_00205] shall be used to create the

• DataReaderQos: Defines the DDS [QoS Profile](#page-11-9) to be used for the DDS [DataReader](#page-11-8), obtained from [<DDSServiceInstanceEventQosProfile>](#page-62-7). To configure the [DataReader](#page-11-8)'s cache size, the value of the [DataReader](#page-11-8)'s HIS-

• Listener: A DDS [DataReader](#page-11-8) Listener listener as per

<span id="page-16-2"></span>**[FO\_PRS\_DDS\_00105] Defining a DDS [DataReader](#page-11-8) Listener for a subscribed**

dA DDS DDS [DataReader](#page-11-8) Listener instance shall be created, capable of handling notifications when a new sample is received and/or when the matched status of the Event subscription changes. This object shall handle samples of the DDS [Topic](#page-11-6)

17 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00016](#page-10-0)

*Status:* DRAFT

*Status:* DRAFT

DDS [DataReader](#page-11-8).

c

**Event**

Protocol

The DDS [DataReader](#page-11-8) Listener shall provide the following callbacks according to

• An on\_data\_available() callback that dispatches received event samples to upper layer handler when valid samples become avilable in the DDS

• An on\_subscription\_matched() callback that forwards the subscription

dWhen instructed to unsubscribe from a service Event, the DDS [DataReader](#page-11-8) asso-

dWhen instructed to provide the subscription state, the existence of a DDS [DataReader](#page-11-8) associated with the Event subscription (see [\[FO\\_PRS\\_DDS\\_00103\]](#page-16-0))

**–** Otherwise, the subscription state shall be determined as pending.

<span id="page-17-2"></span>**[FO\_PRS\_DDS\_00108] Retrieving new data samples from an Event**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-9-2)

performed on the DDS [DataReader](#page-11-8) associated to the Event.c

• Otherwise, if the DDS [DataReader](#page-11-8) does not exist, the subscription state shall

dWhen instructed to retrieve new Event data samples, a take() operation shall be

18 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

• If the DDS [DataReader](#page-11-8) does exist, the DDS [DataReader](#page-11-8)'s get\_subscription\_matched\_status() function shall be called, then:

**–** If the total\_count attribute of the resulting SubscriptionMatched-Status is greater than zero, the subscription state shall be determined as

the specified instructions:

c

c

[DataReader](#page-11-8) cache.

*Status:* DRAFT

*Status:* DRAFT

subscribed.

*Status:* DRAFT

be determined as not subscribed.

shall be checked:

state to upper layers handlers.

ciated with the Event shall be deleted.c

<span id="page-17-0"></span>**[FO\_PRS\_DDS\_00106] Unsubscribing from an Event**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-9-2)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-9-2)

<span id="page-17-1"></span>**[FO\_PRS\_DDS\_00107] Obtaining subscription state from an Event**

Protocol

<span id="page-18-0"></span>**[FO\_PRS\_DDS\_00109] Requesting number of free sample slots from an Event**

dWhen instructed to provide the number of free sample slots, the number of free sam-

dWhen instructed to register an Event reception handler, the following operations shall

• Get a reference to the DDS [DataReader](#page-11-8)'s Listener (see

• Set the Listener's on\_data\_available callback to the new event reception

• Update the DDS [DataReader](#page-11-8)'s Listener by calling set\_listener() with

DATA\_AVAILABLE\_STATUS, set it to DATA\_AVAILABLE\_STATUS.

dWhen instructed to unregister an Event reception handler, the following operations

• Get a reference to the DDS [DataReader](#page-11-8)'s Listener (see

• Update the DDS [DataReader](#page-11-8)'s listener by calling set\_listener() with lis-

19 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

**–** If the original value of StatusMask was STATUS\_MASK\_NONE or

**–** If the original value of StatusMask was SUBSCRIP-TION\_MATCHED\_STATUS, set it to DATA\_AVAILABLE\_STATUS|SUB-

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS| SUBSCRIPTION\_MATCHED\_STATUS, set it to DATA\_AVAILABLE\_STATUS|

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-9-2)

ple slots in the DDS [DataReader](#page-11-8) cache shall be returned.c

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-9-2)

listener equal to the new Listener object.

SCRIPTION\_MATCHED\_STATUS.

SUBSCRIPTION\_MATCHED\_STATUS.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-9-2)

tener equal to the new Listener object.

<span id="page-18-2"></span>**[FO\_PRS\_DDS\_00111] Unregistering an Event reception handler**

[\[FO\\_PRS\\_DDS\\_00105\]](#page-16-2)) using the get\_listener() function.

• Set the Listener's on\_data\_available callback to NULL.

<span id="page-18-1"></span>**[FO\_PRS\_DDS\_00110] Registering an Event reception handler**

[\[FO\\_PRS\\_DDS\\_00105\]](#page-16-2)) using the get\_listener() function.

*Status:* DRAFT

*Status:* DRAFT

• Set StatusMask as follows:

*Status:* DRAFT

shall be performed:

be performed:

handler.

c

Protocol

**–** If the original value of StatusMask was STATUS\_MASK\_NONE or

**–** If the original value of StatusMask was SUBSCRIP-TION\_MATCHED\_STATUS, set it to SUBSCRIPTION\_MATCHED\_STATUS.

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS| SUBSCRIPTION\_MATCHED\_STATUS, set it to SUBSCRIP-

<span id="page-19-0"></span>**[FO\_PRS\_DDS\_00112] Registering an Event subscription state change handler**

dWhen instructed to register an Event subscription state change handler, the following

[\[FO\\_PRS\\_DDS\\_00105\]](#page-16-2)) using the get\_listener() function.

• Get a reference to the DDS [DataReader](#page-11-8)'s Listener (see

• Set the Listener's set\_subscription\_state\_change\_handler callback

• Update the DDS [DataReader](#page-11-8)'s listener by calling set\_listener() with lis-

**–** If the original value of StatusMask was STATUS\_MASK\_NONE or SUBSCRIPTION\_MATCHED\_STATUS, set it to SUBSCRIP-

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS, set it to DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS.

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS| SUBSCRIPTION\_MATCHED\_STATUS, set it to DATA\_AVAILABLE\_STATUS|

<span id="page-19-1"></span>**[FO\_PRS\_DDS\_00113] Unregistering an Event subscription state change han-**

dWhen instructed to unregister an Event subscription state change handler, the fol-

20 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

DATA\_AVAILABLE\_STATUS, set it to STATUS\_MASK\_NONE.

• Set StatusMask as follows:

*Status:* DRAFT

operations shall be performed:

c

c

**dler**

TION\_MATCHED\_STATUS.

to the new event reception handler.

TION\_MATCHED\_STATUS.

• Set StatusMask as follows:

*Status:* DRAFT

lowing operations shall be performed:

tener equal to the new Listener object.

SUBSCRIPTION\_MATCHED\_STATUS.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-9-2)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-9-2)

Protocol

• Get a reference to the DDS [DataReader](#page-11-8)'s Listener (see

• Set the Listener's set\_subscription\_state\_change\_handler callback

• Update the DDS [DataReader](#page-11-8)'s listener by calling set\_listener() with lis-

SCRIPTION\_MATCHED\_STATUS, set it to STATUS\_MASK\_NONE.

21 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

**–** If the original value of StatusMask was STATUS\_MASK\_NONE or SUB-

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS, set it

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS|SUB-SCRIPTION\_MATCHED\_STATUS, set it to DATA\_AVAILABLE\_STATUS.

[\[FO\\_PRS\\_DDS\\_00105\]](#page-16-2)) using the get\_listener() function.

tener equal to the new Listener object.

to DATA\_AVAILABLE\_STATUS.

• Set StatusMask as follows:

to NULL.

c

Protocol

<span id="page-21-0"></span>**6.8 Handling Triggers**

*Status:* DRAFT

gerTopicName>

Interface.

Service Instance.

Service Interface Event.

**–** Where:

be configured as follows:

<span id="page-21-1"></span>**[FO\_PRS\_DDS\_00200] Mapping Triggers to DDS Topics**

[RS\\_Dds\\_00008](#page-9-2)

<svcMinVersion>/<triggerTopicName>

icy: ara.com://services/<svcId>/<svcInId>

[jorVersion>](#page-62-4) for the Service Interface.

[norVersion>](#page-62-5) for the Service Interface.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00005,](#page-9-0) [FO\\_RS\\_Dds\\_00007,](#page-9-1) [FO\\_-](#page-9-2)

dEvery Trigger of a ServiceInterface to a DDS [Topic](#page-11-6). This DDS [Topic](#page-11-6) shall

**–** If the Service Instance has been advertised with the

[<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION or SER-VICE\_INSTANCE\_RESOURCE\_INSTANCE\_ID, then the DDS [Topic](#page-11-6) name shall be set to ara.com://services/<svcId>/<svcMajVersion>.

**–** Additionally, if the provided or consumed Service Instance has been advertised with the [<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, then samples of this DDS [Topic](#page-11-6) shall be sent and received via DDS [DataWriter](#page-11-7)s and [DataReader](#page-11-8)s whose respective parent DDS [Publisher](#page-11-3) and [Sub](#page-11-4)[scriber](#page-11-4) objects include the following partition in the PARTITION QoS pol-

**–** Finally, if the provided or consumed Service Instance has been advertised with the [<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_TOPIC\_PREFIX, then the topic name shall be set to ara.com://services/<svcId>/<svcInId>/<trig-

**<svcId>** is the value of [<DDSServiceInterfaceID>](#page-62-2) for the Service

**<svcInId>** is the stringified value of [<DDSServiceInstanceID>](#page-62-3) for the

**<svcMajVersion>** is the stringified value of [<DDSInterfaceMa-](#page-62-4)

**<svcMinVersion>** is the stringified value of [<DDSInterfaceMi-](#page-62-5)

**<triggerTopicName>** is the value of [<DDSTriggerTopicName>](#page-62-8) for the

22 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

• The DDS [Topic](#page-11-6) name shall be derived according to the following rules:

Protocol

• The DDS [Topic](#page-11-6) Data Type shall be defined as specified in [\[FO\\_PRS\\_DDS\\_-](#page-22-0)

dThe data type of the DDS [Topic](#page-11-6) representing a Trigger shall be constructed ac-

**instance\_id** is a @key member of the type, which identifies all samples with the

dWhen instructed to send a Trigger sample, a new sample shall be constructed of

This sample shall be then passed as a parameter to the write() function of the DDS

dWhen instructed to subscribe to a Trigger, a DDS [DataReader](#page-11-8) (see [\[FO\\_PRS\\_DDS\\_00204\]](#page-22-3)) shall be created using a DDS [Subscriber](#page-11-4) according to [FO\_PRS\_DDSSD\_00101], [FO\_PRS\_DDSSD\_00105], [FO\_PRS\_DDSSD\_00201]

<span id="page-22-3"></span>**[FO\_PRS\_DDS\_00204] Creating a DDS [DataReader](#page-11-8) for Trigger subscription**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00005,](#page-9-0) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_-](#page-10-0)

dA DDS [DataReader](#page-11-8) for the DDS [Topic](#page-11-6) associated with the Trigger of a ServiceInterface (see [\[FO\\_PRS\\_DDS\\_00200\]](#page-21-1)) shall be created. If the provided or consumed Service Instance has been advertised with the identifier\_type at-

23 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

same instance\_id as samples of the same DDS [Topic](#page-11-6) Instance.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00015](#page-9-3)

the equivalent DDS [Topic](#page-11-6) data type according to [\[FO\\_PRS\\_DDS\\_00201\]](#page-22-0).

[DataWriter](#page-11-7) associated with the Trigger, which shall publish it over DDS.c

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00016](#page-10-0)

[00201\]](#page-22-0), and shall be registered under the equivalent data type name.

<span id="page-22-0"></span>**[FO\_PRS\_DDS\_00201] DDS [Topic](#page-11-6) data type definition**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00007](#page-9-1)

*Status:* DRAFT

<sup>1</sup> struct TriggerType {

*Status:* DRAFT

*Status:* DRAFT

and [FO\_PRS\_DDSSD\_00205].c

*Status:* DRAFT

cording to the following IDL definition:

<sup>2</sup> @key uint16 instanceIdentifier;

<span id="page-22-1"></span>**[FO\_PRS\_DDS\_00202] Sending a Trigger sample**

<span id="page-22-2"></span>**[FO\_PRS\_DDS\_00203] Subscribing to a Trigger**

[RS\\_Dds\\_00016](#page-10-0)

c

<sup>3</sup> };

Where:

c

Protocol

tribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, to ensure the proxy communicates only with the Service Instance it is bound to, the DDS [Subscriber](#page-11-4) created in [FO\_PRS\_DDSSD\_00105] or [FO\_PRS\_DDSSD\_00205] shall be used to

• DataReaderQos: Defines the DDS [QoS Profile](#page-11-9) to be used for the DDS [DataReader](#page-11-8), obtained from [<DDSServiceInstanceTriggerQosProfile>](#page-62-9)

• Listener: A DDS [DataReader](#page-11-8) Listener instance as per

<span id="page-23-0"></span>**[FO\_PRS\_DDS\_00205] Defining a DDS [DataReader](#page-11-8) Listener for a subscribed**

dA DDS [DataReader](#page-11-8) Listener object shall be created, capable of handling notifications when a new sample is received and/or when the matched status of the Trigger subscription changes. This object shall handle samples of the DDS [Topic](#page-11-6) data type

The DDS [DataReader](#page-11-8) Listener shall provide the following callbacks according to

• An on\_data\_available() callback that dispatches received Trigger samples to upper layer handler when valid samples become avilable in the DDS

• An on\_subscription\_matched() callback that forwards the subscription

dWhen instructed to unsubscribe from a service Trigger, the DDS [DataReader](#page-11-8) as-

24 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00016](#page-10-0)

create the DDS [DataReader](#page-11-8).

[\[FO\\_PRS\\_DDS\\_00205\]](#page-23-0).

*Status:* DRAFT

specified in [\[FO\\_PRS\\_DDS\\_00201\]](#page-22-0).

the specified instructions:

[DataReader](#page-11-8) cache.

*Status:* DRAFT

state to upper layers handlers.

sociated with the Trigger shall be deleted.c

<span id="page-23-1"></span>**[FO\_PRS\_DDS\_00206] Unsubscribing from an Trigger**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-9-2)

[.](#page-62-9)

c

c

**Trigger**

The DDS [DataReader](#page-11-8) shall be configured as follows:

• StatusMask: Shall be set to STATUS\_MASK\_NONE

Protocol

<span id="page-24-0"></span>**[FO\_PRS\_DDS\_00207] Obtaining subscription state from a Trigger**

dWhen instructed to provide the subscription state, the existence of a DDS [DataReader](#page-11-8) associated with the Trigger subscription (see [\[FO\\_PRS\\_DDS\\_00204\]](#page-22-3))

**–** Otherwise, the subscription state shall be determined as pending.

<span id="page-24-1"></span>**[FO\_PRS\_DDS\_00208] Retrieving new notification from a Trigger**

<span id="page-24-2"></span>**[FO\_PRS\_DDS\_00209] Registering a Trigger reception handler**

[\[FO\\_PRS\\_DDS\\_00204\]](#page-22-3)) using the get\_listener() function.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-9-2)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-9-2)

listener equal to the new Listener object.

• Otherwise, if the DDS [DataReader](#page-11-8) does not exist, the subscription state shall

dWhen instructed to retrieve new Trigger notifications, a take() operation shall be performed on the DDS [DataReader](#page-11-8) associated to the Trigger, recording the total

dWhen instructed to register a Trigger reception handler, the following operations

• Get a reference to the DDS [DataReader](#page-11-8)'s Listener (see

• Set the Listener's on\_data\_available callback to the new Trigger recep-

• Update the DDS [DataReader](#page-11-8)'s Listener by calling set\_listener() with

DATA\_AVAILABLE\_STATUS, set it to DATA\_AVAILABLE\_STATUS.

25 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

**–** If the original value of StatusMask was STATUS\_MASK\_NONE or

• If the DDS [DataReader](#page-11-8) does exist, the DDS [DataReader](#page-11-8)'s get\_subscription\_matched\_status() function shall be called, then:

**–** If the total\_count attribute of the resulting SubscriptionMatched-Status is greater than zero, the subscription state shall be determined as

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-9-2)

*Status:* DRAFT

subscribed.

*Status:* DRAFT

*Status:* DRAFT

shall be performed:

tion handler.

• Set StatusMask as follows:

be determined as not subscribed.

cound and discarding the samples themselves.c

shall be checked:

c

Protocol

**–** If the original value of StatusMask was SUBSCRIP-TION\_MATCHED\_STATUS, set it to DATA\_AVAILABLE\_STATUS|SUB-

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS| SUBSCRIPTION\_MATCHED\_STATUS, set it to DATA\_AVAILABLE\_STATUS|

dWhen instructed to unregister an Trigger, the following operations shall be per-

• Get a reference to the DDS [DataReader](#page-11-8)'s Listener (see

• Update the DDS [DataReader](#page-11-8)'s listener by calling set\_listener() with lis-

DATA\_AVAILABLE\_STATUS, set it to STATUS\_MASK\_NONE.

**–** If the original value of StatusMask was STATUS\_MASK\_NONE or

**–** If the original value of StatusMask was SUBSCRIP-TION\_MATCHED\_STATUS, set it to SUBSCRIPTION\_MATCHED\_STATUS.

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS| SUBSCRIPTION\_MATCHED\_STATUS, set it to SUBSCRIP-

<span id="page-25-1"></span>**[FO\_PRS\_DDS\_00211] Registering a Trigger subscription state change handler**

dWhen instructed to register a Trigger subscription state change handler, the follow-

• Get a reference to the DDS [DataReader](#page-11-8)'s Listener (see

• Set the Listener's set\_subscription\_state\_change\_handler callback

26 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00016](#page-10-0)

[\[FO\\_PRS\\_DDS\\_00204\]](#page-22-3)) using the get\_listener() function.

SCRIPTION\_MATCHED\_STATUS.

*Status:* DRAFT

c

formed:

c

SUBSCRIPTION\_MATCHED\_STATUS.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-9-2)

tener equal to the new Listener object.

TION\_MATCHED\_STATUS.

to the new Trigger reception handler.

• Set StatusMask as follows:

*Status:* DRAFT

ing operations shall be performed:

<span id="page-25-0"></span>**[FO\_PRS\_DDS\_00210] Unregistering a Trigger reception handler**

[\[FO\\_PRS\\_DDS\\_00204\]](#page-22-3)) using the get\_listener() function.

• Set the Listener's on\_data\_available callback to NULL.

Protocol

• Update the DDS [DataReader](#page-11-8)'s listener by calling set\_listener() with lis-

**–** If the original value of StatusMask was STATUS\_MASK\_NONE or SUBSCRIPTION\_MATCHED\_STATUS, set it to SUBSCRIP-

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS, set it to DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS.

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS| SUBSCRIPTION\_MATCHED\_STATUS, set it to DATA\_AVAILABLE\_STATUS|

<span id="page-26-0"></span>**[FO\_PRS\_DDS\_00212] Unregistering a Trigger subscription state change han-**

dWhen instructed to unregister a Trigger subscription state change handler, the fol-

• Get a reference to the DDS [DataReader](#page-11-8)'s Listener (see

• Set the Listener's set\_subscription\_state\_change\_handler callback

• Update the DDS [DataReader](#page-11-8)'s listener by calling set\_listener() with lis-

SCRIPTION\_MATCHED\_STATUS, set it to STATUS\_MASK\_NONE.

27 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

**–** If the original value of StatusMask was STATUS\_MASK\_NONE or SUB-

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS, set it

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS|SUB-SCRIPTION\_MATCHED\_STATUS, set it to DATA\_AVAILABLE\_STATUS.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00016](#page-10-0)

[\[FO\\_PRS\\_DDS\\_00204\]](#page-22-3)) using the get\_listener() function.

tener equal to the new Listener object.

SUBSCRIPTION\_MATCHED\_STATUS.

tener equal to the new Listener object.

to DATA\_AVAILABLE\_STATUS.

TION\_MATCHED\_STATUS.

• Set StatusMask as follows:

*Status:* DRAFT

to NULL.

lowing operations shall be performed:

• Set StatusMask as follows:

c

**dler**

c

Protocol

The RPC over DDS Specification (DDS-RPC) [\[4\]](#page-7-6) introduces the concept of DDS Services. These Services provide the mechanisms required to define and implement methods that can be invoked remotely by DDS "client" applications using the building blocks of the DDS data-centric publish-subscribe middleware [\[3\]](#page-7-5). In this section, we specify how to handle service-oriented method calls over DDS by defining the appropriate mapping between ara::com service Methods and DDS service methods.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00005,](#page-9-0) [FO\\_RS\\_Dds\\_00008](#page-9-2)

dEvery Service Interface containing one or more Methods shall have an associated set of DDS [Topic](#page-11-6)s enabling Service Instances to offer those Methods, and

DDS [Topic](#page-11-6)s shall be constructed according to the Basic Service Mapping Profile of the RPC over DDS specification [\[4\]](#page-7-6), which assigns two DDS [Topic](#page-11-6)s to every DDS Service: a Request DDS [Topic](#page-11-6) and a Reply [Topic](#page-11-6). Thus, every Service Interface containing one or more Methods shall prompt the creation of two equivalent DDS

• The Request DDS [Topic](#page-11-6) Name shall be derived from the Manifest according to

**–** If the Service Instance has been advertised with the

[<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION or SER-VICE\_INSTANCE\_RESOURCE\_INSTANCE\_ID, then the DDS [Topic](#page-11-6) name shall be set to ara.com://services/<svcId>/<svcMajVersion>.

**–** Additionally, if the provided or consumed Service Instance has been advertised with the [<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, then samples of this DDS [Topic](#page-11-6) shall be sent and received via DDS [DataWriter](#page-11-7)s and [DataReader](#page-11-8)s whose respective parent DDS [Publisher](#page-11-3) and [Sub](#page-11-4)[scriber](#page-11-4) objects include the following partition in the PARTITION QoS pol-

**–** Finally, if the provided or consumed Service Instance has been advertised with the [<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_TOPIC\_PREFIX, then the topic name shall be set to ara.com://services/<svcId>/<svcInId>/<method-

28 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

<span id="page-27-1"></span>**[FO\_PRS\_DDS\_00300] Mapping Methods to DDS [Topic](#page-11-6)s**

The equivalent DDS Request [Topic](#page-11-6) shall be configured as follows:

<svcMinVersion>/<methodRequestTopicName>

icy: ara.com://services/<svcId>/<svcInId>

<span id="page-27-0"></span>**6.9 Handling Method Calls**

*Status:* DRAFT

the following rules:

[Topic](#page-11-6)s.

to enable client applications to invoke them.

RequestTopicName>

**–** Where:

Protocol

**<svcId>** is the value of [<DDSServiceInterfaceID>](#page-62-2) for the Service

**<svcInId>** is the stringified value of [<DDSServiceInstanceID>](#page-62-3) for the

**<svcMajVersion>** is the stringified value of [<DDSInterfaceMa-](#page-62-4)

**<svcMinVersion>** is the stringified value of [<DDSInterfaceMi-](#page-62-5)

**<methodRequestTopicName>** is the value of [<DDSMethodRequest-](#page-62-10)

[jorVersion>](#page-62-4) for the Service Interface.

[norVersion>](#page-62-5) for the Service Interface.

The equivalent DDS Reply [Topic](#page-11-6) shall be configured as follows:

<svcMinVersion>/<methodReplyTopicName>

policy: ara.com://services/<svcId>/<svcInId>

[TopicName>](#page-62-10) for the Service Interface Event.

• The Request DDS [Topic](#page-11-6) Data Type shall be defined as specified in [\[FO\\_PRS\\_DDS\\_00301\]](#page-29-0), and shall be registered under the equivalent data type's

• The Reply DDS [Topic](#page-11-6) Name shall be derived from the Manifest according to the

**–** If the Service Instance has been advertised with the

[<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION or SER-VICE\_INSTANCE\_RESOURCE\_INSTANCE\_ID, then the DDS [Topic](#page-11-6) name shall be set to ara.com://services/<svcId>/<svcMajVersion>.

**–** Additionally, if the provided or consumed Service Instance has been advertised with the [<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, then samples of this DDS [Topic](#page-11-6) shall be sent and received via DDS [DataWriter](#page-11-7)s and DDS [DataReader](#page-11-8)s whose respective parent DDS [Publisher](#page-11-3) and [Subscriber](#page-11-4) objects include the following partition in the PARTITION QoS

**–** Finally, if the provided or consumed Service Instance has been advertised with the [<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_TOPIC\_PREFIX, then the topic name shall be set to ara.com://services/<svcId>/<svcInId>/<method-

**<svcId>** is the value of [<DDSServiceInterfaceID>](#page-62-2) for the Service

**<svcInId>** is the stringified value of [<DDSServiceInstanceID>](#page-62-3) for the

29 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

Interface.

name.

following rules:

ReplyTopicName>

Interface.

Service Instance.

**–** Where:

Service Instance.

Protocol

**<svcMajVersion>** is the stringified value of [<DDSInterfaceMa-](#page-62-4)

**<svcMinVersion>** is the stringified value of [<DDSInterfaceMi-](#page-62-5)

**<methodReplyTopicName>** is the value of [<DDSMethodReplyTopic-](#page-62-11)

• The Reply DDS [Topic](#page-11-6) Data Type shall be defined as specified in [\[FO\\_PRS\\_DDS\\_00302\]](#page-31-0), and shall be registered under the equivalent data type's

<span id="page-29-0"></span>**[FO\_PRS\_DDS\_00301] Mapping Methods to DDS [Topic](#page-11-6) request data type defi-**

dAs specified in section 7.5.1.1.6 of [\[4\]](#page-7-6), the Request DDS [Topic](#page-11-6) data type is a structure composed of a Request Header with meta-data, and a Call Structure with data.

**dds::rpc::RequestHeader** is the standard Request Header defined in section

**<svcId>Method\_Call** is the union that holds the value of the input parameters of

dds::rpc::RequestHeader shall be constructed as specified in section 7.5.1.1.1 of [\[4\]](#page-7-6). On top of that, instanceName (a member of the RequestHeader structure that specifies the DDS Service Instance name) shall be set to a string representation of the [<DDSServiceInstanceID>](#page-62-3) value of the Service Instance that provides

<svcId>Method\_Call shall be constructed as specified in section 7.5.1.1.6 of [\[4\]](#page-7-6):

• The union shall have a default case of type dds::rpc::UnknownOperation (defined in section 7.5.1.1.1 of [\[4\]](#page-7-6)) for unsupported and unknown operations.

30 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

• The name of the union shall be <svcId>Method\_Call.

• The union discriminator shall be a 32-bit signed integer.

the corresponding Methods, according to the rules specified in section 7.5.1.1.6

[jorVersion>](#page-62-4) for the Service Interface.

[norVersion>](#page-62-5) for the Service Interface.

[Name>](#page-62-11) for the Service Interface Event.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00007](#page-9-1)

<sup>3</sup> <ServiceInterafaceID>Method\_Call data;

**<svcId>** is the value of [<DDSServiceInterfaceID>](#page-62-2).

The IDL definition of the Request DDS [Topic](#page-11-6) data type is the following:

name.

*Status:* DRAFT

7.5.1.1.1 of [\[4\]](#page-7-6).

of [\[4\]](#page-7-6).

the Methods.

<sup>1</sup> struct <svcId>Method\_Request { <sup>2</sup> dds::rpc::RequestHeader header;

c

**nition**

<sup>4</sup> };

Where:

Protocol

• The union shall have a case label for each Method defined in the Service

resentation of the union cases (see below).

The IDL definition of <svcId>Method\_Call is the following:

<sup>5</sup> <svcId>Method\_<method0Name>\_In <method0Name>;

<sup>7</sup> <svcId>Method\_<method1Name>\_In <method1Name>;

<sup>10</sup> <svcId>Method\_<methodNName>\_In <methodNName>;

ceInterfaceMethodName>.

<sup>1</sup> union <svcId>Method\_Call switch(int32) {

<sup>3</sup> dds::rpc::UnknownOperation unknownOp; <sup>4</sup> case <svcId>Method\_<method0Name>\_Hash:

<sup>6</sup> case <svcId>Method\_<method1Name>\_Hash:

<sup>9</sup> case <svcId>Method\_<methodNName>\_Hash:

<sup>1</sup> struct <svcId>Method\_<methodName>\_In {

<sup>2</sup> <ArgumentDataPrototype[0]>; <sup>3</sup> <ArgumentDataPrototype[1]>;

<sup>5</sup> <ArgumentDataPrototype[n]>;

ized as specified in section 7.4.3.5 of [\[2\]](#page-7-4).c

**–** The integer value of the case label shall be a 32-bit hash of the string representation of [<DDSServiceInterfaceMethodName>](#page-62-12). The DDS Communication Protocol implementation shall compute the hash as specified in section 7.5.1.1.2 of [\[4\]](#page-7-6). Representations of the Service Interface in OMG IDL [\[5\]](#page-7-7) shall define 32-bit signed integer constants (i.e., const int32 <svcId>Method\_<methodName>\_Hash; where <methodName> is [<DDSServiceInterfaceMethodName>](#page-62-12)), in order to simplify the rep-

**–** The member name for the case label shall be the value of <DDSServi-

**–** The type for each case label shall be <svcId>Method\_<methodName> \_In, which shall be constructed as specified in section 7.5.1.1.4 of [\[4\]](#page-7-6) (see

As defined in section 7.5.1.1.4 of [\[4\]](#page-7-6), the <svcId>Method\_<methodName>\_In structure shall contain as members all the input and input/output parameters of the Method. The IDL representation of <svcId>Method\_<methodName>\_In is the following:

In accordance with [\[4\]](#page-7-6), for Methods with no input parameters, a <svcId>Method\_ <methodName>\_In structure with a single member named dummy of type dds::

The resulting Request DDS [Topic](#page-11-6) data type shall be encoded according to the DDS serialization rules. Unions, such as the <svcId>Method\_Call union, shall be serial-

31 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

rpc::UnusedMember (see section 7.5.1.1.1 of [\[4\]](#page-7-6)) shall be generated.

Interface, where:

below).

<sup>2</sup> default:

<sup>8</sup> // ...

<sup>4</sup> // ...

<sup>11</sup> };

<sup>6</sup> };

Protocol

<span id="page-31-0"></span>**[FO\_PRS\_DDS\_00302] Mapping Methods to DDS [Topic](#page-11-6) reply data type definition**

dAs specified in section 7.5.1.1.7 of [\[4\]](#page-7-6), the Reply DDS [Topic](#page-11-6) data type is a structure composed of a Reply Header with meta-data and a Return Structure with data. The

**dds::rpc::ReplyHeader** is the standard Reply Header defined in section 7.5.1.1.1

**<svcId>Method\_Return** is the union that holds the return values (i.e., return values,

dds::rpc::ReplyHeader shall be constructed as specified in section 7.5.1.1.1 of

<svcId>Method\_Return shall be constructed as specified in section 7.5.1.1.7 of [\[4\]](#page-7-6):

• The union shall have a default case of type dds::rpc::UnknownOperation (defined in section 7.5.1.1.1 of [\[4\]](#page-7-6)) for unsupported and unknown operations.

• The union shall have a case label for each Method defined in the Service

**–** The integer value of the case label shall be a 32-bit hash of the string representation of [<DDSServiceInterfaceMethodName>](#page-62-12). The DDS Communication Protocol implementation shall compute the hash as specified in section 7.5.1.1.2 of [\[4\]](#page-7-6). Representations of the Service Interface in OMG IDL [\[5\]](#page-7-7) shall define 32-bit signed integer constants (i.e., const int32 <svcId>Method\_<methodName>\_Hash; where <methodName> is [<DDSServiceInterfaceMethodName>](#page-62-12)), in order to simplify the rep-

**–** The member name for the case label shall be the value of <DDSServi-

**–** The type for each case label shall be <svcId>Method\_<methodName> \_Result, which shall be constructed as specified in section 7.5.1.1.4 of [\[4\]](#page-7-6)

32 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

output parameter values, and/or errors) of the corresponding response, according

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00007](#page-9-1)

**<svcId>** is the value of [<DDSServiceInterfaceID>](#page-62-2).

to the rules specified in section 7.5.1.1.7 of [\[4\]](#page-7-6).

• The name of the union shall be <svcId>Method\_Return.

• The union discriminator shall be a 32-bit signed integer.

resentation of the union cases (see below).

ceInterfaceMethodName>.

IDL definition of the Reply DDS [Topic](#page-11-6) data type is the following:

*Status:* DRAFT

<sup>4</sup> };

of [\[4\]](#page-7-6).

Interface, where:

(see below).

Where:

[\[4\]](#page-7-6).

<sup>1</sup> struct <svcId>Method\_Reply { <sup>2</sup> dds::rpc::ReplyHeader header; <sup>3</sup> <svcId>Method\_Return data;

Protocol

The IDL definition of <svcId>Method\_Return is the following:

<sup>5</sup> <svcId>Method\_<method0Name>\_Result <method0Name>;

<sup>7</sup> <svcId>Method\_<method1Name>\_Result <method1Name>;

<sup>10</sup> <svcId>Method\_<methodNName>\_Result <methodNName>

• The union discriminator shall be a 32-bit signed integer.

<svcId>Method\_<methodName>\_Out (see below).

core::ErrorCode (see [\[FO\\_PRS\\_DDS\\_00303\]](#page-33-0) below).

The IDL representation of <svcId>Method\_<methodName>\_Result is the follow-

Lastly, as defined in section 7.5.1.1.5 of [\[4\]](#page-7-6), the <svcId>Method\_<methodName>

• The structure shall contain as members all the input/output and output parame-

• The members of the structure representing input/output and output arguments

33 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

shall appear in the structure in the same order as they were declared.

the possible application-layer errors the Method may return:

<sup>1</sup> union <svcId>Method\_<methodName>\_Result switch(int32) {

<sup>3</sup> <svcId>Method\_<methodName>\_Out result;

As defined in section 7.5.1.1.5 of [\[4\]](#page-7-6), the <svcId>Method\_<methodName>\_Result

• The union shall have a case with label dds::RETCODE\_OK to represent a suc-

• The union shall also have a case with label dds::RETCODE\_ERROR to represent

**–** The value of RETCODE\_OK shall be 0x00, as specified in section 2.3.3 of [\[3\]](#page-7-5).

**–** The successful case shall have a single member named result of type

**–** The value of RETCODE\_ERROR shall be 0x01, as specified in section 2.3.3

**–** The error case shall have a single member named error of type ara::

<sup>1</sup> union <svcId>Method\_Return switch(int32) {

<sup>3</sup> dds::rpc::UnknownOperation unknownOp; <sup>4</sup> case <svcId>Method\_<method0Name>\_Hash:

<sup>6</sup> case <svcId>Method\_<method1Name>\_Hash:

<sup>9</sup> case <svcId>Method\_<methodNName>\_Hash:

union shall be constructed as follows:

cessful return:

of [\[3\]](#page-7-5).

<sup>2</sup> case dds::RETCODE\_OK:

ters of the Method.

<sup>4</sup> case dds::RETCODE\_ERROR:

<sup>5</sup> ara::core::ErrorCode error;

\_Out structure be constructed as follows:

ing:

<sup>6</sup> };

<sup>2</sup> default:

<sup>8</sup> // ...

<sup>11</sup> };

Protocol

• If the Method has no input/output and no output arguments, the structure shall contain a single member named dummy of type dds::rpc::UnusedMember (in

The IDL representation of <svcId>Method\_<methodName>\_Out is the following:

The resulting Reply DDS [Topic](#page-11-6) data type shall be encoded according to the DDS serialization rules. Unions, such as the <svcId>Method\_<methodName>\_Result

dApplication-layer errors shall be represented according to the following IDL [\[5\]](#page-7-7):

**error\_domain\_value** is a 64-bit unsigned integer representing the application domain of the error (see [<DDSServiceInterfaceMethodErrorDomain>](#page-62-13)).

**error\_code** is a 32-bit signed integer representing the actual error code (see

ara::core::ErrorCode shall be serialized according to the DDS serialization

34 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

accordance with section 7.5.1.1.1 of [\[4\]](#page-7-6)).

<sup>1</sup> struct <svcId>Method\_<methodName>\_Out {

union, shall be serialized as specified in section 7.4.3.5 of [\[2\]](#page-7-4).c

<span id="page-33-0"></span>**[FO\_PRS\_DDS\_00303] Mapping of ara::core::ErrorCode**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00007](#page-9-1)

[<DDSServiceInterfaceMethodErrorCode>](#page-62-14)).

The DDS serialization rules are defined in section [6.11.](#page-55-0)

<sup>2</sup> <ArgumentDataPrototype[0]>; <sup>3</sup> <ArgumentDataPrototype[1]>;

<sup>5</sup> <ArgumentDataPrototype[n]>;

*Status:* DRAFT

<sup>5</sup> struct ErrorCode {

<sup>10</sup> }; // module core <sup>11</sup> }; // module ara <sup>12</sup> }; // module dds

<sup>7</sup> int32 error\_code;

<sup>6</sup> uint64 error\_domain\_value;

<sup>1</sup> module dds { <sup>2</sup> module ara { <sup>3</sup> module core {

4

<sup>8</sup> }; 9

Where:

rules.c

<sup>4</sup> // ...

<sup>6</sup> };

Protocol

<span id="page-34-0"></span>**[FO\_PRS\_DDS\_00304] Creating a DDS [DataWriter](#page-11-7) to handle Method requests**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00005,](#page-9-0) [FO\\_-](#page-9-3)

dA DDS [DataWriter](#page-11-7) shall be created for the Request DDS [Topic](#page-11-6) associated with the Methods of the Service Interface (see [\[FO\\_PRS\\_DDS\\_00301\]](#page-29-0)) upon client

If the provided or consumed Service Instance has been advertised with the identifier\_type attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, to ensure the client communicates only with the Service Instance it is bound to, the DDS [Publisher](#page-11-3) created in [FO\_PRS\_DDSSD\_00105] (whose partition name is "ara.com://services/<svcId>\_<reqSvcInId>") shall be used to create the

• DataWriterQos shall be set to [<DDSServiceInstanceQosProfile>](#page-62-15).

<span id="page-34-1"></span>**[FO\_PRS\_DDS\_00305] Creating a DDS [DataReader](#page-11-8) to handle Method responses**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00005,](#page-9-0) [FO\\_-](#page-10-0)

dA DDS [DataReader](#page-11-8) shall be created for the Reply DDS [Topic](#page-11-6) associated with the Methods of the Service Interface (see [\[FO\\_PRS\\_DDS\\_00302\]](#page-31-0)) upon client in-

If the provided or consumed Service Instance has been advertised with the identifier\_type attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, to ensure the client communicates only with the Service Instance it is bound to, the DDS [Subscriber](#page-11-4) created in [FO\_PRS\_DDSSD\_00105] (whose partition name is "ara.com://services/<svcId>\_<reqSvcInId>") shall be used to create the

• DataReaderQos shall be set to [<DDSServiceInstanceQosProfile>](#page-62-15).

35 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

[RS\\_Dds\\_00015](#page-9-3)

The DDS [DataWriter](#page-11-7) shall be configured as follows:

[RS\\_Dds\\_00016](#page-10-0)

The DDS [DataReader](#page-11-8) shall be configured as follows:

**on the client side**

instantiation.

DDS [DataWriter](#page-11-7).

**on the client side**

DDS [DataReader](#page-11-8).

stantiation.

c

*Status:* DRAFT

c

*Status:* DRAFT

Protocol

<span id="page-35-0"></span>**[FO\_PRS\_DDS\_00306] Creating a DDS [DataReader](#page-11-8) to handle Method requests**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00005,](#page-9-0) [FO\\_-](#page-10-0)

dA DDS [DataReader](#page-11-8) shall be created for the Request DDS [Topic](#page-11-6) associated with the Methods of the Service Interface (see [\[FO\\_PRS\\_DDS\\_00301\]](#page-29-0)) upon server

If the provided or consumed Service Instance has been advertised with the identifier\_type attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, to ensure the clients communicate only with the Service Instance it is bound to, the DDS [Subscriber](#page-11-4) created in [FO\_PRS\_DDSSD\_00101] (whose partition name is "ara.com://services/<svcId>\_<reqSvcInId>") shall be used to create the

• DataReaderQos shall be set to [<DDSServiceInstanceQosProfile>](#page-62-15).

StatusMask shall be set to STATUS\_MASK\_NONE.

• Listener and StatusMask shall be set according to the desired Method call

**–** For an asynchronous call processing mode, Listener shall be set to an instance of the DDS [DataReader](#page-11-8) Listener class specified in [\[FO\\_PRS\\_DDS\\_00311\]](#page-37-1), and StatusMask shall be set to

**–** For a synchronous call processing mode, Listener shall remain unset, and

<span id="page-35-1"></span>**[FO\_PRS\_DDS\_00307] Creating a DDS [DataWriter](#page-11-7) to handle Method responses**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00005,](#page-9-0) [FO\\_-](#page-9-3)

dA DDS [DataWriter](#page-11-7) shall be created for the Reply DDS [Topic](#page-11-6) associated with the Methods of the Service Interface (see [\[FO\\_PRS\\_DDS\\_00302\]](#page-31-0)) upon server in-

If the provided or consumed Service Instance has been advertised with the identifier\_type attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, to ensure the clients communicate only with the Service Instance it is bound to, the DDS [Publisher](#page-11-3) created in [FO\_PRS\_DDSSD\_00101] (whose partition name is "ara.com://services/<svcId>\_<reqSvcInId>") shall be used to create the

36 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

[RS\\_Dds\\_00016](#page-10-0)

The DDS [DataReader](#page-11-8) shall be configured as follows:

DATA\_AVAILABLE\_STATUS.

[RS\\_Dds\\_00015](#page-9-3)

The DDS [DataWriter](#page-11-7) shall be configured as follows:

**on the server side**

DDS [DataReader](#page-11-8).

**on the server side**

DDS [DataWriter](#page-11-7).

stantiation.

*Status:* DRAFT

c

processing mode:

instantiation.

*Status:* DRAFT

Protocol

• DataReaderQos shall be set to [<DDSServiceInstanceQosProfile>](#page-62-15).

<span id="page-36-0"></span>**[FO\_PRS\_DDS\_00308] Calling a service Method from the client side**

[\[FO\\_PRS\\_DDS\\_00301\]](#page-29-0))—shall be constructed as follows:

The DDS serialization rules are defined in section [6.11.](#page-55-0)

\_Out result (see [\[FO\\_PRS\\_DDS\\_00302\]](#page-31-0)).

• To initialize the RequestHeader object,

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00015](#page-9-3)

**–** requestId shall be set according to the rules specified in [\[4\]](#page-7-6).

[viceInstanceID>](#page-62-3) for the remote Service Instance.

ingly the structure containing all the input and input/output arguments.

<span id="page-36-1"></span>**[FO\_PRS\_DDS\_00309] Notifying the client of a response to a Method call**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00015](#page-9-3)

result or the error values shall be extracted from the Reply DDS [Topic](#page-11-6) sample.

dTo notify the client application of a response as a result of a Method call, either the

If the discriminator of the <svcId>Method\_<methodName>\_Result union holding the response for the specific Method call in the received DDS Reply DDS [Topic](#page-11-6) sample is dds::RETCODE\_OK (i.e., 0 as defined in [\[3\]](#page-7-5)), the Method result values shall be set using the members representing the input/output and output arguments in the corresponding <DDSServiceInterfaceID>Method\_<methodName>

Else, for any other discriminator value, the Method error values shall be set to the

37 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

received ara::core::ErrorCode (see [\[FO\\_PRS\\_DDS\\_00302\]](#page-31-0)).

That sample shall then be passed as a parameter to the write() Method of the DDS [DataWriter](#page-11-7) created in [\[FO\\_PRS\\_DDS\\_00304\]](#page-34-0) to handle Method requests on the client side, which shall serialize the sample according to the DDS serialization rules,

**–** instanceName shall be set to the string-representation value of [<DDSSer-](#page-62-3)

• To initialize the <svcId>Method\_Call object, the appropriate union case (as specified in [\[FO\\_PRS\\_DDS\\_00301\]](#page-29-0), the hash of the Method's name is the union discriminator that selects the union case) shall be selected, and then set accord-

dWhen instructed to call a Method from the client side, a new sample of the Request Topic—an instance of the Request DDS [Topic](#page-11-6) data type defined in

c

*Status:* DRAFT

and publish it over DDS.c

*Status:* DRAFT

Protocol

In either case, the associated processing shall be performed upon the reception of a new Reply DDS [Topic](#page-11-6) sample by the corresponding DDS [DataReader](#page-11-8) (see

The DDS [DataReader](#page-11-8)'s take() operation shall be used to process the sample. Moreover, to correlate a request with a response, the header.relatedRequestId of the received sample shall be compared with the original requestId that was set

If a received relatedRequestId does not correspond to a requestId that has been

<span id="page-37-0"></span>**[FO\_PRS\_DDS\_00310] Processing a Method call on the server side (asyn-**

dIn case asynchronous request processing is expected, a DDS [DataReader](#page-11-8) Listener shall be created to process the requests asynchronously—as described in [\[FO\\_PRS\\_DDS\\_00311\]](#page-37-1)—with an instance of it attached to the DDS [DataReader](#page-11-8) processing the requests in accordance with [\[FO\\_PRS\\_DDS\\_00306\]](#page-35-0). The listener is responsible for identifying the internal callback processing the request, and dispatching

<span id="page-37-1"></span>**[FO\_PRS\_DDS\_00311] Creating a DDS [DataReader](#page-11-8) Listener to process asyn-**

dAccording to [\[FO\\_PRS\\_DDS\\_00306\]](#page-35-0), asynchronous request processing requires the instantiation of a DDS [DataReader](#page-11-8) Listener to process asynchronously requests on the server side. This object shall handle samples of the DDS [Topic](#page-11-6) data type

The DDS [DataReader](#page-11-8) Listener shall implement the following Methods according

• An on\_data\_available() Method responsible for reading the received requests from the DDS [DataReader](#page-11-8)'s cache—using the take() operation—and dispatching them to the appropriate Methods for processing. To identify the call-

<span id="page-37-2"></span><sup>1</sup>The RPC over DDS specification [\[4\]](#page-7-6) does not mandate a specific mechanism or context to invoke the take() operation on the DDS [DataReader](#page-11-8) that subscribes to Method replies. Implementers of

<span id="page-37-3"></span><sup>2</sup>For instance, a proxy could use a dictionary-like data structure to temporarily hold the request data to every request (keyed by their dds::SampleIdentity requestId), and install a DDS [DataReader](#page-11-8) Listener (on the DDS [DataReader](#page-11-8) created in [\[FO\\_PRS\\_DDS\\_00305\]](#page-34-1)) with an on\_data\_available() Method that could notify of reply reception to the Application layer, using the relatedRequestId of the received Reply DDS [Topic](#page-11-6) sample to address it. Alternatively, a compliant solution could also call take() in an asynchronous context using a dds::core::Waitset [\[3\]](#page-7-5)

38 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

this specification may therefore follow different approaches to address this issue.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00016](#page-10-0)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00016](#page-10-0)

[\[FO\\_PRS\\_DDS\\_00305\]](#page-34-1)).

**chronous)**

and sent in [\[FO\\_PRS\\_DDS\\_00308\]](#page-36-0). [1](#page-37-2) [2](#page-37-3)

*Status:* DRAFT

sent by the client, the response shall be discarded.c

request data to it (see [\[FO\\_PRS\\_DDS\\_00311\]](#page-37-1)).c

**chronous requests on the server side**

specified in [\[FO\\_PRS\\_DDS\\_00301\]](#page-29-0).

to block until the reception of the expected sample.

to the specified instructions:

*Status:* DRAFT

Protocol

back that shall process each request, on\_data\_available() shall use the union discriminator of the <svcId>Method\_Call and provide the destination

<span id="page-38-0"></span>**[FO\_PRS\_DDS\_00312] Processing a Method call on the server side (syn-**

dIn case synchronous request processing is expected, the protocol implementaiton is responsible for calling take() on the DDS [DataReader](#page-11-8) processing the Request DDS

Each synchronous operation shall take() only the first sample from the DDS [DataReader](#page-11-8)'s cache and dispatch the call to the appropriate callback according to the value of the of the discriminator of the <svcId>Method\_Call union and provide

<span id="page-38-1"></span>**[FO\_PRS\_DDS\_00313] Sending a Method call response from the server side**

dUpon the return (either as a result of a normal return or through one of the possible Application-layer errors) of the Service Instance Method a response shall be sent.

To send this response, a new sample of the Reply DDS [Topic](#page-11-6) —an instance of the Reply DDS [Topic](#page-11-6) data type defined in [\[FO\\_PRS\\_DDS\\_00302\]](#page-31-0))—shall be constructed

**–** relatedRequestId shall be set to the value of the header.requestId attribute of the request that triggered the Method call (see

**–** Select the appropriate union case (as specified in [\[FO\\_PRS\\_DDS\\_00302\]](#page-31-0), the hash of the Method's name is the union discriminator that selects the

**–** Set the <svcId>Method\_<methodName>\_Result union selecting its union discriminator based on whether the operation generated a nominal

39 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

∗ If operation generated a nominal result, union case for dds::RET-CODE\_OK shall be selected, setting the <svcId>Method\_<method-Name>\_Out structure with all the output and input/output arguments.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00015](#page-9-3)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00016](#page-10-0)

callback with the specific arguments in the union case.

[Topic](#page-11-6) associated with the service (see [\[FO\\_PRS\\_DDS\\_00306\]](#page-35-0)).

the destination Method with the specific arguments in the union case.c

c

**chronous)**

as follows:

*Status:* DRAFT

*Status:* DRAFT

• To initialize the ReplyHeader object,

[\[FO\\_PRS\\_DDS\\_00308\]](#page-36-0)).

result or raised an error:

union case).

• To initialize the <svcId>Method\_Return object:

Protocol

∗ Otherwise, if the operation raised an error, the union case 0x01 shall be selected and the corresponding ara::core::ErrorCode constructed

The sample shall then be passed as a parameter to the write() Method of the DDS [DataWriter](#page-11-7) created in [\[FO\\_PRS\\_DDS\\_00306\]](#page-35-0) to handle Method responses on the server side, which shall serialize the sample according to the DDS serialization rules,

40 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

(see [\[FO\\_PRS\\_DDS\\_00302\]](#page-31-0)).

The DDS serialization rules are defined in section [6.11.](#page-55-0)

and publish it over DDS.c

Protocol

<span id="page-40-0"></span>**6.10 Handling Fields**

*Status:* DRAFT

TopicName>

Interface.

Service Instance.

vice Interface Event.

**–** Where:

<span id="page-40-1"></span>**[FO\_PRS\_DDS\_00400] Mapping Field Notifiers to DDS Topics**

[Topic](#page-11-6). This DDS [Topic](#page-11-6) shall be configured as follows:

<svcMinVersion>/<fieldTopicName>

icy: ara.com://services/<svcId>/<svcInId>

[jorVersion>](#page-62-4) for the Service Interface.

[norVersion>](#page-62-5) for the Service Interface.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00005](#page-9-0)

dEvery Field Notifier of a ServiceInterface shall be mapped to a DDS

**–** If the Service Instance has been advertised with the

[<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION or SER-VICE\_INSTANCE\_RESOURCE\_INSTANCE\_ID, then the DDS [Topic](#page-11-6) name shall be set to ara.com://services/<svcId>/<svcMajVersion>.

**–** Additionally, if the provided or consumed Service Instance has been advertised with the [<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, then samples of this DDS [Topic](#page-11-6) shall be sent and received via DDS [DataWriter](#page-11-7)s and [DataReader](#page-11-8)s whose respective parent DDS [Publisher](#page-11-3) and [Sub](#page-11-4)[scriber](#page-11-4) objects include the following partition in the PARTITION QoS pol-

**–** Finally, if the provided or consumed Service Instance has been advertised with the [<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_TOPIC\_PREFIX, then the topic name shall be set to ara.com://services/<svcId>/<svcInId>/<field-

**<svcId>** is the value of [<DDSServiceInterfaceID>](#page-62-2) for the Service

**<svcInId>** is the stringified value of [<DDSServiceInstanceID>](#page-62-3) for the

**<svcMajVersion>** is the stringified value of [<DDSInterfaceMa-](#page-62-4)

**<svcMinVersion>** is the stringified value of [<DDSInterfaceMi-](#page-62-5)

**<fieldTopicName>** is the value of [<DDSEventTopicName>](#page-62-6) for the Ser-

• The Data Type of the DDS [Topic](#page-11-6) shall be defined as specified in [\[FO\\_PRS\\_-](#page-15-0) [DDS\\_00101\]](#page-15-0), and shall be registered under the equivalent data type name.

41 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

• The DDS [Topic](#page-11-6) name shall be derived according to the following rules:

Protocol

<span id="page-41-0"></span>**[FO\_PRS\_DDS\_00401] Field Notifier DDS [Topic](#page-11-6) data type definition**

dThe data type of a DDS [Topic](#page-11-6) representing a Field Notifier shall be constructed

**<FieldTypeName>** is the symbol defined for the Implementation Data Type.

same instance\_id as samples of the same DDS [Topic](#page-11-6) Instance.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00015](#page-9-3)

dWhen instructed to send an Field Notification sample, a new sample shall be constructed of the equivalent DDS [Topic](#page-11-6) data type according to [\[FO\\_PRS\\_DDS\\_00401\]](#page-41-0).

This sample shall be then passed as a parameter to the write() function of the DDS [DataWriter](#page-11-7) associated with the Field Notifier, which shall serialize the sample

42 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

• The Instance Id field (instance\_id) shall be set to <DDSServiceInstan-

**instance\_id** is a @key member of the type, which identifies all samples with the

**data** is the actual value of the Field Notification, which shall be constructed and

encoded according to the DDS serialization rules. The @external annotation is optionally allowed, for cases where references yield implementation benefits

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00007](#page-9-1)

<span id="page-41-1"></span>**[FO\_PRS\_DDS\_00402] Sending a Field Notifier sample**

• The Data field (data) shall be set to the data to be sent.

according to the serialization rules, and publish it over DDS.c

The DDS serialization rules are defined in section [6.11.](#page-55-0)

<sup>1</sup> struct <FieldTypeName>FieldNotifierType {

c

<sup>4</sup> };

over values.

ceID>.

*Status:* DRAFT

Where:

c

*Status:* DRAFT

according to the following IDL definition:

<sup>2</sup> @key uint16 instance\_id; <sup>3</sup> <FieldTypeName> data;

Protocol

<span id="page-42-0"></span>**[FO\_PRS\_DDS\_00403] Subscribing to a Field Notifier**

PRS\_DDSSD\_00201] and [FO\_PRS\_DDSSD\_00205].c

[RS\\_Dds\\_00005](#page-9-0)

The DDS [DataReader](#page-11-8) shall be configured as follows:

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00016](#page-10-0)

dWhen instructed to subscribe to a Field Notification with a given cache size, a DDS [DataReader](#page-11-8) (see [\[FO\\_PRS\\_DDS\\_00404\]](#page-42-1)) shall be created using a DDS [Sub](#page-11-4)[scriber](#page-11-4) according to [FO\_PRS\_DDSSD\_00101], [FO\_PRS\_DDSSD\_00105], [FO\_-

<span id="page-42-1"></span>**[FO\_PRS\_DDS\_00404] Creating a DDS [DataReader](#page-11-8) for Field Notifier sub-**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00016,](#page-10-0) [FO\\_-](#page-9-0)

dA DDS [DataReader](#page-11-8) for the DDS [Topic](#page-11-6) associated with the Field Notifier of a Service Interface (see [\[FO\\_PRS\\_DDS\\_00400\]](#page-40-1)) shall be created. If the provided or consumed Service Instance has been advertised with the identifier\_type attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, to ensure the proxy communicates only with the Service Instance it is bound to, the DDS DDS [Sub](#page-11-4)[scriber](#page-11-4) created in [FO\_PRS\_DDSSD\_00105] or [FO\_PRS\_DDSSD\_00205] shall be

• DataReaderQos: Defines the DDS [QoS Profile](#page-11-9) to be used for the DDS [DataReader](#page-11-8), obtained from [<DDSServiceInstanceFieldNoti](#page-62-16)[fierQosProfile>](#page-62-16). To configure the [DataReader](#page-11-8)'s cache size, the value of

• Listener: An instance of the DDS [DataReader](#page-11-8) Listener concept as per

<span id="page-42-2"></span>**[FO\_PRS\_DDS\_00405] Creating a DataReaderListener for Field subscription**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00005,](#page-9-0) [FO\\_-](#page-10-0)

dThe DDS implementation shall define a DDS [DataReader](#page-11-8) Listener to handle Field notifications when a new sample is received and/or the matched status of the subscription changes following the instructions specified in [\[FO\\_PRS\\_DDS\\_00105\]](#page-16-2).

43 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

the [DataReader](#page-11-8)'s HISTORY QoS shall be overridden as follows:

**–** history.kind = KEEP\_LAST\_HISTORY\_QOS

**–** history.depth = <cache size value>

• StatusMask: Shall be set to STATUS\_MASK\_NONE

[RS\\_Dds\\_00016](#page-10-0)

*Status:* DRAFT

*Status:* DRAFT

used to create the DDS [DataReader](#page-11-8).

[\[FO\\_PRS\\_DDS\\_00405\]](#page-42-2).

*Status:* DRAFT

**scription**

c

Protocol

The DDS [DataReader](#page-11-8) Listener shall specify that the samples to be handled are of

dWhen instructed to unsubscribe from a service Field Notifier, the DDS

<span id="page-43-1"></span>**[FO\_PRS\_DDS\_00407] Mapping of Field Get and Set operations to DDS [Topic](#page-11-6)s**

dEvery Service Interface containing one or more Fields defined to have a Get and/or Set operations(s) shall have an associated set of DDS [Topic](#page-11-6)s to offer those

In alignment with [\[FO\\_PRS\\_DDS\\_00300\]](#page-27-1), these DDS Services shall be constructed according to the Basic Service Mapping Profile of the RPC over DDS specification [\[4\]](#page-7-6). Thus, every Service Interface containing one or more Fields defined to have a Get and/or Set operations(s) shall prompt the creation of a pair of DDS [Topic](#page-11-6)s: a

• The Request DDS [Topic](#page-11-6) Name shall be derived from the Manifest according to

**–** If the Service Instance has been advertised with the

[<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION or SER-VICE\_INSTANCE\_RESOURCE\_INSTANCE\_ID, then the DDS [Topic](#page-11-6) name shall be set to ara.com://services/<svcId>/<svcMajVersion>.

**–** Additionally, if the provided or consumed Service Instance has been advertised with the [<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, then samples of this DDS [Topic](#page-11-6) shall be sent and received via DDS [DataWriter](#page-11-7)s and [DataReader](#page-11-8)s whose respective parent DDS [Publisher](#page-11-3) and [Sub](#page-11-4)[scriber](#page-11-4) objects include the following partition in the PARTITION QoS pol-

**–** Finally, if the provided or consumed Service Instance has been advertised with the [<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_TOPIC\_PREFIX, then the topic name shall be set to ara.com://services/<svcId>/<svcInId>/<field-

44 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00005](#page-9-0)

The equivalent DDS Request DDS [Topic](#page-11-6) shall be configured as follows:

<svcMinVersion>/<fieldRequestTopicName>

icy: ara.com://services/<svcId>/<svcInId>

the DDS [Topic](#page-11-6) data type specified in [\[FO\\_PRS\\_DDS\\_00401\]](#page-41-0).c

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-9-2)

[DataReader](#page-11-8) associated with the Field shall be deleted.c

Methods, and to enable client applications to invoke them.

*Status:* DRAFT

*Status:* DRAFT

Request DDS [Topic](#page-11-6) and a Reply Topic.

RequestTopicName>

the following rules:

<span id="page-43-0"></span>**[FO\_PRS\_DDS\_00406] Unsubscribing from a Field Notifier**

Protocol

**<svcId>** is the value of [<DDSServiceInterfaceID>](#page-62-2) for the Service

**<svcInId>** is the stringified value of [<DDSServiceInstanceID>](#page-62-3) for the

**<svcMajVersion>** is the stringified value of [<DDSInterfaceMa-](#page-62-4)

**<svcMinVersion>** is the stringified value of [<DDSInterfaceMi-](#page-62-5)

**<fieldRequestTopicName>** is the value of [<DDSFieldRequest-](#page-62-17)

[jorVersion>](#page-62-4) for the Service Interface.

[norVersion>](#page-62-5) for the Service Interface.

The equivalent DDS Reply [Topic](#page-11-6) shall be configured as follows:

<svcMinVersion>/<fieldReplyTopicName>

icy: ara.com://services/<svcId>/<svcInId>

[TopicName>](#page-62-17) for the Service Interface Event.

• The Request DDS [Topic](#page-11-6) Data Type shall be defined as specified in

• The Reply DDS [Topic](#page-11-6) Name shall be derived from the Manifest according to the

**–** If the Service Instance has been advertised with the

[<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION or SER-VICE\_INSTANCE\_RESOURCE\_INSTANCE\_ID, then the DDS [Topic](#page-11-6) name shall be set to ara.com://services/<svcId>/<svcMajVersion>.

**–** Additionally, if the provided or consumed Service Instance has been advertised with the [<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, then samples of this DDS [Topic](#page-11-6) shall be sent and received via DDS [DataWriter](#page-11-7)s and [DataReader](#page-11-8)s whose respective parent DDS [Publisher](#page-11-3) and [Sub](#page-11-4)[scriber](#page-11-4) objects include the following partition in the PARTITION QoS pol-

**–** Finally, if the provided or consumed Service Instance has been advertised with the [<DDSServiceInstanceResourceIdentifierType>](#page-62-1) attribute set to SERVICE\_INSTANCE\_TOPIC\_PREFIX, then the topic name shall be set to ara.com://services/<svcId>/<svcInId>/<field-

**<svcId>** is the value of [<DDSServiceInterfaceID>](#page-62-2) for the Service

45 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

**–** Where:

Interface.

[\[FO\\_PRS\\_DDS\\_00408\]](#page-45-0).

ReplyTopicName>

Interface.

**–** Where:

following rules:

Service Instance.

Protocol

**<svcInId>** is the stringified value of [<DDSServiceInstanceID>](#page-62-3) for the

**<svcMajVersion>** is the stringified value of [<DDSInterfaceMa-](#page-62-4)

**<svcMinVersion>** is the stringified value of [<DDSInterfaceMi-](#page-62-5)

**<fieldReplyTopicName>** is the value of [<DDSFieldReplyTopic-](#page-63-0)

• The Reply DDS [Topic](#page-11-6) Data Type shall be defined as specified in

<span id="page-45-0"></span>**[FO\_PRS\_DDS\_00408] Request DDS [Topic](#page-11-6) data type definition for Field Get**

dAs specified in section 7.5.1.1.6 of [\[4\]](#page-7-6), the Request DDS [Topic](#page-11-6) data type is a structure composed of a Request Header with meta-data and a Call Structure with data. The IDL definition of the Request DDS [Topic](#page-11-6) data type for the DDS Service handling

**dds::rpc::RequestHeader** is the standard Request Header defined in section

**<svcId>Field\_Call** is the union that holds the value of the input parameters of the

dds::rpc::RequestHeader shall be constructed as specified in section 7.5.1.1.1 of [\[4\]](#page-7-6). On top of that, instanceName (a member of the RequestHeader structure that specifies the DDS Service Instance name) shall be set to a string representation of the [<DDSServiceInstanceID>](#page-62-3) value of the Service Instance that provides

<svcId>Field\_Call shall be constructed as specified in section 7.5.1.1.6 of [\[4\]](#page-7-6).

46 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

corresponding Methods, according to the rules specified in section 7.5.1.1.6 of

[jorVersion>](#page-62-4) for the Service Interface.

[norVersion>](#page-62-5) for the Service Interface.

[Name>](#page-63-0) for the Service Interface Event.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00007](#page-9-1)

Field Get and Set operations is the following:

<sup>2</sup> dds::rpc::RequestHeader header;

the Fields (which have Get or Set operations).

• The name of the union shall be <svcId>Field\_Call.

**<svcId>** is the value of [<DDSServiceInterfaceID>](#page-62-2).

<sup>1</sup> struct <svcId>Field\_Request {

<sup>3</sup> <svcId>Field\_Call data;

7.5.1.1.1 of [\[4\]](#page-7-6).

Service Instance.

[\[FO\\_PRS\\_DDS\\_00409\]](#page-47-0).

*Status:* DRAFT

**and Set operations**

<sup>4</sup> };

[\[4\]](#page-7-6).

Where:

c

Protocol

• The union discriminator shall be a 32-bit signed integer.

representation of the union cases (see below).

of [\[4\]](#page-7-6) (see below).

<sup>1</sup> union <svcId>Field\_Call switch(int32) {

<sup>6</sup> case <svcId>Field\_Set<field0Name>\_Hash:

<sup>8</sup> case <svcId>Field\_Get<field1Name>\_Hash:

<sup>10</sup> case <svcId>Field\_Set<field1Name>\_Hash:

<sup>13</sup> case <svcId>Field\_Get<fieldNName>\_Hash:

<sup>15</sup> case <svcId>Field\_Set<fieldNName>\_Hash:

<sup>3</sup> dds::rpc::UnknownOperation unknownOp; <sup>4</sup> case <svcId>Field\_Get<field0Name>\_Hash:

operations and set<fieldName> for Set operations.

The IDL definition of the <svcId>Field\_Call union is the following:

<sup>5</sup> <svcId>Field\_Get<field0Name>\_In get<field0Name>;

<sup>7</sup> <svcId>Field\_Set<field0Name>\_In set<field0Name>;

<sup>9</sup> <svcId>Field\_Get<field1Name>\_In get<field1Name>;

<sup>11</sup> <svcId>Field\_Set<field1Name>\_In set<field1Name>;

<sup>14</sup> <svcId>Field\_Get<fieldNName>\_In get<fieldNName>;

<sup>16</sup> <svcId>Field\_Set<fieldNName>\_In set<fieldNName>;

According to 7.5.1.1.4 of [\[4\]](#page-7-6), <svcId>Field\_Set<FieldName>\_In structures shall contain one field representing the value of Field to be set. Conversely, <svcId> Field\_Get<fieldName>\_In shall contain a single member named dummy of type dds::rpc::UnusedMember (see section 7.5.1.1.1 of [\[4\]](#page-7-6)) to indicate that the method

47 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

where:

<sup>2</sup> default:

<sup>12</sup> // ...

<sup>17</sup> };

has no input parameters.

• The union shall have a default case of type dds::rpc::UnknownOperation (defined in section 7.5.1.1.1 of [\[4\]](#page-7-6)) for unsupported and unknown operations.

• The union shall have one case label for each Field defined to have a Get operation, and one case label for each Field defined to have a Set operation,

**–** The integer value of the case label shall be a 32-bit hash of the Field Get or Set name. That is, "Get<fieldName>" and "Set<fieldName> "; where <fieldName> the value of [<DDSServiceInterfaceField-](#page-63-1)[Name>](#page-63-1). The DDS Communication Protocol implementation shall compute the hash as specified in section 7.5.1.1.2 of [\[4\]](#page-7-6). Representations of the Service Interface in OMG IDL [\[5\]](#page-7-7)shall define 32-bit signed integer constants (i.e., const int32 <svcId>Field\_Get<fieldName>\_Hash or const int32 <svcId>Field\_Set<fieldName>\_Hash) to simplify the

**–** The member name for the case label shall be get<fieldName> for Get

**–** The type for each case label shall be <svcId>Field\_Get<fieldName> \_In for Get operations, and <svcId>Field\_Set<fieldName>\_In for Set operations, which shall be constructed as specified in section 7.5.1.1.4

Protocol

The resulting Request DDS [Topic](#page-11-6) data type shall be encoded according to the DDS serialization rules. Unions, such as the <svcId>Field\_Call union, shall be serial-

<span id="page-47-0"></span>**[FO\_PRS\_DDS\_00409] Reply DDS [Topic](#page-11-6) data type definition for Field Get and**

As specified in section 7.5.1.1.7 of [\[4\]](#page-7-6), the Reply DDS [Topic](#page-11-6) data type is a structure composed of a Reply Header with meta-data and a Return Structure with data. The IDL definition of the Request DDS [Topic](#page-11-6) data type for the DDS Service handling Field

**dds::rpc::RequestHeader** is the standard Request Header defined in section

**<svcId>Field\_Return** is the union that holds the value of the input parameters of

dds::rpc::ReplyHeader shall be constructed as specified in section 7.5.1.1.1 of

<svcId>Field\_Return shall be constructed as specified in section 7.5.1.1.7 of [\[4\]](#page-7-6),

• The union shall have a default case of type dds::rpc::UnknownOperation (defined in section 7.5.1.1.1 of [\[4\]](#page-7-6)) for unsupported and unknown operations.

• The union shall have one case label for each Field defined to have a Get operation, and one case label for each Field defined to have a Set operation,

48 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

**–** The integer value of the case label shall be a 32-bit hash of the Field Get or Set operation name. That is, "Get<fieldName>" and "Set <fieldName>"; where <fieldName> the value of [<DDSServiceInter](#page-63-1)[faceFieldName>](#page-63-1). The DDS Communication Protocol implementation shall

• The name of the union shall be <svcId>Field\_Return.

• The union discriminator shall be a 32-bit signed integer.

the corresponding response, according to the rules specified in section 7.5.1.1.7

ized as specified in section 7.4.3.5 of [\[2\]](#page-7-4).c

Get and Set operations is the following: <sup>1</sup> struct <svcId>Field\_Reply {

<sup>2</sup> dds::rpc::ReplyHeader header; <sup>3</sup> <svcId>Field\_Return data;

**<svcId>** is the value of [<DDSServiceInterfaceID>](#page-62-2).

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00007](#page-9-1)

*Status:* DRAFT

**Set operations**

d

<sup>4</sup> };

7.5.1.1.1 of [\[4\]](#page-7-6).

of [\[4\]](#page-7-6).

where:

Where:

[\[4\]](#page-7-6).

where:

Protocol

compute the hash as specified in section 7.5.1.1.2 of [\[4\]](#page-7-6). Representations of the Service Interface in OMG IDL [\[5\]](#page-7-7)shall define 32-bit signed integer constants (i.e., const int32 <svcId>Field\_Get<fieldName>\_Hash or const int32 <svcId>Field\_Set<fieldName>\_Hash) to simplify

**–** The member name of the case label shall be get<fieldName> for Get

**–** The type for each case label shall be <svcId>Field\_Get<fieldName> \_Result for Get operations and <svcId>Field\_Set<fieldName>\_Result for Set operationss, which shall be constructed as specified in section

the representation of the union cases (see below).

7.5.1.1.4 of [\[4\]](#page-7-6) (see below).

<sup>2</sup> default:

<sup>12</sup> // ...

<sup>17</sup> };

lows:

ing:

cessful return:

<sup>1</sup> union <svcId>Field\_Return switch(int32) {

<sup>3</sup> dds::rpc::UnknownOperation unknownOp; <sup>4</sup> case <svcId>Field\_Get<field0Name>\_Hash:

<sup>6</sup> case <svcId>Field\_Set<field0Name>\_Hash:

<sup>8</sup> case <svcId>Field\_Get<field1Name>\_Hash:

<sup>10</sup> case <svcId>Field\_Set<field1Name>\_Hash:

<sup>13</sup> case <svcId>Field\_Get<fieldNName>\_Hash:

<sup>15</sup> case <svcId>Field\_Set<fieldNName>\_Hash:

The IDL definition of <svcId>Field\_Return is the following:

<sup>5</sup> <svcId>Field\_Get<field0Name>\_Result get<field0Name>;

<sup>7</sup> <svcId>Field\_Set<field0Name>\_Result set<field0Name>;

<sup>9</sup> <svcId>Field\_Get<field1Name>\_Result get<field1Name>;

<sup>11</sup> <svcId>Field\_Set<field1Name>\_Result set<field1Name>;

<sup>14</sup> <svcId>Field\_Get<fieldNName>\_Result get<fieldNName>;

<sup>16</sup> <svcId>Field\_Set<fieldNName>\_Result set<fieldNName>;

• The union discriminator shall be a 32-bit signed integer.

Get and Set operations have the same output parameter. Therefore, in accordance with section 7.5.1.1.5 of [\[4\]](#page-7-6), both the <svcId>Field\_Get<fieldName>\_Result and <svcId>Field\_Set<fieldName>\_Result unions shall be constructed as fol-

• The union shall have a case with label dds::RETCODE\_OK to represent a suc-

**–** The value of RETCODE\_OK shall be 0, as specified in section 2.3.3 of [\[3\]](#page-7-5).

hold the value to be returned to the Set operation (see below).

The IDL representation of <svcId>Field\_Get<fieldName>\_Result is the follow-

49 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

**–** The successful case shall have a single member named result\_ of type <svcId>Field\_Get<fieldName>\_Out to hold the value to be returned to the Get operation, or type <svcId>Field\_Set<FieldName>\_Out to

operations and set<fieldName> for Set operations.

Protocol

<sup>1</sup> union <svcId>Field\_Get<fieldName>\_Result switch(int32) {

<sup>1</sup> union <svcId>Field\_Set<fieldName>\_Result switch(int32) {

Likewise, the IDL representation of <svcId>Field\_Set<fieldName>\_Result is

Both types <svcId>Field\_Get<fieldName>\_Out and its counterpart <svcId> Field\_Set<fieldName>\_Out shall map to a structure with a single member named

The resulting Reply DDS [Topic](#page-11-6) data type shall be encoded according to the DDS serialization rules. Unions, such as the <svcId>Field\_Return union, shall be serialized

<span id="page-49-0"></span>**[FO\_PRS\_DDS\_00410] Creating a DDS [DataWriter](#page-11-7) to handle get/set requests**

dA DDS [DataWriter](#page-11-7) shall be created for the Request DDS [Topic](#page-11-6) associated with the Get and Set operations of the Service Interface Fieldss (see

If the provided or consumed Service Instance has been advertised with the identifier\_type attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, to ensure the proxy communicates only with the Service Instance it is bound to, the DDS [Publisher](#page-11-3) created in [FO\_PRS\_DDSSD\_00105] (whose partition name is "ara.com://services/<svcId>\_<reqSvcInId>") shall be used to create the

• DataWriterQos shall be set to [<DDSServiceInstanceQosProfile>](#page-62-15).

<span id="page-49-1"></span>**[FO\_PRS\_DDS\_00411] Creating a DDS [DataReader](#page-11-8) to handle get/set responses**

dA DDS [DataReader](#page-11-8) shall be created for the Reply DDS [Topic](#page-11-6) associated with the Gets and Sets of the Service Interface Fieldss (see [\[FO\\_PRS\\_DDS\\_00409\]](#page-47-0))

50 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00005](#page-9-0)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00005](#page-9-0)

<sup>3</sup> <svcId>Field\_Get<fieldName>\_Out result\_;

<sup>3</sup> <svcId>Field\_Set<fieldName>\_Out result\_;

return\_ of the data type defined for the Field.

[\[FO\\_PRS\\_DDS\\_00408\]](#page-45-0)) upon client instantiation.

The DDS [DataWriter](#page-11-7) shall be configured as follows:

<sup>2</sup> case dds::RETCODE\_OK:

<sup>2</sup> case dds::RETCODE\_OK:

as specified in section 7.4.3.5 of [\[2\]](#page-7-4).c

*Status:* DRAFT

<sup>4</sup> };

the following:

<sup>4</sup> };

**on the client side**

DDS [DataWriter](#page-11-7).

**on the client side**

upon client instantiation.

*Status:* DRAFT

c

Protocol

If the provided or consumed Service Instance has been advertised with the identifier\_type attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, to ensure the proxy communicates only with the Service Instance it is bound to, the DDS [Subscriber](#page-11-4) created in [FO\_PRS\_DDSSD\_00105] (whose partition name is "ara.com://services/<svcId>\_<reqSvcInId>") shall be used to create the

• DataReaderQos shall be set to [<DDSServiceInstanceQosProfile>](#page-62-15).

<span id="page-50-0"></span>**[FO\_PRS\_DDS\_00412] Creating a DDS [DataReader](#page-11-8) to handle get/set requests**

dA DDS [DataReader](#page-11-8) shall be created for the Request DDS [Topic](#page-11-6) associated with the Get and Set operations of the Service Interface Fields (see

If the provided or consumed Service Instance has been advertised with the identifier\_type attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, to ensure the clients communicate only with the Service Instance it is bound to, the DDS [Subscriber](#page-11-4) created in [FO\_PRS\_DDSSD\_00101] (whose partition name is "ara.com://services/<svcId>\_<reqSvcInId>") shall be used to create the

• DataReaderQos shall be set to [<DDSServiceInstanceQosProfile>](#page-62-15).

StatusMask shall be set to STATUS\_MASK\_NONE.

• Listener and StatusMask shall be set according to the desired Method call

**–** For an asynchronous call processing mode, Listener shall be set to an instance of the DDS [DataReader](#page-11-8) Listener class specified in [\[FO\\_PRS\\_DDS\\_00311\]](#page-37-1), and StatusMask shall be set to

**–** For a synchronous call processing mode, Listener shall remain unset, and

51 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00005](#page-9-0)

DDS [DataReader](#page-11-8).

**on the server side**

DDS [DataReader](#page-11-8).

processing mode:

*Status:* DRAFT

c

c

The DDS [DataReader](#page-11-8) shall be configured as follows:

[\[FO\\_PRS\\_DDS\\_00408\]](#page-45-0)) upon server instantiation.

The DDS [DataReader](#page-11-8) shall be configured as follows:

DATA\_AVAILABLE\_STATUS.

Protocol

<span id="page-51-0"></span>**[FO\_PRS\_DDS\_00413] Creating a DDS [DataWriter](#page-11-7) to handle get/set responses**

dA DDS [DataWriter](#page-11-7) shall be created for the Reply DDS [Topic](#page-11-6) associated with the Get and Set operations of the Service Interface Fieldss (see

If the provided or consumed Service Instance has been advertised with the identifier\_type attribute set to SERVICE\_INSTANCE\_RESOURCE\_PARTITION, to ensure the clients communicate only with the Service Instance it is bound to, the DDS [Publisher](#page-11-3) created in [FO\_PRS\_DDSSD\_00101] (whose partition name is "ara.com://services/<svcId>\_<reqSvcInId>") shall be used to create the

• DataReaderQos shall be set to [<DDSServiceInstanceQosProfile>](#page-62-15).

<span id="page-51-1"></span>**[FO\_PRS\_DDS\_00414] Calling Get and Set operations associated with a Field**

dWhen instructed to call the Get or Set operation associated with a Field from the client side, a new sample of the corresponding Request Topic—an instance of the Request DDS [Topic](#page-11-6) data type defined in [\[FO\\_PRS\\_DDS\\_00408\]](#page-45-0)— shall be constructed

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00015](#page-9-3)

**–** requestId shall be set according to the rules specified in [\[4\]](#page-7-6).

[viceInstanceID>](#page-62-3) for the remote Service Instance.

**–** instanceName shall be set to the string-representation value of [<DDSSer-](#page-62-3)

**–** If the call corresponds to a Get operation, the DDS Communication Protocol shall leave the dummy member of the <svcId>Field\_Get<fieldName>

**–** Else, if the call corresponds to a Set operation, the DDS Communication Protocol shall set accordingly the only member of the <svcId>Field\_Set

<fieldName>\_In structure with the new value for the Field.

52 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

• To initialize the <svcId>Field\_Call object, the appropriate union case (as specified in [\[FO\\_PRS\\_DDS\\_00408\]](#page-45-0), the hash of the Field Get/Set operations name is the union discriminator that selects the union case) shall be selected,

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00005](#page-9-0)

**on the server side**

DDS [DataWriter](#page-11-7).

**from the client side**

as follows:

*Status:* DRAFT

and the set as follows:

\_In structure unset.

c

*Status:* DRAFT

[\[FO\\_PRS\\_DDS\\_00409\]](#page-47-0)) upon server instantiation.

The DDS [DataWriter](#page-11-7) shall be configured as follows:

• To initialize the RequestHeader object,

Protocol

That sample shall then be passed as a parameter to the write() Method of the DDS [DataWriter](#page-11-7) created in [\[FO\\_PRS\\_DDS\\_00410\]](#page-49-0) to handle get/set requests on the client side, which shall serialize the sample according to the DDS serialization

<span id="page-52-0"></span>**[FO\_PRS\_DDS\_00415] Notifying the client of the response to the Get and Set**

dTo notify the client application of a response as a result of a call to a Get or Set operation, the result value shall be extracted from the Reply DDS [Topic](#page-11-6) sample, from either the <svcId>Field\_Get<FieldName>\_Result structure, for get operations;

The associated set operation shall be performed upon the reception of a new Reply Topic sample by the corresponding DDS [DataReader](#page-11-8) (see [\[FO\\_PRS\\_DDS\\_00411\]](#page-49-1)). The DDS [DataReader](#page-11-8)'s take() Method shall be used to receive sample. Moreover, to correlate a request with a response, the DDS Communication Protocol shall compare the header.relatedRequestsId of the received sample with the original

If the relatedRequestId does not correspond to a requestId that has been sent

<span id="page-52-1"></span>**[FO\_PRS\_DDS\_00416] Processing a Get and Set operations call associated with**

*Upstream requirements:* [RS\\_CM\\_00204,](#page-10-1) [RS\\_CM\\_00212,](#page-10-2) [RS\\_CM\\_00213,](#page-10-3) [RS\\_CM\\_00220,](#page-10-4) [RS\\_-](#page-10-5)

dIn case asynchronous request processing is expected, a DDS [DataReader](#page-11-8) Listener shall be created to process the requests asynchronously—as described in [\[FO\\_PRS\\_DDS\\_00417\]](#page-53-0)—with an instance of it attached to the DDS [DataReader](#page-11-8) processing the requests in accordance with [\[FO\\_PRS\\_DDS\\_00412\]](#page-50-0). The listener is responsible for identifying the internal callback processing the request, and dispatching

53 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

[3](#page-52-2) .

[CM\\_00221,](#page-10-5) [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_-](#page-10-0)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00015](#page-9-3)

or <svcId>Field\_Set<FieldName>\_Out, for set operations.

requestId that was sent in [\[FO\\_PRS\\_DDS\\_00414\]](#page-51-1)

by the client, the response shall be discarded.c

**a Field on the server side (asynchronous)**

[00016](#page-10-0)

request data to it (see [\[FO\\_PRS\\_DDS\\_00417\]](#page-53-0)).c

<span id="page-52-2"></span><sup>3</sup>See footnotes in [\[FO\\_PRS\\_DDS\\_00309\]](#page-36-1).

*Status:* DRAFT

rules, and publish it over DDS.c

*Status:* DRAFT

**operations call**

The DDS serialization rules are defined in section [6.11.](#page-55-0)

Protocol

<span id="page-53-0"></span>**[FO\_PRS\_DDS\_00417] Creating a DataReaderListener to process asyn-**

dAccording to [\[FO\\_PRS\\_DDS\\_00412\]](#page-50-0), asynchronous request processing requires the instantiation of a DDS [DataReader](#page-11-8) Listener to process asynchronously requests on the server side. This object shall handle samples of the DDS [Topic](#page-11-6) data type

The DDS [DataReader](#page-11-8) Listener shall implement the following callback according to

• An on\_data\_available() callback responsible for reading the received requests from the DDS [DataReader](#page-11-8)'s cache—using the take() operation—and dispatching it to the upper platform layers. To identify the Field of the Service Instance, and the callback to be invoked for it, on\_data\_available() shall use the union discriminator of the <svcId>Field\_Call union (see

**–** In the case of a Set operation, the only member of the received <svcId> Field\_<FieldName>\_In structure, which contains the new value to be

**–** In the case of a Get operation, the callback shall provide the intended result

<span id="page-53-1"></span>**[FO\_PRS\_DDS\_00418] Processing a Get and Set operations call associated with**

dIn case synchronous request processing is expected, the protocol implementaiton is responsible for calling take() on the DDS [DataReader](#page-11-8) processing the Request DDS

Each synchronous operation shall take() only the first sample from the DDS [DataReader](#page-11-8)'s cache and dispatch the call to the appropriate callback according to the value of the of the discriminator of the <svcId>Field\_Call union and provide

<span id="page-53-2"></span>**[FO\_PRS\_DDS\_00419] Sending a response for a Get and Set operations call**

dUpon the return of a Service Instance Field Get or Set callback, a response

54 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-9-2) [FO\\_RS\\_Dds\\_00015](#page-9-3)

**chronous requests for Field Get and Set operations on the server side**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-9-2)

set, shall be passed to the callback.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-9-2)

[Topic](#page-11-6) associated with the service (see [\[FO\\_PRS\\_DDS\\_00408\]](#page-45-0)).

the destination callback with the specific arguments in the union case.c

*Status:* DRAFT

specified in [\[FO\\_PRS\\_DDS\\_00408\]](#page-45-0).

[\[FO\\_PRS\\_DDS\\_00408\]](#page-45-0)).

of the Get operation.

**a Field on the server side (synchronous)**

**associated with a Field from the server side**

*Status:* DRAFT

*Status:* DRAFT

shall be sent to the client.

the specified instructions:

c

Protocol

To send this response, a new sample of the Reply DDS [Topic](#page-11-6) —an instance of the Reply DDS [Topic](#page-11-6) data type defined in [\[FO\\_PRS\\_DDS\\_00409\]](#page-47-0))— shall be constructed

**–** relatedRequestId shall be set to the value of the header.requestId attribute of the request that triggered the Method call (see

**–** Select the appropriate union case (as specified in [\[FO\\_PRS\\_DDS\\_00409\]](#page-47-0)), the hash of the Field's Get/Set operation is the union discriminator that

**–** Set the appropriate <svcId>Field\_Get<FieldName>\_Result—for Get operations—or <svcId>Field\_Set<FieldName>\_Result—for Set operations—. In both cases, the union case for dds::RETCODE\_OK shall be selected and the corresponding structure be set with the value retrieved

The sample shall then be passed as a parameter to the write() function of the DDS [DataWriter](#page-11-7) created in [\[FO\\_PRS\\_DDS\\_00413\]](#page-51-0) to handle Get and Set operation responses on the server side, which shall serialize the sample according to the DDS

55 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

as follows:

• To initialize the ReplyHeader object,

[\[FO\\_PRS\\_DDS\\_00414\]](#page-51-1)).

selects the union case).

serialization rules, and publish it over DDS.c

The DDS serialization rules are defined in section [6.11.](#page-55-0)

• To initialize the <svcId>Field\_Return object:

upon the return of the Field Get or Set callback.

Protocol

The present section outlines **generic** data type mappings, which AUTOSAR platforms

dThe serialization of the payload shall be done according to the DDS standard serial-

<span id="page-55-0"></span>**6.11 Serialization of Payload**

*Status:* DRAFT

<span id="page-55-1"></span>**6.11.1 Basic Data Types**

*Status:* DRAFT

*Status:* DRAFT

**Type DDS Type Remark**

UInt16

UInt32

UInt64

Int16

Int32

Int64

Float32

[\[FO\\_PRS\\_DDS\\_00510\]](#page-55-4).c

Boolean Boolean

Unsigned 8-bit

integer

Unsigned 16-bit integer

Unsigned 32-bit integer

Unsigned 64-bit integer

teger

integer

integer

integer

Signed 8-bit in-

Signed 16-bit

Signed 32-bit

Signed 64-bit

32-bit floatingpoint decimal

d

then specialize for their own native type system.

ization rules defined in section 7.4.3.5 of [\[2\]](#page-7-4).c

<span id="page-55-2"></span>**[FO\_PRS\_DDS\_00500] DDS standard serialization rules**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00002](#page-8-3)

<span id="page-55-3"></span>**[FO\_PRS\_DDS\_00501] DDS serialization of primitive data types**

<span id="page-55-4"></span>**[FO\_PRS\_DDS\_00510] Mapping of DDS primitive data types**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00002,](#page-8-3) [FO\\_RS\\_Dds\\_00007](#page-9-1)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00002,](#page-8-3) [FO\\_RS\\_Dds\\_00007](#page-9-1)

dPrimitive data types shall be serialized according to the standard serialization rules for the equivalent PRIMITIVE\_TYPE defined in section 7.4.3.5 of [\[2\]](#page-7-4), as mapped by

Byte Shall be encoded as a Byte type (opaque 8-bit type).

Byte Shall be encoded as a Byte type (opaque 8-bit type).

56 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

Protocol

64-bit floatingpoint decimal

c

Float64

<span id="page-56-0"></span>**6.11.2 Enumeration Data Types**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

7.2.2.4.4.5 of [\[2\]](#page-7-4).c

<span id="page-56-2"></span>**6.11.4 Strings**

basic data type in bits.c

<span id="page-56-3"></span>**[FO\_PRS\_DDS\_00502] DDS serialization of enumeration data types**

<span id="page-56-4"></span>**[FO\_PRS\_DDS\_00503] DDS serialization of structure data types**

<span id="page-56-5"></span>**[FO\_PRS\_DDS\_00504] DDS serialization of string types**

STRING\_TYPE defined in section 7.4.3.5 of [\[2\]](#page-7-4).c

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00002,](#page-8-3) [FO\\_RS\\_Dds\\_00007](#page-9-1)

standard serialization rules for STRUCT\_TYPE defined in section 7.4.3.5 of [\[2\]](#page-7-4).

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00002,](#page-8-3) [FO\\_RS\\_Dds\\_00007](#page-9-1)

dString data types shall be serialized according to the standard serialization rules for

57 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

dStructure data types (also known as *records*) shall be serialized according to the

Optional members of the structure shall be marked as optional as specified in section

rules for ENUM\_TYPE defined in section 7.4.3.5 of [\[2\]](#page-7-4).

<span id="page-56-1"></span>**6.11.3 Structured Data Types (structs)**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00002,](#page-8-3) [FO\\_RS\\_Dds\\_00007](#page-9-1)

dEnumeration data types shall be serialized according to the standard serialization

The bit bound of the ENUM\_TYPE shall be set to the size of the enumeration's underlying

Protocol

<span id="page-57-2"></span>**[FO\_PRS\_DDS\_00505] Encoding Format and Endianness of Strings in DDS**

dSection 7.4.1.1.2 of [\[2\]](#page-7-4) specifies the standard character encoding format for STRING\_TYPE: UTF-8. The serialized version shall not include a Byte Order Mark (BOM), as byte order information is already available in the RTPS Encapsulation Iden-

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00002,](#page-8-3) [FO\\_RS\\_Dds\\_00007](#page-9-1)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00002,](#page-8-3) [FO\\_RS\\_Dds\\_00007](#page-9-1)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00002,](#page-8-3) [FO\\_RS\\_Dds\\_00007](#page-9-1)

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00002,](#page-8-3) [FO\\_RS\\_Dds\\_00007](#page-9-1)

standard serialization rules for MAP\_TYPE defined in section 7.4.3.5 of [\[2\]](#page-7-4).c

dDictionary (also known as *associative map*) types shall be serialized according to the

58 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

dVector (also known as *variable-length contiguous sequence*) types shall be serialized according to the standard serialization rules for SEQUENCE\_TYPE defined in section

DDS Communication Protocol implementations shall serialize vector types with more

dArray (also known as *fixed-length contiguous sequence*) types shall be serialized according to the standard serialization rules for ARRAY\_TYPE defined in section 7.4.3.5

*Status:* DRAFT

<span id="page-57-0"></span>**6.11.5 Vectors and Arrays**

*Status:* DRAFT

*Status:* DRAFT

<span id="page-57-1"></span>**6.11.6 Associative Maps**

*Status:* DRAFT

7.4.3.5 of [\[2\]](#page-7-4).

of [\[2\]](#page-7-4).c

tifier and the XCDR serialization format [\[2\]](#page-7-4).c

<span id="page-57-3"></span>**[FO\_PRS\_DDS\_00506] DDS serialization of vector types**

than one dimension, as nested DDS sequences.c

<span id="page-57-4"></span>**[FO\_PRS\_DDS\_00507] DDS serialization of array types**

<span id="page-57-5"></span>**[FO\_PRS\_DDS\_00508] DDS serialization of dictionary types**

Protocol

<span id="page-58-0"></span>**6.11.7 Variant**

*Status:* DRAFT

<span id="page-58-1"></span>**[FO\_PRS\_DDS\_00509] DDS serialization of variant types**

UNION\_TYPE defined in section 7.4.3.5 of [\[2\]](#page-7-4).c

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00002,](#page-8-3) [FO\\_RS\\_Dds\\_00007](#page-9-1)

dVariant types shall be serialized according to the standard serialization rules for

59 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

Protocol

<span id="page-59-0"></span>**6.12 End-to-end communication protection**

protection mechanism are described by the following items.

section 2.2.3.14 "RELIABILITY") shall be used in conjuction.

be discarded and the fault reported to upper platform layers.c

<span id="page-59-3"></span>**[FO\_PRS\_DDS\_00602] Loss or Incorrect sequence of Information**

sage shall be discarded and the fault reported to upper platform layers.c

*Upstream requirements:* [FO\\_RS\\_Dds\\_00005,](#page-9-0) [FO\\_RS\\_Dds\\_00010](#page-9-4)

<span id="page-59-2"></span>**[FO\_PRS\_DDS\_00601] Repetition or Insertion of Information**

the same way serialized messages are.

*Status:* DRAFT

*Status:* DRAFT

sequence of Information faults.

*Status:* DRAFT

**cation Channel**

those QoS policies).

*Upstream requirements:* [FO\\_RS\\_Dds\\_00010](#page-9-4)

tion of Information faults.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00010](#page-9-4)

The present DDS Communication Protocol is defined in terms of standard DDS types, QoS policies and APIs. Hence, End-to-end communication protection as described for other protocols doesn't apply, because API calls can't be checksummed or payloaded

By no means does this imply that DDS is exempt from E2E protection assurances, they are simply provided by the DDS middleware. Different kinds of faults defined in [\[6\]](#page-7-8) (derived from ISO-26262-6:2011, annex D.2.4) and their corresponding DDS/RTPS

dSubmessage 64-bit sequence number, as defined in [\[1\]](#page-7-3) section 8.3.5.4 "SequenceNumber", and additional SequenceNumber-typed fields in section 8.3.7 "RTPS Submessages" shall be used to guarantee safety mechanisms against Repetition or Inser-

Those mechanisms can be useful only to detect losses at receiver side; if detection is required also to sender side, the RELIABILITY DDS QoS policy (defined in [1],

At receiving side, if a message with a duplicated counter is received, the message shall

dSubmessage 64-bit sequence number, as defined in [\[1\]](#page-7-3) section 8.3.5.4 "SequenceNumber", and additional SequenceNumber-typed fields in section 8.3.7 "RTPS Submessages" shall be used to guarantee safety mechanisms against Loss or Incorrect

At receiving side, if a message with a non-consecutive counter is received, the mes-

<span id="page-59-1"></span>**[FO\_PRS\_DDS\_00603] Delay of Information or Blocking Access to a Communi-**

dDDS QoS policies shall be used to monitor Delay of Information faults, such as DEAD-LINE, LATENCY\_BUDGET, LIFESPAN and LIVELINESS (refer to [\[3\]](#page-7-5) for details on

60 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

Protocol

If timing constraints are not fulfilled on either receiver or sender side, the fault shall be

drtpsMessageChecksum under HeaderExtension submessage (RTPS 2.5 or higher) shall be used to guarantee safety mechanisms against Corruption of Infor-

At receiving side, if a message with an invalid checksum is received, the message shall

61 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

Those mechanisms can be useful only to detect corruption at receiver side.

be discarded and the fault reported to upper platform layers.c

reported to upper platform layers.c

*Status:* DRAFT

mation faults.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00010](#page-9-4)

<span id="page-60-0"></span>**[FO\_PRS\_DDS\_00604] Corruption of Information**

Protocol

<span id="page-61-0"></span>**7 Configuration parameters**

This chapter lists all parameters the DDS Communication protocol uses.

62 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

Protocol

DdsServiceInterfaceDe-

ment.serviceInterfaceId

DdsProvidedServiceInstance.serviceInstanceId

DdsRequiredServiceIn-

DdsProvidedServiceIn-

ServiceInterface.majorVersion

ServiceInterface.minorVersion

DdsEventDeployment.topicName

DdsEventDeployment.topicName

ploy-

ploy-

main.value

ploy-

5

63 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

ApApplication-Error.errorCode

stance.requiredServiceInstanceId

stance.resourceIdentifierType

DdsQosProps.qosProfile -

DdsQosProps.qosProfile -

ment.methodRequestTopicName

DdsServiceInterfaceDe-

DdsServiceInterfaceDe-

ClientServerOperation.shortName

ApApplicationErrorDo-

DdsRequiredServiceInstance.qosProfile

DdsServiceInterfaceDe-

DdsQosProps.qosProfile -

ment.fieldRequestTopicName

ment.methodReplyTopicName

ploy-

and

<span id="page-62-0"></span>**7.1 Service Oriented Communication**

<span id="page-62-3"></span><DDSServiceInstanceID> ID of the DDS Service

<span id="page-62-6"></span><DDSEventTopicName> Suffix of the DDS [Topic](#page-11-6) name

<span id="page-62-8"></span><DDSTriggerTopicName> Suffix of the DDS [Topic](#page-11-6) name

<DDSServiceInterfaceID>

<span id="page-62-4"></span><DDSInterfaceMajorVer-

<span id="page-62-5"></span><DDSInterfaceMinorVer-

<span id="page-62-1"></span><DDSServiceInstanceRessourceIdentifierType>

<span id="page-62-7"></span><DDSServiceInstanceEventQoSProfile>

<span id="page-62-9"></span><DDSServiceInstanceTriggerQoSPro-

<span id="page-62-10"></span><DDSMethodRequest-

<span id="page-62-11"></span><DDSMethodReplyTopic-

<span id="page-62-12"></span><DDSServiceInterfaceMethodName>

<span id="page-62-13"></span><DDSServiceInterfaceMethodErrorDomain>

<span id="page-62-14"></span><DDSServiceInterfaceMethodErrorCode>

QosProfile>

file>

Name>

<span id="page-62-15"></span><DDSServiceInstance-

<span id="page-62-16"></span><DDSServiceInstance-FieldNotifierQosPro-

<span id="page-62-17"></span><DDSFieldRequestTopic-

file>

Name>

TopicName>

sion>

sion>

<span id="page-62-2"></span>**DDS Protocol Parameter Description AP Config CP Config**

ID of the DDS Service

Major Version of the DDS Service Interface

Minor Version of the DDS Service Interface

for an Event within a DDS Service Interface

QoS Profile for an Event within a specific DDS Service

for an Trigger within a DDS Service Interface

QoS Profile for an Trigger within a specific DDS Service

Suffix of the DDS [Topic](#page-11-6) name conveying all Service Instance Method Requests

Suffix of the DDS [Topic](#page-11-6) name conveying all Service Instance Method Replies of a DDS Service Interface

QoS Profile for all Methods and Field Methods within a specific DDS Service

QoS Profile for a Field Notifier within a specific DDS Service Instance

Suffix of the DDS [Topic](#page-11-6) name conveying all Service Instance Field Requests of a DDS Service Interface

Resource Identification scheme for DDS Service Instance

Interface

Instance

Instance

Instance

of a DDS Service Interface

Name of a Service Interface Method

Error Domain of an Application-layer Error

Error Code of an Application-layer Error

Instance

Protocol

AUTOSAR FO R24-11

-

-

-

-

-

-

-

-

-

-

-

-

-

-

DdsServiceInterfaceDe-

ClientServerOperation.shortName

ment.fieldReplyTopicName

ploy-

4

**Table 7.1: Mapping Table - DDS Protocol Parameters**

64 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

Suffix of the DDS [Topic](#page-11-6) name conveying all Service Instance Field Replies of a DDS Service Interface

Name of a Service Interface Field

<span id="page-63-0"></span><DDSFieldReplyTopic-

<span id="page-63-1"></span><DDSServiceInterface-

Name>

FieldName>

Protocol

AUTOSAR FO R24-11

-

-

<span id="page-64-0"></span>**8 Protocol usage and guidelines**

65 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

This section is intentionally left empty.

Protocol

<span id="page-65-0"></span>**A Appendix**

This section is intentionally left empty.

66 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

Protocol

<span id="page-66-0"></span>**B Change history of AUTOSAR traceable items**

Mapping Events to DDS Topics

DDS [Topic](#page-11-6) data type definition

Sending an Event sample

Subscribing to an Event

Unsubscribing from an Event

Obtaining subscription state from an Event

Retrieving new data samples from an Event

Registering an Event reception handler

Unregistering an Event reception handler

Mapping Triggers to DDS Topics

Requesting number of free sample slots from an Event

Registering an Event subscription state change handler

Unregistering an Event subscription state change handler

5

67 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

links in the document.

**TOSAR Release R24-11**

**Number Heading**

[\[FO\\_PRS\\_DDS\\_-](#page-14-1)

[\[FO\\_PRS\\_DDS\\_-](#page-15-0)

[\[FO\\_PRS\\_DDS\\_-](#page-15-1)

[\[FO\\_PRS\\_DDS\\_-](#page-16-0)

[\[FO\\_PRS\\_DDS\\_-](#page-16-1)

[\[FO\\_PRS\\_DDS\\_-](#page-16-2)

[\[FO\\_PRS\\_DDS\\_-](#page-17-0)

[\[FO\\_PRS\\_DDS\\_-](#page-17-1)

[\[FO\\_PRS\\_DDS\\_-](#page-17-2)

[\[FO\\_PRS\\_DDS\\_-](#page-18-0)

[\[FO\\_PRS\\_DDS\\_-](#page-18-1)

[\[FO\\_PRS\\_DDS\\_-](#page-18-2)

[\[FO\\_PRS\\_DDS\\_-](#page-19-0)

[\[FO\\_PRS\\_DDS\\_-](#page-19-1)

[\[FO\\_PRS\\_DDS\\_-](#page-21-1)

[00100\]](#page-14-1)

[00101\]](#page-15-0)

[00102\]](#page-15-1)

[00103\]](#page-16-0)

[00104\]](#page-16-1)

[00105\]](#page-16-2)

[00106\]](#page-17-0)

[00107\]](#page-17-1)

[00108\]](#page-17-2)

[00109\]](#page-18-0)

[00110\]](#page-18-1)

[00111\]](#page-18-2)

[00112\]](#page-19-0)

[00113\]](#page-19-1)

[00200\]](#page-21-1)

<span id="page-66-2"></span>**B.1.1 Added Specification Items in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-66-1"></span>**B.1 Traceable item history of this document according to AU-**

Creating a DDS [DataReader](#page-11-8) for Event subscription

Defining a DDS [DataReader](#page-11-8) Listener for a subscribed Event

Protocol

4

Creating a DDS [DataReader](#page-11-8) for Trigger subscription

Defining a DDS [DataReader](#page-11-8) Listener for a subscribed Trigger

DDS [Topic](#page-11-6) data type definition

Unsubscribing from an Trigger

Obtaining subscription state from a Trigger

Retrieving new notification from a Trigger

Registering a Trigger reception handler

Unregistering a Trigger reception handler

Mapping Methods to DDS [Topic](#page-11-6)s

Mapping of ara::core::ErrorCode

Calling a service Method from the client side

Notifying the client of a response to a Method call 5

68 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

side

side

Registering a Trigger subscription state change handler

Unregistering a Trigger subscription state change handler

Mapping Methods to DDS [Topic](#page-11-6) request data type definition

Creating a DDS [DataWriter](#page-11-7) to handle Method requests on the client side

Creating a DDS [DataReader](#page-11-8) to handle Method requests on the server side

Creating a DDS [DataWriter](#page-11-7) to handle Method responses on the server

Creating a DDS [DataReader](#page-11-8) to handle Method responses on the client

Mapping Methods to DDS [Topic](#page-11-6) reply data type definition

Sending a Trigger sample

Subscribing to a Trigger

**Number Heading**

[\[FO\\_PRS\\_DDS\\_-](#page-22-0)

[\[FO\\_PRS\\_DDS\\_-](#page-22-1)

[\[FO\\_PRS\\_DDS\\_-](#page-22-2)

[\[FO\\_PRS\\_DDS\\_-](#page-22-3)

[\[FO\\_PRS\\_DDS\\_-](#page-23-0)

[\[FO\\_PRS\\_DDS\\_-](#page-23-1)

[\[FO\\_PRS\\_DDS\\_-](#page-24-0)

[\[FO\\_PRS\\_DDS\\_-](#page-24-1)

[\[FO\\_PRS\\_DDS\\_-](#page-24-2)

[\[FO\\_PRS\\_DDS\\_-](#page-25-0)

[\[FO\\_PRS\\_DDS\\_-](#page-25-1)

[\[FO\\_PRS\\_DDS\\_-](#page-26-0)

[\[FO\\_PRS\\_DDS\\_-](#page-27-1)

[\[FO\\_PRS\\_DDS\\_-](#page-29-0)

[\[FO\\_PRS\\_DDS\\_-](#page-31-0)

[\[FO\\_PRS\\_DDS\\_-](#page-33-0)

[\[FO\\_PRS\\_DDS\\_-](#page-34-0)

[\[FO\\_PRS\\_DDS\\_-](#page-34-1)

[\[FO\\_PRS\\_DDS\\_-](#page-35-0)

[\[FO\\_PRS\\_DDS\\_-](#page-35-1)

[\[FO\\_PRS\\_DDS\\_-](#page-36-0)

[\[FO\\_PRS\\_DDS\\_-](#page-36-1)

[00201\]](#page-22-0)

[00202\]](#page-22-1)

[00203\]](#page-22-2)

[00204\]](#page-22-3)

[00205\]](#page-23-0)

[00206\]](#page-23-1)

[00207\]](#page-24-0)

[00208\]](#page-24-1)

[00209\]](#page-24-2)

[00210\]](#page-25-0)

[00211\]](#page-25-1)

[00212\]](#page-26-0)

[00300\]](#page-27-1)

[00301\]](#page-29-0)

[00302\]](#page-31-0)

[00303\]](#page-33-0)

[00304\]](#page-34-0)

[00305\]](#page-34-1)

[00306\]](#page-35-0)

[00307\]](#page-35-1)

[00308\]](#page-36-0)

[00309\]](#page-36-1)

Protocol

4

Processing a Method call on the server side (asynchronous)

Processing a Method call on the server side (synchronous)

Creating a DDS [DataReader](#page-11-8) for Field Notifier subscription

Creating a DataReaderListener for Field subscription

Mapping of Field Get and Set operations to DDS [Topic](#page-11-6)s

Request DDS [Topic](#page-11-6) data type definition for Field Get and Set operations

Reply DDS [Topic](#page-11-6) data type definition for Field Get and Set operations

Creating a DDS [DataWriter](#page-11-7) to handle get/set requests on the client side

Creating a DDS [DataReader](#page-11-8) to handle get/set responses on the client side

Creating a DDS [DataReader](#page-11-8) to handle get/set requests on the server side

Creating a DDS [DataWriter](#page-11-7) to handle get/set responses on the server side

Calling Get and Set operations associated with a Field from the client side

Notifying the client of the response to the Get and Set operations call

Processing a Get and Set operations call associated with a Field on the

Creating a DataReaderListener to process asynchronous requests for

Field Get and Set operations on the server side 5

69 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

Sending a Method call response from the server side

Field Notifier DDS [Topic](#page-11-6) data type definition

Mapping Field Notifiers to DDS Topics

Sending a Field Notifier sample

Subscribing to a Field Notifier

Unsubscribing from a Field Notifier

server side (asynchronous)

Creating a DDS [DataReader](#page-11-8) Listener to process asynchronous requests

**Number Heading**

on the server side

[\[FO\\_PRS\\_DDS\\_-](#page-37-0)

[\[FO\\_PRS\\_DDS\\_-](#page-37-1)

[\[FO\\_PRS\\_DDS\\_-](#page-38-0)

[\[FO\\_PRS\\_DDS\\_-](#page-38-1)

[\[FO\\_PRS\\_DDS\\_-](#page-40-1)

[\[FO\\_PRS\\_DDS\\_-](#page-41-0)

[\[FO\\_PRS\\_DDS\\_-](#page-41-1)

[\[FO\\_PRS\\_DDS\\_-](#page-42-0)

[\[FO\\_PRS\\_DDS\\_-](#page-42-1)

[\[FO\\_PRS\\_DDS\\_-](#page-42-2)

[\[FO\\_PRS\\_DDS\\_-](#page-43-0)

[\[FO\\_PRS\\_DDS\\_-](#page-43-1)

[\[FO\\_PRS\\_DDS\\_-](#page-45-0)

[\[FO\\_PRS\\_DDS\\_-](#page-47-0)

[\[FO\\_PRS\\_DDS\\_-](#page-49-0)

[\[FO\\_PRS\\_DDS\\_-](#page-49-1)

[\[FO\\_PRS\\_DDS\\_-](#page-50-0)

[\[FO\\_PRS\\_DDS\\_-](#page-51-0)

[\[FO\\_PRS\\_DDS\\_-](#page-51-1)

[\[FO\\_PRS\\_DDS\\_-](#page-52-0)

[\[FO\\_PRS\\_DDS\\_-](#page-52-1)

[\[FO\\_PRS\\_DDS\\_-](#page-53-0)

[00310\]](#page-37-0)

[00311\]](#page-37-1)

[00312\]](#page-38-0)

[00313\]](#page-38-1)

[00400\]](#page-40-1)

[00401\]](#page-41-0)

[00402\]](#page-41-1)

[00403\]](#page-42-0)

[00404\]](#page-42-1)

[00405\]](#page-42-2)

[00406\]](#page-43-0)

[00407\]](#page-43-1)

[00408\]](#page-45-0)

[00409\]](#page-47-0)

[00410\]](#page-49-0)

[00411\]](#page-49-1)

[00412\]](#page-50-0)

[00413\]](#page-51-0)

[00414\]](#page-51-1)

[00415\]](#page-52-0)

[00416\]](#page-52-1)

[00417\]](#page-53-0)

Protocol

4

server side (synchronous)

Field from the server side

DDS standard serialization rules

DDS serialization of string types

DDS serialization of vector types

DDS serialization of array types

DDS serialization of dictionary types

Mapping of DDS primitive data types

Repetition or Insertion of Information

Corruption of Information

<span id="page-69-0"></span>**B.1.2 Changed Specification Items in R24-11**

Loss or Incorrect sequence of Information

**Table B.1: Added Specification Items in R24-11**

70 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

Delay of Information or Blocking Access to a Communication Channel

DDS serialization of variant types

DDS serialization of primitive data types

DDS serialization of structure data types

DDS serialization of enumeration data types

Encoding Format and Endianness of Strings in DDS

Processing a Get and Set operations call associated with a Field on the

Sending a response for a Get and Set operations call associated with a

**Number Heading**

[\[FO\\_PRS\\_DDS\\_-](#page-53-1)

[\[FO\\_PRS\\_DDS\\_-](#page-53-2)

[\[FO\\_PRS\\_DDS\\_-](#page-55-2)

[\[FO\\_PRS\\_DDS\\_-](#page-55-3)

[\[FO\\_PRS\\_DDS\\_-](#page-56-3)

[\[FO\\_PRS\\_DDS\\_-](#page-56-4)

[\[FO\\_PRS\\_DDS\\_-](#page-56-5)

[\[FO\\_PRS\\_DDS\\_-](#page-57-2)

[\[FO\\_PRS\\_DDS\\_-](#page-57-3)

[\[FO\\_PRS\\_DDS\\_-](#page-57-4)

[\[FO\\_PRS\\_DDS\\_-](#page-57-5)

[\[FO\\_PRS\\_DDS\\_-](#page-58-1)

[\[FO\\_PRS\\_DDS\\_-](#page-55-4)

[\[FO\\_PRS\\_DDS\\_-](#page-59-2)

[\[FO\\_PRS\\_DDS\\_-](#page-59-3)

[\[FO\\_PRS\\_DDS\\_-](#page-59-1)

[\[FO\\_PRS\\_DDS\\_-](#page-60-0)

[00418\]](#page-53-1)

[00419\]](#page-53-2)

[00500\]](#page-55-2)

[00501\]](#page-55-3)

[00502\]](#page-56-3)

[00503\]](#page-56-4)

[00504\]](#page-56-5)

[00505\]](#page-57-2)

[00506\]](#page-57-3)

[00507\]](#page-57-4)

[00508\]](#page-57-5)

[00509\]](#page-58-1)

[00510\]](#page-55-4)

[00601\]](#page-59-2)

[00602\]](#page-59-3)

[00603\]](#page-59-1)

[00604\]](#page-60-0)

none

Protocol

<span id="page-70-0"></span>**B.1.3 Deleted Specification Items in R24-11**

71 of 71 Document ID 1110: AUTOSAR\_FO\_PRS\_DDSCommunicationProtocol

none

Protocol