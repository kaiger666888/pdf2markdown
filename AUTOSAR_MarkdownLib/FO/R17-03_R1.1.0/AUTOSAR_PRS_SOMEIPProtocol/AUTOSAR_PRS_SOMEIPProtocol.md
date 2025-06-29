• Serialization of Structured Datatypes and Arguments with Identifier and

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

optional members

Initial Release

**Document Title** SOME/IP Protocol Specification

**Document Change History**

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 696

**Document Status** Final

**Part of Standard Release** 1.1.0

2017-03-31 1.1.0

2016-11-30 1.0.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 58

writing from the publisher.

[1 Introduction and overview](#page-4-0) 5

[2 Protocol Requirements](#page-7-0) 8

[3 Acronyms and Abbreviations](#page-13-0) 14

[4 Protocol specification](#page-14-0) 15

[4.1 Specification of SOME/IP on wire-format \(Serialization\)](#page-14-1) . . . . . . . . . 15 [4.1.1 Header](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.1.1 Message ID \[32 Bit\]](#page-15-0) . . . . . . . . . . . . . . . . . . 16 [4.1.1.2 Length \[32 Bit\]](#page-15-1) . . . . . . . . . . . . . . . . . . . . . 16 [4.1.1.3 Request ID \[32 Bit\]](#page-16-0) . . . . . . . . . . . . . . . . . . . 17 [4.1.1.4 Protocol Version \[8 Bit\]](#page-17-0) . . . . . . . . . . . . . . . . . 18 [4.1.1.5 Interface Version \[8 Bit\]](#page-17-1) . . . . . . . . . . . . . . . . 18 [4.1.1.6 Message Type \[8 Bit\]](#page-17-2) . . . . . . . . . . . . . . . . . . 18 [4.1.1.7 Return Code \[8 Bit\]](#page-18-0) . . . . . . . . . . . . . . . . . . . 19 [4.1.1.8 Payload \[variable size\]](#page-18-1) . . . . . . . . . . . . . . . . . 19 [4.1.2 Event, Field and Eventgroup](#page-19-0) . . . . . . . . . . . . . . . . . . 20 [4.1.3 Endianess](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [4.1.4 Serialization of Data Structures](#page-19-2) . . . . . . . . . . . . . . . . . 20 [4.1.4.1 Basic Datatypes](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [4.1.4.2 Structured Datatypes \(structs\)](#page-21-1) . . . . . . . . . . . . . 22

[4.1.4.3 Structured Datatypes and Arguments with Identifier](#page-22-0)

[4.2 Specification of SOME/IP Protocol](#page-36-0) . . . . . . . . . . . . . . . . . . . . 37 [4.2.1 Transport Protocol Bindings](#page-36-1) . . . . . . . . . . . . . . . . . . . 37 [4.2.1.1 UDP Binding](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . 38 [4.2.1.2 TCP Binding](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . 38 [4.2.1.3 Multiple Service-Instances](#page-39-0) . . . . . . . . . . . . . . . 40

[4.2.1.4 Transporting large SOME/IP messages of UDP](#page-39-1)

— AUTOSAR CONFIDENTIAL —

[4.1.4.4 Strings](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [4.1.4.5 Arrays \(fixed length\)](#page-31-0) . . . . . . . . . . . . . . . . . . 32 [4.1.4.6 Dynamic Length Arrays](#page-32-0) . . . . . . . . . . . . . . . . 33 [4.1.4.7 Enumeration](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . 35 [4.1.4.8 Bitfield](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [4.1.4.9 Union / Variant](#page-34-2) . . . . . . . . . . . . . . . . . . . . . 35

[and optional members](#page-22-0) . . . . . . . . . . . . . . . . . 23

[\(SOME/IP-TP\)](#page-39-1) . . . . . . . . . . . . . . . . . . . . . 40

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

[2.1 Requirements Traceability](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . 8

[1.1 Protocol purpose and objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Applicability of the protocol](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Constraints and assumptions](#page-4-3) . . . . . . . . . . . . . . . . . . 5 [1.2.2 Limitations](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Dependencies](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.4 Document Structure](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Table of Contents**

[4.2.2 Request/Response Communication](#page-45-0) . . . . . . . . . . . . . . 46 [4.2.3 Fire&Forget Communication](#page-46-0) . . . . . . . . . . . . . . . . . . 47 [4.2.4 Notification Events](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48 [4.2.4.1 Strategy for sending notifications](#page-48-0) . . . . . . . . . . . 49 [4.2.5 Fields](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [4.2.6 Error Handling](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [4.2.6.1 Return Code](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . 50 [4.2.6.2 Error Message](#page-50-0) . . . . . . . . . . . . . . . . . . . . . 51 [4.2.6.3 Error Processing Overview](#page-51-0) . . . . . . . . . . . . . . 52

[4.2.6.4 Communication Errors and Handling of Communica-](#page-53-0)

[5 Configuration Parameters](#page-54-0) 55

[6 Protocol usage and guidelines](#page-55-0) 56

[7 References](#page-57-0) 58

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

4 of 58

[6.1 Choosing the transport protocol](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . 56 [6.2 Transporting CAN and FlexRay Frames](#page-55-2) . . . . . . . . . . . . . . . . . . 56 [6.3 Insert Padding for structs](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 57

[tion Errors](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . 54

<span id="page-4-0"></span>**1 Introduction and overview**

<span id="page-4-1"></span>**1.1 Protocol purpose and objectives**

to the SOME/IP specification.

• Is scalable from tiny to large platforms

<span id="page-4-2"></span>**1.2 Applicability of the protocol**

<span id="page-4-3"></span>**1.2.1 Constraints and assumptions**

**(SOME/IP)"**.

shall not be used.

world

ble

5 of 58

This protocol specification specifies the format, message sequences and semantics of the AUTOSAR Protocol **"Scalable service-Oriented MiddlewarE over IP**

SOME/IP is an automotive/embedded communication protocol which supports remote procedure calls, event notifications and the underlying serialization/wire format. The only valid abbreviation is SOME/IP. Other abbreviations (e.g. Some/IP) are wrong and

The basic motivation to specify "Yet another RPC-Mechanism" instead of using an

• Fulfills the hard requirements regarding resource consumption in an embedded

• Is compatible through as many use-cases and communication partners as possi-

• compatible with AUTOSAR at least on the wire-format level; i.e. can communicate with PDUs AUTOSAR can receive and send without modification to the AUTOSAR standard. The mappings within AUTOSAR shall be chosen according

SOME/IP shall be implemented on different operating system (i.e. AUTOSAR, GENIVI, and OSEK) and even embedded devices without operating system. SOME/IP shall be used for inter-ECU Client/Server Serialization. An implementation of SOME/IP allows

This document specifies the SOME/IP protocol on network level. It was created during elaboration of the AUTOSAR Foundation Standard 1.0.0 which took place in parallel to the development of the AUTOSAR Classic Standard 4.3.0. It already reflects all changes implied to SOME/IP by the work which was done for AUTOSAR Classic

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

AUTOSAR to parse the RPC PDUs and transport the signals to the application.

existing infrastructure/technology is the goal to have a technology that:

• Provides the features required by automotive use-cases

Therefore the SOME/IP protocol specified here is not fully backward-compatible to the SOME/IP protocol used in AUTOSAR Classic Standard 4.2.2. The most important

Everything else is no string but an array of uint8, uint16 or uint32 elements.

• Message Types have been changed (see [\[PRS\\_SOMEIP\\_00055\]](#page-17-3) and Table [4.4\)](#page-17-4): The types for acknowledgements (REQUEST\_ACK, RE-QUEST\_NO\_RETURN\_ACK, NOTIFICATION\_ACK, RESPONSE\_ACK and ERROR\_ACK) were completely removed because they were defined but never

• Segmentation functionality (SOME/IP-TP) was introduced (see Chapter [4.2.1.4\)](#page-39-1): Large data (>1400 Bytes) can now be transferred via UDP. SOME/IP-TP can segment larger data into small chunks which can be transferred via UDP and

This document specifies the SOME/IP protocol on network level. It was updated during elaboration of the AUTOSAR Foundation Standard 1.1.0 which took place after the development of the AUTOSAR Classic Standard 4.3.0. Therefore the SOME/IP protocol specified here is not fully backward-compatible to the SOME/IP protocol used in

The "Support for serialization of extensible data structs" has been introduced - which SOME/IP serializers based on AUTOSAR Foundation Standard 1.0.0 (AUTOSAR Classic Standard 4.3.0) cannot process. To indicate this interoperability issue [\[PRS\\_SOMEIP\\_00220\]](#page-26-0) requires to increase the major interface version of the respec-

This document gives a holistic overview over SOME/IP but doesn't state any require-

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

Please be aware that not all parts of SOME/IP may be implemented in AUTOSAR.

The older version was not consistent with respect to the usage of BOMs. The current version of SOME/IP mandates that every unicode string starts with a BOM.

• Unicode strings are always preceded by a BOM (see Chapter [4.1.4.4\)](#page-29-0)

Standard 4.3.0.

differences are:

used in the protocol.

reassembled at receiver side.

AUTOSAR Classic Standard 4.3.0:

ments towards any implementation of BSW modules.

There are no dependencides to AUTOSAR SWS modules.

tive serialized data.

<span id="page-5-0"></span>**1.2.2 Limitations**

<span id="page-5-1"></span>**1.3 Dependencies**

<span id="page-6-0"></span>**1.4 Document Structure**

• Structure of Header Format

• Transport Protocol

7 of 58

The SOME/IP PRS will describe the following two aspects of SOME/IP.

• How the different data types are serialized as per SOME/IP

**Specification of Protocol for Event and RPC-based communication**

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

**Specification of SOME/IP on wire-format (Serialization)**

• Rules that govern the RPC for SOME/IP

> [\[PRS\\_SOMEIP\\_00925\]](#page-47-1) [\[PRS\\_SOMEIP\\_00926\]](#page-47-2)

> [\[PRS\\_SOMEIP\\_00171\]](#page-47-3) [\[PRS\\_SOMEIP\\_00924\]](#page-46-1)

> [\[PRS\\_SOMEIP\\_00920\]](#page-45-1) [\[PRS\\_SOMEIP\\_00921\]](#page-46-2) [\[PRS\\_SOMEIP\\_00922\]](#page-46-3) [\[PRS\\_SOMEIP\\_00923\]](#page-46-4) [\[PRS\\_SOMEIP\\_00927\]](#page-46-5) [\[PRS\\_SOMEIP\\_00928\]](#page-46-6)

> [\[PRS\\_SOMEIP\\_00187\]](#page-49-2) [\[PRS\\_SOMEIP\\_00188\]](#page-50-1) [\[PRS\\_SOMEIP\\_00189\]](#page-51-1) [\[PRS\\_SOMEIP\\_00190\]](#page-51-2) [\[PRS\\_SOMEIP\\_00191\]](#page-49-3) [\[PRS\\_SOMEIP\\_00195\]](#page-51-3) [\[PRS\\_SOMEIP\\_00537\]](#page-51-4) [\[PRS\\_SOMEIP\\_00539\]](#page-50-2) [\[PRS\\_SOMEIP\\_00576\]](#page-51-5) [\[PRS\\_SOMEIP\\_00614\]](#page-52-0) [\[PRS\\_SOMEIP\\_00901\]](#page-49-4) [\[PRS\\_SOMEIP\\_00902\]](#page-49-5) [\[PRS\\_SOMEIP\\_00903\]](#page-49-6) [\[PRS\\_SOMEIP\\_00904\]](#page-49-7) [\[PRS\\_SOMEIP\\_00905\]](#page-49-8) [\[PRS\\_SOMEIP\\_00910\]](#page-51-6)

> [\[PRS\\_SOMEIP\\_00179\]](#page-48-2) [\[PRS\\_SOMEIP\\_00180\]](#page-48-3) [\[PRS\\_SOMEIP\\_00181\]](#page-48-4) [\[PRS\\_SOMEIP\\_00182\]](#page-48-5) [\[PRS\\_SOMEIP\\_00183\]](#page-48-6) [\[PRS\\_SOMEIP\\_00909\]](#page-48-7)

<span id="page-7-0"></span>**2 Protocol Requirements**

<span id="page-7-1"></span>**2.1 Requirements Traceability**

**Feature Description Satisfied by**

event communication

error handling of RPC communication

field communication

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

uni-directional RPC communication

bi-directional RPC communication

<span id="page-7-4"></span>**[RS\_SOMEIP\_00004]** SOME/IP protocol shall support

<span id="page-7-3"></span>**[RS\_SOMEIP\_00006]** SOME/IP protocol shall support

<span id="page-7-2"></span>**[RS\_SOMEIP\_00007]** SOME/IP protocol shall support

<span id="page-7-6"></span>**[RS\_SOMEIP\_00008]** SOME/IP protocol shall support

<span id="page-7-5"></span>**[RS\_SOMEIP\_00009]** SOME/IP protocol shall support

> [\[PRS\\_SOMEIP\\_00137\]](#page-37-2) [\[PRS\\_SOMEIP\\_00138\]](#page-36-2) [\[PRS\\_SOMEIP\\_00139\]](#page-37-3) [\[PRS\\_SOMEIP\\_00140\]](#page-37-4) [\[PRS\\_SOMEIP\\_00141\]](#page-37-5) [\[PRS\\_SOMEIP\\_00142\]](#page-36-3) [\[PRS\\_SOMEIP\\_00154\]](#page-38-0) [\[PRS\\_SOMEIP\\_00160\]](#page-38-1) [\[PRS\\_SOMEIP\\_00535\]](#page-36-4) [\[PRS\\_SOMEIP\\_00706\]](#page-37-6) [\[PRS\\_SOMEIP\\_00707\]](#page-37-7) [\[PRS\\_SOMEIP\\_00708\]](#page-37-8) [\[PRS\\_SOMEIP\\_00709\]](#page-37-9) [\[PRS\\_SOMEIP\\_00710\]](#page-37-10) [\[PRS\\_SOMEIP\\_00711\]](#page-38-2) [\[PRS\\_SOMEIP\\_00720\]](#page-39-2) [\[PRS\\_SOMEIP\\_00721\]](#page-39-3) [\[PRS\\_SOMEIP\\_00722\]](#page-39-4) [\[PRS\\_SOMEIP\\_00723\]](#page-39-5) [\[PRS\\_SOMEIP\\_00724\]](#page-40-0) [\[PRS\\_SOMEIP\\_00725\]](#page-40-1) [\[PRS\\_SOMEIP\\_00726\]](#page-40-2) [\[PRS\\_SOMEIP\\_00727\]](#page-40-3) [\[PRS\\_SOMEIP\\_00728\]](#page-40-4) [\[PRS\\_SOMEIP\\_00729\]](#page-40-5) [\[PRS\\_SOMEIP\\_00730\]](#page-41-0) [\[PRS\\_SOMEIP\\_00731\]](#page-41-1) [\[PRS\\_SOMEIP\\_00732\]](#page-43-0) [\[PRS\\_SOMEIP\\_00733\]](#page-43-1) [\[PRS\\_SOMEIP\\_00734\]](#page-43-2) [\[PRS\\_SOMEIP\\_00735\]](#page-43-3) [\[PRS\\_SOMEIP\\_00736\]](#page-43-4) [\[PRS\\_SOMEIP\\_00738\]](#page-43-5) [\[PRS\\_SOMEIP\\_00740\]](#page-43-6) [\[PRS\\_SOMEIP\\_00741\]](#page-44-0) [\[PRS\\_SOMEIP\\_00742\]](#page-44-1) [\[PRS\\_SOMEIP\\_00743\]](#page-44-2) [\[PRS\\_SOMEIP\\_00744\]](#page-44-3) [\[PRS\\_SOMEIP\\_00745\]](#page-44-4) [\[PRS\\_SOMEIP\\_00746\]](#page-44-5) [\[PRS\\_SOMEIP\\_00747\]](#page-44-6) [\[PRS\\_SOMEIP\\_00748\]](#page-44-7) [\[PRS\\_SOMEIP\\_00749\]](#page-44-8) [\[PRS\\_SOMEIP\\_00750\]](#page-44-9) [\[PRS\\_SOMEIP\\_00751\]](#page-45-2) [\[PRS\\_SOMEIP\\_00752\]](#page-45-3) [\[PRS\\_SOMEIP\\_00753\]](#page-45-4) [\[PRS\\_SOMEIP\\_00754\]](#page-45-5)

<span id="page-8-0"></span>**[RS\_SOMEIP\_00010]** SOME/IP protocol shall support

9 of 58

different transport protocols

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

underneath

> [\[PRS\\_SOMEIP\\_00162\]](#page-39-6) [\[PRS\\_SOMEIP\\_00163\]](#page-39-7) [\[PRS\\_SOMEIP\\_00720\]](#page-39-2) [\[PRS\\_SOMEIP\\_00721\]](#page-39-3) [\[PRS\\_SOMEIP\\_00722\]](#page-39-4) [\[PRS\\_SOMEIP\\_00723\]](#page-39-5) [\[PRS\\_SOMEIP\\_00724\]](#page-40-0) [\[PRS\\_SOMEIP\\_00725\]](#page-40-1) [\[PRS\\_SOMEIP\\_00726\]](#page-40-2) [\[PRS\\_SOMEIP\\_00727\]](#page-40-3) [\[PRS\\_SOMEIP\\_00728\]](#page-40-4) [\[PRS\\_SOMEIP\\_00729\]](#page-40-5) [\[PRS\\_SOMEIP\\_00730\]](#page-41-0) [\[PRS\\_SOMEIP\\_00731\]](#page-41-1) [\[PRS\\_SOMEIP\\_00732\]](#page-43-0) [\[PRS\\_SOMEIP\\_00733\]](#page-43-1) [\[PRS\\_SOMEIP\\_00734\]](#page-43-2) [\[PRS\\_SOMEIP\\_00735\]](#page-43-3) [\[PRS\\_SOMEIP\\_00736\]](#page-43-4) [\[PRS\\_SOMEIP\\_00738\]](#page-43-5) [\[PRS\\_SOMEIP\\_00740\]](#page-43-6) [\[PRS\\_SOMEIP\\_00741\]](#page-44-0) [\[PRS\\_SOMEIP\\_00742\]](#page-44-1) [\[PRS\\_SOMEIP\\_00743\]](#page-44-2) [\[PRS\\_SOMEIP\\_00744\]](#page-44-3) [\[PRS\\_SOMEIP\\_00745\]](#page-44-4) [\[PRS\\_SOMEIP\\_00746\]](#page-44-5) [\[PRS\\_SOMEIP\\_00747\]](#page-44-6) [\[PRS\\_SOMEIP\\_00748\]](#page-44-7) [\[PRS\\_SOMEIP\\_00749\]](#page-44-8) [\[PRS\\_SOMEIP\\_00750\]](#page-44-9) [\[PRS\\_SOMEIP\\_00751\]](#page-45-2) [\[PRS\\_SOMEIP\\_00752\]](#page-45-3) [\[PRS\\_SOMEIP\\_00753\]](#page-45-4) [\[PRS\\_SOMEIP\\_00754\]](#page-45-5)

> [\[PRS\\_SOMEIP\\_00368\]](#page-19-3) [\[PRS\\_SOMEIP\\_00369\]](#page-19-4)

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-9-1"></span>**[RS\_SOMEIP\_00011]** SOME/IP protocol shall support

<span id="page-9-0"></span>**[RS\_SOMEIP\_00026]** SOME/IP protocol shall define the

10 of 58

endianness of header and payload

— AUTOSAR CONFIDENTIAL —

messages of different lengths

> [\[PRS\\_SOMEIP\\_00030\]](#page-14-3) [\[PRS\\_SOMEIP\\_00031\]](#page-15-2) [\[PRS\\_SOMEIP\\_00034\]](#page-15-3) [\[PRS\\_SOMEIP\\_00035\]](#page-15-4) [\[PRS\\_SOMEIP\\_00038\]](#page-15-5) [\[PRS\\_SOMEIP\\_00040\]](#page-19-5) [\[PRS\\_SOMEIP\\_00042\]](#page-15-6) [\[PRS\\_SOMEIP\\_00043\]](#page-16-1) [\[PRS\\_SOMEIP\\_00044\]](#page-16-2) [\[PRS\\_SOMEIP\\_00046\]](#page-16-3) [\[PRS\\_SOMEIP\\_00052\]](#page-17-5) [\[PRS\\_SOMEIP\\_00053\]](#page-17-6) [\[PRS\\_SOMEIP\\_00055\]](#page-17-3) [\[PRS\\_SOMEIP\\_00058\]](#page-18-2) [\[PRS\\_SOMEIP\\_00365\]](#page-19-6) [\[PRS\\_SOMEIP\\_00366\]](#page-19-7) [\[PRS\\_SOMEIP\\_00367\]](#page-18-3) [\[PRS\\_SOMEIP\\_00521\]](#page-17-7) [\[PRS\\_SOMEIP\\_00533\]](#page-17-8) [\[PRS\\_SOMEIP\\_00701\]](#page-18-4) [\[PRS\\_SOMEIP\\_00702\]](#page-16-4) [\[PRS\\_SOMEIP\\_00703\]](#page-16-5) [\[PRS\\_SOMEIP\\_00704\]](#page-16-6) [\[PRS\\_SOMEIP\\_00739\]](#page-17-9)

> [\[PRS\\_SOMEIP\\_00569\]](#page-20-0) [\[PRS\\_SOMEIP\\_00611\]](#page-19-8) [\[PRS\\_SOMEIP\\_00612\]](#page-21-2) [\[PRS\\_SOMEIP\\_00613\]](#page-21-3)

> [\[PRS\\_SOMEIP\\_00065\]](#page-21-4) [\[PRS\\_SOMEIP\\_00615\]](#page-21-5)

> [\[PRS\\_SOMEIP\\_00065\]](#page-21-4) [\[PRS\\_SOMEIP\\_00615\]](#page-21-5)

> [\[PRS\\_SOMEIP\\_00065\]](#page-21-4) [\[PRS\\_SOMEIP\\_00615\]](#page-21-5)

> [\[PRS\\_SOMEIP\\_00077\]](#page-22-1) [\[PRS\\_SOMEIP\\_00079\]](#page-22-2) [\[PRS\\_SOMEIP\\_00300\]](#page-34-3) [\[PRS\\_SOMEIP\\_00370\]](#page-22-3) [\[PRS\\_SOMEIP\\_00371\]](#page-22-4) [\[PRS\\_SOMEIP\\_00705\]](#page-34-4) [\[PRS\\_SOMEIP\\_00712\]](#page-22-5) [\[PRS\\_SOMEIP\\_00900\]](#page-22-6)

<span id="page-10-0"></span>**[RS\_SOMEIP\_00027]** SOME/IP protocol shall define the

<span id="page-10-1"></span>**[RS\_SOMEIP\_00028]** SOME/IP protocol shall specify the

<span id="page-10-2"></span>**[RS\_SOMEIP\_00030]** SOME/IP protocol shall support

<span id="page-10-3"></span>**[RS\_SOMEIP\_00031]** SOME/IP protocol shall support

<span id="page-10-4"></span>**[RS\_SOMEIP\_00032]** SOME/IP protocol shall support

<span id="page-10-5"></span>**[RS\_SOMEIP\_00033]** SOME/IP protocol shall support

11 of 58

header layout of messages

serialization algorithm for data

transporting integer data types

transporting boolean data type

transporting structured data types

transporting float data types

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

> [\[PRS\\_SOMEIP\\_00118\]](#page-34-5) [\[PRS\\_SOMEIP\\_00119\]](#page-34-6) [\[PRS\\_SOMEIP\\_00121\]](#page-35-0) [\[PRS\\_SOMEIP\\_00122\]](#page-35-1) [\[PRS\\_SOMEIP\\_00123\]](#page-35-2) [\[PRS\\_SOMEIP\\_00126\]](#page-35-3) [\[PRS\\_SOMEIP\\_00127\]](#page-35-4) [\[PRS\\_SOMEIP\\_00129\]](#page-35-5) [\[PRS\\_SOMEIP\\_00130\]](#page-35-6) [\[PRS\\_SOMEIP\\_00906\]](#page-35-7) [\[PRS\\_SOMEIP\\_00907\]](#page-35-8) [\[PRS\\_SOMEIP\\_00908\]](#page-35-9) [\[PRS\\_SOMEIP\\_00915\]](#page-36-5) [\[PRS\\_SOMEIP\\_00916\]](#page-36-6)

> [\[PRS\\_SOMEIP\\_00099\]](#page-31-1) [\[PRS\\_SOMEIP\\_00101\]](#page-32-1)

> [\[PRS\\_SOMEIP\\_00099\]](#page-31-1) [\[PRS\\_SOMEIP\\_00101\]](#page-32-1) [\[PRS\\_SOMEIP\\_00917\]](#page-31-2) [\[PRS\\_SOMEIP\\_00918\]](#page-31-3)

> [\[PRS\\_SOMEIP\\_00107\]](#page-32-2) [\[PRS\\_SOMEIP\\_00114\]](#page-33-0) [\[PRS\\_SOMEIP\\_00375\]](#page-32-3) [\[PRS\\_SOMEIP\\_00376\]](#page-32-4) [\[PRS\\_SOMEIP\\_00377\]](#page-32-5) [\[PRS\\_SOMEIP\\_00919\]](#page-34-7)

> [\[PRS\\_SOMEIP\\_00084\]](#page-29-1) [\[PRS\\_SOMEIP\\_00085\]](#page-29-2) [\[PRS\\_SOMEIP\\_00086\]](#page-29-3) [\[PRS\\_SOMEIP\\_00087\]](#page-30-0) [\[PRS\\_SOMEIP\\_00372\]](#page-29-4) [\[PRS\\_SOMEIP\\_00373\]](#page-30-1) [\[PRS\\_SOMEIP\\_00374\]](#page-30-2) [\[PRS\\_SOMEIP\\_00911\]](#page-30-3) [\[PRS\\_SOMEIP\\_00912\]](#page-30-4) [\[PRS\\_SOMEIP\\_00913\]](#page-30-5) [\[PRS\\_SOMEIP\\_00914\]](#page-31-4)

> [\[PRS\\_SOMEIP\\_00089\]](#page-30-6) [\[PRS\\_SOMEIP\\_00090\]](#page-30-7) [\[PRS\\_SOMEIP\\_00091\]](#page-30-8) [\[PRS\\_SOMEIP\\_00092\]](#page-30-9) [\[PRS\\_SOMEIP\\_00093\]](#page-30-10) [\[PRS\\_SOMEIP\\_00094\]](#page-31-5) [\[PRS\\_SOMEIP\\_00095\]](#page-31-6)

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-11-5"></span>**[RS\_SOMEIP\_00034]** SOME/IP protocol shall support

<span id="page-11-3"></span>**[RS\_SOMEIP\_00035]** SOME/IP protocol shall support

<span id="page-11-2"></span>**[RS\_SOMEIP\_00036]** SOME/IP protocol shall support

<span id="page-11-4"></span>**[RS\_SOMEIP\_00037]** SOME/IP protocol shall support

<span id="page-11-0"></span>**[RS\_SOMEIP\_00038]** SOME/IP protocol shall support

<span id="page-11-1"></span>**[RS\_SOMEIP\_00039]** SOME/IP protocol shall support

12 of 58

length

fixed length

flexible length

flexible length

transporting union data types

transporting one-dimensional and multi-dimensional array data types

transporting array data types with a

transporting array data types with

transporting string types with a fixed

transporting string data types with

— AUTOSAR CONFIDENTIAL —

> [\[PRS\\_SOMEIP\\_00201\]](#page-23-0) [\[PRS\\_SOMEIP\\_00202\]](#page-23-1) [\[PRS\\_SOMEIP\\_00203\]](#page-23-2) [\[PRS\\_SOMEIP\\_00204\]](#page-23-3) [\[PRS\\_SOMEIP\\_00205\]](#page-24-0) [\[PRS\\_SOMEIP\\_00206\]](#page-24-1) [\[PRS\\_SOMEIP\\_00208\]](#page-25-0) [\[PRS\\_SOMEIP\\_00209\]](#page-24-2) [\[PRS\\_SOMEIP\\_00210\]](#page-26-1) [\[PRS\\_SOMEIP\\_00211\]](#page-26-2) [\[PRS\\_SOMEIP\\_00212\]](#page-24-3) [\[PRS\\_SOMEIP\\_00213\]](#page-24-4) [\[PRS\\_SOMEIP\\_00214\]](#page-25-1) [\[PRS\\_SOMEIP\\_00215\]](#page-26-3) [\[PRS\\_SOMEIP\\_00216\]](#page-26-4) [\[PRS\\_SOMEIP\\_00217\]](#page-26-5) [\[PRS\\_SOMEIP\\_00218\]](#page-26-6) [\[PRS\\_SOMEIP\\_00220\]](#page-26-0) [\[PRS\\_SOMEIP\\_00221\]](#page-25-2) [\[PRS\\_SOMEIP\\_00222\]](#page-26-7) [\[PRS\\_SOMEIP\\_00223\]](#page-26-8) [\[PRS\\_SOMEIP\\_00224\]](#page-25-3) [\[PRS\\_SOMEIP\\_00225\]](#page-25-4) [\[PRS\\_SOMEIP\\_00226\]](#page-25-5) [\[PRS\\_SOMEIP\\_00227\]](#page-25-6) [\[PRS\\_SOMEIP\\_00228\]](#page-25-7) [\[PRS\\_SOMEIP\\_00229\]](#page-25-8) [\[PRS\\_SOMEIP\\_00230\]](#page-23-4) [\[PRS\\_SOMEIP\\_00231\]](#page-23-5)

> [\[PRS\\_SOMEIP\\_00367\]](#page-18-3)

<span id="page-12-1"></span>**[RS\_SOMEIP\_00050]** SOME/IP protocol shall support

<span id="page-12-0"></span>**[RS\_SOMEIP\_00051]** SOME/IP protocol shall provide

13 of 58

of large data

structs

serialization of extensible data

support for segmented transmission

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-13-0"></span>**3 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

Request/Response communica-

non-extensible (standard) struct

extensible struct

14 of 58

Event

specification that are not included in the [\[1,](#page-57-1) AUTOSAR glossary].

voked.

messages

tion a RPC that consists of request and response

Notification Event An event message of the notifier of a field.

Request a message of the client to the server invoking a method

method invocation

the consumers.

value of the field.

events, and fields

The glossary below includes acronyms and abbreviations relevant to the SOME/IP

Method A method, procedure, function, or subroutine that is called/in-

Parameters input, output, or input/output arguments of a method or an event Remote Procedure Call (RPC) A method call from one ECU to another that is transmitted using

Response a message of the server to the client transporting results of a

Field A field does represent a status and thus has an valid value at all

Service A logical combination of zero or more methods, zero or more events, and zero or more fields. Service Interface the formal specification of the service including its methods,

Eventgroup A logical grouping of events and notification events of fields inside

Service Instance Implementation of a service, which can exist more than once in

Server The ECU offering a service instance shall be called server in the context of this service instance. Client The ECU using the service instance of a server shall be called

Fire and Forget Requests without response message are called fire&forget. Union A data structure that dynamically assumes different data types.

members are possible.

**Table 3.1: Acronyms and Abbreviations**

— AUTOSAR CONFIDENTIAL —

a service in order to allow subscription

the vehicle and more than once on an ECU

client in the context of this service instance.

optional members are not possible.

A struct which is serialized without tags. At most, new members can be added in a compatible way at the end of the struct and

A struct which is serialized with tags. New members can be added in a compatible way at arbitrary positions and optional

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

Getter A Request/Response call that allows read access to a field. Setter A Request/Response call that allows write access to a field. Notifier Sends out event message with a new value on change of the

A uni-directional data transmission that is only invoked on changes or cyclically and is sent from the producer of data to

times on which getter, setter and notifier act upon.

<span id="page-14-0"></span>**4 Protocol specification**

are executed on provider side.

the value

subscription.

in-vehicle network.

<span id="page-14-3"></span>**[PRS\_SOMEIP\_00030]** d

<span id="page-14-2"></span>**4.1.1 Header**

15 of 58

on provider side

scriber.

SOME/IP provides service oriented communication over a network. It is based on service definitions that list the functionality that the service provides. A service can

Events provide data that are sent cyclically or on change from the provider to the sub-

Methods provide the possibility to the sbscriber to issue remote procedure calls which

• a notifier which sends data on change from the provider to the subscribers

• a getter which can be called by the subscriber to explicitely query the provider for

• a setter which can be called by the subscriber when it wants to change the value

The major difference between the notifier of a field and an event is that evetns are only sent on change, the notifier of a filed additionally sends the data directly after

Serialization describes the way data is represented in protocol data units (PDUs) as payload of either UDP or TCP messages, transported over an IP-based automotive

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-14-1"></span>**4.1 Specification of SOME/IP on wire-format (Serialization)**

consist of combinations of zero or multiple events, methods and fields.

Fields are combinations of one or more of the following three

The structure of header layout is as shown in the Figure [4.1.](#page-15-7) c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

<span id="page-15-7"></span>**Figure 4.1: SOME/IP Header Format**

<span id="page-15-2"></span>**[PRS\_SOMEIP\_00031]** d For interoperability reasons the header layout shall be identical for all implementations of SOME/IP. The fields are presented in transmission order

<span id="page-15-3"></span>**[PRS\_SOMEIP\_00034]** d The Message ID shall be a 32 Bit identifier that is used to identify the RPC call to a method of an application or to identify an event. c

**[PRS\_SOMEIP\_00035]** d The assignment of the Message ID shall be up to the user. However, the Message ID shall be unique for the whole system (i.e. the vehicle). The Message ID is similar to a CAN ID and should be handled via a comparable process.

<span id="page-15-5"></span>**[PRS\_SOMEIP\_00038]** d Message IDs of method calls shall be structured in the ID

**Table 4.1: Structure of ID**

<span id="page-15-6"></span>**[PRS\_SOMEIP\_00042]** d Length field shall contain the length in Byte starting from Request ID/Client ID until the end of the SOME/IP message. c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

<sup>15</sup> methods as shown in Table [4.1](#page-15-8)

Service ID [16 Bit] 0 [1 Bit] Method ID [last 15 Bit]

i.e. the fields on the top left are transmitted first. c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

<span id="page-15-0"></span>**4.1.1.1 Message ID [32 Bit]**

<span id="page-15-4"></span>*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

<span id="page-15-8"></span>c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

<span id="page-15-1"></span>**4.1.1.2 Length [32 Bit]**

<sup>16</sup> services with 2

with 2

<span id="page-16-0"></span>**4.1.1.3 Request ID [32 Bit]**

*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)* **Note:**

<span id="page-16-2"></span>than one request outstanding.

<span id="page-16-7"></span>c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

application/SW-C). c*()*

Client ID Prefix [8 Bits]

For example:

17 of 58

**Note:**

**4.1.1.3.1 Structure of the Request ID**

Client ID and Session ID as shown in Table [4.2](#page-16-7)

to the same method. c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

to the same method. c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

<span id="page-16-1"></span>of the same method, event, getter or setter.

The Request ID allows a provider and subscriber to differentiate multiple parallel uses

**[PRS\_SOMEIP\_00043]** d The Request ID shall be unique for a provider- and

**[PRS\_SOMEIP\_00704]** d When generating a response message, the provider shall copy the Request ID from the request to the response message. c

This allows the subscriber to map a response to the issued request even with more

**[PRS\_SOMEIP\_00044]** d Request IDs must not be reused until the response is arrived

<span id="page-16-3"></span>**[PRS\_SOMEIP\_00046]** d In AUTOSAR the Request ID shall be constructed of the

**Table 4.2: Structure of Request ID**

This means that the implementer of an ECU can define the Client-IDs as required by his implementation and the provider does not need to know this layout or definitions

**[PRS\_SOMEIP\_00702]** d The Client ID is the unique identifier for the calling client inside the ECU. The Client ID allows an ECU to differentiate calls from multiple clients

<span id="page-16-5"></span>**[PRS\_SOMEIP\_00703]** d The Session ID is a unique identifier chosen by the subscribers for each call. The Session ID allows a subscriber to differentiate multiple calls

**[PRS\_SOMEIP\_00532]** d The Client ID shall also support being unique in the overall vehicle by having a configurable prefix or fixed value (e.g. the most significant byte of Client ID being the diagnostics address or a configured Client ID for a given

— AUTOSAR CONFIDENTIAL —

Client ID [8 Bits] Session ID [16 Bits]

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-16-6"></span>subscriber-combination (i.e. one subscription) only. c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

or is not expected to arrive anymore (timeout). c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

Client ID [16 Bits] Session ID [16 Bits]

<span id="page-16-4"></span>because he just copies the complete Request-ID in the response.

**Table 4.3: Example of Client ID**

<span id="page-17-8"></span>**[PRS\_SOMEIP\_00533]** d Request/Response methods shall use session handling with Session IDs. Session ID should be incremented after each call. c

**[PRS\_SOMEIP\_00521]** d When the Session ID reaches 0xFFFF, it shall wrap around

<span id="page-17-9"></span>**[PRS\_SOMEIP\_00739]** d A subscriber has to ignore a reponse if the session id of

<span id="page-17-5"></span>**[PRS\_SOMEIP\_00052]** d Protocol Version shall be an 8 Bit field containing the

<span id="page-17-6"></span>**[PRS\_SOMEIP\_00053]** d Interface Version shall be an 8 Bit field that contains the

<span id="page-17-3"></span>**[PRS\_SOMEIP\_00055]** d The Message Type field is used to differentiate different

0x00 REQUEST A request expecting a response (even

0x02 NOTIFICATION A request of a notification/event callback

0x20 TP\_REQUEST A TP request expecting a response (even

0x22 TP\_NOTIFICATION A TP request of a notification/event call-

— AUTOSAR CONFIDENTIAL —

0x24 TP\_ERROR The TP response containing an error)

0x81 ERROR The response containing an error)

void)

void)

expecting no response

back expecting no response

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

types of messages and shall contain the following values as shown in Table [4.4](#page-17-4)

reponse does not equal the session id of request. c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

<span id="page-17-7"></span>*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

and start again. c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

<span id="page-17-0"></span>**4.1.1.4 Protocol Version [8 Bit]**

<span id="page-17-1"></span>**4.1.1.5 Interface Version [8 Bit]**

<span id="page-17-2"></span>**4.1.1.6 Message Type [8 Bit]**

c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

18 of 58

SOME/IP protocol version. c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

Major Version of the Service Interface. c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

<span id="page-17-4"></span>**Number Value Description**

0x01 REQUEST\_NO\_RETURN A fire&forget request

0x80 RESPONSE The response message

0x21 TP\_REQUEST\_NO\_RETURN A TP fire&forget request

0x23 TP\_RESPONSE The TP response message

**Table 4.4: Message Types**

<span id="page-18-4"></span>**[PRS\_SOMEIP\_00701]** d Regular request (message type 0x00) shall be answered by a response (message type 0x80), when no error occurred. If errors occur an error

It is also possible to send a request that does not have a response message (message type 0x01). For updating values through notification a callback interface exists

**[PRS\_SOMEIP\_00367]** d The 3rd highest bit of the Message Type (=0x20) shall be called TP-Flag and shall be set to 1 to signal that the current SOME/IP message is a segment. The other bits of the Message Type are set as specified in this Section. c

Segments of the Message Type Request (0x00) have the Message Type (0x20), segments of the Message Type Response (0x80) have the Message Type (0xa0), and so

<span id="page-18-2"></span>**[PRS\_SOMEIP\_00058]** d The Return Code shall be used to signal whether a request was successfully processed. For simplification of the header layout, every message transports the field Return Code. The allowed Return Codes for specific message

ERROR See Return Codes in [\[PRS\\_SOMEIP\\_00191\]](#page-49-3). Shall not be

**Table 4.5: Allowed Return Codes for spcific Message Types**

In the payload field the parameters are carried. The serialization of the parameters will

The size of the SOME/IP payload field depends on the transport protocol used. With UDP the SOME/IP payload shall be between 0 and 1400 Bytes. The limitation to 1400 Bytes is needed in order to allow for future changes to protocol stack (e.g. changing to

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

message (message type 0x81) shall be sent. c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

*[\(RS\\_SOMEIP\\_00027,](#page-10-0) [RS\\_SOMEIP\\_00051\)](#page-12-0)* **Note:**

types are shown in Table [4.5](#page-18-5) c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

<span id="page-18-5"></span>**Message Type Allowed Return Codes** REQUEST N/A set to 0x00 (E\_OK) REQUEST\_NO\_RETURN N/A set to 0x00 (E\_OK) NOTIFICATION N/A set to 0x00 (E\_OK)

RESPONSE See Return Codes in [\[PRS\\_SOMEIP\\_00191\]](#page-49-3)

0x00 (E\_OK).

on. For details see (Chapter [4.2.1.4\)](#page-39-1)

<span id="page-18-0"></span>**4.1.1.7 Return Code [8 Bit]**

<span id="page-18-1"></span>**4.1.1.8 Payload [variable size]**

be specified in the following section.

19 of 58

<span id="page-18-3"></span>(message type 0x02).

IPv6 or adding security means). Since TCP supports segmentation of payloads, larger

Eventgroup is a logical grouping of events and notification events of fields inside a

**[PRS\_SOMEIP\_00040]** d Events and notifications are transported using RPC, Events

Service ID [16 Bit] 1 [1 Bit] Event ID [last 15 Bit]

**Table 4.6: Structure of Event ID**

<span id="page-19-6"></span>**[PRS\_SOMEIP\_00365]** d Empty eventgroups shall not be used. c

**[PRS\_SOMEIP\_00366]** d Events as well as fields are mapped to at least one event-

<span id="page-19-3"></span>**[PRS\_SOMEIP\_00368]** d SOME/IP Header shall be encoded in network byte order

**[PRS\_SOMEIP\_00369]** d The byte order of the parameters inside the payload shall be

The serialization is based on the parameter list defined by the interface specification. The interface specification defines the exact position of all data structures in the PDU

Alignment is used to align the beginning of data by inserting padding elements after the data in order to ensure that the aligned data starts at certain memory addresses.

There are processor architectures which can access data more efficiently (i.e. master) when they start at addresses which are multiples of a certain number (e.g multiples of

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

Payload might consists of data elements for events or parameters for methods.

sizes are automatically supported.

<span id="page-19-0"></span>**4.1.2 Event, Field and Eventgroup**

<span id="page-19-5"></span>service in order to allow subscription.

<span id="page-19-9"></span>c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

<span id="page-19-7"></span>*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

<span id="page-19-1"></span>**4.1.3 Endianess**

<span id="page-19-8"></span>32 Bit).

20 of 58

group. c*[\(RS\\_SOMEIP\\_00027\)](#page-10-0)*

<span id="page-19-4"></span>(big endian). c*[\(RS\\_SOMEIP\\_00026\)](#page-9-0)*

<span id="page-19-2"></span>**4.1.4 Serialization of Data Structures**

and has to consider the memory alignment.

defined by configuration. c*[\(RS\\_SOMEIP\\_00026\)](#page-9-0)*

shall be structured as shown in Table [4.6](#page-19-9)

**[PRS\_SOMEIP\_00611]** d Alignment of data shall be realized by inserting padding elements after the variable size data if the variable size data is not the last element in the

**Figure 4.2: SOME/IP Padding Example 01**

<span id="page-20-0"></span>**Figure 4.3: SOME/IP Padding Example 02**

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

serialized data stream. c*[\(RS\\_SOMEIP\\_00028\)](#page-10-1)*

Please note that the padding value is not defined.

**Note:**

**[PRS\_SOMEIP\_00569]** d Alignment shall always be calculated from start of SOME/IP

<span id="page-21-2"></span>**[PRS\_SOMEIP\_00612]** d There shall be no padding behind fixed length data elements

If data behind fixed length data elements shall be padded, this has to be explicitly

**[PRS\_SOMEIP\_00613]** d The alignment of data behind variable length data elements

<span id="page-21-4"></span>**[PRS\_SOMEIP\_00065]** d The following basic datatypes as shown in Table [4.7](#page-21-6) shall be

float32 floating point number 32 IEEE 754 binary32 (Single Preci-

float64 floating point number 64 IEEE 754 binary64 (Double Preci-

**Table 4.7: Supported basic Data Types**

**[PRS\_SOMEIP\_00615]** d For the evaluation of a Boolean value only the lowest bit of the uint8 is interpreted and the rest is ignored. c*[\(RS\\_SOMEIP\\_00030,](#page-10-2)*

The serialization of a struct shall be close to the in-memory layout. This means, only the parameters shall be serialized sequentially into the buffer. Especially for structs it

— AUTOSAR CONFIDENTIAL —

sion)

sion)

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

to ensure alignment of the following data. c*[\(RS\\_SOMEIP\\_00028\)](#page-10-1)*

shall be a multiple of 8, 16 or 32 Bits. c*[\(RS\\_SOMEIP\\_00028\)](#page-10-1)*

c*[\(RS\\_SOMEIP\\_00030,](#page-10-2) [RS\\_SOMEIP\\_00031,](#page-10-3) [RS\\_SOMEIP\\_00032\)](#page-10-4)*

boolean TRUE/FALSE value 8 FALSE (0), TRUE (1)

<span id="page-21-6"></span>**Type Description Size [bit] Remark**

<span id="page-21-5"></span>The Byte Order is specified for each parameter by configuration.

message. c*[\(RS\\_SOMEIP\\_00028\)](#page-10-1)*

<span id="page-21-3"></span>considered in the data type definition.

uint8 unsigned Integer 8 uint16 unsigned Integer 16 uint32 unsigned Integer 32 sint8 signed Integer 8 sint16 signed Integer 16 sint32 signed Integer 32

*[RS\\_SOMEIP\\_00031,](#page-10-3) [RS\\_SOMEIP\\_00032\)](#page-10-4)*

<span id="page-21-1"></span>**4.1.4.2 Structured Datatypes (structs)**

is important to consider the correct memory alignment.

<span id="page-21-0"></span>**4.1.4.1 Basic Datatypes**

**Note:**

supported:

uint32 a

uint32 d

…

float32 b\_1 float32 b\_2

float32 e\_1 float32 e\_2

serialization

Example:

Struct\_1

uint32 a

dummy/padding data. c*[\(RS\\_SOMEIP\\_00033\)](#page-10-5)*

<span id="page-22-6"></span>*[\(RS\\_SOMEIP\\_00033\)](#page-10-5)*

**bers**

serialized byte stream.

23 of 58

<span id="page-22-5"></span>formed. c*[\(RS\\_SOMEIP\\_00033\)](#page-10-5)*

float32 b[2]

Struct\_2 c Struct\_2

uint32 d

float32 e[2]

**Figure 4.4: Serialization of Structs**

Struct\_3 f

<span id="page-22-1"></span>**[PRS\_SOMEIP\_00077]** d The SOME/IP implementation shall not automatically insert

<span id="page-22-2"></span>**[PRS\_SOMEIP\_00079]** d An optional length field of 8, 16 or 32 Bit may be inserted in

<span id="page-22-3"></span>**[PRS\_SOMEIP\_00370]** d The length field of the struct shall describe the number of

<span id="page-22-4"></span>**[PRS\_SOMEIP\_00371]** d If the length is greater than the length of the struct as specified in the data type definition only the bytes specified in the data type shall be interpreted and the other bytes shall be skipped based on the length field. c

**[PRS\_SOMEIP\_00900]** d If the length is less than the sum of the lengths of all struct members and no substitution for the missing data can be provided locally by the receiver, the deserialization shall be aborted and the message shall be treated as mal-

**[PRS\_SOMEIP\_00712]** d The serialization of structs shall follow the depth-first-

<span id="page-22-0"></span>**4.1.4.3 Structured Datatypes and Arguments with Identifier and optional mem-**

To achieve enhanced forward and backward compatibility, an additional Data ID can be added in front of struct members or method arguments. The receiver then can skip unknown members/arguments, i.e. where the Data ID is unknown. New members/arguments can be added at arbitrary positions when Data IDs are transferred in the

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

front of the Struct depending on the configuration. c*[\(RS\\_SOMEIP\\_00033\)](#page-10-5)*

bytes this struct occupies for SOME/IP transport. c*[\(RS\\_SOMEIP\\_00033\)](#page-10-5)*

traversal of the structured data type. c*[\(RS\\_SOMEIP\\_00033\)](#page-10-5)*

Moreover, the usage of Data IDs allows describing structs and methods with optional members/arguments. Whether a member/argument is optional or not, is defined in the

Whether an optional member/argument is actually present in the struct/method or not, must be determined during runtime. How this is realized depends on the used programming language or software platform (e.g. using a special available flag, using a

**[PRS\_SOMEIP\_00201] DRAFT** d A Data ID shall be unique within the direct members

**[PRS\_SOMEIP\_00230] DRAFT** d A Data ID shall be defined either for all members of the same hierarchical level of a struct or for none of them. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

<span id="page-23-5"></span>**[PRS\_SOMEIP\_00231] DRAFT** d A Data ID shall be defined either for all arguments

In addition to the Data ID, a wire type encodes the datatype of the following member.

**[PRS\_SOMEIP\_00202] DRAFT** d The length of a tag shall be two bytes. c

Refer to the Figure [4.5](#page-23-6) for the layout of the tag. Bit 7 is the highest significant bit of a

<span id="page-23-6"></span>**Figure 4.5: Tag Layout**

<span id="page-23-3"></span>**[PRS\_SOMEIP\_00204] DRAFT** d The lower significant part of the Data ID of the member shall be encoded in bits 7-0 of the second byte of the tag. The higher significant part of the Data ID of the member shall be encoded in bits 3-0 of the first byte. c

— AUTOSAR CONFIDENTIAL —

**Sig. Part) Data ID (Lower Sig. Part) Length Field (8/16/32 bit) Member Data ...**

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-23-0"></span>special method, using pointers which might be null, ...).

of a method or for none of them. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

**[PRS\_SOMEIP\_00203] DRAFT** d The tag shall consist of

• Data ID (Bit 3-0 of the first byte and bit 7-0 of the second byte)

Byte n Byte n + 1 Byte n + 2 ...

7 0 7 0 7/15/31 0

• reserved (Bit 7 of the first byte)

• wire type (Bit 6-4 of the first byte)

byte, bit 0 is the lowest significant bit of a byte.

<span id="page-23-1"></span>Data ID and wire type are encoded in a so-called tag.

of a struct or arguments of a method. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

<span id="page-23-4"></span>a Data ID does not need to be unique across different structs or methods.

data definition.

**Note:**

<span id="page-23-2"></span>*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

**reserved**

24 of 58

**Wire Type Data ID (Higher**

The Data ID of the member is 1266 (dec). Then bits 3-0 of the first byte are set to 0x4.

**[PRS\_SOMEIP\_00205] DRAFT** d The wire type shall determine the type of the following data of the member. The value shall be assigned as shown in Table [4.8.](#page-24-5) c

4 Complex Data Type: Array, Struct,

5 Complex Data Type: Array, Struct,

6 Complex Data Type: Array, Struct,

7 Complex Data Type: Array, Struct,

**Table 4.8: Message Types**

wire type 4 ensures the compatibility with the current approach where the size of length fields is statically configured. This approach has the drawback that changing the size of the length field during evolution of interfaces is always incompatible. Thus, wire types 5, 6 and 7 allow to encode the size of the used length field in the transferred byte stream. A serializer may use this, if the statically configured size of the length field is

**[PRS\_SOMEIP\_00206] DRAFT** d If the wire type is set to 5, 6 or 7, the size of the length field defined in the data definition shall be ignored and the size of the length

<span id="page-24-2"></span>**[PRS\_SOMEIP\_00209] DRAFT** d If a Data ID is configured for a member of a struct/argument of a method, a tag shall be inserted in the serialized byte stream. c

regarding the existence of Data IDs, refer to [\[PRS\\_SOMEIP\\_00230\]](#page-23-4) and

**[PRS\_SOMEIP\_00212] DRAFT** d If the datatype of the serialized member/argument is a basic datatype (wire types 0-3) and a Data ID is configured, the tag shall be inserted directly in front of the member/argument. No length field shall be inserted into the

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

field shall be selected according to the wire type. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

<span id="page-24-1"></span>not sufficient to hold the current size of the data struct.

*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)* **Note:**

<span id="page-24-4"></span>serialized stream. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

<span id="page-24-3"></span>[\[PRS\\_SOMEIP\\_00231\]](#page-23-5).

25 of 58

String, Union with length field of static size (configured in data defi-

String, Union with length field size 1

String, Union with length field size 2

String, Union with length field size 4

byte (ignore static definition)

byte (ignore static definition)

byte (ignore static definition)

**Wire Type Following Data**

 8 Bit Data Base data type 16 Bit Data Base data type 32 Bit Data Base data type 64 Bit Data Base data type

nition)

**Example:**

**Note:**

<span id="page-24-0"></span>The second byte is set to 0xF2.

<span id="page-24-5"></span>*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

**[PRS\_SOMEIP\_00213] DRAFT** d If the datatype of the serialized member/argument is not a basic datatype (wire type 4-7) and a Data ID is configured, the tag shall be

<span id="page-25-1"></span>**[PRS\_SOMEIP\_00214] DRAFT** d If the datatype of the serialized member/argument is not a basic datatype and a Data ID is configured, a length field shall always be inserted

The length field is required to skip unknown members/arguments during deserializa-

**[PRS\_SOMEIP\_00221] DRAFT** d The length field shall always contain the length up

<span id="page-25-0"></span>**[PRS\_SOMEIP\_00208] DRAFT** d If the member itself is of type struct, there shall be exactly one length field. The length field is added according to requirements

**[PRS\_SOMEIP\_00225] DRAFT** d If the member itself is of type dynamic length string, there shall be exactly one length field. The length field is added according to requirements [\[PRS\\_SOMEIP\\_00089\]](#page-30-6), [\[PRS\\_SOMEIP\\_00090\]](#page-30-7), [\[PRS\\_SOMEIP\\_00093\]](#page-30-10),

<span id="page-25-3"></span>**[PRS\_SOMEIP\_00224] DRAFT** d If the member itself is of type fixed length string, there shall be exactly one length field corresponding to dynamic length strings. c

when serialized without tag, fixed length strings do not have a length field. For the serialization with tag, a length field is also required for fixed length strings in the same

**[PRS\_SOMEIP\_00227] DRAFT** d If the member itself is of type dynamic length array, there shall be exactly one length field. The length field is added according to requirements [\[PRS\\_SOMEIP\\_00376\]](#page-32-4), [\[PRS\\_SOMEIP\\_00107\]](#page-32-2), [\[PRS\\_SOMEIP\\_00377\]](#page-32-5) with

<span id="page-25-5"></span>**[PRS\_SOMEIP\_00226] DRAFT** d If the member itself is of type fixed length array, there shall be exactly one length field corresponding to dynamic length arrays. c

**[PRS\_SOMEIP\_00228] DRAFT** d If the member itself is of type union, there shall be exactly one length field. The length field is added according to requirements [\[PRS\\_SOMEIP\\_00119\]](#page-34-6), [\[PRS\\_SOMEIP\\_00121\]](#page-35-0) with a size of 8,16 or 32 bit. c

<span id="page-25-8"></span>**[PRS\_SOMEIP\_00229] DRAFT** d If the member itself is of type union, the length field shall cover the size of the type field, data and padding bytes. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

For the serialization without tags, the length field of unions does not cover the type

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-25-4"></span>[\[PRS\\_SOMEIP\\_00079\]](#page-22-2) and [\[PRS\\_SOMEIP\\_00370\]](#page-22-3). c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

[\[PRS\\_SOMEIP\\_00094\]](#page-31-5) and [\[PRS\\_SOMEIP\\_00095\]](#page-31-6). c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

inserted in front of the length field. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

in front of the member/argument. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

to the next tag of the struct. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

**Rationale:**

*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

<span id="page-25-7"></span>*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

**Note:**

26 of 58

<span id="page-25-6"></span>way as for dynamic length strings.

a size of 8, 16 or 32 bit. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

**Note:**

<span id="page-25-2"></span>tion.

field (see [\[PRS\\_SOMEIP\\_00126\]](#page-35-3)). For the serialization with tags, it is required that the

**[PRS\_SOMEIP\_00210] DRAFT** d A member of a non-extensible (standard) struct which is of type extensible struct, shall be serialized according to the requirements

<span id="page-26-2"></span>**[PRS\_SOMEIP\_00211] DRAFT** d A member of an extensible struct which is of type non-extensible (standard) struct, shall be serialized according to the requirements for

<span id="page-26-7"></span>**[PRS\_SOMEIP\_00222] DRAFT** d The alignment of variable length data according to

When alignment greater 8 bits is used, the serializer may add padding bytes after variable length data. The padding bytes are not covered by the length field. If the receiver does not know the Data ID of the member, it also does not know that it is

<span id="page-26-3"></span>**[PRS\_SOMEIP\_00215] DRAFT** d If length fields of static size are used (wire type 4), the size of the length field for arrays, structs and strings shall be identical and shall be greater than 0 in the configuration. Moreover, the size of the length field shall be configured for the top-level struct or method request/response. All arrays, structs and strings used within a struct or all arguments within a method shall inherit the size of the

In case of an unknown member or argument, the deserializer cannot determine the

<span id="page-26-4"></span>**[PRS\_SOMEIP\_00216] DRAFT** d The serializer shall not include optional members/arguments in the serialized byte stream if they are marked as not available. c

**[PRS\_SOMEIP\_00223] DRAFT** d The deserializer shall ignore if optional members/ar-

<span id="page-26-5"></span>**[PRS\_SOMEIP\_00217] DRAFT** d If the deserializer reads an unknown Data ID (i.e. not contained in its data definition), it shall skip the unknown member/argument by using

**[PRS\_SOMEIP\_00218] DRAFT** d If the deserializer cannot find a required (i.e. nonoptional) member/argument defined in its data definition in the serialized byte stream, the deserialization shall be aborted and the message shall be treated as malformed. c

<span id="page-26-0"></span>**[PRS\_SOMEIP\_00220] DRAFT** d If the serialization with tags will be introduced for an existing service interface where tags not have been used, the major interface version

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

guments are not available in the serialized bye stream. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

<span id="page-26-6"></span>the information of the wire type and length field. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

shall be incremented and used to indicate this. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

<span id="page-26-1"></span>complete content of the serialized union is covered by the length field.

[\[PRS\\_SOMEIP\\_00611\]](#page-19-8) shall always be 8 bit. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

variable length data and that there might be padding bytes.

length field from the top-level definition. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

for extensible structs. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

standard structs. c*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

actual datatype of the member/argument.

**Rationale:**

**Rationale:**

<span id="page-26-8"></span>*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

*[\(RS\\_SOMEIP\\_00050\)](#page-12-1)*

> **myStruct\_length a\_tag = 0x0000**

**b\_tag = 0x0001**

**c\_tag = 0x4002 c\_length c1 c2 c3\_length c31 c32\_length c321 c322\_length c322 … c323 c33 c4\_length c4 … c5**

**d\_tag = 0x0003**

**e\_tag = 0x4004 e\_length e1 e2**

**f\_tag = 0x0005**

**g\_tag = 0x0006**

**d**

**f**

**g**

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

**a**

**b**

The receiver only handles received messages that match all configured values of Message ID, Protocol Version, Interface Version and Message-Type (see

<span id="page-27-0"></span>**Figure 4.6: Example 01 for serializing structures with tags**

— AUTOSAR CONFIDENTIAL —

**4.1.4.3.1 Example for serializing structures with tags**

**Note:**

[\[PRS\\_SOMEIP\\_00195\]](#page-51-3)).

**struct myStruct**

 **uint8 c1 uint8 c2 struct c3 uint8 c31 struct c32 uint8 c321 uint8[] c322 uint8 c323 uint8 c33 uint8[]c4 uint8 c5**

 **uint8 e1 uint8 e2**

28 of 58

 **unit8 a /\* Data ID = 0 \*/ uint8 b /\* Data ID = 1 \*/ struct c /\* Data ID = 2 \*/** 

 **uint8 d /\* Data ID = 3 \*/ struct e /\* Data ID = 4 \*/**

 **uint8 f /\* Data ID = 5 \*/ uint8 g /\* Data ID = 6 \*/**

> **a b c\_length c1 c2 c3\_length c31\_tag = 0x0000**

**c31**

**c33 c4\_length c4 … c5 d e\_length e1 e2 f g**

**myStruct\_length**

**c32\_tag = 0x4002 c32\_length c321 c322\_length c322 … c323**

**c33\_tag = 0x0001**

**myStruct\_length**

**c322\_tag = 0x4001 c322\_length c322 …**

**c323\_tag = 0x0000**

**a b c\_length c1 c2 c3\_length c31 c32\_length c321\_tag = 0x0002**

**c321**

**c323 c33 c4\_length c4 … c5 d e\_length e1 e2 f g**

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

**struct myStruct unit8 a uint8 b struct c uint8 c1 uint8 c2 struct c3**

 **uint8[]c4 uint8 c5 uint8 d struct e uint8 e1 uint8 e2 uint8 f uint8 g**

**struct myStruct unit8 a uint8 b struct c uint8 c1 uint8 c2 struct c3 uint8 c31 struct c32**

 **uint8 c33 uint8[]c4 uint8 c5 uint8 d struct e uint8 e1 uint8 e2 uint8 f uint8 g**

**Note:**

29 of 58

 **uint8 c31 /\* Data ID = 0 \*/ struct c32 /\* Data ID = 2 \*/ uint8 c321 uint8[] c322 uint8 c323 uint8 c33 /\* Data ID = 1 \*/**

 **uint8 c321 /\* Data ID = 2 \*/**

u**int8[] c322 /\* Data ID = 1 \*/ uint8 c323 /\* Data ID = 0 \*/**

<span id="page-28-0"></span>**Figure 4.7: Example 02 for serializing structures with tags**

<span id="page-28-1"></span>**Figure 4.8: Example 03 for serializing structures with tags**

In the examples Figure [4.6,](#page-27-0) Figure [4.7](#page-28-0) and Figure [4.8](#page-28-1) the top-level struct has a length field because it is assumed that the size of the length field is statically configured.

— AUTOSAR CONFIDENTIAL —

**SOME/IP Header (Response)**

**d\_tag = 0x2000**

**e\_tag = 0x0001**

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

**d**

**e**

According to [\[PRS\\_SOMEIP\\_00215\]](#page-26-3), the size of length field is configured for the toplevel struct and is passed on to the sub elements. Thus, the top-level struct itself has a

When the size of the length field is not statically configured (i.e. using wire types 5-7),

length field due to [\[PRS\\_SOMEIP\\_00925\]](#page-47-1) and [\[PRS\\_SOMEIP\\_00926\]](#page-47-2).

**SOME/IP Header (Request)**

**uint8 myFunction ( IN uint8 a, IN uint8 b, IN myStruct c, OUT uint32 d, OUT uint8 e) /\* Data ID = 0 \*/ /\* Data ID = 2 \*/ /\* Data ID = 3 \*/ /\*Data ID = 0 \*/ /\*Data ID = 1 \*/**

<span id="page-29-5"></span>**Figure 4.9: Example for serialization of arguments with tags**

In the example Figure [4.9](#page-29-5) there is no additional length field between the end of the SOME/IP header and the first tag. This would be redundant to the message length

Following requirements are common for both fixed length and dynamic legth strings.

<span id="page-29-4"></span>**[PRS\_SOMEIP\_00372]** d Different Unicode encoding shall be supported including

<span id="page-29-1"></span>**[PRS\_SOMEIP\_00084]** d UTF-16LE and UTF-16BE strings shall be zero terminated with a "\0" character. This means they shall end with (at least) two 0x00 Bytes. c

<span id="page-29-2"></span>**[PRS\_SOMEIP\_00085]** d UTF-16LE and UTF-16BE strings shall have an even length.

— AUTOSAR CONFIDENTIAL —

**a\_tag = 0x0000**

**b\_tag = 0x0002**

**c\_tag = 0x4003**

UTF-8, UTF-16BE and UTF-16LE. c*[\(RS\\_SOMEIP\\_00038\)](#page-11-0)*

**a**

**b**

**Note:**

field in the SOME/IP header.

<span id="page-29-0"></span>**4.1.4.4 Strings**

*[\(RS\\_SOMEIP\\_00038\)](#page-11-0)*

<span id="page-29-3"></span>c*[\(RS\\_SOMEIP\\_00038\)](#page-11-0)*

30 of 58

**c\_length c ...**

**4.1.4.3.2 Example for serialization of arguments with tags**

the top-level struct would not have a length field.

**[PRS\_SOMEIP\_00086]** d UTF-16LE and UTF-16BE strings having a odd length the last byte shall be ignored. The two bytes before shall be 0x00 bytes (termination). c

**[PRS\_SOMEIP\_00087]** d All strings shall always start with a Byte Order Mark (BOM). The BOM shall be included in fixed-length-strings as well as dynamic-length strings.

<span id="page-30-1"></span>**[PRS\_SOMEIP\_00373]** d Strings shall be terminated with a "\0"-character despite hav-

<span id="page-30-2"></span>**[PRS\_SOMEIP\_00374]** d The length of the string (this includes the "\0") in Bytes has to be specified in the data type definition. Fill unused space using "\0". BOM is included

**[PRS\_SOMEIP\_00911]** d If the length of a string with fixed length is greater than expected (expectation shall be based on the data type definition), the deserialization shall be aborted and the message shall be treated as malformed. c*[\(RS\\_SOMEIP\\_00038\)](#page-11-0)*

<span id="page-30-4"></span>**[PRS\_SOMEIP\_00912]** d If the length of a string with fixed length is less than expected (expectation shall be based on the data type definition) and it is correctly terminated

<span id="page-30-5"></span>**[PRS\_SOMEIP\_00913]** d If the length of a string with fixed length is less than expected (expectation shall be based on the data type definition) and it is not correctly terminated using "\0", the deserialization shall be aborted and the message shall be treated as

<span id="page-30-6"></span>**[PRS\_SOMEIP\_00089]** d Strings with dynamic length shall start with a length field.

<span id="page-30-7"></span>**[PRS\_SOMEIP\_00090]** d The length field is placed before the BOM, and the BOM is

The maximum number of bytes of the string (including termination with "\0") shall also

**[PRS\_SOMEIP\_00092]** d [\[PRS\\_SOMEIP\\_00084\]](#page-29-1), [\[PRS\\_SOMEIP\\_00085\]](#page-29-2) and [\[PRS\\_SOMEIP\\_00086\]](#page-29-3) shall also be valid for strings with dynamic length. c

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-30-8"></span>**[PRS\_SOMEIP\_00091]** d String are terminated with a "\0". c*[\(RS\\_SOMEIP\\_00039\)](#page-11-1)*

BOM allows the possibility to detect the used encoding. c*[\(RS\\_SOMEIP\\_00038\)](#page-11-0)*

<span id="page-30-0"></span>*[\(RS\\_SOMEIP\\_00038\)](#page-11-0)*

**4.1.4.4.1 Strings (fixed length)**

ing a fixed length. c*[\(RS\\_SOMEIP\\_00038\)](#page-11-0)*

using "\0", it shall be accepted. c*[\(RS\\_SOMEIP\\_00038\)](#page-11-0)*

The length is measured in Bytes. c*[\(RS\\_SOMEIP\\_00039\)](#page-11-1)*

included in the length. c*[\(RS\\_SOMEIP\\_00039\)](#page-11-1)*

<span id="page-30-9"></span>be derived from the data type definition.

<span id="page-30-10"></span>*[\(RS\\_SOMEIP\\_00039\)](#page-11-1)*

<span id="page-30-3"></span>in the length. c*[\(RS\\_SOMEIP\\_00038\)](#page-11-0)*

malformed. c*[\(RS\\_SOMEIP\\_00038\)](#page-11-0)*

**4.1.4.4.2 Strings (dynamic length)**

**Note:**

**[PRS\_SOMEIP\_00093]** d Dynamic length strings shall have a length field of 8, 16 or 32 Bit. This length is defined by the Interface Specification. c*[\(RS\\_SOMEIP\\_00039\)](#page-11-1)*

<span id="page-31-5"></span>**[PRS\_SOMEIP\_00094]** d If not specified otherwise in the interface specification the length of the length field is 32 Bit (default length of length field). c*[\(RS\\_SOMEIP\\_00039\)](#page-11-1)*

<span id="page-31-6"></span>**[PRS\_SOMEIP\_00095]** d The length of the Strings length field is not considered in the value of the length field; i.e. the length field does not count itself. c

**[PRS\_SOMEIP\_00914]** d If the length of a string with variable length is greater than expected (expectation shall be based on the data type definition), the deserialization shall be aborted and the message shall be treated as malformed. c*[\(RS\\_SOMEIP\\_00038\)](#page-11-0)*

Instead of transferring application strings as SOME/IP strings with BOM and "\0" termination, strings can also be transported as plain dynamic length arrays without BOM and "\0" termination (see chapter [4.1.4.6\)](#page-32-0). Please note that this requires the full string

The length of fixed length arrays is defined by the data type definition. They can be seen as repeated elements. In chapter [4.1.4.6](#page-32-0) dynamic length arrays are shown, which can be also used. Fixed length arrays are easier for use in very small devices. Dynamic

**[PRS\_SOMEIP\_00917]** d If the length of an fixed length array is greater than expected (expectation shall be based on the data type definition) only the elements specified in the data type shall be interpreted and the other bytes shall be skipped based on the

**[PRS\_SOMEIP\_00918]** d If the length of a fixed length array is less than expected (expectation shall be based on the data type definition) and no substitution for the missing data can be provided locally by the receiver, the deserialization shall be aborted and

The one-dimensional arrays with fixed length "n" shall carry exactly "n" elements of the same type. The layout is shown in Figure [4.10.](#page-32-6) c*[\(RS\\_SOMEIP\\_00035,](#page-11-3)*

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

handling (e.g. endianness conversion) to be done in the applications.

<span id="page-31-2"></span>length arrays might need more resources on the ECU using them.

the message shall be treated as malformed. c*[\(RS\\_SOMEIP\\_00036\)](#page-11-2)*

<span id="page-31-4"></span>*[\(RS\\_SOMEIP\\_00039\)](#page-11-1)*

<span id="page-31-0"></span>**4.1.4.5 Arrays (fixed length)**

<span id="page-31-3"></span>length field. c*[\(RS\\_SOMEIP\\_00036\)](#page-11-2)*

**4.1.4.5.1 One-dimensional**

<span id="page-31-1"></span>**[PRS\_SOMEIP\_00099]** d

*[RS\\_SOMEIP\\_00036\)](#page-11-2)*

**…**

**…**

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

Element\_1 Element\_2 Element\_3 Element\_n

<span id="page-32-6"></span>n \* e

**Figure 4.10: One-dimensional array (fixed length)**

The serialization of multidimensional arrays follows the in-memory layout of multidimensional arrays in the programming language (row-major order) and is shown in

Element\_1 Element\_2 Element\_n

<span id="page-32-7"></span>n \* ( m \* e )

**Figure 4.11: Multidimensional array (fixed length)**

<span id="page-32-3"></span>**[PRS\_SOMEIP\_00375]** d The layout of arrays with dynamic length shall be based on

<span id="page-32-4"></span>**[PRS\_SOMEIP\_00376]** d An optional length field at the beginning of an array should

**[PRS\_SOMEIP\_00107]** d The length field shall have a length of 0, 8, 16 or 32 Bits.

— AUTOSAR CONFIDENTIAL —

<span id="page-32-2"></span>be used to specify the length of the array in Bytes. c*[\(RS\\_SOMEIP\\_00037\)](#page-11-4)*

<span id="page-32-5"></span>This shall be determined by configuration. c*[\(RS\\_SOMEIP\\_00037\)](#page-11-4)*

Figure [4.11.](#page-32-7) c*[\(RS\\_SOMEIP\\_00035,](#page-11-3) [RS\\_SOMEIP\\_00036\)](#page-11-2)*

the layout of fixed length arrays. c*[\(RS\\_SOMEIP\\_00037\)](#page-11-4)*

E1,m

Static Array a[n]

element size e

**4.1.4.5.2 Multidimensional**

<span id="page-32-1"></span>**[PRS\_SOMEIP\_00101]** d

Static Array a[n][m]

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

m \* e

<span id="page-32-0"></span>**4.1.4.6 Dynamic Length Arrays**

e

**…**

Element\_2 Element\_3 Element\_n

Element\_a[2][j…k\_2]

32 Bit

E1,1 E1,2 E **…** 1,k\_2 L\_2

L\_2 [Bytes]

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

**…**

**[PRS\_SOMEIP\_00377]** d The length does not include the size of the length field. c

If the length of the length field is set to 0 Bits, the number of elements in the array has

<span id="page-33-1"></span>**Figure 4.12: One-dimensional array (dynamic length)**

In the one-dimensional array one length field is used, which carries the number of bytes

The number of static length elements can be easily calculated by dividing by the size

In the case of dynamical length elements the number of elements cannot be calculated,

**Figure 4.13: Multidimensional array (dynamic length)**

<span id="page-33-0"></span>**[PRS\_SOMEIP\_00114]** d In multidimensional arrays every sub array of different di-

If static buffer size allocation is required, the data type definition shall define the maxi-

— AUTOSAR CONFIDENTIAL —

Figure [4.13](#page-33-2) shows the structure of a Multidimensional Array of dynamic length.

n [Bytes]

The layout of dynamic arrays is shown in Figure [4.12](#page-33-1) and Figure [4.13.](#page-33-2)

*[\(RS\\_SOMEIP\\_00037\)](#page-11-4)*

to be fixed; thus, being an array with fixed length.

Element\_1

element size e

but the elements must be parsed sequentially.

Element\_a[1][j…k\_1]

L\_1 [Bytes]

mensions shall have its own length field. c*[\(RS\\_SOMEIP\\_00037\)](#page-11-4)*

<span id="page-33-2"></span>n [Bytes]

E1,1 E1,2 E **…** 1,k\_1 L\_1

**Note:**

Length n

32 Bit

used for the array.

of an element.

Length n

32 Bit

34 of 58

32 Bit

mum length of each dimension.

Rationale: When measuring the length in Bytes, complex multi-dimensional arrays can

SOME/IP also supports that different length for columns and different length for rows in the same dimension. See k\_1 and k\_2 in Figure [4.13.](#page-33-2) A length indicator needs to be present in front of every dynamic length array. This applies for both outer and all

<span id="page-34-7"></span>**[PRS\_SOMEIP\_00919]** d If the length of an variable length array is greater than expected (expectation shall be based on the data type definition) only the elements specified in the data type shall be interpreted and the other bytes shall be skipped based

<span id="page-34-4"></span>**[PRS\_SOMEIP\_00705]** d Enumerations are not considered in SOME/IP. Enumerations

<span id="page-34-3"></span>**[PRS\_SOMEIP\_00300]** d Bitfields shall be transported as unsigned datatypes

There are use cases for defining data as unions on the network where the payload can

A union (also called variant) is such a parameter that can contain different types of data. For example, if one defines a union of type uint8 and type uint16, the union shall

Which data type will be transmitted in the payload can only be decided during execution. In this case, however, it is necessary to not only send the data itself but add an information about the applicable data type as a form of "meta-data" to the transmission.

By the means of the attached meta-data the sender can identify the applicable data

**[PRS\_SOMEIP\_00118]** d A union shall be used to transport data with alternative data

<span id="page-34-6"></span>**[PRS\_SOMEIP\_00119]** d A union shall consist of a length field, type selector and the

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-34-5"></span>type of the union and the receiver can accordingly access the data properly.

The data type definition will be able to define the name and values of each bit.

shall be transmitted as unsigned integer datatypes. c*[\(RS\\_SOMEIP\\_00033\)](#page-10-5)*

be skipped over in deserialization.

on the length field. c*[\(RS\\_SOMEIP\\_00037\)](#page-11-4)*

uint8/uint16/uint32. c*[\(RS\\_SOMEIP\\_00033\)](#page-10-5)*

carry data which are a uint8 or a uint16.

types over the network. c*[\(RS\\_SOMEIP\\_00034\)](#page-11-5)*

payload as shown in Table [4.9:](#page-35-10) c*[\(RS\\_SOMEIP\\_00034\)](#page-11-5)*

inner/nested arrays.

<span id="page-34-0"></span>**4.1.4.7 Enumeration**

<span id="page-34-1"></span>**4.1.4.8 Bitfield**

<span id="page-34-2"></span>**4.1.4.9 Union / Variant**

be of different data types.

<span id="page-35-10"></span>Length field [32 bit] Type field [32 bit]

*[\(RS\\_SOMEIP\\_00034\)](#page-11-5)*

*[\(RS\\_SOMEIP\\_00034\)](#page-11-5)*

type. c*[\(RS\\_SOMEIP\\_00034\)](#page-11-5)*

<span id="page-35-9"></span>This denotes an empty union.

field. c*[\(RS\\_SOMEIP\\_00034\)](#page-11-5)*

(length=4 Bytes).

Type = 1

36 of 58

Length = 4 Bytes

<span id="page-35-6"></span>by configuration. c*[\(RS\\_SOMEIP\\_00034\)](#page-11-5)*

<span id="page-35-11"></span>A uint8 will be serialized like shown in Table [4.10.](#page-35-11)

<span id="page-35-0"></span>ured accordingly.

**Note:**

**Note:**

Data including padding [sizeof(padding) = length - sizeof(data)]

<span id="page-35-1"></span>and shall be 32, 16, 8, or 0 bits c*[\(RS\\_SOMEIP\\_00034\)](#page-11-5)*

<span id="page-35-2"></span>will be written to the PDU. c*[\(RS\\_SOMEIP\\_00034\)](#page-11-5)*

shall be of the same length. c*[\(RS\\_SOMEIP\\_00034\)](#page-11-5)*

and shall be 32, 16, or 8 bits. c*[\(RS\\_SOMEIP\\_00034\)](#page-11-5)*

figuration for each union separately. c*[\(RS\\_SOMEIP\\_00034\)](#page-11-5)*

**Table 4.9: Default Serialization of Unions**

<span id="page-35-3"></span>**[PRS\_SOMEIP\_00126]** d The length field shall define the size of the data and padding in bytes and does not include the size of the length field and type field. c

The padding can be used to align following data in the serialized data stream if config-

**[PRS\_SOMEIP\_00121]** d The length of the length field shall be defined by configuration

**[PRS\_SOMEIP\_00122]** d A length of the length field of 0 Bit means that no length field

**[PRS\_SOMEIP\_00123]** d If the length of the length field is 0 Bit, all types in the union

<span id="page-35-5"></span>**[PRS\_SOMEIP\_00129]** d The type field shall specify the data type of the data. c

<span id="page-35-4"></span>**[PRS\_SOMEIP\_00127]** d The length of the type field shall be defined by configuration

<span id="page-35-7"></span>**[PRS\_SOMEIP\_00906]** d Possible values of the type field shall be defined by the con-

<span id="page-35-8"></span>**[PRS\_SOMEIP\_00907]** d The value 0 of the type field shall be reserved for the NULL

**[PRS\_SOMEIP\_00908]** d Whether NULL is allowed for a union or not shall be defined

**[PRS\_SOMEIP\_00130]** d The payload is serialized depending on the type in the type

In the following example a length of the length field is specified as 32 Bits. The union shall support a uint8 and a uint16 as data. Both are padded to the 32 bit boundary

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

uint8 Padding 0x00 Padding 0x00 Padding 0x00

uint16 Padding 0x00 Padding 0x00

message shall be treated as malformed. c*[\(RS\\_SOMEIP\\_00034\)](#page-11-5)*

<span id="page-36-0"></span>**4.2 Specification of SOME/IP Protocol**

<span id="page-36-1"></span>**4.2.1 Transport Protocol Bindings**

<span id="page-36-7"></span>A uint16 will be serialized like shown in Table [4.11.](#page-36-7)

Length = 4 Bytes

Type = 2

<span id="page-36-6"></span>*[\(RS\\_SOMEIP\\_00034\)](#page-11-5)*

Handling of SOME/IP.

<span id="page-36-4"></span>*[\(RS\\_SOMEIP\\_00010\)](#page-8-0)*

*[\(RS\\_SOMEIP\\_00010\)](#page-8-0)*

37 of 58

segment). c*[\(RS\\_SOMEIP\\_00010\)](#page-8-0)*

**Table 4.10: Example: uint8**

**Table 4.11: Example: uint16**

<span id="page-36-5"></span>**[PRS\_SOMEIP\_00915]** d If the length of a union is greater than expected (expectation shall be based on the data type definition) only the bytes specified in the data type shall be interpreted and the other bytes shall be skipped based on the length field. c

**[PRS\_SOMEIP\_00916]** d If the length of a union is less than expected (expectation shall be based on the data type definition) it shall depend on the inner data type whether valid data can be deserialized or the deserialization shall be aborted and the

This chapter describes the Remote Procedure Call(RPC), Event Notifications and Error

In order to transport SOME/IP messages different transport protocols may be used. SOME/IP currently supports UDP and TCP. Their bindings are explained in the follow-

<span id="page-36-2"></span>**[PRS\_SOMEIP\_00138]** d If a server runs different instances of the same service, messages belonging to different service instances shall be mapped to the service instance by the transport protocol port on the server side. For details see Chapter [4.2.1.3](#page-39-0) c

**[PRS\_SOMEIP\_00535]** d All Transport Protocol Bindings shall support transporting more than one SOME/IP message in a Transport Layer PDU (i.e. UDP packet or TCP

<span id="page-36-3"></span>**[PRS\_SOMEIP\_00142]** d The receiving SOME/IP implementation shall be capable of receiving unaligned SOME/IP messages transported by UDP or TCP. c

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

ing sections, while Chapter [6](#page-55-0) discusses which transport protocol to choose.

When transporting multiple SOME/IP payloads in UDP or TCP the alignment of the payloads can be only guaranteed, if the length of every payloads is a multiple of the

<span id="page-37-3"></span>**[PRS\_SOMEIP\_00139]** d The UDP binding of SOME/IP shall be achieved by trans-

**[PRS\_SOMEIP\_00137]** d SOMEIP protocol shall not restrict the usage of UPD frag-

<span id="page-37-4"></span>**[PRS\_SOMEIP\_00140]** d The header format allows transporting more than one SOME/IP message in a single UDP packet. The SOME/IP implementation shall identify the end of a SOME/IP message by means of the SOME/IP length field. Based on the UDP length field, SOME/IP shall determine if there are additional SOME/IP messages

**[PRS\_SOMEIP\_00141]** d Each SOME/IP payload shall have its own SOME/IP header.

The TCP binding of SOME/IP is heavily based on the UDP binding. In contrast to the UDP binding, the TCP binding allows much bigger SOME/IP messages and uses the

In order to lower latency and reaction time, Nagle's algorithm should be turned off

**[PRS\_SOMEIP\_00706]** d When the TCP connection is lost, outstanding requests shall be handled as timeouts. c*[\(RS\\_SOMEIP\\_00010\)](#page-8-0)* Since TCP handles reliability, addi-

<span id="page-37-7"></span>**[PRS\_SOMEIP\_00707]** d The client and server shall use a single TCP connection for all methods, events, and notifications of a service instance. When having more than one instance of a service a TCP connection per services instance is needed. c

**[PRS\_SOMEIP\_00708]** d The TCP connection shall be opened by the client, when the first method call shall be transported or the client tries to receive the first notifications.

**[PRS\_SOMEIP\_00709]** d The TCP connection shall be closed by the client, when the

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-37-9"></span>The client is responsible for reestablishing the TCP connection whenever it fails.

<span id="page-37-10"></span>TCP connection is not required anymore. c*[\(RS\\_SOMEIP\\_00010\)](#page-8-0)*

robustness features of TCP (coping with loss, reorder, duplication, etc.).

<span id="page-37-2"></span>porting SOME/IP messages in UDP packets. c*[\(RS\\_SOMEIP\\_00010\)](#page-8-0)*

Rationale:

alignment size (e.g. 32 bits).

mentation. c*[\(RS\\_SOMEIP\\_00010\)](#page-8-0)*

<span id="page-37-5"></span>in the UDP packet. c*[\(RS\\_SOMEIP\\_00010\)](#page-8-0)*

tional means of reliability are not needed.

<span id="page-37-0"></span>**4.2.1.1 UDP Binding**

c*[\(RS\\_SOMEIP\\_00010\)](#page-8-0)*

<span id="page-37-1"></span>**4.2.1.2 TCP Binding**

<span id="page-37-6"></span>(TCP\_NODELAY).

<span id="page-37-8"></span>*[\(RS\\_SOMEIP\\_00010\)](#page-8-0)*

c*[\(RS\\_SOMEIP\\_00010\)](#page-8-0)*

**[PRS\_SOMEIP\_00710]** d The TCP connection shall be closed by the client, when all Services using the TCP connections are not available anymore (stopped or timed out).

<span id="page-38-2"></span>**[PRS\_SOMEIP\_00711]** d The server shall not stop the TCP connection when stopping all services. Give the client enough time to process the control data to shutdown the

When the server closes the TCP connection before the client recognized that the TCP

<span id="page-38-0"></span>**[PRS\_SOMEIP\_00154]** d In order to allow testing tools to identify the boundaries of SOME/IP Message transported via TCP, the SOME/IP Magic Cookie Message (Figure [4.14\)](#page-38-3) may be inserted into the SOME/IP messages over TCP message stream

The layout of the Magic Cookie Messages is shown in Figure [4.14.](#page-38-3) c

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

Request ID (Client ID / Session ID) [32 bit] = 0xDEAD BEEF

Request ID (Client ID / Session ID) [32 bit] = 0xDEAD BEEF

Length [32 bit] = 0x0000 0008

Message ID (Service ID / Method ID) [32 bit] (= 0xFFFF 8000 )

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

**Figure 4.14: SOME/IP Magic Cookie Message for SOME/IP**

— AUTOSAR CONFIDENTIAL —

Length [32 bit] = 0x0000 0008

Message ID (Service ID / Method ID) [32 bit] (= 0xFFFF 0000 )

> Message Type [8 bit] =**0x01**

> Message Type [8 bit] =**0x02**

Return Code [8 bit] =0x00

Return Code [8 bit] =0x00

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

Covered by Length

Covered by Length

is not needed anymore, the client will try to reestablish the TCP connection.

**4.2.1.2.1 Allowing resync to TCP stream using Magic Cookies**

Interface Version [8 bit] =0x01

<span id="page-38-3"></span>Interface Version [8 bit] =0x01

c*[\(RS\\_SOMEIP\\_00010\)](#page-8-0)*

**[PRS\_SOMEIP\_00160]** d

*[\(RS\\_SOMEIP\\_00010\)](#page-8-0)*

Client Server:

Protocol Version [8 bit] =0x01

Server Client:

Protocol Version [8 bit] =0x01

39 of 58

Rational:

TCP connection itself. c*[\(RS\\_SOMEIP\\_00010\)](#page-8-0)*

<span id="page-38-1"></span>at regular distances. c*[\(RS\\_SOMEIP\\_00010\)](#page-8-0)*

<span id="page-39-0"></span>**4.2.1.3 Multiple Service-Instances**

on one single ECU. c*[\(RS\\_SOMEIP\\_00011\)](#page-9-1)*

they are not contained in the SOME/IP header.

<span id="page-39-6"></span>**[PRS\_SOMEIP\_00162]** d Service-Instances of the same Service are identified through different Instance IDs. It shall be supported that multiple Service-Instances reside on different ECUs as well as multiple Service-Instances of one or more Services reside

<span id="page-39-7"></span>**[PRS\_SOMEIP\_00163]** d While different Services shall be able to share the same port number of the transport layer protocol used, multiple Service-Instances of the same service on one single ECU shall listen on different ports per Service-Instance. c *[\(RS\\_SOMEIP\\_00011\)](#page-9-1)* Rationale: While Instance IDs are used for Service Discovery,

A Service Instance can be identified through the combination of the Service ID combined with the socket (i.e. IP-address, transport protocol (UDP/TCP), and port number). It is recommended that instances use the same port number for UDP and TCP. If a service instance uses UDP port x, only this instance of the service and not another

The UDP binding of SOME/IP can only transport SOME/IP messages that fit directly into an IP packet. If larger SOME/IP messages need to be transported over UDP (e.g. of 32 KB) the SOME/IP Transport Protocol (SOME/IP-TP) shall be used. The SOME/IP message too big to be transported directly with the UDP binding shall be called "original" SOME/IP message. The "pieces" of the original SOME/IP message

Use TCP only if very large chunks of data need to be transported (> 1400 Bytes) and

**[PRS\_SOMEIP\_00720]** d SOME/IP messages using SOME/IP-TP shall activate Session Handling (Session ID must be unique for the original message). c

<span id="page-39-3"></span>**[PRS\_SOMEIP\_00721]** d All SOME/IP-TP segments shall carry the Session ID of the original message; thus, they have all the same Session-ID. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0)*

**[PRS\_SOMEIP\_00722]** d SOME/IP-TP segments shall have the TP-Flag of the Mes-

SOME-IP-TP-Header is as shown in Figure [4.15.](#page-40-6) SOME/IP-TP segments shall have a TP header right after the SOME/IP header (i.e. before the SOME/IP payload) with the

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

instance of the same service should use exactly TCP port x for its services.

<span id="page-39-1"></span>**4.2.1.4 Transporting large SOME/IP messages of UDP (SOME/IP-TP)**

payload transported in SOME/IP-TP messages shall be called "segments".

<span id="page-39-2"></span>no hard latency requirements in the case of errors exists

sage Type set to 1. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

following structure (bits from highest to lowest):

<span id="page-39-4"></span>*[RS\\_SOMEIP\\_00011\)](#page-9-1)*

<span id="page-39-5"></span>**[PRS\_SOMEIP\_00723]** d

• Offset [28 bits]

• Reserved Flag [1 bit]

• Reserved Flag [1 bit]

• Reserved Flag [1 bit]

*[RS\\_SOMEIP\\_00011\)](#page-9-1)* **Note:**

<span id="page-40-2"></span>*[RS\\_SOMEIP\\_00011\)](#page-9-1)*

<span id="page-40-3"></span>*[RS\\_SOMEIP\\_00011\)](#page-9-1)*

<span id="page-40-4"></span>*[RS\\_SOMEIP\\_00011\)](#page-9-1)*

<span id="page-40-5"></span>segment itself.

41 of 58

*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)* **Note:**

<span id="page-40-1"></span>bytes.

• More Segments Flag [1 bit]

c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

<span id="page-40-6"></span>**Figure 4.15: SOME/IP TP header**

<span id="page-40-0"></span>**[PRS\_SOMEIP\_00724]** d The Offset field shall transport the upper 28 bits of a uint32. The lower 4 bits shall be always be interpreted as 0. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0)*

This means that the offset field can only transport offset values that are multiples of 16

**[PRS\_SOMEIP\_00725]** d The Offset field of the TP header shall be set to the offset in bytes of the transported segment in the original message. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0)*

**[PRS\_SOMEIP\_00726]** d The Reserved Flags shall be set to 0 by the sender and shall be ignored (and not checked) by the receiver. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0)*

**[PRS\_SOMEIP\_00727]** d The More Segments Flag shall be set to 1 for all segments but the last segment. For the last segment it shall be set to 0. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0)*

**[PRS\_SOMEIP\_00728]** d The SOME/IP length field shall be used as specified before. This means it covers the first 8 bytes of the SOME/IP header and all bytes after that. c

This means that for a SOME/IP-TP message transporting a segment, the SOME/IP length covers 8 bytes of the SOME/IP header, the 4 bytes of the TP header, and the

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

**[PRS\_SOMEIP\_00729]** d The length of a segment must reflect the alignment of the next segment based on the offset field. Therefore, all but the last segment shall have a length that is a multiple of 16 bytes. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

<span id="page-41-0"></span>**[PRS\_SOMEIP\_00730]** d Since UDP-based SOME/IP messages are limited to 1400 bytes payload, the maximum length of a segment that is correctly aligned is 1392 bytes.

<span id="page-41-1"></span>**[PRS\_SOMEIP\_00731]** d SOME/IP-TP messages shall use the same Message ID (i.e. Service ID and Method ID), Request ID (i.e. Client ID and Session ID), Protocol Version, Interface Version, and Return Code as the original message. c

As described above the Length, Message Type, and Payload are adapted by SOME/IP-

This example describes how an original SOME/IP message of 5880 bytes payload has to be transmitted. The Length field of this original SOME/IP message is set to 8 + 5880

**Figure 4.16: Example: Header of Original SOME/IP message**

This original SOME/IP message will now be segmented into 5 consecutive SOME/IP segments. Every payload of these segments carries at most 1392 bytes in this exam-

For these segments, the SOME/IP TP module adds additional TP fields (marked red). The Length field of the SOME/IP carries the overall length of the SOME/IP segment including 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code. Because of the added TP fields (4 bytes), this Length information is

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

extended by 4 additional SOME/IP TP bytes.

TP.

bytes.

ple.

42 of 58

**4.2.1.4.1 Example**

*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)* **Note:**

The following figure provides an overview of the relevant SOME/IP header settings for

**Figure 4.17: Example: Overview of relevant SOME/IP TP headers**

Please be aware that the value provided within the Offset Field is given in units of 16

The complete SOME/IP headers of the SOME/IP segments message will look like this

• The first 4 segments contain 1392 Payload bytes each with "More Segments

**Figure 4.18: Example: Header of the SOME/IP segments**

• The last segment (i.e. #5) contains the remaining 312 Payload bytes of the original 5880 bytes payload. This last segment is marked with "More Segments flag"

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

bytes, i.e.: The Offset Value of 87 correspond to 1392 bytes Payload.

every SOME/IP segment:

Flag" set to '1':

set to '0'.

43 of 58

**Note:**

in detail:

**Figure 4.19: Example: Header of the last SOME/IP segment**

<span id="page-43-0"></span>**[PRS\_SOMEIP\_00732]** d The sender shall segment only messages that were config-

<span id="page-43-1"></span>**[PRS\_SOMEIP\_00733]** d The sender shall send segments in ascending order. c

**[PRS\_SOMEIP\_00734]** d The sender shall segment in a way that all segments with the More Segment Flag set to 1 are of the same size. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0)*

**[PRS\_SOMEIP\_00735]** d The sender shall try to maximize the size of segments within limitations imposed by this specification. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

<span id="page-43-4"></span>**[PRS\_SOMEIP\_00736]** d The sender shall not send overlapping or duplicated seg-

<span id="page-43-5"></span>**[PRS\_SOMEIP\_00738]** d The receiver shall match segments for reassembly based on the configured values of Message-ID, Protocol-Version, Interface-Version and

<span id="page-43-6"></span>**[PRS\_SOMEIP\_00740]** d It shall be supported to reassemble multiple messages with the same Message ID but sent from different clients (difference in Sender IP, Sender

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

Message-Type (w/o TP Flag). c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

ured to be segmented. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

**4.2.1.4.2 Sender specific behavior**

<span id="page-43-3"></span>*[RS\\_SOMEIP\\_00011\)](#page-9-1)*

44 of 58

<span id="page-43-2"></span>*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

ments. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

**4.2.1.4.3 Receiver specific behavior**

Port, or Client ID) in parallel. This should be controlled by configuration and determines the amount of "reassembly buffers". c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

<span id="page-44-0"></span>**[PRS\_SOMEIP\_00741]** d The Session ID shall be used to detect the next original

<span id="page-44-1"></span>**[PRS\_SOMEIP\_00742]** d The receiver shall start a new reassembly (and may be throw away old segments that were not successfully reassembled), if a new segment with a

**[PRS\_SOMEIP\_00743]** d The receiver should only reassemble up to its configured buffer size and skip the rest of the message. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0)*

**[PRS\_SOMEIP\_00744]** d Only correctly reassembled message of up to the configured size shall be passed to an application. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

This means that the implementation must make sure that all bytes of the message must be bytes that were received and reassembled correctly. Counting non-overlapping,

**[PRS\_SOMEIP\_00745]** d The Return Code of the last segment used for reassembly shall be used for the reassembled message. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0)*

**[PRS\_SOMEIP\_00746]** d During reassembling the SOME/IP TP segments into a large unsegmented message, the Message Type shall be adapted, the TP Flag shall be reset

<span id="page-44-6"></span>**[PRS\_SOMEIP\_00747]** d The receiver shall support reassembly of segments that are received in ascending and descending order. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0)*

**[PRS\_SOMEIP\_00748]** d The receiver should use limited resources to support reassembly of reordered segments of a single original message. At least a reorder distance of 3 shall be supported (i.e. segments are allowed up to 3 positions away from their correct place in sequence). c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

This could mean for example that the receiver can only desegment if segments are in order but it stores the last 4 segments and sorts them before trying to deserialize. Or it could mean that all segments are written into a buffer and 4 meta-data structures (e.g.

**[PRS\_SOMEIP\_00749]** d The receiver shall cancel desegmentation for a single original message, if missing segments of this original message are detected and resources do not permit to further wait on the segment (e.g. because the next message already starts or reorder distance is higher than expected). c*[\(RS\\_SOMEIP\\_00010,](#page-8-0)*

This means that reordering inside a single original message is allowed, if ressources

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-44-8"></span>start and length) to store which data of the buffer is valid are present.

<span id="page-44-4"></span>non-duplicated bytes and comparing this to the length could be a valid check.

message to be reassembled. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

<span id="page-44-2"></span>different Session-ID is received. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

<span id="page-44-3"></span>*[RS\\_SOMEIP\\_00011\)](#page-9-1)*

<span id="page-44-5"></span>*[RS\\_SOMEIP\\_00011\)](#page-9-1)*

<span id="page-44-7"></span>*[RS\\_SOMEIP\\_00011\)](#page-9-1)*

*[RS\\_SOMEIP\\_00011\)](#page-9-1)* **Note:**

to 0. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

**Note:**

**Note:**

<span id="page-44-9"></span>permit this.

**[PRS\_SOMEIP\_00750]** d Interleaving of different segmented messages using the same buffer (e.g. only the Session-ID and payload are different) is not supported.

This prohibits that equal events (same Message-ID, IP-Addresses, ports numbers, and transport protocol) arrive in the wrong order, when some of their segments get re-

**[PRS\_SOMEIP\_00751]** d Reordering of segments of completely different original messages (e.g. Message ID is different) is not of concern since those segments go to

<span id="page-45-3"></span>**[PRS\_SOMEIP\_00752]** d The receiver shall correctly reassemble overlapping and duplicated segments by overwriting based on the last received segment. c

<span id="page-45-4"></span>**[PRS\_SOMEIP\_00753]** d The receiver may cancel reassembly, if overlapping or duplicated segments change already written bytes in the buffer, if this feature can be turned

**[PRS\_SOMEIP\_00754]** d The receiver shall be able to detect and handle obvious errors gracefully. E.g. cancel reassembly if segment length of a segment with MS=1 is

This means that buffer overflows or other malfunction shall must be prevented by the

One of the most common communication patterns is the request/response pattern. One communication partner (Client) sends a request message, which is answered by

**[PRS\_SOMEIP\_00920]** d For the SOME/IP request message the client has to do the

• Set the Length field to 8 bytes (for the part of the SOME/IP header after the length

• Optionally set the Request ID to a unique number (shall be unique for client only)

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

• Set the Message ID based on the method the client wants to call

• Set the Protocol Version according [\[PRS\\_SOMEIP\\_00052\]](#page-17-5)

• Set the Interface Version according to the interface definition

different buffers. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

<span id="page-45-5"></span>off by configuration. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

not a multiple of 16. c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)* **Note:**

c*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

*[\(RS\\_SOMEIP\\_00010,](#page-8-0) [RS\\_SOMEIP\\_00011\)](#page-9-1)*

<span id="page-45-0"></span>**4.2.2 Request/Response Communication**

field) + length of the serialized payload

• Set the Message Type to REQUEST (i.e. 0x00)

<span id="page-45-1"></span>another communication partner (Server).

following for payload and header:

• Construct the payload

**Note:**

<span id="page-45-2"></span>ordered.

receiving code.

• Set the Return Code to 0x00

header of the client's request and does in addition:

<span id="page-46-2"></span>**[PRS\_SOMEIP\_00921]** d To construct the payload of a request message, all input or inout arguments of the method shall be serialized according to the order of the

<span id="page-46-3"></span>**[PRS\_SOMEIP\_00922]** d The server builds the header of the response based on the

arguments within the signature of the method. c*[\(RS\\_SOMEIP\\_00007\)](#page-7-2)*

• take over the Message ID from the corresponding request

• take over the Request ID from the corresponding request

arguments within the signature of the method. c*[\(RS\\_SOMEIP\\_00007\)](#page-7-2)*

• Set the Message Type to RESPONSE (i.e. 0x80) or ERROR (i.e. 0x81)

• set Return Code to the return code of called method or in case of an Error mes-

<span id="page-46-4"></span>**[PRS\_SOMEIP\_00923]** d To construct the payload of a response message, all output or inout arguments of the method shall be serialized according to the order of the

<span id="page-46-5"></span>**[PRS\_SOMEIP\_00927]** d A server shall not sent a response message for a request with a specific Request ID until the corresponding request message has been received.

**[PRS\_SOMEIP\_00928]** d A client shall ignore the reception of a response message with a specific Request ID, when the corresponding request message has not yet been

**[PRS\_SOMEIP\_00924]** d For the SOME/IP request-no-return message the client has

• Set the Length field to 8 bytes (for the part of the SOME/IP header after the length

• Optionally set the Request ID to a unique number (shall be unique for client only)

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

— AUTOSAR CONFIDENTIAL —

• Set the Message ID based on the method the client wants to call

• Set the length to the 8 Bytes + new payload size

sage to a valid error code (see Table [4.12\)](#page-50-3)

c*[\(RS\\_SOMEIP\\_00007\)](#page-7-2)*

• Construct the payload

c*[\(RS\\_SOMEIP\\_00007\)](#page-7-2)*

<span id="page-46-6"></span>c*[\(RS\\_SOMEIP\\_00007\)](#page-7-2)*

sent completely. c*[\(RS\\_SOMEIP\\_00007\)](#page-7-2)*

<span id="page-46-0"></span>**4.2.3 Fire&Forget Communication**

• Construct the payload

47 of 58

to do the following for payload and header:

field) + length of the serialized payload

<span id="page-46-1"></span>Requests without response message are called fire&forget.

• Set the Protocol Version according [\[PRS\\_SOMEIP\\_00052\]](#page-17-5)

• Set the Interface Version according to the interface definition

• Set the Message Type to REQUEST\_NO\_RETURN (i.e. 0x01)

**[PRS\_SOMEIP\_00171]** d Fire & Forget messages shall not return an error. Error handling and return codes shall be implemented by the application when needed. c

Notifications describe a general Publish/Subscribe-Concept. Usually the server publishes a service to which a client subscribes. On certain cases the server will send the client an event, which could be for example an updated value or an event that occurred.

SOME/IP is used only for transporting the updated value and not for the publishing and subscription mechanisms. These mechanisms are implemented by SOME/IP-SD.

<span id="page-47-1"></span>**[PRS\_SOMEIP\_00925]** d For the SOME/IP notification message the client has to do

• Set the Length field to 8 bytes (for the part of the SOME/IP header after the length

**[PRS\_SOMEIP\_00926]** d The payload of the notification message shall consist of the

When more than one subscribed client on the same ECU exists, the system shall handle the replication of notifications in order to save transmissions on the communication medium. This is especially important, when notifications are transported using multi-

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

• Set the Message ID based on the event the server wants to send

• Set the Protocol Version according [\[PRS\\_SOMEIP\\_00052\]](#page-17-5)

• Set the Interface Version according to the interface definition

• Set the Message Type to NOTIFICATION (i.e. 0x02)

• Set the Return Code to 0x00

<span id="page-47-3"></span>c*[\(RS\\_SOMEIP\\_00006\)](#page-7-3)*

*[\(RS\\_SOMEIP\\_00006\)](#page-7-3)*

<span id="page-47-0"></span>**4.2.4 Notification Events**

the following for payload and header:

field) + length of the serialized payload

serialized data of the event. c*[\(RS\\_SOMEIP\\_00004\)](#page-7-4)*

• Construct the payload

• Set the Request ID to 0x0

• Set the Return Code to 0x00

<span id="page-47-2"></span>c*[\(RS\\_SOMEIP\\_00004\)](#page-7-4)*

cast messages.

<span id="page-48-0"></span>**4.2.4.1 Strategy for sending notifications**

safety relevant messages with Alive)

the response message. c*[\(RS\\_SOMEIP\\_00009\)](#page-7-5)*

<span id="page-48-7"></span>adapted value will be transported in the response payload.

value is greater than epsilon an update is transmitted.

<span id="page-48-2"></span>field instantly after subscription get the field value as an initial event.

following examples are common:

open)

<span id="page-48-1"></span>**4.2.5 Fields**

event. c*[\(RS\\_SOMEIP\\_00009\)](#page-7-5)*

<span id="page-48-4"></span>*[\(RS\\_SOMEIP\\_00009\)](#page-7-5)*

<span id="page-48-6"></span>*[\(RS\\_SOMEIP\\_00009\)](#page-7-5)*

**Note:**

49 of 58

For different use cases different strategies for sending notifications are possible. The

• Cyclic update — send an updated value in a fixed interval (e.g. every 100 ms for

• Update on change — send an update as soon as a "value" changes (e.g. door

• Epsilon change — only send an update when the difference to the last value is greater than a certain epsilon. This concept may be adaptive, i.e. the prediction is based on a history; thus, only when the difference between prediction and current

A field represents a status and has a valid value. The consumers subscribing for the

**[PRS\_SOMEIP\_00179]** d A field shall be a combination of getter, setter and notification

<span id="page-48-3"></span>**[PRS\_SOMEIP\_00180]** d A field without a setter and without a getter and without a notifier shall not exist. The field shall contain at least a getter, a setter, or a notifier. c

**[PRS\_SOMEIP\_00181]** d The getter of a field shall be a request/response call that has an empty payload in the request message and the value of the field in the payload of

<span id="page-48-5"></span>**[PRS\_SOMEIP\_00182]** d The setter of a field shall be a request/response call that has the desired value of the field in the payload of the request message and the value that was set to the field in the payload of the response message. c*[\(RS\\_SOMEIP\\_00009\)](#page-7-5)*

If the value of the request payload was adapted (e.g. because it was out of limits) the

**[PRS\_SOMEIP\_00909]** d The notifier shall send an event message that transports the value of the field to the client when the client subscribes to the field. c

**[PRS\_SOMEIP\_00183]** d The notifier shall send an event message that transports the value of a field on change and follows the rules for events. c*[\(RS\\_SOMEIP\\_00009\)](#page-7-5)*

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

Error handling can be done in the application or the communication layer below. There-

<span id="page-49-4"></span>**[PRS\_SOMEIP\_00901]** d Return Codes in the Response Messages of methods shall be used to transport application errors and the response data of a method from the

Please be aware that return codes of the Request and Response methods are not treated as errors from the point of view of SOME/IP. This means that the message type is still 0x80 if a request/response method exits with a return code not equal to 0x00 (message type is still 0x80 if ApplicationError of AUTOSAR ClientServerOperation is

**[PRS\_SOMEIP\_00902]** d Explicit Error Messages shall be used to transport application errors and the response data or generic SOME/IP errors from the provider to the

<span id="page-49-6"></span>**[PRS\_SOMEIP\_00903]** d If more detailed error infromation need to be transmitted, the payload of the Error Message (Message Type 0x81) shall be filled with error specific data, e.g. an exception string. Error Messages shall be sent instead of Response

This can be used to handle all different application errors that might occur in the server. In addition, problems with the communication medium or intermediate components (e.g. switches) may occur, which have to be handled e.g. by means of reliable trans-

<span id="page-49-7"></span>**[PRS\_SOMEIP\_00904]** d Only responses (Response Messages (message type 0x80) and Error Messages (message type 0x81) shall use the return code field to carry a return code to the request (Message Type 0x00) they answer. c*[\(RS\\_SOMEIP\\_00008\)](#page-7-6)*

<span id="page-49-8"></span>**[PRS\_SOMEIP\_00905]** d All other messages than 0x80 and 0x81 (see Chap-

<span id="page-49-2"></span>**[PRS\_SOMEIP\_00187]** d The return code shall be UINT8. c*[\(RS\\_SOMEIP\\_00008\)](#page-7-6)*

<span id="page-49-3"></span>**[PRS\_SOMEIP\_00191]** d Currently defined Return Codes are shown in Table [4.12](#page-50-3)

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

All messages have a return code field in their header. (See chapter [4.1.1\)](#page-14-2)

ter [4.1.1.6\)](#page-17-2) shall set this field to 0x00. c*[\(RS\\_SOMEIP\\_00008\)](#page-7-6)*

<span id="page-49-0"></span>**4.2.6 Error Handling**

**Note:**

port.

50 of 58

<span id="page-49-5"></span>different from E\_OK).

<span id="page-49-1"></span>**4.2.6.1 Return Code**

caller of a method. c*[\(RS\\_SOMEIP\\_00008\)](#page-7-6)*

Messages. c*[\(RS\\_SOMEIP\\_00008\)](#page-7-6)*

• Explicit Error Messages

fore SOME/IP supports two different mechanisms:

• Return Codes in the Response Messages of methods

Which one of both is used, depends on the configuration.

provider to the caller of a method. c*[\(RS\\_SOMEIP\\_00008\)](#page-7-6)*

c*[\(RS\\_SOMEIP\\_00008\)](#page-7-6)*

0x07 E\_WRONG\_PROTOCOL\_ VERSION

0x08 E\_WRONG\_INTERFACE\_ VERSION

0x0b - 0x1f

0x20 - 0x5E

<span id="page-50-0"></span>**4.2.6.2 Error Message**

<span id="page-50-1"></span>ease testing and debugging.

exist.

51 of 58

<span id="page-50-3"></span>**ID Name Description** 0x00 E\_OK No error occurred

0x01 E\_NOT\_OK An unspecified error occurred

0x02 E\_UNKNOWN\_SERVICE The requested Service ID is unknown.

0x03 E\_UNKNOWN\_METHOD The requested Method ID is unknown. Service ID is

0x04 E\_NOT\_READY Service ID and Method ID are known. Application

0x05 E\_NOT\_REACHABLE System running the service is not reachable (inter-

0x09 E\_MALFORMED\_MESSAGE Deserialization error, so that payload cannot be de-

0x0a E\_WRONG\_MESSAGE\_TYPE An unexpected message type was received (e.g.

**Table 4.12: Return Codes**

<span id="page-50-2"></span>**[PRS\_SOMEIP\_00539]** d A SOME/IP error message (i.e. return code 0x01 - 0x1f)

For more flexible error handling, SOME/IP allows a different message layout specific for Error Messages instead of using the message layout of Response Messages.

• Union of specific exceptions. At least a generic exception without fields needs to

Rationale: The union gives the flexibility to add new exceptions in the future in a typesafe manner. The string is used to transport human readable exception descriptions to

— AUTOSAR CONFIDENTIAL —

Generation and handling of return codes shall be configurable.

shall not be answered with an error message. c*[\(RS\\_SOMEIP\\_00008\)](#page-7-6)*

The recommended layout for the exception message is the following:

• Dynamic Length String for exception description.

serialized.

REQUEST.)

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

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

**[PRS\_SOMEIP\_00188]** d The receiver of a SOME/IP message shall not return an error

<span id="page-51-1"></span>**[PRS\_SOMEIP\_00189]** d The receiver of a SOME/IP message shall not return an error

<span id="page-51-4"></span>**[PRS\_SOMEIP\_00537]** d The receiver of a SOME/IP message shall not return an error message for events/notifications and fire&forget methods if the Message Type is set

**[PRS\_SOMEIP\_00190]** d For Request/Response methods the error message shall copy over the fields of the SOME/IP header (i.e. Message ID, Request ID, and Interface Version) but not the payload. In addition Message Type and Return Code have

<span id="page-51-5"></span>**[PRS\_SOMEIP\_00576]** d Error handling shall be based on the message type received (e.g. only methods can be answered with a return code) and shall be checked in a

<span id="page-51-6"></span>**[PRS\_SOMEIP\_00910]** d For SOME/IP messages received over UDP, the following

• The UDP datagram size shall be at least 16 Bytes (minimum size of a SOME/IP

• The value of the length field shall be less than or equal to the remaining bytes in

SOME/IP messages shall be checked based on the error processing as shown in Figure [4.20.](#page-52-1) This does not include the application based error handling but

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

If one check fails, a malformed error shall be issued. c*[\(RS\\_SOMEIP\\_00008\)](#page-7-6)*

message for events/notifications. c*[\(RS\\_SOMEIP\\_00008\)](#page-7-6)*

message for fire&forget methods. c*[\(RS\\_SOMEIP\\_00008\)](#page-7-6)*

<span id="page-51-2"></span>incorrectly to Request or Response. c*[\(RS\\_SOMEIP\\_00008\)](#page-7-6)*

to be set to the appropriate values. c*[\(RS\\_SOMEIP\\_00008\)](#page-7-6)*

defined order of [\[PRS\\_SOMEIP\\_00195\]](#page-51-3). c*[\(RS\\_SOMEIP\\_00008\)](#page-7-6)*

<span id="page-51-0"></span>**4.2.6.3 Error Processing Overview**

the UDP datagram payload

shall be checked:

message)

<span id="page-51-3"></span>**[PRS\_SOMEIP\_00195]** d

just covers the error handling in messaging and RPC. c*[\(RS\\_SOMEIP\\_00008\)](#page-7-6)*

<span id="page-52-1"></span>**Figure 4.20: Message Validation and Error Handling in SOME/IP**

<span id="page-52-0"></span>**[PRS\_SOMEIP\_00614]** d When one of the errors specified in [\[PRS\\_SOMEIP\\_00195\]](#page-51-3) occurs while receiving SOME/IP messages over TCP, the receiver shall check the TCP connection and shall restart the TCP connection if needed. c*[\(RS\\_SOMEIP\\_00008\)](#page-7-6)*

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

Checking the TCP connection might include the following:

• Reestablishing the TCP connection

• Checking whether data is received for e.g. other Eventgroups.

• Sending out a Magic Cookie message and waiting for the TCP ACK.

Rational:

<span id="page-53-0"></span>**4.2.6.4 Communication Errors and Handling of Communication Errors**

• Maybe — the message might reach the communication partner

messages (i.e. request and response or error).

signal E\_TIMEOUT to the client application.

Client

Server

54 of 58

reqReceived

allow for reliable communication.

When considering the transport of RPC messages different reliability semantics exist:

• At least once — the message reaches the communication partner at least once

• Exactly once — the message reaches the communication partner exactly once

When using the above terms, in regard to Request/Response the term applies to both

While different implementations may implement different approaches, SOME/IP currently achieves "maybe" reliability when using the UDP binding and "exactly once" reliability when using the TCP binding. Further error handling is left to the application.

For "maybe" reliability, only a single timeout is needed, when using request/response communication in combination of UDP as transport protocol. Figure [4.21](#page-53-1) shows the state machines for "maybe" reliability. The client's SOME/IP implementation has to wait for the response for a specified timeout. If the timeout occurs SOME/IP shall

<span id="page-53-1"></span>processing

**Figure 4.21: State Machines for Reliability "Maybe"**

For "exactly once" reliability the TCP binding may be used, since TCP was defined to

— AUTOSAR CONFIDENTIAL —

waitingForResponse

/ sendReq rspReceived

rspTimeout

/ sendRsp

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

Error: NoResponse

<span id="page-54-0"></span>**5 Configuration Parameters**

55 of 58

Configuration Parameters are not handled and described in this document.

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-55-0"></span>**6 Protocol usage and guidelines**

SOME/IP supports User Datagram Protocol (UDP) and Transmission Control Protocol (TCP). While UDP is a very lean transport protocol supporting only the most important features (multiplexing and error detecting using a checksum), TCP adds additional features for achieving a reliable communication. TCP not only handles bit errors but

Inside a vehicle many applications requires very short timeout to react quickly. These requirements are better met using UDP because the application itself can handle the unlikely event of errors. For example, in use cases with cyclic data it is often the best approach to just wait for the next data transmission instead of trying to repair the last one. The major disadvantage of UDP is that it does not handle segmentation. Hence,

• Use TCP only if very large chunks of data need to be transported (> 1400 Bytes)

• Use UDP if very hard latency requirements (<100ms) in case of errors is needed

• Use UDP together with SOME/IP-TP if very large chunks of data need to be transported (> 1400 Bytes) and hard latency requirements in the case of errors

• Try using external transport or transfer mechanisms (Network File System, APIX link, 1722, ...) when they are more suited for the use case. In this case SOME/IP can transport a file handle or a comparable identifier. This gives the designer

The transport protocol used is specified by the interface specification on a per-message basis. Methods, Events, and Fields should commonly only use a single transport pro-

SOME/IP should allow to tunnel CAN and FlexRay frames. However, the Message ID space needs to be coordinated between both use cases. The full SOME/IP Header

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

also segmentation, loss, duplication, reordering, and network congestion.

and no hard latency requirements in the case of errors exists

<span id="page-55-1"></span>**6.1 Choosing the transport protocol**

only being able to transport smaller chunks of data.

additional freedom (e.g. in regard to caching).

<span id="page-55-2"></span>**6.2 Transporting CAN and FlexRay Frames**

shall be used for transporting/tunneling CAN/FlexRay.

Guideline:

exists

tocol.

<span id="page-56-0"></span>**6.3 Insert Padding for structs**

57 of 58

implementation shall not automatically add such padding.

If padding is nceessary, the designer of the interface shall Insert reserved/padding elements in the the definition of the data types if needed for alignment, since the SOME/IP

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-57-0"></span>**7 References**

**Bibliography**

AUTOSAR\_TR\_Glossary

<span id="page-57-1"></span>[1] Glossary

58 of 58

— AUTOSAR CONFIDENTIAL —

Document ID 696: AUTOSAR\_PRS\_SOMEIPProtocol