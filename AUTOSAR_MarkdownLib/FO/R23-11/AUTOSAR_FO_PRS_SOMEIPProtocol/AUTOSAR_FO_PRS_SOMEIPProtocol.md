• Clarifications in Payload Compatibility

• Changed [\[PRS\\_SOMEIP\\_00163\]](#page-45-0) to allow sharing of local endpoint between different required service instances of

• Made length field required in dynamic

implementsSOMEIPStringHandling

• [\[PRS\\_SOMEIP\\_00300\]](#page-39-0) extended by

• Corrected serialization with BOM in

5

[\[PRS\\_SOMEIP\\_00374\]](#page-34-0)

• Corrected multiple Bugs in [\[PRS\\_SOMEIP\\_00043\]](#page-17-0), [\[PRS\\_SOMEIP\\_00739\]](#page-19-0), [\[PRS\\_SOMEIP\\_00043\]](#page-17-0), [\[PRS\\_SOMEIP\\_00241\]](#page-29-0), [\[PRS\\_SOMEIP\\_00101\]](#page-36-0), [\[PRS\\_SOMEIP\\_00942\]](#page-42-0) and [\[PRS\\_SOMEIP\\_00922\]](#page-52-0)

**Document Title** SOME/IP Protocol Specification

**Document Change History**

Rules table

arrays

the same service

• Editorial Changes

segmentation

• Removed

uint64

5

1 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

• Clarification of SOME/IP-TP

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 696

2023-11-23 R23-11

2022-11-24 R22-11

4 • Added [\[PRS\\_SOMEIP\\_00245\]](#page-16-0) to correct

• Added Restriction of Server Connection

• Added Restriction of Client Connection

• Clarification on String Handling in

• Removed Draft Status from TLV

• Clarified usage of length field

**–** Support for unit64 / sint64

**–** Contradicting requirements

tag (as successor of

• Editorial Changes

published

5

2 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**–** Error-Codes for E2E-Protection

**–** Serialization of fixed length array data **–** Support for Data Accumulation feature

implementsLegacyStringSerialization

implementsSOMEIPStringHandling)

• Changed Document Status from Final to

• SOME/IP Header shall be encoded in

• Fixed discrepancies between SWS and

• Restricted alignment of variable length arrays to 8, 16, 32, 64, 128 or 256 Bits

mismatch in size of Method-ID

• Editorial Changes

from Clients

to Server

SOME/IP

network byte order

• Editorial Changes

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

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

4

• No content changes

• Improved traceability

• No content changes

• Editorial changes

optional members

• Initial Release

3 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

removed

• Backward-incompatibility statement

• Serialization of Structured Datatypes and Arguments with Identifier and

• Some statements improved

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

2017-03-31 1.1.0

2016-11-30 1.0.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and overview](#page-6-0) 7

[2 Protocol Requirements](#page-8-0) 9

[3 Acronyms and Abbreviations](#page-12-0) 13

[4 Protocol specification](#page-14-0) 15

[4.1 Specification of SOME/IP Message Format \(Serialization\)](#page-14-1) . . . . . . . . 15 [4.1.1 Limitation](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.2 Header](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.2.1 Message ID \[32 Bit\]](#page-16-1) . . . . . . . . . . . . . . . . . . . 17 [4.1.2.2 Method ID \[16 Bit\]](#page-16-2) . . . . . . . . . . . . . . . . . . . . 17 [4.1.2.3 Length \[32 Bit\]](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . 18 [4.1.2.4 Request ID \[32 Bit\]](#page-17-2) . . . . . . . . . . . . . . . . . . . . 18 [4.1.2.5 Protocol Version \[8 Bit\]](#page-19-1) . . . . . . . . . . . . . . . . . . 20 [4.1.2.6 Interface Version \[8 Bit\]](#page-20-0) . . . . . . . . . . . . . . . . . 21 [4.1.2.7 Message Type \[8 Bit\]](#page-20-1) . . . . . . . . . . . . . . . . . . . 21 [4.1.2.8 Return Code \[8 Bit\]](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [4.1.2.9 Payload \[variable size\]](#page-21-1) . . . . . . . . . . . . . . . . . . 22 [4.1.3 Endianess](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.1.4 Serialization of Data Structures](#page-22-0) . . . . . . . . . . . . . . . . . . 23 [4.1.4.1 Basic Datatypes](#page-24-0) . . . . . . . . . . . . . . . . . . . . . 25 [4.1.4.2 Structured Datatypes \(structs\)](#page-24-1) . . . . . . . . . . . . . . 25

[4.1.4.3 Structured Datatypes and Arguments with Identifier](#page-25-0)

[4.2 Specification of SOME/IP Protocol](#page-41-0) . . . . . . . . . . . . . . . . . . . . . 42 [4.2.1 Transport Protocol Bindings](#page-41-1) . . . . . . . . . . . . . . . . . . . . 42 [4.2.1.1 UDP Binding](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . 43 [4.2.1.2 TCP Binding](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . 44 [4.2.1.3 Multiple Service-Instances](#page-45-1) . . . . . . . . . . . . . . . . 46

[4.2.1.4 Transporting large SOME/IP messages of UDP](#page-46-0)

5 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

[4.1.4.4 Strings](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [4.1.4.5 Arrays](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [4.1.4.6 Enumeration](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . 40 [4.1.4.7 Bitfield](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [4.1.4.8 Union / Variant](#page-39-3) . . . . . . . . . . . . . . . . . . . . . . 40

[and optional members \('TLV'\)](#page-25-0) . . . . . . . . . . . . . . 26

[\(SOME/IP-TP\)](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . 47

[2.1 Requirements Traceability](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[1.1 Protocol purpose and objectives](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Applicability of the protocol](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2.1 Constraints and assumptions](#page-6-3) . . . . . . . . . . . . . . . . . . . 7 [1.2.2 Limitations](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3 Dependencies](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.4 Document Structure](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[4.2.2 Request/Response Communication](#page-52-1) . . . . . . . . . . . . . . . 53 [4.2.3 Fire&Forget Communication](#page-53-0) . . . . . . . . . . . . . . . . . . . 54 [4.2.4 Notification Events](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [4.2.4.1 Strategy for sending notifications](#page-54-1) . . . . . . . . . . . . 55 [4.2.5 Fields](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [4.2.6 Error Handling](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [4.2.6.1 Return Code](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . 57 [4.2.6.2 Error Message](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . 58 [4.2.6.3 Error Processing Overview](#page-58-0) . . . . . . . . . . . . . . . 59

[4.2.6.4 Communication Errors and Handling of Communica-](#page-60-0)

[4.3 Compatibility Rules for Interface Version](#page-60-1) . . . . . . . . . . . . . . . . . . 61

[5 Configuration Parameters](#page-65-0) 66

[6 Protocol usage and guidelines](#page-66-0) 67

[A Change history of AUTOSAR traceable items](#page-68-0) 69

[lease R22-11](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [A.1.1 Added Specification Items in R22-11](#page-68-2) . . . . . . . . . . . . . . . 69 [A.1.2 Changed Specification Items in R22-11](#page-68-3) . . . . . . . . . . . . . 69 [A.1.3 Deleted Specification Items in R22-11](#page-69-0) . . . . . . . . . . . . . . 70

[lease R23-11](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [A.2.1 Added Specification Items in R23-11](#page-69-2) . . . . . . . . . . . . . . . 70 [A.2.2 Changed Specification Items in R23-11](#page-70-0) . . . . . . . . . . . . . 71 [A.2.3 Deleted Specification Items in R23-11](#page-70-1) . . . . . . . . . . . . . . 71

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-68-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-69-1)

6 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

[6.1 Choosing the transport protocol](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . 67 [6.2 Transporting CAN and FlexRay Frames](#page-66-2) . . . . . . . . . . . . . . . . . . . 67 [6.3 Insert Padding for structs](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [6.4 Security Considerations for SOME/IP](#page-67-1) . . . . . . . . . . . . . . . . . . . . 68

[tion Errors](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . 61

<span id="page-6-0"></span>**1 Introduction and overview**

<span id="page-6-1"></span>**1.1 Protocol purpose and objectives**

to the SOME/IP specification.

• Is scalable from tiny to large platforms

<span id="page-6-2"></span>**1.2 Applicability of the protocol**

<span id="page-6-3"></span>**1.2.1 Constraints and assumptions**

**(SOME/IP)"**.

shall not be used.

world

ble

This protocol specification specifies the format, message sequences and semantics of the AUTOSAR Protocol **"Scalable service-Oriented MiddlewarE over IP**

SOME/IP is an automotive/embedded communication protocol which supports remote procedure calls, event notifications and the underlying serialization/wire format. The only valid abbreviation is SOME/IP. Other abbreviations (e.g. Some/IP) are wrong and

The basic motivation to specify "Yet another RPC-Mechanism" instead of using an

• Fulfills the hard requirements regarding resource consumption in an embedded

• Is compatible through as many use-cases and communication partners as possi-

• compatible with AUTOSAR at least on the wire-format level; i.e. can communicate with PDUs AUTOSAR can receive and send without modification to the AUTOSAR standard. The mappings within AUTOSAR shall be chosen according

SOME/IP shall be implemented on different operating system (i.e. AUTOSAR, GENIVI, and OSEK) and even embedded devices without operating system. SOME/IP shall be used for inter-ECU Client/Server Serialization. An implementation of SOME/IP allows

The "Support for serialization of extensible data structs" has been introduced - which SOME/IP serializers based on AUTOSAR Foundation Standard 1.0.0 (AUTOSAR Classic Standard 4.3.0) cannot process. To indicate this interoperability issue

7 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

AUTOSAR to parse the RPC PDUs and transport the signals to the application.

existing infrastructure/technology is the goal to have a technology that:

• Provides the features required by automotive use-cases

[\[PRS\\_SOMEIP\\_00220\]](#page-30-0) requires to increase the major interface version of the respec-

This document gives a holistic overview over SOME/IP but doesn't state any require-

Please be aware that not all parts of SOME/IP may be implemented in AUTOSAR.

ments towards any implementation of BSW modules.

There are no dependencides to AUTOSAR SWS modules.

**Specification of SOME/IP on wire-format (Serialization)**

• Rules that govern the RPC for SOME/IP

The SOME/IP PRS will describe the following two aspects of SOME/IP.

• How the different data types are serialized as per SOME/IP

**Specification of Protocol for Event and RPC-based communication**

8 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

tive serialized data.

<span id="page-7-0"></span>**1.2.2 Limitations**

<span id="page-7-1"></span>**1.3 Dependencies**

<span id="page-7-2"></span>**1.4 Document Structure**

• Structure of Header Format

• Transport Protocol

[\[PRS\\_SOMEIP\\_00703\]](#page-18-0) [\[PRS\\_SOMEIP\\_00909\]](#page-55-2)

[\[PRS\\_SOMEIP\\_00053\]](#page-20-2) [\[PRS\\_SOMEIP\\_00758\]](#page-61-0) [\[PRS\\_SOMEIP\\_00937\]](#page-61-1) [\[PRS\\_SOMEIP\\_00938\]](#page-61-2)

[\[PRS\\_SOMEIP\\_00925\]](#page-54-2) [\[PRS\\_SOMEIP\\_00926\]](#page-54-3)

[\[PRS\\_SOMEIP\\_00171\]](#page-53-1) [\[PRS\\_SOMEIP\\_00924\]](#page-53-2)

[\[PRS\\_SOMEIP\\_00920\]](#page-52-2) [\[PRS\\_SOMEIP\\_00921\]](#page-52-3) [\[PRS\\_SOMEIP\\_00922\]](#page-52-0) [\[PRS\\_SOMEIP\\_00923\]](#page-53-3) [\[PRS\\_SOMEIP\\_00927\]](#page-53-4) [\[PRS\\_SOMEIP\\_00928\]](#page-53-5)

[\[PRS\\_SOMEIP\\_00055\]](#page-20-3) [\[PRS\\_SOMEIP\\_00058\]](#page-21-3) [\[PRS\\_SOMEIP\\_00187\]](#page-56-1) [\[PRS\\_SOMEIP\\_00188\]](#page-58-1) [\[PRS\\_SOMEIP\\_00189\]](#page-58-2) [\[PRS\\_SOMEIP\\_00190\]](#page-58-3) [\[PRS\\_SOMEIP\\_00191\]](#page-56-2) [\[PRS\\_SOMEIP\\_00195\]](#page-58-4) [\[PRS\\_SOMEIP\\_00537\]](#page-58-5) [\[PRS\\_SOMEIP\\_00539\]](#page-57-1) [\[PRS\\_SOMEIP\\_00576\]](#page-58-6) [\[PRS\\_SOMEIP\\_00614\]](#page-59-0) [\[PRS\\_SOMEIP\\_00701\]](#page-20-4) [\[PRS\\_SOMEIP\\_00757\]](#page-21-4) [\[PRS\\_SOMEIP\\_00901\]](#page-56-3) [\[PRS\\_SOMEIP\\_00902\]](#page-56-4) [\[PRS\\_SOMEIP\\_00903\]](#page-56-5) [\[PRS\\_SOMEIP\\_00904\]](#page-56-6) [\[PRS\\_SOMEIP\\_00905\]](#page-56-7) [\[PRS\\_SOMEIP\\_00910\]](#page-58-7)

[\[PRS\\_SOMEIP\\_00179\]](#page-55-4) [\[PRS\\_SOMEIP\\_00180\]](#page-55-5) [\[PRS\\_SOMEIP\\_00181\]](#page-55-6) [\[PRS\\_SOMEIP\\_00182\]](#page-55-7) [\[PRS\\_SOMEIP\\_00183\]](#page-55-3) [\[PRS\\_SOMEIP\\_00909\]](#page-55-2)

[\[PRS\\_SOMEIP\\_00137\]](#page-42-2) [\[PRS\\_SOMEIP\\_00139\]](#page-42-3) [\[PRS\\_SOMEIP\\_00140\]](#page-42-4) [\[PRS\\_SOMEIP\\_00141\]](#page-42-5) [\[PRS\\_SOMEIP\\_00142\]](#page-42-6) [\[PRS\\_SOMEIP\\_00154\]](#page-43-1) [\[PRS\\_SOMEIP\\_00160\]](#page-43-2) [\[PRS\\_SOMEIP\\_00535\]](#page-42-7) [\[PRS\\_SOMEIP\\_00706\]](#page-43-3) [\[PRS\\_SOMEIP\\_00707\]](#page-43-4) [\[PRS\\_SOMEIP\\_00708\]](#page-43-5) [\[PRS\\_SOMEIP\\_00709\]](#page-43-6) [\[PRS\\_SOMEIP\\_00710\]](#page-43-7) [\[PRS\\_SOMEIP\\_00711\]](#page-43-8) [\[PRS\\_SOMEIP\\_00720\]](#page-46-1) [\[PRS\\_SOMEIP\\_00721\]](#page-46-2) [\[PRS\\_SOMEIP\\_00722\]](#page-46-3) [\[PRS\\_SOMEIP\\_00723\]](#page-46-4) [\[PRS\\_SOMEIP\\_00724\]](#page-47-0) [\[PRS\\_SOMEIP\\_00725\]](#page-47-1) [\[PRS\\_SOMEIP\\_00726\]](#page-47-2) [\[PRS\\_SOMEIP\\_00727\]](#page-47-3) [\[PRS\\_SOMEIP\\_00728\]](#page-47-4) [\[PRS\\_SOMEIP\\_00729\]](#page-47-5) [\[PRS\\_SOMEIP\\_00730\]](#page-48-0) [\[PRS\\_SOMEIP\\_00731\]](#page-48-1) [\[PRS\\_SOMEIP\\_00732\]](#page-50-0) [\[PRS\\_SOMEIP\\_00733\]](#page-50-1) [\[PRS\\_SOMEIP\\_00734\]](#page-50-2) [\[PRS\\_SOMEIP\\_00735\]](#page-50-3) [\[PRS\\_SOMEIP\\_00736\]](#page-50-4) [\[PRS\\_SOMEIP\\_00738\]](#page-50-5) [\[PRS\\_SOMEIP\\_00740\]](#page-50-6) [\[PRS\\_SOMEIP\\_00741\]](#page-51-0) [\[PRS\\_SOMEIP\\_00742\]](#page-51-1) [\[PRS\\_SOMEIP\\_00743\]](#page-51-2) [\[PRS\\_SOMEIP\\_00744\]](#page-51-3) [\[PRS\\_SOMEIP\\_00745\]](#page-51-4) [\[PRS\\_SOMEIP\\_00746\]](#page-51-5) [\[PRS\\_SOMEIP\\_00747\]](#page-51-6) [\[PRS\\_SOMEIP\\_00749\]](#page-51-7) [\[PRS\\_SOMEIP\\_00750\]](#page-51-8) [\[PRS\\_SOMEIP\\_00751\]](#page-51-9) [\[PRS\\_SOMEIP\\_00752\]](#page-52-4) [\[PRS\\_SOMEIP\\_00753\]](#page-52-5) [\[PRS\\_SOMEIP\\_00754\]](#page-52-6) [\[PRS\\_SOMEIP\\_00940\]](#page-42-8) [\[PRS\\_SOMEIP\\_00942\]](#page-42-0)

[\[PRS\\_SOMEIP\\_00943\]](#page-42-9)

[\[PRS\\_SOMEIP\\_00722\]](#page-46-3)

[\[PRS\\_SOMEIP\\_00183\]](#page-55-3)

<span id="page-8-0"></span>**2 Protocol Requirements**

<span id="page-8-1"></span>**2.1 Requirements Traceability**

<span id="page-8-2"></span>**[RS\_SOMEIP\_00002]** SOME/IP protocol shall provide

<span id="page-8-3"></span>**[RS\_SOMEIP\_00003]** SOME/IP protocol shall provide

<span id="page-8-11"></span>**[RS\_SOMEIP\_00005]** SOME/IP protocol shall support

<span id="page-8-8"></span>**[RS\_SOMEIP\_00006]** SOME/IP protocol shall support

<span id="page-8-7"></span>**[RS\_SOMEIP\_00007]** SOME/IP protocol shall support

<span id="page-8-4"></span>**[RS\_SOMEIP\_00008]** SOME/IP protocol shall support error

<span id="page-8-10"></span>**[RS\_SOMEIP\_00009]** SOME/IP protocol shall support field communication

underneath

<span id="page-8-5"></span>**[RS\_SOMEIP\_00010]** SOME/IP protocol shall support

<span id="page-8-6"></span>**[RS\_SOMEIP\_00011]** SOME/IP protocol shall support

messages of different lengths

5

9 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**Requirement Description Satisfied by**

service interface

communication

<span id="page-8-9"></span>**[RS\_SOMEIP\_00004]** SOME/IP protocol shall support event communication

service-based communication

support of multiple versions of a

different strategies for event

uni-directional RPC communication

bi-directional RPC communication

handling of RPC communication

different transport protocols

[\[PRS\\_SOMEIP\\_00521\]](#page-19-2) [\[PRS\\_SOMEIP\\_00533\]](#page-19-3) [\[PRS\\_SOMEIP\\_00720\]](#page-46-1) [\[PRS\\_SOMEIP\\_00721\]](#page-46-2) [\[PRS\\_SOMEIP\\_00739\]](#page-19-0) [\[PRS\\_SOMEIP\\_00935\]](#page-19-4)

[\[PRS\\_SOMEIP\\_00195\]](#page-58-4) [\[PRS\\_SOMEIP\\_00576\]](#page-58-6) [\[PRS\\_SOMEIP\\_00614\]](#page-59-0) [\[PRS\\_SOMEIP\\_00910\]](#page-58-7)

[\[PRS\\_SOMEIP\\_00138\]](#page-41-2) [\[PRS\\_SOMEIP\\_00162\]](#page-45-2)

[\[PRS\\_SOMEIP\\_00245\]](#page-16-0) [\[PRS\\_SOMEIP\\_00366\]](#page-17-3)

[\[PRS\\_SOMEIP\\_00365\]](#page-17-5) [\[PRS\\_SOMEIP\\_00366\]](#page-17-3)

[\[PRS\\_SOMEIP\\_00191\]](#page-56-2) [\[PRS\\_SOMEIP\\_00907\]](#page-40-0)

[\[PRS\\_SOMEIP\\_00043\]](#page-17-0) [\[PRS\\_SOMEIP\\_00044\]](#page-18-1) [\[PRS\\_SOMEIP\\_00532\]](#page-18-2) [\[PRS\\_SOMEIP\\_00702\]](#page-18-3)

[\[PRS\\_SOMEIP\\_00368\]](#page-21-5) [\[PRS\\_SOMEIP\\_00369\]](#page-22-1)

[\[PRS\\_SOMEIP\\_00030\]](#page-14-4) [\[PRS\\_SOMEIP\\_00031\]](#page-16-4) [\[PRS\\_SOMEIP\\_00034\]](#page-16-3) [\[PRS\\_SOMEIP\\_00042\]](#page-17-6) [\[PRS\\_SOMEIP\\_00043\]](#page-17-0) [\[PRS\\_SOMEIP\\_00046\]](#page-18-4) [\[PRS\\_SOMEIP\\_00050\]](#page-19-6) [\[PRS\\_SOMEIP\\_00051\]](#page-19-7) [\[PRS\\_SOMEIP\\_00052\]](#page-19-8) [\[PRS\\_SOMEIP\\_00053\]](#page-20-2) [\[PRS\\_SOMEIP\\_00055\]](#page-20-3) [\[PRS\\_SOMEIP\\_00058\]](#page-21-3) [\[PRS\\_SOMEIP\\_00141\]](#page-42-5) [\[PRS\\_SOMEIP\\_00245\]](#page-16-0) [\[PRS\\_SOMEIP\\_00365\]](#page-17-5) [\[PRS\\_SOMEIP\\_00366\]](#page-17-3) [\[PRS\\_SOMEIP\\_00367\]](#page-20-5) [\[PRS\\_SOMEIP\\_00521\]](#page-19-2) [\[PRS\\_SOMEIP\\_00532\]](#page-18-2) [\[PRS\\_SOMEIP\\_00533\]](#page-19-3) [\[PRS\\_SOMEIP\\_00701\]](#page-20-4) [\[PRS\\_SOMEIP\\_00702\]](#page-18-3) [\[PRS\\_SOMEIP\\_00703\]](#page-18-0) [\[PRS\\_SOMEIP\\_00704\]](#page-17-7) [\[PRS\\_SOMEIP\\_00723\]](#page-46-4) [\[PRS\\_SOMEIP\\_00724\]](#page-47-0) [\[PRS\\_SOMEIP\\_00725\]](#page-47-1) [\[PRS\\_SOMEIP\\_00726\]](#page-47-2) [\[PRS\\_SOMEIP\\_00727\]](#page-47-3) [\[PRS\\_SOMEIP\\_00728\]](#page-47-4) [\[PRS\\_SOMEIP\\_00739\]](#page-19-0) [\[PRS\\_SOMEIP\\_00755\]](#page-17-4) [\[PRS\\_SOMEIP\\_00757\]](#page-21-4) [\[PRS\\_SOMEIP\\_00931\]](#page-47-6) [\[PRS\\_SOMEIP\\_00932\]](#page-18-5) [\[PRS\\_SOMEIP\\_00933\]](#page-18-6) [\[PRS\\_SOMEIP\\_00934\]](#page-18-7) [\[PRS\\_SOMEIP\\_00935\]](#page-19-4) [\[PRS\\_SOMEIP\\_00936\]](#page-19-5) [\[PRS\\_SOMEIP\\_00940\]](#page-42-8)

[\[PRS\\_SOMEIP\\_00936\]](#page-19-5)

[\[PRS\\_SOMEIP\\_00163\]](#page-45-0)

[\[PRS\\_SOMEIP\\_00755\]](#page-17-4)

[\[PRS\\_SOMEIP\\_00366\]](#page-17-3)

[\[PRS\\_SOMEIP\\_00034\]](#page-16-3)

[\[PRS\\_SOMEIP\\_00034\]](#page-16-3)

[\[PRS\\_SOMEIP\\_00034\]](#page-16-3)

[\[PRS\\_SOMEIP\\_00703\]](#page-18-0)

[\[PRS\\_SOMEIP\\_00759\]](#page-21-6)

[\[PRS\\_SOMEIP\\_00941\]](#page-15-0)

5

10 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

4

**Requirement Description Satisfied by**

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

session handling

receiver side

<span id="page-9-8"></span>**[RS\_SOMEIP\_00012]** SOME/IP protocol shall support

<span id="page-9-12"></span>**[RS\_SOMEIP\_00014]** SOME/IP protocol shall support

<span id="page-9-11"></span>**[RS\_SOMEIP\_00015]** SOME/IP protocol shall support

<span id="page-9-4"></span>**[RS\_SOMEIP\_00016]** SOME/IP protocol shall support

<span id="page-9-5"></span>**[RS\_SOMEIP\_00017]** SOME/IP protocol shall support

<span id="page-9-6"></span>**[RS\_SOMEIP\_00018]** SOME/IP protocol shall support

<span id="page-9-2"></span>**[RS\_SOMEIP\_00022]** SOME/IP protocol shall identify

<span id="page-9-10"></span>**[RS\_SOMEIP\_00024]** SOME/IP protocol shall define

<span id="page-9-1"></span>**[RS\_SOMEIP\_00021]** SOME/IP protocol shall identify RPC

identifiers

identifiers

<span id="page-9-3"></span>**[RS\_SOMEIP\_00023]** SOME/IP protocol shall identify event

identifiers

<span id="page-9-7"></span>**[RS\_SOMEIP\_00025]** SOME/IP protocol shall support the

<span id="page-9-9"></span>**[RS\_SOMEIP\_00026]** SOME/IP protocol shall define the

<span id="page-9-0"></span>**[RS\_SOMEIP\_00027]** SOME/IP protocol shall define the

reserved identifiers

using unique identifiers

header layout of messages

[\[PRS\\_SOMEIP\\_00101\]](#page-36-0) [\[PRS\\_SOMEIP\\_00130\]](#page-40-1) [\[PRS\\_SOMEIP\\_00210\]](#page-29-1) [\[PRS\\_SOMEIP\\_00211\]](#page-29-2) [\[PRS\\_SOMEIP\\_00212\]](#page-28-0) [\[PRS\\_SOMEIP\\_00213\]](#page-28-1) [\[PRS\\_SOMEIP\\_00214\]](#page-28-2) [\[PRS\\_SOMEIP\\_00216\]](#page-30-1) [\[PRS\\_SOMEIP\\_00220\]](#page-30-0) [\[PRS\\_SOMEIP\\_00569\]](#page-23-0) [\[PRS\\_SOMEIP\\_00611\]](#page-22-2) [\[PRS\\_SOMEIP\\_00612\]](#page-23-1) [\[PRS\\_SOMEIP\\_00613\]](#page-24-2) [\[PRS\\_SOMEIP\\_00712\]](#page-25-1) [\[PRS\\_SOMEIP\\_00921\]](#page-52-3) [\[PRS\\_SOMEIP\\_00923\]](#page-53-3)

[\[PRS\\_SOMEIP\\_00222\]](#page-29-3) [\[PRS\\_SOMEIP\\_00569\]](#page-23-0) [\[PRS\\_SOMEIP\\_00611\]](#page-22-2) [\[PRS\\_SOMEIP\\_00612\]](#page-23-1) [\[PRS\\_SOMEIP\\_00613\]](#page-24-2) [\[PRS\\_SOMEIP\\_00730\]](#page-48-0)

[\[PRS\\_SOMEIP\\_00065\]](#page-24-3) [\[PRS\\_SOMEIP\\_00300\]](#page-39-0) [\[PRS\\_SOMEIP\\_00615\]](#page-24-4) [\[PRS\\_SOMEIP\\_00705\]](#page-39-4)

[\[PRS\\_SOMEIP\\_00065\]](#page-24-3) [\[PRS\\_SOMEIP\\_00615\]](#page-24-4)

[\[PRS\\_SOMEIP\\_00065\]](#page-24-3) [\[PRS\\_SOMEIP\\_00615\]](#page-24-4)

[\[PRS\\_SOMEIP\\_00077\]](#page-25-2) [\[PRS\\_SOMEIP\\_00079\]](#page-25-3) [\[PRS\\_SOMEIP\\_00300\]](#page-39-0) [\[PRS\\_SOMEIP\\_00370\]](#page-25-4) [\[PRS\\_SOMEIP\\_00371\]](#page-25-5) [\[PRS\\_SOMEIP\\_00705\]](#page-39-4) [\[PRS\\_SOMEIP\\_00712\]](#page-25-1) [\[PRS\\_SOMEIP\\_00900\]](#page-25-6)

[\[PRS\\_SOMEIP\\_00118\]](#page-40-2) [\[PRS\\_SOMEIP\\_00119\]](#page-40-3) [\[PRS\\_SOMEIP\\_00121\]](#page-40-4) [\[PRS\\_SOMEIP\\_00122\]](#page-40-5) [\[PRS\\_SOMEIP\\_00123\]](#page-40-6) [\[PRS\\_SOMEIP\\_00126\]](#page-40-7) [\[PRS\\_SOMEIP\\_00127\]](#page-40-8) [\[PRS\\_SOMEIP\\_00129\]](#page-40-9) [\[PRS\\_SOMEIP\\_00130\]](#page-40-1) [\[PRS\\_SOMEIP\\_00906\]](#page-40-10) [\[PRS\\_SOMEIP\\_00907\]](#page-40-0) [\[PRS\\_SOMEIP\\_00908\]](#page-40-11) [\[PRS\\_SOMEIP\\_00915\]](#page-41-3) [\[PRS\\_SOMEIP\\_00916\]](#page-41-4)

[\[PRS\\_SOMEIP\\_00099\]](#page-35-1) [\[PRS\\_SOMEIP\\_00101\]](#page-36-0)

[\[PRS\\_SOMEIP\\_00099\]](#page-35-1) [\[PRS\\_SOMEIP\\_00101\]](#page-36-0) [\[PRS\\_SOMEIP\\_00917\]](#page-35-2) [\[PRS\\_SOMEIP\\_00918\]](#page-35-3)

[\[PRS\\_SOMEIP\\_00107\]](#page-37-0) [\[PRS\\_SOMEIP\\_00114\]](#page-38-0) [\[PRS\\_SOMEIP\\_00375\]](#page-37-1) [\[PRS\\_SOMEIP\\_00376\]](#page-37-2) [\[PRS\\_SOMEIP\\_00377\]](#page-37-3) [\[PRS\\_SOMEIP\\_00919\]](#page-39-5)

[\[PRS\\_SOMEIP\\_00084\]](#page-33-1) [\[PRS\\_SOMEIP\\_00085\]](#page-33-2) [\[PRS\\_SOMEIP\\_00086\]](#page-33-3) [\[PRS\\_SOMEIP\\_00087\]](#page-33-4) [\[PRS\\_SOMEIP\\_00372\]](#page-33-5) [\[PRS\\_SOMEIP\\_00373\]](#page-34-1) [\[PRS\\_SOMEIP\\_00374\]](#page-34-0) [\[PRS\\_SOMEIP\\_00760\]](#page-34-2) [\[PRS\\_SOMEIP\\_00911\]](#page-34-3) [\[PRS\\_SOMEIP\\_00912\]](#page-34-4) [\[PRS\\_SOMEIP\\_00913\]](#page-34-5) [\[PRS\\_SOMEIP\\_00948\]](#page-33-6)

[\[PRS\\_SOMEIP\\_00089\]](#page-34-6) [\[PRS\\_SOMEIP\\_00090\]](#page-34-7) [\[PRS\\_SOMEIP\\_00091\]](#page-34-8) [\[PRS\\_SOMEIP\\_00092\]](#page-35-5) [\[PRS\\_SOMEIP\\_00093\]](#page-35-6) [\[PRS\\_SOMEIP\\_00094\]](#page-35-7) [\[PRS\\_SOMEIP\\_00095\]](#page-35-8) [\[PRS\\_SOMEIP\\_00914\]](#page-35-9)

[\[PRS\\_SOMEIP\\_00042\]](#page-17-6) [\[PRS\\_SOMEIP\\_00079\]](#page-25-3) [\[PRS\\_SOMEIP\\_00094\]](#page-35-7) [\[PRS\\_SOMEIP\\_00208\]](#page-28-3) [\[PRS\\_SOMEIP\\_00221\]](#page-28-4) [\[PRS\\_SOMEIP\\_00370\]](#page-25-4)

[\[PRS\\_SOMEIP\\_00050\]](#page-19-6) [\[PRS\\_SOMEIP\\_00051\]](#page-19-7)

[\[PRS\\_SOMEIP\\_00944\]](#page-35-4)

[\[PRS\\_SOMEIP\\_00945\]](#page-39-6)

[\[PRS\\_SOMEIP\\_00945\]](#page-39-6)

[\[PRS\\_SOMEIP\\_00052\]](#page-19-8)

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

11 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

transporting structured data types

<span id="page-10-2"></span>**[RS\_SOMEIP\_00028]** SOME/IP protocol shall specify the

<span id="page-10-3"></span>**[RS\_SOMEIP\_00029]** SOME/IP protocol shall specify how

<span id="page-10-4"></span>**[RS\_SOMEIP\_00030]** SOME/IP protocol shall support

<span id="page-10-5"></span>**[RS\_SOMEIP\_00031]** SOME/IP protocol shall support

<span id="page-10-6"></span>**[RS\_SOMEIP\_00032]** SOME/IP protocol shall support

<span id="page-10-7"></span>**[RS\_SOMEIP\_00033]** SOME/IP protocol shall support

<span id="page-10-13"></span>**[RS\_SOMEIP\_00034]** SOME/IP protocol shall support

<span id="page-10-11"></span>**[RS\_SOMEIP\_00035]** SOME/IP protocol shall support

<span id="page-10-10"></span>**[RS\_SOMEIP\_00036]** SOME/IP protocol shall support

<span id="page-10-12"></span>**[RS\_SOMEIP\_00037]** SOME/IP protocol shall support

<span id="page-10-8"></span>**[RS\_SOMEIP\_00038]** SOME/IP protocol shall support

<span id="page-10-9"></span>**[RS\_SOMEIP\_00039]** SOME/IP protocol shall support

<span id="page-10-0"></span>**[RS\_SOMEIP\_00040]** SOME/IP protocol shall support

<span id="page-10-1"></span>**[RS\_SOMEIP\_00041]** SOME/IP protocol shall provide

protocol

length

fixed length

flexible length

flexible length

4

**Table 2.1: RequirementsTracing**

12 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

[\[PRS\\_SOMEIP\\_00930\]](#page-54-4)

[\[PRS\\_SOMEIP\\_00244\]](#page-30-5)

[\[PRS\\_SOMEIP\\_00201\]](#page-26-0) [\[PRS\\_SOMEIP\\_00202\]](#page-26-1) [\[PRS\\_SOMEIP\\_00203\]](#page-26-2) [\[PRS\\_SOMEIP\\_00204\]](#page-27-0) [\[PRS\\_SOMEIP\\_00205\]](#page-27-1) [\[PRS\\_SOMEIP\\_00206\]](#page-27-2) [\[PRS\\_SOMEIP\\_00208\]](#page-28-3) [\[PRS\\_SOMEIP\\_00210\]](#page-29-1) [\[PRS\\_SOMEIP\\_00211\]](#page-29-2) [\[PRS\\_SOMEIP\\_00212\]](#page-28-0) [\[PRS\\_SOMEIP\\_00213\]](#page-28-1) [\[PRS\\_SOMEIP\\_00214\]](#page-28-2) [\[PRS\\_SOMEIP\\_00216\]](#page-30-1) [\[PRS\\_SOMEIP\\_00217\]](#page-30-2) [\[PRS\\_SOMEIP\\_00218\]](#page-30-3) [\[PRS\\_SOMEIP\\_00220\]](#page-30-0) [\[PRS\\_SOMEIP\\_00221\]](#page-28-4) [\[PRS\\_SOMEIP\\_00222\]](#page-29-3) [\[PRS\\_SOMEIP\\_00223\]](#page-30-4) [\[PRS\\_SOMEIP\\_00224\]](#page-28-5) [\[PRS\\_SOMEIP\\_00225\]](#page-28-6) [\[PRS\\_SOMEIP\\_00226\]](#page-28-7) [\[PRS\\_SOMEIP\\_00227\]](#page-28-8) [\[PRS\\_SOMEIP\\_00228\]](#page-29-4) [\[PRS\\_SOMEIP\\_00229\]](#page-29-5) [\[PRS\\_SOMEIP\\_00230\]](#page-26-3) [\[PRS\\_SOMEIP\\_00231\]](#page-26-4) [\[PRS\\_SOMEIP\\_00241\]](#page-29-0) [\[PRS\\_SOMEIP\\_00242\]](#page-29-6) [\[PRS\\_SOMEIP\\_00243\]](#page-29-7)

[\[PRS\\_SOMEIP\\_00367\]](#page-20-5) [\[PRS\\_SOMEIP\\_00729\]](#page-47-5) [\[PRS\\_SOMEIP\\_00730\]](#page-48-0) [\[PRS\\_SOMEIP\\_00731\]](#page-48-1) [\[PRS\\_SOMEIP\\_00732\]](#page-50-0) [\[PRS\\_SOMEIP\\_00733\]](#page-50-1) [\[PRS\\_SOMEIP\\_00734\]](#page-50-2) [\[PRS\\_SOMEIP\\_00735\]](#page-50-3) [\[PRS\\_SOMEIP\\_00736\]](#page-50-4) [\[PRS\\_SOMEIP\\_00738\]](#page-50-5) [\[PRS\\_SOMEIP\\_00740\]](#page-50-6) [\[PRS\\_SOMEIP\\_00741\]](#page-51-0) [\[PRS\\_SOMEIP\\_00742\]](#page-51-1) [\[PRS\\_SOMEIP\\_00743\]](#page-51-2) [\[PRS\\_SOMEIP\\_00744\]](#page-51-3) [\[PRS\\_SOMEIP\\_00745\]](#page-51-4) [\[PRS\\_SOMEIP\\_00746\]](#page-51-5) [\[PRS\\_SOMEIP\\_00747\]](#page-51-6) [\[PRS\\_SOMEIP\\_00749\]](#page-51-7) [\[PRS\\_SOMEIP\\_00750\]](#page-51-8) [\[PRS\\_SOMEIP\\_00751\]](#page-51-9) [\[PRS\\_SOMEIP\\_00752\]](#page-52-4) [\[PRS\\_SOMEIP\\_00753\]](#page-52-5) [\[PRS\\_SOMEIP\\_00754\]](#page-52-6)

**Requirement Description Satisfied by**

communication

unicast and multicast based event

serialization of extensible data structs

support for segmented transmission

<span id="page-11-2"></span>**[RS\_SOMEIP\_00042]** SOME/IP protocol shall support

<span id="page-11-1"></span>**[RS\_SOMEIP\_00050]** SOME/IP protocol shall support

<span id="page-11-0"></span>**[RS\_SOMEIP\_00051]** SOME/IP protocol shall provide

of large data

<span id="page-12-0"></span>**3 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

Byte Order Mark

Event

Request/Response communica-

specification that are not included in the [\[1,](#page-71-0) AUTOSAR glossary].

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

Notifier Sends out event message with the fields value on change, on

Service A logical combination of zero or more methods, zero or more events, and zero or more fields. Service Interface the formal specification of the service including its methods,

Eventgroup A logical grouping of events and notification events of fields inside

Service Instance Implementation of a service, which can exist more than once in

Server The ECU offering a service instance shall be called server in the context of this service instance. Client The ECU using the service instance of a server shall be called

User Datagram Protocol A standard network protocol using a simple connectionless com-

Union A data structure that dynamically assumes different data types.

13 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

Fire and Forget Requests without response message are called fire&forget.

munication model.

a service in order to allow subscription

the vehicle and more than once on an ECU

client in the context of this service instance.

events, and fields

Getter A Request/Response call that allows read access to a field. Setter A Request/Response call that allows write access to a field.

The byte order mark (BOM) is a Unicode character, U+FEFF byte order mark (BOM), whose appearance as a magic number at the start of a text stream is used to indicate the used encoding.

A uni-directional data transmission that is only invoked on changes or cyclically and is sent from the producer of data to

times on which getter, setter and notifier act upon.

epsilon change, or cyclically based on configuration.

A struct which is serialized without tags. At most, new members can be added in a compatible way at the end of the struct and

A struct which is serialized with tags. New members can be added in a compatible way at arbitrary positions and optional

optional members are not possible.

members are possible.

**Table 3.1: Acronyms and Abbreviations**

14 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**Abbreviation / Acronym: Description:**

TLV Tag Length Value

non-extensible (standard) struct

extensible struct

<span id="page-14-0"></span>**4 Protocol specification**

are executed on provider side.

the value

subscription.

in-vehicle network.

<span id="page-14-2"></span>**4.1.1 Limitation**

<span id="page-14-3"></span>**4.1.2 Header**

• Length [32 Bits]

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

<span id="page-14-1"></span>**4.1 Specification of SOME/IP Message Format (Serialization)**

Reordering of out-of-order segments of a SOME/IP message is not supported.

15 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-14-4"></span>**[PRS\_SOMEIP\_00030]** dThe structure of header layout shall consist of

• Message ID (Service ID/Method ID) [32 Bits]

• Request ID (Client ID/Session ID) [32 Bits]

consist of combinations of zero or multiple events, methods and fields.

Fields are combinations of one or more of the following three

epsilon change, or cyclically based on configuration.

• Protocol Version [8Bits]

• Interface Version [8 Bits]

[\[PRS\\_SOMEIP\\_00030\]](#page-14-4) is shown in the Figure [4.1.](#page-15-1)

between Return Code and Payload.c*[\(RS\\_SOMEIP\\_00027\)](#page-9-0)*

[\[PRS\\_SOMEIP\\_00941\]](#page-15-0) ss shown in the Figure [4.2.](#page-16-5)

<span id="page-15-1"></span>**Figure 4.1: SOME/IP Header Format**

<span id="page-15-0"></span>**[PRS\_SOMEIP\_00941]** dIn case of E2E communication protection being applied, the E2E header is placed after Return Code, depending on the chosen Offset value for the E2E header. The default Offset value is 64 bit, which puts the E2E header exactly

16 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

• Message Type [8 Bits]

• Return Code [8 Bits]

c*[\(RS\\_SOMEIP\\_00027\)](#page-9-0)*

<sup>16</sup> services) and a 16 bit Method

<sup>16</sup> service elements (namely methods and/or

<span id="page-16-5"></span>**Figure 4.2: SOME/IP Header and E2E header Format**

<span id="page-16-4"></span>**[PRS\_SOMEIP\_00031]** dFor interoperability reasons the header layout shall be identical for all implementations of SOME/IP. The fields are presented in transmission order

<span id="page-16-3"></span>**[PRS\_SOMEIP\_00034]** dThe Message ID shall be a 32 Bit identifier that is used to

c*[\(RS\\_SOMEIP\\_00021,](#page-9-1) [RS\\_SOMEIP\\_00022,](#page-9-2) [RS\\_SOMEIP\\_00023,](#page-9-3) [RS\\_SOMEIP\\_-](#page-9-0)*

**Note:** The assignment of the Message ID is up to the user / system designer. However,

<span id="page-16-0"></span>**[PRS\_SOMEIP\_00245]** dThe Message ID header field shall be structured into a 16

events). This structuring of the Message ID header field is illustrated as shown in

17 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

[\[PRS\\_SOMEIP\\_00755\]](#page-17-4).c*[\(RS\\_SOMEIP\\_00016,](#page-9-4) [RS\\_SOMEIP\\_00027\)](#page-9-0)*

the Message ID is assumed be unique for the whole system (i.e. the vehicle).

i.e. the fields on the top left are transmitted first.c*[\(RS\\_SOMEIP\\_00027\)](#page-9-0)*

<span id="page-16-1"></span>**4.1.2.1 Message ID [32 Bit]**

• or to identify an event.

<span id="page-16-2"></span>**4.1.2.2 Method ID [16 Bit]**

• the RPC call to a method of an application

Bit Service ID header field (to distinguish up to 2

ID header field to distinguish up to 2

identify

*[00027\)](#page-9-0)*

**Note:** It is common practise and recommended to split the ID space of the Method ID between Methods and Events/Notifications. Methods would be in the range 0x0000- 0x7FFF (first bit of Method-ID is 0) and Events/Notifications would use the range

Service ID [16 Bit] Method ID [16

**Table 4.1: Structure of the Message ID header field**

Eventgroup is a logical grouping of events and notification events of fields inside a

<span id="page-17-5"></span>**[PRS\_SOMEIP\_00365]** dA SOME/IP Eventgroup shall at least contain one event.c

<span id="page-17-3"></span>**[PRS\_SOMEIP\_00366]** dEvents as well as field notifiers shall be mapped to at least one SOME/IP Eventgroup.c*[\(RS\\_SOMEIP\\_00027,](#page-9-0) [RS\\_SOMEIP\\_00016,](#page-9-4) [RS\\_-](#page-9-5)*

<span id="page-17-6"></span>**[PRS\_SOMEIP\_00042]** dLength field shall contain the length in Byte starting from Request ID/Client ID until the end of the SOME/IP message.c*[\(RS\\_SOMEIP\\_00027,](#page-9-0) [RS\\_-](#page-10-0)*

The Request ID allows a server and client to differentiate multiple parallel uses of the

<span id="page-17-0"></span>**[PRS\_SOMEIP\_00043]** dThe Request ID shall be unique for a request-response pair to differentiate between multiple calls of the same method.c*[\(RS\\_SOMEIP\\_00025,](#page-9-7) [RS\\_-](#page-9-0)*

<span id="page-17-7"></span>**[PRS\_SOMEIP\_00704]** dWhen generating a response message, the provider shall copy the Request ID from the request to the response message.c*[\(RS\\_SOMEIP\\_-](#page-9-0)*

This allows the client to map a response to the issued request even with more than one

18 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

Bit]

0x8000-0x8FFF (first bit of the Method-ID is 1).

c*[\(RS\\_SOMEIP\\_00016,](#page-9-4) [RS\\_SOMEIP\\_00027\)](#page-9-0)*

*[\(RS\\_SOMEIP\\_00027,](#page-9-0) [RS\\_SOMEIP\\_00017\)](#page-9-5)*

service in order to allow subscription.

*[SOMEIP\\_00017,](#page-9-5) [RS\\_SOMEIP\\_00018\)](#page-9-6)*

<span id="page-17-1"></span>**4.1.2.3 Length [32 Bit]**

<span id="page-17-2"></span>**4.1.2.4 Request ID [32 Bit]**

same method, getter or setter.

*[SOMEIP\\_00040\)](#page-10-0)*

*[SOMEIP\\_00027\)](#page-9-0)*

request outstanding.

*[00027\)](#page-9-0)*

**Note:**

<span id="page-17-4"></span>**[PRS\_SOMEIP\_00755] Message ID header field** d

<span id="page-18-1"></span>**[PRS\_SOMEIP\_00044]** dRequest IDs must not be reused until the response has ar-

**Table 4.2: Structure of Request ID**

This means that the implementer of an ECU can define the Client-IDs as required by his implementation and the provider does not need to know this layout or definitions

<span id="page-18-3"></span>**[PRS\_SOMEIP\_00702]** dThe Client ID is the unique identifier for the calling client inside the ECU. The Client ID allows an ECU to differentiate calls from multiple clients to

<span id="page-18-0"></span>**[PRS\_SOMEIP\_00703]** dThe Session ID is a unique identifier that allows to distinguish sequential messages or requests originating from the same sender from each other.c

<span id="page-18-2"></span>**[PRS\_SOMEIP\_00532]** dThe Client ID shall also support being unique in the overall vehicle by having a configurable prefix or fixed value (e.g. the most significant byte of Client ID being the diagnostics address or a configured Client ID for a given

**Table 4.3: Example of Client ID**

<span id="page-18-5"></span>**[PRS\_SOMEIP\_00932]** dIn case Session Handling is not active, the Session ID shall

<span id="page-18-6"></span>**[PRS\_SOMEIP\_00933]** dIn case Session Handling is active, the Session ID shall be

<span id="page-18-7"></span>**[PRS\_SOMEIP\_00934]** dIn case Session Handling is active, the Session ID shall be incremented according to the respective use case (detailed information about dedicated use cases is contained in separate specification items (e.g., [\[PRS\\_SOMEIP\\_00533\]](#page-19-3)).c

19 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

set to a value within the range [0x1, 0xFFFF].c*[\(RS\\_SOMEIP\\_00027\)](#page-9-0)*

Client ID [8 Bits] Session ID [16 Bits]

rived or is not expected to arrive anymore (timeout).c*[\(RS\\_SOMEIP\\_00025\)](#page-9-7)*

Client ID [16 Bits] Session ID [16 Bits]

because he just copies the complete Request-ID in the response.

the same method.c*[\(RS\\_SOMEIP\\_00025,](#page-9-7) [RS\\_SOMEIP\\_00027\)](#page-9-0)*

*[\(RS\\_SOMEIP\\_00002,](#page-8-2) [RS\\_SOMEIP\\_00025,](#page-9-7) [RS\\_SOMEIP\\_00027\)](#page-9-0)*

application/SW-C).c*[\(RS\\_SOMEIP\\_00025,](#page-9-7) [RS\\_SOMEIP\\_00027\)](#page-9-0)*

**Structure of the Request ID**

c*[\(RS\\_SOMEIP\\_00027\)](#page-9-0)*

**Note:**

For example:

Client ID Prefix [8 Bits]

*[\(RS\\_SOMEIP\\_00027\)](#page-9-0)*

be set to 0x00.c*[\(RS\\_SOMEIP\\_00027\)](#page-9-0)*

<span id="page-18-4"></span>**[PRS\_SOMEIP\_00046] Request ID** d

<span id="page-19-3"></span>**[PRS\_SOMEIP\_00533]** dRequest/Response methods shall use session handling with Session IDs. Session ID should be incremented after each call.c*[\(RS\\_SOMEIP\\_00012,](#page-9-8)*

<span id="page-19-2"></span>**[PRS\_SOMEIP\_00521]** dWhen the Session ID reaches 0xFFFF, it shall wrap around

<span id="page-19-0"></span>**[PRS\_SOMEIP\_00739]** dFor request/response methods, a client has to ignore a response if the Session ID of the response does not match the Session ID of the requestc

<span id="page-19-4"></span>**[PRS\_SOMEIP\_00935]** dFor notification messages, a receiver shall ignore the Session ID in case Session Handling is not active.c*[\(RS\\_SOMEIP\\_00012,](#page-9-8) [RS\\_SOMEIP\\_00027\)](#page-9-0)*

<span id="page-19-5"></span>**[PRS\_SOMEIP\_00936]** dFor notification messages, a receiver shall treat the Session ID according to the respective use case (detailed information about dedicated use cases is contained in separate specification items (e.g., [\[PRS\\_SOMEIP\\_00741\]](#page-51-0)) in

The Protocol Version identifies the used SOME/IP Header format (not including the

<span id="page-19-8"></span>**[PRS\_SOMEIP\_00052]** dProtocol Version shall be an 8 Bit field containing the

<span id="page-19-6"></span>**[PRS\_SOMEIP\_00050]** dThe Protocol Version shall be increased, for all incompatible changes in the SOME/IP header. A change is incompatible if a receiver that is based on an older Protocol Version would not discard the message and process it incorrectly.c

Message processing and error handling is defined in chapter 4.2.6.3 (error processing

The Protocol Version itself is part of the SOME/IP Header, therefore the position of the

The Protocol Version shall not be increased for changes that only affect the Payload

<span id="page-19-7"></span>**[PRS\_SOMEIP\_00051]** dThe Protocol Version shall be 1.c*[\(RS\\_SOMEIP\\_00027,](#page-9-0) [RS\\_-](#page-10-1)*

20 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

SOME/IP protocol version.c*[\(RS\\_SOMEIP\\_00027,](#page-9-0) [RS\\_SOMEIP\\_00041\)](#page-10-1)*

case Session Handling is active.c*[\(RS\\_SOMEIP\\_00012,](#page-9-8) [RS\\_SOMEIP\\_00027\)](#page-9-0)*

and start again with 0x01c*[\(RS\\_SOMEIP\\_00012,](#page-9-8) [RS\\_SOMEIP\\_00027\)](#page-9-0)*

*[RS\\_SOMEIP\\_00027\)](#page-9-0)*

*[\(RS\\_SOMEIP\\_00012,](#page-9-8) [RS\\_SOMEIP\\_00027\)](#page-9-0)*

<span id="page-19-1"></span>**4.1.2.5 Protocol Version [8 Bit]**

*[\(RS\\_SOMEIP\\_00027,](#page-9-0) [RS\\_SOMEIP\\_00041\)](#page-10-1)*

protocol version in the header shall not be changed.

Payload format).

**Note:**

**Note:**

**Note:**

format.

*[SOMEIP\\_00041\)](#page-10-1)*

overview)

<span id="page-20-0"></span>**4.1.2.6 Interface Version [8 Bit]**

<span id="page-20-1"></span>**4.1.2.7 Message Type [8 Bit]**

<span id="page-20-3"></span>**[PRS\_SOMEIP\_00055] Message Type field** d

c*[\(RS\\_SOMEIP\\_00008,](#page-8-4) [RS\\_SOMEIP\\_00027\)](#page-9-0)*

*[\(RS\\_SOMEIP\\_00027,](#page-9-0) [RS\\_SOMEIP\\_00051\)](#page-11-0)* **Note:**

on. For details see (Chapter [4.2.1.4\)](#page-46-0)

*[00027\)](#page-9-0)*

(message type 0x02).

**Number Value Description**

0x01 REQUEST\_NO\_RETURN A fire&forget request

0x80 RESPONSE The response message

0x21 TP\_REQUEST\_NO\_RETURN A TP fire&forget request

0xa0 TP\_RESPONSE The TP response message

0x81 ERROR The response containing an error

<span id="page-20-2"></span>**[PRS\_SOMEIP\_00053]** dInterface Version shall be an 8 Bit field that contains the Major

0x00 REQUEST A request expecting a response (even

0x02 NOTIFICATION A request of a notification/event callback

0x20 TP\_REQUEST A TP request expecting a response (even

0x22 TP\_NOTIFICATION A TP request of a notification/event call-

**Table 4.4: Message Types**

<span id="page-20-4"></span>**[PRS\_SOMEIP\_00701]** dRegular request (message type 0x00) shall be answered by a response (message type 0x80), when no error occurred. If errors occur an error message (message type 0x81) shall be sent.c*[\(RS\\_SOMEIP\\_00008,](#page-8-4) [RS\\_SOMEIP\\_-](#page-9-0)*

It is also possible to send a request that does not have a response message (message type 0x01). For updating values through notification a callback interface exists

<span id="page-20-5"></span>**[PRS\_SOMEIP\_00367]** dThe 3rd highest bit of the Message Type (=0x20) shall be called TP-Flag and shall be set to 1 to signal that the current SOME/IP message is a segment. The other bits of the Message Type are set as specified in this Section.c

Segments of the Message Type Request (0x00) have the Message Type (0x20), segments of the Message Type Response (0x80) have the Message Type (0xa0), and so

21 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

0xa1 TP\_ERROR The TP response containing an error

void)

void)

expecting no response

back expecting no response

Version of the Service Interface.c*[\(RS\\_SOMEIP\\_00003,](#page-8-3) [RS\\_SOMEIP\\_00027\)](#page-9-0)*

<span id="page-21-0"></span>**4.1.2.8 Return Code [8 Bit]**

<span id="page-21-4"></span>**[PRS\_SOMEIP\_00757] Return Codes** d

c*[\(RS\\_SOMEIP\\_00008,](#page-8-4) [RS\\_SOMEIP\\_00027\)](#page-9-0)*

<span id="page-21-1"></span>**4.1.2.9 Payload [variable size]**

be specified in the following section.

sizes are automatically supported.

order (big endian).c*[\(RS\\_SOMEIP\\_00026\)](#page-9-9)*

shall be encoded in network byte order (big endian):

<span id="page-21-2"></span>**4.1.3 Endianess**

**Message Type Allowed Return Codes** REQUEST N/A set to 0x00 (E\_OK) REQUEST\_NO\_RETURN N/A set to 0x00 (E\_OK) NOTIFICATION N/A set to 0x00 (E\_OK)

RESPONSE See Return Codes in [\[PRS\\_SOMEIP\\_00191\]](#page-56-2)

0x00 (E\_OK).

*[00027\)](#page-9-0)*

<span id="page-21-3"></span>**[PRS\_SOMEIP\_00058]** dThe Return Code shall be used to signal whether a request was successfully processed. For simplification of the header layout, every message transports the field Return Code. The allowed Return Codes for specific message types are shown [\[PRS\\_SOMEIP\\_00757\]](#page-21-4).c*[\(RS\\_SOMEIP\\_00008,](#page-8-4) [RS\\_SOMEIP\\_-](#page-9-0)*

ERROR See Return Codes in [\[PRS\\_SOMEIP\\_00191\]](#page-56-2). Shall not be

**Table 4.5: Allowed Return Codes for specific Message Types**

In the payload field the parameters are carried. The serialization of the parameters will

The size of the SOME/IP payload field depends on the transport protocol used. With UDP the SOME/IP payload shall be between 0 and 1400 Bytes. The limitation to 1400 Bytes is needed in order to allow for future changes to protocol stack (e.g. changing to IPv6 or adding security means). Since TCP supports segmentation of payloads, larger

<span id="page-21-5"></span>**[PRS\_SOMEIP\_00368]** dAll SOME/IP Header Fields shall be encoded in network byte

<span id="page-21-6"></span>**[PRS\_SOMEIP\_00759]** dThe following fields in the payload of SOME/IP messages

22 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

• the optional length field of extensible structs ([\[PRS\\_SOMEIP\\_00079\]](#page-25-3)),

Payload might consists of data elements for events or parameters for methods.

• the TLV tag ([\[PRS\\_SOMEIP\\_00203\]](#page-26-2)) and the length field ([\[PRS\\_SOMEIP\\_-](#page-28-4) [00221\]](#page-28-4)) of structured datatypes and arguments with identifier and optional mem-

• the optional length field for extensible fixed length arrays ([\[PRS\\_SOMEIP\\_-](#page-35-4)

<span id="page-22-1"></span>**[PRS\_SOMEIP\_00369]** dThe byte order of the parameters inside the payload shall be defined by configuration. An exception is the tag for TLV (as defined by [\[PRS\\_SOMEIP\\_00202\]](#page-26-1) and [\[PRS\\_SOMEIP\\_00203\]](#page-26-2)) which shall have byte order according to [\[PRS\\_SOMEIP\\_00204\]](#page-27-0) and [\[PRS\\_SOMEIP\\_00759\]](#page-21-6).c*[\(RS\\_SOMEIP\\_-](#page-9-9)*

The serialization is based on the parameter list defined by the interface specification. The interface specification defines the exact position of all data structures in the PDU

Alignment is used to align the beginning of data by inserting padding elements after the data in order to ensure that the aligned data starts at certain memory addresses.

There are processor architectures which can access data more efficiently (i.e. master) when they start at addresses which are multiples of a certain number (e.g multiples of

<span id="page-22-2"></span>**[PRS\_SOMEIP\_00611]** dAlignment of data shall be realized by inserting padding elements after the variable size data if the variable size data is not the last element in the

23 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

serialized data stream.c*[\(RS\\_SOMEIP\\_00028,](#page-10-2) [RS\\_SOMEIP\\_00029\)](#page-10-3)*

• the optional length field for fixed length strings ([\[PRS\\_SOMEIP\\_00760\]](#page-34-2)),

• the length field for dynamic length strings ([\[PRS\\_SOMEIP\\_00089\]](#page-34-6)),

• the length field of dynamic length arrays ([\[PRS\\_SOMEIP\\_00376\]](#page-37-2)),

• the length field of unions ([\[PRS\\_SOMEIP\\_00126\]](#page-40-7)),

• and the type field of unions ([\[PRS\\_SOMEIP\\_00129\]](#page-40-9)).

bers,

[00944\]](#page-35-4)),

c*[\(RS\\_SOMEIP\\_00026\)](#page-9-9)*

<span id="page-22-0"></span>**4.1.4 Serialization of Data Structures**

and has to consider the memory alignment.

Please note that the padding value is not defined.

*[00026\)](#page-9-9)*

32 Bit).

**Note:**

**Figure 4.3: SOME/IP Padding Example 01**

**Figure 4.4: SOME/IP Padding Example 02**

<span id="page-23-0"></span>**[PRS\_SOMEIP\_00569]** dAlignment shall always be calculated from start of SOME/IP

<span id="page-23-1"></span>**[PRS\_SOMEIP\_00612]** dThere shall be no padding behind fixed length data elements to ensure alignment of the following data.c*[\(RS\\_SOMEIP\\_00028,](#page-10-2) [RS\\_SOMEIP\\_00029\)](#page-10-3)*

24 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

message.c*[\(RS\\_SOMEIP\\_00028,](#page-10-2) [RS\\_SOMEIP\\_00029\)](#page-10-3)*

If data behind fixed length data elements shall be padded, this has to be explicitly

<span id="page-24-2"></span>**[PRS\_SOMEIP\_00613]** dThe alignment of data behind variable length data elements shall be 8, 16, 32, 64, 128 or 256. Bits.c*[\(RS\\_SOMEIP\\_00028,](#page-10-2) [RS\\_SOMEIP\\_00029\)](#page-10-3)*

float32 floating point number 32 IEEE 754 binary32 (Single Preci-

float64 floating point number 64 IEEE 754 binary64 (Double Preci-

**Table 4.6: Supported basic Data Types**

<span id="page-24-4"></span>**[PRS\_SOMEIP\_00615]** dFor the evaluation of a Boolean value only the lowest bit of the uint8 is interpreted and the rest is ignored.c*[\(RS\\_SOMEIP\\_00030,](#page-10-4) [RS\\_SOMEIP\\_-](#page-10-5)*

The serialization of a struct shall be close to the in-memory layout. This means, only the parameters shall be serialized sequentially into the buffer. Especially for structs it

25 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

c*[\(RS\\_SOMEIP\\_00030,](#page-10-4) [RS\\_SOMEIP\\_00031,](#page-10-5) [RS\\_SOMEIP\\_00032\)](#page-10-6)*

The Byte Order is specified for each parameter by configuration.

sion)

sion)

**Note:**

considered in the data type definition.

uint8 unsigned Integer 8 uint16 unsigned Integer 16 uint32 unsigned Integer 32 uint64 unsigned Integer 64 sint8 signed Integer 8 sint16 signed Integer 16 sint32 signed Integer 32 sint64 signed Integer 64

<span id="page-24-3"></span>**[PRS\_SOMEIP\_00065] Supported basic Data Types** d

**Type Description Size [bit] Remark**

boolean TRUE/FALSE value 8 FALSE (0), TRUE (1)

<span id="page-24-0"></span>**4.1.4.1 Basic Datatypes**

*[00031,](#page-10-5) [RS\\_SOMEIP\\_00032\)](#page-10-6)*

<span id="page-24-1"></span>**4.1.4.2 Structured Datatypes (structs)**

is important to consider the correct memory alignment.

serialization

Example:

*[SOMEIP\\_00040\)](#page-10-0)*

*[SOMEIP\\_00040\)](#page-10-0)*

formed.c*[\(RS\\_SOMEIP\\_00033\)](#page-10-7)*

**bers ('TLV')**

*[00033\)](#page-10-7)*

Struct\_1

uint32 a

dummy/padding data.c*[\(RS\\_SOMEIP\\_00033\)](#page-10-7)*

float32 b[2]

Struct\_2 c Struct\_2

uint32 d

float32 e[2]

**Figure 4.5: Serialization of Structs**

Struct\_3 f

<span id="page-25-2"></span>**[PRS\_SOMEIP\_00077]** dThe SOME/IP implementation shall not automatically insert

<span id="page-25-3"></span>**[PRS\_SOMEIP\_00079]** dAn optional length field of 8, 16 or 32 Bit may be inserted in front of the Struct depending on the configuration.c*[\(RS\\_SOMEIP\\_00033,](#page-10-7) [RS\\_-](#page-10-0)*

<span id="page-25-4"></span>**[PRS\_SOMEIP\_00370]** dThe length field of the struct shall describe the number of bytes this struct occupies for SOME/IP transport.c*[\(RS\\_SOMEIP\\_00033,](#page-10-7) [RS\\_-](#page-10-0)*

<span id="page-25-5"></span>**[PRS\_SOMEIP\_00371]** dIf the length is greater than the length of the struct as specified in the data type definition only the bytes specified in the data type shall be interpreted and the other bytes shall be skipped based on the length field.c*[\(RS\\_SOMEIP\\_-](#page-10-7)*

<span id="page-25-6"></span>**[PRS\_SOMEIP\_00900]** dIf the length is less than the sum of the lengths of all struct members and no substitution for the missing data can be provided locally by the receiver, the deserialization shall be aborted and the message shall be treated as mal-

<span id="page-25-1"></span>**[PRS\_SOMEIP\_00712]** dThe serialization of structs shall follow the depth-firsttraversal of the structured data type.c*[\(RS\\_SOMEIP\\_00028,](#page-10-2) [RS\\_SOMEIP\\_00033\)](#page-10-7)*

<span id="page-25-0"></span>**4.1.4.3 Structured Datatypes and Arguments with Identifier and optional mem-**

To achieve enhanced forward and backward compatibility, an additional Data ID can be added in front of struct members or method arguments. The receiver then can skip unknown members/arguments, i.e. where the Data ID is unknown. New member-

26 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

AUTOSAR FO R23-11

uint32 a

uint32 d

…

float32 b\_1 float32 b\_2

float32 e\_1 float32 e\_2

s/arguments can be added at arbitrary positions when Data IDs are transferred in the

Moreover, the usage of Data IDs allows describing structs and methods with optional members/arguments. Whether a member/argument is optional or not, is defined in the

Whether an optional member/argument is actually present in the struct/method or not, must be determined during runtime. How this is realized depends on the used programming language or software platform (e.g. using a special available flag, using a

<span id="page-26-0"></span>**[PRS\_SOMEIP\_00201]** dA Data ID shall be unique within the direct members of a

Please note that a Data ID does not need to be unique across different structs or

Please note that neither the AUTOSAR Methodology nor AUTOSAR CP RTE, nor AUTOSAR AP ara::com support the definition or usage of optional method arguments

<span id="page-26-3"></span>**[PRS\_SOMEIP\_00230]** dA Data ID shall be defined either for all members of the same

<span id="page-26-4"></span>**[PRS\_SOMEIP\_00231]** dA Data ID shall be defined either for all arguments of a

In addition to the Data ID, a wire type encodes the datatype of the following member.

<span id="page-26-1"></span>**[PRS\_SOMEIP\_00202]** dThe length of a tag shall be two bytes.c*[\(RS\\_SOMEIP\\_00050\)](#page-11-1)*

Refer to the Figure [4.6](#page-26-5) for the layout of the tag. Bit 7 is the highest significant bit of a

<span id="page-26-5"></span>**Figure 4.6: Tag Layout**

27 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**Sig. Part) Data ID (Lower Sig. Part) Length Field (8/16/32 bit) Member Data ...**

hierarchical level of a struct or for none of them.c*[\(RS\\_SOMEIP\\_00050\)](#page-11-1)*

• Data ID (Bit 3-0 of the first byte and bit 7-0 of the second byte)

Byte n Byte n + 1 Byte n + 2 ...

7 0 7 0 7/15/31 0

special method, using pointers which might be null, ...).

struct or arguments of a method.c*[\(RS\\_SOMEIP\\_00050\)](#page-11-1)*

method or for none of them.c*[\(RS\\_SOMEIP\\_00050\)](#page-11-1)*

Data ID and wire type are encoded in a so-called tag.

<span id="page-26-2"></span>**[PRS\_SOMEIP\_00203]** dThe tag shall consist of

• reserved (Bit 7 of the first byte)

c*[\(RS\\_SOMEIP\\_00050\)](#page-11-1)*

**reserved**

**Wire Type Data ID (Higher**

• wire type (Bit 6-4 of the first byte)

byte, bit 0 is the lowest significant bit of a byte.

serialized byte stream.

data definition.

**Note:**

**Note:**

methods.

at the time being.

<span id="page-27-0"></span>**[PRS\_SOMEIP\_00204]** dThe lower significant part of the Data ID of the member shall be encoded in bits 7-0 of the second byte of the tag. The higher significant part of the Data ID of the member shall be encoded in bits 3-0 of the first byte.c*[\(RS\\_SOMEIP\\_-](#page-11-1)*

The Data ID of the member is 0x04F2. Then bits 3-0 of the first byte are set to 0x4.

4 Complex Data Type: Array, Struct,

5 Complex Data Type: Array, Struct,

6 Complex Data Type: Array, Struct,

7 Complex Data Type: Array, Struct,

**Table 4.7: Wire Types**

wire type 4 ensures the compatibility with the current approach where the size of length fields is statically configured. This approach has the drawback that changing the size of the length field during evolution of interfaces is always incompatible. Thus, wire types 5, 6 and 7 allow to encode the size of the used length field in the transferred byte stream. A serializer may use this, if the statically configured size of the length field is

<span id="page-27-2"></span>**[PRS\_SOMEIP\_00206]** dIf the wire type is set to 5, 6 or 7, the size of the length field defined in the data definition shall be ignored and the size of the length field shall be

If a Data ID is configured for a member of a struct/argument of a method, a tag shall

28 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

not sufficient to hold the current size of the data struct.

be inserted in the serialized byte stream.

selected according to the wire type.c*[\(RS\\_SOMEIP\\_00050\)](#page-11-1)*

String, Union with length field of static size (configured in data defi-

String, Union with length field size 1

String, Union with length field size 2

String, Union with length field size 4

byte (ignore static definition)

byte (ignore static definition)

byte (ignore static definition)

<span id="page-27-1"></span>**[PRS\_SOMEIP\_00205] Wire Type and type of following data** d

**Wire Type Following Data**

 8 Bit Data Base data type 16 Bit Data Base data type 32 Bit Data Base data type 64 Bit Data Base data type

nition)

*[00050\)](#page-11-1)*

**Example:**

The second byte is set to 0xF2.

c*[\(RS\\_SOMEIP\\_00050\)](#page-11-1)*

**Note:**

regarding the existence of Data IDs, refer to [\[PRS\\_SOMEIP\\_00230\]](#page-26-3) and

<span id="page-28-0"></span>**[PRS\_SOMEIP\_00212]** dIf the datatype of the serialized member/argument is a basic datatype (wire types 0-3) and a Data ID is configured, the tag shall be inserted directly in front of the member/argument. No length field shall be inserted into the serialized

<span id="page-28-1"></span>**[PRS\_SOMEIP\_00213]** dIf the datatype of the serialized member/argument is not a basic datatype (wire type 4-7) and a Data ID is configured, the tag shall be inserted in

<span id="page-28-2"></span>**[PRS\_SOMEIP\_00214]** dIf the datatype of the serialized member/argument is not a basic datatype and a Data ID is configured, a length field shall always be inserted in

The length field is required to skip unknown members/arguments during deserializa-

<span id="page-28-4"></span>**[PRS\_SOMEIP\_00221]** dThe length field shall always contain the length up to the next

<span id="page-28-3"></span>**[PRS\_SOMEIP\_00208]** dIf the member itself is of type struct, there shall be exactly one length field. The length field is added according to requirements [\[PRS\\_SOMEIP\\_00079\]](#page-25-3) and [\[PRS\\_SOMEIP\\_00370\]](#page-25-4).c*[\(RS\\_SOMEIP\\_00040,](#page-10-0)*

<span id="page-28-6"></span>**[PRS\_SOMEIP\_00225]** dIf the member itself is of type dynamic length string, there shall be exactly one length field. The length field is added according to requirements [\[PRS\\_SOMEIP\\_00089\]](#page-34-6), [\[PRS\\_SOMEIP\\_00090\]](#page-34-7), [\[PRS\\_SOMEIP\\_00093\]](#page-35-6),

<span id="page-28-5"></span>**[PRS\_SOMEIP\_00224]** dIf the member itself is of type fixed length string, there shall be exactly one length field corresponding to dynamic length strings.c*[\(RS\\_SOMEIP\\_-](#page-11-1)*

when serialized without tag, fixed length strings do not have a length field. For the serialization with tag, a length field is also required for fixed length strings in the same

<span id="page-28-8"></span>**[PRS\_SOMEIP\_00227]** dIf the member itself is of type dynamic length array, there shall be exactly one length field. The length field is added according to requirements [\[PRS\\_SOMEIP\\_00376\]](#page-37-2), [\[PRS\\_SOMEIP\\_00107\]](#page-37-0), [\[PRS\\_SOMEIP\\_00377\]](#page-37-3) with a size

<span id="page-28-7"></span>**[PRS\_SOMEIP\_00226]** dIf the member itself is of type fixed length array, there shall be exactly one length field corresponding to dynamic length arrays.c*[\(RS\\_SOMEIP\\_-](#page-11-1)*

29 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

[\[PRS\\_SOMEIP\\_00094\]](#page-35-7) and [\[PRS\\_SOMEIP\\_00095\]](#page-35-8).c*[\(RS\\_SOMEIP\\_00050\)](#page-11-1)*

**Note:**

**Rationale:**

*[RS\\_SOMEIP\\_00050\)](#page-11-1)*

way as for dynamic length strings.

of 8, 16 or 32 bit.c*[\(RS\\_SOMEIP\\_00050\)](#page-11-1)*

tion.

*[00050\)](#page-11-1)*

**Note:**

*[00050\)](#page-11-1)*

[\[PRS\\_SOMEIP\\_00231\]](#page-26-4).

stream.c*[\(RS\\_SOMEIP\\_00028,](#page-10-2) [RS\\_SOMEIP\\_00050\)](#page-11-1)*

front of the length field.c*[\(RS\\_SOMEIP\\_00028,](#page-10-2) [RS\\_SOMEIP\\_00050\)](#page-11-1)*

tag of the struct.c*[\(RS\\_SOMEIP\\_00040,](#page-10-0) [RS\\_SOMEIP\\_00050\)](#page-11-1)*

front of the member/argument.c*[\(RS\\_SOMEIP\\_00028,](#page-10-2) [RS\\_SOMEIP\\_00050\)](#page-11-1)*

<span id="page-29-4"></span>**[PRS\_SOMEIP\_00228]** dIf the member itself is of type union, there shall be exactly one length field. The length field is added according to requirements [\[PRS\\_SOMEIP\\_00119\]](#page-40-3), [\[PRS\\_SOMEIP\\_00121\]](#page-40-4) with a size of 8,16 or 32 bit.c*[\(RS\\_-](#page-11-1)*

<span id="page-29-5"></span>**[PRS\_SOMEIP\_00229]** dIf the member itself is of type union, the length field shall

For the serialization without tags, the length field of unions does not cover the type field (see [\[PRS\\_SOMEIP\\_00126\]](#page-40-7)). For the serialization with tags, it is required that the

<span id="page-29-1"></span>**[PRS\_SOMEIP\_00210]** dA member of a non-extensible (standard) struct which is of type extensible struct, shall be serialized according to the requirements for extensible

<span id="page-29-2"></span>**[PRS\_SOMEIP\_00211]** dA member of an extensible struct which is of type nonextensible (standard) struct, shall be serialized according to the requirements for stan-

<span id="page-29-3"></span>**[PRS\_SOMEIP\_00222]** dThe alignment of variable length data according to [\[PRS\\_SOMEIP\\_00611\]](#page-22-2) shall always be 8 bit.c*[\(RS\\_SOMEIP\\_00029,](#page-10-3) [RS\\_SOMEIP\\_-](#page-11-1)*

When alignment greater 8 bits is used, the serializer may add padding bytes after variable length data. The padding bytes are not covered by the length field. If the receiver does not know the Data ID of the member, it also does not know that it is

<span id="page-29-0"></span>**[PRS\_SOMEIP\_00241]** dIf TLV is used the size of the length field for arrays, structs,

The TLV serialization requires the usage of length fields. When wire type 4 is used, the length field size must be statically configured. When wire types 5-7 (dynamic length field size) are used, the static configuration of the length field size must also be present since not all length fields are preceded by a tag, e.g. structs contained in an array or the top-level struct contained in a SOME/IP event. Not using length fields here would

<span id="page-29-6"></span>**[PRS\_SOMEIP\_00242]** dThe configured size of the length field for arrays, structs,

In case of an unknown member or argument, the deserializer cannot determine the

<span id="page-29-7"></span>**[PRS\_SOMEIP\_00243]** dThe size of the length field shall be configured for the toplevel struct or method request/response. All arrays, unions, structs and strings used

30 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

cover the size of the type field, data and padding bytes.c*[\(RS\\_SOMEIP\\_00050\)](#page-11-1)*

complete content of the serialized union is covered by the length field.

structs.c*[\(RS\\_SOMEIP\\_00028,](#page-10-2) [RS\\_SOMEIP\\_00050\)](#page-11-1)*

dard structs.c*[\(RS\\_SOMEIP\\_00028,](#page-10-2) [RS\\_SOMEIP\\_00050\)](#page-11-1)*

variable length data and that there might be padding bytes.

unions and strings shall be identical.c*[\(RS\\_SOMEIP\\_00050\)](#page-11-1)*

actual datatype of the member/argument when wire type 4 is used.

unions and strings shall be greater than 0.c*[\(RS\\_SOMEIP\\_00050\)](#page-11-1)*

*[SOMEIP\\_00050\)](#page-11-1)*

**Note:**

*[00050\)](#page-11-1)*

**Rationale:**

**Rationale:**

**Rationale:**

result in ambiguities.

within a struct or all arguments within a method shall inherit the size of the length field

In case of an unknown member or argument, the deserializer needs to know the size of the length field when wire type 4 is used. The easiest way is that the size of the length

<span id="page-30-5"></span>**[PRS\_SOMEIP\_00244]** dOverriding the size of the length field at a subordinate array, union, struct or string or at an individual method argument shall not be allowed.c*[\(RS\\_-](#page-11-1)*

<span id="page-30-1"></span>**[PRS\_SOMEIP\_00216]** dThe serializer shall not include optional members/arguments in the serialized byte stream if they are marked as not available.c*[\(RS\\_SOMEIP\\_00028,](#page-10-2)*

<span id="page-30-4"></span>**[PRS\_SOMEIP\_00223]** dThe deserializer shall ignore optional members/arguments

<span id="page-30-2"></span>**[PRS\_SOMEIP\_00217]** dIf the deserializer reads an unknown Data ID (i.e. not contained in its data definition), it shall skip the unknown member/argument by using the

<span id="page-30-3"></span>**[PRS\_SOMEIP\_00218]** dIf the deserializer cannot find a required (i.e. non-optional) member/argument defined in its data definition in the serialized byte stream, the deserialization shall be aborted and the message shall be treated as malformed.c*[\(RS\\_-](#page-11-1)*

<span id="page-30-0"></span>**[PRS\_SOMEIP\_00220]** dIf the serialization with tags will be introduced for an existing service interface where tags have not been used, the major interface version shall be incremented and used to indicate this.c*[\(RS\\_SOMEIP\\_00028,](#page-10-2) [RS\\_SOMEIP\\_00050\)](#page-11-1)*

The receiver only handles received messages that match all configured values of Message ID, Protocol Version, Interface Version and Message-Type (see

31 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

which are not available in the serialized byte stream.c*[\(RS\\_SOMEIP\\_00050\)](#page-11-1)*

information of the wire type and length field.c*[\(RS\\_SOMEIP\\_00050\)](#page-11-1)*

from the top-level definition.c*[\(RS\\_SOMEIP\\_00050\)](#page-11-1)*

field is then only defined at the top-level element.

**Rationale:**

*[SOMEIP\\_00050\)](#page-11-1)*

*[SOMEIP\\_00050\)](#page-11-1)*

[\[PRS\\_SOMEIP\\_00195\]](#page-58-4)).

**Note:**

*[RS\\_SOMEIP\\_00050\)](#page-11-1)*

**a**

**b**

**Example for serializing structures with tags**

**struct myStruct**

 **uint8 c1 uint8 c2 struct c3 uint8 c31 struct c32 uint8 c321 uint8[] c322 uint8 c323 uint8 c33 uint8[]c4 uint8 c5**

 **uint8 e1 uint8 e2**

 **unit8 a /\* Data ID = 0 \*/ uint8 b /\* Data ID = 1 \*/ struct c /\* Data ID = 2 \*/** 

 **uint8 d /\* Data ID = 3 \*/ struct e /\* Data ID = 4 \*/**

 **uint8 f /\* Data ID = 5 \*/ uint8 g /\* Data ID = 6 \*/** AUTOSAR FO R23-11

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

**Figure 4.7: Example 01 for serializing structures with tags**

32 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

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

**Figure 4.8: Example 02 for serializing structures with tags**

**Figure 4.9: Example 03 for serializing structures with tags**

33 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

AUTOSAR FO R23-11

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

<span id="page-33-7"></span>**Figure 4.10: Example for serialization of arguments with tags**

In the example Figure [4.10](#page-33-7) there is no additional length field between the end of the SOME/IP header and the first tag. This would be redundant to the message length

Following requirements are common for both fixed length and dynamic length strings.

<span id="page-33-5"></span>**[PRS\_SOMEIP\_00372]** dDifferent Unicode encoding shall be supported including

<span id="page-33-6"></span>**[PRS\_SOMEIP\_00948]** dUTF-8 strings shall be zero terminated with a "\0" character.

<span id="page-33-1"></span>**[PRS\_SOMEIP\_00084]** dUTF-16LE and UTF-16BE strings shall be zero terminated with a "\0" character. This means they shall end with (at least) two 0x00 Bytes.c*[\(RS\\_-](#page-10-8)*

<span id="page-33-2"></span>**[PRS\_SOMEIP\_00085]** dUTF-16LE and UTF-16BE strings shall have an even length.c

<span id="page-33-3"></span>**[PRS\_SOMEIP\_00086]** dUTF-16LE and UTF-16BE strings having an odd length the

<span id="page-33-4"></span>**[PRS\_SOMEIP\_00087]** dAll strings shall always start with a Byte Order Mark (BOM) in the first three (UTF-8) or two (UTF-16) bytes of the to be serialized array containing

34 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**a\_tag = 0x0000**

**b\_tag = 0x0002**

**c\_tag = 0x4003**

UTF-8, UTF-16BE and UTF-16LE.c*[\(RS\\_SOMEIP\\_00038\)](#page-10-8)*

last byte shall be ignored.c*[\(RS\\_SOMEIP\\_00038\)](#page-10-8)*

This means they shall end with a 0x00 Byte.c*[\(RS\\_SOMEIP\\_00038\)](#page-10-8)*

**a**

**b**

**Note:**

field in the SOME/IP header.

<span id="page-33-0"></span>**4.1.4.4 Strings**

*[SOMEIP\\_00038\)](#page-10-8)*

*[\(RS\\_SOMEIP\\_00038\)](#page-10-8)*

**c\_length c ...**

the string. The BOM shall be included in fixed-length-strings as well as dynamic-length strings. BOM allows the possibility to detect the used encoding.c*[\(RS\\_SOMEIP\\_00038\)](#page-10-8)*

<span id="page-34-2"></span>**[PRS\_SOMEIP\_00760]** dStrings with fixed length may start with an optional length

<span id="page-34-1"></span>**[PRS\_SOMEIP\_00373]** dStrings shall be terminated with a "\0"-character despite hav-

<span id="page-34-0"></span>**[PRS\_SOMEIP\_00374]** dThe length of the string (this includes the "\0") in Bytes has to

<span id="page-34-3"></span>**[PRS\_SOMEIP\_00911]** dIf the length of a string with fixed length is greater than expected (expectation shall be based on the data type definition), the deserialization shall be aborted and the message shall be treated as malformed.c*[\(RS\\_SOMEIP\\_00038\)](#page-10-8)*

<span id="page-34-4"></span>**[PRS\_SOMEIP\_00912]** dIf the length of a string with fixed length is less than expected (expectation shall be based on the data type definition) and it is correctly terminated

<span id="page-34-5"></span>**[PRS\_SOMEIP\_00913]** dIf the length of a string with fixed length is less than expected (expectation shall be based on the data type definition) and it is not correctly terminated using "\0", the deserialization shall be aborted and the message shall be treated as

Instead of transferring application strings as SOME/IP strings with BOM and "\0" termination, strings can also be transported as plain dynamic length arrays without BOM and "\0" termination (see chapter [4.1.4.5.2\)](#page-37-4). Please note that this requires the full string

<span id="page-34-6"></span>**[PRS\_SOMEIP\_00089]** dStrings with dynamic length shall start with a length field. The

<span id="page-34-7"></span>**[PRS\_SOMEIP\_00090]** dThe length field is placed before the BOM, and the BOM is

The maximum number of bytes of the string (including termination with "\0") shall also

35 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-34-8"></span>**[PRS\_SOMEIP\_00091]** dString are terminated with a "\0".c*[\(RS\\_SOMEIP\\_00039\)](#page-10-9)*

handling (e.g. endianness conversion) to be done in the applications.

**4.1.4.4.1 Strings (fixed length)**

ing a fixed length.c*[\(RS\\_SOMEIP\\_00038\)](#page-10-8)*

malformed.c*[\(RS\\_SOMEIP\\_00038\)](#page-10-8)*

**4.1.4.4.2 Strings (dynamic length)**

**Note:**

length is measured in Bytes.c*[\(RS\\_SOMEIP\\_00039\)](#page-10-9)*

included in the length.c*[\(RS\\_SOMEIP\\_00039\)](#page-10-9)*

be derived from the data type definition.

be specified in the data type definition.c*[\(RS\\_SOMEIP\\_00038\)](#page-10-8)*

using "\0", it shall be accepted.c*[\(RS\\_SOMEIP\\_00038\)](#page-10-8)*

field.c*[\(RS\\_SOMEIP\\_00038\)](#page-10-8)*

<span id="page-35-5"></span>**[PRS\_SOMEIP\_00092]** d[\[PRS\\_SOMEIP\\_00084\]](#page-33-1), [\[PRS\\_SOMEIP\\_00085\]](#page-33-2) and [\[PRS\\_SOMEIP\\_00086\]](#page-33-3) shall also be valid for strings with dynamic length.c*[\(RS\\_-](#page-10-9)*

<span id="page-35-6"></span>**[PRS\_SOMEIP\_00093]** dDynamic length strings shall have a length field of 8, 16 or 32

<span id="page-35-7"></span>**[PRS\_SOMEIP\_00094]** dIf not configured the length of the length field that is added in front of the string is 32 Bits (default length of length field).c*[\(RS\\_SOMEIP\\_00039,](#page-10-9)*

<span id="page-35-8"></span>**[PRS\_SOMEIP\_00095]** dThe length of the Strings length field is not considered in the value of the length field; i.e. the length field does not count itself.c*[\(RS\\_SOMEIP\\_-](#page-10-9)*

<span id="page-35-9"></span>**[PRS\_SOMEIP\_00914]** dIf the length of a string with variable length is greater than expected (expectation shall be based on the data type definition), the deserialization shall be aborted and the message shall be treated as malformed.c*[\(RS\\_SOMEIP\\_-](#page-10-9)*

Fixed length arrays are easier for use in very small devices. Dynamic length arrays

<span id="page-35-4"></span>**[PRS\_SOMEIP\_00944]** dArrays with fixed length may start with an optional length

<span id="page-35-2"></span>**[PRS\_SOMEIP\_00917]** dIf the length of a fixed length array is greater than expected (expectation shall be based on the data type definition) only the elements specified in the data type shall be interpreted and the other bytes shall be skipped based on the

<span id="page-35-3"></span>**[PRS\_SOMEIP\_00918]** dIf the length of a fixed length array is less than expected (expectation shall be based on the data type definition) and no substitution for the missing data can be provided locally by the receiver, the deserialization shall be aborted and

<span id="page-35-1"></span>**[PRS\_SOMEIP\_00099]** dThe one-dimensional arrays with fixed length "n" shall carry exactly "n" elements of the same type. An optional length field may preceed the first element (see [\[PRS\\_SOMEIP\\_00944\]](#page-35-4).c*[\(RS\\_SOMEIP\\_00035,](#page-10-11) [RS\\_SOMEIP\\_00036\)](#page-10-10)*

36 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

the message shall be treated as malformed.c*[\(RS\\_SOMEIP\\_00036\)](#page-10-10)*

**Note:** Overruns of fixed-size arrays can only be detected with a length field.

Bits. This shall be determined by configuration.c*[\(RS\\_SOMEIP\\_00039\)](#page-10-9)*

*[SOMEIP\\_00039\)](#page-10-9)*

*[RS\\_SOMEIP\\_00040\)](#page-10-0)*

*[00039\)](#page-10-9)*

*[00039\)](#page-10-9)*

<span id="page-35-0"></span>**4.1.4.5 Arrays**

**4.1.4.5.1 Arrays (fixed length)**

field.c*[\(RS\\_SOMEIP\\_00036\)](#page-10-10)*

**One-dimensional**

length field.c*[\(RS\\_SOMEIP\\_00036\)](#page-10-10)*

might need more resources on the ECU using them.

**…**

**Note:** If a length field is defined for a specific fixed-length array, then this array is represented on the bus as a composite of the length field and the collection of n elements

Element\_1 Element\_2 Element\_n

n\*e

Element\_3

<span id="page-36-1"></span>LengthField + n\*e

**Figure 4.11: One-dimensional array (fixed length)**

<span id="page-36-0"></span>**[PRS\_SOMEIP\_00101]** dThe serialization of multidimensional arrays follows the inmemory layout of multidimensional arrays in the C/C++ programming language (row-

**Note:** If a length field is defined for a specific multidimensional fixed-length array, then this array is represented on the bus as a composite of a length field and n collections

37 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

major order).c*[\(RS\\_SOMEIP\\_00028,](#page-10-2) [RS\\_SOMEIP\\_00035,](#page-10-11) [RS\\_SOMEIP\\_00036\)](#page-10-10)*

consisting each of a length field and m elements of the same data type.

The layout of [\[PRS\\_SOMEIP\\_00101\]](#page-36-0) is shown in Figure [4.12.](#page-37-5)

1

The layout of [\[PRS\\_SOMEIP\\_00099\]](#page-35-1) is shown in Figure [4.11.](#page-36-1)

element size e

of the same data type.

LengthField (optional)

**Multidimensional**

Static Array [n]

**…**

<span id="page-37-5"></span>LengthField + n\*(LengthField + m\*e)

Element\_2

**LengthField**

**Figure 4.12: Multidimensional array (fixed length)**

<span id="page-37-1"></span>**[PRS\_SOMEIP\_00375]** dThe layout of arrays with dynamic length shall be based on

<span id="page-37-2"></span>**[PRS\_SOMEIP\_00376]** dA length field at the beginning of a dynamic length array shall

<span id="page-37-0"></span>**[PRS\_SOMEIP\_00107]** dDynamic length arrays shall have a length field with a length of 8, 16 or 32 Bits. This shall be determined by configuration.c*[\(RS\\_SOMEIP\\_00037\)](#page-10-12)*

<span id="page-37-3"></span>**[PRS\_SOMEIP\_00377]** dThe length does not include the size of the length field.c*[\(RS\\_-](#page-10-12)*

If the length of the length field is set to 0 Bits, the number of elements in the array has

38 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

be used to specify the length of the array in Bytes.c*[\(RS\\_SOMEIP\\_00037\)](#page-10-12)*

The layout of dynamic arrays is shown in Figure [4.13](#page-38-1) and Figure [4.14.](#page-38-2)

n\*(LengthField + m\*e)

**…**

**(optional)** E2,1 E2,m

LengthField (optional)

*[SOMEIP\\_00037\)](#page-10-12)*

**Note:**

Static Array [n][m]

Element\_1

**LengthField**

<span id="page-37-4"></span>**4.1.4.5.2 Dynamic Length Arrays**

**…**

m\*e

e

the layout of fixed length arrays.c*[\(RS\\_SOMEIP\\_00037\)](#page-10-12)*

to be fixed; thus, being an array with fixed length.

**(optional)** E1,1 E1,m

AUTOSAR FO R23-11

Element\_n

<span id="page-38-1"></span>**Figure 4.13: One-dimensional array (dynamic length)**

In the one-dimensional array one length field is used, which carries the number of bytes

The number of static length elements can be easily calculated by dividing by the size

In the case of dynamical length elements the number of elements cannot be calculated,

**Figure 4.14: Multidimensional array (dynamic length)**

<span id="page-38-0"></span>**[PRS\_SOMEIP\_00114]** dIn multidimensional arrays every sub array of different dimen-

If static buffer size allocation is required, the data type definition shall define the maxi-

39 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

Element\_a[2][j…k\_2]

32 Bit

E1,1 E1,2 E **…** 1,k\_2 L\_2

L\_2 [Bytes]

**…**

Figure [4.14](#page-38-2) shows the structure of a Multidimensional Array of dynamic length.

used for the array.

but the elements must be parsed sequentially.

Element\_a[1][j…k\_1]

L\_1 [Bytes]

<span id="page-38-2"></span>n [Bytes]

sions shall have its own length field.c*[\(RS\\_SOMEIP\\_00037\)](#page-10-12)*

E1,1 E1,2 E **…** 1,k\_1 L\_1

of an element.

Length n

32 Bit

32 Bit

mum length of each dimension.

Rationale: When measuring the length in Bytes, complex multi-dimensional arrays can

SOME/IP also supports that different length for columns and different length for rows in the same dimension. See k\_1 and k\_2 in Figure [4.14.](#page-38-2) A length indicator needs to be present in front of every dynamic length array. This applies for both outer and all

<span id="page-39-5"></span>**[PRS\_SOMEIP\_00919]** dIf the length of a variable length array is greater than expected (expectation shall be based on the data type definition) only the elements specified in the data type shall be interpreted and the other bytes shall be skipped based on the

<span id="page-39-6"></span>**[PRS\_SOMEIP\_00945]** dIf not configured the length of the length field that is added in front of the dynamic length array is 32 Bits (default length of length field).c*[\(RS\\_-](#page-10-12)*

<span id="page-39-4"></span>**[PRS\_SOMEIP\_00705]** dEnumerations are not considered in SOME/IP. Enumerations shall be transmitted as unsigned integer datatypes.c*[\(RS\\_SOMEIP\\_00030,](#page-10-4) [RS\\_-](#page-10-7)*

<span id="page-39-0"></span>**[PRS\_SOMEIP\_00300]** dBitfields shall be transported as unsigned datatypes

There are use cases for defining data as unions on the network where the payload can

A union (also called variant) is such a parameter that can contain different types of data. For example, if one defines a union of type uint8 and type uint16, the union shall

Which data type will be transmitted in the payload can only be decided during execution. In this case, however, it is necessary to not only send the data itself but add an information about the applicable data type as a form of "meta-data" to the transmission.

By the means of the attached meta-data the sender can identify the applicable data

40 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

type of the union and the receiver can accordingly access the data properly.

uint8/uint16/uint32/uint64.c*[\(RS\\_SOMEIP\\_00033,](#page-10-7) [RS\\_SOMEIP\\_00030\)](#page-10-4)*

The data type definition will be able to define the name and values of each bit.

be skipped over in deserialization.

length field.c*[\(RS\\_SOMEIP\\_00037\)](#page-10-12)*

*[SOMEIP\\_00037,](#page-10-12) [RS\\_SOMEIP\\_00040\)](#page-10-0)*

inner/nested arrays.

<span id="page-39-1"></span>**4.1.4.6 Enumeration**

*[SOMEIP\\_00033\)](#page-10-7)*

<span id="page-39-2"></span>**4.1.4.7 Bitfield**

<span id="page-39-3"></span>**4.1.4.8 Union / Variant**

be of different data types.

carry data which are a uint8 or a uint16.

<span id="page-40-2"></span>**[PRS\_SOMEIP\_00118]** dA union shall be used to transport data with alternative data

**Table 4.8: Default Serialization of Unions**

<span id="page-40-7"></span>**[PRS\_SOMEIP\_00126]** dThe length field shall define the size of the data and padding in bytes and does not include the size of the length field and type field.c*[\(RS\\_SOMEIP\\_-](#page-10-13)*

The padding can be used to align following data in the serialized data stream if config-

<span id="page-40-4"></span>**[PRS\_SOMEIP\_00121]** dThe length of the length field shall be defined by configuration

<span id="page-40-5"></span>**[PRS\_SOMEIP\_00122]** dA length of the length field of 0 Bit means that no length field

<span id="page-40-6"></span>**[PRS\_SOMEIP\_00123]** dIf the length of the length field is 0 Bit, all types in the union

<span id="page-40-9"></span>**[PRS\_SOMEIP\_00129]** dThe type field shall specify the data type of the data.c*[\(RS\\_-](#page-10-13)*

<span id="page-40-8"></span>**[PRS\_SOMEIP\_00127]** dThe length of the type field shall be defined by configuration

<span id="page-40-10"></span>**[PRS\_SOMEIP\_00906]** dPossible values of the type field shall be defined by the con-

<span id="page-40-0"></span>**[PRS\_SOMEIP\_00907]** dThe value 0 of the type field shall be reserved for the NULL

<span id="page-40-11"></span>**[PRS\_SOMEIP\_00908]** dWhether NULL is allowed for a union or not shall be defined

<span id="page-40-1"></span>**[PRS\_SOMEIP\_00130]** dThe payload is serialized depending on the type in the type

41 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-40-3"></span>**[PRS\_SOMEIP\_00119] Union (length field, type selector and payload)** d

Data including padding [sizeof(padding) = length - sizeof(data)]

and shall be 32, 16, 8, or 0 bitsc*[\(RS\\_SOMEIP\\_00034\)](#page-10-13)*

will be written to the PDU.c*[\(RS\\_SOMEIP\\_00034\)](#page-10-13)*

shall be of the same length.c*[\(RS\\_SOMEIP\\_00034\)](#page-10-13)*

and shall be 32, 16, or 8 bits.c*[\(RS\\_SOMEIP\\_00034\)](#page-10-13)*

type.c*[\(RS\\_SOMEIP\\_00024,](#page-9-10) [RS\\_SOMEIP\\_00034\)](#page-10-13)*

field.c*[\(RS\\_SOMEIP\\_00028,](#page-10-2) [RS\\_SOMEIP\\_00034\)](#page-10-13)*

This denotes an empty union.

by configuration.c*[\(RS\\_SOMEIP\\_00034\)](#page-10-13)*

figuration for each union separately.c*[\(RS\\_SOMEIP\\_00034\)](#page-10-13)*

types over the network.c*[\(RS\\_SOMEIP\\_00034\)](#page-10-13)*

Length field [32 bit] Type field [32 bit]

c*[\(RS\\_SOMEIP\\_00034\)](#page-10-13)*

*[00034\)](#page-10-13)*

**Note:**

ured accordingly.

*[SOMEIP\\_00034\)](#page-10-13)*

**Note:**

In the following example a length of the length field is specified as 32 Bits. The union shall support a uint8 and a uint16 as data. Both are padded to the 32 bit boundary

uint8 Padding 0x00 Padding 0x00 Padding 0x00

uint16 Padding 0x00 Padding 0x00

message shall be treated as malformed.c*[\(RS\\_SOMEIP\\_00034\)](#page-10-13)*

<span id="page-41-0"></span>**4.2 Specification of SOME/IP Protocol**

<span id="page-41-1"></span>**4.2.1 Transport Protocol Bindings**

For details of see Chapter [4.2.1.3](#page-45-1)

**Table 4.9: Example: uint8**

**Table 4.10: Example: uint16**

<span id="page-41-3"></span>**[PRS\_SOMEIP\_00915]** dIf the length of a union is greater than expected (expectation shall be based on the data type definition) only the bytes specified in the data type shall be interpreted and the other bytes shall be skipped based on the length field.c

<span id="page-41-4"></span>**[PRS\_SOMEIP\_00916]** dIf the length of a union is less than expected (expectation shall be based on the data type definition) it shall depend on the inner data type whether valid data can be deserialized or the deserialization shall be aborted and the

This chapter describes the Remote Procedure Call(RPC), Event Notifications and Error

In order to transport SOME/IP messages different transport protocols may be used. SOME/IP currently supports UDP and TCP. Their bindings are explained in the follow-

<span id="page-41-2"></span>**[PRS\_SOMEIP\_00138]** dIf a server runs different instances of the same service, messages belonging to different service instances shall be mapped to the service instance

42 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

ing sections, while Chapter [6](#page-66-0) discusses which transport protocol to choose.

by the transport protocol port on the server side.c*[\(RS\\_SOMEIP\\_00015\)](#page-9-11)*

(length=4 Bytes).

Type = 1

Length = 4 Bytes

Length = 4 Bytes

Type = 2

*[\(RS\\_SOMEIP\\_00034\)](#page-10-13)*

Handling of SOME/IP.

<span id="page-41-5"></span>A uint8 will be serialized like shown in Table [4.9.](#page-41-5)

<span id="page-41-6"></span>A uint16 will be serialized like shown in Table [4.10.](#page-41-6)

<span id="page-42-7"></span>**[PRS\_SOMEIP\_00535]** dAll Transport Protocol Bindings shall support transporting more than one SOME/IP message in a Transport Layer PDU (i.e. UDP packet or TCP

<span id="page-42-6"></span>**[PRS\_SOMEIP\_00142]** dThe receiving SOME/IP implementation shall be capable of receiving unaligned SOME/IP messages transported by UDP or TCP.c*[\(RS\\_SOMEIP\\_-](#page-8-5)*

When transporting multiple SOME/IP payloads in UDP or TCP the alignment of the payloads can be only guaranteed, if the length of every payloads is a multiple of the

<span id="page-42-4"></span>**[PRS\_SOMEIP\_00140]** dThe header format allows transporting more than one SOME/IP message in a single packet. The SOME/IP implementation shall identify the end of a SOME/IP message by means of the SOME/IP length field. Based on the packet length field, SOME/IP shall determine if there are additional SOME/IP messages in the packet. This shall apply for UDP and TCP transport.c*[\(RS\\_SOMEIP\\_-](#page-8-5)*

<span id="page-42-5"></span>**[PRS\_SOMEIP\_00141]** dEach SOME/IP payload shall have its own SOME/IP header.c

<span id="page-42-8"></span>**[PRS\_SOMEIP\_00940]** dOne Service-Instance can use the following setup for its com-

<span id="page-42-3"></span>**[PRS\_SOMEIP\_00139]** dThe UDP binding of SOME/IP shall be achieved by transport-

<span id="page-42-2"></span>**[PRS\_SOMEIP\_00137]** dSOME/IP protocol shall not restrict the usage of UDP frag-

<span id="page-42-9"></span>**[PRS\_SOMEIP\_00943]** dThe client and server shall use a single UDP unicast connection for all methods, events, and notifications of a Service-Instance which are config-

<span id="page-42-0"></span>**[PRS\_SOMEIP\_00942]** dThe client and server may use a single UDP multicast address per each Service-Instance which are configured to be communicated using UDP

43 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

ing SOME/IP messages in UDP packets.c*[\(RS\\_SOMEIP\\_00010\)](#page-8-5)*

ured to be communicated using UDP unicast.c*[\(RS\\_SOMEIP\\_00010\)](#page-8-5)*

segment).c*[\(RS\\_SOMEIP\\_00010\)](#page-8-5)*

alignment size (e.g. 32 bits).

*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00027\)](#page-9-0)*

• up to one UDP unicast connection

• up to one UDP multicast connection

c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00027\)](#page-9-0)*

• up to one TCP connection

mentation.c*[\(RS\\_SOMEIP\\_00010\)](#page-8-5)*

multicast.c*[\(RS\\_SOMEIP\\_00010\)](#page-8-5)*

<span id="page-42-1"></span>**4.2.1.1 UDP Binding**

munication of all the methods, events, and notifications:

*[00010\)](#page-8-5)*

*[00010\)](#page-8-5)*

l

Rationale:

The TCP binding of SOME/IP is heavily based on the UDP binding. In contrast to the UDP binding, the TCP binding allows much bigger SOME/IP messages and uses the

In order to lower latency and reaction time, Nagle's algorithm should be turned off

<span id="page-43-3"></span>**[PRS\_SOMEIP\_00706]** dWhen the TCP connection is lost, outstanding requests shall

<span id="page-43-4"></span>**[PRS\_SOMEIP\_00707]** dThe client and server shall use a single TCP connection for all methods, events, and notifications of a Service-Instance which are configured to be

<span id="page-43-5"></span>**[PRS\_SOMEIP\_00708]** dThe TCP connection shall be opened by the client, when the first method call shall be transported or the client tries to receive the first notifications.c

<span id="page-43-6"></span>**[PRS\_SOMEIP\_00709]** dThe TCP connection shall be closed by the client, when the

<span id="page-43-7"></span>**[PRS\_SOMEIP\_00710]** dThe TCP connection shall be closed by the client, when all Services using the TCP connections are not available anymore (stopped or timed out).c

<span id="page-43-8"></span>**[PRS\_SOMEIP\_00711]** dThe server shall not stop the TCP connection when stopping all services. Give the client enough time to process the control data to shutdown the

When the server closes the TCP connection before the client recognized that the TCP

<span id="page-43-1"></span>**[PRS\_SOMEIP\_00154]** dIn order to allow testing tools to identify the boundaries of SOME/IP Message transported via TCP, the SOME/IP Magic Cookie Message may be inserted into the SOME/IP messages over TCP message stream at regular distances.c

<span id="page-43-2"></span>**[PRS\_SOMEIP\_00160]** dThe layout of the Magic Cookie Messages shall consist of the

44 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

is not needed anymore, the client will try to reestablish the TCP connection.

The client is responsible for re-establishing the TCP connection whenever it fails.

TCP connection is not required anymore.c*[\(RS\\_SOMEIP\\_00010\)](#page-8-5)*

robustness features of TCP (coping with loss, reorder, duplication, etc.).

Since TCP handles reliability, additional means of reliability are not needed.

be handled as timeouts.c*[\(RS\\_SOMEIP\\_00010\)](#page-8-5)*

communicated using TCP.c*[\(RS\\_SOMEIP\\_00010\)](#page-8-5)*

TCP connection itself.c*[\(RS\\_SOMEIP\\_00010\)](#page-8-5)*

**Allowing resync to TCP stream using Magic Cookies**

• for communincation from Client to Server:

<span id="page-43-0"></span>**4.2.1.2 TCP Binding**

(TCP\_NODELAY).

*[\(RS\\_SOMEIP\\_00010\)](#page-8-5)*

*[\(RS\\_SOMEIP\\_00010\)](#page-8-5)*

*[\(RS\\_SOMEIP\\_00010\)](#page-8-5)*

followign fields:

Rational:

**–** Message ID (Service ID/Method ID): 0xFFFF 0000

**–** Request ID (Client ID/Session ID): 0xDEAD BEEF

**–** Message ID (Service ID/Method ID): 0xFFFF 8000

**–** Request ID (Client ID/Session ID): 0xDEAD BEEF

The layout of the Magic Cookie Messages is shown in Figure [4.15.](#page-45-3)

45 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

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

c*[\(RS\\_SOMEIP\\_00010\)](#page-8-5)*

Return Code [8 bit] =0x00

Return Code [8 bit] =0x00

Protocol Version [8 bit] =0x01

Server Client:

Client Server:

Protocol Version [8 bit] =0x01

<span id="page-45-1"></span>**4.2.1.3 Multiple Service-Instances**

on one single ECU.c*[\(RS\\_SOMEIP\\_00015\)](#page-9-11)*

Instance.c*[\(RS\\_SOMEIP\\_00015\)](#page-9-11)*

Interface Version [8 bit] =0x01

<span id="page-45-3"></span>Interface Version [8 bit] =0x01

Request ID (Client ID / Session ID) [32 bit] = 0xDEAD BEEF

Request ID (Client ID / Session ID) [32 bit] = 0xDEAD BEEF

Length [32 bit] = 0x0000 0008

Message ID (Service ID / Method ID) [32 bit] (= 0xFFFF 8000 )

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

**Figure 4.15: SOME/IP Magic Cookie Message for SOME/IP**

<span id="page-45-2"></span>**[PRS\_SOMEIP\_00162]** dService-Instances of the same Service are identified through different Instance IDs. It shall be supported that multiple Service-Instances reside on different ECUs as well as multiple Service-Instances of one or more Services reside

<span id="page-45-0"></span>**[PRS\_SOMEIP\_00163]** dWhile several Service-Instances of different Services shall be able to share the same port number of the transport layer protocol used on both the provided/server and the consumed/client side, multiple Service-Instances of the same Service on the provided/server side on one single ECU shall use different port numbers per Service-Instance. Multiple Service-Instances of the same Service on the required/client side on one single ECU may use the same port number per Service-

Rationale: Normal SOME/IP (not SOME/IP-SD) messages do not carry the Service-Instance ID as a dedicated field in the SOME/IP header. - Thus port numbers (and perhaps the transport protocol) need to be used to distinguish **different Service-Instance** of the **same Service** of a single ECU. This way a Service-Instance can be identified through the combination of the Service ID combined with the endpoint information (i.e., IP-address, transport protocol (UDP/TCP), and port number). It is sufficient to use different port numbers for the different Service-Instances of the same Service on **either the server or the client side**, since only a single difference in the 4-tuple <src IP, src

46 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

Length [32 bit] = 0x0000 0008

Message ID (Service ID / Method ID) [32 bit] (= 0xFFFF 0000 )

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

Message Type [8 bit] =**0x01**

Message Type [8 bit] =**0x02**

AUTOSAR FO R23-11

Covered by Length

Covered by Length

port, dst IP, dst port > is sufficient as a distinguishing criterion. As the server is the one actually **providing** the different Service-Instances, the server is also the natural place to handle the distinction. = > **The server shall use different port numbers for**

Recommendation: It is recommended that instances use the same port number for UDP and TCP. If a Service-Instance uses UDP port x, only this Service-Instance of the Service and not another Service-Instance of the same Service should use exactly TCP

The UDP binding of SOME/IP can only transport SOME/IP messages that fit directly into an IP packet. If larger SOME/IP messages need to be transported over UDP (e.g. of 32 KB) the SOME/IP Transport Protocol (SOME/IP-TP) shall be used. The SOME/IP message too big to be transported directly with the UDP binding shall be called "original" SOME/IP message. The "pieces" of the original SOME/IP message

Use TCP only if very large chunks of data need to be transported (> 1400 Bytes) and

<span id="page-46-1"></span>**[PRS\_SOMEIP\_00720]** dSOME/IP messages using SOME/IP-TP shall activate Session Handling (Session ID must be unique for the original message).c*[\(RS\\_SOMEIP\\_-](#page-8-5)*

<span id="page-46-2"></span>**[PRS\_SOMEIP\_00721]** dAll SOME/IP-TP segments shall carry the Session ID of the original message; thus, they have all the same Session-ID.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5)*

<span id="page-46-3"></span>**[PRS\_SOMEIP\_00722]** dSOME/IP-TP segments shall have the TP-Flag of the Mes-

<span id="page-46-4"></span>**[PRS\_SOMEIP\_00723]** dSOME/IP-TP segments shall have a TP header right after the SOME/IP header (i.e. before the SOME/IP payload) with the following structure (bits

47 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-46-0"></span>**4.2.1.4 Transporting large SOME/IP messages of UDP (SOME/IP-TP)**

payload transported in SOME/IP-TP messages shall be called "segments".

no hard latency requirements in the case of errors exists

sage Type set to 1.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00011\)](#page-8-6)*

**providing different Service-Instances of the same Service.**

port x for its Service provision.

*[00010,](#page-8-5) [RS\\_SOMEIP\\_00012\)](#page-9-8)*

*[RS\\_SOMEIP\\_00012\)](#page-9-8)*

from highest to lowest):

• Offset [28 bits]

• Reserved Flag [1 bit]

• Reserved Flag [1 bit]

• Reserved Flag [1 bit]

• More Segments Flag [1 bit]

c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00027\)](#page-9-0)*

SOME-IP-TP-Header is as shown in Figure [4.16.](#page-47-7)

<span id="page-47-7"></span>**Figure 4.16: SOME/IP TP header**

<span id="page-47-6"></span>**[PRS\_SOMEIP\_00931]** dSOME/IP-TP Header shall be encoded in network byte order

<span id="page-47-0"></span>**[PRS\_SOMEIP\_00724]** dThe Offset field shall transport the upper 28 bits of a uint32. The lower 4 bits shall be always interpreted as 0.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_-](#page-9-0)*

This means that the offset field can only transport offset values that are multiples of 16

<span id="page-47-1"></span>**[PRS\_SOMEIP\_00725]** dThe Offset field of the TP header shall be set to the offset in bytes of the transported segment in the original message.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5)*

<span id="page-47-2"></span>**[PRS\_SOMEIP\_00726]** dThe Reserved Flags shall be set to 0 by the sender and shall be ignored (and not checked) by the receiver.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_-](#page-9-0)*

<span id="page-47-3"></span>**[PRS\_SOMEIP\_00727]** dThe More Segments Flag shall be set to 1 for all segments but the last segment. For the last segment it shall be set to 0.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5)*

<span id="page-47-4"></span>**[PRS\_SOMEIP\_00728]** dThe SOME/IP length field shall be used as specified before. This means it covers the first 8 bytes of the SOME/IP header and all bytes after that.c

This means that for a SOME/IP-TP message transporting a segment, the SOME/IP length covers 8 bytes of the SOME/IP header, the 4 bytes of the TP header, and the

<span id="page-47-5"></span>**[PRS\_SOMEIP\_00729]** dThe length of a segment must reflect the alignment of the next segment based on the offset field. Therefore, all but the last segment shall have a length that is a multiple of 16 bytes.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)*

48 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

(big endian).c*[\(RS\\_SOMEIP\\_00027\)](#page-9-0)*

*[SOMEIP\\_00027\)](#page-9-0)*

*[RS\\_SOMEIP\\_00027\)](#page-9-0)*

*[RS\\_SOMEIP\\_00027\)](#page-9-0)*

segment itself.

*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00027\)](#page-9-0)* **Note:**

**Note:**

bytes.

*[00027\)](#page-9-0)*

<span id="page-48-0"></span>**[PRS\_SOMEIP\_00730] Maximum segement length** dUDP-based SOME/IP messages are limited to 1400 bytes payload. Due to this, the maximum length of a segment that is correctly aligned is 1392 bytes.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00029,](#page-10-3)*

<span id="page-48-1"></span>**[PRS\_SOMEIP\_00731]** dSOME/IP-TP messages shall use the same Message ID (i.e. Service ID and Method ID), Request ID (i.e. Client ID and Session ID), Protocol Version, Interface Version, and Return Code as the original message.c*[\(RS\\_SOMEIP\\_-](#page-8-5)*

As described above the Length, Message Type, and Payload are adapted by SOME/IP-

This example describes how an original SOME/IP message of 5880 bytes payload has to be transmitted. The Length field of this original SOME/IP message is set to 8 + 5880

**Figure 4.17: Example: Header of Original SOME/IP message**

This original SOME/IP message will now be segmented into 5 consecutive SOME/IP segments. Every payload of these segments carries at most 1392 bytes in this exam-

For these segments, the SOME/IP TP module adds additional TP fields (marked red). The Length field of the SOME/IP carries the overall length of the SOME/IP segment including 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code. Because of the added TP fields (4 bytes), this Length information is

The following figure provides an overview of the relevant SOME/IP header settings for

49 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

extended by 4 additional SOME/IP TP bytes.

every SOME/IP segment:

*[RS\\_SOMEIP\\_00051\)](#page-11-0)*

TP.

**Example**

bytes.

ple.

*[00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)* **Note:**

**Figure 4.18: Example: Overview of relevant SOME/IP TP headers**

Please be aware that the value provided within the Offset Field is given in units of 16

The complete SOME/IP headers of the SOME/IP segments message will look like this

• The first 4 segments contain 1392 Payload bytes each with "More Segments

**Figure 4.19: Example: Header of the SOME/IP segments**

• The last segment (i.e. #5) contains the remaining 312 Payload bytes of the original 5880 bytes payload. This last segment is marked with "More Segments flag"

50 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

bytes, i.e.: The Offset Value of 87 correspond to 1392 bytes Payload.

**Note:**

in detail:

Flag" set to '1':

set to '0'.

**Figure 4.20: Example: Header of the last SOME/IP segment**

<span id="page-50-0"></span>**[PRS\_SOMEIP\_00732]** dThe sender shall segment only messages that were config-

<span id="page-50-1"></span>**[PRS\_SOMEIP\_00733]** dThe sender shall send segments in ascending order.c*[\(RS\\_-](#page-8-5)*

<span id="page-50-2"></span>**[PRS\_SOMEIP\_00734]** dThe sender shall segment in a way that all segments with the More Segment Flag set to 1 are of the same size.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_-](#page-11-0)*

<span id="page-50-3"></span>**[PRS\_SOMEIP\_00735]** dThe sender shall try to maximize the size of segments within limitations imposed by this specification.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)*

<span id="page-50-4"></span>**[PRS\_SOMEIP\_00736]** dThe sender shall not send overlapping or duplicated seg-

<span id="page-50-5"></span>**[PRS\_SOMEIP\_00738]** dThe receiver shall match segments for reassembly based on the configured values of Message-ID, Protocol-Version, Interface-Version and

<span id="page-50-6"></span>**[PRS\_SOMEIP\_00740]** dIt shall be supported to reassemble multiple messages with the same Message ID but sent from different clients (difference in Sender IP, Sender

51 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

Message-Type (w/o TP Flag).c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)*

ured to be segmented.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)*

**Sender specific behavior**

*[SOMEIP\\_00051\)](#page-11-0)*

**Receiver specific behavior**

*[SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)*

ments.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)*

Port, or Client ID) in parallel. This should be controlled by configuration and determines the amount of "reassembly buffers".c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)*

<span id="page-51-0"></span>**[PRS\_SOMEIP\_00741]** dThe Session ID shall be used to detect the next original mes-

<span id="page-51-1"></span>**[PRS\_SOMEIP\_00742]** dThe receiver shall start a new reassembly (and may throw away old segments that were not successfully reassembled), if a new segment with a

<span id="page-51-2"></span>**[PRS\_SOMEIP\_00743]** dThe receiver should only reassemble up to its configured buffer size and skip the rest of the message.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_-](#page-11-0)*

<span id="page-51-3"></span>**[PRS\_SOMEIP\_00744]** dOnly correctly reassembled message of up to the configured size shall be passed to an application.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)*

This means that the implementation must make sure that all bytes of the message must be bytes that were received and reassembled correctly. Counting non-overlapping,

<span id="page-51-4"></span>**[PRS\_SOMEIP\_00745]** dThe Return Code of the last segment used for reassembly shall be used for the reassembled message.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_-](#page-11-0)*

<span id="page-51-5"></span>**[PRS\_SOMEIP\_00746]** dDuring reassembling the SOME/IP TP segments into a large unsegmented message, the Message Type shall be adapted, the TP Flag shall be reset

<span id="page-51-6"></span>**[PRS\_SOMEIP\_00747]** dThe receiver shall support reassembly of segments that are received in ascending and descending order.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_-](#page-11-0)*

<span id="page-51-7"></span>**[PRS\_SOMEIP\_00749]** dWhen a missing segment is detected during assembly of a SOME/IP message, the current assembly process shall be canceled.c*[\(RS\\_SOMEIP\\_-](#page-8-5)*

<span id="page-51-8"></span>**[PRS\_SOMEIP\_00750]** dInterleaving of different segmented messages using the same buffer (e.g. only the Session-ID and payload are different) is not supported.c

This prohibits that equal events (same Message-ID, IP-Addresses, ports numbers, and transport protocol) arrive in the wrong order, when some of their segments get re-

<span id="page-51-9"></span>**[PRS\_SOMEIP\_00751]** dReordering of segments of completely different original messages (e.g. Message ID is different) is not of concern since those segments go to

52 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

non-duplicated bytes and comparing this to the length could be a valid check.

to 0.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)*

*[00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)* **Note:**

This means that reordering is not supported.

*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)*

different buffers.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)*

different Session-ID is received.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)*

sage to be reassembled.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)*

*[00051\)](#page-11-0)*

**Note:**

*[00051\)](#page-11-0)*

*[00051\)](#page-11-0)*

**Note:**

ordered.

<span id="page-52-4"></span>**[PRS\_SOMEIP\_00752]** dThe receiver shall correctly reassemble overlapping and duplicated segments by overwriting based on the last received segment.c*[\(RS\\_SOMEIP\\_-](#page-8-5)*

<span id="page-52-5"></span>**[PRS\_SOMEIP\_00753]** dThe receiver may cancel reassembly, if overlapping or duplicated segments change already written bytes in the buffer, if this feature can be turned

<span id="page-52-6"></span>**[PRS\_SOMEIP\_00754]** dThe receiver shall be able to detect and handle obvious errors gracefully. E.g. cancel reassembly if segment length of a segment with MS=1 is

This means that buffer overflows or other malfunction shall be prevented by the receiv-

One of the most common communication patterns is the request/response pattern. One communication partner (Client) sends a request message, which is answered by

<span id="page-52-2"></span>**[PRS\_SOMEIP\_00920]** dFor the SOME/IP request message the client has to do the

• Set the Length field to 8 bytes (for the part of the SOME/IP header after the length

• Optionally set the Request ID to a unique number (shall be unique for client only)

<span id="page-52-3"></span>**[PRS\_SOMEIP\_00921]** dTo construct the payload of a request message, all input or inout arguments of the method shall be serialized according to the order of the arguments within the signature of the method.c*[\(RS\\_SOMEIP\\_00028,](#page-10-2) [RS\\_SOMEIP\\_00007\)](#page-8-7)*

<span id="page-52-0"></span>**[PRS\_SOMEIP\_00922]** dThe server builds the header of the response based on the

53 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

• Set the Message ID based on the method the client wants to call

• Set the Protocol Version according [\[PRS\\_SOMEIP\\_00052\]](#page-19-8)

• Set the Interface Version according to the interface definition

• take over the Message ID from the corresponding request

off by configuration.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)*

<span id="page-52-1"></span>**4.2.2 Request/Response Communication**

field) + length of the serialized payload

• Set the Message Type to REQUEST (i.e. 0x00)

header of the client's request and does in addition:

• Set the Return Code to 0x00

c*[\(RS\\_SOMEIP\\_00007\)](#page-8-7)*

• Construct the payload

another communication partner (Server).

following for payload and header:

• Construct the payload

not a multiple of 16.c*[\(RS\\_SOMEIP\\_00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)* **Note:**

*[00010,](#page-8-5) [RS\\_SOMEIP\\_00051\)](#page-11-0)*

ing code.

• Set the length to the 8 Bytes + new payload size

c*[\(RS\\_SOMEIP\\_00007\)](#page-8-7)*

*[\(RS\\_SOMEIP\\_00007\)](#page-8-7)*

*[00007\)](#page-8-7)*

For the valid return codes, see Table [4.11.](#page-56-8)

sent completely.c*[\(RS\\_SOMEIP\\_00007\)](#page-8-7)*

<span id="page-53-0"></span>**4.2.3 Fire&Forget Communication**

• Construct the payload

to do the following for payload and header:

• Set the Return Code to 0x00

c*[\(RS\\_SOMEIP\\_00006\)](#page-8-8)*

*[SOMEIP\\_00006\)](#page-8-8)*

field) + length of the serialized payload

Requests without response message are called fire&forget.

• take over the Request ID from the corresponding request

• Set the Message Type to RESPONSE (i.e. 0x80) or ERROR (i.e. 0x81)

• set Return Code to a return code according to [\[PRS\\_SOMEIP\\_00191\]](#page-56-2).

<span id="page-53-3"></span>**[PRS\_SOMEIP\_00923]** dTo construct the payload of a response message, all output or inout arguments of the method shall be serialized according to the order of the arguments within the signature of the method.c*[\(RS\\_SOMEIP\\_00028,](#page-10-2) [RS\\_SOMEIP\\_-](#page-8-7)*

<span id="page-53-4"></span>**[PRS\_SOMEIP\_00927]** dA server shall not sent a response message for a request with a specific Request ID until the corresponding request message has been received.c

<span id="page-53-5"></span>**[PRS\_SOMEIP\_00928]** dA client shall ignore the reception of a response message with a specific Request ID, when the corresponding request message has not yet been

<span id="page-53-2"></span>**[PRS\_SOMEIP\_00924]** dFor the SOME/IP request-no-return message the client has

• Set the Length field to 8 bytes (for the part of the SOME/IP header after the length

• Optionally set the Request ID to a unique number (shall be unique for client only)

<span id="page-53-1"></span>**[PRS\_SOMEIP\_00171]** dFire & Forget messages shall not return an error. Error handling and return codes shall be implemented by the application when needed.c*[\(RS\\_-](#page-8-8)*

54 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

• Set the Message ID based on the method the client wants to call

• Set the Protocol Version according [\[PRS\\_SOMEIP\\_00052\]](#page-19-8)

• Set the Interface Version according to the interface definition

• Set the Message Type to REQUEST\_NO\_RETURN (i.e. 0x01)

Notifications describe a general Publish/Subscribe-Concept. Usually the server publishes a service to which a client subscribes. On certain cases the server will send the client an event, which could be for example an updated value or an event that occurred.

SOME/IP is used only for transporting the updated value and not for the publishing and subscription mechanisms. These mechanisms are implemented by SOME/IP-SD.

<span id="page-54-2"></span>**[PRS\_SOMEIP\_00925]** dFor the SOME/IP notification message the server has to do

• Set the Length field to 8 bytes (for the part of the SOME/IP header after the length

• Set the Client ID to 0x00. Set the Session ID according to [\[PRS\\_SOMEIP\\_00932\]](#page-18-5), [\[PRS\\_SOMEIP\\_00933\]](#page-18-6), and [\[PRS\\_SOMEIP\\_00521\]](#page-19-2). In case of active Session Handling the Session ID shall be incremented upon

<span id="page-54-3"></span>**[PRS\_SOMEIP\_00926]** dThe payload of the notification message shall consist of the

<span id="page-54-4"></span>**[PRS\_SOMEIP\_00930]** dWhen more than one subscribed client on the same ECU exists, the system shall handle the replication of notifications in order to save transmis-

This is especially important, when notifications are transported using multicast mes-

For different use cases different strategies for sending notifications are possible. The

55 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

• Cyclic update — send an updated value in a fixed interval (e.g. every 100 ms for

• Set the Message ID based on the event the server wants to send

• Set the Protocol Version according [\[PRS\\_SOMEIP\\_00052\]](#page-19-8)

• Set the Interface Version according to the interface definition

• Set the Message Type to NOTIFICATION (i.e. 0x02)

sions on the communication medium.c*[\(RS\\_SOMEIP\\_00042\)](#page-11-2)*

<span id="page-54-0"></span>**4.2.4 Notification Events**

the following for payload and header:

field) + length of the serialized payload

• Construct the payload

each transmission.

c*[\(RS\\_SOMEIP\\_00004\)](#page-8-9)*

sages.

• Set the Return Code to 0x00

serialized data of the event.c*[\(RS\\_SOMEIP\\_00004\)](#page-8-9)*

<span id="page-54-1"></span>**4.2.4.1 Strategy for sending notifications**

safety relevant messages with Alive)

following examples are common:

• Update on change — send an update as soon as a "value" changes (e.g. door

• Epsilon change — only send an update when the difference to the last value is greater than a certain epsilon. This concept may be adaptive, i.e. the prediction is based on a history; thus, only when the difference between prediction and current

A field represents a status and has a valid value. The consumers subscribing for the

<span id="page-55-4"></span>**[PRS\_SOMEIP\_00179]** dA field shall be a combination of getter, setter and notification

<span id="page-55-5"></span>**[PRS\_SOMEIP\_00180]** dA field without a setter and without a getter and without a notifier shall not exist. The field shall contain at least a getter, a setter, or a notifier.c

<span id="page-55-6"></span>**[PRS\_SOMEIP\_00181]** dThe getter of a field shall be a request/response call that has an empty payload in the request message and the value of the field in the payload of

<span id="page-55-7"></span>**[PRS\_SOMEIP\_00182]** dThe setter of a field shall be a request/response call that has the desired value of the field in the payload of the request message and the value that was set to the field in the payload of the response message.c*[\(RS\\_SOMEIP\\_00009\)](#page-8-10)*

If the value of the request payload was adapted (e.g. because it was out of limits) the

<span id="page-55-2"></span>**[PRS\_SOMEIP\_00909]** dThe notifier shall send an event message that transports the value of the field to the client when the client subscribes to the field.c*[\(RS\\_SOMEIP\\_-](#page-8-2)*

<span id="page-55-3"></span>**[PRS\_SOMEIP\_00183]** dThe notifier shall send an event message that transports the value of a field and shall follow the rules for events. Sending strategies include on change, on epsilon change, and cyclic sending.c*[\(RS\\_SOMEIP\\_00005,](#page-8-11) [RS\\_SOMEIP\\_-](#page-8-10)*

Error handling can be done in the application or the communication layer below. There-

56 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

value is greater than epsilon an update is transmitted.

field instantly after subscription get the field value as an initial event.

open)

<span id="page-55-0"></span>**4.2.5 Fields**

event.c*[\(RS\\_SOMEIP\\_00009\)](#page-8-10)*

*[00002,](#page-8-2) [RS\\_SOMEIP\\_00009\)](#page-8-10)*

<span id="page-55-1"></span>**4.2.6 Error Handling**

the response message.c*[\(RS\\_SOMEIP\\_00009\)](#page-8-10)*

adapted value will be transported in the response payload.

fore SOME/IP supports two different mechanisms:

• Return Codes in the Response Messages of methods

*[\(RS\\_SOMEIP\\_00009\)](#page-8-10)*

**Note:**

*[00009\)](#page-8-10)*

• Explicit Error Messages

**Note:**

port.

different from E\_OK).

of a method.c*[\(RS\\_SOMEIP\\_00008\)](#page-8-4)*

Messages.c*[\(RS\\_SOMEIP\\_00008\)](#page-8-4)*

0x00.c*[\(RS\\_SOMEIP\\_00008\)](#page-8-4)*

<span id="page-56-0"></span>**4.2.6.1 Return Code**

For message type see Chapter [4.1.2.7.](#page-20-1)

<span id="page-56-2"></span>**[PRS\_SOMEIP\_00191] Return Codes** d

<span id="page-56-8"></span>**ID Name Description** 0x00 E\_OK No error occurred

Which one of both is used, depends on the configuration.

provider to the caller of a method.c*[\(RS\\_SOMEIP\\_00008\)](#page-8-4)*

<span id="page-56-3"></span>**[PRS\_SOMEIP\_00901]** dReturn Codes in the Response Messages of methods shall be used to transport application errors and the response data of a method from the

Please be aware that return codes of the Request and Response methods are not treated as errors from the point of view of SOME/IP. This means that the message type is still 0x80 if a request/response method exits with a return code not equal to 0x00 (message type is still 0x80 if ApplicationError of AUTOSAR ClientServerOperation is

<span id="page-56-4"></span>**[PRS\_SOMEIP\_00902]** dExplicit Error Messages shall be used to transport application errors and the response data or generic SOME/IP errors from the provider to the caller

<span id="page-56-5"></span>**[PRS\_SOMEIP\_00903]** dIf more detailed error information need to be transmitted, the payload of the Error Message (Message Type 0x81) shall be filled with error specific data, e.g. an exception string. Error Messages shall be sent instead of Response

This can be used to handle all different application errors that might occur in the server. In addition, problems with the communication medium or intermediate components (e.g. switches) may occur, which have to be handled e.g. by means of reliable trans-

<span id="page-56-6"></span>**[PRS\_SOMEIP\_00904]** dOnly responses (Response Messages (message type 0x80) and Error Messages (message type 0x81) shall use the return code field to carry a return code to the request (Message Type 0x00) they answer.c*[\(RS\\_SOMEIP\\_00008\)](#page-8-4)*

<span id="page-56-7"></span>**[PRS\_SOMEIP\_00905]** dAll other messages than 0x80 and 0x81 shall set this field to

<span id="page-56-1"></span>**[PRS\_SOMEIP\_00187]** dThe return code shall be UINT8.c*[\(RS\\_SOMEIP\\_00008\)](#page-8-4)*

0x01 E\_NOT\_OK An unspecified error occurred

0x02 E\_UNKNOWN\_SERVICE The requested Service ID is unknown.

57 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

All messages have a return code field in their header. (See chapter [4.1.2\)](#page-14-3)

0x03 E\_UNKNOWN\_METHOD The requested Method ID is unknown. Service ID is

0x04 E\_NOT\_READY Service ID and Method ID are known. Application

0x05 E\_NOT\_REACHABLE System running the service is not reachable (inter-

0x09 E\_MALFORMED\_MESSAGE Deserialization error, so that payload cannot be de-

0x0a E\_WRONG\_MESSAGE\_TYPE An unexpected message type was received (e.g.

0x0b E\_E2E\_REPEATED Repeated E2E calculation error 0x0c E\_E2E\_WRONG\_SEQUENCE Wrong E2E sequence error 0x0d E\_E2E Not further specified E2E error

0x0f E\_E2E\_NO\_NEW\_DATA No new data for E2E calculation present.

0x0e E\_E2E\_NOT\_AVAILABLE E2E not available

Generation and handling of return codes shall be configurable.

shall not be answered with an error message.c*[\(RS\\_SOMEIP\\_00008\)](#page-8-4)*

The recommended layout for the exception message is the following:

• Dynamic Length String for exception description.

c*[\(RS\\_SOMEIP\\_00008,](#page-8-4) [RS\\_SOMEIP\\_00024\)](#page-9-10)*

<span id="page-57-0"></span>**4.2.6.2 Error Message**

exist.

serialized.

REQUEST).

RESERVED Reserved for generic SOME/IP errors. These errors

RESERVED Reserved for specific errors of services and meth-

**Table 4.11: Return Codes**

<span id="page-57-1"></span>**[PRS\_SOMEIP\_00539]** dA SOME/IP error message (i.e. return code 0x01 - 0x1f)

For more flexible error handling, SOME/IP allows a different message layout specific for Error Messages instead of using the message layout of Response Messages.

• Union of specific exceptions. At least a generic exception without fields needs to

58 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

specification.

0x06 E\_TIMEOUT A timeout occurred (internal error code only).

0x07 E\_WRONG\_PROTOCOL\_ VERSION

0x08 E\_WRONG\_INTERFACE\_ VERSION

0x10 - 0x1f

0x20 - 0x5E

known.

not running.

nal error code only).

Interface version mismatch

Version of SOME/IP protocol not supported

REQUEST\_NO\_RETURN for a method defined as

will be specified in future versions of this document.

ods. These errors are specified by the interface

Rationale: The union gives the flexibility to add new exceptions in the future in a typesafe manner. The string is used to transport human readable exception descriptions to

<span id="page-58-1"></span>**[PRS\_SOMEIP\_00188]** dThe receiver of a SOME/IP message shall not return an error

<span id="page-58-2"></span>**[PRS\_SOMEIP\_00189]** dThe receiver of a SOME/IP message shall not return an error

<span id="page-58-5"></span>**[PRS\_SOMEIP\_00537]** dThe receiver of a SOME/IP message shall not return an error message for events/notifications and fire&forget methods if the Message Type is set

<span id="page-58-3"></span>**[PRS\_SOMEIP\_00190]** dFor Request/Response methods the error message shall copy over the fields of the SOME/IP header (i.e. Message ID, Request ID, and Interface Version) but not the payload. In addition Message Type and Return Code have

<span id="page-58-6"></span>**[PRS\_SOMEIP\_00576]** dError handling shall be based on the message type received (e.g. only methods can be answered with a return code) and shall be checked in a defined order of [\[PRS\\_SOMEIP\\_00195\]](#page-58-4).c*[\(RS\\_SOMEIP\\_00008,](#page-8-4) [RS\\_SOMEIP\\_00014\)](#page-9-12)*

<span id="page-58-7"></span>**[PRS\_SOMEIP\_00910]** dFor SOME/IP messages received over UDP, the following

• The UDP datagram size shall be at least 16 Bytes (minimum size of a SOME/IP

• The value of the length field shall be less than or equal to the remaining bytes in

If one check fails, a malformed error shall be issued.c*[\(RS\\_SOMEIP\\_00008,](#page-8-4) [RS\\_-](#page-9-12)*

<span id="page-58-4"></span>**[PRS\_SOMEIP\_00195]** dSOME/IP messages shall be checked by error processing. This does not include the application based error handling but just covers the error

59 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

handling in messaging and RPC.c*[\(RS\\_SOMEIP\\_00008,](#page-8-4) [RS\\_SOMEIP\\_00014\)](#page-9-12)*

An overview of the error processing is shown in Figure [4.21.](#page-59-1)

ease testing and debugging.

message for events/notifications.c*[\(RS\\_SOMEIP\\_00008\)](#page-8-4)*

message for fire&forget methods.c*[\(RS\\_SOMEIP\\_00008\)](#page-8-4)*

incorrectly to Request or Response.c*[\(RS\\_SOMEIP\\_00008\)](#page-8-4)*

to be set to the appropriate values.c*[\(RS\\_SOMEIP\\_00008\)](#page-8-4)*

<span id="page-58-0"></span>**4.2.6.3 Error Processing Overview**

the UDP datagram payload

shall be checked:

*[SOMEIP\\_00014\)](#page-9-12)*

message)

<span id="page-59-1"></span>**Figure 4.21: Message Validation and Error Handling in SOME/IP**

<span id="page-59-0"></span>**[PRS\_SOMEIP\_00614]** dWhen one of the errors specified in [\[PRS\\_SOMEIP\\_00195\]](#page-58-4) occurs while receiving SOME/IP messages over TCP, the receiver shall check the TCP connection and shall restart the TCP connection if needed.c*[\(RS\\_SOMEIP\\_00008,](#page-8-4)*

60 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

*[RS\\_SOMEIP\\_00014\)](#page-9-12)* Rational:

Checking the TCP connection might include the following:

• Reestablishing the TCP connection

• Checking whether data is received for e.g. other Eventgroups.

• Sending out a Magic Cookie message and waiting for the TCP ACK.

<span id="page-60-0"></span>**4.2.6.4 Communication Errors and Handling of Communication Errors**

• Maybe — the message might reach the communication partner

messages (i.e. request and response or error).

signal E\_TIMEOUT to the client application.

Client

Server

reqReceived

• the Service Interface specification

fields, padding, TLV, SOME/IP-TP).

<span id="page-60-1"></span>**4.3 Compatibility Rules for Interface Version**

allow for reliable communication.

When considering the transport of RPC messages different reliability semantics exist:

• At least once — the message reaches the communication partner at least once

• Exactly once — the message reaches the communication partner exactly once

When using the above terms, in regard to Request/Response the term applies to both

While different implementations may implement different approaches, SOME/IP currently achieves "maybe" reliability when using the UDP binding and "exactly once" reliability when using the TCP binding. Further error handling is left to the application.

For "maybe" reliability, only a single timeout is needed, when using request/response communication in combination of UDP as transport protocol. Figure [4.22](#page-60-2) shows the state machines for "maybe" reliability. The client's SOME/IP implementation has to wait for the response for a specified timeout. If the timeout occurs SOME/IP shall

<span id="page-60-2"></span>processing

**Figure 4.22: State Machines for Reliability "Maybe"**

For "exactly once" reliability the TCP binding may be used, since TCP was defined to

The Interface Version identifies the Payload format. The Payload format is affected by

• the serialization configuration (e.g. usage of variable size arrays, size of length

61 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

waitingForResponse

/ sendReq rspReceived

rspTimeout

/ sendRsp

Error: NoResponse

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

<span id="page-61-1"></span>**[PRS\_SOMEIP\_00937]** dThe Interface Version shall be increased for any of the follow-

Note: The Interface Version shall not be increased for compatible changes in the Pay-

<span id="page-61-2"></span>**[PRS\_SOMEIP\_00938]** dThe rules in [\[PRS\\_SOMEIP\\_00758\]](#page-61-0) shall define the compatibility of changes of the payload format. For complex data types the rules shall be applied recursively. X denotes a compatible change, an empty cell denotes an incom-

This table is based on the specification of the SOME/IP protocol. As a rule of thumb, interfaces are compatible if the receiver of data finds all expected information on the

Add a struct member **not** to the end of the struct X X X Add a struct member to the end of the toplevel struct X X X X X Add a struct member to the end of a sub-struct X X X X Remove struct member **not** from the end of the struct X X X Remove struct member from the end of the toplevel struct X X X X X 5

62 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-61-0"></span>**[PRS\_SOMEIP\_00758] Compatibility of changes of the payload format** d

• incompatible changes in the Payload format

• required by application design

patible change.c*[\(RS\\_SOMEIP\\_00003\)](#page-8-3)*

c*[\(RS\\_SOMEIP\\_00003\)](#page-8-3)*

expected locations.

**Change of Interface**

• incompatible changes in the service behaviour

ing reasons:

load format.

Note:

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

Remove struct member from the end of a sub-struct X X X X Reorder struct members X X X X

Add a new union member with previously unused type selector X X X X Remove union member with highest type selector X X X X

Add new enumeration values[ENUM-REMARK](#page-63-0) X X X X

Remove argument **not** from the end of the argument list of a method reponse <sup>X</sup> <sup>X</sup> <sup>X</sup>

Remove argument from the end of the argument list of a method reponse <sup>X</sup> <sup>X</sup> <sup>X</sup> <sup>X</sup> <sup>X</sup>

Add argument **not** from the end of the argument list of a method response <sup>X</sup> <sup>X</sup> <sup>X</sup>

Add argument from the end of the argument list of a method response <sup>X</sup> <sup>X</sup> <sup>X</sup> <sup>X</sup> <sup>X</sup> Reorder arguments of methods X X X X 5

63 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

Remove enumeration values[ENUM-REMARK](#page-63-0) X X X X Change length of fixed size string or array N/A N/A N/A N/A N/A N/A Decrease maximum length of variable size string N/A N/A X X X Increase maximum length of variable size string N/A N/A X X X Change maximum length of variable size array N/A N/A X X X X X X

**Change of Interface**

Change of data type:

• byte order

• to a larger one (e.g. uint8 to uint16) • to a smaller one (e.g. uint16 to uint8

string with different character size)

• number of dimensions of arrays

Change the non-highest union member (redefine or remove)

• size of length field of array, struct or union type selector

Add argument **not** to the end of the argument list of a method request

Remove argument **not** from the end of the argument list of a method request

Remove argument from the end of the argument list of a method request

Add argument to the end of the argument list of a method request

Change existing enumeration values[ENUM-REMARK](#page-63-0)

• to a semantically different one (e.g. integer to struct, integer to float, string to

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

Change optionality of argument N/A N/A N/A N/A N/A N/A

Add return codes of a method X X X X Remove return codes of a method X X X X Change of the name of a service interface, method or event X X X X X X X X Add event ot eventgroup X X X X Remove event from eventgroup X X X X

Remove notifier from a field <sup>X</sup> <sup>X</sup> <sup>X</sup> <sup>X</sup>

Reuse data ID of previously removed argument N/A N/A N/A N/A

while the "Transmitter" does not have to send all values the "Receiver" knows.

Add notifier to a field <sup>X</sup> <sup>X</sup> <sup>X</sup> <sup>X</sup> Extend service interface by new method, event or field X X X X Remove method, event or field from a service interface X X X X

<span id="page-63-0"></span>ENUM-REMARK – The "Receiver" of an Enumeration needs to know all values it can receive,

The column "Transmitter" refers to the side transmitting a SOME/IP message, which can be the transmitter of an event (provider of the interface) or the method arguments used by the caller of a method (user of the interface) or the method result returned by the callee of a method (provider of the interface). The column "Receiver" refers to the side receiving a SOME/IP message, which can be the receiver of an event (user of the interface) or the method arguments forwarded to the callee of a method (provider of the interface) or the method result forwarded to the caller of a message (user of the interface). For fields, compatibility is only given if both the "Transmitter" and the "Receiver"

64 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**Change of Interface**

Add setter or getter to a field

Change data ID of argument

c*[\(RS\\_SOMEIP\\_00003\)](#page-8-3)*

Change Method ID

Remove setter or getter from a field

Change the return type of a method (e.g void to uint8)

**Table 4.12: Payload Compatibility Rules** The following legend to the table applies:

columns are marked as compatible, because the same content will be transmitted by the side defined by the provider of the interface (notification event, getter method) and

65 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

the user of the interface (setter method).

<span id="page-65-0"></span>**5 Configuration Parameters**

Configuration Parameters are not handled and described in this document.

66 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-66-0"></span>**6 Protocol usage and guidelines**

SOME/IP supports User Datagram Protocol (UDP) and Transmission Control Protocol (TCP). While UDP is a very lean transport protocol supporting only the most important features (multiplexing and error detecting using a checksum), TCP adds additional features for achieving a reliable communication. TCP not only handles bit errors but

Inside a vehicle many applications requires very short timeout to react quickly. These requirements are better met using UDP because the application itself can handle the unlikely event of errors. For example, in use cases with cyclic data it is often the best approach to just wait for the next data transmission instead of trying to repair the last one. The major disadvantage of UDP is that it does not handle segmentation. Hence,

• Use TCP only if very large chunks of data need to be transported (> 1400 Bytes)

• Use UDP if very hard latency requirements (<100ms) in case of errors is needed

• Use UDP together with SOME/IP-TP if very large chunks of data need to be transported (> 1400 Bytes) and hard latency requirements in the case of errors

• Try using external transport or transfer mechanisms (Network File System, APIX link, 1722, ...) when they are more suited for the use case. In this case SOME/IP can transport a file handle or a comparable identifier. This gives the designer

The transport protocol used is specified by the interface specification on a per-message basis. Methods, Events, and Fields should commonly only use a single transport pro-

SOME/IP should allow to tunnel CAN and FlexRay frames. However, the Message ID space needs to be coordinated between both use cases. The full SOME/IP Header

67 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

also segmentation, loss, duplication, reordering, and network congestion.

and no hard latency requirements in the case of errors exists

<span id="page-66-1"></span>**6.1 Choosing the transport protocol**

only being able to transport smaller chunks of data.

additional freedom (e.g. in regard to caching).

<span id="page-66-2"></span>**6.2 Transporting CAN and FlexRay Frames**

shall be used for transporting/tunneling CAN/FlexRay.

Guideline:

exists

tocol.

<span id="page-67-0"></span>**6.3 Insert Padding for structs**

unauthorized clients.c*()*

implementation shall not automatically add such padding.

<span id="page-67-1"></span>**6.4 Security Considerations for SOME/IP**

may deny communication to unauthorized servers.c*()*

If padding is necessary, the designer of the interface shall Insert reserved/padding elements in the the definition of the data types if needed for alignment, since the SOME/IP

**[PRS\_SOMEIP\_00946] Restricting Server Connection from Clients** dA server may enforce communication policies to protect the server from malicious or unauthorized clients. I.e. the server may reject subscriptions to eventgroups, or method calls from

**Note:** These policies are beyond the scope of this specification. Such policies can be

**[PRS\_SOMEIP\_00947] Restricting Client Connection to Server** dA client may enforce communication policies to protect the client from malicious servers. I.e. the client

**Note:** These policies are beyond the scope of this specification. Such policies can be

68 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

based on the IP address of the client or any other means to identify the client.

based on the IP address of the server or any other means to identify the client.

<span id="page-68-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R22-11**

<span id="page-68-2"></span>**A.1.1 Added Specification Items in R22-11**

<span id="page-68-3"></span>**A.1.2 Changed Specification Items in R22-11**

Maximum segement length

5

69 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**Number Heading**

**Number Heading**

[\[PRS\\_SOMEIP\\_-](#page-16-0)

[\[PRS\\_SOMEIP\\_-](#page-17-0)

[\[PRS\\_SOMEIP\\_-](#page-36-0)

[\[PRS\\_SOMEIP\\_-](#page-42-2)

[\[PRS\\_SOMEIP\\_-](#page-29-0)

[\[PRS\\_SOMEIP\\_-](#page-39-0)

[\[PRS\\_SOMEIP\\_-](#page-17-5)

[\[PRS\\_SOMEIP\\_-](#page-17-3)

[\[PRS\\_SOMEIP\\_-](#page-34-0)

[\[PRS\\_SOMEIP\\_-](#page-48-0)

[\[PRS\\_SOMEIP\\_-](#page-19-0)

[00043\]](#page-17-0)

[00101\]](#page-36-0)

[00137\]](#page-42-2)

[00241\]](#page-29-0)

[00300\]](#page-39-0)

[00365\]](#page-17-5)

[00366\]](#page-17-3)

[00374\]](#page-34-0)

[00730\]](#page-48-0)

[00739\]](#page-19-0)

[00245\]](#page-16-0)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-68-1"></span>**A.1 Traceable item history of this document according to**

**Table A.1: Added Specification Items in R22-11**

4

**Table A.2: Changed Specification Items in R22-11**

**Table A.3: Deleted Specification Items in R22-11**

<span id="page-69-1"></span>**A.2 Traceable item history of this document according to**

Compatibility of changes of the payload format

**Table A.4: Added Specification Items in R23-11**

70 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**Number Heading**

**Number Heading**

**Number Heading**

<span id="page-69-0"></span>**A.1.3 Deleted Specification Items in R22-11**

**AUTOSAR Release R23-11**

<span id="page-69-2"></span>**A.2.1 Added Specification Items in R23-11**

Message ID header field

Return Codes

[\[PRS\\_SOMEIP\\_-](#page-52-0)

[\[PRS\\_SOMEIP\\_-](#page-42-0)

[PRS\_SOMEIP\_-

[PRS\_SOMEIP\_-

[\[PRS\\_SOMEIP\\_-](#page-17-4)

[\[PRS\\_SOMEIP\\_-](#page-21-4)

[\[PRS\\_SOMEIP\\_-](#page-61-0)

[\[PRS\\_SOMEIP\\_-](#page-21-6)

[\[PRS\\_SOMEIP\\_-](#page-34-2)

[00755\]](#page-17-4)

[00757\]](#page-21-4)

[00758\]](#page-61-0)

[00759\]](#page-21-6)

[00760\]](#page-34-2)

00038]

00040]

[00922\]](#page-52-0)

[00942\]](#page-42-0)

<span id="page-70-0"></span>**A.2.2 Changed Specification Items in R23-11**

<span id="page-70-1"></span>**A.2.3 Deleted Specification Items in R23-11**

Request ID

Wire Type and type of following data

**Table A.5: Changed Specification Items in R23-11**

71 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol

**Number Heading**

[\[PRS\\_SOMEIP\\_-](#page-18-4)

[\[PRS\\_SOMEIP\\_-](#page-37-0)

[\[PRS\\_SOMEIP\\_-](#page-45-0)

[\[PRS\\_SOMEIP\\_-](#page-55-3)

[\[PRS\\_SOMEIP\\_-](#page-27-1)

[\[PRS\\_SOMEIP\\_-](#page-22-1)

[\[PRS\\_SOMEIP\\_-](#page-37-2)

[00046\]](#page-18-4)

[00107\]](#page-37-0)

[00163\]](#page-45-0)

[00183\]](#page-55-3)

[00205\]](#page-27-1)

[00369\]](#page-22-1)

[00376\]](#page-37-2)

none

**References**

<span id="page-71-0"></span>[1] Glossary

AUTOSAR\_FO\_TR\_Glossary

72 of 72 Document ID 696: AUTOSAR\_FO\_PRS\_SOMEIPProtocol