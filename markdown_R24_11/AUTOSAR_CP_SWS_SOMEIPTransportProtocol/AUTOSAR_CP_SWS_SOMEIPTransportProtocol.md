**Document Title** Specification on SOME/IP

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-13 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 809

Transport Protocol

• Several minor bugfixes

• Several minor bugfixes

• Specified behavior of

SOME/IP segments

• Editorial changes

• Editorial changes

E\_NOT\_OK

• Updated Sequence diagrams for Transmission of SOME/IP segments

PduR\_SomeIpTpTransmit in case of

• Updated Sequence for Transmission of

• Optional parameters to define a *BurstSize* to specify the number of segments that shall be transmited in a burst and a *SeparationTime* between

these bursts were added

• Several minor bugfixes

• Several minor bugfixes

• Editorial changes

• Editorial changes

5

1 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

• Changed Document Status from Final to

• Clarification of timeout to monitor

• Editorial changes

• Minor corrections

• Editorial changes

• Editorial changes

• Initial Release

successful reception

published

4

2 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-12-0) 13

[8 API specification](#page-34-0) 35

4 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

[8.1 Imported types](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2 Type definitions](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3 Function definitions](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.1 SomeIpTp\\_GetVersionInfo](#page-35-1) . . . . . . . . . . . . . . . . . . . . 36

[7.1 Overview of the SOME/IP header](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.1 Message Type Field](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.2 Offset Field](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.3 Reserved Field](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.4 More Segments Flag](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.5 Example](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Segmentation of SOME/IP messages \(TX Path\)](#page-16-0) . . . . . . . . . . . . . . 17 [7.2.1 Size of SOME/IP segments](#page-16-1) . . . . . . . . . . . . . . . . . . . . 17 [7.2.2 Header of SOME/IP segments](#page-17-0) . . . . . . . . . . . . . . . . . . 18 [7.2.3 Sending of SOME/IP segments](#page-19-0) . . . . . . . . . . . . . . . . . . 20 [7.2.4 Interruption of the disassembly process](#page-21-0) . . . . . . . . . . . . . 22 [7.3 Assembly of received SOME/IP messages \(RX path\)](#page-23-0) . . . . . . . . . . . 24 [7.3.1 SOME/IP segment received with Offset 0](#page-25-0) . . . . . . . . . . . . 26 [7.3.2 SOME/IP segment received with Offset> 0](#page-27-0) . . . . . . . . . . . 28 [7.3.3 Interruption of the assembly process](#page-28-0) . . . . . . . . . . . . . . . 29 [7.4 Error Classification](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.4.1 Development Errors](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.4.2 Runtime Errors](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.4.3 Production Errors](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.4.4 Extended Production Errors](#page-33-0) . . . . . . . . . . . . . . . . . . . . 34

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 AUTOSAR PDU Router](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2 AUTOSAR Default Error Tracer](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[8.3.2 SomeIpTp\\_Init](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.3.3 SomeIpTp\\_Transmit](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.4 Callback notifications](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.4.1 SomeIpTp\\_TriggerTransmit](#page-38-1) . . . . . . . . . . . . . . . . . . . . 39 [8.4.2 SomeIpTp\\_RxIndication](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . 40 [8.4.3 SomeIpTp\\_TxConfirmation](#page-39-1) . . . . . . . . . . . . . . . . . . . . 40 [8.5 Scheduled functions](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.5.1 SomeIpTp\\_MainFunctionTx](#page-40-1) . . . . . . . . . . . . . . . . . . . . 41 [8.5.2 SomeIpTp\\_MainFunctionRx](#page-41-0) . . . . . . . . . . . . . . . . . . . 42 [8.6 Expected interfaces](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.6.1 Mandatory Interfaces](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . 42 [8.6.2 Optional Interfaces](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.6.3 Configurable interfaces](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . 44

[9 Sequence diagrams](#page-44-0) 45

[10 Configuration specification](#page-46-0) 47

[A Change history of AUTOSAR traceable items](#page-57-0) 58

5 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

[lease R24-11](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [A.1.1 Added Specification Items in R24-11](#page-57-2) . . . . . . . . . . . . . . . 58 [A.1.2 Changed Specification Items in R24-11](#page-57-3) . . . . . . . . . . . . . 58 [A.1.3 Deleted Specification Items in R24-11](#page-57-4) . . . . . . . . . . . . . . 58

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-57-1)

[9.1 Reception](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [9.2 Transmission](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[10.1 How to read this chapter](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.2 Containers and configuration parameters](#page-46-2) . . . . . . . . . . . . . . . . . . 47 [10.2.1 SomeIpTp](#page-46-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.2.2 SomeIpTpGeneral](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.2.3 SomeIpTpChannel](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.2.4 SomeIpTpRxNSdu](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.2.5 SomeIpTpRxNPdu](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [10.2.6 SomeIpTpTxNSdu](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [10.2.7 SomeIpTpTxNPdu](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.3 Published Information](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57

<span id="page-5-0"></span>**1 Introduction and functional overview**

Basic Software module SOME/IP TP.

SOME/IP segments.

This specification specifies the functionality, API and the configuration of the AUTOSAR

The task of the SOME/IP TP module is to segment SOME/IP packets, which do not fit into one single UDP packet. On the reception side, it re-assembles the received

6 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

Abbreviation / Acronym: Description:

The glossary below includes acronyms and abbreviations relevant to the SOME/IP

7 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

Transport Protocol module that are not included in the [\[1,](#page-7-3) AUTOSAR glossary].

SOME/IP Scalable service-Oriented MiddlewarE over IP

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-7-7"></span>[5] Requirements on SOME/IP Protocol

AUTOSAR\_FO\_RS\_SOMEIPProtocol

AUTOSAR\_FO\_PRS\_SOMEIPProtocol

AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-7-6"></span>[4] Layered Software Architecture

<span id="page-7-8"></span>[6] SOME/IP Protocol Specification

<span id="page-7-9"></span>[7] Specification of PDU Router

<span id="page-7-2"></span>**3.2 Related specification**

PDU Router]

<span id="page-7-4"></span>[2] General Specification of Basic Software Modules

<span id="page-7-5"></span>[3] General Requirements on Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

General], which is also valid for SOME/IP Transport Protocol.

quired specification for SOME/IP Transport Protocol.

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-7-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

[\[1,](#page-7-3) AUTOSAR glossary] [\[2,](#page-7-4) SWS BSW General] [\[3,](#page-7-5) SRS General] [\[4,](#page-7-6) EXP Layered Software Architecture] [\[5,](#page-7-7) RS SOME/IP Protocol] [\[6,](#page-7-8) PRS SOME/IP Protocol] [\[7,](#page-7-9) SWS

8 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

<span id="page-7-3"></span>[1] Glossary

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-0"></span>**4 Constraints and assumptions**

cation (PRS\_SOMEIP\_00747 to PRS\_SOMEIP\_00754).

This module is applicable for SOME/IP communication.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

The SOME/IP TP is a simple protocol to segment SOME/IP messages. It does not implement retry mechanism nor does it reordering of received SOME/IP segments.

These limitations are intended to spare runtime and memory resources on receiver side. Nonetheless, this is a deviation from the AUTOSAR SOME/IP Protocol Specifi-

The rational for these limitations is the typical use-case which is "streaming" of large

9 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

<span id="page-8-1"></span>**4.1 Limitations**

SOME/IP messages.

<span id="page-9-0"></span>**5 Dependencies to other modules**

The SOME/IP TP module uses the PduR for both directions, the transmission path,

In order to be able to report development errors, the SOME/IP TP module has to have

10 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

<span id="page-9-1"></span>**5.1 AUTOSAR PDU Router**

<span id="page-9-2"></span>**5.2 AUTOSAR Default Error Tracer**

access to the error hook of the Default Error Tracer.

and the reception path.

[\[SWS\\_SomeIpTp\\_00001\]](#page-16-2) [\[SWS\\_SomeIpTp\\_00002\]](#page-16-3) [\[SWS\\_SomeIpTp\\_00004\]](#page-17-1) [\[SWS\\_SomeIpTp\\_00005\]](#page-17-2) [\[SWS\\_SomeIpTp\\_00006\]](#page-17-3) [\[SWS\\_SomeIpTp\\_00007\]](#page-17-4) [\[SWS\\_SomeIpTp\\_00008\]](#page-18-0) [\[SWS\\_SomeIpTp\\_00010\]](#page-18-1) [\[SWS\\_SomeIpTp\\_00011\]](#page-19-1) [\[SWS\\_SomeIpTp\\_00012\]](#page-19-2) [\[SWS\\_SomeIpTp\\_00013\]](#page-19-3) [\[SWS\\_SomeIpTp\\_00014\]](#page-19-4) [\[SWS\\_SomeIpTp\\_00015\]](#page-19-5) [\[SWS\\_SomeIpTp\\_00016\]](#page-19-6) [\[SWS\\_SomeIpTp\\_00017\]](#page-19-7) [\[SWS\\_SomeIpTp\\_00018\]](#page-20-0) [\[SWS\\_SomeIpTp\\_00019\]](#page-20-1) [\[SWS\\_SomeIpTp\\_00020\]](#page-20-2) [\[SWS\\_SomeIpTp\\_00021\]](#page-21-1) [\[SWS\\_SomeIpTp\\_00022\]](#page-21-2) [\[SWS\\_SomeIpTp\\_00023\]](#page-22-0) [\[SWS\\_SomeIpTp\\_00024\]](#page-22-1) [\[SWS\\_SomeIpTp\\_00025\]](#page-23-1) [\[SWS\\_SomeIpTp\\_00026\]](#page-23-2) [\[SWS\\_SomeIpTp\\_00027\]](#page-24-0) [\[SWS\\_SomeIpTp\\_00028\]](#page-24-1) [\[SWS\\_SomeIpTp\\_00029\]](#page-24-2) [\[SWS\\_SomeIpTp\\_00030\]](#page-25-1) [\[SWS\\_SomeIpTp\\_00031\]](#page-23-3) [\[SWS\\_SomeIpTp\\_00032\]](#page-25-2) [\[SWS\\_SomeIpTp\\_00033\]](#page-25-3) [\[SWS\\_SomeIpTp\\_00034\]](#page-25-4) [\[SWS\\_SomeIpTp\\_00035\]](#page-26-0) [\[SWS\\_SomeIpTp\\_00036\]](#page-26-1) [\[SWS\\_SomeIpTp\\_00037\]](#page-27-1) [\[SWS\\_SomeIpTp\\_00038\]](#page-27-2) [\[SWS\\_SomeIpTp\\_00039\]](#page-27-3) [\[SWS\\_SomeIpTp\\_00040\]](#page-28-1) [\[SWS\\_SomeIpTp\\_00041\]](#page-28-2) [\[SWS\\_SomeIpTp\\_00042\]](#page-28-3) [\[SWS\\_SomeIpTp\\_00045\]](#page-29-0) [\[SWS\\_SomeIpTp\\_00048\]](#page-30-0) [\[SWS\\_SomeIpTp\\_00049\]](#page-31-1) [\[SWS\\_SomeIpTp\\_00050\]](#page-31-2) [\[SWS\\_SomeIpTp\\_00051\]](#page-31-3) [\[SWS\\_SomeIpTp\\_00054\]](#page-28-4) [\[SWS\\_SomeIpTp\\_00062\]](#page-29-1) [\[SWS\\_SomeIpTp\\_00063\]](#page-30-1) [\[SWS\\_SomeIpTp\\_00064\]](#page-30-2) [\[SWS\\_SomeIpTp\\_00071\]](#page-23-4) [\[SWS\\_SomeIpTp\\_00077\]](#page-24-3) [\[SWS\\_SomeIpTp\\_00078\]](#page-20-3) [\[SWS\\_SomeIpTp\\_00079\]](#page-26-2) [\[SWS\\_SomeIpTp\\_00080\]](#page-29-2)

[\[SWS\\_SomeIpTp\\_00082\]](#page-22-2)

[\[SWS\\_SomeIpTp\\_00055\]](#page-38-2)

[\[SWS\\_SomeIpTp\\_00078\]](#page-20-3)

[\[SWS\\_SomeIpTp\\_00043\]](#page-34-3)

[\[SWS\\_SomeIpTp\\_00001\]](#page-16-2) [\[SWS\\_SomeIpTp\\_00002\]](#page-16-3) [\[SWS\\_SomeIpTp\\_00003\]](#page-17-5) [\[SWS\\_SomeIpTp\\_00004\]](#page-17-1) [\[SWS\\_SomeIpTp\\_00005\]](#page-17-2) [\[SWS\\_SomeIpTp\\_00006\]](#page-17-3)

[\[SWS\\_SomeIpTp\\_00006\]](#page-17-3) [\[SWS\\_SomeIpTp\\_00009\]](#page-18-2) [\[SWS\\_SomeIpTp\\_00010\]](#page-18-1) [\[SWS\\_SomeIpTp\\_00011\]](#page-19-1) [\[SWS\\_SomeIpTp\\_00012\]](#page-19-2) [\[SWS\\_SomeIpTp\\_00013\]](#page-19-3) [\[SWS\\_SomeIpTp\\_00014\]](#page-19-4) [\[SWS\\_SomeIpTp\\_00015\]](#page-19-5) [\[SWS\\_SomeIpTp\\_00026\]](#page-23-2) [\[SWS\\_SomeIpTp\\_00077\]](#page-24-3)

[\[SWS\\_SomeIpTp\\_00002\]](#page-16-3) [\[SWS\\_SomeIpTp\\_00004\]](#page-17-1) [\[SWS\\_SomeIpTp\\_00005\]](#page-17-2) [\[SWS\\_SomeIpTp\\_00009\]](#page-18-2) [\[SWS\\_SomeIpTp\\_00012\]](#page-19-2) [\[SWS\\_SomeIpTp\\_00019\]](#page-20-1) [\[SWS\\_SomeIpTp\\_00023\]](#page-22-0) [\[SWS\\_SomeIpTp\\_00024\]](#page-22-1) [\[SWS\\_SomeIpTp\\_00025\]](#page-23-1) [\[SWS\\_SomeIpTp\\_00030\]](#page-25-1) [\[SWS\\_SomeIpTp\\_00031\]](#page-23-3) [\[SWS\\_SomeIpTp\\_00035\]](#page-26-0) [\[SWS\\_SomeIpTp\\_00041\]](#page-28-2) [\[SWS\\_SomeIpTp\\_00042\]](#page-28-3) [\[SWS\\_SomeIpTp\\_00048\]](#page-30-0) [\[SWS\\_SomeIpTp\\_00050\]](#page-31-2) [\[SWS\\_SomeIpTp\\_00051\]](#page-31-3) [\[SWS\\_SomeIpTp\\_00063\]](#page-30-1) [\[SWS\\_SomeIpTp\\_00064\]](#page-30-2) [\[SWS\\_SomeIpTp\\_00071\]](#page-23-4)

The following tables reference the requirements specified in [\[5\]](#page-7-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

different transport protocols

<span id="page-10-0"></span>**6 Requirements Tracing**

<span id="page-10-1"></span>**[RS\_SOMEIP\_00010]** SOME/IP protocol shall support

<span id="page-10-2"></span>**[RS\_SOMEIP\_00011]** SOME/IP protocol shall support

<span id="page-10-4"></span>**[RS\_SOMEIP\_00027]** SOME/IP protocol shall define the

<span id="page-10-6"></span>**[RS\_SOMEIP\_00040]** SOME/IP protocol shall support

<span id="page-10-3"></span>**[RS\_SOMEIP\_00051]** SOME/IP protocol shall provide

<span id="page-10-5"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

of large data

messages of different lengths

header layout of messages

providing the length of a serialized data element in the payload

support for segmented transmission

Modules shall only import the necessary information

5

11 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

underneath

[\[SWS\\_SomeIpTp\\_00058\]](#page-40-2) [\[SWS\\_SomeIpTp\\_00069\]](#page-41-3)

[\[SWS\\_SomeIpTp\\_00060\]](#page-42-1) [\[SWS\\_SomeIpTp\\_00061\]](#page-42-2)

[\[SWS\\_SomeIpTp\\_00072\]](#page-38-3) [\[SWS\\_SomeIpTp\\_00073\]](#page-37-2)

[\[SWS\\_SomeIpTp\\_00044\]](#page-35-3) [\[SWS\\_SomeIpTp\\_00046\]](#page-36-2)

[\[SWS\\_SomeIpTp\\_00044\]](#page-35-3) [\[SWS\\_SomeIpTp\\_00046\]](#page-36-2)

[\[SWS\\_SomeIpTp\\_00058\]](#page-40-2) [\[SWS\\_SomeIpTp\\_00059\]](#page-40-4) [\[SWS\\_SomeIpTp\\_00069\]](#page-41-3) [\[SWS\\_SomeIpTp\\_00070\]](#page-41-4)

[\[SWS\\_SomeIpTp\\_00066\]](#page-35-2) [\[SWS\\_SomeIpTp\\_00075\]](#page-37-1)

[\[SWS\\_SomeIpTp\\_00057\]](#page-39-2) [\[SWS\\_SomeIpTp\\_00067\]](#page-40-3) [\[SWS\\_SomeIpTp\\_00072\]](#page-38-3) [\[SWS\\_SomeIpTp\\_00073\]](#page-37-2)

[\[SWS\\_SomeIpTp\\_00075\]](#page-37-1)

[\[SWS\\_SomeIpTp\\_00055\]](#page-38-2)

[\[SWS\\_SomeIpTp\\_00074\]](#page-37-0)

[\[SWS\\_SomeIpTp\\_00076\]](#page-37-3)

[\[SWS\\_SomeIpTp\\_00052\]](#page-32-3)

4

<span id="page-11-3"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_SomeIpTp\\_00066\]](#page-35-2) [\[SWS\\_SomeIpTp\\_00074\]](#page-37-0)

<span id="page-11-5"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_SomeIpTp\\_00057\]](#page-39-2) [\[SWS\\_SomeIpTp\\_00067\]](#page-40-3)

**Table 6.1: Requirements Tracing**

12 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

**Requirement Description Satisfied by**

standard return type shall be defined

Modules shall not return specific development error codes via the API

AUTOSAR Basic Software Module shall be named according the defined

specifications shall specify at least in the description which other modules

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

template shall provide means to model the defined trigger conditions

errors shall follow a naming rule

of schedulable objects

follow a naming rule

<span id="page-11-8"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-11-9"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

they require

implementation

<span id="page-11-1"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-11-2"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-11-10"></span>**[SRS\_BSW\_00425]** The BSW module description

<span id="page-11-4"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-11-0"></span>**[SRS\_BSW\_00481]** Invalid configuration set selection

<span id="page-11-6"></span>**[SRS\_BSW\_00487]** Errors for module initialization shall

the API

<span id="page-11-7"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-11-11"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-12-0"></span>**7 Functional specification**

<span id="page-12-1"></span>**7.1 Overview of the SOME/IP header**

of SOME/IP messages.

chapters.

mission and the reception path.

IP segments.

The task of the SOME/IP TP module is to segment SOME/IP packets, which do not fit into one single UDP packet. On the reception side, it assembles the received SOME/

The SOME/IP TP module interacts with the PDU Router for both directions, the trans-

**Figure 7.1: Location of the SOME/IP TP module**

This chapter describe the relevant parts of the SOME/IP header for the segmentation

The Message Type field of the SOME/IP header contains a bit, which marks the SOME/ IP PDU as a segment of an original SOME/IP message. Every segmented SOME/IP

These fields contain control information for the segmentation and the reassembly of original, large SOME/IP messages. How they are used is described in the following

13 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

message adds SOME/IP TP specific fields to the SOME/IP header.

**Figure 7.2: SOME/IP TP header**

**Note:** The Offset Field, the Reserved bits and the More Segment Flag are only present

The Message Type Field contains the TP-Flag, which marks this SOME/IP message

The Offset Field [28 bits] is located right after the Return Code field. It starts at bit offset 0, and ends at bit offset 27. The contained value increases after every transmitted/ received segment according to the payload length of the previous transmitted/received

The **Offset Field** contains the **Offset Value** in units of 16 bytes. (E.g.: If the Offset Field is set to 92, 1472 Payload bytes have been transmitted so far.) These two different

**Note:** The payload length provided in the Offset Field does not include the bytes which

14 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

bit offset 16 17 18 19 20 21 22 23 Value x x 0/1 x x x x x Name ignore ignore TP-Flag ignore ignore ignore ignore ignore **Table 7.1: Location of the TP-Flag**

as a SOME/IP segment of an original SOME/IP message.

terms are used in the remainder of this document.

are needed for the SOME/IP header.

if the TP-Flag is set to '1'.

<span id="page-13-0"></span>**7.1.1 Message Type Field**

<span id="page-13-1"></span>**7.1.2 Offset Field**

SOME/IP segment.

Message Type [8 bit]

The Reserved Field [3 bits] follows the Offset Field. It starts at bit offset 28 and ends

The More Segments Flag [1 bit] indicates whether another segmented SOME/IP PDU

**Figure 7.3: Example: Header of Original SOME/IP message**

This original SOME/IP message will now be segmented into 5 consecutive SOME/ IP segments. Every payload of these segments carries at most 1392 bytes in this

For these segments, the SOME/IP TP module adds additional TP fields (marked red). The Length field of the SOME/IP carries the overall length of the SOME/IP segment including 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code. Because of the added TP fields (4 bytes), this Length information is

The following table provides an overview of the relevant SOME/IP header settings for

5

15 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

**Offset Value More Segment Flag**

**[TP-Flag]**

1st segment 8 + 4 + 1392 = 1404 TP-Flag = '1' 0 1 2nd segment 8 + 4 + 1392 = 1404 TP-Flag = '1' 87 1 3rd segment 8 + 4 + 1392 = 1404 TP-Flag = '1' 174 1

**Length (Bytes) Message Type**

An original SOME/IP message of 5880 bytes payload has to be transmitted.

The Length field of this original SOME/IP message is set to 8 + 5880 bytes.

at bit offset 30. These three bits are reserved and set to 0.

<span id="page-14-0"></span>**7.1.3 Reserved Field**

<span id="page-14-1"></span>**7.1.4 More Segments Flag**

will follow.

example.

extended by 4 additional SOME/IP TP bytes.

every SOME/IP segment:

<span id="page-14-2"></span>**7.1.5 Example**

4

**Table 7.2: Example: Overview of relevant SOME/IP TP headers**

**Note:**Please be aware that the value provided within the Offset Field is given in units

The complete SOME/IP headers of the SOME/IP segments message will look like this

**Figure 7.4: Example: Header of the SOME/IP segments**

16 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

• The last segment (i.e. #5) contains the remaining 312 Payload bytes of the original 5880 bytes payload. This last segment is marked with "More Segments Flag"

• The first 4 segments contain 1392 Payload bytes each with "More Segments

4th segment 8 + 4 + 1392 = 1404 TP-Flag = '1' 261 1 5th segment 8 + 4 + 312 = 324 TP-Flag = '1' 348 0

of 16 bytes, i.e.: The Offset Value of 87 correspond to 1392 bytes Payload.

in detail:

Flag" set to '1':

set to '0'.

**Figure 7.5: Example: Header of the last SOME/IP segment**

The following chapter describe the necessary activities of the SOME/IP TP module to

dThe SOME/IP TP module shall remember the PDU length separately for every PDU ID which is passed by the PduInfoPtr parameter of the SomeIpTp\_Transmit() call.c

The SOME/IP TP module needs this information to calculate the payload size, the Offset Value, and the More Segments Flag for the SOME/IP segments which are going

17 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

*Upstream requirements:* [RS\\_SOMEIP\\_00011,](#page-10-2) [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

dThe amount of generated SOME/IP segments shall be as little as possible.c

<span id="page-16-0"></span>**7.2 Segmentation of SOME/IP messages (TX Path)**

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00011](#page-10-2)

segment SOME/IP messages.

<span id="page-16-2"></span>**[SWS\_SomeIpTp\_00001]**

**Note:**

to be transmitted.

<span id="page-16-3"></span>**[SWS\_SomeIpTp\_00002]**

<span id="page-16-1"></span>**7.2.1 Size of SOME/IP segments**

**Note:** This means that the SOME/IP TP module shall try to always use the maximum

dThe size of every segmented SOME/IP message shall consist of the sum of 12 bytes

dThe SOME/IP TP module shall derive the maximum possible size of the segmented

dThe SOME/IP TP module shall generate segmented SOME/IP PDUs not larger than

dEvery payload of a segmented SOME/IP message except the last one has to be a

The last segment may consist of an odd payload or a payload which is not dividable by 16. The amount of the contained payload bytes are written into the Length field of the

dThe SOME/IP TP module shall buffer the pointer to the Meta-data for every PDU ID separately which is passed by the PduInfoPtr parameter of the API SomeIpTp\_ Transmit(), and forward this information when PduR\_SomeIpTpTransmit() is called for

Every generated SOME/IP header for each SOME/IP segment is set to the following

18 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

*Upstream requirements:* [RS\\_SOMEIP\\_00011,](#page-10-2) [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

*Upstream requirements:* [RS\\_SOMEIP\\_00011,](#page-10-2) [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

*Upstream requirements:* [RS\\_SOMEIP\\_00011,](#page-10-2) [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00027](#page-10-4)

allowed segmentation size.

<span id="page-17-5"></span>**[SWS\_SomeIpTp\_00003]**

<span id="page-17-1"></span>**[SWS\_SomeIpTp\_00004]**

<span id="page-17-2"></span>**[SWS\_SomeIpTp\_00005]**

<span id="page-17-3"></span>**[SWS\_SomeIpTp\_00006]**

multiple of 16 bytes.c

SOME/IP header.

each segment.c

values:

<span id="page-17-4"></span>**[SWS\_SomeIpTp\_00007]**

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

<span id="page-17-0"></span>**7.2.2 Header of SOME/IP segments**

**Note:**

*Upstream requirements:* [RS\\_SOMEIP\\_00011](#page-10-2)

of SOME/IP header, and the Payload bytes itself.c

SOME/IP PDUs using the parameter SomeIpTpTxNPduRef.c

the size derived from the parameter SomeIpTpTxNPduRef.c

The following fields are based on the received PDU of the upper layer:

• Request ID [32 bit] -direct copy, see SWS\_SomeIpTp\_00007

• Protocol Version [8 bit] - direct copy, see SWS\_SomeIpTp\_00007

• Interface Version [8 bit] - direct copy, see SWS\_SomeIpTp\_00007

• Return Code [8 bit] - direct copy, see SWS\_SomeIpTp\_00007

• Offset [28 bit] - calculated value, see SWS\_SomeIpTp\_00011

The following fields are added by the SOME/IP TP module:

*Upstream requirements:* [RS\\_SOMEIP\\_00027,](#page-10-4) [RS\\_SOMEIP\\_00051](#page-10-3)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00027](#page-10-4)

<span id="page-18-0"></span>**[SWS\_SomeIpTp\_00008]**

<span id="page-18-2"></span>**[SWS\_SomeIpTp\_00009]**

used with no modification.

<span id="page-18-1"></span>**[SWS\_SomeIpTp\_00010]**

the bus.c

**Note:**

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

gered by the API call SomeIpTp\_Transmit().c

going to be sent on the bus via the PduR.

• Message Type [8 bit] - calculated value, see SWS\_SomeIpTp\_00008

• Reserved bits [3 bit] - statically set to '000', see SWS\_SomeIpTp\_00012

• More Segment Flag [1 bit] - calculated value, see SWS\_SomeIpTp\_00013

dThe SOME/IP TP module shall store the Request ID, Protocol Version, Interface Version, Message Type, and the Return Code of the SOME/IP header for every PDU ID separately which is returned by the first call of PduR\_SomeIpTpCopyTxData() trig-

The SOME/IP header is contained in the first 8 bytes of the total length of the original SOME/IP PDU. The total length is provided via the API call SomeIpTp\_Transmit().

dIf the provided SDU fits into one single PDU, the provided SOME/IP header shall be

If the provided SDU does not fit into one single SOME/IP PDU, the SOME/IP TP module shall set the TP-Flag of the Message Type to '1' for every SOME/IP segment which is

dThe SOME/IP TP module shall create and attach the Offset Field, the Reserved bits, and the More Segment Flag to every SOME/IP segment which is going to be sent on

19 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

All the other bits contained in the Message Type field shall stay untouched.c

<span id="page-19-1"></span>**[SWS\_SomeIpTp\_00011]**

<span id="page-19-2"></span>**[SWS\_SomeIpTp\_00012]**

<span id="page-19-3"></span>**[SWS\_SomeIpTp\_00013]**

<span id="page-19-4"></span>**[SWS\_SomeIpTp\_00014]**

<span id="page-19-5"></span>**[SWS\_SomeIpTp\_00015]**

<span id="page-19-6"></span>**[SWS\_SomeIpTp\_00016]**

<span id="page-19-7"></span>**[SWS\_SomeIpTp\_00017]**

order:

SOME/IP segment.c

IP segment.c

and shall be ignored by the receiver.c

<span id="page-19-0"></span>**7.2.3 Sending of SOME/IP segments**

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

ongoing segmentation for the provided PDU ID.c

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00027](#page-10-4)

mitted by the previous SOME/IP segment divided by 16.c

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00027](#page-10-4)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00027](#page-10-4)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00027](#page-10-4)

dThe Offset Field of the first SOME/IP segment shall be set to '0'.c

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00027,](#page-10-4) [RS\\_SOMEIP\\_00051](#page-10-3)

dThe SOME/IP TP module shall increase the value of the Offset Field for every successfully transmitted SOME/IP segment by the amount of bytes which have been trans-

dThe SOME/IP TP module shall set the Reserved bits statically to '000' by the sender

dThe SOME/IP TP module shall set the More Segment Flag to '1' except for the last

dThe SOME/IP TP module shall set the More Segment Flag to '0' for the last SOME/

dIf the API SomeIpTp\_Transmit() is called, the SOME/IP TP module shall check for an

dIf the API SomeIpTp\_Transmit()is called while no segmentation is ongoing for this PDU ID, the SOME/IP TP module shall perform the following steps in the following

20 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

• Remember the provided PDU length (provided PduInfoPtr).

SomeIpTpTxNPduRef).

payload)

NULL\_PTR.

<span id="page-20-0"></span>**[SWS\_SomeIpTp\_00018]**

<span id="page-20-1"></span>**[SWS\_SomeIpTp\_00019]**

SomeIpTpTxNPduRef.c

<span id="page-20-3"></span>**[SWS\_SomeIpTp\_00078]**

<span id="page-20-2"></span>**[SWS\_SomeIpTp\_00020]**

d

arationTime.

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

c

**Note:**

• Derive the PDU ID which shall be used for every segmented SOME/IP PDU (see

• Calculate the size of the SOME/IP for the first segment (considering header and

• Call the API PduR\_SomeIpTpTransmit() from SomeIpTp\_MainFunctionTx() using the derived PDU ID and the calculated PDU size and set the SduDataPtr to

No subsequent call to PduR\_SomeIpTpTxConfirmation() shall take place since the

dWhen the API SomeIpTp\_TriggerTransmit() is called, create the header for the SOME/ IP segment and call the API PduR\_SomeIpTpCopyTxData()using the calculated pay-

dThe size for consecutive SOME/IP TP segments all but not the last, shall be derived by the maximum possible size of the segmented SOME/IP PDUs using the parameter

dThe SOME/IP TP module shall verify that the available buffer returned by PduR\_ SomeIpTpCopyTxData() via availableDataPtr is larger (for all but the last segment) or

The SOME/IP TP module shall debounce subsequent calls of the API PduR\_ SomeIpTpTransmit() for the same PDU ID,using the parameter SomeIpTpNPduSep-

21 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

transmission request is rejected before segmentation process started.

load for this segment, and set the parameter retry to NULL\_PTR.c

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

equal (for the last segment) size of SOME/IP TP segments.c

It defines the time span between the call of SomeIpTp\_TxConfirmation(), and the subsequent call of the API PduR\_SomeIpTpTransmit(). If SomeIpTpTxBurstSize is configured to a value > 1 the SOME/IP TP module shall debounce for the same PDU ID only

dIf the last SOME/IP segment of the original SOME/IP PDU has been transmitted successfully (i.e. the call of SomeIpTp\_TxConfirmation()with parameter success equals TRUE occurred for the last call of PduR\_SomeIpTpCopyTxData()), the SOME/IP TP

With the call of PduR\_SomeIpTpTxConfirmation(), the segmentation process is fin-

dIf the API SomeIpTp\_Transmit() is called with a PDU ID which is currently used for an

• The API PduR\_SomeIpTpTxConfirmation()with result set to E\_NOT\_OK shall be

• The API Det\_ReportRuntimeError() shall be called with the runtime error code

22 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

• The ongoing disassembly process for this PDU ID shall be canceled.

every SomeIpTpTxBurstSize segments.

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

• Call the API PduR\_SomeIpTpTxConfirmation().

<span id="page-21-0"></span>**7.2.4 Interruption of the disassembly process**

SOMEIPTP\_E\_DISASSEMBLY\_INTERRUPT.

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

• E\_NOT\_OK shall be returned.

<span id="page-21-1"></span>**[SWS\_SomeIpTp\_00021]**

<span id="page-21-2"></span>**[SWS\_SomeIpTp\_00022]**

ongoing segmentation,

called.

c

module shall

c

c

**Note:**

ished.

<span id="page-22-2"></span>**[SWS\_SomeIpTp\_00082]**

<span id="page-22-0"></span>**[SWS\_SomeIpTp\_00023]**

<span id="page-22-1"></span>**[SWS\_SomeIpTp\_00024]**

called.

called.

c

c

d

c

cess of ongoing segmentation.

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

SOMEIPTP\_E\_DISASSEMBLY\_INTERRUPT.

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

SOMEIPTP\_E\_DISASSEMBLY\_INTERRUPT.

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

• Cancel the disassembly process for this PDU ID .

DataPtr does not satisfied the following conditions

E\_DISASSEMBLY\_INTERRUPT.

• larger or equal to 16 bytes,

IP TP segments,

the SOME/IP TP module shall:

• The disassembly process for this PDU ID shall be canceled.

dIf PduR\_SomeIpTpTransmit() returns something different than E\_OK during the pro-

• The API PduR\_SomeIpTpTxConfirmation() with result set to E\_NOT\_OK shall be

• The API Det\_ReportRuntimeError() shall be called with the runtime error code

dIf the API SomeIpTp\_TxConfirmation() is called with parameter success set to FALSE,

• The API PduR\_SomeIpTpTxConfirmation()with result set to E\_NOT\_OK shall be

• The API Det\_ReportRuntimeError() shall be called with the runtime error code

In case the available buffer returned by PduR\_SomeIpTpCopyTxData() via available-

• larger (for all but the last segment) or equal (for the last segment) size of SOME/

• Call the API PduR\_SomeIpTpTxConfirmation() with result set to E\_NOT\_OK.

23 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

• Call the API Det\_ReportRuntimeError() with the runtime error code SOMEIPTP\_

• The ongoing disassembly process for this PDU ID shall be canceled.

<span id="page-23-1"></span>**[SWS\_SomeIpTp\_00025]**

<span id="page-23-3"></span>**[SWS\_SomeIpTp\_00031]**

<span id="page-23-4"></span>**[SWS\_SomeIpTp\_00071]**

• TP Flag set to '1',

<span id="page-23-2"></span>**[SWS\_SomeIpTp\_00026]**

• Request ID [32 bit]

• Protocol Version [8 bit]

indication.c

• Offset Field set to '0', and

• More Segment Flag set to '0',

dIf SomeIpTp\_RxIndication() is called with

called.

c

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

SOMEIPTP\_E\_DISASSEMBLY\_INTERRUPT.

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00027](#page-10-4)

• The disassembly process for this PDU ID shall be canceled.

<span id="page-23-0"></span>**7.3 Assembly of received SOME/IP messages (RX path)**

dIf an API PduR\_SomeIpTpCopyTxData()returns something else than BUFREQ\_OK,

• The API PduR\_SomeIpTpTxConfirmation()with result set to E\_NOT\_OK shall be

• The API Det\_ReportRuntimeError() shall be called with the runtime error code

dIf SomeIpTp\_RxIndication() is called with TP Flag set to '0', SOME/IP TP shall call PduR\_SomeIpTpStartOfReception, PduR\_SomeIpTpCopyRxData(), and PduR\_Some

SOME/IP TP shall call PduR\_SomeIpTpStartOfReception(), PduR\_SomeIpTpCopyRx Data(), and SomeIpTp\_RxIndication(), directly after each other providing the received

dIf the API SomeIpTp\_RxIndication() is called, the SOME/IP TP module shall derive the following SOME/IP header information from the first 12 bytes of the received PDU:

24 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

IpTpRxIndication(), directly after each other providing the received indication.c

• Interface Version [8 bit]

• Message Type [8 bit]

• Return Code [8 bit]

• Reserved bits [3 bit]

<span id="page-24-3"></span>**[SWS\_SomeIpTp\_00077]**

ters shall be extracted :

• Request ID [32 bit]

• Protocol Version [8 bit]

• Interface Version [8 bit]

• Message Type [8 bit]

• Return Code [8 bit]

<span id="page-24-0"></span>**[SWS\_SomeIpTp\_00027]**

<span id="page-24-1"></span>**[SWS\_SomeIpTp\_00028]**

<span id="page-24-2"></span>**[SWS\_SomeIpTp\_00029]**

PDU ID separately.c

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

• More Segment Flag [1 bit]

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00027](#page-10-4)

dIf the TP flag is not set and no assembly session is active, only the following parame-

dThe SOME/IP TP module shall be able to store the value of the Offset Field for every

dThe SOME/IP TP module shall be able to store the number of Payload bytes for every PDU ID separately which has been passed by a call of SomeIpTp\_RxIndication().c

dThe SOME/IP TP module shall store the status of the More Segment Flag for every

25 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

PDU ID separately which is passed by a call of SomeIpTP\_RxIndication().c

• Offset [28 bit]

c

c

<span id="page-25-1"></span>**[SWS\_SomeIpTp\_00030]**

<span id="page-25-2"></span>**[SWS\_SomeIpTp\_00032]**

<span id="page-25-3"></span>**[SWS\_SomeIpTp\_00033]**

<span id="page-25-4"></span>**[SWS\_SomeIpTp\_00034]**

IP TP module shall

c

d

**Note:**

called.c

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

<span id="page-25-0"></span>**7.3.1 SOME/IP segment received with Offset 0**

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

dThe SOME/IP TP module shall buffer the pointer to the Meta-data for every PDU ID separately which is passed by the PduInfoPtr parameter of the API SomeIpTp\_Rx Indication(), and forward this information when PduR\_SomeIpTpStartOfReception is

dIf a SOME/IP segment is successfully received with Offset Field set to 0, the SOME/ IP TP module shall store the values of the received SOME/IP header for each PDU ID separately.These values shall be used as reference values for the (expected) following

dIf a SOME/IP segment is successfully received with Offset Field set to 0, the SOME/

• Call the API PduR\_SomeIpTpStartOfReception() with the PDU ID derived from

consecutive receiving SOME/IP segments (i.e. with Offset Field set to > 0).c

• Start the Rx timeout time defined by SomeIpTpRxTimeoutTime.

the parameter SomeIpTpRxSduRef and the TpSduLength set to '0'.

TpSduLength set to '0' indicates "unknown message length" to the upper layers.

If a SOME/IP segment is successfully received with Offset Field set to 0 and after the SOME/IP TP module has called the API PduR\_SomeIpTpStartOfReception(), the

If the returned size is greater or equal to the sum of the received payload and the added SOME/IP header, the SOME/IP TP module shall call the API PduR\_SomeIpTpCopyRxData() to pass the SOME/IP header (excluding the SOME/IP TP header) of

26 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

SOME/IP TP module shall check the size returned via bufferSizePtr.

the assembled SOME/IP message to the SOME/IP TP's upper layer. This shall include

After calling PduR\_SomeIpTpCopyRxData() to pass the SOME/IP header (excluding the SOME/IP TP header) of the assembled SOME/IP message to the SOME/IP TP's upper layer (see [\[SWS\\_SomeIpTp\\_00034\]](#page-25-4)), the SOME/IP TP module shall call the API PduR\_SomeIpTpCopyRxData() again, to provide the payload of the assembled SOME/

**Note:** Sequential calls of PduR\_SomeIpTpCopyRxData() avoid storing of the SOME/ IP TP segment in the SOME/IP TP module and support a proper handling to strip off the SOME/IP TP header by skipping 4 bytes that include the Offset field, Reserved

dThe SOME/IP TP module shall set the TP-Flag contained in the Message Type back

dThe SOME/IP TP module shall store the number of Payload bytes for every PDU ID

This information will be used to verify the Offset Value of the consecutive SOME/IP

27 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

to '0' before the assembled SOME/IP header is passed to the upper layer.c

the following content:

• Request ID [32 bit]

• Return Code [8 bit]

<span id="page-26-2"></span>**[SWS\_SomeIpTp\_00079]**

Field and the more Segment flag

<span id="page-26-0"></span>**[SWS\_SomeIpTp\_00035]**

<span id="page-26-1"></span>**[SWS\_SomeIpTp\_00036]**

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

separately which has been passed to the upper layer.c

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

c

d

c

**Note:**

segments.

IP message.

• Protocol Version [8 bit]

• Interface Version [8 bit]

• Message Type [8 bit] - see [\[SWS\\_SomeIpTp\\_00028\]](#page-24-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

<span id="page-27-0"></span>**7.3.2 SOME/IP segment received with Offset> 0**

dIf a SOME/IP segment is successfully received with Offset Field> 0, the SOME/IP TP module shall compare the received SOME/IP header fields with the values of the stored SOME/IP header fields which has been received with the first segment (i.e. Offset was

If these values match restart the SomeIpTpRxTimeoutTime and continue with the as-

dThe SOME/IP TP module shall store the number of Payload bytes for every PDU ID

dThe SOME/IP TP module shall compare the value of the Offset Field with the sum divided by 16 of copied Payload bytes since the first received SOME/IP segment (i.e.

If this sum divided by 16 matches with the current Offset Value and if the bufferSize Ptr provided by the previous call of the API PduR\_SomeIpTpCopyRxData()is greater or equal to the received payload, call the API PduR\_SomeIpTpCopyRxData()with Sdu

In case of Offset Field value > 0, only the Payload bytes are provided to the upper layer

28 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

<span id="page-27-1"></span>**[SWS\_SomeIpTp\_00037]**

• Request ID [32 bit]

• Protocol Version [8 bit]

• Interface Version [8 bit]

• Message Type [8 bit]

• Return Code [8 bit]

<span id="page-27-2"></span>**[SWS\_SomeIpTp\_00038]**

<span id="page-27-3"></span>**[SWS\_SomeIpTp\_00039]**

with Offset Field set to '0').

**Note:**

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

Length set to the received Payload bytes.c

(without any SOME/IP header fields)

separately which has been passed to the upper layer.c

sembly process.c

set to 0):

<span id="page-28-1"></span>**[SWS\_SomeIpTp\_00040]**

the SOME/IP TP module shall

<span id="page-28-2"></span>**[SWS\_SomeIpTp\_00041]**

Tp\_00054.

<span id="page-28-3"></span>**[SWS\_SomeIpTp\_00042]**

sion is currently running,

<span id="page-28-4"></span>**[SWS\_SomeIpTp\_00054]**

c

c

c

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

<span id="page-28-0"></span>**7.3.3 Interruption of the assembly process**

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

SOMEIPTP\_E\_INCONSISTENT\_SEQUENCE.

SOMEIPTP\_E\_ASSEMBLY\_INTERRUPT.

• The received PDU shall be ignored

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

error, the SOME/IP TP module shall

dIf the Rx timeout time defined by SomeIpTpRxTimeoutTime expires,

dIf a SOME/IP segment is successfully received with the More Segment Flag set to '0',

• Call the API PduR\_SomeIpTpRxIndication() after it has copied the remaining received Payload bytes to the upper layer(as defined in SWS\_SomeIpTp\_00033).

• The current assembly process shall be interrupted as defined by SWS\_SomeIp

• The API Det\_ReportRuntimeError() shall be called with the runtime error code

dIf the API SomeIpTp\_RxIndication() is called with the Offset Value is > 0 but no ses-

• The API Det\_ReportRuntimeError() shall be called with the runtime error code

**Note:** This check identifies that at least the first segment has not been received.

dIf the SOME/IP TP module interrupts the assembly process because of a detected

29 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

• Cancel the Rx timeout time defined by SomeIpTpRxTimeoutTime.

• Call the API PduR\_SomeIpTpRxIndication()for this PDU ID with E\_NOT\_OK.

dIf the SOME/IP TP module detects an inconsistency of the received SOME/IP TP headers (i.e.: Request ID, Protocol Version, Interface Version, Message Type or Return

• The current assembly process shall be interrupted as defined by SWS\_SomeIp

• The API Det\_ReportRuntimeError() shall be called with the runtime error code

dIf the API SomeIpTp\_RxIndication() is called and a session is currently active, the SOME/IP TP module shall check if the TP-Flag of the Message Type is set to '1'. If the

• The current assembly process shall be interrupted as defined by SWS\_SomeIp

• The API Det\_ReportRuntimeError() shall be called with the runtime error code

<span id="page-29-2"></span>**[SWS\_SomeIpTp\_00080] Header Inconsistency check before TP-Flag check**

Before checking the TP-Flag of the Message, as a condition to interrupt the assembly process, (see [\[SWS\\_SomeIpTp\\_00045\]](#page-29-0)), the SOME/IP TP module shall check for inconsistencies of the received SOME/IP TP headers according to

30 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

still running) for this PDU ID.

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

SOMEIPTP\_E\_MESSAGE\_TYPE.

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

Code are not equal for all received segments),

SOMEIPTP\_E\_INCONSISTENT\_HEADER.

<span id="page-29-1"></span>**[SWS\_SomeIpTp\_00062]**

Tp\_00054.

<span id="page-29-0"></span>**[SWS\_SomeIpTp\_00045]**

TP-Flag is not set to '1',

Tp\_00054.

[\[SWS\\_SomeIpTp\\_00062\]](#page-29-1).c

**Note:** The possible reasons for interruptions are listed below.

c

c

c

d

• The Rx timeout time defined by SomeIpTpRxTimeoutTime shall be canceled (if

<span id="page-30-1"></span>**[SWS\_SomeIpTp\_00063]**

Tp\_00054.

<span id="page-30-2"></span>**[SWS\_SomeIpTp\_00064]**

Tp\_00054.

<span id="page-30-0"></span>**[SWS\_SomeIpTp\_00048]**

Tp\_00054.

ceived with Offset 0

is set to '1'.

c

c

c

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

If the received payload bytes are not dividable by 16 in this case,

SOMEIPTP\_E\_ASSEMBLY\_INTERRUPT.

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

SOMEIPTP\_E\_INCONSISTENT\_SEQUENCE.

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

module shall perform the following steps in the following order:

SOMEIPTP\_E\_INCONSISTENT\_SEQUENCE.

dIf the API SomeIpTp\_RxIndication() is called, the SOME/IP TP module shall check whether the received payload bytes are dividable by16 in case the More Segment Flag

• The current assembly process shall be interrupted as defined by SWS\_SomeIp

• The API Det\_ReportRuntimeError() shall be called with the runtime error code

dIf the API SomeIpTp\_RxIndication() is called, the SOME/IP TP module shall check the value of the Offset Field. If the Offset Value in units of 16 bytes does not match to

• The current assembly process shall be interrupted as defined by SWS\_SomeIp

• The API Det\_ReportRuntimeError() shall be called with the runtime error code

dIf the API SomeIpTp\_RxIndication() is called, the SOME/IP TP module shall check the value of the Offset Field. If the received Offset Value equals '0' while the received Payload bytes of the previous SOME/IP segments is greater than '0', the SOME/IP TP

• The current assembly process shall be interrupted as defined by SWS\_SomeIp

• The API Det\_ReportRuntimeError() shall be called with the runtime error code

• Start the assembly process according to chapter 7.3.1 SOME/IP segment re-

31 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

the sum of the received Payload bytes of the previous SOME/IP segments,

<span id="page-31-1"></span>**[SWS\_SomeIpTp\_00049]**

quent segment),

c

• .

c

c

Tp\_00054.

<span id="page-31-2"></span>**[SWS\_SomeIpTp\_00050]**

SomeIpTp\_00054.

<span id="page-31-3"></span>**[SWS\_SomeIpTp\_00051]**

<span id="page-31-0"></span>**7.4 Error Classification**

BUFREQ\_OK,

*Upstream requirements:* [RS\\_SOMEIP\\_00010](#page-10-1)

SOMEIPTP\_E\_ASSEMBLY\_INTERRUPT.

SOMEIPTP\_E\_ASSEMBLY\_INTERRUPT.

SOMEIPTP\_E\_ASSEMBLY\_INTERRUPT.

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

• The assembly process for this PDU ID shall be stopped.

*Upstream requirements:* [RS\\_SOMEIP\\_00010,](#page-10-1) [RS\\_SOMEIP\\_00051](#page-10-3)

dIf the bufferSizePtr provided by the API PduR\_SomeIpTpStartOfReception()or PduR\_ SomeIpTpCopyRxData()is smaller than the sum of the received and the added SOME/ IP header (in case of the first segment) or the received payload (in case of any subse-

• The current assembly process shall be interrupted as defined by SWS\_SomeIp

• The API Det\_ReportRuntimeError()shall be called with the runtime error code

dIf the API PduR\_SomeIpTpCopyRxData()returns something else than BUFREQ\_OK,

• The assembly process for this PDU ID shall be interrupted as defined by SWS\_

• The API Det\_ReportRuntimeError() shall be called with the runtime error code

dIf the API PduR\_SomeIpTpStartOfReception() returns something else than

• The API Det\_ReportRuntimeError() shall be called with the runtime error code

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[2,](#page-7-4) SWS BSW General] describes the error handling of the Basic Software

32 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

in detail. Above all, it constitutes a classification scheme consisting of five error types

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-32-3"></span>**[SWS\_SomeIpTp\_00052] Definiton of development errors in module SomeIpTp**

*Type of error Related error code Error value* SOME/IP TP module not initialized SOMEIPTP\_E\_UNINIT 0x01 Null pointer has been passed as an argument SOMEIPTP\_E\_PARAM\_POINTER 0x02 Unknown parameter has been passed SOMEIPTP\_E\_PARAM 0x03 Invalid configuration set selection SOMEIPTP\_E\_INIT\_FAILED 0x04

**[SWS\_SomeIpTp\_00065] Definiton of runtime errors in module SomeIpTp** d

*Type of error Related error code Error value* The TP-Flag (of Message Type) was set to '0' SOMEIPTP\_E\_MESSAGE\_TYPE 0x04 Inconsistent subsequent segment received SOMEIPTP\_E\_INCONSISTENT\_SEQUENCE 0x05 Inconsistent header received SOMEIPTP\_E\_INCONSISTENT\_HEADER 0x06 Disassembly Interrupt due to the upper layer SOMEIPTP\_E\_DISASSEMBLY\_INTERRUPT 0x07 Assembly Interrupt due to the upper layer SOMEIPTP\_E\_ASSEMBLY\_INTERRUPT 0x08

Note :- In reference to run-time error "SOMEIPTP\_E\_MESSAGE\_TYPE" no DET will be reported for unsegmented message and is passed to the upper layer without further

33 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

which may occur in BSW modules.

the respective subsections below.

*Upstream requirements:* [SRS\\_BSW\\_00481](#page-11-0)

<span id="page-32-0"></span>**7.4.1 Development Errors**

<span id="page-32-1"></span>**7.4.2 Runtime Errors**

d

c

c

handling.

<span id="page-32-2"></span>**7.4.3 Production Errors**

There are no production errors.

<span id="page-33-0"></span>**7.4.4 Extended Production Errors**

There are no extended production errors.

34 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

<span id="page-34-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-10-5)

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

<span id="page-34-4"></span>implementation specific *Type* –

*Comment* –

In this chapter all types included from the following modules are listed:

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_VersionInfoType

**[SWS\_SomeIpTp\_91002] Definition of datatype SomeIpTp\_ConfigType** d

*Description* This type shall contain at least all parameters that are post-build able according to chapter 10.

35 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

<span id="page-34-3"></span>**[SWS\_SomeIpTp\_00043] Definition of imported datatypes of module SomeIpTp**

<span id="page-34-1"></span>**8.1 Imported types**

<span id="page-34-2"></span>**8.2 Type definitions**

*Kind* Structure

*Available via* SomeIpTp.h

*Elements*

c

*Name* SomeIpTp\_ConfigType

d

c

Comtype

<span id="page-35-0"></span>**8.3 Function definitions**

d

c

POINTER.c

<span id="page-35-1"></span>**8.3.1 SomeIpTp\_GetVersionInfo**

*Service Name* SomeIpTp\_GetVersionInfo

*Service ID [hex]* 0x01

*Return value* None

<span id="page-35-2"></span>**[SWS\_SomeIpTp\_00066]**

*Available via* SomeIpTp.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

)

*Syntax* void SomeIpTp\_GetVersionInfo (

*Description* Returns the version information of this module.

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-11-3) [SRS\\_BSW\\_00480](#page-11-4)

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-11-1) [SRS\\_BSW\\_00411](#page-11-2)

<span id="page-35-3"></span>**[SWS\_SomeIpTp\_00044] Definition of API function SomeIpTp\_GetVersionInfo**

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

dIf the parameter SomeIpTp\_VersionInfoPtr of the API SomeIpTp\_GetVersionInfo() equals NULL\_PTR and if development error detection is enabled (i.e. SomeIpTpDev ErrorDetect is set to TRUE), the function SomeIpTp\_GetVersionInfo, the API Det\_ReportError()shall be called with the development error code SOMEIPTP\_E\_PARAM\_

36 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

Std\_VersionInfoType\* VersionInfo

<span id="page-36-0"></span>**8.3.2 SomeIpTp\_Init**

*Service Name* SomeIpTp\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* SomeIpTp.h

<span id="page-36-1"></span>**8.3.3 SomeIpTp\_Transmit**

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Service Name* SomeIpTp\_Transmit

)

*Syntax* Std\_ReturnType SomeIpTp\_Transmit (

PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void SomeIpTp\_Init (

)

*Description* Initializes the SOME/IP TP module.

d

c

**Note:**

Ptr.

<span id="page-36-2"></span>**[SWS\_SomeIpTp\_00046] Definition of API function SomeIpTp\_Init**

[const SomeIpTp\\_ConfigType\\*](#page-34-4) config

*Parameters (in)* config Base pointer to the configuration structure of the SOME/IP TP module.

The AUTOSAR ECU StateManager calls this SOME/IP TP API service with the address of the static configuration structure of the module in parameter SomeIpTp\_Config

**[SWS\_SomeIpTp\_00047] Definition of API function SomeIpTp\_Transmit** d

5

37 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

const PduInfoType\* PduInfoPtr

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-11-1) [SRS\\_BSW\\_00411](#page-11-2)

E\_NOT\_OK: Transmit request has not been accepted.

4

dIf SomeIpTp\_Transmit()is called before the SOME/IP TP module has been initialized with a call of SomeIpTp\_Init(), the AP shall return with E\_NOT\_OK and stop the new

dIf development error detection is enabled: SomeIpTp\_Transmit() shall check that the service SomeIpTp\_Init() was previously called. If the check fails, SomeIpTp\_Trans-

dIf parameter TxPduId of SomeIpTp\_Transmit() has an invalid value and if development error detection is enabled (i.e. SomeIpTpDevErrorDetect is set to TRUE), the API Det\_ ReportError() shall be called with the development error code SOMEIPTP\_E\_PARAM.c

dIf parameter PduInfoPtr of SomeIpTp\_Transmit() equals NULL\_PTR and if development error detection is enabled (i.e. SomeIpTpDevErrorDetect is set to TRUE), the API Det\_ReportError() shall be called with the development error code SOMEIPTP\_

38 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

*Description* Requests transmission of a PDU.

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-11-5)

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-11-5) [SRS\\_BSW\\_00487](#page-11-6)

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-11-3) [SRS\\_BSW\\_00369](#page-11-7)

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-11-3) [SRS\\_BSW\\_00480](#page-11-4)

mit()shall raise the development error SOMEIPTP\_E\_UNINIT.c

*Available via* SomeIpTp.h

<span id="page-37-3"></span>**[SWS\_SomeIpTp\_00076]**

<span id="page-37-2"></span>**[SWS\_SomeIpTp\_00073]**

<span id="page-37-0"></span>**[SWS\_SomeIpTp\_00074]**

<span id="page-37-1"></span>**[SWS\_SomeIpTp\_00075]**

E\_PARAM\_POINTER.c

c

session.c

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

**[SWS\_SomeIpTp\_00053] Definition of callback function SomeIpTp\_TriggerTrans-**

<span id="page-38-0"></span>**8.4 Callback notifications**

<span id="page-38-1"></span>**8.4.1 SomeIpTp\_TriggerTransmit**

*Service Name* SomeIpTp\_TriggerTransmit

)

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* SomeIpTp.h

<span id="page-38-3"></span>**[SWS\_SomeIpTp\_00072]**

<span id="page-38-2"></span>**[SWS\_SomeIpTp\_00055]**

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType SomeIpTp\_TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-11-5) [SRS\\_BSW\\_00487](#page-11-6)

*Upstream requirements:* [SRS\\_BSW\\_00357,](#page-11-8) [RS\\_SOMEIP\\_00040](#page-10-6)

shall not copy any data and return E\_NOT\_OK.c

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

dIf development error detection is enabled: SomeIpTp\_TriggerTransmit() shall check

SomeIpTp\_TriggerTransmit()shall raise the development error SOMEIPTP\_E\_

dIn case the given PduInfoPtr->SduLength is smaller than the computed size of the SOME/IP-TP segment (considering header and payload), SomeIpTp\_TriggerTransmit()

39 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

that the service SomeIpTp\_Init() was previously called. If the check fails,

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

**mit** d

c

UNINIT.c

**[SWS\_SomeIpTp\_00056] Definition of callback function SomeIpTp\_RxIndication**

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-39-0"></span>**8.4.2 SomeIpTp\_RxIndication**

*Service Name* SomeIpTp\_RxIndication

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SomeIpTp.h

<span id="page-39-2"></span>**[SWS\_SomeIpTp\_00057]**

<span id="page-39-1"></span>**8.4.3 SomeIpTp\_TxConfirmation**

*Service Name* SomeIpTp\_TxConfirmation

)

*Service ID [hex]* 0x40

*Sync/Async* Synchronous

*Syntax* void SomeIpTp\_TxConfirmation (

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Sync/Async* Synchronous

*Syntax* void SomeIpTp\_RxIndication (

)

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-11-5) [SRS\\_BSW\\_00487](#page-11-6)

Indication()shall raise the development error SOMEIPTP\_E\_UNINIT.c

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

dIf development error detection is enabled: SomeIpTp\_RxIndication() shall check that the service SomeIpTp\_Init() was previously called. If the check fails, SomeIpTp\_Rx

**[SWS\_SomeIpTp\_91001] Definition of callback function SomeIpTp\_TxConfirma-**

5

40 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

d

c

**tion** d

4

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

dIf development error detection is enabled: SomeIpTp\_TxConfirmation() shall check that the service SomeIpTp\_Init() was previously called. If the check fails, SomeIpTp\_

<span id="page-40-2"></span>**[SWS\_SomeIpTp\_00058] Definition of scheduled function SomeIpTp\_MainFunc-**

*Description* This function performs the processing of the AUTOSAR SOME/IP TP module's transmission

dA call to SomeIpTp\_MainFunctionTx() shall simply return if the AUTOSAR SOME/IP

41 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

TP module was not previously initialized with a call to SomeIpTp\_Init().c

TxConfirmation()shall raise the development error SOMEIPTP\_E\_UNINIT.c

the PDU failed.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

*Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-11-5) [SRS\\_BSW\\_00487](#page-11-6)

*Upstream requirements:* [SRS\\_BSW\\_00373,](#page-11-9) [SRS\\_BSW\\_00425](#page-11-10)

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SomeIpTp.h

<span id="page-40-3"></span>**[SWS\_SomeIpTp\_00067]**

<span id="page-40-0"></span>**8.5 Scheduled functions**

<span id="page-40-1"></span>**8.5.1 SomeIpTp\_MainFunctionTx**

*Service Name* SomeIpTp\_MainFunctionTx

*Available via* SchM\_SomeIpTp.h

*Upstream requirements:* [SRS\\_BSW\\_00425](#page-11-10)

*Service ID [hex]* 0x03

<span id="page-40-4"></span>**[SWS\_SomeIpTp\_00059]**

*Syntax* void SomeIpTp\_MainFunctionTx ( void )

activities.

c

**tionTx**

d

c

<span id="page-41-3"></span>**[SWS\_SomeIpTp\_00069] Definition of scheduled function SomeIpTp\_MainFunc-**

*Description* This function performs the processing of the AUTOSAR SOME/IP TP module's reception

dA call to SomeIpTp\_MainFunctionRx() shall simply return if the AUTOSAR SOME/IP

This chapter defines all external interfaces which are required to fulfill the core func-

42 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

TP module was not previously initialized with a call to SomeIpTp\_Init().c

In this chapter all external interfaces required from other modules are listed.

<span id="page-41-0"></span>**8.5.2 SomeIpTp\_MainFunctionRx**

*Service Name* SomeIpTp\_MainFunctionRx

*Available via* SchM\_SomeIpTp.h

*Upstream requirements:* [SRS\\_BSW\\_00425](#page-11-10)

*Service ID [hex]* 0x04

<span id="page-41-4"></span>**[SWS\_SomeIpTp\_00070]**

<span id="page-41-1"></span>**8.6 Expected interfaces**

<span id="page-41-2"></span>**8.6.1 Mandatory Interfaces**

tionality of the module.

*Syntax* void SomeIpTp\_MainFunctionRx ( void )

activities.

*Upstream requirements:* [SRS\\_BSW\\_00373,](#page-11-9) [SRS\\_BSW\\_00425](#page-11-10)

**tionRx**

d

c

been configured then this callout shall be called.

an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by

API, the result indicates whether the transmission

N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

transmitted on its network, the result indicates whether the transmission was successful or not.

availableDataPtr.

was successful or not.

Length equal to 0.

an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

<span id="page-42-1"></span>**[SWS\_SomeIpTp\_00060] Definition of mandatory interfaces required by module**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

PduR\_SomeIpTpCopyRxData PduR\_SomeIpTp.h This function is called to provide the received data of

PduR\_SomeIpTpCopyTxData PduR\_SomeIpTp.h This function is called to acquire the transmit data of

PduR\_SomeIpTpRxIndication PduR\_SomeIpTp.h Called after an I-PDU has been received via the TP

PduR\_SomeIpTpStartOfReception PduR\_SomeIpTp.h This function is called at the start of receiving an

PduR\_SomeIpTpTxConfirmation PduR\_SomeIpTp.h This function is called after the I-PDU has been

This chapter defines all external interfaces which are required to fulfill an optional func-

<span id="page-42-2"></span>**[SWS\_SomeIpTp\_00061] Definition of optional interfaces requested by module**

43 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

Det\_ReportError Det.h Service to report development errors.

PduR\_SomeIpTpTransmit PduR\_SomeIpTp.h Requests transmission of a PDU.

**SomeIpTp**

d

c

<span id="page-42-0"></span>**8.6.2 Optional Interfaces**

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-11-11)

*API Function Header File Description*

tionality of the module.

**SomeIpTp**

d

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-11-11)

*API Function Header File Description*

44 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

c

N/A

<span id="page-43-0"></span>**8.6.3 Configurable interfaces**

-

--

 -

Create header()

 -

 ! 

-

-

 -

 - # ! \$

 - -"

-

PduR\_SomeIpTpCopyRxData()

PduR\_SomeIpTpCopyRxData()

PduR\_SomeIpTpRxIndication()

PduR\_SomeIpTpRxIndication(E\_NOT\_OK)

SomeIpTp\_RxIndication()

PduR\_SoAdIfRxIndicaton()

-

--  

 

<span id="page-44-0"></span>**9 Sequence diagrams**

alt receive chunk

[first chunk received]

[remaining chunks]

seq last chunk received

Rte\_Read()

<span id="page-44-2"></span>**9.2 Transmission**

MainFunction().

[unexpected chunk received or errors in API calls]

Rte\_LdComCbkCopyRxData\_<sn>()

Rte\_LdComCbkRxStartOfReception\_<sn>()

Rte\_LdComCbkCopyRxData\_<sn>()

Rte\_LdComCbkTpRxIndication\_<sn>()

deserialize()

Rte\_LdComCbkTpRxIndication\_<sn>(E\_NOT\_OK)

SWC RTE Transformer LdCom PduR SomeIpTp SoAd

LdCom\_RxIndication (E\_NOT\_OK)

PduR\_SomeIpTpStartOfReception()

LdCom\_CopyRxData()

LdCom\_StartOfReception()

LdCom\_CopyRxData()

LdCom\_RxIndication()

**Figure 9.1: Reception of SOME/IP segments**

Sequence 9.2 depicts a sequence where the call to PduR\_SomeIpTpTransmit() for the first segment according to SWS\_SomeIpTp\_00017 is deferred to the SomeIpTp\_

45 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

<span id="page-44-1"></span>**9.1 Reception**

- 

- 


-

Create Header()

- 

- 

PduR\_SoAdIfTxConfirmation()

SomeIpTp\_TxConfirmation()

PduR\_SomeIpTpTxConfirmation()

PduR\_SoAdIfTriggerTransmit()

SoAd\_IfTransmit()

PduR\_SomeIpTpTransmit()

PduR\_SomeIpTpCopyTxData()

SomeIpTp\_Transmit()

SomeIpTp\_TriggerTransmit()

PduR\_SomeIpTpCopyTxData()

 


-

 -

-

-


 #

" ! -

! !

! !!

-

SW-C RTE Transformer LdCom PduR SomeIpTp SoAd

LdCom\_CopyTxData()

LdCom\_CopyTxData()

PduR\_LdComTransmit()

LdCom\_TpTxConfirmation()

**Figure 9.2: Transmission of SOME/IP segments**

46 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

loop for each segment (in SOME/IP TP Main Function)

Rte\_LdComCbkCopyTxData()

Rte\_LdComCbkCopyTxData()

LdCom\_Transmit()

transform()

Rte\_LdComCbkTpTxConfirmation()

Rte\_Send()

<span id="page-46-0"></span>**10 Configuration specification**

<span id="page-46-1"></span>**10.1 How to read this chapter**

**Module Name** SomeIpTp

**Post-Build Variant Support** true

SOME/IP TP.

SWS\_BSWGeneral.

<span id="page-46-3"></span>**10.2.1 SomeIpTp**

**Included Containers**

c

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-46-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-46-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**[ECUC\_SomeIpTp\_00001] Definition of EcucModuleDef SomeIpTp** d

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[SomeIpTpChannel](#page-49-1) 1..\* This container contains the configuration parameters of the

[SomeIpTpGeneral](#page-47-1) 1 This container contains the general configuration parameters of

47 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

<span id="page-46-4"></span>SomeIpTp channel.

the SomeIpTp module.

intend to leave Chapter [10.1](#page-46-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-56-0) specifies published information of the module SOME/IP TP.

<span id="page-46-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-12-0) and Chapter [8.](#page-34-0)

**Description** Configuration of the SomeIpTp module.

**Container Name Multiplicity Scope / Dependency**

SomeIpTpGeneral: EcucParamConfContainerDef

+container

+container

<span id="page-47-1"></span>**Figure 10.1**

**[ECUC\_SomeIpTp\_00002] Definition of EcucParamConfContainerDef SomeIpTp**

**Description** This container contains the general configuration parameters of the SomeIpTp module.

<span id="page-47-3"></span>**[ECUC\_SomeIpTp\_00004] Definition of EcucBooleanParamDef SomeIpTpDevEr-**

<span id="page-47-2"></span>5

48 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

**Description** Switches the Development Error Detection and Notification ON or OFF.

**Parameter Name Multiplicity ECUC ID**

[SomeIpTpDevErrorDetect](#page-47-2) 1 [\[ECUC\\_SomeIpTp\\_00004\]](#page-47-3) [SomeIpTpRxMainFunctionPeriod](#page-48-0) 1 [\[ECUC\\_SomeIpTp\\_00021\]](#page-48-1) [SomeIpTpTxMainFunctionPeriod](#page-48-2) 1 [\[ECUC\\_SomeIpTp\\_00005\]](#page-48-3) [SomeIpTpVersionInfoApi](#page-49-2) 1 [\[ECUC\\_SomeIpTp\\_00019\]](#page-49-3)

SomeIpTpChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SomeIpTp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSARParameterDefinition: EcucDefinitionCollection

+module

<span id="page-47-0"></span>**10.2.2 SomeIpTpGeneral**

**Container Name** SomeIpTpGeneral **Parent Container** [SomeIpTp](#page-46-4)

**Parameter Name** SomeIpTpDevErrorDetect **Parent Container** [SomeIpTpGeneral](#page-47-1)

**Multiplicity** 1

**General** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**rorDetect** d

c

4

<span id="page-48-1"></span>**[ECUC\_SomeIpTp\_00021] Definition of EcucFloatParamDef SomeIpTpRxMain**

**Description** This parameter defines the cycle time in seconds of the periodic call of the SomeIpTp\_

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-48-3"></span>**[ECUC\_SomeIpTp\_00005] Definition of EcucFloatParamDef SomeIpTpTxMain**

**Description** This parameter defines the cycle time in seconds of the periodic call of the SomeIpTp\_

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

49 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Parameter Name** SomeIpTpRxMainFunctionPeriod

**Parameter Name** SomeIpTpTxMainFunctionPeriod

<span id="page-48-2"></span>MainFunctionTx.

**Parent Container** [SomeIpTpGeneral](#page-47-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-48-0"></span>MainFunctionRx.

**Parent Container** [SomeIpTpGeneral](#page-47-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**FunctionPeriod** d

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**FunctionPeriod** d

c

c

c

<span id="page-49-3"></span>**[ECUC\_SomeIpTp\_00019] Definition of EcucBooleanParamDef SomeIpTpVer-**

**Description** Activates the SomeIpTp\_GetVersionInfo() API. TRUE: Enables the SomeIpTp\_Get

**Link time** –

**Post-build time** –

EcucParamConfContainerDef SomeIpTpDevErrorDetect:

**Pre-compile time** X All Variants

<span id="page-49-2"></span>VersionInfo() API. FALSE: SomeIpTp\_GetVersionInfo() API is not included.

EcucBooleanParamDef

min = 0 max = INF

min = 0 max = INF

+parameter

+parameter

**Figure 10.2**

**[ECUC\_SomeIpTp\_00003] Definition of EcucParamConfContainerDef SomeIpTp**

<span id="page-49-1"></span>5

50 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

**Description** This container contains the configuration parameters of the SomeIpTp channel.

+parameter

+parameter

SomeIpTpTxMainFunctionPeriod: EcucFloatParamDef

SomeIpTpRxMainFunctionPeriod: EcucFloatParamDef

SomeIpTpVersionInfoApi: EcucBooleanParamDef defaultValue = false

**sionInfoApi** d

**Parameter Name** SomeIpTpVersionInfoApi **Parent Container** [SomeIpTpGeneral](#page-47-1)

**Type** EcucBooleanParamDef

SomeIpTpGeneral:

**Multiplicity** 1

<span id="page-49-0"></span>**10.2.3 SomeIpTpChannel**

**Container Name** SomeIpTpChannel

**Parent Container** [SomeIpTp](#page-46-4)

**Post-Build Variant Multiplicity** true

**Channel** d

**Value Configuration Class**

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

N-SDU which has to be passed as one assembled RxPdu to the

N-SDU that the SomeIpTp module transmits via the SomeIpTp

4

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** SomeIpTpNPduSeparationTime

**Parent Container** [SomeIpTpChannel](#page-49-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

[SomeIpTpNPduSeparationTime](#page-50-0) 1 [\[ECUC\\_SomeIpTp\\_00006\]](#page-50-1) [SomeIpTpRxTimeoutTime](#page-51-1) 1 [\[ECUC\\_SomeIpTp\\_00023\]](#page-51-2) [SomeIpTpTxBurstSize](#page-51-3) 0..1 [\[ECUC\\_SomeIpTp\\_00024\]](#page-51-4)

[SomeIpTpRxNSdu](#page-52-1) 0..\* The following parameters needs to be configured for each

[SomeIpTpTxNSdu](#page-54-1) 0..\* The following parameters needs to be configured for each

upper layer.

<span id="page-50-0"></span>Channel.

<span id="page-50-1"></span>**[ECUC\_SomeIpTp\_00006] Definition of EcucFloatParamDef SomeIpTpNPduSep-**

**Description** Sets the duration of the minimum time in seconds the SomeIpTp module shall wait between the transmissions of N-PDUs.

51 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**arationTime** d

c

c

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-51-1"></span>when the first NPdu is received, restarted after reception of intermediate NPdus, and is stopped when the last NPdu has been received. The value shall be calculated as follows: (SomeIpTpRxTimeoutTime = SomeIpTpNPduSeparationTime + budget), where the time budget compensates intermediary hops and jitters within the ECU

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-51-2"></span>**[ECUC\_SomeIpTp\_00023] Definition of EcucFloatParamDef SomeIpTpRxTime-**

**Description** Timer to monitor the successful reception (see FO\_PRS\_SOMEIP\_00378). It is started

<span id="page-51-4"></span>**[ECUC\_SomeIpTp\_00024] Definition of EcucIntegerParamDef SomeIpTpTxBurst**

**Description** Specifies the number of segments SomeIpTp shall transmit without applying the Some

**[ECUC\_SomeIpTp\_00008] Definition of EcucParamConfContainerDef SomeIpTp**

52 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

<span id="page-51-3"></span>IpTpNPduSeparationTime.

**outTime** d

**Parameter Name** SomeIpTpRxTimeoutTime **Parent Container** [SomeIpTpChannel](#page-49-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**RxNSdu** d

**Size** d

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** SomeIpTpTxBurstSize **Parent Container** [SomeIpTpChannel](#page-49-1)

**Type** EcucIntegerParamDef **Range** 1 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** 1 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

<span id="page-51-0"></span>**10.2.4 SomeIpTpRxNSdu**

**Scope / Dependency** scope: local

**Value Configuration Class**

implementation.

**Container Name** SomeIpTpRxNSdu **Parent Container** [SomeIpTpChannel](#page-49-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Description** The following parameters needs to be configured for each N-SDU which has to be passed as one assembled RxPdu to the upper layer.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** SomeIpTpRxSduRef **Parent Container** [SomeIpTpRxNSdu](#page-52-1)

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-52-0"></span>**10.2.5 SomeIpTpRxNPdu**

**Value Configuration Class**

**Scope / Dependency**

**RxNPdu** d

[SomeIpTpRxSduRef](#page-52-2) 1 [\[ECUC\\_SomeIpTp\\_00010\]](#page-52-3)

[SomeIpTpRxNPdu](#page-53-0) 1 This container contains the configuration parameters of the

<span id="page-52-3"></span>**[ECUC\_SomeIpTp\_00010] Definition of EcucReferenceDef SomeIpTpRxSduRef** d

**Description** Reference to a Pdu in the COM-Stack that represents the assembled RxPdu which is passed via the PduR to the upper layer.

**[ECUC\_SomeIpTp\_00011] Definition of EcucParamConfContainerDef SomeIpTp**

53 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

<span id="page-52-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-52-2"></span>NPdu that is received from a lower layer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Container Name** SomeIpTpRxNPdu **Parent Container** [SomeIpTpRxNSdu](#page-52-1)

**Parameter Name** SomeIpTpRxNPduHandleId

**Parent Container** [SomeIpTpRxNPdu](#page-53-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** SomeIpTpRxNPduRef **Parent Container** [SomeIpTpRxNPdu](#page-53-0)

**Type** Reference to Pdu

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

d

**HandleId** d

<span id="page-53-0"></span>a lower layer

**Parameter Name Multiplicity ECUC ID**

<span id="page-53-1"></span>Tp\_RxIndication.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-53-4"></span>**[ECUC\_SomeIpTp\_00012] Definition of EcucReferenceDef SomeIpTpRxNPduRef**

**Description** Reference to a global Pdu that is used to harmonize HandleIDs in the COM-Stack.

<span id="page-53-3"></span>5

54 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

**Link time** X VARIANT-LINK-TIME

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

[SomeIpTpRxNPduHandleId](#page-53-1) 1 [\[ECUC\\_SomeIpTp\\_00013\]](#page-53-2) [SomeIpTpRxNPduRef](#page-53-3) 1 [\[ECUC\\_SomeIpTp\\_00012\]](#page-53-4)

**Description** This container contains the configuration parameters of the NPdu that is received from

<span id="page-53-2"></span>**[ECUC\_SomeIpTp\_00013] Definition of EcucIntegerParamDef SomeIpTpRxNPdu**

**Description** This parameter defines the handle ID that is used by the PduR when calling SomeIp

**Pre-compile time** X All Variants

4

**[ECUC\_SomeIpTp\_00009] Definition of EcucParamConfContainerDef SomeIpTp**

**Description** The following parameters needs to be configured for each N-SDU that the SomeIpTp module transmits via the SomeIpTpChannel.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** SomeIpTpTxNSduHandleId

**Parent Container** [SomeIpTpTxNSdu](#page-54-1)

**Multiplicity** 1

**Range** 0 .. 65535

[SomeIpTpTxNSduHandleId](#page-54-2) 1 [\[ECUC\\_SomeIpTp\\_00020\]](#page-54-3) [SomeIpTpTxNSduRef](#page-55-1) 1 [\[ECUC\\_SomeIpTp\\_00015\]](#page-55-2)

[SomeIpTpTxNPdu](#page-55-3) 1 This container contains the configuration parameters of the

<span id="page-54-3"></span>**[ECUC\_SomeIpTp\_00020] Definition of EcucIntegerParamDef SomeIpTpTxNSdu**

**Description** This parameter defines the handle ID of the NSdu that represents the original TxSdu

5

55 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

by PduR when calling SomeIpTp\_Transmit.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Scope / Dependency**

**TxNSdu** d

<span id="page-54-0"></span>**10.2.6 SomeIpTpTxNSdu**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**HandleId** d

**Container Name** SomeIpTpTxNSdu **Parent Container** [SomeIpTpChannel](#page-49-1)

c

**Post-build time** X VARIANT-POST-BUILD

<span id="page-54-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-54-2"></span>segmented Tx NPdus that are transmitted to a lower layer.

which is segmented and passed via the PduR to the lower layer. This handle ID is used

4

<span id="page-55-2"></span>**[ECUC\_SomeIpTp\_00015] Definition of EcucReferenceDef SomeIpTpTxNSduRef**

**Description** Reference to a global Pdu in the COM-Stack that represents the original TxSdu which is segmented and passed via the PduR to the lower layer.

**[ECUC\_SomeIpTp\_00016] Definition of EcucParamConfContainerDef SomeIpTp**

**Description** This container contains the configuration parameters of the segmented Tx NPdus that

56 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

<span id="page-55-3"></span>are transmitted to a lower layer.

[SomeIpTpTxNPduHandleId](#page-56-1) 1 [\[ECUC\\_SomeIpTp\\_00017\]](#page-56-2) [SomeIpTpTxNPduRef](#page-56-3) 1 [\[ECUC\\_SomeIpTp\\_00018\]](#page-56-4)

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

<span id="page-55-1"></span>withAuto = true

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-55-0"></span>**10.2.7 SomeIpTpTxNPdu**

**Container Name** SomeIpTpTxNPdu **Parent Container** [SomeIpTpTxNSdu](#page-54-1)

**Value Configuration Class**

**Scope / Dependency**

**TxNPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Scope / Dependency** scope: ECU

**Parameter Name** SomeIpTpTxNSduRef **Parent Container** [SomeIpTpTxNSdu](#page-54-1)

**Type** Reference to Pdu

**Value Configuration Class**

c

d

c

<span id="page-56-2"></span>**[ECUC\_SomeIpTp\_00017] Definition of EcucIntegerParamDef SomeIpTpTxNPdu**

**Description** This parameter defines the handle ID that is used by PduR when calling SomeIpTp\_

**Pre-compile time** X All Variants

c

c

d

c

**HandleId** d

**Parameter Name** SomeIpTpTxNPduHandleId

<span id="page-56-1"></span>TriggerTransmit.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-56-4"></span>**[ECUC\_SomeIpTp\_00018] Definition of EcucReferenceDef SomeIpTpTxNPduRef**

**Description** Reference to a global Pdu that is used to harmonize HandleIDs in the COM-Stack.

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

57 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

<span id="page-56-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [SomeIpTpTxNPdu](#page-55-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** SomeIpTpTxNPduRef **Parent Container** [SomeIpTpTxNPdu](#page-55-3)

**Type** Reference to Pdu

<span id="page-56-0"></span>**10.3 Published Information**

<span id="page-57-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

**AUTOSAR Release R24-11**

<span id="page-57-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-57-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-57-4"></span>**A.1.3 Deleted Specification Items in R24-11**

[SWS\_SomeIpTp\_00081]

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-57-1"></span>**A.1 Traceable item history of this document according to**

[\[ECUC\\_SomeIpTp\\_00023\]](#page-51-2) [\[SWS\\_SomeIpTp\\_00007\]](#page-17-4) [\[SWS\\_SomeIpTp\\_00030\]](#page-25-1) [\[SWS\\_SomeIpTp\\_00031\]](#page-23-3) [\[SWS\\_SomeIpTp\\_00043\]](#page-34-3) [\[SWS\\_SomeIpTp\\_00055\]](#page-38-2) [\[SWS\\_SomeIpTp\\_00057\]](#page-39-2) [\[SWS\\_SomeIpTp\\_00066\]](#page-35-2) [\[SWS\\_SomeIpTp\\_00067\]](#page-40-3) [\[SWS\\_SomeIpTp\\_00071\]](#page-23-4) [\[SWS\\_SomeIpTp\\_00072\]](#page-38-3) [\[SWS\\_SomeIpTp\\_00073\]](#page-37-2)

58 of 58 Document ID 809: AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol

[\[SWS\\_SomeIpTp\\_00074\]](#page-37-0) [\[SWS\\_SomeIpTp\\_00075\]](#page-37-1) [\[SWS\\_SomeIpTp\\_00076\]](#page-37-3)