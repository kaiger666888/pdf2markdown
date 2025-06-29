• Protocol updates for interoperability issues between AP and CP regarding

SOME/IP-TP reception timeout time

• Clarifications in Payload Compatibility

• Changed [\[PRS\\_SOMEIP\\_00163\]](#page-58-0) to allow sharing of local endpoint between different required service instances of

• Made length field required in dynamic

SOME/IP Error responses

• Added configurable timer for

• Editorial Changes

the same service

• Editorial Changes

Rules table

arrays

5

1 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-0-0"></span>**Document Title** SOME/IP Protocol Specification

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 696

2024-11-27 R24-11

2023-11-23 R23-11

• Clarification of SOME/IP-TP

implementsSOMEIPStringHandling

• [\[PRS\\_SOMEIP\\_00300\]](#page-45-0) extended by

• Corrected serialization with BOM in

• Added [\[PRS\\_SOMEIP\\_00245\]](#page-17-0) to correct

• Added Restriction of Server Connection

• Added Restriction of Client Connection

• Clarification on String Handling in

• SOME/IP Header shall be encoded in

mismatch in size of Method-ID

• Editorial Changes

from Clients

to Server

SOME/IP

5

2 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

network byte order

• Editorial Changes

[\[PRS\\_SOMEIP\\_00374\]](#page-39-0)

• Corrected multiple Bugs in [\[PRS\\_SOMEIP\\_00043\]](#page-18-0), [\[PRS\\_SOMEIP\\_00739\]](#page-21-0), [\[PRS\\_SOMEIP\\_00043\]](#page-18-0), [\[PRS\\_SOMEIP\\_00241\]](#page-34-0), [\[PRS\\_SOMEIP\\_00101\]](#page-42-0), [\[PRS\\_SOMEIP\\_00942\]](#page-55-0) and [\[PRS\\_SOMEIP\\_00922\]](#page-68-0)

segmentation

• Removed

uint64

4

AUTOSAR Release Management

AUTOSAR Release Management

2022-11-24 R22-11

2021-11-25 R21-11

• Removed Draft Status from TLV

• Clarified usage of length field

**–** Support for unit64 / sint64

**–** Contradicting requirements

tag (as successor of

• Editorial Changes

• No content changes

• Improved traceability

• No content changes

published

removed

**–** Error-Codes for E2E-Protection

**–** Serialization of fixed length array data **–** Support for Data Accumulation feature

implementsLegacyStringSerialization

implementsSOMEIPStringHandling)

• Changed Document Status from Final to

• Backward-incompatibility statement

• Some statements improved

• Fixed discrepancies between SWS and

• Restricted alignment of variable length arrays to 8, 16, 32, 64, 128 or 256 Bits

Requirements

• Editorial Changes

PRS

• Added

• Clarify

• Introduce

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

3 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

4

4 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

• Editorial changes

optional members

• Initial Release

• Serialization of Structured Datatypes and Arguments with Identifier and

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2017-10-27 1.2.0

2017-03-31 1.1.0

2016-11-30 1.0.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and overview](#page-7-0) 8

[2 Protocol Requirements](#page-9-0) 10

[3 Acronyms and Abbreviations](#page-13-0) 14

[4 Protocol specification](#page-15-0) 16

[4.1 Specification of SOME/IP Message Format \(Serialization\)](#page-15-1) . . . . . . . . 16 [4.1.1 Limitation](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.1.2 Header](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.1.2.1 Message ID \[32 Bit\]](#page-17-1) . . . . . . . . . . . . . . . . . . . 18 [4.1.2.2 Method ID \[16 Bit\]](#page-17-2) . . . . . . . . . . . . . . . . . . . . 18 [4.1.2.3 Length \[32 Bit\]](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . 19 [4.1.2.4 Request ID \[32 Bit\]](#page-18-2) . . . . . . . . . . . . . . . . . . . . 19 [4.1.2.5 Protocol Version \[8 Bit\]](#page-21-1) . . . . . . . . . . . . . . . . . . 22 [4.1.2.6 Interface Version \[8 Bit\]](#page-22-0) . . . . . . . . . . . . . . . . . 23 [4.1.2.7 Message Type \[8 Bit\]](#page-22-1) . . . . . . . . . . . . . . . . . . . 23 [4.1.2.8 Return Code \[8 Bit\]](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [4.1.2.9 Payload \[variable size\]](#page-24-0) . . . . . . . . . . . . . . . . . . 25 [4.1.3 Endianess](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.1.4 Serialization of Data Structures](#page-25-0) . . . . . . . . . . . . . . . . . . 26 [4.1.4.1 Basic Datatypes](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28 [4.1.4.2 Structured Datatypes \(structs\)](#page-28-0) . . . . . . . . . . . . . . 29

[4.1.4.3 Structured Datatypes and Arguments with Identifier](#page-29-0)

[4.1.5.2 Structured Datatypes and Arguments with Identifier](#page-49-0)

6 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

[4.1.5.3 Strings](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [4.1.5.4 Arrays](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [4.1.5.5 Enumeration](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . 53 [4.1.5.6 Bitfield](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 53

[4.1.4.4 Strings](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [4.1.4.5 Arrays](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [4.1.4.6 Enumeration](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . 46 [4.1.4.7 Bitfield](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [4.1.4.8 Union / Variant](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . 47 [4.1.5 De-serialization of Data Structures](#page-48-0) . . . . . . . . . . . . . . . . 49 [4.1.5.1 Structured DataTypes \(structs\)](#page-48-1) . . . . . . . . . . . . . 49

[and optional members \('TLV'\)](#page-29-0) . . . . . . . . . . . . . . 30

[and optional members \('TLV'\)](#page-49-0) . . . . . . . . . . . . . . 50

[2.1 Requirements Traceability](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[1.1 Protocol purpose and objectives](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2 Applicability of the protocol](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2.1 Constraints and assumptions](#page-7-3) . . . . . . . . . . . . . . . . . . . 8 [1.3 Dependencies](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.4 Document Structure](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[4.1.5.7 Union / Variant](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . 53

[4.2 Specification of SOME/IP Protocol](#page-53-0) . . . . . . . . . . . . . . . . . . . . . 54 [4.2.1 Transport Protocol Bindings](#page-53-1) . . . . . . . . . . . . . . . . . . . . 54 [4.2.1.1 UDP Binding](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [4.2.1.2 TCP Binding](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . 56 [4.2.1.3 Multiple Service-Instances](#page-58-1) . . . . . . . . . . . . . . . . 59

[4.2.1.4 Transporting large SOME/IP messages of UDP](#page-59-0)

[4.2.2 Request/Response Communication](#page-67-0) . . . . . . . . . . . . . . . 68 [4.2.3 Fire&Forget Communication](#page-69-0) . . . . . . . . . . . . . . . . . . . 70 [4.2.4 Notification Events](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . 71 [4.2.4.1 Strategy for sending notifications](#page-71-0) . . . . . . . . . . . . 72 [4.2.5 Fields](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [4.2.6 Error Handling](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [4.2.6.1 Return Code](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . 75 [4.2.6.2 Error Message](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . 76 [4.2.6.3 Error Processing Overview](#page-76-0) . . . . . . . . . . . . . . . 77

[4.2.6.4 Communication Errors and Handling of Communica-](#page-78-0)

[4.3 Compatibility Rules for Interface Version](#page-78-1) . . . . . . . . . . . . . . . . . . 79

[5 Configuration Parameters](#page-84-0) 85

[6 Protocol usage and guidelines](#page-85-0) 86

[A Change history of AUTOSAR traceable items](#page-87-0) 88

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-87-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-88-1)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-89-2)

7 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

[6.1 Choosing the transport protocol](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . 86 [6.2 Security Considerations for SOME/IP](#page-85-2) . . . . . . . . . . . . . . . . . . . . 86

[lease R24-11](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [A.1.1 Added Specification Items in R24-11](#page-87-2) . . . . . . . . . . . . . . . 88 [A.1.2 Changed Specification Items in R24-11](#page-87-3) . . . . . . . . . . . . . 88 [A.1.3 Deleted Specification Items in R24-11](#page-88-0) . . . . . . . . . . . . . . 89

[lease R23-11](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [A.2.1 Added Specification Items in R23-11](#page-88-2) . . . . . . . . . . . . . . . 89 [A.2.2 Changed Specification Items in R23-11](#page-89-0) . . . . . . . . . . . . . 90 [A.2.3 Deleted Specification Items in R23-11](#page-89-1) . . . . . . . . . . . . . . 90

[lease R22-11](#page-89-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [A.3.1 Added Specification Items in R22-11](#page-89-3) . . . . . . . . . . . . . . . 90 [A.3.2 Changed Specification Items in R22-11](#page-90-0) . . . . . . . . . . . . . 91 [A.3.3 Deleted Specification Items in R22-11](#page-90-1) . . . . . . . . . . . . . . 91

[\(SOME/IP-TP\)](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . 60

[tion Errors](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . 79

<span id="page-7-0"></span>**1 Introduction and overview**

<span id="page-7-1"></span>**1.1 Protocol purpose and objectives**

• Is scalable from tiny to large platforms

<span id="page-7-2"></span>**1.2 Applicability of the protocol**

<span id="page-7-3"></span>**1.2.1 Constraints and assumptions**

major design goals were as follows:

**(SOME/IP)"**.

shall not be used.

ECUs

to the application.

ble

This protocol specification specifies the format, message sequences and semantics of the AUTOSAR Protocol **"Scalable service-Oriented MiddlewarE over IP**

SOME/IP is an automotive/embedded communication protocol which supports remote procedure calls, event notifications and the underlying serialization/wire format. The only valid abbreviation is SOME/IP. Other abbreviations (e.g. Some/IP) are wrong and

SOME/IP was created as existing solutions were not compatible to automotive use cases as well as incompatible to the AUTOSAR Classic Platform architecture. The

• Fulfills the hard requirements regarding resource consumption of embedded

• Is compatible through as many use-cases and communication partners as possi-

• Compatible with AUTOSAR at least on the wire-format level; i.e., SOME/IP was introduced with minimal architecture changes in the AUTOSAR Classic Platform.

SOME/IP shall be implemented on different operating system (i.e., AUTOSAR, GENIVI/COVESA, and OSEK) and even embedded devices without operating system. SOME/IP shall be used for inter-ECU Client/Server Serialization. An implementation of SOME/IP allows AUTOSAR to parse the RPC PDUs and transport the parameters

The "Support for serialization of extensible data structs" has been introduced - which SOME/IP serializers based on AUTOSAR Foundation Standard 1.0.0 (AUTOSAR Classic Standard 4.3.0) as well as most non-AUTOSAR implementations cannot process.

8 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

• Provides the features required by automotive use-cases

To indicate this interoperability issue [\[PRS\\_SOMEIP\\_00220\]](#page-35-0) requires to increase the

major interface version of the respective serialized data.

There are no dependencides to AUTOSAR SWS modules.

**Specification of SOME/IP on wire-format (Serialization)**

• Rules that govern the RPC for SOME/IP

The SOME/IP PRS will describe the following two aspects of SOME/IP.

• How the different data types are serialized as per SOME/IP

**Specification of Protocol for Event and RPC-based communication**

In addition to this document, the PRS SOME/IP-SD [\[1\]](#page-91-0) describes the Service Discovery

9 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-8-0"></span>**1.3 Dependencies**

<span id="page-8-1"></span>**1.4 Document Structure**

• Structure of Header Format

and other functionalities of SOME/IP.

• Transport Protocol

[\[PRS\\_SOMEIP\\_00703\]](#page-19-0) [\[PRS\\_SOMEIP\\_00909\]](#page-72-1) [\[PRS\\_SOMEIP\\_00946\]](#page-85-3) [\[PRS\\_SOMEIP\\_00947\]](#page-86-0)

[\[PRS\\_SOMEIP\\_00053\]](#page-22-2) [\[PRS\\_SOMEIP\\_00758\]](#page-80-0) [\[PRS\\_SOMEIP\\_00937\]](#page-79-0) [\[PRS\\_SOMEIP\\_00938\]](#page-79-1)

[\[PRS\\_SOMEIP\\_00925\]](#page-70-1) [\[PRS\\_SOMEIP\\_00926\]](#page-70-2)

[\[PRS\\_SOMEIP\\_00171\]](#page-69-1) [\[PRS\\_SOMEIP\\_00382\]](#page-24-2)

[\[PRS\\_SOMEIP\\_00920\]](#page-67-1) [\[PRS\\_SOMEIP\\_00921\]](#page-68-1) [\[PRS\\_SOMEIP\\_00922\]](#page-68-0) [\[PRS\\_SOMEIP\\_00923\]](#page-68-2) [\[PRS\\_SOMEIP\\_00927\]](#page-69-3) [\[PRS\\_SOMEIP\\_00928\]](#page-69-4)

[\[PRS\\_SOMEIP\\_00055\]](#page-22-3) [\[PRS\\_SOMEIP\\_00058\]](#page-23-1) [\[PRS\\_SOMEIP\\_00187\]](#page-74-1) [\[PRS\\_SOMEIP\\_00188\]](#page-75-1) [\[PRS\\_SOMEIP\\_00189\]](#page-75-2) [\[PRS\\_SOMEIP\\_00190\]](#page-75-3) [\[PRS\\_SOMEIP\\_00191\]](#page-74-2) [\[PRS\\_SOMEIP\\_00195\]](#page-76-1) [\[PRS\\_SOMEIP\\_00537\]](#page-75-4) [\[PRS\\_SOMEIP\\_00539\]](#page-75-5) [\[PRS\\_SOMEIP\\_00576\]](#page-76-2) [\[PRS\\_SOMEIP\\_00614\]](#page-77-0) [\[PRS\\_SOMEIP\\_00701\]](#page-23-2) [\[PRS\\_SOMEIP\\_00757\]](#page-23-3) [\[PRS\\_SOMEIP\\_00901\]](#page-72-3) [\[PRS\\_SOMEIP\\_00902\]](#page-73-0) [\[PRS\\_SOMEIP\\_00903\]](#page-73-1) [\[PRS\\_SOMEIP\\_00904\]](#page-73-2) [\[PRS\\_SOMEIP\\_00905\]](#page-73-3) [\[PRS\\_SOMEIP\\_00910\]](#page-76-3)

[\[PRS\\_SOMEIP\\_00179\]](#page-71-2) [\[PRS\\_SOMEIP\\_00180\]](#page-71-3) [\[PRS\\_SOMEIP\\_00181\]](#page-71-4) [\[PRS\\_SOMEIP\\_00182\]](#page-72-4) [\[PRS\\_SOMEIP\\_00183\]](#page-72-2) [\[PRS\\_SOMEIP\\_00909\]](#page-72-1)

[\[PRS\\_SOMEIP\\_00137\]](#page-54-1) [\[PRS\\_SOMEIP\\_00139\]](#page-54-2) [\[PRS\\_SOMEIP\\_00140\]](#page-54-3) [\[PRS\\_SOMEIP\\_00141\]](#page-54-4) [\[PRS\\_SOMEIP\\_00142\]](#page-53-2) [\[PRS\\_SOMEIP\\_00154\]](#page-56-0) [\[PRS\\_SOMEIP\\_00160\]](#page-56-1) [\[PRS\\_SOMEIP\\_00378\]](#page-84-1) [\[PRS\\_SOMEIP\\_00379\]](#page-66-0) [\[PRS\\_SOMEIP\\_00382\]](#page-24-2) [\[PRS\\_SOMEIP\\_00535\]](#page-53-3) [\[PRS\\_SOMEIP\\_00706\]](#page-55-2) [\[PRS\\_SOMEIP\\_00707\]](#page-55-3) [\[PRS\\_SOMEIP\\_00708\]](#page-56-2) [\[PRS\\_SOMEIP\\_00709\]](#page-56-3) [\[PRS\\_SOMEIP\\_00710\]](#page-56-4) [\[PRS\\_SOMEIP\\_00711\]](#page-56-5) [\[PRS\\_SOMEIP\\_00720\]](#page-59-1) [\[PRS\\_SOMEIP\\_00721\]](#page-59-2) [\[PRS\\_SOMEIP\\_00722\]](#page-59-3) [\[PRS\\_SOMEIP\\_00723\]](#page-60-0) [\[PRS\\_SOMEIP\\_00724\]](#page-60-1) [\[PRS\\_SOMEIP\\_00725\]](#page-61-0) [\[PRS\\_SOMEIP\\_00726\]](#page-61-1) [\[PRS\\_SOMEIP\\_00727\]](#page-61-2) [\[PRS\\_SOMEIP\\_00728\]](#page-61-3) [\[PRS\\_SOMEIP\\_00729\]](#page-61-4) [\[PRS\\_SOMEIP\\_00730\]](#page-61-5) [\[PRS\\_SOMEIP\\_00731\]](#page-62-0) [\[PRS\\_SOMEIP\\_00732\]](#page-64-0) [\[PRS\\_SOMEIP\\_00733\]](#page-64-1) [\[PRS\\_SOMEIP\\_00734\]](#page-64-2) [\[PRS\\_SOMEIP\\_00735\]](#page-64-3) [\[PRS\\_SOMEIP\\_00736\]](#page-65-0) [\[PRS\\_SOMEIP\\_00738\]](#page-65-1) [\[PRS\\_SOMEIP\\_00740\]](#page-65-2) [\[PRS\\_SOMEIP\\_00741\]](#page-65-3) [\[PRS\\_SOMEIP\\_00742\]](#page-65-4) [\[PRS\\_SOMEIP\\_00743\]](#page-65-5) [\[PRS\\_SOMEIP\\_00744\]](#page-65-6) [\[PRS\\_SOMEIP\\_00745\]](#page-66-1) [\[PRS\\_SOMEIP\\_00746\]](#page-66-2) [\[PRS\\_SOMEIP\\_00747\]](#page-66-3) [\[PRS\\_SOMEIP\\_00749\]](#page-66-4) [\[PRS\\_SOMEIP\\_00750\]](#page-66-5) [\[PRS\\_SOMEIP\\_00751\]](#page-67-2) [\[PRS\\_SOMEIP\\_00752\]](#page-67-3) [\[PRS\\_SOMEIP\\_00753\]](#page-67-4) [\[PRS\\_SOMEIP\\_00754\]](#page-67-5) [\[PRS\\_SOMEIP\\_00940\]](#page-54-5) [\[PRS\\_SOMEIP\\_00942\]](#page-55-0) [\[PRS\\_SOMEIP\\_00943\]](#page-55-4)

[\[PRS\\_SOMEIP\\_00183\]](#page-72-2)

[\[PRS\\_SOMEIP\\_00924\]](#page-69-2)

<span id="page-9-0"></span>**2 Protocol Requirements**

<span id="page-9-1"></span>**2.1 Requirements Traceability**

<span id="page-9-2"></span>**[RS\_SOMEIP\_00002]** SOME/IP protocol shall provide

<span id="page-9-3"></span>**[RS\_SOMEIP\_00003]** SOME/IP protocol shall provide

<span id="page-9-10"></span>**[RS\_SOMEIP\_00005]** SOME/IP protocol shall support

<span id="page-9-5"></span>**[RS\_SOMEIP\_00006]** SOME/IP protocol shall support

<span id="page-9-7"></span>**[RS\_SOMEIP\_00007]** SOME/IP protocol shall support

<span id="page-9-4"></span>**[RS\_SOMEIP\_00008]** SOME/IP protocol shall support error

<span id="page-9-9"></span>**[RS\_SOMEIP\_00009]** SOME/IP protocol shall support field communication

underneath

<span id="page-9-6"></span>**[RS\_SOMEIP\_00010]** SOME/IP protocol shall support

**Requirement Description Satisfied by**

service interface

communication

<span id="page-9-8"></span>**[RS\_SOMEIP\_00004]** SOME/IP protocol shall support event communication

service-based communication

support of multiple versions of a

different strategies for event

uni-directional RPC communication

bi-directional RPC communication

handling of RPC communication

different transport protocols

5

10 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

4

[\[PRS\\_SOMEIP\\_00722\]](#page-59-3)

[\[PRS\\_SOMEIP\\_00936\]](#page-21-3)

[\[PRS\\_SOMEIP\\_00910\]](#page-76-3)

[\[PRS\\_SOMEIP\\_00163\]](#page-58-0)

[\[PRS\\_SOMEIP\\_00755\]](#page-17-3)

[\[PRS\\_SOMEIP\\_00366\]](#page-18-3)

[\[PRS\\_SOMEIP\\_00034\]](#page-17-4)

[\[PRS\\_SOMEIP\\_00034\]](#page-17-4)

[\[PRS\\_SOMEIP\\_00034\]](#page-17-4)

[\[PRS\\_SOMEIP\\_00703\]](#page-19-0)

[\[PRS\\_SOMEIP\\_00759\]](#page-24-4)

[\[PRS\\_SOMEIP\\_00941\]](#page-16-0)

5

11 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

[\[PRS\\_SOMEIP\\_00521\]](#page-20-0) [\[PRS\\_SOMEIP\\_00533\]](#page-20-1) [\[PRS\\_SOMEIP\\_00720\]](#page-59-1) [\[PRS\\_SOMEIP\\_00721\]](#page-59-2) [\[PRS\\_SOMEIP\\_00739\]](#page-21-0) [\[PRS\\_SOMEIP\\_00935\]](#page-21-2)

[\[PRS\\_SOMEIP\\_00195\]](#page-76-1) [\[PRS\\_SOMEIP\\_00378\]](#page-84-1) [\[PRS\\_SOMEIP\\_00576\]](#page-76-2) [\[PRS\\_SOMEIP\\_00614\]](#page-77-0)

[\[PRS\\_SOMEIP\\_00138\]](#page-53-4) [\[PRS\\_SOMEIP\\_00162\]](#page-58-2)

[\[PRS\\_SOMEIP\\_00245\]](#page-17-0) [\[PRS\\_SOMEIP\\_00366\]](#page-18-3)

[\[PRS\\_SOMEIP\\_00365\]](#page-18-4) [\[PRS\\_SOMEIP\\_00366\]](#page-18-3)

[\[PRS\\_SOMEIP\\_00191\]](#page-74-2) [\[PRS\\_SOMEIP\\_00907\]](#page-47-0)

[\[PRS\\_SOMEIP\\_00043\]](#page-18-0) [\[PRS\\_SOMEIP\\_00044\]](#page-19-1) [\[PRS\\_SOMEIP\\_00532\]](#page-20-2) [\[PRS\\_SOMEIP\\_00702\]](#page-19-2)

[\[PRS\\_SOMEIP\\_00368\]](#page-24-3) [\[PRS\\_SOMEIP\\_00369\]](#page-25-1)

[\[PRS\\_SOMEIP\\_00030\]](#page-15-4) [\[PRS\\_SOMEIP\\_00031\]](#page-17-5) [\[PRS\\_SOMEIP\\_00034\]](#page-17-4) [\[PRS\\_SOMEIP\\_00042\]](#page-18-5) [\[PRS\\_SOMEIP\\_00043\]](#page-18-0) [\[PRS\\_SOMEIP\\_00046\]](#page-19-3) [\[PRS\\_SOMEIP\\_00050\]](#page-21-4) [\[PRS\\_SOMEIP\\_00051\]](#page-22-4) [\[PRS\\_SOMEIP\\_00052\]](#page-21-5) [\[PRS\\_SOMEIP\\_00053\]](#page-22-2) [\[PRS\\_SOMEIP\\_00055\]](#page-22-3) [\[PRS\\_SOMEIP\\_00058\]](#page-23-1) [\[PRS\\_SOMEIP\\_00141\]](#page-54-4) [\[PRS\\_SOMEIP\\_00245\]](#page-17-0) [\[PRS\\_SOMEIP\\_00365\]](#page-18-4) [\[PRS\\_SOMEIP\\_00366\]](#page-18-3) [\[PRS\\_SOMEIP\\_00367\]](#page-23-4) [\[PRS\\_SOMEIP\\_00521\]](#page-20-0) [\[PRS\\_SOMEIP\\_00532\]](#page-20-2) [\[PRS\\_SOMEIP\\_00533\]](#page-20-1) [\[PRS\\_SOMEIP\\_00701\]](#page-23-2) [\[PRS\\_SOMEIP\\_00702\]](#page-19-2) [\[PRS\\_SOMEIP\\_00703\]](#page-19-0) [\[PRS\\_SOMEIP\\_00704\]](#page-19-4) [\[PRS\\_SOMEIP\\_00723\]](#page-60-0) [\[PRS\\_SOMEIP\\_00724\]](#page-60-1) [\[PRS\\_SOMEIP\\_00725\]](#page-61-0) [\[PRS\\_SOMEIP\\_00726\]](#page-61-1) [\[PRS\\_SOMEIP\\_00727\]](#page-61-2) [\[PRS\\_SOMEIP\\_00728\]](#page-61-3) [\[PRS\\_SOMEIP\\_00739\]](#page-21-0) [\[PRS\\_SOMEIP\\_00755\]](#page-17-3) [\[PRS\\_SOMEIP\\_00757\]](#page-23-3) [\[PRS\\_SOMEIP\\_00931\]](#page-60-2) [\[PRS\\_SOMEIP\\_00932\]](#page-20-3) [\[PRS\\_SOMEIP\\_00933\]](#page-20-4) [\[PRS\\_SOMEIP\\_00934\]](#page-20-5) [\[PRS\\_SOMEIP\\_00935\]](#page-21-2) [\[PRS\\_SOMEIP\\_00936\]](#page-21-3) [\[PRS\\_SOMEIP\\_00940\]](#page-54-5)

**Requirement Description Satisfied by**

session handling

receiver side

messages of different lengths

handling of protocol errors on

multiple instances of a service

combining multiple RPC methods, events and fields in one service

grouping events into eventgroups

methods of services using unique

events of services using unique

groups of services using unique

identification of callers of an RPC

endianness of header and payload

grouping fields in eventgroups

<span id="page-10-12"></span>**[RS\_SOMEIP\_00011]** SOME/IP protocol shall support

<span id="page-10-8"></span>**[RS\_SOMEIP\_00012]** SOME/IP protocol shall support

<span id="page-10-13"></span>**[RS\_SOMEIP\_00014]** SOME/IP protocol shall support

<span id="page-10-11"></span>**[RS\_SOMEIP\_00015]** SOME/IP protocol shall support

<span id="page-10-4"></span>**[RS\_SOMEIP\_00016]** SOME/IP protocol shall support

<span id="page-10-5"></span>**[RS\_SOMEIP\_00017]** SOME/IP protocol shall support

<span id="page-10-6"></span>**[RS\_SOMEIP\_00018]** SOME/IP protocol shall support

<span id="page-10-2"></span>**[RS\_SOMEIP\_00022]** SOME/IP protocol shall identify

<span id="page-10-10"></span>**[RS\_SOMEIP\_00024]** SOME/IP protocol shall define

<span id="page-10-1"></span>**[RS\_SOMEIP\_00021]** SOME/IP protocol shall identify RPC

identifiers

identifiers

<span id="page-10-3"></span>**[RS\_SOMEIP\_00023]** SOME/IP protocol shall identify event

identifiers

<span id="page-10-7"></span>**[RS\_SOMEIP\_00025]** SOME/IP protocol shall support the

<span id="page-10-9"></span>**[RS\_SOMEIP\_00026]** SOME/IP protocol shall define the

<span id="page-10-0"></span>**[RS\_SOMEIP\_00027]** SOME/IP protocol shall define the

reserved identifiers

using unique identifiers

header layout of messages

[\[PRS\\_SOMEIP\\_00101\]](#page-42-0) [\[PRS\\_SOMEIP\\_00130\]](#page-47-1) [\[PRS\\_SOMEIP\\_00210\]](#page-34-1) [\[PRS\\_SOMEIP\\_00211\]](#page-34-2) [\[PRS\\_SOMEIP\\_00212\]](#page-32-0) [\[PRS\\_SOMEIP\\_00213\]](#page-32-1) [\[PRS\\_SOMEIP\\_00214\]](#page-32-2) [\[PRS\\_SOMEIP\\_00216\]](#page-35-1) [\[PRS\\_SOMEIP\\_00220\]](#page-35-0) [\[PRS\\_SOMEIP\\_00569\]](#page-27-1) [\[PRS\\_SOMEIP\\_00611\]](#page-25-2) [\[PRS\\_SOMEIP\\_00612\]](#page-27-2) [\[PRS\\_SOMEIP\\_00613\]](#page-27-3) [\[PRS\\_SOMEIP\\_00712\]](#page-29-1) [\[PRS\\_SOMEIP\\_00921\]](#page-68-1) [\[PRS\\_SOMEIP\\_00923\]](#page-68-2)

[\[PRS\\_SOMEIP\\_00222\]](#page-34-3) [\[PRS\\_SOMEIP\\_00569\]](#page-27-1) [\[PRS\\_SOMEIP\\_00611\]](#page-25-2) [\[PRS\\_SOMEIP\\_00612\]](#page-27-2) [\[PRS\\_SOMEIP\\_00613\]](#page-27-3) [\[PRS\\_SOMEIP\\_00730\]](#page-61-5)

[\[PRS\\_SOMEIP\\_00065\]](#page-27-4) [\[PRS\\_SOMEIP\\_00300\]](#page-45-0) [\[PRS\\_SOMEIP\\_00615\]](#page-28-1) [\[PRS\\_SOMEIP\\_00705\]](#page-45-3)

[\[PRS\\_SOMEIP\\_00065\]](#page-27-4) [\[PRS\\_SOMEIP\\_00615\]](#page-28-1)

[\[PRS\\_SOMEIP\\_00065\]](#page-27-4) [\[PRS\\_SOMEIP\\_00615\]](#page-28-1)

[\[PRS\\_SOMEIP\\_00077\]](#page-28-2) [\[PRS\\_SOMEIP\\_00079\]](#page-28-3) [\[PRS\\_SOMEIP\\_00300\]](#page-45-0) [\[PRS\\_SOMEIP\\_00370\]](#page-28-4) [\[PRS\\_SOMEIP\\_00371\]](#page-49-1) [\[PRS\\_SOMEIP\\_00705\]](#page-45-3) [\[PRS\\_SOMEIP\\_00712\]](#page-29-1) [\[PRS\\_SOMEIP\\_00900\]](#page-49-2)

[\[PRS\\_SOMEIP\\_00118\]](#page-46-1) [\[PRS\\_SOMEIP\\_00119\]](#page-46-2) [\[PRS\\_SOMEIP\\_00121\]](#page-46-3) [\[PRS\\_SOMEIP\\_00122\]](#page-47-2) [\[PRS\\_SOMEIP\\_00123\]](#page-47-3) [\[PRS\\_SOMEIP\\_00126\]](#page-46-4) [\[PRS\\_SOMEIP\\_00127\]](#page-47-4) [\[PRS\\_SOMEIP\\_00129\]](#page-47-5) [\[PRS\\_SOMEIP\\_00130\]](#page-47-1) [\[PRS\\_SOMEIP\\_00906\]](#page-47-6) [\[PRS\\_SOMEIP\\_00907\]](#page-47-0) [\[PRS\\_SOMEIP\\_00915\]](#page-52-3)

[\[PRS\\_SOMEIP\\_00099\]](#page-41-1) [\[PRS\\_SOMEIP\\_00101\]](#page-42-0)

[\[PRS\\_SOMEIP\\_00099\]](#page-41-1) [\[PRS\\_SOMEIP\\_00101\]](#page-42-0) [\[PRS\\_SOMEIP\\_00381\]](#page-52-4) [\[PRS\\_SOMEIP\\_00917\]](#page-51-1)

[\[PRS\\_SOMEIP\\_00107\]](#page-43-0) [\[PRS\\_SOMEIP\\_00114\]](#page-45-4) [\[PRS\\_SOMEIP\\_00375\]](#page-43-1) [\[PRS\\_SOMEIP\\_00376\]](#page-43-2) [\[PRS\\_SOMEIP\\_00377\]](#page-43-3) [\[PRS\\_SOMEIP\\_00919\]](#page-52-5)

[\[PRS\\_SOMEIP\\_00084\]](#page-39-1) [\[PRS\\_SOMEIP\\_00085\]](#page-39-2) [\[PRS\\_SOMEIP\\_00086\]](#page-39-3) [\[PRS\\_SOMEIP\\_00087\]](#page-39-4) [\[PRS\\_SOMEIP\\_00372\]](#page-38-1) [\[PRS\\_SOMEIP\\_00373\]](#page-39-5) [\[PRS\\_SOMEIP\\_00374\]](#page-39-0) [\[PRS\\_SOMEIP\\_00760\]](#page-39-6) [\[PRS\\_SOMEIP\\_00911\]](#page-50-1) [\[PRS\\_SOMEIP\\_00912\]](#page-50-2) [\[PRS\\_SOMEIP\\_00913\]](#page-50-3) [\[PRS\\_SOMEIP\\_00948\]](#page-38-2)

[\[PRS\\_SOMEIP\\_00089\]](#page-40-0) [\[PRS\\_SOMEIP\\_00090\]](#page-40-1) [\[PRS\\_SOMEIP\\_00091\]](#page-40-2) [\[PRS\\_SOMEIP\\_00092\]](#page-40-3) [\[PRS\\_SOMEIP\\_00093\]](#page-40-4) [\[PRS\\_SOMEIP\\_00094\]](#page-40-5) [\[PRS\\_SOMEIP\\_00095\]](#page-40-6) [\[PRS\\_SOMEIP\\_00914\]](#page-51-2)

[\[PRS\\_SOMEIP\\_00042\]](#page-18-5) [\[PRS\\_SOMEIP\\_00079\]](#page-28-3) [\[PRS\\_SOMEIP\\_00094\]](#page-40-5) [\[PRS\\_SOMEIP\\_00208\]](#page-32-3) [\[PRS\\_SOMEIP\\_00221\]](#page-32-4) [\[PRS\\_SOMEIP\\_00370\]](#page-28-4)

[\[PRS\\_SOMEIP\\_00050\]](#page-21-4) [\[PRS\\_SOMEIP\\_00051\]](#page-22-4)

[\[PRS\\_SOMEIP\\_00916\]](#page-53-5)

[\[PRS\\_SOMEIP\\_00944\]](#page-41-2)

[\[PRS\\_SOMEIP\\_00945\]](#page-45-5)

[\[PRS\\_SOMEIP\\_00945\]](#page-45-5)

[\[PRS\\_SOMEIP\\_00052\]](#page-21-5)

4

**Requirement Description Satisfied by**

serialization algorithm for data

data in the payload are aligned

transporting integer data types

transporting boolean data type

transporting float data types

transporting union data types

transporting one-dimensional and multi-dimensional array data types

transporting array data types with a

transporting array data types with

transporting string types with a fixed

transporting string data types with

providing the length of a serialized data element in the payload

support of multiple versions of the

5

12 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

transporting structured data types

<span id="page-11-2"></span>**[RS\_SOMEIP\_00028]** SOME/IP protocol shall specify the

<span id="page-11-3"></span>**[RS\_SOMEIP\_00029]** SOME/IP protocol shall specify how

<span id="page-11-4"></span>**[RS\_SOMEIP\_00030]** SOME/IP protocol shall support

<span id="page-11-5"></span>**[RS\_SOMEIP\_00031]** SOME/IP protocol shall support

<span id="page-11-6"></span>**[RS\_SOMEIP\_00032]** SOME/IP protocol shall support

<span id="page-11-7"></span>**[RS\_SOMEIP\_00033]** SOME/IP protocol shall support

<span id="page-11-13"></span>**[RS\_SOMEIP\_00034]** SOME/IP protocol shall support

<span id="page-11-11"></span>**[RS\_SOMEIP\_00035]** SOME/IP protocol shall support

<span id="page-11-10"></span>**[RS\_SOMEIP\_00036]** SOME/IP protocol shall support

<span id="page-11-12"></span>**[RS\_SOMEIP\_00037]** SOME/IP protocol shall support

<span id="page-11-8"></span>**[RS\_SOMEIP\_00038]** SOME/IP protocol shall support

<span id="page-11-9"></span>**[RS\_SOMEIP\_00039]** SOME/IP protocol shall support

<span id="page-11-0"></span>**[RS\_SOMEIP\_00040]** SOME/IP protocol shall support

<span id="page-11-1"></span>**[RS\_SOMEIP\_00041]** SOME/IP protocol shall provide

protocol

length

fixed length

flexible length

flexible length

4

**Table 2.1: Requirements Tracing**

13 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

[\[PRS\\_SOMEIP\\_00930\]](#page-70-3)

[\[PRS\\_SOMEIP\\_00380\]](#page-50-4)

[\[PRS\\_SOMEIP\\_00201\]](#page-29-2) [\[PRS\\_SOMEIP\\_00202\]](#page-30-0) [\[PRS\\_SOMEIP\\_00203\]](#page-30-1) [\[PRS\\_SOMEIP\\_00204\]](#page-30-2) [\[PRS\\_SOMEIP\\_00205\]](#page-31-0) [\[PRS\\_SOMEIP\\_00206\]](#page-31-1) [\[PRS\\_SOMEIP\\_00208\]](#page-32-3) [\[PRS\\_SOMEIP\\_00210\]](#page-34-1) [\[PRS\\_SOMEIP\\_00211\]](#page-34-2) [\[PRS\\_SOMEIP\\_00212\]](#page-32-0) [\[PRS\\_SOMEIP\\_00213\]](#page-32-1) [\[PRS\\_SOMEIP\\_00214\]](#page-32-2) [\[PRS\\_SOMEIP\\_00216\]](#page-35-1) [\[PRS\\_SOMEIP\\_00217\]](#page-49-3) [\[PRS\\_SOMEIP\\_00220\]](#page-35-0) [\[PRS\\_SOMEIP\\_00221\]](#page-32-4) [\[PRS\\_SOMEIP\\_00222\]](#page-34-3) [\[PRS\\_SOMEIP\\_00223\]](#page-49-4) [\[PRS\\_SOMEIP\\_00224\]](#page-33-0) [\[PRS\\_SOMEIP\\_00225\]](#page-32-5) [\[PRS\\_SOMEIP\\_00226\]](#page-33-1) [\[PRS\\_SOMEIP\\_00227\]](#page-33-2) [\[PRS\\_SOMEIP\\_00228\]](#page-33-3) [\[PRS\\_SOMEIP\\_00229\]](#page-33-4) [\[PRS\\_SOMEIP\\_00230\]](#page-29-3) [\[PRS\\_SOMEIP\\_00231\]](#page-30-3) [\[PRS\\_SOMEIP\\_00241\]](#page-34-0) [\[PRS\\_SOMEIP\\_00242\]](#page-34-4) [\[PRS\\_SOMEIP\\_00243\]](#page-35-2) [\[PRS\\_SOMEIP\\_00244\]](#page-35-3)

[\[PRS\\_SOMEIP\\_00367\]](#page-23-4) [\[PRS\\_SOMEIP\\_00729\]](#page-61-4) [\[PRS\\_SOMEIP\\_00730\]](#page-61-5) [\[PRS\\_SOMEIP\\_00731\]](#page-62-0) [\[PRS\\_SOMEIP\\_00732\]](#page-64-0) [\[PRS\\_SOMEIP\\_00733\]](#page-64-1) [\[PRS\\_SOMEIP\\_00734\]](#page-64-2) [\[PRS\\_SOMEIP\\_00735\]](#page-64-3) [\[PRS\\_SOMEIP\\_00736\]](#page-65-0) [\[PRS\\_SOMEIP\\_00738\]](#page-65-1) [\[PRS\\_SOMEIP\\_00740\]](#page-65-2) [\[PRS\\_SOMEIP\\_00741\]](#page-65-3) [\[PRS\\_SOMEIP\\_00742\]](#page-65-4) [\[PRS\\_SOMEIP\\_00743\]](#page-65-5) [\[PRS\\_SOMEIP\\_00744\]](#page-65-6) [\[PRS\\_SOMEIP\\_00745\]](#page-66-1) [\[PRS\\_SOMEIP\\_00746\]](#page-66-2) [\[PRS\\_SOMEIP\\_00747\]](#page-66-3) [\[PRS\\_SOMEIP\\_00749\]](#page-66-4) [\[PRS\\_SOMEIP\\_00750\]](#page-66-5) [\[PRS\\_SOMEIP\\_00751\]](#page-67-2) [\[PRS\\_SOMEIP\\_00752\]](#page-67-3) [\[PRS\\_SOMEIP\\_00753\]](#page-67-4) [\[PRS\\_SOMEIP\\_00754\]](#page-67-5)

**Requirement Description Satisfied by**

communication

unicast and multicast based event

serialization of extensible data structs

support for segmented transmission

<span id="page-12-2"></span>**[RS\_SOMEIP\_00042]** SOME/IP protocol shall support

<span id="page-12-1"></span>**[RS\_SOMEIP\_00050]** SOME/IP protocol shall support

<span id="page-12-0"></span>**[RS\_SOMEIP\_00051]** SOME/IP protocol shall provide

of large data

<span id="page-13-0"></span>**3 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

Byte Order Mark

Event

Request/Response communica-

non-extensible (standard) struct

TLV Tag Length Value

extensible struct

specification that are not included in the [\[2,](#page-91-1) AUTOSAR glossary].

voked.

messages

tion a RPC that consists of request and response

Notification Event An event message of the notifier of a field.

Request a message of the client to the server invoking a method

method invocation

the consumers.

The glossary below includes acronyms and abbreviations relevant to the SOME/IP

Method A method, procedure, function, or subroutine that is called/in-

Parameters input, output, or input/output arguments of a method or an event Remote Procedure Call (RPC) A method call from one ECU to another that is transmitted using

Response a message of the server to the client transporting results of a

Field A field does represent a status and thus has an valid value at all

Service A logical combination of zero or more methods, zero or more events, and zero or more fields. Service Interface the formal specification of the service including its methods,

Eventgroup A logical grouping of events and notification events of fields inside

Service Instance Implementation of a service, which can exist more than once in

Server The ECU offering a service instance shall be called server in the context of this service instance. Client The ECU using the service instance of a server shall be called

Fire and Forget Requests without response message are called fire&forget. User Datagram Protocol A standard network protocol using a simple connectionless com-

members are possible.

14 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

Union A data structure that dynamically assumes different data types.

optional members are not possible.

munication model.

a service in order to allow subscription

the vehicle and more than once on an ECU

client in the context of this service instance.

A struct which is serialized without tags. At most, new members can be added in a compatible way at the end of the struct and

A struct which is serialized with tags. New members can be added in a compatible way at arbitrary positions and optional

Getter A Request/Response call that allows read access to a field. Setter A Request/Response call that allows write access to a field. Notifier Sends out event message with the fields value on change, on

events, and fields

The byte order mark (BOM) is a Unicode character, U+FEFF byte order mark (BOM), whose appearance as a magic number at the start of a text stream is used to indicate the used encoding.

A uni-directional data transmission that is only invoked on changes or cyclically and is sent from the producer of data to

times on which getter, setter and notifier act upon.

epsilon change, or cyclically based on configuration.

**Abbreviation / Acronym: Description:**

**Table 3.1: Acronyms and Abbreviations**

15 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-15-0"></span>**4 Protocol specification**

are executed on provider side.

the value

subscription.

in-vehicle network.

<span id="page-15-2"></span>**4.1.1 Limitation**

<span id="page-15-3"></span>**4.1.2 Header**

<span id="page-15-4"></span>**[PRS\_SOMEIP\_00030]**

*Upstream requirements:* [RS\\_SOMEIP\\_00027](#page-10-0)

dThe structure of header layout shall consist of

• Message ID (Service ID/Method ID) [32 Bits]

on provider side

scriber.

SOME/IP provides service oriented communication over a network. It is based on service definitions that list the functionality that the service provides. A service can

Events provide data that are sent cyclically or on change from the provider to the sub-

Methods provide the possibility to the subscriber to issue remote procedure calls which

• a notifier which sends data from the provider to the subscribers on change, on

• a getter which can be called by the subscriber to explicitly query the provider for

• a setter which can be called by the subscriber when it wants to change the value

The major difference between the notifier of a field and an event is that events are only sent on change, the notifier of a field additionally sends the data directly after

Serialization describes the way data is represented in protocol data units (PDUs) as payload of either UDP or TCP messages, transported over an IP-based automotive

<span id="page-15-1"></span>**4.1 Specification of SOME/IP Message Format (Serialization)**

Reordering of out-of-order segments of a SOME/IP message is not supported.

16 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

consist of combinations of zero or multiple events, methods and fields.

Fields are combinations of one or more of the following three

epsilon change, or cyclically based on configuration.

• Length [32 Bits]

• Protocol Version [8Bits]

• Interface Version [8 Bits]

• Message Type [8 Bits]

• Return Code [8 Bits]

<span id="page-16-0"></span>**[PRS\_SOMEIP\_00941]**

and Payload.c

c

• Request ID (Client ID/Session ID) [32 Bits]

[\[PRS\\_SOMEIP\\_00030\]](#page-15-4) is shown in [Table](#page-0-0) [4.1.](#page-0-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00027](#page-10-0)

[\[PRS\\_SOMEIP\\_00941\]](#page-16-0) ss shown in the Table [4.2.](#page-0-0)

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 Message ID (Service ID / Method ID) [32 Bit] Length [32 Bit] Request ID (Client ID / Session ID) [32 Bit] Protocol Version [8 Bit] Interface version [8 Bit] Message Type [8 Bit] Return Code [8 Bit] Payload [variable size] **Table 4.1: SOME/IP Header Format**

dIn case of E2E communication protection being applied, the E2E header is placed after Return Code, depending on the chosen Offset value for the E2E header. The default Offset value is 64 bit, which puts the E2E header exactly between Return Code

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 Message ID (Service ID / Method ID) [32 Bit] Length [32 Bit] Request ID (Client ID / Session ID) [32 Bit] Protocol Version [8 Bit] Interface version [8 Bit] Message Type [8 Bit] Return Code [8 Bit] E2E Header (variable size/ Dependent on selected E2E profile] Payload [variable size] **Table 4.2: SOME/IP Header and E2E header Format**

17 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-17-5"></span>**[PRS\_SOMEIP\_00031]**

are transmitted first.c

<span id="page-17-1"></span>**4.1.2.1 Message ID [32 Bit]**

• or to identify an event.

<span id="page-17-2"></span>**4.1.2.2 Method ID [16 Bit]**

<span id="page-17-0"></span>**[PRS\_SOMEIP\_00245]**

(to distinguish up to 2

up to 2

d

<span id="page-17-4"></span>**[PRS\_SOMEIP\_00034]**

c

*Upstream requirements:* [RS\\_SOMEIP\\_00027](#page-10-0)

dFor interoperability reasons the header layout shall be identical for all implementations of SOME/IP. The fields are presented in transmission order i.e. the fields on the top left

*Upstream requirements:* [RS\\_SOMEIP\\_00021,](#page-10-1) [RS\\_SOMEIP\\_00022,](#page-10-2) [RS\\_SOMEIP\\_00023,](#page-10-3) [RS\\_-](#page-10-0)

**Note:** The assignment of the Message ID is up to the user / system designer. However,

dThe Message ID header field shall be structured into a 16 Bit Service ID header field

**Note:** It is common practise and recommended to split the ID space of the Method ID between Methods and Events/Notifications. Methods would be in the range 0x0000- 0x7FFF (first bit of Method-ID is 0) and Events/Notifications would use the range

18 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

Message ID header field is illustrated as shown in [\[PRS\\_SOMEIP\\_00755\]](#page-17-3).c

<sup>16</sup> service elements (namely methods and/or events). This structuring of the

<sup>16</sup> services) and a 16 bit Method ID header field to distinguish

the Message ID is assumed be unique for the whole system (i.e. the vehicle).

[SOMEIP\\_00027](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00016,](#page-10-4) [RS\\_SOMEIP\\_00027](#page-10-0)

0x8000-0x8FFF (first bit of the Method-ID is 1).

<span id="page-17-3"></span>**[PRS\_SOMEIP\_00755] Message ID header field**

*Upstream requirements:* [RS\\_SOMEIP\\_00016,](#page-10-4) [RS\\_SOMEIP\\_00027](#page-10-0)

• the RPC call to a method of an application

dThe Message ID shall be a 32 Bit identifier that is used to identify

Service ID [16 Bit] Method ID [16

Eventgroup is a logical grouping of events and notification events of fields inside a

*Upstream requirements:* [RS\\_SOMEIP\\_00027,](#page-10-0) [RS\\_SOMEIP\\_00016,](#page-10-4) [RS\\_SOMEIP\\_00017,](#page-10-5) [RS\\_-](#page-10-6)

dEvents as well as field notifiers shall be mapped to at least one SOME/IP Eventgroup.c

dLength field shall contain the length in Byte starting from Request ID/Client ID until

The Request ID allows a server and client to differentiate multiple parallel uses of the

dThe Request ID shall be unique for a request-response pair to differentiate between

19 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

c

service in order to allow subscription.

*Upstream requirements:* [RS\\_SOMEIP\\_00027,](#page-10-0) [RS\\_SOMEIP\\_00017](#page-10-5)

dA SOME/IP Eventgroup shall at least contain one event.c

[SOMEIP\\_00018](#page-10-6)

*Upstream requirements:* [RS\\_SOMEIP\\_00027,](#page-10-0) [RS\\_SOMEIP\\_00040](#page-11-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00025,](#page-10-7) [RS\\_SOMEIP\\_00027](#page-10-0)

<span id="page-18-4"></span>**[PRS\_SOMEIP\_00365]**

<span id="page-18-3"></span>**[PRS\_SOMEIP\_00366]**

<span id="page-18-1"></span>**4.1.2.3 Length [32 Bit]**

<span id="page-18-5"></span>**[PRS\_SOMEIP\_00042]**

the end of the SOME/IP message.c

<span id="page-18-2"></span>**4.1.2.4 Request ID [32 Bit]**

same method, getter or setter.

multiple calls of the same method.c

<span id="page-18-0"></span>**[PRS\_SOMEIP\_00043]**

Bit]

<span id="page-19-4"></span>**[PRS\_SOMEIP\_00704]**

request outstanding.

<span id="page-19-1"></span>**[PRS\_SOMEIP\_00044]**

arrive anymore (timeout).c

**Structure of the Request ID**

<span id="page-19-3"></span>**[PRS\_SOMEIP\_00046] Request ID**

*Upstream requirements:* [RS\\_SOMEIP\\_00027](#page-10-0)

**Note:**

d

c

**Note:**

<span id="page-19-2"></span>**[PRS\_SOMEIP\_00702]**

<span id="page-19-0"></span>**[PRS\_SOMEIP\_00703]**

*Upstream requirements:* [RS\\_SOMEIP\\_00027](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00025](#page-10-7)

the request to the response message.c

dWhen generating a response message, the provider shall copy the Request ID from

This allows the client to map a response to the issued request even with more than one

dRequest IDs must not be reused until the response has arrived or is not expected to

Client ID [16 Bits] Session ID [16 Bits]

because he just copies the complete Request-ID in the response.

*Upstream requirements:* [RS\\_SOMEIP\\_00025,](#page-10-7) [RS\\_SOMEIP\\_00027](#page-10-0)

or requests originating from the same sender from each other.c

This means that the implementer of an ECU can define the Client-IDs as required by his implementation and the provider does not need to know this layout or definitions

dThe Client ID is the unique identifier for the calling client inside the ECU. The Client ID allows an ECU to differentiate calls from multiple clients to the same method.c

dThe Session ID is a unique identifier that allows to distinguish sequential messages

20 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

*Upstream requirements:* [RS\\_SOMEIP\\_00002,](#page-9-2) [RS\\_SOMEIP\\_00025,](#page-10-7) [RS\\_SOMEIP\\_00027](#page-10-0)

<span id="page-20-2"></span>**[PRS\_SOMEIP\_00532]**

Client ID Prefix [8 Bits]

<span id="page-20-3"></span>**[PRS\_SOMEIP\_00932]**

<span id="page-20-4"></span>**[PRS\_SOMEIP\_00933]**

range [0x1, 0xFFFF].c

<span id="page-20-5"></span>**[PRS\_SOMEIP\_00934]**

<span id="page-20-1"></span>**[PRS\_SOMEIP\_00533]**

<span id="page-20-0"></span>**[PRS\_SOMEIP\_00521]**

*Upstream requirements:* [RS\\_SOMEIP\\_00027](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00027](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00027](#page-10-0)

should be incremented after each call.c

in separate specification items (e.g., [\[PRS\\_SOMEIP\\_00533\]](#page-20-1)).c

*Upstream requirements:* [RS\\_SOMEIP\\_00012,](#page-10-8) [RS\\_SOMEIP\\_00027](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00012,](#page-10-8) [RS\\_SOMEIP\\_00027](#page-10-0)

For example:

*Upstream requirements:* [RS\\_SOMEIP\\_00025,](#page-10-7) [RS\\_SOMEIP\\_00027](#page-10-0)

dThe Client ID shall also support being unique in the overall vehicle by having a configurable prefix or fixed value (e.g. the most significant byte of Client ID being the

**Table 4.3: Example of Client ID**

dIn case Session Handling is active, the Session ID shall be set to a value within the

dIn case Session Handling is active, the Session ID shall be incremented according to the respective use case (detailed information about dedicated use cases is contained

dRequest/Response methods shall use session handling with Session IDs. Session ID

dWhen the Session ID reaches 0xFFFF, it shall wrap around and start again with 0x01c

21 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

Client ID [8 Bits] Session ID [16 Bits]

diagnostics address or a configured Client ID for a given application/SW-C).c

dIn case Session Handling is not active, the Session ID shall be set to 0x00.c

<span id="page-21-0"></span>**[PRS\_SOMEIP\_00739]**

<span id="page-21-2"></span>**[PRS\_SOMEIP\_00935]**

Handling is not active.c

<span id="page-21-3"></span>**[PRS\_SOMEIP\_00936]**

<span id="page-21-1"></span>**4.1.2.5 Protocol Version [8 Bit]**

is active.c

Payload format).

<span id="page-21-5"></span>**[PRS\_SOMEIP\_00052]**

<span id="page-21-4"></span>**[PRS\_SOMEIP\_00050]**

**Note:**

**Note:**

overview)

*Upstream requirements:* [RS\\_SOMEIP\\_00012,](#page-10-8) [RS\\_SOMEIP\\_00027](#page-10-0)

the response does not match the Session ID of the requestc

*Upstream requirements:* [RS\\_SOMEIP\\_00012,](#page-10-8) [RS\\_SOMEIP\\_00027](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00012,](#page-10-8) [RS\\_SOMEIP\\_00027](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00027,](#page-10-0) [RS\\_SOMEIP\\_00041](#page-11-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00027,](#page-10-0) [RS\\_SOMEIP\\_00041](#page-11-1)

protocol version in the header shall not be changed.

Version would not discard the message and process it incorrectly.c

dFor request/response methods, a client has to ignore a response if the Session ID of

dFor notification messages, a receiver shall ignore the Session ID in case Session

dFor notification messages, a receiver shall treat the Session ID according to the respective use case (detailed information about dedicated use cases is contained in separate specification items (e.g., [\[PRS\\_SOMEIP\\_00741\]](#page-65-3)) in case Session Handling

The Protocol Version identifies the used SOME/IP Header format (not including the

dProtocol Version shall be an 8 Bit field containing the SOME/IP protocol version.c

dThe Protocol Version shall be increased, for all incompatible changes in the SOME/IP header. A change is incompatible if a receiver that is based on an older Protocol

Message processing and error handling is defined in chapter 4.2.6.3 (error processing

The Protocol Version itself is part of the SOME/IP Header, therefore the position of the

22 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

The Protocol Version shall not be increased for changes that only affect the Payload

dInterface Version shall be an 8 Bit field that contains the Major Version of the Service

0x00 REQUEST A request expecting a response (even

0x02 NOTIFICATION A request of a notification/event callback

0x20 TP\_REQUEST A TP request expecting a response (even

0x22 TP\_NOTIFICATION A TP request of a notification/event call-

23 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

0xa1 TP\_ERROR The TP response containing an error

void)

void)

expecting no response

back expecting no response

*Upstream requirements:* [RS\\_SOMEIP\\_00027,](#page-10-0) [RS\\_SOMEIP\\_00041](#page-11-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00003,](#page-9-3) [RS\\_SOMEIP\\_00027](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00008,](#page-9-4) [RS\\_SOMEIP\\_00027](#page-10-0)

**Number Value Description**

0x01 REQUEST\_NO\_RETURN A fire&forget request

0x80 RESPONSE The response message

0x21 TP\_REQUEST\_NO\_RETURN A TP fire&forget request

0xa0 TP\_RESPONSE The TP response message

0x81 ERROR The response containing an error

**Note:**

format.

<span id="page-22-4"></span>**[PRS\_SOMEIP\_00051]**

<span id="page-22-2"></span>**[PRS\_SOMEIP\_00053]**

Interface.c

d

c

dThe Protocol Version shall be 1.c

<span id="page-22-0"></span>**4.1.2.6 Interface Version [8 Bit]**

<span id="page-22-1"></span>**4.1.2.7 Message Type [8 Bit]**

<span id="page-22-3"></span>**[PRS\_SOMEIP\_00055] Message Type field**

<span id="page-23-2"></span>**[PRS\_SOMEIP\_00701]**

0x81) shall be sent.c

(message type 0x02).

<span id="page-23-4"></span>**[PRS\_SOMEIP\_00367]**

on. For details see (Chapter [4.2.1.4\)](#page-59-0)

<span id="page-23-0"></span>**4.1.2.8 Return Code [8 Bit]**

<span id="page-23-1"></span>**[PRS\_SOMEIP\_00058]**

[\[PRS\\_SOMEIP\\_00757\]](#page-23-3).c

<span id="page-23-3"></span>**[PRS\_SOMEIP\_00757] Return Codes**

**Note:**

d

*Upstream requirements:* [RS\\_SOMEIP\\_00008,](#page-9-4) [RS\\_SOMEIP\\_00027](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00027,](#page-10-0) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00008,](#page-9-4) [RS\\_SOMEIP\\_00027](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00008,](#page-9-4) [RS\\_SOMEIP\\_00027](#page-10-0)

RESPONSE See Return Codes in [\[PRS\\_SOMEIP\\_00191\]](#page-74-2)

0x00 (E\_OK).

ERROR See Return Codes in [\[PRS\\_SOMEIP\\_00191\]](#page-74-2). Shall not be

24 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**Message Type Allowed Return Codes** REQUEST N/A set to 0x00 (E\_OK) REQUEST\_NO\_RETURN N/A set to 0x00 (E\_OK) NOTIFICATION N/A set to 0x00 (E\_OK)

the Message Type are set as specified in this Section.c

dRegular request (message type 0x00) shall be answered by a response (message type 0x80), when no error occurred. If errors occur an error message (message type

It is also possible to send a request that does not have a response message (message type 0x01). For updating values through notification a callback interface exists

dThe 3rd highest bit of the Message Type (=0x20) shall be called TP-Flag and shall be set to 1 to signal that the current SOME/IP message is a segment. The other bits of

Segments of the Message Type Request (0x00) have the Message Type (0x20), segments of the Message Type Response (0x80) have the Message Type (0xa0), and so

dThe Return Code shall be used to signal whether a request was successfully processed. For simplification of the header layout, every message transports the field Return Code. The allowed Return Codes for specific message types are shown

c

**Note:**

<span id="page-24-1"></span>**4.1.3 Endianess**

<span id="page-24-3"></span>**[PRS\_SOMEIP\_00368]**

<span id="page-24-4"></span>**[PRS\_SOMEIP\_00759]**

byte order (big endian):

bers,

<span id="page-24-0"></span>**4.1.2.9 Payload [variable size]**

be specified in the following section.

payload (see also [\[PRS\\_SOMEIP\\_00730\]](#page-61-5)).c

*Upstream requirements:* [RS\\_SOMEIP\\_00026](#page-10-9)

*Upstream requirements:* [RS\\_SOMEIP\\_00026](#page-10-9)

In the payload field the parameters are carried. The serialization of the parameters will

dWith UDP the SOME/IP payload size should be between 0 and 1400 Bytes. Payload sizes greater than 1400 Bytes should be supported with TCP and segmentation of

The recommendation to 1400 Bytes improves change compatibility on the protocol

Payload might consists of data elements for events or parameters for methods.

dAll SOME/IP Header Fields shall be encoded in network byte order (big endian).c

dThe following fields in the payload of SOME/IP messages shall be encoded in network

• the TLV tag ([\[PRS\\_SOMEIP\\_00203\]](#page-30-1)) and the length field ([\[PRS\\_SOMEIP\\_-](#page-32-4) [00221\]](#page-32-4)) of structured datatypes and arguments with identifier and optional mem-

• the optional length field of extensible structs ([\[PRS\\_SOMEIP\\_00079\]](#page-28-3)),

• the optional length field for fixed length strings ([\[PRS\\_SOMEIP\\_00760\]](#page-39-6)),

25 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

• the length field for dynamic length strings ([\[PRS\\_SOMEIP\\_00089\]](#page-40-0)),

The size of the SOME/IP payload field depends on the transport protocol used.

<span id="page-24-2"></span>**[PRS\_SOMEIP\_00382] SOME/IP payload size using UDP** *Upstream requirements:* [RS\\_SOMEIP\\_00006,](#page-9-5) [RS\\_SOMEIP\\_00010](#page-9-6)

stack (e.g. changing to IPv6 or adding security means).

• the optional length field for extensible fixed length arrays ([\[PRS\\_SOMEIP\\_-](#page-41-2)

dThe byte order of the parameters inside the payload shall be defined by configuration. An exception is the tag for TLV (as defined by [\[PRS\\_SOMEIP\\_00202\]](#page-30-0) and [\[PRS\\_SOMEIP\\_00203\]](#page-30-1)) which shall have byte order according to

The serialization is based on the parameter list defined by the interface specification. The interface specification defines the exact position of all data structures in the PDU

Alignment is used to align the beginning of data by inserting padding elements after the data in order to ensure that the aligned data starts at certain memory addresses.

There are processor architectures which can access data more efficiently (i.e. master) when they start at addresses which are multiples of a certain number (e.g multiples of

dAlignment of data shall be realized by inserting padding elements after the variable size data if the variable size data is not the last element in the serialized data stream.c

26 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

• the length field of dynamic length arrays ([\[PRS\\_SOMEIP\\_00376\]](#page-43-2)),

• the length field of unions ([\[PRS\\_SOMEIP\\_00126\]](#page-46-4)),

• and the type field of unions ([\[PRS\\_SOMEIP\\_00129\]](#page-47-5)).

[00944\]](#page-41-2)),

<span id="page-25-1"></span>**[PRS\_SOMEIP\_00369]**

*Upstream requirements:* [RS\\_SOMEIP\\_00026](#page-10-9)

<span id="page-25-0"></span>**4.1.4 Serialization of Data Structures**

and has to consider the memory alignment.

[\[PRS\\_SOMEIP\\_00204\]](#page-30-2) and [\[PRS\\_SOMEIP\\_00759\]](#page-24-4).c

*Upstream requirements:* [RS\\_SOMEIP\\_00028,](#page-11-2) [RS\\_SOMEIP\\_00029](#page-11-3)

Please note that the padding value is not defined.

c

32 Bit).

**Note:**

<span id="page-25-2"></span>**[PRS\_SOMEIP\_00611]**

**Example:** Structure with 5 Members

UINT16 Lengthfield

uint8 uint8 uint8 uint8

**Example:** Structure with 5 Members

UINT16 Lengthfield

- **Member1**: UINT16

- **Member3**: UINT32 - **Member4**: UINT64

- **Member2**: One dimensional variableSize Array with uint8 elements

- **Member5**: One dimensional variableSize Array with uint8 elements

UINT32 UINT64

<———————————————————————————————–> 64 bit **Table 4.4: SOME/IP Padding Example 01**

- **Member2**: One dimensional variableSize Array with uint8 elements

- **Member5**: One dimensional variableSize Array with uint8 elements

UINT32 UINT64

<———————————————————————————————–> 64 bit **Table 4.5: SOME/IP Padding Example 02**

UINT64 Lengthfield

SOME/IP Header

(16Bit)

uint8 uint8 uint8 uint8 uint8 uint8

(16Bit)

(16Bit)

27 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

UINT64 Lengthfield

uint8 uint8 uint8 uint8

uint8 uint8 uint8 Padding

uint8 uint8

uint8 uint8

SOME/IP Header

(16Bit)

uint8 uint8 uint8 uint8 Padding

- **Member1**: UINT16

- **Member3**: UINT32 - **Member4**: UINT64

<span id="page-27-1"></span>**[PRS\_SOMEIP\_00569]**

<span id="page-27-2"></span>**[PRS\_SOMEIP\_00612]**

<span id="page-27-3"></span>**[PRS\_SOMEIP\_00613]**

<span id="page-27-0"></span>**4.1.4.1 Basic Datatypes**

128 or 256. Bits.c

considered in the data type definition.

the following data.c

**Note:**

d

c

*Upstream requirements:* [RS\\_SOMEIP\\_00028,](#page-11-2) [RS\\_SOMEIP\\_00029](#page-11-3)

*Upstream requirements:* [RS\\_SOMEIP\\_00028,](#page-11-2) [RS\\_SOMEIP\\_00029](#page-11-3)

*Upstream requirements:* [RS\\_SOMEIP\\_00028,](#page-11-2) [RS\\_SOMEIP\\_00029](#page-11-3)

<span id="page-27-4"></span>**[PRS\_SOMEIP\_00065] Supported basic Data Types**

uint8 unsigned Integer 8 uint16 unsigned Integer 16 uint32 unsigned Integer 32 uint64 unsigned Integer 64 sint8 signed Integer 8 sint16 signed Integer 16 sint32 signed Integer 32 sint64 signed Integer 64

**Type Description Size [bit] Remark**

The Byte Order is specified for each parameter by configuration.

dAlignment shall always be calculated from start of SOME/IP message.c

dThere shall be no padding behind fixed length data elements to ensure alignment of

If data behind fixed length data elements shall be padded, this has to be explicitly

dThe alignment of data behind variable length data elements shall be 8, 16, 32, 64,

*Upstream requirements:* [RS\\_SOMEIP\\_00030,](#page-11-4) [RS\\_SOMEIP\\_00031,](#page-11-5) [RS\\_SOMEIP\\_00032](#page-11-6)

float32 floating point number 32 IEEE 754 binary32 (Single Preci-

float64 floating point number 64 IEEE 754 binary64 (Double Preci-

28 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

sion)

sion)

boolean TRUE/FALSE value 8 FALSE (0), TRUE (1)

<span id="page-28-1"></span>**[PRS\_SOMEIP\_00615]**

<span id="page-28-0"></span>**4.1.4.2 Structured Datatypes (structs)**

is important to consider the correct memory alignment.

Struct\_1

uint32 a

*Upstream requirements:* [RS\\_SOMEIP\\_00033,](#page-11-7) [RS\\_SOMEIP\\_00040](#page-11-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00033,](#page-11-7) [RS\\_SOMEIP\\_00040](#page-11-0)

float32 b[2]

Struct\_2 c Struct\_2

dThe SOME/IP implementation shall not automatically insert dummy/padding data.c

dAn optional length field of 8, 16 or 32 Bit may be inserted in front of the Struct de-

dThe length field of the struct shall describe the number of bytes this struct occupies

29 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

uint32 d

float32 e[2]

**Figure 4.1: Serialization of Structs**

serialization

Struct\_3 f

the rest is ignored.c

Example:

<span id="page-28-2"></span>**[PRS\_SOMEIP\_00077]**

<span id="page-28-3"></span>**[PRS\_SOMEIP\_00079]**

<span id="page-28-4"></span>**[PRS\_SOMEIP\_00370]**

for SOME/IP transport.c

pending on the configuration.c

*Upstream requirements:* [RS\\_SOMEIP\\_00033](#page-11-7)

*Upstream requirements:* [RS\\_SOMEIP\\_00030,](#page-11-4) [RS\\_SOMEIP\\_00031,](#page-11-5) [RS\\_SOMEIP\\_00032](#page-11-6)

dFor the evaluation of a Boolean value only the lowest bit of the uint8 is interpreted and

The serialization of a struct shall be close to the in-memory layout. This means, only the parameters shall be serialized sequentially into the buffer. Especially for structs it

AUTOSAR FO R24-11

uint32 a float32 b\_1 float32 b\_2 uint32 d float32 e\_1 float32 e\_2

…

<span id="page-29-1"></span>**[PRS\_SOMEIP\_00712]**

**bers ('TLV')**

serialized byte stream.

<span id="page-29-2"></span>**[PRS\_SOMEIP\_00201]**

data definition.

method.c

methods.

at the time being.

<span id="page-29-3"></span>**[PRS\_SOMEIP\_00230]**

struct or for none of them.c

**Note:**

**Note:**

type.c

*Upstream requirements:* [RS\\_SOMEIP\\_00028,](#page-11-2) [RS\\_SOMEIP\\_00033](#page-11-7)

special method, using pointers which might be null, ...).

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

dThe serialization of structs shall follow the depth-first-traversal of the structured data

<span id="page-29-0"></span>**4.1.4.3 Structured Datatypes and Arguments with Identifier and optional mem-**

To achieve enhanced forward and backward compatibility, an additional Data ID can be added in front of struct members or method arguments. The receiver then can skip unknown members/arguments, i.e. where the Data ID is unknown. New members/arguments can be added at arbitrary positions when Data IDs are transferred in the

Moreover, the usage of Data IDs allows describing structs and methods with optional members/arguments. Whether a member/argument is optional or not, is defined in the

Whether an optional member/argument is actually present in the struct/method or not, must be determined during runtime. How this is realized depends on the used programming language or software platform (e.g. using a special available flag, using a

dA Data ID shall be unique within the direct members of a struct or arguments of a

Please note that a Data ID does not need to be unique across different structs or

Please note that neither the AUTOSAR Methodology nor AUTOSAR CP RTE, nor AUTOSAR AP ara::com support the definition or usage of optional method arguments

dA Data ID shall be defined either for all members of the same hierarchical level of a

30 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-30-3"></span>**[PRS\_SOMEIP\_00231]**

<span id="page-30-0"></span>**[PRS\_SOMEIP\_00202]**

<span id="page-30-1"></span>**[PRS\_SOMEIP\_00203]**

dThe tag shall consist of

**Wire Type Data ID (Higher**

<span id="page-30-2"></span>**[PRS\_SOMEIP\_00204]**

The second byte is set to 0xF2.

c

**reserved**

**Example:**

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

• reserved (Bit 7 of the first byte)

• wire type (Bit 6-4 of the first byte)

byte, bit 0 is the lowest significant bit of a byte.

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

shall be encoded in bits 3-0 of the first byte.c

• Data ID (Bit 3-0 of the first byte and bit 7-0 of the second byte)

Byte n Byte n + 1 Byte n + 2 ...

7 0 7 0 7/15/31 0

Refer to the Figure [4.2](#page-30-4) for the layout of the tag. Bit 7 is the highest significant bit of a

<span id="page-30-4"></span>**Figure 4.2: Tag Layout**

dThe lower significant part of the Data ID of the member shall be encoded in bits 7-0 of the second byte of the tag. The higher significant part of the Data ID of the member

The Data ID of the member is 0x04F2. Then bits 3-0 of the first byte are set to 0x4.

31 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**Sig. Part) Data ID (Lower Sig. Part) Length Field (8/16/32 bit) Member Data ...**

dThe length of a tag shall be two bytes.c

Data ID and wire type are encoded in a so-called tag.

dA Data ID shall be defined either for all arguments of a method or for none of them.c

In addition to the Data ID, a wire type encodes the datatype of the following member.

<span id="page-31-0"></span>**[PRS\_SOMEIP\_00205] Wire Type and type of following data**

**Wire Type Following Data**

 8 Bit Data Base data type 16 Bit Data Base data type 32 Bit Data Base data type 64 Bit Data Base data type

nition)

4 Complex Data Type: Array, Struct,

5 Complex Data Type: Array, Struct,

6 Complex Data Type: Array, Struct,

7 Complex Data Type: Array, Struct,

wire type 4 ensures the compatibility with the current approach where the size of length fields is statically configured. This approach has the drawback that changing the size of the length field during evolution of interfaces is always incompatible. Thus, wire types 5, 6 and 7 allow to encode the size of the used length field in the transferred byte stream. A serializer may use this, if the statically configured size of the length field is

dIf the wire type is set to 5, 6 or 7, the size of the length field defined in the data definition shall be ignored and the size of the length field shall be selected according

If a Data ID is configured for a member of a struct/argument of a method, a tag shall

regarding the existence of Data IDs, refer to [\[PRS\\_SOMEIP\\_00230\]](#page-29-3) and

32 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

not sufficient to hold the current size of the data struct.

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

be inserted in the serialized byte stream.

String, Union with length field of static size (configured in data defi-

String, Union with length field size 1

String, Union with length field size 2

String, Union with length field size 4

byte (ignore static definition)

byte (ignore static definition)

byte (ignore static definition)

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

d

c

**Note:**

<span id="page-31-1"></span>**[PRS\_SOMEIP\_00206]**

[\[PRS\\_SOMEIP\\_00231\]](#page-30-3).

to the wire type.c

**Note:**

<span id="page-32-0"></span>**[PRS\_SOMEIP\_00212]**

<span id="page-32-1"></span>**[PRS\_SOMEIP\_00213]**

<span id="page-32-2"></span>**[PRS\_SOMEIP\_00214]**

<span id="page-32-4"></span>**[PRS\_SOMEIP\_00221]**

<span id="page-32-3"></span>**[PRS\_SOMEIP\_00208]**

[\[PRS\\_SOMEIP\\_00370\]](#page-28-4).c

<span id="page-32-5"></span>**[PRS\_SOMEIP\_00225]**

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

[\[PRS\\_SOMEIP\\_00094\]](#page-40-5) and [\[PRS\\_SOMEIP\\_00095\]](#page-40-6).c

ment.c

tion.

**Rationale:**

*Upstream requirements:* [RS\\_SOMEIP\\_00028,](#page-11-2) [RS\\_SOMEIP\\_00050](#page-12-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00028,](#page-11-2) [RS\\_SOMEIP\\_00050](#page-12-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00028,](#page-11-2) [RS\\_SOMEIP\\_00050](#page-12-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00040,](#page-11-0) [RS\\_SOMEIP\\_00050](#page-12-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00040,](#page-11-0) [RS\\_SOMEIP\\_00050](#page-12-1)

gument. No length field shall be inserted into the serialized stream.c

dIf the datatype of the serialized member/argument is a basic datatype (wire types 0-3) and a Data ID is configured, the tag shall be inserted directly in front of the member/ar-

dIf the datatype of the serialized member/argument is not a basic datatype (wire type 4-7) and a Data ID is configured, the tag shall be inserted in front of the length field.c

dIf the datatype of the serialized member/argument is not a basic datatype and a Data ID is configured, a length field shall always be inserted in front of the member/argu-

The length field is required to skip unknown members/arguments during deserializa-

dThe length field shall always contain the length up to the next tag of the struct.c

dIf the members/arguments itself are of type struct, there shall be exactly one length field. The length field is added according to requirements [\[PRS\\_SOMEIP\\_00079\]](#page-28-3) and

dIf the members/arguments itself are of type dynamic length string, there shall be exactly one length field. The length field is added according to requirements [\[PRS\\_SOMEIP\\_00089\]](#page-40-0), [\[PRS\\_SOMEIP\\_00090\]](#page-40-1), [\[PRS\\_SOMEIP\\_00093\]](#page-40-4),

33 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-33-0"></span>**[PRS\_SOMEIP\_00224]**

<span id="page-33-2"></span>**[PRS\_SOMEIP\_00227]**

of 8, 16 or 32 bit.c

<span id="page-33-1"></span>**[PRS\_SOMEIP\_00226]**

<span id="page-33-3"></span>**[PRS\_SOMEIP\_00228]**

<span id="page-33-4"></span>**[PRS\_SOMEIP\_00229]**

**Note:**

**Note:**

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

way as for dynamic length strings.

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

one length field corresponding to dynamic length arrays.c

[\[PRS\\_SOMEIP\\_00121\]](#page-46-3) with a size of 8,16 or 32 bit.c

of the type selector field, data and padding bytes.c

one length field corresponding to dynamic length strings.c

dIf the members/arguments itself are of type fixed length string, there shall be exactly

when serialized without tag, fixed length strings do not have a length field. For the serialization with tag, a length field is also required for fixed length strings in the same

dIf the members/arguments itself are of type dynamic length array, there shall be exactly one length field. The length field is added according to requirements [\[PRS\\_SOMEIP\\_00376\]](#page-43-2), [\[PRS\\_SOMEIP\\_00107\]](#page-43-0), [\[PRS\\_SOMEIP\\_00377\]](#page-43-3) with a size

dIf the members/arguments itself are of type fixed length array, there shall be exactly

dIf the members/arguments itself are of type union, there shall be exactly one length field. The length field is added according to requirements [\[PRS\\_SOMEIP\\_00119\]](#page-46-2),

dIf the members/arguments itself are of type union, the length field shall cover the size

For the serialization without tags, the length field of unions does not cover the type selector field (see [\[PRS\\_SOMEIP\\_00126\]](#page-46-4)). For the serialization with tags, it is required

34 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

that the complete content of the serialized union is covered by the length field.

<span id="page-34-1"></span>**[PRS\_SOMEIP\_00210]**

<span id="page-34-2"></span>**[PRS\_SOMEIP\_00211]**

<span id="page-34-3"></span>**[PRS\_SOMEIP\_00222]**

<span id="page-34-0"></span>**[PRS\_SOMEIP\_00241]**

be greater than 0.c

result in ambiguities.

<span id="page-34-4"></span>**[PRS\_SOMEIP\_00242]**

**Rationale:**

identical.c

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

ways be 8 bit.c

**Rationale:**

*Upstream requirements:* [RS\\_SOMEIP\\_00028,](#page-11-2) [RS\\_SOMEIP\\_00050](#page-12-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00028,](#page-11-2) [RS\\_SOMEIP\\_00050](#page-12-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00029,](#page-11-3) [RS\\_SOMEIP\\_00050](#page-12-1)

variable length data and that there might be padding bytes.

be serialized according to the requirements for extensible structs.c

shall be serialized according to the requirements for standard structs.c

dA member of a non-extensible (standard) struct which is of type extensible struct, shall

dA member of an extensible struct which is of type non-extensible (standard) struct,

dThe alignment of variable length data according to [\[PRS\\_SOMEIP\\_00611\]](#page-25-2) shall al-

When alignment greater 8 bits is used, the serializer may add padding bytes after variable length data. The padding bytes are not covered by the length field. If the receiver does not know the Data ID of the member, it also does not know that it is

dIf TLV is used the size of the length field for arrays, structs, unions and strings shall

The TLV serialization requires the usage of length fields. When wire type 4 is used, the length field size must be statically configured. When wire types 5-7 (dynamic length field size) are used, the static configuration of the length field size must also be present since not all length fields are preceded by a tag, e.g. structs contained in an array or the top-level struct contained in a SOME/IP event. Not using length fields here would

dThe configured size of the length field for arrays, structs, unions and strings shall be

35 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

In case of an unknown member or argument, the deserializer cannot determine the

dThe size of the length field shall be configured for the top-level struct or method request/response. All arrays, unions, structs and strings used within a struct or all arguments within a method shall inherit the size of the length field from the top-level

In case of an unknown member or argument, the deserializer needs to know the size of the length field when wire type 4 is used. The easiest way is that the size of the length

dOverriding the size of the length field at a subordinate array, union, struct or string or

dThe serializer shall not include optional members/arguments in the serialized byte

dIf the serialization with tags will be introduced for an existing service interface where tags have not been used, the major interface version shall be incremented and used to

The receiver only handles received messages that match all configured values of Message ID, Protocol Version, Interface Version and Message-Type (see

36 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

actual datatype of the member/argument when wire type 4 is used.

**Rationale:**

definition.c

**Rationale:**

<span id="page-35-2"></span>**[PRS\_SOMEIP\_00243]**

<span id="page-35-3"></span>**[PRS\_SOMEIP\_00244]**

<span id="page-35-1"></span>**[PRS\_SOMEIP\_00216]**

<span id="page-35-0"></span>**[PRS\_SOMEIP\_00220]**

[\[PRS\\_SOMEIP\\_00195\]](#page-76-1)).

indicate this.c

**Note:**

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

field is then only defined at the top-level element.

at an individual method argument shall not be allowed.c

*Upstream requirements:* [RS\\_SOMEIP\\_00028,](#page-11-2) [RS\\_SOMEIP\\_00050](#page-12-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00028,](#page-11-2) [RS\\_SOMEIP\\_00050](#page-12-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

stream if they are marked as not available.c

**a**

**b**

**Example for serializing structures with tags**

**struct myStruct**

 **uint8 c1 uint8 c2 struct c3 uint8 c31 struct c32 uint8 c321 uint8[] c322 uint8 c323 uint8 c33 uint8[]c4 uint8 c5**

 **uint8 e1 uint8 e2**

 **unit8 a /\* Data ID = 0 \*/ uint8 b /\* Data ID = 1 \*/ struct c /\* Data ID = 2 \*/** 

 **uint8 d /\* Data ID = 3 \*/ struct e /\* Data ID = 4 \*/**

 **uint8 f /\* Data ID = 5 \*/ uint8 g /\* Data ID = 6 \*/** AUTOSAR FO R24-11

**myStruct\_length a\_tag = 0x0000**

**b\_tag = 0x0001**

**c\_tag = 0x4002 c\_length c1 c2 c3\_length c31 c32\_length c321 c322\_length c322 … c323 c33 c4\_length c4 … c5**

**d\_tag = 0x0003**

**e\_tag = 0x4004 e\_length e1 e2**

**f\_tag = 0x0005**

**g\_tag = 0x0006**

**d**

**f**

**g**

**Figure 4.3: Example 01 for serializing structures with tags**

37 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**a b c\_length c1 c2 c3\_length c31\_tag = 0x0000**

**c31**

**c33 c4\_length c4 … c5 d e\_length e1 e2 f g**

**struct myStruct unit8 a uint8 b struct c uint8 c1 uint8 c2 struct c3**

 **uint8[]c4 uint8 c5 uint8 d struct e uint8 e1 uint8 e2 uint8 f uint8 g**

**struct myStruct unit8 a uint8 b struct c uint8 c1 uint8 c2 struct c3 uint8 c31 struct c32**

 **uint8 c33 uint8[]c4 uint8 c5 uint8 d struct e uint8 e1 uint8 e2 uint8 f uint8 g**

 **uint8 c31 /\* Data ID = 0 \*/ struct c32 /\* Data ID = 2 \*/ uint8 c321 uint8[] c322 uint8 c323 uint8 c33 /\* Data ID = 1 \*/**

 **uint8 c321 /\* Data ID = 2 \*/**

u**int8[] c322 /\* Data ID = 1 \*/ uint8 c323 /\* Data ID = 0 \*/**

**Figure 4.4: Example 02 for serializing structures with tags**

**Figure 4.5: Example 03 for serializing structures with tags**

38 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

AUTOSAR FO R24-11

**myStruct\_length**

**c32\_tag = 0x4002 c32\_length c321 c322\_length c322 … c323**

**c33\_tag = 0x0001**

**myStruct\_length**

**c322\_tag = 0x4001 c322\_length c322 …**

**c323\_tag = 0x0000**

**a b c\_length c1 c2 c3\_length c31 c32\_length c321\_tag = 0x0002**

**c321**

**c323 c33 c4\_length c4 … c5 d e\_length e1 e2 f g**

**SOME/IP Header (Response)**

**d\_tag = 0x2000**

**e\_tag = 0x0001**

**d**

**e**

**Example for serialization of arguments with tags**

**SOME/IP Header (Request)**

**uint8 myFunction ( IN uint8 a, IN uint8 b, IN myStruct c, OUT uint32 d, OUT uint8 e) /\* Data ID = 0 \*/ /\* Data ID = 2 \*/ /\* Data ID = 3 \*/ /\*Data ID = 0 \*/ /\*Data ID = 1 \*/**

<span id="page-38-3"></span>**Figure 4.6: Example for serialization of arguments with tags**

In the example Figure [4.6](#page-38-3) there is no additional length field between the end of the SOME/IP header and the first tag. This would be redundant to the message length

Following requirements are common for both fixed length and dynamic length strings.

dDifferent Unicode encoding shall be supported including UTF-8, UTF-16BE and UTF-

dUTF-8 strings shall be zero terminated with a "\0" character. This means they shall

39 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**a\_tag = 0x0000**

**b\_tag = 0x0002**

**c\_tag = 0x4003**

**a**

**b**

**Note:**

16LE.c

field in the SOME/IP header.

<span id="page-38-0"></span>**4.1.4.4 Strings**

<span id="page-38-1"></span>**[PRS\_SOMEIP\_00372]**

<span id="page-38-2"></span>**[PRS\_SOMEIP\_00948]**

end with a 0x00 Byte.c

*Upstream requirements:* [RS\\_SOMEIP\\_00038](#page-11-8)

*Upstream requirements:* [RS\\_SOMEIP\\_00038](#page-11-8)

**c\_length c ...**

<span id="page-39-1"></span>**[PRS\_SOMEIP\_00084]**

<span id="page-39-2"></span>**[PRS\_SOMEIP\_00085]**

<span id="page-39-3"></span>**[PRS\_SOMEIP\_00086]**

<span id="page-39-4"></span>**[PRS\_SOMEIP\_00087]**

*Upstream requirements:* [RS\\_SOMEIP\\_00038](#page-11-8)

*Upstream requirements:* [RS\\_SOMEIP\\_00038](#page-11-8)

*Upstream requirements:* [RS\\_SOMEIP\\_00038](#page-11-8)

*Upstream requirements:* [RS\\_SOMEIP\\_00038](#page-11-8)

possibility to detect the used encoding.c

*Upstream requirements:* [RS\\_SOMEIP\\_00038](#page-11-8)

*Upstream requirements:* [RS\\_SOMEIP\\_00038](#page-11-8)

*Upstream requirements:* [RS\\_SOMEIP\\_00038](#page-11-8)

dStrings with fixed length may start with an optional length field.c

dStrings shall be terminated with a "\0"-character despite having a fixed length.c

dThe length of the string (this includes the "\0") in Bytes has to be specified in the data

40 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**4.1.4.4.1 Strings (fixed length)**

<span id="page-39-6"></span>**[PRS\_SOMEIP\_00760]**

<span id="page-39-5"></span>**[PRS\_SOMEIP\_00373]**

<span id="page-39-0"></span>**[PRS\_SOMEIP\_00374]**

type definition.c

means they shall end with (at least) two 0x00 Bytes.c

dUTF-16LE and UTF-16BE strings shall have an even length.c

dUTF-16LE and UTF-16BE strings shall be zero terminated with a "\0" character. This

dUTF-16LE and UTF-16BE strings having an odd length the last byte shall be ignored.c

dAll strings shall always start with a Byte Order Mark (BOM) in the first three (UTF-8) or two (UTF-16) bytes of the to be serialized array containing the string. The BOM shall be included in fixed-length-strings as well as dynamic-length strings. BOM allows the

**4.1.4.4.2 Strings (dynamic length)**

*Upstream requirements:* [RS\\_SOMEIP\\_00039](#page-11-9)

*Upstream requirements:* [RS\\_SOMEIP\\_00039](#page-11-9)

*Upstream requirements:* [RS\\_SOMEIP\\_00039](#page-11-9)

be derived from the data type definition.

*Upstream requirements:* [RS\\_SOMEIP\\_00039](#page-11-9)

*Upstream requirements:* [RS\\_SOMEIP\\_00039](#page-11-9)

*Upstream requirements:* [RS\\_SOMEIP\\_00039,](#page-11-9) [RS\\_SOMEIP\\_00040](#page-11-0)

also be valid for strings with dynamic length.c

dString are terminated with a "\0".c

dStrings with dynamic length shall start with a length field. The length is measured in

dThe length field is placed before the BOM, and the BOM is included in the length.c

The maximum number of bytes of the string (including termination with "\0") shall also

d[\[PRS\\_SOMEIP\\_00084\]](#page-39-1), [\[PRS\\_SOMEIP\\_00085\]](#page-39-2) and [\[PRS\\_SOMEIP\\_00086\]](#page-39-3) shall

dDynamic length strings shall have a length field of 8, 16 or 32 Bits. This shall be

dIf not configured the length of the length field that is added in front of the string is 32

dThe length of the Strings length field is not considered in the value of the length field;

41 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-40-0"></span>**[PRS\_SOMEIP\_00089]**

<span id="page-40-1"></span>**[PRS\_SOMEIP\_00090]**

<span id="page-40-2"></span>**[PRS\_SOMEIP\_00091]**

<span id="page-40-3"></span>**[PRS\_SOMEIP\_00092]**

<span id="page-40-4"></span>**[PRS\_SOMEIP\_00093]**

<span id="page-40-5"></span>**[PRS\_SOMEIP\_00094]**

<span id="page-40-6"></span>**[PRS\_SOMEIP\_00095]**

determined by configuration.c

Bits (default length of length field).c

*Upstream requirements:* [RS\\_SOMEIP\\_00039](#page-11-9)

i.e. the length field does not count itself.c

Bytes.c

**Note:**

<span id="page-41-0"></span>**4.1.4.5 Arrays**

**4.1.4.5.1 Arrays (fixed length)**

<span id="page-41-2"></span>**[PRS\_SOMEIP\_00944]**

**One-dimensional**

<span id="page-41-1"></span>**[PRS\_SOMEIP\_00099]**

[\[PRS\\_SOMEIP\\_00944\]](#page-41-2).c

of the same data type.

might need more resources on the ECU using them.

dArrays with fixed length may start with an optional length field.c

*Upstream requirements:* [RS\\_SOMEIP\\_00035,](#page-11-11) [RS\\_SOMEIP\\_00036](#page-11-10)

The layout of [\[PRS\\_SOMEIP\\_00099\]](#page-41-1) is shown in Figure [4.7.](#page-42-1)

**Note:** Overruns of fixed-size arrays can only be detected with a length field.

*Upstream requirements:* [RS\\_SOMEIP\\_00036](#page-11-10)

Fixed length arrays are easier for use in very small devices. Dynamic length arrays

dThe one-dimensional arrays with fixed length "n" shall carry exactly "n" elements of the same type. An optional length field may preceed the first element (see

**Note:** If a length field is defined for a specific fixed-length array, then this array is represented on the bus as a composite of the length field and the collection of n elements

42 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**…**

Element\_1 Element\_2 Element\_n

n\*e

Element\_3

<span id="page-42-1"></span>LengthField + n\*e

*Upstream requirements:* [RS\\_SOMEIP\\_00028,](#page-11-2) [RS\\_SOMEIP\\_00035,](#page-11-11) [RS\\_SOMEIP\\_00036](#page-11-10)

mensional arrays in the C/C++ programming language (row-major order).c

consisting each of a length field and m elements of the same data type.

The layout of [\[PRS\\_SOMEIP\\_00101\]](#page-42-0) is shown in Figure [4.8.](#page-43-4)

dThe serialization of multidimensional arrays follows the in-memory layout of multidi-

**Note:** If a length field is defined for a specific multidimensional fixed-length array, then this array is represented on the bus as a composite of a length field and n collections

43 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**Figure 4.7: One-dimensional array (fixed length)**

1

LengthField (optional)

**Multidimensional**

<span id="page-42-0"></span>**[PRS\_SOMEIP\_00101]**

Static Array [n]

element size e

**…**

LengthField + n\*(LengthField + m\*e)

Element\_2

**LengthField**

<span id="page-43-4"></span>**Figure 4.8: Multidimensional array (fixed length)**

dThe layout of arrays with dynamic length shall be based on the layout of fixed length

dA length field at the beginning of a dynamic length array shall be used to specify the

dDynamic length arrays shall have a length field with a length of 8, 16 or 32 Bits. This

44 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

n\*(LengthField + m\*e)

**…**

**(optional)** E2,1 E2,m

LengthField (optional)

Static Array [n][m]

Element\_1

**LengthField**

<span id="page-43-5"></span>**4.1.4.5.2 Dynamic Length Arrays**

*Upstream requirements:* [RS\\_SOMEIP\\_00037](#page-11-12)

*Upstream requirements:* [RS\\_SOMEIP\\_00037](#page-11-12)

*Upstream requirements:* [RS\\_SOMEIP\\_00037](#page-11-12)

*Upstream requirements:* [RS\\_SOMEIP\\_00037](#page-11-12)

dThe length does not include the size of the length field.c

shall be determined by configuration.c

<span id="page-43-1"></span>**[PRS\_SOMEIP\_00375]**

<span id="page-43-2"></span>**[PRS\_SOMEIP\_00376]**

<span id="page-43-0"></span>**[PRS\_SOMEIP\_00107]**

<span id="page-43-3"></span>**[PRS\_SOMEIP\_00377]**

length of the array in Bytes.c

arrays.c

**…**

m\*e

e

**(optional)** E1,1 E1,m

AUTOSAR FO R24-11

Element\_n

If the length of the length field is set to 0 Bits, the number of elements in the array has

<span id="page-44-0"></span>**Figure 4.9: One-dimensional array (dynamic length)**

In the one-dimensional array one length field is used, which carries the number of bytes

The number of static length elements can be easily calculated by dividing by the size

In the case of dynamical length elements the number of elements cannot be calculated,

**Figure 4.10: Multidimensional array (dynamic length)**

45 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

Element\_a[2][j…k\_2]

32 Bit

E1,1 E1,2 E **…** 1,k\_2 L\_2

L\_2 [Bytes]

**…**

Figure [4.10](#page-44-1) shows the structure of a Multidimensional Array of dynamic length.

The layout of dynamic arrays is shown in Figure [4.9](#page-44-0) and Figure [4.10.](#page-44-1)

to be fixed; thus, being an array with fixed length.

**Note:**

used for the array.

but the elements must be parsed sequentially.

Element\_a[1][j…k\_1]

L\_1 [Bytes]

<span id="page-44-1"></span>n [Bytes]

E1,1 E1,2 E **…** 1,k\_1 L\_1

of an element.

Length n

32 Bit

32 Bit

<span id="page-45-4"></span>**[PRS\_SOMEIP\_00114]**

mum length of each dimension.

be skipped over in deserialization.

length field.c

inner/nested arrays.

<span id="page-45-5"></span>**[PRS\_SOMEIP\_00945]**

<span id="page-45-1"></span>**4.1.4.6 Enumeration**

<span id="page-45-3"></span>**[PRS\_SOMEIP\_00705]**

<span id="page-45-2"></span>**4.1.4.7 Bitfield**

<span id="page-45-0"></span>**[PRS\_SOMEIP\_00300]**

unsigned integer datatypes.c

*Upstream requirements:* [RS\\_SOMEIP\\_00037](#page-11-12)

dIn multidimensional arrays every sub array of different dimensions shall have its own

If static buffer size allocation is required, the data type definition shall define the maxi-

Rationale: When measuring the length in Bytes, complex multi-dimensional arrays can

SOME/IP also supports that different length for columns and different length for rows in the same dimension. See k\_1 and k\_2 in Figure [4.10.](#page-44-1) A length indicator needs to be present in front of every dynamic length array. This applies for both outer and all

dIf not configured the length of the length field that is added in front of the dynamic

dEnumerations are not considered in SOME/IP. Enumerations shall be transmitted as

dBitfields shall be transported as unsigned datatypes uint8/uint16/uint32/uint64.c

46 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

The data type definition will be able to define the name and values of each bit.

*Upstream requirements:* [RS\\_SOMEIP\\_00037,](#page-11-12) [RS\\_SOMEIP\\_00040](#page-11-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00030,](#page-11-4) [RS\\_SOMEIP\\_00033](#page-11-7)

*Upstream requirements:* [RS\\_SOMEIP\\_00033,](#page-11-7) [RS\\_SOMEIP\\_00030](#page-11-4)

length array is 32 Bits (default length of length field).c

There are use cases for defining data as unions on the network where the payload can

A union (also called variant) is such a parameter that can contain different types of data. For example, if one defines a union of type uint8 and type uint16, the union shall

Which data type will be transmitted in the payload can only be decided during execution. In this case, however, it is necessary to not only send the data itself but add an information about the applicable data type as a form of "meta-data" to the transmission.

By the means of the attached meta-data the sender can identify the applicable data

dA union shall be used to transport data with alternative data types over the network.c

Payload including padding [length of padding = value of length field - actual payload length]

dThe length field shall define the size of the payload and padding in bytes and does

The padding can be used to align following data in the serialized data stream if config-

dThe length of the length field shall be defined by configuration and shall be 32, 16, 8,

47 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-46-2"></span>**[PRS\_SOMEIP\_00119] Union (length field, type selector field and payload)**

type of the union and the receiver can accordingly access the data properly.

<span id="page-46-0"></span>**4.1.4.8 Union / Variant**

be of different data types.

<span id="page-46-1"></span>**[PRS\_SOMEIP\_00118]**

d

c

**Note:**

or 0 bitsc

ured accordingly.

<span id="page-46-3"></span>**[PRS\_SOMEIP\_00121]**

carry data which are a uint8 or a uint16.

*Upstream requirements:* [RS\\_SOMEIP\\_00034](#page-11-13)

*Upstream requirements:* [RS\\_SOMEIP\\_00034](#page-11-13)

*Upstream requirements:* [RS\\_SOMEIP\\_00034](#page-11-13)

*Upstream requirements:* [RS\\_SOMEIP\\_00034](#page-11-13)

not include the size of the length field and type selector field.c

Length field [32, 16, 8, 0 bit] Type selector field [32, 16, 8 bit]

<span id="page-46-4"></span>**[PRS\_SOMEIP\_00126]**

<span id="page-47-2"></span>**[PRS\_SOMEIP\_00122]**

<span id="page-47-3"></span>**[PRS\_SOMEIP\_00123]**

<span id="page-47-5"></span>**[PRS\_SOMEIP\_00129]**

<span id="page-47-4"></span>**[PRS\_SOMEIP\_00127]**

<span id="page-47-6"></span>**[PRS\_SOMEIP\_00906]**

<span id="page-47-0"></span>**[PRS\_SOMEIP\_00907]**

union separately.c

**Note:**

16, or 8 bits.c

PDU.c

length.c

*Upstream requirements:* [RS\\_SOMEIP\\_00034](#page-11-13)

*Upstream requirements:* [RS\\_SOMEIP\\_00034](#page-11-13)

*Upstream requirements:* [RS\\_SOMEIP\\_00034](#page-11-13)

*Upstream requirements:* [RS\\_SOMEIP\\_00034](#page-11-13)

*Upstream requirements:* [RS\\_SOMEIP\\_00034](#page-11-13)

the length of the payload shall be 0.c

This denotes an empty union.

<span id="page-47-1"></span>**[PRS\_SOMEIP\_00130]**

(length=4 Bytes).

*Upstream requirements:* [RS\\_SOMEIP\\_00024,](#page-10-10) [RS\\_SOMEIP\\_00034](#page-11-13)

*Upstream requirements:* [RS\\_SOMEIP\\_00028,](#page-11-2) [RS\\_SOMEIP\\_00034](#page-11-13)

dThe payload is serialized depending on the type in the type selector field.c

dA length of the length field of 0 Bit means that no length field will be written to the

dIf the length of the length field is 0 Bit, all types in the union shall be of the same

dThe length of the type selector field shall be defined by configuration and shall be 32,

dPossible values of the type selector field shall be defined by the configuration for each

dThe value 0 of the type selector field shall be reserved for the NULL type. In this case

In the following example a length of the length field is specified as 32 Bits. The union shall support a uint8 and a uint16 as data. Both are padded to the 32 bit boundary

48 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

dThe type selector field shall specify the payload type of the payload.c

<span id="page-48-2"></span>A uint8 will be serialized like shown in Table [4.6.](#page-48-2)

<span id="page-48-3"></span>A uint16 will be serialized like shown in Table [4.7.](#page-48-3)

<span id="page-48-0"></span>**4.1.5 De-serialization of Data Structures**

bility specify optional data members

<span id="page-48-1"></span>**4.1.5.1 Structured DataTypes (structs)**

uint8 Padding 0x00 Padding 0x00 Padding 0x00

uint16 Padding 0x00 Padding 0x00

**Table 4.6: Example: uint8**

**Table 4.7: Example: uint16**

The de-serialization process need to inspect the payload (serialized byte stream) of the received SOME/IP message. Thereby the de-serialization process need to identify the elements within the received byte stream and compare the identified elements with the configured data type(s) of the corresponding service interface (please note, the data type is derived from the interface specification, which defines the exact position of all data structures in a SOME/IP message). The possibility to identify elements in a dedicated SOME/IP serialized byte stream depend on the interface specification and

• if tag-length-value are used for encoding, which include data ids and the possi-

The de-serialization process of a SOME/IP messages need to consider the received message length and deal with a message length which may be larger or less then expected according the interface specification. This is needed to support backward compatible communication, where ECUs of a heterogeneous in-vehicle network (re-used ECUs and new developed ECUs) communicate via SOME/IP serialized byte streams. The subsequential chapters describe the expected behavior of the de-serialization pro-

If more data then expected was received, then the de-serialization process should accept all received elements of the SOME/IP message payload which correspond to the configured service interface data type and skip the unknown identified elements of the de-serialized SOME/IP message payload. If less data then expected was received, then the de-serialization should accept all know elements of the SOME/IP message

49 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

the serialization properties. The serialization properties define among others:

• if structured data types are serialized with a length field in front

Length = 4 Bytes

Length = 4 Bytes

Type = 2

cess.

Type = 1

payload which correspond to the configured service interface data type and fill the missing elements of the configured service interface data type with an specified com-

dIf the length is greater than the length of the struct as specified in the data type definition only the bytes specified in the data type shall be interpreted and the other bytes

dIf the length is less than the sum of the lengths of all struct members and no complementary default value for the missing data can be provided locally by the receiver, the deserialization shall be aborted and the message shall be treated as malformed.c

<span id="page-49-0"></span>**4.1.5.2 Structured Datatypes and Arguments with Identifier and optional mem-**

If the de-serialization process detect an unkown optional member according the configured service interface data type, then the de-serialization process should ignore this member. If the de-serialization process detect a missing member/argument, which is required according the configured service interface data type and a complementary default value (e.g. initial value) is available, then the de-serialization process should use the complementary default value for this missing member/argument. Otherwise

dThe deserializer shall ignore optional members/arguments which are not available in

dIf the deserializer reads an unknown Data ID (i.e. not contained in its data definition), it shall skip the unknown member/argument by using the information of the wire type

50 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

plementary default value (e.g. initial value).

*Upstream requirements:* [RS\\_SOMEIP\\_00033](#page-11-7)

shall be skipped based on the length field.c

*Upstream requirements:* [RS\\_SOMEIP\\_00033](#page-11-7)

the SOME/IP message is treated as malformed.

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

<span id="page-49-1"></span>**[PRS\_SOMEIP\_00371]**

<span id="page-49-2"></span>**[PRS\_SOMEIP\_00900]**

**bers ('TLV')**

<span id="page-49-4"></span>**[PRS\_SOMEIP\_00223]**

the serialized byte stream.c

<span id="page-49-3"></span>**[PRS\_SOMEIP\_00217]**

and length field.c

<span id="page-50-4"></span>**[PRS\_SOMEIP\_00380] Behaviour if a required member/argument is missing in**

dIf the deserializer cannot find a required (i.e. non-optional) member/argument defined in its data definition in the serialized byte stream and a complementary default value for this missing member/argument is available, then the available complementary default value shall be used for this missing member/argument. Ohterwise the deserialization

Strings could be configured with a fixed length or dynamic length. Independent a string has fixed length or dynamic length configured, a serialized string, which is received with a larger length than expected according the configured service interface data type, should be treated as malformed. For strings with fixed length and received with a length which is less than expected and this string is correctly terminated, the string should be

dIf the length of a string with fixed length is greater than expected (expectation shall be based on the data type definition), the deserialization shall be aborted and the

dIf the length of a string with fixed length is less than expected (expectation shall be based on the data type definition) and it is correctly terminated using "\0", it shall be

dIf the length of a string with fixed length is less than expected (expectation shall be based on the data type definition) and it is not correctly terminated using "\0", the deserialization shall be aborted and the message shall be treated as malformed.c

51 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

shall be aborted and the message shall be treated as malformed.c

processed. Otherwise the message shall be treated as malformed.

**the received SOME/IP message**

**4.1.5.3.1 Strings (fixed length)**

*Upstream requirements:* [RS\\_SOMEIP\\_00038](#page-11-8)

message shall be treated as malformed.c

*Upstream requirements:* [RS\\_SOMEIP\\_00038](#page-11-8)

*Upstream requirements:* [RS\\_SOMEIP\\_00038](#page-11-8)

<span id="page-50-1"></span>**[PRS\_SOMEIP\_00911]**

<span id="page-50-2"></span>**[PRS\_SOMEIP\_00912]**

<span id="page-50-3"></span>**[PRS\_SOMEIP\_00913]**

accepted.c

<span id="page-50-0"></span>**4.1.5.3 Strings**

*Upstream requirements:* [RS\\_SOMEIP\\_00050](#page-12-1)

Instead of transferring application strings as SOME/IP strings with BOM and "\0" termination, strings can also be transported as plain dynamic length arrays without BOM and "\0" termination (see chapter [4.1.4.5.2\)](#page-43-5). Please note that this requires the full string

dIf the length of a string with variable length is greater than expected (expectation shall be based on the data type definition), the deserialization shall be aborted and the

Arrays could be configured with a fixed length or dynamic length. Independent if an array has fixed length or dynamic length configured, if a serialized array was received with a larger length than expected according the configured service interface data type, then all known elements according the configured service interface data type should be considered and the remaining elements should be skipped by the de-serialization

For arrays with fixed length and the de-serialization process detect a missing element, which is required according the configured service interface data type and a complementary default value (e.g. initial value) is available, then the de-serialization process should use the complementary default value for this missing member/argument. Oth-

dIf the length of a fixed length array is greater than expected (expectation shall be based on the data type definition) only the elements specified in the data type shall be

52 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

interpreted and the other bytes shall be skipped based on the length field.c

handling (e.g. endianness conversion) to be done in the applications.

**4.1.5.3.2 Strings (dynamic length)**

*Upstream requirements:* [RS\\_SOMEIP\\_00039](#page-11-9)

message shall be treated as malformed.c

erwise the SOME/IP message is treated as malformed.

**4.1.5.4.1 Arrays (fixed length)**

*Upstream requirements:* [RS\\_SOMEIP\\_00036](#page-11-10)

<span id="page-51-1"></span>**[PRS\_SOMEIP\_00917]**

<span id="page-51-2"></span>**[PRS\_SOMEIP\_00914]**

<span id="page-51-0"></span>**4.1.5.4 Arrays**

process.

<span id="page-52-4"></span>**[PRS\_SOMEIP\_00381] Behaviour if a required element is missing in the received**

dIf the length of a fixed length array is less than expected (expectation shall be based on the data type definition) and a complementary default value (e.g. initial value) for the missing data can be provided locally by the receiver, then the deserialization consider this complementary default value as value for the missing data. Otherwise the deserialization process shall be aborted and the message shall be treated as malformed.c

dIf the length of a variable length array is greater than expected (expectation shall be based on the data type definition) only the elements specified in the data type shall be

dIf the length of a union is greater than expected (expectation shall be based on the data type definition) only the bytes specified in the data type shall be interpreted and

53 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**Note:** Overruns of fixed-size arrays can only be detected with a length field.

interpreted and the other bytes shall be skipped based on the length field.c

No further requirements considered for the deserialization.

No further requirements considered for the deserialization.

the other bytes shall be skipped based on the length field.c

**SOME/IP message**

*Upstream requirements:* [RS\\_SOMEIP\\_00036](#page-11-10)

**4.1.5.4.2 Arrays (dynamic length)**

*Upstream requirements:* [RS\\_SOMEIP\\_00037](#page-11-12)

<span id="page-52-5"></span>**[PRS\_SOMEIP\_00919]**

<span id="page-52-0"></span>**4.1.5.5 Enumeration**

<span id="page-52-2"></span>**4.1.5.7 Union / Variant**

<span id="page-52-3"></span>**[PRS\_SOMEIP\_00915]**

*Upstream requirements:* [RS\\_SOMEIP\\_00034](#page-11-13)

<span id="page-52-1"></span>**4.1.5.6 Bitfield**

<span id="page-53-5"></span>**[PRS\_SOMEIP\_00916]**

as malformed.c

Handling of SOME/IP.

<span id="page-53-4"></span>**[PRS\_SOMEIP\_00138]**

port on the server side.c

<span id="page-53-3"></span>**[PRS\_SOMEIP\_00535]**

<span id="page-53-2"></span>**[PRS\_SOMEIP\_00142]**

Rationale:

For details of see Chapter [4.2.1.3](#page-58-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00034](#page-11-13)

<span id="page-53-0"></span>**4.2 Specification of SOME/IP Protocol**

<span id="page-53-1"></span>**4.2.1 Transport Protocol Bindings**

*Upstream requirements:* [RS\\_SOMEIP\\_00015](#page-10-11)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-9-6)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-9-6)

SOME/IP messages transported by UDP or TCP.c

dIf the length of a union is less than expected (expectation shall be based on the data type definition) it shall depend on the inner data type whether valid data can be deserialized or the deserialization shall be aborted and the message shall be treated

This chapter describes the Remote Procedure Call(RPC), Event Notifications and Error

In order to transport SOME/IP messages different transport protocols may be used. SOME/IP currently supports UDP and TCP. Their bindings are explained in the follow-

dIf a server runs different instances of the same service, messages belonging to different service instances shall be mapped to the service instance by the transport protocol

dAll Transport Protocol Bindings shall support transporting more than one SOME/IP

dThe receiving SOME/IP implementation shall be capable of receiving unaligned

When transporting multiple SOME/IP payloads in UDP or TCP the alignment of the

54 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

message in a Transport Layer PDU (i.e. UDP packet or TCP segment).c

ing sections, while Chapter [6](#page-85-0) discusses which transport protocol to choose.

payloads can be only guaranteed, if the length of every payloads is a multiple of the

dThe header format allows transporting more than one SOME/IP message in a single packet. The SOME/IP implementation shall identify the end of a SOME/IP message by means of the SOME/IP length field. Based on the packet length field, SOME/IP shall determine if there are additional SOME/IP messages in the packet. This shall apply for

dOne Service-Instance can use the following setup for its communication of all the

dThe UDP binding of SOME/IP shall be achieved by transporting SOME/IP messages

55 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

dSOME/IP protocol shall not restrict the usage of UDP fragmentation.c

alignment size (e.g. 32 bits).

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-9-6)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00027](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00027](#page-10-0)

dEach SOME/IP payload shall have its own SOME/IP header.c

<span id="page-54-3"></span>**[PRS\_SOMEIP\_00140]**

UDP and TCP transport.c

<span id="page-54-4"></span>**[PRS\_SOMEIP\_00141]**

<span id="page-54-5"></span>**[PRS\_SOMEIP\_00940]**

<span id="page-54-0"></span>**4.2.1.1 UDP Binding**

<span id="page-54-2"></span>**[PRS\_SOMEIP\_00139]**

<span id="page-54-1"></span>**[PRS\_SOMEIP\_00137]**

in UDP packets.c

c

methods, events, and notifications:

• up to one TCP connection

• up to one UDP unicast connection

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-9-6)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-9-6)

• up to one UDP multicast connection

<span id="page-55-4"></span>**[PRS\_SOMEIP\_00943]**

cated using UDP unicast.c

[00163\]](#page-58-0) for detailed information.

<span id="page-55-1"></span>**4.2.1.2 TCP Binding**

(TCP\_NODELAY).

occurred.c

TCP.c

<span id="page-55-2"></span>**[PRS\_SOMEIP\_00706]**

<span id="page-55-3"></span>**[PRS\_SOMEIP\_00707]**

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-9-6)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-9-6)

<span id="page-55-0"></span>**[PRS\_SOMEIP\_00942]**

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-9-6)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-9-6)

dThe client and server shall use a single UDP unicast connection for all methods, events, and notifications of a Service-Instance which are configured to be communi-

dThe client and server shall use a single UDP multicast address combination ("connection") per eventgroup, which is configured to be communicated using UDP multicast.

If the same multicast address is shared between different service instances of the same service, then the port number of the UDP multicast address combination used for each

Note: Please refer to [\[PRS\\_SOMEIP\\_00163\]](#page-58-0) and the rational below [\[PRS\\_SOMEIP\\_-](#page-58-0)

The TCP binding of SOME/IP is heavily based on the UDP binding. In contrast to the UDP binding, the TCP binding allows much bigger SOME/IP messages and uses the

In order to lower latency and reaction time, Nagle's algorithm should be turned off

dWhen the TCP connection is lost, pending requests shall be handled if a timeout

dThe client and server shall use a single TCP connection for all methods, events, and notifications of a Service-Instance which are configured to be communicated using

56 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

Since TCP handles reliability, additional means of reliability are not needed.

of these service instances shall be different, at least on server side.c

robustness features of TCP (coping with loss, reorder, duplication, etc.).

<span id="page-56-2"></span>**[PRS\_SOMEIP\_00708]**

<span id="page-56-3"></span>**[PRS\_SOMEIP\_00709]**

<span id="page-56-4"></span>**[PRS\_SOMEIP\_00710]**

<span id="page-56-5"></span>**[PRS\_SOMEIP\_00711]**

<span id="page-56-0"></span>**[PRS\_SOMEIP\_00154]**

<span id="page-56-1"></span>**[PRS\_SOMEIP\_00160]**

Rational:

required anymore.c

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-9-6)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-9-6)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-9-6)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-9-6)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-9-6)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-9-6)

• for communincation from Client to Server:

transported or the client tries to receive the first notifications.c

connections are not available anymore (stopped or timed out).c

**Allowing resync to TCP stream using Magic Cookies**

dThe TCP connection shall be opened by the client, when the first method call shall be

dThe TCP connection shall be closed by the client, when the TCP connection is not

dThe TCP connection shall be closed by the client, when all Services using the TCP

dThe server shall not stop the TCP connection when stopping all services. Give the client enough time to process the control data to shutdown the TCP connection itself.c

When the server closes the TCP connection before the client recognized that the TCP

dIn order to allow testing tools to identify the boundaries of SOME/IP Message transported via TCP, the SOME/IP Magic Cookie Message may be inserted into the

is not needed anymore, the client will try to reestablish the TCP connection.

SOME/IP messages over TCP message stream at regular distances.c

dThe layout of the Magic Cookie Messages shall consist of the followign fields:

57 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

The client is responsible for re-establishing the TCP connection whenever it fails.

**–** Message ID (Service ID/Method ID): 0xFFFF 0000

**–** Request ID (Client ID/Session ID): 0xDEAD BEEF

**–** Message ID (Service ID/Method ID): 0xFFFF 8000

**–** Request ID (Client ID/Session ID): 0xDEAD BEEF

The layout of the Magic Cookie Messages is shown in Figure [4.11.](#page-58-3)

58 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**–** Length: 0x0000 0008

**–** Protocol Version: 0x01

**–** Interface Version: 0x01

• for communincation from Server to Client:

**–** Message Type: 0x01

**–** Return Code: 0x00

**–** Length: 0x0000 0008

**–** Protocol Version: 0x01

**–** Interface Version: 0x01

**–** Message Type: 0x02

**–** Return Code: 0x00

c

Return Code [8 bit] =0x00

Return Code [8 bit] =0x00

Protocol Version [8 bit] =0x01

Server Client:

Client Server:

Protocol Version [8 bit] =0x01

<span id="page-58-2"></span>**[PRS\_SOMEIP\_00162]**

<span id="page-58-0"></span>**[PRS\_SOMEIP\_00163]**

<span id="page-58-1"></span>**4.2.1.3 Multiple Service-Instances**

*Upstream requirements:* [RS\\_SOMEIP\\_00015](#page-10-11)

*Upstream requirements:* [RS\\_SOMEIP\\_00015](#page-10-11)

Interface Version [8 bit] =0x01

<span id="page-58-3"></span>Interface Version [8 bit] =0x01

Request ID (Client ID / Session ID) [32 bit] = 0xDEAD BEEF

Request ID (Client ID / Session ID) [32 bit] = 0xDEAD BEEF

Length [32 bit] = 0x0000 0008

Message ID (Service ID / Method ID) [32 bit] (= 0xFFFF 8000 )

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

**Figure 4.11: SOME/IP Magic Cookie Message for SOME/IP**

dService-Instances of the same Service are identified through different Instance IDs. It shall be supported that multiple Service-Instances reside on different ECUs as well as

dWhile several Service-Instances of different Services shall be able to share the same port number of the transport layer protocol used on both the provided/server and the consumed/client side, multiple Service-Instances of the same Service on the provided/server side on one single ECU shall use different port numbers per Service-Instance. Multiple Service-Instances of the same Service on the required/client side

Rationale: Normal SOME/IP (not SOME/IP-SD) messages do not carry the Service-Instance ID as a dedicated field in the SOME/IP header. - Thus port numbers (and per-

59 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

multiple Service-Instances of one or more Services reside on one single ECU.c

on one single ECU may use the same port number per Service-Instance.c

Length [32 bit] = 0x0000 0008

Message ID (Service ID / Method ID) [32 bit] (= 0xFFFF 0000 )

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

Message Type [8 bit] =**0x01**

Message Type [8 bit] =**0x02**

AUTOSAR FO R24-11

Covered by Length

Covered by Length

haps the transport protocol) need to be used to distinguish **different Service-Instance** of the **same Service** of a single ECU. This way a Service-Instance can be identified through the combination of the Service ID combined with the endpoint information (i.e., IP-address, transport protocol (UDP/TCP), and port number). It is sufficient to use different port numbers for the different Service-Instances of the same Service on **either the server or the client side**, since only a single difference in the 4-tuple <src IP, src port, dst IP, dst port > is sufficient as a distinguishing criterion. As the server is the one actually **providing** the different Service-Instances, the server is also the natural place to handle the distinction. = > **The server shall use different port numbers for**

Recommendation: It is recommended that instances use the same port number for UDP and TCP. If a Service-Instance uses UDP port x, only this Service-Instance of the Service and not another Service-Instance of the same Service should use exactly TCP

The UDP binding of SOME/IP can only transport SOME/IP messages that fit directly into an IP packet. If larger SOME/IP messages need to be transported over UDP (e.g. of 32 KB) the SOME/IP Transport Protocol (SOME/IP-TP) shall be used. The SOME/IP message too big to be transported directly with the UDP binding shall be called "original" SOME/IP message. The "pieces" of the original SOME/IP message

Use TCP only if very large chunks of data need to be transported (> 1400 Bytes) and

dSOME/IP messages using SOME/IP-TP shall activate Session Handling (Session ID

dAll SOME/IP-TP segments shall carry the Session ID of the original message; thus,

60 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

dSOME/IP-TP segments shall have the TP-Flag of the Message Type set to 1.c

<span id="page-59-0"></span>**4.2.1.4 Transporting large SOME/IP messages of UDP (SOME/IP-TP)**

payload transported in SOME/IP-TP messages shall be called "segments".

no hard latency requirements in the case of errors exists

must be unique for the original message).c

they have all the same Session-ID.c

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00012](#page-10-8)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00012](#page-10-8)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00011](#page-10-12)

**providing different Service-Instances of the same Service.**

port x for its Service provision.

<span id="page-59-1"></span>**[PRS\_SOMEIP\_00720]**

<span id="page-59-2"></span>**[PRS\_SOMEIP\_00721]**

<span id="page-59-3"></span>**[PRS\_SOMEIP\_00722]**

<span id="page-60-0"></span>**[PRS\_SOMEIP\_00723]**

• Offset [28 bits]

<span id="page-60-2"></span>**[PRS\_SOMEIP\_00931]**

<span id="page-60-1"></span>**[PRS\_SOMEIP\_00724]**

always interpreted as 0.c

**Note:**

bytes.

*Upstream requirements:* [RS\\_SOMEIP\\_00027](#page-10-0)

c

• Reserved Flag [1 bit]

• Reserved Flag [1 bit]

• Reserved Flag [1 bit]

• More Segments Flag [1 bit]

SOME-IP-TP-Header is as shown in [Table](#page-0-0) [4.8.](#page-0-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00027](#page-10-0)

dSOME/IP-TP segments shall have a TP header right after the SOME/IP header (i.e. before the SOME/IP payload) with the following structure (bits from highest to lowest):

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 Message ID (Service ID / Method ID) [32 Bit] Length [32 Bit] Request ID (Client ID / Session ID) [32 Bit] Protocol Version [8 Bit] Interface version [8 Bit] **Message Type [8 Bit]** Return Code [8 Bit]

> Payload [variable size] **Table 4.8: SOME/IP TP header**

dThe Offset field shall transport the upper 28 bits of a uint32. The lower 4 bits shall be

This means that the offset field can only transport offset values that are multiples of 16

61 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

dSOME/IP-TP Header shall be encoded in network byte order (big endian).c

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00027](#page-10-0)

Offset [28 bit] RES

AUTOSAR FO R24-11

0 0 0

M

<span id="page-61-0"></span>**[PRS\_SOMEIP\_00725]**

<span id="page-61-1"></span>**[PRS\_SOMEIP\_00726]**

checked) by the receiver.c

<span id="page-61-2"></span>**[PRS\_SOMEIP\_00727]**

<span id="page-61-3"></span>**[PRS\_SOMEIP\_00728]**

**Note:**

segment itself.

16 bytes.c

<span id="page-61-4"></span>**[PRS\_SOMEIP\_00729]**

segment in the original message.c

the last segment it shall be set to 0.c

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00027](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00027](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00027](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00027](#page-10-0)

first 8 bytes of the SOME/IP header and all bytes after that.c

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

<span id="page-61-5"></span>**[PRS\_SOMEIP\_00730] Maximum segement length**

dThe Offset field of the TP header shall be set to the offset in bytes of the transported

dThe Reserved Flags shall be set to 0 by the sender and shall be ignored (and not

dThe More Segments Flag shall be set to 1 for all segments but the last segment. For

dThe SOME/IP length field shall be used as specified before. This means it covers the

This means that for a SOME/IP-TP message transporting a segment, the SOME/IP length covers 8 bytes of the SOME/IP header, the 4 bytes of the TP header, and the

dThe length of a segment must reflect the alignment of the next segment based on the offset field. Therefore, all but the last segment shall have a length that is a multiple of

dIn accordance with the recommended payload size (see [\[PRS\\_SOMEIP\\_00382\]](#page-24-2)), the

62 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00029,](#page-11-3) [RS\\_SOMEIP\\_00051](#page-12-0)

maximum length of a segment that is correctly aligned should be 1392 bytes.c

<span id="page-62-0"></span>**[PRS\_SOMEIP\_00731]**

**Note:**

**Example**

bytes.

ple.

Protocol Version [8 Bit] 0x01

TP.

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

and Return Code as the original message.c

dSOME/IP-TP messages shall use the same Message ID (i.e. Service ID and Method ID), Request ID (i.e. Client ID and Session ID), Protocol Version, Interface Version,

As described above the Length, Message Type, and Payload are adapted by SOME/IP-

This example describes how an original SOME/IP message of 5880 bytes payload has to be transmitted. The Length field of this original SOME/IP message is set to 8 + 5880

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 Message ID (Service ID / Method ID) [32 Bit] 0x0101 0009 Length [32 Bit] = 8 + 5880 Request ID (Client ID / Session ID) [32 Bit] 0x0001 0005

> Payload [5880 Bytes] 0x00 0x00 0x30 0x00 0x00 0x01 0x02 0x03 ... **Table 4.9: Example: Header of Original SOME/IP message**

This original SOME/IP message will now be segmented into 5 consecutive SOME/IP segments. Every payload of these segments carries at most 1392 bytes in this exam-

For these segments, the SOME/IP TP module adds additional TP fields (marked red). The Length field of the SOME/IP carries the overall length of the SOME/IP segment including 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code. Because of the added TP fields (4 bytes), this Length information is

The following figure provides an overview of the relevant SOME/IP header settings for

63 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

Message Type [8 Bit] b00000000 [0x00]

Interface version [8 Bit] 0x01

extended by 4 additional SOME/IP TP bytes.

every SOME/IP segment:

AUTOSAR FO R24-11

Return Code [8 Bit] 0x00

Length (Bytes) Message Type [TP-Flag] Offset Value More Segment Flag

st segment 8 + 4 + 1392 = 1404 TP-Flag = '1' 0 1

nd segment 8 + 4 + 1392 = 1404 TP-Flag = '1' 87 1

rd segment 8 + 4 + 1392 = 1404 TP-Flag = '1' 174 1

th segment 8 + 4 + 1392 = 1404 TP-Flag = '1' 261 1

th segment 8 + 4 + 312 = 324 TP-Flag = '1' 348 0

bytes, i.e.: The Offset Value of 87 correspond to 1392 bytes Payload.

Interface version [8 Bit] 0x01

**Table 4.10: Example: Overview of relevant SOME/IP TP headers**

Please be aware that the value provided within the Offset Field is given in units of 16

The complete SOME/IP headers of the SOME/IP segments message will look like this

• The first 4 segments contain 1392 Payload bytes each with "More Segments

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 Message ID (Service ID / Method ID) [32 Bit] 0x0101 0009 Length [32 Bit] 8+4+1392 (1404) Request ID (Client ID / Session ID) [32 Bit] 0x0001 0005

> Payload [1392 Bytes] 0x00 0x17 0x28 0x33 0x28 0x03 0x18 0x32 ... **Table 4.11: Example: Header of the SOME/IP segments**

• The last segment (i.e. #5) contains the remaining 312 Payload bytes of the original 5880 bytes payload. This last segment is marked with "More Segments flag"

64 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**Message Type [8 Bit]** b00100000 [0x20]

Offset [28 bit] RES

1

2

3

4

5

**Note:**

in detail:

Flag" set to '1':

Protocol Version [8 Bit] 0x01

set to '0'.

AUTOSAR FO R24-11

Return Code [8 Bit] 0x00

0 0 0

M 1

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 Message ID (Service ID / Method ID) [32 Bit] 0x0101 0009 Length [32 Bit] 8+4+312 (324) Request ID (Client ID / Session ID) [32 Bit] 0x0001 0005

> Payload [312 Bytes] ... 0x4d 0x65 0x67 0x61 0x6e 0x46 0x6f 0x78 **Table 4.12: Example: Header of the last SOME/IP segments**

dThe sender shall segment only messages that were configured to be segmented.c

dThe sender shall segment in a way that all segments with the More Segment Flag set

dThe sender shall try to maximize the size of segments within limitations imposed by

65 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**Message Type [8 Bit]** b00100000 [0x20]

Offset [28 bit] RES

Interface version [8 Bit] 0x01

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

dThe sender shall send segments in ascending order.c

Protocol Version [8 Bit] 0x01

**Sender specific behavior**

<span id="page-64-0"></span>**[PRS\_SOMEIP\_00732]**

<span id="page-64-1"></span>**[PRS\_SOMEIP\_00733]**

<span id="page-64-2"></span>**[PRS\_SOMEIP\_00734]**

to 1 are of the same size.c

<span id="page-64-3"></span>**[PRS\_SOMEIP\_00735]**

this specification.c

AUTOSAR FO R24-11

Return Code [8 Bit] 0x00

0 0 0

M 0

<span id="page-65-0"></span>**[PRS\_SOMEIP\_00736]**

**Receiver specific behavior**

<span id="page-65-1"></span>**[PRS\_SOMEIP\_00738]**

<span id="page-65-2"></span>**[PRS\_SOMEIP\_00740]**

<span id="page-65-3"></span>**[PRS\_SOMEIP\_00741]**

<span id="page-65-4"></span>**[PRS\_SOMEIP\_00742]**

<span id="page-65-5"></span>**[PRS\_SOMEIP\_00743]**

<span id="page-65-6"></span>**[PRS\_SOMEIP\_00744]**

of the message.c

an application.c

buffers".c

received.c

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

dThe receiver shall match segments for reassembly based on the configured values of Message-ID, Protocol-Version, Interface-Version and Message-Type (w/o TP Flag).c

dIt shall be supported to reassemble multiple messages with the same Message ID but sent from different clients (difference in Sender IP, Sender Port, or Client ID) in parallel. This should be controlled by configuration and determines the amount of "reassembly

dThe Session ID shall be used to detect the next original message to be reassembled.c

dThe receiver shall start a new reassembly (and may throw away old segments that were not successfully reassembled), if a new segment with a different Session-ID is

dThe receiver should only reassemble up to its configured buffer size and skip the rest

dOnly correctly reassembled message of up to the configured size shall be passed to

66 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

dThe sender shall not send overlapping or duplicated segments.c

This means that the implementation must make sure that all bytes of the message must be bytes that were received and reassembled correctly. Counting non-overlapping,

dThe receiver shall cancel the current assembly process, when no segement has been received during a configured SOMEIPTP\_REASSEMBLY\_TIMEOUT (see

dThe Return Code of the last segment used for reassembly shall be used for the re-

dDuring reassembling the SOME/IP TP segments into a large unsegmented message,

dThe receiver shall support reassembly of segments that are received in ascending

dWhen a missing segment is detected during assembly of a SOME/IP message, the

dInterleaving of different segmented messages using the same buffer (e.g. only the

67 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

non-duplicated bytes and comparing this to the length could be a valid check.

**Note:**

<span id="page-66-0"></span>**[PRS\_SOMEIP\_00379] .**

<span id="page-66-1"></span>**[PRS\_SOMEIP\_00745]**

assembled message.c

<span id="page-66-2"></span>**[PRS\_SOMEIP\_00746]**

<span id="page-66-3"></span>**[PRS\_SOMEIP\_00747]**

and descending order.c

<span id="page-66-4"></span>**[PRS\_SOMEIP\_00749]**

<span id="page-66-5"></span>**[PRS\_SOMEIP\_00750]**

**Note:**

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-9-6)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

Session-ID and payload are different) is not supported.c

current assembly process shall be canceled.c

This means that reordering is not supported.

the Message Type shall be adapted, the TP Flag shall be reset to 0.c

[\[PRS\\_SOMEIP\\_00378\]](#page-84-1)) period.c

This prohibits that equal events (same Message-ID, IP-Addresses, ports numbers, and transport protocol) arrive in the wrong order, when some of their segments get re-

dReordering of segments of completely different original messages (e.g. Message ID

dThe receiver shall correctly reassemble overlapping and duplicated segments by over-

dThe receiver may cancel reassembly, if overlapping or duplicated segments change already written bytes in the buffer, if this feature can be turned off by configuration.c

dThe receiver shall be able to detect and handle obvious errors gracefully. E.g. cancel

This means that buffer overflows or other malfunction shall be prevented by the receiv-

One of the most common communication patterns is the request/response pattern. One communication partner (Client) sends a request message, which is answered by

dFor the SOME/IP request message the client has to do the following for payload and

68 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

reassembly if segment length of a segment with MS=1 is not a multiple of 16.c

is different) is not of concern since those segments go to different buffers.c

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00051](#page-12-0)

writing based on the last received segment.c

<span id="page-67-0"></span>**4.2.2 Request/Response Communication**

another communication partner (Server).

*Upstream requirements:* [RS\\_SOMEIP\\_00007](#page-9-7)

**Note:**

ordered.

<span id="page-67-2"></span>**[PRS\_SOMEIP\_00751]**

<span id="page-67-3"></span>**[PRS\_SOMEIP\_00752]**

<span id="page-67-4"></span>**[PRS\_SOMEIP\_00753]**

<span id="page-67-5"></span>**[PRS\_SOMEIP\_00754]**

<span id="page-67-1"></span>**[PRS\_SOMEIP\_00920]**

**Note:**

ing code.

header:

• Construct the payload

field) + length of the serialized payload

• Set the Message Type to REQUEST (i.e. 0x00)

*Upstream requirements:* [RS\\_SOMEIP\\_00028,](#page-11-2) [RS\\_SOMEIP\\_00007](#page-9-7)

• take over the Message ID from the corresponding request

• take over the Request ID from the corresponding request

• Set the Message Type to RESPONSE (i.e. 0x80) or ERROR (i.e. 0x81)

• set Return Code to a return code according to [\[PRS\\_SOMEIP\\_00191\]](#page-74-2).

dTo construct the payload of a response message, all output or inout arguments of the method shall be serialized according to the order of the arguments within the signature

69 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

• Set the length to the 8 Bytes + new payload size

*Upstream requirements:* [RS\\_SOMEIP\\_00028,](#page-11-2) [RS\\_SOMEIP\\_00007](#page-9-7)

• Set the Return Code to 0x00

*Upstream requirements:* [RS\\_SOMEIP\\_00007](#page-9-7)

<span id="page-68-1"></span>**[PRS\_SOMEIP\_00921]**

<span id="page-68-0"></span>**[PRS\_SOMEIP\_00922]**

<span id="page-68-2"></span>**[PRS\_SOMEIP\_00923]**

of the method.c

request and does in addition:

• Construct the payload

of the method.c

c

c

• Set the Message ID based on the method the client wants to call

• Set the Protocol Version according [\[PRS\\_SOMEIP\\_00052\]](#page-21-5)

• Set the Interface Version according to the interface definition

• Set the Length field to 8 bytes (for the part of the SOME/IP header after the length

• Optionally set the Request ID to a unique number (shall be unique for client only)

dTo construct the payload of a request message, all input or inout arguments of the method shall be serialized according to the order of the arguments within the signature

dThe server builds the header of the response based on the header of the client's

<span id="page-69-3"></span>**[PRS\_SOMEIP\_00927]**

<span id="page-69-4"></span>**[PRS\_SOMEIP\_00928]**

<span id="page-69-2"></span>**[PRS\_SOMEIP\_00924]**

payload and header:

c

• Construct the payload

*Upstream requirements:* [RS\\_SOMEIP\\_00007](#page-9-7)

*Upstream requirements:* [RS\\_SOMEIP\\_00007](#page-9-7)

<span id="page-69-0"></span>**4.2.3 Fire&Forget Communication**

*Upstream requirements:* [RS\\_SOMEIP\\_00006](#page-9-5)

field) + length of the serialized payload

• Set the Return Code to 0x00

*Upstream requirements:* [RS\\_SOMEIP\\_00006](#page-9-5)

shall be implemented by the application when needed.c

<span id="page-69-1"></span>**[PRS\_SOMEIP\_00171]**

until the corresponding request message has been received.c

Requests without response message are called fire&forget.

dA server shall not sent a response message for a request with a specific Request ID

dA client shall ignore the reception of a response message with a specific Request ID,

dFor the SOME/IP request-no-return message the client has to do the following for

• Set the Length field to 8 bytes (for the part of the SOME/IP header after the length

• Optionally set the Request ID to a unique number (shall be unique for client only)

dFire & Forget messages shall not return an error. Error handling and return codes

70 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

• Set the Message ID based on the method the client wants to call

• Set the Protocol Version according [\[PRS\\_SOMEIP\\_00052\]](#page-21-5)

• Set the Interface Version according to the interface definition

• Set the Message Type to REQUEST\_NO\_RETURN (i.e. 0x01)

when the corresponding request message has not yet been sent completely.c

Notifications describe a general Publish/Subscribe-Concept. Usually the server publishes a service to which a client subscribes. On certain cases the server will send the client an event, which could be for example an updated value or an event that occurred.

SOME/IP is used only for transporting the updated value and not for the publishing and subscription mechanisms. These mechanisms are implemented by SOME/IP-SD.

dFor the SOME/IP notification message the server has to do the following for payload

• Set the Length field to 8 bytes (for the part of the SOME/IP header after the length

• Set the Client ID to 0x00. Set the Session ID according to [\[PRS\\_SOMEIP\\_00932\]](#page-20-3), [\[PRS\\_SOMEIP\\_00933\]](#page-20-4), and [\[PRS\\_SOMEIP\\_00521\]](#page-20-0). In case of active Session Handling the Session ID shall be incremented upon

dThe payload of the notification message shall consist of the serialized data of the

dWhen more than one subscribed client on the same ECU exists, the system shall handle the replication of notifications in order to save transmissions on the communication

71 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

• Set the Message ID based on the event the server wants to send

• Set the Protocol Version according [\[PRS\\_SOMEIP\\_00052\]](#page-21-5)

• Set the Interface Version according to the interface definition

• Set the Message Type to NOTIFICATION (i.e. 0x02)

<span id="page-70-0"></span>**4.2.4 Notification Events**

<span id="page-70-1"></span>**[PRS\_SOMEIP\_00925]**

• Construct the payload

each transmission.

<span id="page-70-2"></span>**[PRS\_SOMEIP\_00926]**

<span id="page-70-3"></span>**[PRS\_SOMEIP\_00930]**

• Set the Return Code to 0x00

*Upstream requirements:* [RS\\_SOMEIP\\_00004](#page-9-8)

*Upstream requirements:* [RS\\_SOMEIP\\_00042](#page-12-2)

and header:

c

event.c

medium.c

*Upstream requirements:* [RS\\_SOMEIP\\_00004](#page-9-8)

field) + length of the serialized payload

This is especially important, when notifications are transported using multicast mes-

For different use cases different strategies for sending notifications are possible. The

• Cyclic update — send an updated value in a fixed interval (e.g. every 100 ms for

• Update on change — send an update as soon as a "value" changes (e.g. door

• Epsilon change — only send an update when the difference to the last value is greater than a certain epsilon. This concept may be adaptive, i.e. the prediction is based on a history; thus, only when the difference between prediction and current

A field represents a status and has a valid value. The consumers subscribing for the

dA field without a setter and without a getter and without a notifier shall not exist. The

dThe getter of a field shall be a request/response call that has an empty payload in the request message and the value of the field in the payload of the response message.c

72 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

sages.

<span id="page-71-0"></span>**4.2.4.1 Strategy for sending notifications**

safety relevant messages with Alive)

value is greater than epsilon an update is transmitted.

field instantly after subscription get the field value as an initial event.

dA field shall be a combination of getter, setter and notification event.c

following examples are common:

open)

<span id="page-71-1"></span>**4.2.5 Fields**

<span id="page-71-2"></span>**[PRS\_SOMEIP\_00179]**

<span id="page-71-3"></span>**[PRS\_SOMEIP\_00180]**

<span id="page-71-4"></span>**[PRS\_SOMEIP\_00181]**

*Upstream requirements:* [RS\\_SOMEIP\\_00009](#page-9-9)

*Upstream requirements:* [RS\\_SOMEIP\\_00009](#page-9-9)

*Upstream requirements:* [RS\\_SOMEIP\\_00009](#page-9-9)

field shall contain at least a getter, a setter, or a notifier.c

<span id="page-72-4"></span>**[PRS\_SOMEIP\_00182]**

<span id="page-72-1"></span>**[PRS\_SOMEIP\_00909]**

<span id="page-72-2"></span>**[PRS\_SOMEIP\_00183]**

and cyclic sending.c

<span id="page-72-0"></span>**4.2.6 Error Handling**

<span id="page-72-3"></span>**[PRS\_SOMEIP\_00901]**

• Explicit Error Messages

*Upstream requirements:* [RS\\_SOMEIP\\_00008](#page-9-4)

**Note:**

*Upstream requirements:* [RS\\_SOMEIP\\_00009](#page-9-9)

the payload of the response message.c

client when the client subscribes to the field.c

fore SOME/IP supports two different mechanisms:

• Return Codes in the Response Messages of methods

Which one of both is used, depends on the configuration.

adapted value will be transported in the response payload.

*Upstream requirements:* [RS\\_SOMEIP\\_00002,](#page-9-2) [RS\\_SOMEIP\\_00009](#page-9-9)

*Upstream requirements:* [RS\\_SOMEIP\\_00005,](#page-9-10) [RS\\_SOMEIP\\_00009](#page-9-9)

dThe setter of a field shall be a request/response call that has the desired value of the field in the payload of the request message and the value that was set to the field in

If the value of the request payload was adapted (e.g. because it was out of limits) the

dThe notifier shall send an event message that transports the value of the field to the

dThe notifier shall send an event message that transports the value of a field and shall follow the rules for events. Sending strategies include on change, on epsilon change,

Error handling can be done in the application or the communication layer below. There-

dReturn Codes in the RESPONSE Messages (Message Type 0x80) of methods shall be used to transport application errors and the response data of a method from the provider to the caller of a method. Message Type RESPONSE 0x80 shall be used in cases where no additional/extended error information (apart from the error code

73 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

encoded in the Return Code field) needs to be propagated to the caller.c

Please be aware that return codes of the Request and Response methods are not treated as errors from the point of view of SOME/IP. This means that the message type is still 0x80 if a request/response method exits with a return code not equal to 0x00 (message type is still 0x80 if ApplicationError of AUTOSAR ClientServerOperation is

dExplicit Error Messages shall be used to transport application errors and the response

dIf more detailed error information (apart from an error code encoded in the Return Code field) needs to be propagated to the caller, an ERROR message (Message type 0x81) shall be used. The payload of the Error Message shall be filled with serialized error specific data, e.g. an exception string, or other error information. This additional error information shall be modeled in the interface description, or defined by the stan-

This can be used to handle all different application errors that might occur in the server. In addition, problems with the communication medium or intermediate components (e.g. switches) may occur, which have to be handled e.g. by means of reliable trans-

dOnly responses (Response Messages (message type 0x80) and Error Messages (message type 0x81) shall use the return code field to carry a return code to the request

74 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

All messages have a return code field in their header. (See chapter [4.1.2\)](#page-15-3)

dAll other messages than 0x80 and 0x81 shall set this field to 0x00.c

data or generic SOME/IP errors from the provider to the caller of a method.c

**Note:**

dard.c

port.

different from E\_OK).

<span id="page-73-0"></span>**[PRS\_SOMEIP\_00902]**

<span id="page-73-1"></span>**[PRS\_SOMEIP\_00903]**

<span id="page-73-2"></span>**[PRS\_SOMEIP\_00904]**

<span id="page-73-3"></span>**[PRS\_SOMEIP\_00905]**

*Upstream requirements:* [RS\\_SOMEIP\\_00008](#page-9-4)

*Upstream requirements:* [RS\\_SOMEIP\\_00008](#page-9-4)

*Upstream requirements:* [RS\\_SOMEIP\\_00008](#page-9-4)

*Upstream requirements:* [RS\\_SOMEIP\\_00008](#page-9-4)

For message type see Chapter [4.1.2.7.](#page-22-1)

(Message Type 0x00) they answer.c

<span id="page-74-0"></span>**4.2.6.1 Return Code**

<span id="page-74-1"></span>**[PRS\_SOMEIP\_00187]**

d

0x10 - 0x1f

0x20 - 0x5E

c

*Upstream requirements:* [RS\\_SOMEIP\\_00008](#page-9-4)

<span id="page-74-2"></span>**[PRS\_SOMEIP\_00191] Return Codes**

*Upstream requirements:* [RS\\_SOMEIP\\_00008,](#page-9-4) [RS\\_SOMEIP\\_00024](#page-10-10)

0x01 E\_NOT\_OK An unspecified error occurred

0x0b E\_E2E\_REPEATED Repeated E2E calculation error 0x0c E\_E2E\_WRONG\_SEQUENCE Wrong E2E sequence error 0x0d E\_E2E Not further specified E2E error

0x0f E\_E2E\_NO\_NEW\_DATA No new data for E2E calculation present.

75 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

0x0e E\_E2E\_NOT\_AVAILABLE E2E not available

Generation and handling of return codes shall be configurable.

0x02 E\_UNKNOWN\_SERVICE The requested Service ID is unknown.

0x03 E\_UNKNOWN\_METHOD The requested Method ID is unknown. Service ID is

0x04 E\_NOT\_READY Service ID and Method ID are known. Application

0x05 E\_NOT\_REACHABLE System running the service is not reachable (inter-

0x09 E\_MALFORMED\_MESSAGE Deserialization error, so that payload cannot be de-

0x0a E\_WRONG\_MESSAGE\_TYPE An unexpected message type was received (e.g.

serialized.

REQUEST).

RESERVED Reserved for generic SOME/IP errors. These errors

RESERVED Reserved for specific errors of services and meth-

specification.

0x06 E\_TIMEOUT A timeout occurred (internal error code only).

known.

not running.

nal error code only).

Interface version mismatch

Version of SOME/IP protocol not supported

REQUEST\_NO\_RETURN for a method defined as

will be specified in future versions of this document.

ods. These errors are specified by the interface

**ID Name Description** 0x00 E\_OK No error occurred

dThe return code shall be UINT8.c

0x07 E\_WRONG\_PROTOCOL\_ VERSION

0x08 E\_WRONG\_INTERFACE\_ VERSION

<span id="page-75-5"></span>**[PRS\_SOMEIP\_00539]**

<span id="page-75-0"></span>**4.2.6.2 Error Message**

ease testing and debugging.

*Upstream requirements:* [RS\\_SOMEIP\\_00008](#page-9-4)

*Upstream requirements:* [RS\\_SOMEIP\\_00008](#page-9-4)

*Upstream requirements:* [RS\\_SOMEIP\\_00008](#page-9-4)

*Upstream requirements:* [RS\\_SOMEIP\\_00008](#page-9-4)

<span id="page-75-1"></span>**[PRS\_SOMEIP\_00188]**

<span id="page-75-2"></span>**[PRS\_SOMEIP\_00189]**

<span id="page-75-4"></span>**[PRS\_SOMEIP\_00537]**

<span id="page-75-3"></span>**[PRS\_SOMEIP\_00190]**

tifications.c

methods.c

Response.c

an error message.c

exist.

*Upstream requirements:* [RS\\_SOMEIP\\_00008](#page-9-4)

dA SOME/IP error message (i.e. return code 0x01 - 0x1f) shall not be answered with

For more flexible error handling, SOME/IP allows a different message layout specific for Error Messages instead of using the message layout of Response Messages.

• Union of specific exceptions. At least a generic exception without fields needs to

Rationale: The union gives the flexibility to add new exceptions in the future in a typesafe manner. The string is used to transport human readable exception descriptions to

dThe receiver of a SOME/IP message shall not return an error message for events/no-

dThe receiver of a SOME/IP message shall not return an error message for fire&forget

dThe receiver of a SOME/IP message shall not return an error message for events/notifications and fire&forget methods if the Message Type is set incorrectly to Request or

dFor Request/Response methods the error message shall copy over the fields of the SOME/IP header (i.e. Message ID, Request ID, and Interface Version) but not the

76 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

The recommended layout for the exception message is the following:

• Dynamic Length String for exception description.

payload. In addition Message Type and Return Code have to be set to the appropriate

dError handling shall be based on the message type received (e.g. only methods can be answered with a return code) and shall be checked in a defined order of

• The UDP datagram size shall be at least 16 Bytes (minimum size of a SOME/IP

• The value of the length field shall be less than or equal to the remaining bytes in

dSOME/IP messages shall be checked by error processing. This does not include the application based error handling but just covers the error handling in messaging and

77 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

dFor SOME/IP messages received over UDP, the following shall be checked:

values.c

<span id="page-76-0"></span>**4.2.6.3 Error Processing Overview**

the UDP datagram payload

*Upstream requirements:* [RS\\_SOMEIP\\_00008,](#page-9-4) [RS\\_SOMEIP\\_00014](#page-10-13)

*Upstream requirements:* [RS\\_SOMEIP\\_00008,](#page-9-4) [RS\\_SOMEIP\\_00014](#page-10-13)

If one check fails, a malformed error shall be issued.c

*Upstream requirements:* [RS\\_SOMEIP\\_00008,](#page-9-4) [RS\\_SOMEIP\\_00014](#page-10-13)

An overview of the error processing is shown in Figure [4.12.](#page-77-1)

<span id="page-76-2"></span>**[PRS\_SOMEIP\_00576]**

[\[PRS\\_SOMEIP\\_00195\]](#page-76-1).c

<span id="page-76-3"></span>**[PRS\_SOMEIP\_00910]**

message)

<span id="page-76-1"></span>**[PRS\_SOMEIP\_00195]**

RPC.c

<span id="page-77-1"></span>**Figure 4.12: Message Validation and Error Handling in SOME/IP**

dWhen one of the errors specified in [\[PRS\\_SOMEIP\\_00195\]](#page-76-1) occurs while receiving SOME/IP messages over TCP, the receiver shall check the TCP connection and shall

*Upstream requirements:* [RS\\_SOMEIP\\_00008,](#page-9-4) [RS\\_SOMEIP\\_00014](#page-10-13)

Checking the TCP connection might include the following:

• Checking whether data is received for e.g. other Eventgroups.

• Sending out a Magic Cookie message and waiting for the TCP ACK.

78 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-77-0"></span>**[PRS\_SOMEIP\_00614]**

Rational:

restart the TCP connection if needed.c

• Reestablishing the TCP connection

messages (i.e. request and response or error).

signal E\_TIMEOUT to the client application.

Client

Server

reqReceived

<span id="page-78-1"></span>**4.3 Compatibility Rules for Interface Version**

allow for reliable communication.

<span id="page-78-0"></span>**4.2.6.4 Communication Errors and Handling of Communication Errors**

• Maybe — the message might reach the communication partner

When considering the transport of RPC messages different reliability semantics exist:

• At least once — the message reaches the communication partner at least once

• Exactly once — the message reaches the communication partner exactly once

When using the above terms, in regard to Request/Response the term applies to both

While different implementations may implement different approaches, SOME/IP currently achieves "maybe" reliability when using the UDP binding and "exactly once" reliability when using the TCP binding. Further error handling is left to the application.

For "maybe" reliability, only a single timeout is needed, when using request/response communication in combination of UDP as transport protocol. Figure [4.13](#page-78-2) shows the state machines for "maybe" reliability. The client's SOME/IP implementation has to wait for the response for a specified timeout. If the timeout occurs SOME/IP shall

<span id="page-78-2"></span>processing

**Figure 4.13: State Machines for Reliability "Maybe"**

For "exactly once" reliability the TCP binding may be used, since TCP was defined to

The Interface Version identifies the Payload format. The Payload format is affected by

79 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

waitingForResponse

/ sendReq rspReceived

rspTimeout

/ sendRsp

Error: NoResponse

• the Service Interface specification

*Upstream requirements:* [RS\\_SOMEIP\\_00003](#page-9-3)

• required by application design

*Upstream requirements:* [RS\\_SOMEIP\\_00003](#page-9-3)

<span id="page-79-0"></span>**[PRS\_SOMEIP\_00937]**

c

load format.

Note:

<span id="page-79-1"></span>**[PRS\_SOMEIP\_00938]**

expected locations.

fields, padding, TLV, SOME/IP-TP).

• incompatible changes in the Payload format

• incompatible changes in the service behaviour

• the serialization configuration (e.g. usage of variable size arrays, size of length

Note: The Interface Version shall not be increased for compatible changes in the Pay-

dThe rules in [\[PRS\\_SOMEIP\\_00758\]](#page-80-0) shall define the compatibility of changes of the payload format. For complex data types the rules shall be applied recursively. X de-

This table is based on the specification of the SOME/IP protocol. As a rule of thumb, interfaces are compatible if the receiver of data finds all expected information on the

80 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

notes a compatible change, an empty cell denotes an incompatible change.c

dThe Interface Version shall be increased for any of the following reasons:

**Classes of Protocol / Serialization Capa-**

**bilities**

**Serialization**

**Transmitter**

Add a struct member **not** to the end of the struct [MAXIMUM-MESSAGE-SIZE \(MMS\)](#page-82-0) X X X Add a struct member to the end of the toplevel struct [MAXIMUM-MESSAGE-SIZE \(MMS\)](#page-82-0) X X X X X Add a struct member to the end of a sub-struct [MAXIMUM-MESSAGE-SIZE \(MMS\)](#page-82-0) X X X X Remove struct member **not** from the end of the struct [MAXIMUM-MESSAGE-SIZE \(MMS\)](#page-82-0) X X X

[MAXIMUM-MESSAGE-SIZE \(MMS\)](#page-82-0) X X X X X Remove struct member from the end of a sub-struct [MAXIMUM-MESSAGE-SIZE \(MMS\)](#page-82-0) X X X X Reorder struct members X X X X

Add a new union member with previously unused type selector X X X X Remove union member with highest type selector X X X X

Add new enumeration values[ENUM-REMARK](#page-82-1) X X X X

81 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

Remove enumeration values[ENUM-REMARK](#page-82-1) X X X X Increase the length of a fixed size array X X X Decrease the length of a fixed size array X X X 5

Remove struct member from the end of the toplevel struc[t](#page-82-0)

• to a semantically different one (e.g. integer to struct, integer to float, string to

Change the non-highest union member (redefine or remove)

• size of length field of array, struct or union type selector

Change existing enumeration values[ENUM-REMARK](#page-82-1)

**Receiver**

**Serialization**

**Transmitter**

**Receiver**

**Serialization**

**Transmitter**

**Receiver**

**Serialization**

**Transmitter**

**Receiver**

 **with TLV and optional**

 **members**

 **with TLV**

 **with length fields**

 **without length fields**

<span id="page-80-0"></span>**[PRS\_SOMEIP\_00758] Compatibility of changes of the payload format**

*Upstream requirements:* [RS\\_SOMEIP\\_00003](#page-9-3)

d

**Change of Interface**

Change of data type:

• byte order

• to a larger one (e.g. uint8 to uint16) • to a smaller one (e.g. uint16 to uint8

string with different character size)

• number of dimensions of arrays

**Classes of Protocol / Serialization Capa-**

**bilities**

**Serialization**

**Transmitter**

**Receiver**

**Serialization**

**Transmitter**

**Receiver**

**Serialization**

**Transmitter**

X X X X X

X X X X X

**Receiver**

**Serialization**

**Transmitter**

X X X

X X X

**Receiver**

 **with TLV and optional**

 **members**

 **with TLV**

 **with length fields**

 **without length fields**

4

Increase the length of a fixed size string[ZERO-TERMINATED](#page-82-2) X X X Decrease the length of a fixed size string[ZERO-TERMINATED](#page-82-2) X X X Decrease maximum length of variable size string N/A N/A X X X Increase maximum length of variable size string N/A N/A X X X Change maximum length of variable size array N/A N/A X X X X X X

Reorder arguments of methods X X X X

Add return codes of a method X X X X Remove return codes of a method X X X X Change of the name of a service interface, method or event X X X X X X X X Add event ot eventgroup X X X X Remove event from eventgroup X X X X

Remove notifier from a field <sup>X</sup> <sup>X</sup> <sup>X</sup> <sup>X</sup>

Add notifier to a field <sup>X</sup> <sup>X</sup> <sup>X</sup> <sup>X</sup> Extend service interface by new method, event or field X X X X Remove method, event or field from a service interface X X X X 5

82 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

Change optionality of argument N/A N/A N/A N/A N/A N/A

**Change of Interface**

Add argument **not** to the end of the argument list of a method request Remove argument **not** from the end of the argument list of a method reponse

Remove argument **not** from the end of the argument list of a method request Add argument **not** from the end of the argument list of a method response

Remove argument from the end of the argument list of a method request Add argument from the end of the argument list of a method response

[MAXIMUM-MESSAGE-SIZE \(MMS\),](#page-82-0) [OPTIONAL-METHOD-ARGUMENTS-REMARK](#page-82-3)

[OPTIONAL-METHOD-ARGUMENTS-REMARK,](#page-82-3) [DEFAULT-VALUE](#page-82-4)

Change the return type of a method (e.g void to uint8)

[OPTIONAL-METHOD-ARGUMENTS-REMARK](#page-82-3)

Add setter or getter to a field

Remove setter or getter from a field

Add argument to the end of the argument list of a method request Remove argument from the end of the argument list of a method reponse [MAXIMUM-MESSAGE-SIZE \(MMS\),](#page-82-0) [OPTIONAL-METHOD-ARGUMENTS-REMARK,](#page-82-3) [DEFAULT-VALUE](#page-82-4)

**Classes of Protocol / Serialization Capa-**

**bilities**

**Serialization**

**Transmitter**

**Receiver**

**Serialization**

**Transmitter**

**Receiver**

**Serialization**

**Transmitter**

**Receiver**

**Serialization**

**Transmitter**

**Receiver**

 **with TLV and optional**

 **members**

 **with TLV**

 **with length fields**

 **without length fields**

4

Reuse data ID of previously removed argument N/A N/A N/A N/A

<span id="page-82-1"></span>ENUM-REMARK: The "Receiver" of an Enumeration needs to know all values it can re-

<span id="page-82-0"></span>MAXIMUM-MESSAGE-SIZE (MMS): The compability in Classic Platform is limited by the maximum configured size of message. This means that if the message size is configured larger than necessary, additional text could be added and, independently of the message size

<span id="page-82-3"></span>OPTIONAL-METHOD-ARGUMENTS-REMARK: See note above [\[PRS\\_SOMEIP\\_00230\]](#page-29-3).

<span id="page-82-2"></span>ZERO-TERMINATED: Strings are terminated with a "\0"-character(see [\[PRS\\_SOMEIP\\_00373\]](#page-39-5),

The column "Transmitter" refers to the side transmitting a SOME/IP message, which can be the transmitter of an event (provider of the interface) or the method arguments used by the caller of a method (user of the interface) or the method result returned by the callee of a method (provider of the interface). The column "Receiver" refers to the side receiving a SOME/IP message, which can be the receiver of an event (user of the interface) or the method arguments forwarded to the callee of a method (provider of the

83 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-82-4"></span>DEFAULT-VALUE: A default value is required for this change to be compatible.

[\[PRS\\_SOMEIP\\_00911\]](#page-50-1), [\[PRS\\_SOMEIP\\_00912\]](#page-50-2) and [\[PRS\\_SOMEIP\\_00913\]](#page-50-3))

ceive, while the "Transmitter" does not have to send all values the "Receiver" knows.

**Change of Interface**

Change data ID of argument

The following legend to the table applies:

on tag, can be replaced by a new one.

Change Method ID

c

interface) or the method result forwarded to the caller of a message (user of the interface). For fields, compatibility is only given if both the "Transmitter" and the "Receiver" columns are marked as compatible, because the same content will be transmitted by the side defined by the provider of the interface (notification event, getter method) and

84 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

the user of the interface (setter method).

<span id="page-84-0"></span>**5 Configuration Parameters**

**Parameter Descrip-**

SOMEIPTP\_REASSEMBLY\_

([\[PRS\\_SOMEIP\\_00378\]](#page-84-1))

TP segments.c

TIMEOUT

Configuration Parameters are not handled and described in this document.

dSOME/IP Protocol shall provide a configurable timer SOMEIPTP\_REASSEMBLY\_TIMEOUT for the reception timeout time of SOME/IP-

**in AP**

**Parameter support**

SomeipEventDe-

ployment. segmentReceptionTimeoutTime [TPS\_MANI\_03328], SomeipMethodDe-

ployment. segmentReceptionTimeout-TimeRequest [TPS\_MANI\_03329], SomeipMethodDe-

ployment. segmentReceptionTimeout-TimeResponse [TPS\_MANI\_03330]

**Table 5.1: Mapping Table - SOME/IP Protocol Parameters**

85 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-84-1"></span>**[PRS\_SOMEIP\_00378] SOMEIPTP\_REASSEMBLY\_TIMEOUT** *Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-9-6) [RS\\_SOMEIP\\_00014](#page-10-13)

**tion**

TP

segments

Configurable timer for the reception timeout time between SOME/IP-

AUTOSAR FO R24-11

**Parameter support**

SomeipTpRxTime-

SomeipTpChan-

**in CP**

nel.

outTime see [ECUC\_- SomeIpTp\_00023]

<span id="page-85-0"></span>**6 Protocol usage and guidelines**

SOME/IP supports User Datagram Protocol (UDP) and Transmission Control Protocol (TCP). While UDP is a very lean transport protocol supporting only the most important features (multiplexing and error detecting using a checksum), TCP adds additional features for achieving a reliable communication. TCP not only handles bit errors but

Inside a vehicle many applications requires very short timeout to react quickly. These requirements are better met using UDP because the application itself can handle the unlikely event of errors. For example, in use cases with cyclic data it is often the best approach to just wait for the next data transmission instead of trying to repair the last one. The major disadvantage of UDP is that it does not handle segmentation. Hence,

• Use TCP only if very large chunks of data need to be transported (> 1400 Bytes)

• Use UDP if very hard latency requirements (<100ms) in case of errors is needed

• Use UDP together with SOME/IP-TP if very large chunks of data need to be transported (> 1400 Bytes) and hard latency requirements in the case of errors

• Try using external transport or transfer mechanisms (Network File System, APIX link, 1722, ...) when they are more suited for the use case. In this case SOME/IP can transport a file handle or a comparable identifier. This gives the designer

The transport protocol used is specified by the interface specification on a per-message basis. Methods, Events, and Fields should commonly only use a single transport pro-

dA server may enforce communication policies to protect the server from malicious or unauthorized clients. I.e. the server may reject subscriptions to eventgroups, or

86 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

also segmentation, loss, duplication, reordering, and network congestion.

and no hard latency requirements in the case of errors exists

<span id="page-85-1"></span>**6.1 Choosing the transport protocol**

only being able to transport smaller chunks of data.

additional freedom (e.g. in regard to caching).

<span id="page-85-2"></span>**6.2 Security Considerations for SOME/IP**

*Upstream requirements:* [RS\\_SOMEIP\\_00002](#page-9-2)

method calls from unauthorized clients.c

<span id="page-85-3"></span>**[PRS\_SOMEIP\_00946] Restricting Server Connection from Clients**

Guideline:

exists

tocol.

**Note:** These policies are beyond the scope of this specification. Such policies can be

dA client may enforce communication policies to protect the client from malicious

**Note:** These policies are beyond the scope of this specification. Such policies can be

87 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

based on the IP address of the client or any other means to identify the client.

servers. I.e. the client may deny communication to unauthorized servers.c

based on the IP address of the server or any other means to identify the client.

<span id="page-86-0"></span>**[PRS\_SOMEIP\_00947] Restricting Client Connection to Server**

*Upstream requirements:* [RS\\_SOMEIP\\_00002](#page-9-2)

<span id="page-87-0"></span>**A Change history of AUTOSAR traceable items**

SOMEIPTP\_REASSEMBLY\_TIMEOUT

SOME/IP payload size using UDP

Maximum segement length

**Table A.1: Added Specification Items in R24-11**

Union (length field, type selector field and payload)

Compatibility of changes of the payload format

5

88 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

links in the document.

**AUTOSAR Release R24-11**

<span id="page-87-2"></span>**A.1.1 Added Specification Items in R24-11**

.

IP message

<span id="page-87-3"></span>**A.1.2 Changed Specification Items in R24-11**

**Number Heading**

**Number Heading**

[\[PRS\\_SOMEIP\\_-](#page-84-1)

[\[PRS\\_SOMEIP\\_-](#page-66-0)

[\[PRS\\_SOMEIP\\_-](#page-50-4)

[\[PRS\\_SOMEIP\\_-](#page-52-4)

[\[PRS\\_SOMEIP\\_-](#page-24-2)

[\[PRS\\_SOMEIP\\_-](#page-46-2)

[\[PRS\\_SOMEIP\\_-](#page-55-2)

[\[PRS\\_SOMEIP\\_-](#page-61-5)

[\[PRS\\_SOMEIP\\_-](#page-80-0)

[\[PRS\\_SOMEIP\\_-](#page-49-2)

[\[PRS\\_SOMEIP\\_-](#page-72-3)

[00119\]](#page-46-2)

[00706\]](#page-55-2)

[00730\]](#page-61-5)

[00758\]](#page-80-0)

[00900\]](#page-49-2)

[00901\]](#page-72-3)

[00378\]](#page-84-1)

[00379\]](#page-66-0)

[00380\]](#page-50-4)

[00381\]](#page-52-4)

[00382\]](#page-24-2)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-87-1"></span>**A.1 Traceable item history of this document according to**

Behaviour if a required member/argument is missing in the received SOME/

Behaviour if a required element is missing in the received SOME/IP message

4

**Table A.2: Changed Specification Items in R24-11**

**Table A.3: Deleted Specification Items in R24-11**

<span id="page-88-1"></span>**A.2 Traceable item history of this document according to**

Compatibility of changes of the payload format

**Table A.4: Added Specification Items in R23-11**

89 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**Number Heading**

**Number Heading**

<span id="page-88-0"></span>**A.1.3 Deleted Specification Items in R24-11**

**AUTOSAR Release R23-11**

<span id="page-88-2"></span>**A.2.1 Added Specification Items in R23-11**

Message ID header field

Return Codes

**Number Heading**

[\[PRS\\_SOMEIP\\_-](#page-73-1)

[\[PRS\\_SOMEIP\\_-](#page-47-0)

[\[PRS\\_SOMEIP\\_-](#page-55-0)

[PRS\_SOMEIP\_-

[PRS\_SOMEIP\_-

[PRS\_SOMEIP\_-

[\[PRS\\_SOMEIP\\_-](#page-17-3)

[\[PRS\\_SOMEIP\\_-](#page-23-3)

[\[PRS\\_SOMEIP\\_-](#page-80-0)

[\[PRS\\_SOMEIP\\_-](#page-24-4)

[\[PRS\\_SOMEIP\\_-](#page-39-6)

[00755\]](#page-17-3)

[00757\]](#page-23-3)

[00758\]](#page-80-0)

[00759\]](#page-24-4)

[00760\]](#page-39-6)

00218]

00908]

00918]

[00903\]](#page-73-1)

[00907\]](#page-47-0)

[00942\]](#page-55-0)

<span id="page-89-0"></span>**A.2.2 Changed Specification Items in R23-11**

<span id="page-89-1"></span>**A.2.3 Deleted Specification Items in R23-11**

**AUTOSAR Release R22-11**

<span id="page-89-3"></span>**A.3.1 Added Specification Items in R22-11**

**Number Heading**

[\[PRS\\_SOMEIP\\_-](#page-17-0)

[00245\]](#page-17-0)

Request ID

Wire Type and type of following data

**Table A.5: Changed Specification Items in R23-11**

<span id="page-89-2"></span>**A.3 Traceable item history of this document according to**

**Table A.6: Added Specification Items in R22-11**

90 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**Number Heading**

[\[PRS\\_SOMEIP\\_-](#page-19-3)

[\[PRS\\_SOMEIP\\_-](#page-43-0)

[\[PRS\\_SOMEIP\\_-](#page-58-0)

[\[PRS\\_SOMEIP\\_-](#page-72-2)

[\[PRS\\_SOMEIP\\_-](#page-31-0)

[\[PRS\\_SOMEIP\\_-](#page-25-1)

[\[PRS\\_SOMEIP\\_-](#page-43-2)

[00046\]](#page-19-3)

[00107\]](#page-43-0)

[00163\]](#page-58-0)

[00183\]](#page-72-2)

[00205\]](#page-31-0)

[00369\]](#page-25-1)

[00376\]](#page-43-2)

none

<span id="page-90-0"></span>**A.3.2 Changed Specification Items in R22-11**

Maximum segement length

<span id="page-90-1"></span>**A.3.3 Deleted Specification Items in R22-11**

**Number Heading**

**Table A.7: Changed Specification Items in R22-11**

**Table A.8: Deleted Specification Items in R22-11**

91 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**Number Heading**

[\[PRS\\_SOMEIP\\_-](#page-18-0)

[\[PRS\\_SOMEIP\\_-](#page-42-0)

[\[PRS\\_SOMEIP\\_-](#page-54-1)

[\[PRS\\_SOMEIP\\_-](#page-34-0)

[\[PRS\\_SOMEIP\\_-](#page-45-0)

[\[PRS\\_SOMEIP\\_-](#page-18-4)

[\[PRS\\_SOMEIP\\_-](#page-18-3)

[\[PRS\\_SOMEIP\\_-](#page-39-0)

[\[PRS\\_SOMEIP\\_-](#page-61-5)

[\[PRS\\_SOMEIP\\_-](#page-21-0)

[\[PRS\\_SOMEIP\\_-](#page-68-0)

[\[PRS\\_SOMEIP\\_-](#page-55-0)

[PRS\_SOMEIP\_-

[PRS\_SOMEIP\_-

00038]

00040]

[00043\]](#page-18-0)

[00101\]](#page-42-0)

[00137\]](#page-54-1)

[00241\]](#page-34-0)

[00300\]](#page-45-0)

[00365\]](#page-18-4)

[00366\]](#page-18-3)

[00374\]](#page-39-0)

[00730\]](#page-61-5)

[00739\]](#page-21-0)

[00922\]](#page-68-0)

[00942\]](#page-55-0)

<span id="page-91-0"></span>[1] Specification of Service Discovery

AUTOSAR\_FO\_TR\_Glossary

<span id="page-91-1"></span>[2] Glossary

AUTOSAR\_CP\_SWS\_ServiceDiscovery

92 of 92 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol