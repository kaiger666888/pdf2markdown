• Added information about automatic

• Changed document name to include

• Clarified priority handling for contained

• Improved retransmission of PDUs

• Rework of assembly strategy of a ContainerIpdu that contains ContainedIpdus with Last-is-Best

• Shorting of IPDUs if possible

bypass for containers

(CONC 643) as draft

• Avoid possible interpretation of queue

• Clarified [IpduMRxDynamicPart](#page-77-0) lower

• Introduced BSW Distribution Concept

• Changed Document Status from Final to

• Improved the structure of the Error

handle IDs to configuration

**Document Title** Specification of I-PDU Multiplexer

**Document Change History**

"CP"

PDUs

semantic

sections

multiplicity

published

5

1 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

• Fixed error tables

• Converted to LATEX

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 182

• Introduce priority for Tx ContainedIPdus with LastIsBest collection semantics

• Limitations on Container PDU with MDT

multiple-PDU-to-Container handling as

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• updated TX-confirmation handling

• added support for MetaData

• Com-Stack API harmonization

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Added Multiple PDU to Container

[IpduMSelectorFieldLength](#page-81-0)

• No major functional change

• Editorial changes and minor corrections

Mapping

5

2 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

• Extension of

• Header File Cleanup

• introduced static

• revised error definitions

draft

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

• Revised configuration structure of

layout constraints already by the

• Few bug fixes and clarifications

• Removed chapter(s) on change

post-build configuration

• Reworked according to the new SWS BSW General, harmonization of

• Allowing reception of nothing but the

• Minor bug fixes and editorial changes

• Updated: tables for mandatory and

[\[SWS\\_IpduM\\_00143\]](#page-21-1) and [IPDUM154]

• Removed: [IPDUM013], [IPDUM030], [IPDUM050\_Conf], [IPDUM051\_Conf], [IPDUM063], [IPDUM064], [IPDUM065],

• Added: re-compile configuration variant (Chapter 10), [\[ECUC\\_IpduM\\_00162\]](#page-66-0),

[IPDUM072], [IPDUM099] and

[\[ECUC\\_IpduM\\_00163\]](#page-69-0), [ECUC\_IpudM\_00164] and [SWS\_IpduM\_00165]

[IPDUM154]

5

3 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

• Added configurable JIT-update

optional interfaces, [SWS\_IpduM\_00020], [SWS\_IpduM\_00027], [\[SWS\\_IpduM\\_00028\]](#page-44-0), [\[SWS\\_IpduM\\_00032\]](#page-45-0), [\[SWS\\_IpduM\\_00060\]](#page-48-0), [\[SWS\\_IpduM\\_00068\]](#page-21-0), [SWS\_IpduM\_00083], [\[SWS\\_IpduM\\_00104\]](#page-50-0), [\[ECUC\\_IpduM\\_00112\]](#page-78-0), [IPDUM117\_Conf],

configuration structure

• Editorial changes

documentation

static part

dynamic and static segments to enforce

4

AUTOSAR Release Management

Administration

Administration

Administration

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

4

• Converted to LATEX

activities

Administration • Fixed generated figures and captions

Technical Office

file struture

FlexRay to 254 bytes

• Harmonization of FIBEX multiplexing

and AUTOSAR multiplexing

• Legal disclaimer revised

• Many small corrections based on conformance tests and validation

• SWS improvements by AUTOSAR

• Defined maximum I-PDU size for

• Small layout adaptations made

• Sequence diagrams clarified

• Maximum IPDU size clarified

consistent with rest of stack.

• "Advice for users" revised

• Legal disclaimer revised

• "Revision Inforawion" added

• Superfluous text removed

• Document meta information extended

• Integrated into BSW Scheduler header

• Signature for [IpduM\\_Transmit](#page-46-0) made

Administration

Administration

Administration

Administration • Initial release

4 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-18-0) 19

6 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

[7.1 General](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2 I-PDU Multiplexing](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1 Definitions and Layout](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.2 General](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.3 Initialization](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.4 Transmission](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.4.1 Transmission request](#page-22-0) . . . . . . . . . . . . . . . . . . 23 [7.2.4.2 Transmission trigger](#page-22-1) . . . . . . . . . . . . . . . . . . 23 [7.2.4.3 Just-In-Time update of parts](#page-23-0) . . . . . . . . . . . . . . 24 [7.2.4.4 Transmission confirmation](#page-24-0) . . . . . . . . . . . . . . . 25 [7.2.5 Reception](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.6 Metadata handling](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3 Multiple-PDU-to-Container handling](#page-25-1) . . . . . . . . . . . . . . . . . . . . 26 [7.3.1 Dynamic Container Layout](#page-26-0) . . . . . . . . . . . . . . . . . . . 27 [7.3.2 Static Container Layout](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28 [7.3.3 Transmission](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.3.3.1 Transmission request](#page-27-2) . . . . . . . . . . . . . . . . . . 28 [7.3.3.2 Transmission trigger condition](#page-28-0) . . . . . . . . . . . . . 29 [7.3.3.3 Assembly of Container PDUs](#page-29-0) . . . . . . . . . . . . . 30 [7.3.3.4 Transmission confirmation](#page-31-0) . . . . . . . . . . . . . . . 32 [7.3.3.5 Queueing](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . 32

[5.1 AUTOSAR OS](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 RTE \(BSW Scheduler\)](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.3 PDU Router](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.4 COM](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.5 File structure](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.5.1 Code file structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Applicability to safety related environments](#page-11-3) . . . . . . . . . . . . . . . . 12

**Contents**

[7.3.3.6 Last-is-Best collection semantics](#page-33-0) . . . . . . . . . . . 34 [7.3.4 Transmission of Dynamic Containers](#page-33-1) . . . . . . . . . . . . . 34 [7.3.4.1 Queued collection semantics](#page-34-0) . . . . . . . . . . . . . 35 [7.3.4.2 Triggered Transmission and Last-is-Best semantics](#page-34-1) . 35

[7.3.5 Transmission of Static Containers](#page-36-0) . . . . . . . . . . . . . . . 37 [7.3.6 Reception](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.3.6.1 Queueing](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.3.7 Reception of Dynamic Containers](#page-38-1) . . . . . . . . . . . . . . . 39 [7.3.8 Reception of Static Containers](#page-40-0) . . . . . . . . . . . . . . . . . 41 [7.3.9 Errorhandling](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.3.10 Metadata handling](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.4 Basic Software Distribution](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.5 Error Classification](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.5.1 Development Errors](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . 43 [7.5.2 Runtime Errors](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.5.3 Transient Faults](#page-42-3) . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.5.4 Production Errors](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.5.5 Extended Production Errors](#page-43-1) . . . . . . . . . . . . . . . . . . . 44

[8 API specification](#page-44-1) 45

[9 Sequence diagrams](#page-51-0) 52

[10 Configuration specification](#page-56-0) 57

7 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

[10.1 How to read this chapter](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [10.2 Containers and configuration parameters](#page-56-2) . . . . . . . . . . . . . . . . . 57

[9.1 Transmission of a multiplexed I-PDU and Transmit confirmation](#page-51-1) . . . . 52 [9.2 Transmission of a multiplexed I-PDU without Trigger](#page-53-0) . . . . . . . . . . . 54 [9.3 Reception of the multiplexed I-PDU](#page-53-1) . . . . . . . . . . . . . . . . . . . . 54 [9.4 Trigger Transmit](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55

[8.1 Imported types](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.2 Type definitions](#page-44-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.2.1 IpduM\\_ConfigType](#page-44-4) . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.3 Function definitions](#page-44-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.3.1 IpduM\\_Init](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.2 IpduM\\_GetVersionInfo](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.3 IpduM\\_Transmit](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.4 Callback notifications](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.4.1 IpduM\\_RxIndication](#page-46-3) . . . . . . . . . . . . . . . . . . . . . . . 47 [8.4.2 IpduM\\_TxConfirmation](#page-47-0) . . . . . . . . . . . . . . . . . . . . . 48 [8.4.3 IpduM\\_TriggerTransmit](#page-48-1) . . . . . . . . . . . . . . . . . . . . . 49 [8.5 Scheduled functions](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.6 Expected interfaces](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.6.1 Mandatory Interfaces](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . 51 [8.6.2 Optional Interfaces](#page-50-3) . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.6.3 Configurable interfaces](#page-50-4) . . . . . . . . . . . . . . . . . . . . . 51

[7.3.4.2.1 Order and re-sorting](#page-35-0) . . . . . . . . . . . . . . . 36

[10.2.1 Configuration overview](#page-57-0) . . . . . . . . . . . . . . . . . . . . . 58 [10.2.2 IpduM](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.2.3 IpduMConfig](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.2.4 IpduMGeneral](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [10.2.5 IpduMTxPathway](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . 64 [10.2.6 IpduMTxRequest](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . 66 [10.2.7 IpduMTxDynamicPart](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . 69 [10.2.8 IpduMTxDynamicSegment](#page-70-0) . . . . . . . . . . . . . . . . . . . 71 [10.2.9 IpduMTxStaticPart](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . 72 [10.2.10 IpduMTxStaticSegment](#page-73-0) . . . . . . . . . . . . . . . . . . . . . 74 [10.2.11 IpduMRxPathway](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . 75 [10.2.12 IpduMRxIndication](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . 77 [10.2.13 IpduMRxDynamicPart](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . 78 [10.2.14 IpduMRxDynamicSegment](#page-79-0) . . . . . . . . . . . . . . . . . . . 80 [10.2.15 IpduMRxStaticPart](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . 81 [10.2.16 IpduMRxStaticSegment](#page-80-1) . . . . . . . . . . . . . . . . . . . . . 81 [10.2.17 IpduMSelectorField](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . 82 [10.2.18 IpduMContainerRxPdu](#page-85-0) . . . . . . . . . . . . . . . . . . . . . 86 [10.2.19 IpduMContainedRxPdu](#page-87-0) . . . . . . . . . . . . . . . . . . . . . 88 [10.2.20 IpduMContainerTxPdu](#page-92-0) . . . . . . . . . . . . . . . . . . . . . 93 [10.2.21 IpduMContainedTxPdu](#page-96-0) . . . . . . . . . . . . . . . . . . . . . 97 [10.2.22 IpduMMainFunctionRx](#page-100-0) . . . . . . . . . . . . . . . . . . . . . 101 [10.2.23 IpduMMainFunctionTx](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . 102 [10.3 Published Information](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [10.3.1 IpduMPublishedInformation](#page-102-1) . . . . . . . . . . . . . . . . . . . 103 [10.4 Configuration Rules](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [10.4.1 Selector Field](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [10.4.2 Placement of static and dynamic parts](#page-103-2) . . . . . . . . . . . . . 104 [10.4.3 Multiple PDU to Container Mapping](#page-104-0) . . . . . . . . . . . . . . 105 [10.4.4 Priority](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106

[A History of Constraints and Specification Items](#page-106-0) 107

[B Not applicable requirements](#page-107-0) 108

8 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

[to AUTOSAR Release R23-11](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . . 107 [A.1.1 Added Specification Items in R23-11](#page-106-2) . . . . . . . . . . . . . . 107 [A.1.2 Changed Specification Items in R23-11](#page-106-3) . . . . . . . . . . . . 107 [A.1.3 Deleted Specification Items in R23-11](#page-106-4) . . . . . . . . . . . . . 107 [A.1.4 Added Constraints in R23-11](#page-106-5) . . . . . . . . . . . . . . . . . . 107 [A.1.5 Changed Constraints in R23-11](#page-106-6) . . . . . . . . . . . . . . . . 107 [A.1.6 Deleted Constraints in R23-11](#page-106-7) . . . . . . . . . . . . . . . . . 107

[A.1 Constraint and Specification Item History of this Document According](#page-106-1)

<span id="page-8-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module I-PDU Multiplexer IpduM.

the contents of the multiplexed PDUs from each other.

nication system.

the selector field.

This specification describes the functionality, APIs and the configuration of the

PDU multiplexing means using the same PCI (Protocol Control Information) of a PDU (Protocol Data Unit) with more than one unique layout of its SDU (Service Data Unit). A selector field is a piece of the SDU of the multiplexed PDU. It is used to distinguish

Multiplexing of PDUs is currently known from CAN, but is not restricted to this commu-

On sender-side, the I-PDU Multiplexer module is responsible to combine appropriate I-PDUs from COM to new, multiplexed I-PDUs and send them back to the PDU Router. On receiver-side, it is responsible to interpret the content of multiplexed I-PDUs and provide COM with its appropriate separated I-PDUs taking into account the value of

9 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

IpduM I-PDU Multiplexer

multiplexed I-PDU see IpduM I-PDU

dynamic part see [\[2\]](#page-10-4)

selector field see [\[2\]](#page-10-4) signal see [\[3\]](#page-10-5) signal group see [\[3\]](#page-10-5) static part see [\[2\]](#page-10-4)

plexer module that are not included in the [\[1,](#page-10-3) AUTOSAR glossary].

instance of an I-PDU IpduM I-PDU with one specific layout and content

Container PDU PDU containing I-PDUs and headers

Instances of a Container Instances of the same Container PDU

COM I-PDU I-PDU assembled in the COM module out of COM Signals contained I-PDU I-PDU assembled into or extracted from a Container PDU

IpduM I-PDU I-PDU assembled in the IpduM module out of two COM I-PDUs

The glossary below includes acronyms and abbreviations relevant to the I-PDU Multi-

segment The static or dynamic part may consist of more than one piece. These pieces are

**Table 2.1: Descriptions of abbreviations and acronyms used in this document**

10 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

called segments. See also Chapter [7.2.1](#page-18-3) and Figure [7.1.](#page-19-0)

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-4"></span>[2] Specification of I-PDU Multiplexer

<span id="page-10-5"></span>[3] Specification of Communication AUTOSAR\_CP\_SWS\_COM

<span id="page-10-8"></span>[6] Layered Software Architecture

<span id="page-10-9"></span>[7] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-10-12"></span>[10] Specification of PDU Router

<span id="page-10-2"></span>**3.2 Related specification**

<span id="page-10-10"></span>[8] Requirements on I-PDU Multiplexer

AUTOSAR\_CP\_SRS\_IPDUMultiplexer

<span id="page-10-11"></span>[9] Specification of Diagnostic Event Manager

General], which is also valid for I-PDU Multiplexer.

quired specification for I-PDU Multiplexer.

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

AUTOSAR\_CP\_SWS\_IPDUMultiplexer

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-10-6"></span>[4] General Specification of Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-10-3"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-7"></span>[5] Functional safety of electrical/electronic/programmable electronic safety-related systems - Part 1:General requirements (see Functional Safety and IEC 61508)

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-10-6) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

taken into account. For more details, see [\[3\]](#page-10-5) and Chapter [7.2.4.1.](#page-22-0)

<span id="page-11-3"></span>**4.3 Applicability to safety related environments**

repeating certain process steps as required in the [\[5,](#page-10-7) IEC 61508].

ensured if two or more contained PDUs have each MDT configuration.

For transmission of multiplexed I-PDUs, minimum delay time observation cannot be

For transmission of container PDUs with static layout, minimum delay time cannot be

This document has been created in absence of a safety case and a safety plan. Thus, the direct results of this document can only be used within safety relevant systems after

12 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-11-1"></span>**4.1 Limitations**

No restrictions.

<span id="page-12-0"></span>**5 Dependencies to other modules**

the modules.

AUTOSAR[\[6\]](#page-10-8); see Figure [5.1.](#page-12-3)

<span id="page-12-1"></span>**5.1 AUTOSAR OS**

<span id="page-12-2"></span>**5.2 RTE (BSW Scheduler)**

The RTE includes the BSW-Scheduler (see [\[7\]](#page-10-9)).

*[BSW\\_00429\)](#page-15-1)*

This chapter lists all the features from other modules that are used by the AUTOSAR IpduM and functionalities that are provided by AUTOSAR IpduM to other modules.

Because the IpduM module deals with PDUs that are either sourced or sunk by other modules, care must be taken that shared configuration items are consistent between

The IpduM is arranged next to the PDU Router in the layered architecture of

<span id="page-12-3"></span>**Figure 5.1: I-PDU Multiplexer in the AUTOSAR Architecture**

<span id="page-12-4"></span>**[SWS\_IpduM\_00107]** dThe IpduM shall not directly access the AUTOSAR OS.c*[\(SRS\\_-](#page-15-1)*

13 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

The IpduM module relies on the BSW-scheduler calling [IpduM\\_MainFunctionRx](#page-49-1) and [IpduM\\_MainFunctionTx](#page-49-2) at a period as configured in [IpduMMainRxTimeBase](#page-100-1)

The following summarizes the functionality IpduM needs from the PDU Router (for

The following list summarizes the functionality provided by the IpduM module for the

• indication interface for incoming I-PDUs, which are de-multiplexed and for incom-

• sending interface for to be multiplexed I-PDUs and I-PDUs, which are to be as-

The configuration of the PDU Router module (e.g. look-up tables) must be such that the I-PDUs, which belong to multiplexed I-PDUs and represent a static or a dynamic

The configuration of the PDU-Router module (e.g. look-up tables) must be such that

The configuration of the IpduM module relies on a corresponding configuration of the AUTOSAR COM module. For each multiplexed I-PDU, there need to be different I-PDUs for the static part and each layout of the dynamic part. For further information

14 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

configured in the COM module, see Chapter [7.1](#page-18-1) and especially Figure [7.1.](#page-19-0)

• I-PDUs, which consist of static and dynamic parts to be de-multiplexed

• I-PDUs, which are to be assembled into a Container PDU

• I-PDUs, which belong to multiplexed I-PDUs and represent a static or a dynamic

• sending interface for outgoing I-PDUs (Container or Multiplexed PDUs)

• indication of incoming multiplexed or contained I-PDUs

ing Container-PDUs, which are to be disassembled

part of a multiplexed I-PDU, are routed to the IpduM module.

• confirmation interface for transmitted I-PDUs

the relevant I-PDUs are routed to IpduM. These are:

or [IpduMMainTxTimeBase](#page-101-1) respectively.

• confirmation of I-PDUs which went out

sembled into a Container PDU

part of a multiplexed I-PDU

• Container PDUs to be disassembled

<span id="page-13-0"></span>**5.3 PDU Router**

PDU Router module:

<span id="page-13-1"></span>**5.4 COM**

more details see Chapter [8.6\)](#page-50-1):

The IpduM further assumes that the correct selector field values are already contained in the COM's modules I-PDU representing the dynamic parts. See also

The configuration of Container PDUs/ contained I-PDUs does not depend on the COM

15 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

This IpduM SWS does not define the code file structure completely.

[\[SWS\\_IpduM\\_00098\]](#page-20-1).

<span id="page-14-0"></span>**5.5 File structure**

<span id="page-14-1"></span>**5.5.1 Code file structure**

configuration.

<span id="page-15-0"></span>**6 Requirements Tracing**

<span id="page-15-17"></span>**[SRS\_BSW\_00003]** All software modules shall provide

standard.

<span id="page-15-13"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-15-11"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-15-9"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-15-12"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-15-15"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-15-16"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-15-7"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-15-10"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

shall be configurable

<span id="page-15-4"></span>**[SRS\_IpduM\_02801]** The size in bits of the selector field

<span id="page-15-5"></span>**[SRS\_IpduM\_02802]** The position of the selector field

<span id="page-15-19"></span>**[SRS\_IpduM\_02803]** It shall be possible not to assign a

<span id="page-15-2"></span>**[SRS\_IpduM\_02807]** The I-PDU Multiplexer module shall

<span id="page-15-3"></span>**[SRS\_IpduM\_02809]** The initial values of the static part

field values

configuration

implementation

<span id="page-15-14"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-15-8"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-15-18"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be

The following tables reference the requirements specified in [\[8\]](#page-10-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

[\[SWS\\_IpduM\\_00037\]](#page-45-3)

[\[SWS\\_IpduM\\_00028\]](#page-44-0)

[\[SWS\\_IpduM\\_00032\]](#page-45-0)

[\[SWS\\_IpduM\\_00102\]](#page-44-6)

[\[SWS\\_IpduM\\_00032\]](#page-45-0)

[\[SWS\\_IpduM\\_00084\]](#page-45-5)

[\[SWS\\_IpduM\\_00037\]](#page-45-3)

[\[SWS\\_IpduM\\_91003\]](#page-42-4)

[\[SWS\\_IpduM\\_00159\]](#page-44-7)

[\[SWS\\_IpduM\\_00173\]](#page-20-2)

[\[SWS\\_IpduM\\_00173\]](#page-20-2)

[\[SWS\\_IpduM\\_00011\]](#page-103-3)

[\[SWS\\_IpduM\\_00097\]](#page-18-4)

[\[SWS\\_IpduM\\_00067\]](#page-21-4) [\[SWS\\_IpduM\\_00068\]](#page-21-0) [\[SWS\\_IpduM\\_00098\]](#page-20-1) [\[SWS\\_IpduM\\_00143\]](#page-21-1)

[\[SWS\\_IpduM\\_00104\]](#page-50-0) [\[SWS\\_IpduM\\_00105\]](#page-50-5)

[\[SWS\\_IpduM\\_00032\]](#page-45-0) [\[SWS\\_IpduM\\_00033\]](#page-45-4)

[\[SWS\\_IpduM\\_00032\]](#page-45-0) [\[SWS\\_IpduM\\_00037\]](#page-45-3) [\[SWS\\_IpduM\\_00040\]](#page-46-4) [\[SWS\\_IpduM\\_00043\]](#page-46-5) [\[SWS\\_IpduM\\_00044\]](#page-47-1) [\[SWS\\_IpduM\\_00060\]](#page-48-0)

ment this means that this requirement is not fulfilled by this document.

version and identification information

documented according to a common

able to initialize variables and hardware in a separate initialization

Modules shall check passed API

<span id="page-15-6"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_IpduM\\_91003\]](#page-42-4)

standard return type shall be defined

Modules shall not return specific development error codes via the API

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

configuration structure as single

<span id="page-15-1"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_IpduM\\_00107\]](#page-12-4)

within the PDU shall be configurable

SDU layout to the unused selector

be designed in a way that it does not produce any additional runtime

5

16 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

shall be derived from the COM

parameters for validity

**Requirement Description Satisfied by**

[\[SWS\\_IpduM\\_00089\]](#page-48-2) [\[SWS\\_IpduM\\_00090\]](#page-48-3)

[\[SWS\\_IpduM\\_00021\]](#page-22-2) [\[SWS\\_IpduM\\_00168\]](#page-23-1)

[\[SWS\\_IpduM\\_00041\]](#page-47-2) [\[SWS\\_IpduM\\_00042\]](#page-47-3) [\[SWS\\_IpduM\\_00086\]](#page-47-4) [\[SWS\\_IpduM\\_00140\]](#page-20-3)

[\[SWS\\_IpduM\\_00087\]](#page-48-5) [\[SWS\\_IpduM\\_00088\]](#page-47-5)

[\[SWS\\_IpduM\\_00015\]](#page-21-5) [\[SWS\\_IpduM\\_00017\]](#page-22-4) [\[SWS\\_IpduM\\_00169\]](#page-23-2) [\[SWS\\_IpduM\\_00171\]](#page-24-3) [\[SWS\\_IpduM\\_00172\]](#page-24-4) [\[SWS\\_IpduM\\_00223\]](#page-23-3) [\[SWS\\_IpduM\\_00224\]](#page-103-4) [\[SWS\\_IpduM\\_00225\]](#page-25-2)

[\[SWS\\_IpduM\\_00040\]](#page-46-4) [\[SWS\\_IpduM\\_00224\]](#page-103-4)

[\[SWS\\_IpduM\\_00180\]](#page-29-1) [\[SWS\\_IpduM\\_00181\]](#page-28-1) [\[SWS\\_IpduM\\_00182\]](#page-34-3) [\[SWS\\_IpduM\\_00183\]](#page-34-4) [\[SWS\\_IpduM\\_00184\]](#page-28-2) [\[SWS\\_IpduM\\_00185\]](#page-28-3) [\[SWS\\_IpduM\\_00186\]](#page-29-2) [\[SWS\\_IpduM\\_00187\]](#page-33-2) [\[SWS\\_IpduM\\_00188\]](#page-29-3) [\[SWS\\_IpduM\\_00189\]](#page-31-2) [\[SWS\\_IpduM\\_00190\]](#page-32-0) [\[SWS\\_IpduM\\_00191\]](#page-32-1) [\[SWS\\_IpduM\\_00192\]](#page-33-3) [\[SWS\\_IpduM\\_00193\]](#page-32-2) [\[SWS\\_IpduM\\_00194\]](#page-32-3) [\[SWS\\_IpduM\\_00195\]](#page-32-4) [\[SWS\\_IpduM\\_00196\]](#page-31-3) [\[SWS\\_IpduM\\_00199\]](#page-32-5) [\[SWS\\_IpduM\\_00200\]](#page-32-6) [\[SWS\\_IpduM\\_00201\]](#page-28-4) [\[SWS\\_IpduM\\_00202\]](#page-37-1) [\[SWS\\_IpduM\\_00203\]](#page-38-2) [\[SWS\\_IpduM\\_00207\]](#page-39-0) [\[SWS\\_IpduM\\_00208\]](#page-40-2) [\[SWS\\_IpduM\\_00210\]](#page-40-3) [\[SWS\\_IpduM\\_00211\]](#page-38-3) [\[SWS\\_IpduM\\_00212\]](#page-38-4) [\[SWS\\_IpduM\\_00213\]](#page-40-4) [\[SWS\\_IpduM\\_00214\]](#page-41-2) [\[SWS\\_IpduM\\_00217\]](#page-47-6) [\[SWS\\_IpduM\\_00220\]](#page-33-4) [\[SWS\\_IpduM\\_00228\]](#page-41-3) [\[SWS\\_IpduM\\_00229\]](#page-41-4) [\[SWS\\_IpduM\\_00230\]](#page-104-1) [\[SWS\\_IpduM\\_00231\]](#page-34-5) [\[SWS\\_IpduM\\_00254\]](#page-30-0) [\[SWS\\_IpduM\\_00256\]](#page-30-1) [\[SWS\\_IpduM\\_00257\]](#page-33-5) [\[SWS\\_IpduM\\_00261\]](#page-32-7) [\[SWS\\_IpduM\\_00262\]](#page-32-8)

[\[SWS\\_IpduM\\_00209\]](#page-38-5) [\[SWS\\_IpduM\\_00219\]](#page-104-2) [\[SWS\\_IpduM\\_00221\]](#page-36-1) [\[SWS\\_IpduM\\_00222\]](#page-35-1)

[\[SWS\\_IpduM\\_00091\]](#page-48-4)

[\[SWS\\_IpduM\\_00022\]](#page-24-2)

[\[SWS\\_IpduM\\_00152\]](#page-22-3)

[\[SWS\\_IpduM\\_00226\]](#page-25-3)

[\[SWS\\_IpduM\\_00227\]](#page-25-4)

[\[SWS\\_IpduM\\_00022\]](#page-24-2)

[\[SWS\\_IpduM\\_91004\]](#page-42-5)

[\[SWS\\_IpduM\\_00260\]](#page-104-3)

[\[SWS\\_IpduM\\_00177\]](#page-27-3)

5

17 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

4

**Requirement Description Satisfied by**

IPduM on sender side

define when the combined multiplexed I-PDUs are sent to the

multiplexed I-PDUs for

from the lower layer

combine the static and the

parts of multiplexed I-PDUs to the

de-multiplexing to the IPduM after they were received from the lower

confirmations related to multiplexed I-PDUs to IPduM after receiving them

appropriate dynamic part within IPdu

the static and dynamic parts of the

static part of the multiplexed I-PDU

<span id="page-16-7"></span>**[SRS\_IpduM\_02820]** Dynamic I-PDU Mapping [\[SWS\\_IpduM\\_00175\]](#page-26-1) [\[SWS\\_IpduM\\_00179\]](#page-34-2)

triggering conditions configurable that

<span id="page-16-10"></span>**[SRS\_IpduM\_02810]** The PduR shall be configured to send

lower layer

<span id="page-16-0"></span>**[SRS\_IpduM\_02812]** The PduR shall be configured to send

<span id="page-16-4"></span>**[SRS\_IpduM\_02813]** The PduR shall be configured to send

<span id="page-16-2"></span>**[SRS\_IpduM\_02814]** The confirmation shall depend upon selector field

<span id="page-16-1"></span>**[SRS\_IpduM\_02816]** On sender side the IPduM shall

M

<span id="page-16-6"></span>**[SRS\_IpduM\_02817]** On receiver side the IPduM extracts

<span id="page-16-5"></span>**[SRS\_IpduM\_02818]** The IPduM confirms to COM the

<span id="page-16-9"></span>**[SRS\_IpduM\_02821]** The temporal order of I-PDUs shall be preserved

<span id="page-16-8"></span>**[SRS\_IpduM\_02822]** Two different Header Sizes shall be supported

multiplexed I-PDU

and the dynamic part

layer

<span id="page-16-3"></span>**[SRS\_IpduM\_02811]** There shall be three different

[\[SWS\\_IpduM\\_00178\]](#page-27-4) [\[SWS\\_IpduM\\_00248\]](#page-105-1) [\[SWS\\_IpduM\\_00249\]](#page-36-2) [\[SWS\\_IpduM\\_00258\]](#page-36-3)

[\[SWS\\_IpduM\\_00204\]](#page-39-1) [\[SWS\\_IpduM\\_00205\]](#page-38-6) [\[SWS\\_IpduM\\_00206\]](#page-39-2) [\[SWS\\_IpduM\\_00207\]](#page-39-0) [\[SWS\\_IpduM\\_00250\]](#page-38-7) [\[SWS\\_IpduM\\_00251\]](#page-39-3)

[\[SWS\\_IpduM\\_00234\]](#page-36-5) [\[SWS\\_IpduM\\_00235\]](#page-37-3) [\[SWS\\_IpduM\\_00236\]](#page-40-5) [\[SWS\\_IpduM\\_00237\]](#page-41-5) [\[SWS\\_IpduM\\_00238\]](#page-104-4) [\[SWS\\_IpduM\\_00240\]](#page-104-5) [\[SWS\\_IpduM\\_00241\]](#page-104-6) [\[SWS\\_IpduM\\_00242\]](#page-104-7) [\[SWS\\_IpduM\\_00245\]](#page-105-2) [\[SWS\\_IpduM\\_00246\]](#page-104-8)

[\[SWS\\_IpduM\\_00259\]](#page-36-4)

[\[SWS\\_IpduM\\_91004\]](#page-42-5)

4

<span id="page-17-1"></span>**[SRS\_IpduM\_02825]** Static I-PDU Mapping [\[SWS\\_IpduM\\_00232\]](#page-27-5) [\[SWS\\_IpduM\\_00233\]](#page-37-2)

**Table 6.1: RequirementsTracing**

18 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Requirement Description Satisfied by**

Container shall be dynamic

independent of the Container

<span id="page-17-0"></span>**[SRS\_IpduM\_02823]** The position of I-PDUs inside a

<span id="page-17-2"></span>**[SRS\_IpduM\_02824]** The ID used in the header shall be

<span id="page-18-0"></span>**7 Functional specification**

PDU being transferred on the bus:

is not needed.c*[\(SRS\\_IpduM\\_02807\)](#page-15-2)*

<span id="page-18-2"></span>**7.2 I-PDU Multiplexing**

<span id="page-18-3"></span>**7.2.1 Definitions and Layout**

the I-PDU is selected.

the configuration rules.

of this I-PDU; see also [\[6\]](#page-10-8).

There are two different approaches of multiplexing several I-PDUs into one resulting

I-PDU Multiplexing means using the same I-PDU ID transferred from the PDU Router to the Communication Hardware Abstraction Layer with more than one unique layout

Multiple PDU to Container Mapping means collecting several I-PDUs into one Container PDU. This Container PDU is then transferred via PduR as one (large) I-PDU. This way advantage of the larger frame sizes of newer bus systems can be taken, allowing an efficient usage of the bandwidth in combination with smaller I-PDU sizes

<span id="page-18-4"></span>**[SWS\_IpduM\_00097]** dThe IpduM shall be implemented so that no other modules depend on it and that it is be possible to build a system without the IpduM module if it

A multiplexed I-PDU consists of a static part and a dynamic part, where the static part consists of zero or more signals or signal groups. The dynamic part consists of the

The dynamic part of an I-PDU is comparable with a union of the programming language C. Depending on the value of the selector field inside the I-PDU, the actual layout of

The position of the static and the dynamic part are configurable per I-PDU. The static

Only one selector field can be defined for each multiplexed I-PDU. The value of the selector field defines how the content of the dynamic part of the I-PDU will be interpreted. The selector field has a configurable size between 1 and 16 contiguous bits and its

See Chapter [10.2.1](#page-57-0) for an overview of the IpduM configuration. Chapter [10.4](#page-103-0) defines

Multiplexing of PDUs is originally known from CAN, but it is not restricted to this communication system. The IpduM is layered next to the PDU Router above the interface layer (Communication Hardware Abstraction) in the AUTOSAR layer architecture and

19 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

selector field and one or more signals or signal groups; see Figure [7.1.](#page-19-0)

and the dynamic part can be subdivided into different segments.

position can be defined by configuration, see [\[ECUC\\_IpduM\\_00054\]](#page-81-2).

<span id="page-18-1"></span>**7.1 General**

(usually 8 bytes).

therefore this feature could be used for all bus systems, which can be handled by the

<span id="page-19-0"></span>**Figure 7.1: Possible layout of a multiplexed I-PDU with shortened static part**

20 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

PDU Router, for example FlexRay.

**Figure 7.2: Possible layout of a multiplexed I-PDU with shortened dynamic parts**

There is one COM I-PDU for the static part and one COM I-PDU for each layout of the dynamic part of one multiplexed IpduM I-PDU, so the IpduM combines at most two

<span id="page-20-1"></span>**[SWS\_IpduM\_00098]** dThe IpduM module shall not set the selector field.c*[\(SRS\\_Ip-](#page-15-3)*

The IpduM module relies on the configuration of the COM module. For each dynamic layout, an I-PDU needs to be configured in COM. Such I-PDUs already have to contain the correct selector field value. The selector field values in COM can be initialized by configuring them as signals that are initialized with an init value but are never written

<span id="page-20-2"></span>**[SWS\_IpduM\_00173]** dThe IpduM shall respect the [IpduMByteOrder](#page-76-1) when inter-

For a detailed description of the transmission and reception of a multiplexed I-PDU see

<span id="page-20-3"></span>**[SWS\_IpduM\_00140]** dIt shall be allowed to optimize the Rx- and Tx-Confirmation path from the IpduM module via the PDU Router module to the COM layer to call the COM API directly from the IpduM module without including the PDU Router. This shall be indicated by setting the published parameter [IpduMRxDirectComInvocation](#page-102-2) to

In case of the COM invocation, optimization as defined above IpduM.c needs to in-

21 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

preting the selector field value.c*[\(SRS\\_IpduM\\_02801,](#page-15-4) [SRS\\_IpduM\\_02802\)](#page-15-5)*

TRUE, see [\[ECUC\\_IpduM\\_00142\]](#page-102-3).c*[\(SRS\\_IpduM\\_02812\)](#page-16-0)*

<span id="page-20-0"></span>**7.2.2 General**

I-PDUs of COM.

after initialization.

clude Com.h.

Chapter [7.2.4](#page-21-3) and [7.2.5.](#page-24-1)

*[duM\\_02809\)](#page-15-3)*

The IpduM module provides an initialization function [IpduM\\_Init](#page-45-6) defined in [\[SWS\\_IpduM\\_00032\]](#page-45-0). This function initializes all internal global variables and the

The environment of the IpduM shall call [IpduM\\_Init](#page-45-6) before calling any other function

The implementer has to ensure that [IPDUM\\_E\\_UNINIT](#page-42-6) is returned in development mode in case an API function (except [IpduM\\_MainFunctionTx](#page-49-2), [IpduM\\_MainFunc](#page-49-1)[tionRx](#page-49-1) and [IpduM\\_GetVersionInfo](#page-45-7)) is called before the module is initialized.

For the I-PDU data transmission pathway through the IpduM module, a buffer is allocated inside the IpduM module. This buffer needs to be initialized because it might be transmitted before it has been fully populated with data by the COM module. The initialization data of this buffer is derived from the initial values of the COM module's

<span id="page-21-4"></span>1. **[SWS\_IpduM\_00067]** dThe IpduM shall initialize its internal transmit buffers with the configured pattern [IpduMIPduUnusedAreasDefault](#page-66-1).c*[\(SRS\\_IpduM\\_-](#page-15-3)*

<span id="page-21-0"></span>2. **[SWS\_IpduM\_00068]** dThe initial signal values of the initial dynamic part shall be set according to initial values of the referenced COM I-PDU ([IpduMInitialDy](#page-67-0)[namicPart](#page-67-0) -> [IpduMTxDynamicPart](#page-68-1) -> [IpduMTxDynamicPduRef](#page-70-1)).c*[\(SRS\\_-](#page-15-3)*

3. **[SWS\_IpduM\_00143]** dThe initial signal values of the static part shall be set according to the intial values of the referenced COM I-PDU ([IpduMTxStaticPart](#page-71-1)

The selector field is contained within one segment of the intial dynamic part and there-

For optimization, the initial bit pattern for the buffer can be worked out at configuration-

Inside COM, there are separated I-PDUs for the static part and one for each dynamic

The static part and the dynamic parts are treated in COM as separate I-PDUs with their

<span id="page-21-5"></span>**[SWS\_IpduM\_00015]** dFor a multiplexed I-PDU IpduM shall merge the corresponding two COM I-PDUs representing the associated static part and the last received dynamic part into one single IpduM I-PDU with a new unique I-PDU ID. IpduM shall send out

22 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

this new IpduM I-PDU to the PDU Router module.c*[\(SRS\\_IpduM\\_02816\)](#page-16-1)*

-> [IpduMTxStaticPduRef](#page-72-0)).c*[\(SRS\\_IpduM\\_02809\)](#page-15-3)*

buffers of the IpduM I-PDUs. For more details, see Chapter [8.3.1.](#page-45-1)

<span id="page-21-2"></span>**7.2.3 Initialization**

of the IpduM module.

configuration as follows:

<span id="page-21-1"></span>*[IpduM\\_02809\)](#page-15-3)*

fore is initialized implicitly.

<span id="page-21-3"></span>**7.2.4 Transmission**

own I-PDU IDs.

part of a multiplexed I-PDU.

time and then copied at run-time.

*[02809\)](#page-15-3)*

See also [Figure](#page-12-3) [5.1.](#page-12-3)

layer.

module.

between two transmissions.

trigger conditions/modes:

• receiving a static part

• receiving a dynamic part

• receiving a static or a dynamic part

<span id="page-22-1"></span>**7.2.4.2 Transmission trigger**

<span id="page-22-0"></span>**7.2.4.1 Transmission request**

[\[ECUC\\_IpduM\\_00125\]](#page-67-1).c*[\(SRS\\_IpduM\\_02816\)](#page-16-1)*

belonging to the same IpduM I-PDU.c*[\(SRS\\_IpduM\\_02814\)](#page-16-2)*

For details about the trigger of the transmission, see Chapter [7.2.4.2.](#page-22-1)

able to initiate the transmission of an I-PDU; see [\[SWS\\_IpduM\\_00043\]](#page-46-5).

All control functionalities like deadline monitoring of the COM I-PDUs and update-bit evaluation are out of the scope of the IpduM and have to be done by the COM layer. For details about the timing-behavior of the new combined I-PDU see Chapter [7.2.4.2.](#page-22-1)

The IpduM module provides an [IpduM\\_Transmit](#page-46-0) function so that the PDU Router is

<span id="page-22-4"></span>**[SWS\_IpduM\_00017]** dThe function [IpduM\\_Transmit](#page-46-0) shall assemble the multiplexed I-PDU, using the related static and dynamic part, and transmit it according to the trigger conditions/ modes as defined in [\[SWS\\_IpduM\\_00021\]](#page-22-2) and

As defined in Chapter [7.2.3,](#page-21-2) each outgoing I-PDU has an initial value so that, should an I-PDU be transmitted by the IpduM module before both static and dynamic parts have been sent from COM to the IpduM, a value defined by the configuration is transmitted.

<span id="page-22-3"></span>**[SWS\_IpduM\_00152]** dAs long as no transmission confirmation for the IpduM I-PDU is received (regardless of the result), the function [IpduM\\_Transmit](#page-46-0) shall return E\_- NOT\_OK for any new transmission request from the upper layer with a COM I-PDU

The IpduM module relies here on a configured transmission configuration in the lower

In case a multiplexed I-PDU is only triggered for sending by either updating the dynamic or static part, the non-triggering part might be overwritten if updated multiple times

The IpduM module receives the static and the dynamic part of a multiplexed I-PDU by separated two transmission requests as two single COM I-PDUs from the PDU Router

<span id="page-22-2"></span>**[SWS\_IpduM\_00021]** dThe IpduM module shall be configurable to send a transmission request for the new multiplexed I-PDU to the PDU Router because of the following

23 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

• does not trigger transmission because of receiving anything of this I-PDU ([Ip-](#page-67-2)

The four trigger conditions/ modes defined by [\[SWS\\_IpduM\\_00021\]](#page-22-2) allow controlling the transmission mode of the new assembled I-PDU by the transmission modes of the

Not all of four trigger conditions/ modes defined by [\[SWS\\_IpduM\\_00021\]](#page-22-2) guarantee the minimum delay time between consecutive transmissions of different instances of multiplexed I-PDUs, because if the transmission is triggered by static and dynamic part or only by the dynamic part, COM does not take care for the minimum delay time. COM treats the static part and the different dynamic parts as unrelated stand-alone I-PDUs.

The configuration "does not trigger transmission because of receiving anything" is needed if an I-PDU is only sent out because of a TriggerTransmit of a lower layer. With the API [IpduM\\_TriggerTransmit](#page-48-6) it is possible for lower layers to trigger a send out

In case the [IpduMTxTriggerMode](#page-67-2) is None and the lower layer triggers the transmission via [IpduM\\_TriggerTransmit](#page-48-6), the [IpduMTxConfirmationPduId](#page-66-2) needs to be configured since this ID is also used for resolving the I-PDU in case of [IpduM\\_-](#page-48-6)

Sometimes it may be unwanted that the IpduM module not just sends out the locally stored parts, since these parts may contain outdated information e.g. update-bits. Therefore, the IpduM supports a per part configurable just-in-time update mechanism.

<span id="page-23-1"></span>**[SWS\_IpduM\_00168]** dIn case the transmission of a multiplexed I-PDU is triggered by the update of one part and [IpduMJitUpdate](#page-69-1) is configured to true for the second part, the IpduM module shall update the second part via PduR\_IpduMTriggerTransmit before the multiplexed I-PDU is sent out via PduR\_IpduMTransmit.c*[\(SRS\\_IpduM\\_-](#page-16-3)*

<span id="page-23-2"></span>**[SWS\_IpduM\_00169]** dIn case the contents of a multiplexed I-PDU is requested via [IpduM\\_TriggerTransmit](#page-48-6), the IpduM module shall update all parts which have [Ip](#page-69-1)[duMJitUpdate](#page-69-1) configured to true before returning the contents of the multiplexed

<span id="page-23-3"></span>**[SWS\_IpduM\_00223]** dIn case the IpduM shall update the dynamic part just-in-time, the latest dynamic part sent by the upper layer shall be updated or the dynamic part referenced by [IpduMInitialDynamicPart](#page-67-0) if no dynamic part was sent before.c

24 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

[duMTxTriggerMode](#page-67-2) None) in case of TriggerTransmit

single I-PDUs sent by COM, see also [\[3\]](#page-10-5).

[TriggerTransmit](#page-48-6), see also [\[ECUC\\_IpduM\\_00158\]](#page-66-3).

<span id="page-23-0"></span>**7.2.4.3 Just-In-Time update of parts**

I-PDU.c*[\(SRS\\_IpduM\\_02816\)](#page-16-1)*

*[\(SRS\\_IpduM\\_02816\)](#page-16-1)*

of an I-PDU.

*[02811\)](#page-16-3)*

For configuration, see [\[ECUC\\_IpduM\\_00052\]](#page-65-1).c*[\(SRS\\_IpduM\\_02811\)](#page-16-3)*

<span id="page-24-3"></span>**[SWS\_IpduM\_00171]** dIn case the transmission of a multiplexed I-PDU is triggered by the update of one part and [IpduMJitUpdate](#page-69-1) is configured to true for the second part, the multiplexed I-PDU shall not be send if the JIT-update request via

<span id="page-24-4"></span>**[SWS\_IpduM\_00172]** dIn case the contents of a multiplexed I-PDU is requested via [IpduM\\_TriggerTransmit](#page-48-6) and [IpduMJitUpdate](#page-69-1) is configured to true for any multiplexed part, [IpduM\\_TriggerTransmit](#page-48-6) shall return E\_NOT\_OK if any of the JITupdate requests via PduR\_IpduMTriggerTransmit return E\_NOT\_OK.c*[\(SRS\\_Ip-](#page-16-1)*

Transmission confirmations are given to the IpduM module by the PDU Router accord-

<span id="page-24-2"></span>**[SWS\_IpduM\_00022]** dIf the IpduM receives a TxConfirmation for a specific IpduM I-PDU, it shall translate this confirmation into the corresponding confirmations for the COM I-PDUs, which were contained in the last sent out multiplexed IpduM I-PDU.c

Depending on the configuration of [IpduMTxDynamicConfirmation](#page-69-2) and [Ip](#page-72-1)[duMTxStaticConfirmation](#page-72-1), the IpduM will pass zero, one or two confirmations towards COM for one send request. The number of confirmations given to the upper

• If neither [IpduMTxDynamicConfirmation](#page-69-2) nor [IpduMTxStaticConfirma](#page-72-1)[tion](#page-72-1) for the corresponding [IpduMTxRequest](#page-65-2) is configured to true, no COM

• If [IpduMTxStaticConfirmation](#page-72-1) is configured to true but and [IpduMTxDy](#page-69-2)[namicConfirmation](#page-69-2) is configured to false (or vice versa), then only one COM

• If both [IpduMTxStaticConfirmation](#page-72-1) and [IpduMTxDynamicConfirma](#page-69-2)[tion](#page-69-2) is configured to true, then two COM confirmations are generated; to the I-PDU representing the static part and the I-PDU representing the dynamic part.

In case two transmission confirmatios are generated, they are obviously equal, since

Every I-PDU which is received by the Communication Hardware Abstraction (CAN Interface, Lin Interface, FlexRay Interface) is given to the PDU Router. The PDU Router

25 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

they are derived from the same I-PDUM transmission confirmation.

PduR\_IpduMTriggerTransmit returns E\_NOT\_OK.c*[\(SRS\\_IpduM\\_02816\)](#page-16-1)*

*[duM\\_02816\)](#page-16-1)*

Examples:

<span id="page-24-1"></span>**7.2.5 Reception**

<span id="page-24-0"></span>**7.2.4.4 Transmission confirmation**

*[\(SRS\\_IpduM\\_02813,](#page-16-4) [SRS\\_IpduM\\_02818\)](#page-16-5)*

confirmation is generated.

confirmation is generated.

ing to the configuration of the I-PDUs in the PDU Router.

layer does not depend on the [IpduMTxTriggerMode](#page-67-2).

routes multiplexed I-PDUs to the IpduM module. The IpduM module separately routes

It is known at configuration-time which incoming I-PDU IDs correspond to multiplexed I-PDUs with a static part configured. The I-PDU ID is all that is necessary to work out

There are no requirements to handle or notify wrongly configured parts. Hence, if the received I-PDU contains segments not configured for reception on this ECU, they will be ignored silently. Furthermore, if an I-PDU is configured with a PduLength of 0, it will

This situation might occur in a gateway setting, if a multiplexed I-PDU is always routed onto another bus by the PDU Router, but contains a signal in one dynamic part that must be passed to the application. In this case, the multiplexed PDU would have to be

The requirements of this section only apply if [IpduMMetaDataSupport](#page-62-0) is configured

<span id="page-25-2"></span>**[SWS\_IpduM\_00225]** dIf [IpduMTxTriggerMode](#page-67-2) is configured to a different value than [NONE](#page-67-3), the IpduM shall use the MetaData of the triggering part for sending of

<span id="page-25-3"></span>**[SWS\_IpduM\_00226]** dIf [IpduMTxTriggerMode](#page-67-2) is configured to [NONE](#page-67-3), the IpduM shall use the MetaData of the last updated part for sending of the multiplexed I-PDU.c

<span id="page-25-4"></span>**[SWS\_IpduM\_00227]** dOn receiver side the IpduM shall forward the received Meta-

IpduM supports a mapping of several I-PDUs to one Container PDU. Both contained and Container PDUs are *regular* PDUs from PduR's point of view. The Container layout can either be dynamically defined using headers in front of the contained I-PDUs or

IpduM relies on PduR beeing configured to forward send-PDUs mapped to a Container-

26 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

statically without headers but defined static positions for contained I-PDUs.

the static and dynamic parts of the multiplexed I-PDU to their destinations.

also be ignored silently, since no meaningful processing can be configured.

if there is a static part present.

routed to the IpduM as well.

<span id="page-25-0"></span>**7.2.6 Metadata handling**

*[\(SRS\\_IpduM\\_02816\)](#page-16-1)*

the multiplexed I-PDU.c*[\(SRS\\_IpduM\\_02816\)](#page-16-1)*

Data along with all demultiplexed parts.c*[\(SRS\\_IpduM\\_02817\)](#page-16-6)*

<span id="page-25-1"></span>**7.3 Multiple-PDU-to-Container handling**

PDU and received Container-PDUs to IpduM.

to true.

<span id="page-26-0"></span>**7.3.1 Dynamic Container Layout**

See also Figure [7.3.](#page-26-2)

before) contained I-PDUs.

Container PDU.

of the Container PDU (PDULength of ECUC-PDU).

based on the configured priority.

[IpduMContainerHeaderSize](#page-85-1)):

Container PDU is not supported.

<span id="page-26-2"></span>**Figure 7.3: Layout of a dynamic Container**

<span id="page-26-1"></span>**[SWS\_IpduM\_00175]**{DRAFT} dInside a dynamic Container PDU IpduM shall place the header of a contained I-PDU in front of the contained I-PDU.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

For dynamic Container PDUs, there is no configuration of the positions of contained I-PDUs inside the Container PDU, thus the position of an arbitrary contained I-PDU is determined by the length of payload (DLC) and headers of the preceding (added

The number of I-PDUs contained in a Container PDU is limited by the maximum size

The following approaches regarding the order inside the Container I-PDU are possible:

• retained order (see [\[SWS\\_IpduM\\_00179\]](#page-34-2) and [\[SWS\\_IpduM\\_00209\]](#page-38-5)): the order of the contained I-PDUs inside the Container PDU will be retained. This way all contained I-PDUs are extracted in the same order as they have been put into the

• order by priority: the order of the contained I-PDUs inside the Container PDU is

The IpduM supports two different header sizes for dynamic Container PDUs (see

The header sizes are configured per Container PDU via [IpduMContainerHeader-](#page-85-1)[Size](#page-85-1). Thus, it is valid for the whole Container PDU. Mixing of header sizes inside one

27 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

• [IPDUM\\_HEADERTYPE\\_SHORT](#page-92-1) with 24 bit ID and 8 bit length

• [IPDUM\\_HEADERTYPE\\_LONG](#page-92-2) with 32 bit ID and 32 bit length

<span id="page-27-3"></span>**[SWS\_IpduM\_00177]** dEach I-PDU header shall consist of ID field and length field in

<span id="page-27-4"></span>**[SWS\_IpduM\_00178]**{DRAFT} dPlacing of headers and payloads of contained I-PDUs inside a dynamic Container PDU shall be contiguous without any gap.c*[\(SRS\\_IpduM\\_-](#page-17-0)*

Rationale: This allows iterating over a Container PDU by considering the header size

This has to be ensured by the implementation of the container collection algorithm, since contained I-PDUs have no dedicated (configured) position inside a Container

To enable the static container layout, the [IpduMContainerHeaderSize](#page-92-3) of the Con-

<span id="page-27-5"></span>**[SWS\_IpduM\_00232]**{DRAFT} dIf the [IpduMContainerHeaderSize](#page-92-3) is set to [IP-](#page-92-4)[DUM\\_HEADERTYPE\\_NONE](#page-92-4), the IpduM module shall statically place the contained I-PDUs within the Container PDU according to their configured [IpduMContainedP-](#page-96-1)

For the Static Container Layout only contained I-PDUs with [IpduMContainedTx-](#page-97-0)[PduCollectionSemantics](#page-97-0) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-97-1) is supported

The requirements within this section and its subsections apply to the transmission of

IpduM collect transmission requests for contained I-PDUs from the upper layers per Container PDU. Along with a transmission erquest the IpduM has to provide a buffer

• In case the Container PDU has [IpduMContainedTxPduCollectionSeman](#page-97-0)[tics](#page-97-0) set to [IPDUM\\_COLLECT\\_QUEUED](#page-97-3), the IpduM store the cerresponding con-

• In case the Container PDU has [IpduMContainedTxPduCollectionSeman](#page-97-0)[tics](#page-97-0) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-97-1), the IpduM has to store transmission requests. If a Container PDU is transmitted, the IpduM fetching the data

28 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

for the corresponding contained I-PDUs based on the configuration:

tainer PDU has to be configured to [IPDUM\\_HEADERTYPE\\_NONE](#page-92-4).

the byte order determined by [IpduMHeaderByteOrder](#page-61-0).c*[\(SRS\\_IpduM\\_02822\)](#page-16-8)*

*[02823\)](#page-17-0)*

PDU.

and payload lengths (DLC from header).

<span id="page-27-0"></span>**7.3.2 Static Container Layout**

[duOffset](#page-96-1).c*[\(SRS\\_IpduM\\_02825\)](#page-17-1)*

Dynamic Containers and Static Containers.

(see [\[ECUC\\_IpduM\\_00198\]](#page-97-2)).

<span id="page-27-2"></span>**7.3.3.1 Transmission request**

tained I-PDU internally.

<span id="page-27-1"></span>**7.3.3 Transmission**

of the contained I-PDUs according to the transmission requests from the I-PDU

Independent of the buffer strategy, if a transmission request for a Contained I-PDU is indicated, the specification use the term that a "transmission request of a contained

The trigger condition for a transmission of a Container PDU is influenced by several

<span id="page-28-1"></span>**[SWS\_IpduM\_00181]** dWhen assigning a transmission request of a contained I-PDU to a Container PDU which has not been triggered yet, and if [IpduMContainedTxP](#page-99-0)[duTrigger](#page-99-0) is set to [IPDUM\\_TRIGGER\\_ALWAYS](#page-99-1), the Container PDU shall be triggered

<span id="page-28-4"></span>**[SWS\_IpduM\_00201]** dWhen assigning a transmission request of a contained I-PDU to a Container PDU with the parameter [IpduMContainerTxFirstContainedP](#page-93-0)[duTrigger](#page-93-0) set to TRUE, the Container PDU shall be queued for transmission.c

<span id="page-28-2"></span>**[SWS\_IpduM\_00184]** dWhen assigning the first transmission request of a contained I-PDU to a Container PDU and either [IpduMContainerTxSendTimeout](#page-93-1) of the Container PDU or [IpduMContainedTxPduSendTimeout](#page-98-0) of the contained I-PDU is configured greater than zero, the IpduM module shall start the transmission timer of the Container PDU. The timer shall be initialized with the smaller non zero value of [IpduM-](#page-93-1)[ContainerTxSendTimeout](#page-93-1) and [IpduMContainedTxPduSendTimeout](#page-98-0).c*[\(SRS\\_-](#page-16-7)*

<span id="page-28-3"></span>**[SWS\_IpduM\_00185]** dWhen a transmission request of a contained I-PDU is assigned to a Container PDU, the transmission timer of the Container PDU shall be updated with the contained I-PDU's timeout ([IpduMContainedTxPduSendTimeout](#page-98-0)) if it is less

29 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

Rationale: This way a transmission is requested for a time-triggered bus.

than the remaining time of the Container PDU.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

• [IpduMContainedTxPduTrigger](#page-99-0): [IPDUM\\_TRIGGER\\_ALWAYS](#page-99-1), [IPDUM\\_TRIG-](#page-99-2)

buffer of the corresponding upper layer.

• [IpduMContainerTxFirstContainedPduTrigger](#page-93-0)

I-PDU is assigned to a Container PDU".

<span id="page-28-0"></span>**7.3.3.2 Transmission trigger condition**

• [IpduMContainerTxSendTimeout](#page-93-1)

• [IpduMContainedTxPduSendTimeout](#page-98-0)

• [IpduMContainerTxSizeThreshold](#page-94-0)

• Exceed maximum size of the Container PDU

configurable transmission trigger:

immediately.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

*[IpduM\\_02820\)](#page-16-7)*

[GER\\_NEVER](#page-99-2)

<span id="page-29-2"></span>**[SWS\_IpduM\_00186]** dWhen the transmission timer of the Container PDU defined by [\[SWS\\_IpduM\\_00184\]](#page-28-2) has elapsed, the Container PDU shall be triggered.c*[\(SRS\\_-](#page-16-7)*

Note: If neither the [IpduMContainedTxPduSendTimeout](#page-98-0) nor the [IpduMContain](#page-93-1)[erTxSendTimeout](#page-93-1) is provided to the Container PDU and its Contained PDUs, the IpduM module will not trigger the Container PDU by the transmission timer of the Con-

<span id="page-29-1"></span>**[SWS\_IpduM\_00180]** dWhen assigning a transmission request of a contained I-PDU to a Container PDU that has not been triggered yet, and if the resulting payload of this Container PDU is bigger than [IpduMContainerTxSizeThreshold](#page-94-0), then the

Note: The transmission trigger condition if exceeding the maximum size of the Container PDU is specified in [\[SWS\\_IpduM\\_00182\]](#page-34-3), [\[SWS\\_IpduM\\_00183\]](#page-34-4) and

Please note, "assembly of a Container PDU" is a generic phrase to describe the delivery of a Container PDU to the lower layer. If queueing is used (see chapter [7.3.3.5\)](#page-31-1), then the phrase denote to fetch an instance of a Container PDU from the internal queue. If last is best collection semantic is used (see [7.3.3.6\)](#page-33-0), then the phrase denotes

According to the evaluated trigger conditions, a Container PDU is triggered for transmission. The transmission process depends on the configuration ([IPDUM\\_DIRECT](#page-94-1) or

• In case [IpduMContainerTxTriggerMode](#page-94-3) is set to [IPDUM\\_DIRECT](#page-94-1), the Container PDU is assembled when the trigger condition result in a transmission of

• In case [IpduMContainerTxTriggerMode](#page-94-3) is set to [IPDUM\\_TRIGGERTRANS-](#page-94-2)[MIT](#page-94-2), the Container PDU is assembled when the lower layer indicate via [Ip](#page-48-6)[duM\\_TriggerTransmit](#page-48-6) the readiness of the hardware to transmit the Con-

Independent how the Container PDU is conveyed to the transmission hardware buffer,

<span id="page-29-3"></span>**[SWS\_IpduM\_00188]** dWhen a Container PDU is triggered and [IpduMContain](#page-94-3)[erTxTriggerMode](#page-94-3) is set to [IPDUM\\_DIRECT](#page-94-1), IpduM shall assemble the Container PDU and handle the transmission process with respect to the configuration for the transmission queue (please refer to [\[SWS\\_IpduM\\_00261\]](#page-32-7) and [\[SWS\\_IpduM\\_00262\]](#page-32-8)).c

30 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

the trigger of a Container PDU result in a call of PduR\_IpduMTransmit.

tainer PDU (no timeout-based triggering for the Container PDU).

Container PDU shall be triggered.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

*[IpduM\\_02820\)](#page-16-7)*

[\[SWS\\_IpduM\\_00231\]](#page-34-5).

<span id="page-29-0"></span>**7.3.3.3 Assembly of Container PDUs**

[IPDUM\\_TRIGGERTRANSMIT](#page-94-2)):

the Container PDU.

tainer PDU.

*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

to fetch the data from the according upper layer.

<span id="page-30-0"></span>**[SWS\_IpduM\_00254]** dWhen a Container PDU is triggered and [IpduMContain](#page-94-3)[erTxTriggerMode](#page-94-3) is set to [IPDUM\\_TRIGGERTRANSMIT](#page-94-2), IpduM shall invoke PduR\_IpduMTransmit with SduDataPtr set to NULL and SduLength according

• For static Container PDUs the SduLength shall be calculated with respect to [IpduMPduUpdateBitPosition](#page-99-3) (see [\[SWS\\_IpduM\\_00241\]](#page-104-6)), [IpduMCon](#page-96-1)[tainedPduOffset](#page-96-1) (see [\[SWS\\_IpduM\\_00242\]](#page-104-7)) and length of last contained I-PDU, if having dynamic PDU length configured (see [\[SWS\\_IpduM\\_00246\]](#page-104-8)).

• For dynamic Container PDUs the SduLength shall be calculated as specified in

<span id="page-30-1"></span>**[SWS\_IpduM\_00256]** dWhen a Container PDU has been triggered and [IpduMCon](#page-94-3)[tainerTxTriggerMode](#page-94-3) is set to [IPDUM\\_TRIGGERTRANSMIT](#page-94-2), IpduM shall assemble the Container PDU in the context of the API call [IpduM\\_TriggerTransmit](#page-48-6).c*[\(SRS\\_-](#page-16-7)*

• [\[SWS\\_IpduM\\_00189\]](#page-31-2) has to be considered for the transmissionprocess

• Container PDUs with [IpduMContainerTxTriggerMode](#page-94-3) set to [IPDUM\\_-](#page-94-2) [TRIGGERTRANSMIT](#page-94-2) are assembled in the context of [IpduM\\_TriggerTrans](#page-48-6)[mit](#page-48-6). Therefore the IpduM has to consider the following points for call of

**–** The SduDataPtr has to be set to NULL, to indicate that the Container is

**–** The SduLength has to be set to the length with respect to the current available transmission requests. This is the minimum requested length to be considered by the lower layer. In the subsequential corresponding [IpduM\\_-](#page-48-6) [TriggerTransmit](#page-48-6) call, the lower layer has to provide an available buffer

length which is equal or greater than the minimum requested length.

• Container PDUs with [IpduMContainerTxTriggerMode](#page-94-3) set to [IPDUM\\_TRIG-](#page-94-2)[GERTRANSMIT](#page-94-2), transmission requests are continuously collected, even after a

**–** For contained I-PDUs where [IpduMContainedTxPduCollectionSe](#page-97-0)[mantics](#page-97-0) set to [IPDUM\\_COLLECT\\_QUEUED](#page-97-3): Contained I-PDUs could be added to Container PDUs until the Container PDU is fetched (see [\[SWS\\_IpduM\\_00194\]](#page-32-3)) or unless maximum size of the Container PDU is not

**–** For contained I-PDUs where [IpduMContainedTxPduCollectionSe](#page-97-0)[mantics](#page-97-0) is set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-97-1): transmission requests or updates of contained PDUs are considered until the Container

31 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

PDU is fetched (see [\[SWS\\_IpduM\\_00256\]](#page-30-1)).

to the following preconditions:

[\[SWS\\_IpduM\\_00187\]](#page-33-2).

PduR\_IpduMTransmit:

not assembled yet.

call of PduR\_IpduMTransmit:

exceeded.

c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

*[IpduM\\_02820\)](#page-16-7)*

Note:

**–** The calculated minimum requested SduLength of a Container PDU within the call of PduR\_IpduMTransmit (requested SduLength) could be different from the calculated SduLength of a Container PDU, when the Container PDU is assembled within the call of [IpduM\\_TriggerTransmit](#page-48-6) (actual Sd-

∗ If using [IpduMContainedTxPduCollectionSemantics](#page-97-0) set to [IP-](#page-97-3)[DUM\\_COLLECT\\_QUEUED](#page-97-3), actual SduLength could be equal or greater

∗ If using [IpduMContainedTxPduCollectionSemantics](#page-97-0) set to [IP-](#page-97-1)[DUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-97-1), actual SduLength could be equal, greater or shorter as the requested SduLength. A shorter length is possible, if a contained I-PDU with dynamic PDU length was updated to a shorter lnegth after PduR\_IpduMTransmit was called and before

the corresponding call of [IpduM\\_TriggerTransmit](#page-48-6).

<span id="page-31-2"></span>**[SWS\_IpduM\_00189]** dThe IpduM shall wait for the transmission confirmation (regardless of the result) of a Container PDU before invoking PduR\_IpduMTransmit for the

Note: The IpduM module relies here on a configured transmission confirmation for that

<span id="page-31-3"></span>**[SWS\_IpduM\_00196]** dIf the IpduM receives a transmission confirmation for a specific Container PDU, it shall translate this confirmation into the corresponding confirmations for those contained I-PDUs having [IpduMContainedTxPduConfirmation](#page-97-4) set to TRUE and were contained in the last transmission of this specific Container PDU.

This shall result in multiple TxConfirmations, if the same contained I-PDU was present more than once in this transmitted specific Container PDU.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

For contained I-PDUs where the [IpduMContainedTxPduCollectionSemantics](#page-97-0) set to [IPDUM\\_COLLECT\\_QUEUED](#page-97-3) a queueing of Container PDUs can be used (see [\[SWS\\_IpduM\\_00260\]](#page-104-3)). In this case more than one instance of a Container PDU has to be kept by the IpduM, up to [IpduMContainerQueueSize](#page-92-5) instances can be stored in addition to the current instance. The current instance is one instance of the Container PDU that currently contained I-PDUs are being added to. After this instance has either been queued or copied to the lower layer, i.e. after a TriggerTransmit or Transmit API call depending on the configuration of [IpduMContainerTxTriggerMode](#page-94-3), no more

32 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

uLength):

<span id="page-31-0"></span>**7.3.3.4 Transmission confirmation**

Container PDU in the lower layer.

<span id="page-31-1"></span>**7.3.3.5 Queueing**

as the requested SduLength.

next instance of that Container PDU.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

contained I-PDUs can be added to this instance.

Note: Queued collection semantics guarantees that every instance/value of the con-

<span id="page-32-7"></span>**[SWS\_IpduM\_00261]** dIf a PDU Container is queued for transmission, and [IpduMContainerQueueSize](#page-92-5) is not set (or set to 1), IpduM shall call

<span id="page-32-8"></span>**[SWS\_IpduM\_00262]** dIf a PDU Container is queued for transmission, and [IpduM-](#page-92-5)[ContainerQueueSize](#page-92-5) is > 1, IpduM shall store the Container PDU in a queue.c

<span id="page-32-4"></span>**[SWS\_IpduM\_00195]** dIf PduR\_IpduMTransmit has returned E\_NOT\_OK, the same transmit request shall be repeated during the next call to [IpduM\\_MainFunctionTx](#page-49-2) up to [IpduMMaxTransmitRetries](#page-61-1) times. The instance of that Container PDU is

<span id="page-32-0"></span>**[SWS\_IpduM\_00190]** dIn case the transmission confirmation for that Container PDU was received, the IpduM shall invoke PduR\_IpduMTransmit for the next oldest instance of that Container PDU during the next call to [IpduM\\_MainFunctionTx](#page-49-2) at the

<span id="page-32-1"></span>**[SWS\_IpduM\_00191]** dIn case [IpduMContainerTxTriggerMode](#page-94-3) is set to [IP-](#page-94-1)[DUM\\_DIRECT](#page-94-1), and PduR\_IpduMTransmit returns E\_OK for that Container PDU, Ip-

In this case instances of a Container-PDU can be lost, if a queue inside CanIf is used since a newer instance could overwrite a previous one. Such last-is-best behavior

<span id="page-32-5"></span>**[SWS\_IpduM\_00199]** dIf creating a new instance of a Container PDU would exceed [IpduMContainerQueueSize](#page-86-0) the oldest instance shall be discarded. If [IpduMCon](#page-86-0)[tainerQueueSize](#page-86-0) is not configured the local instance shall be discarded. In both cases [IPDUM\\_E\\_QUEUEOVFL](#page-42-7) shall be reported to [\[9,](#page-10-11) DET] via Det\_ReportRun-

<span id="page-32-6"></span>**[SWS\_IpduM\_00200]** dIf [IpduMContainerTxTriggerMode](#page-94-3) is set to [IPDUM\\_TRIG-](#page-94-2)[GERTRANSMIT](#page-94-2), a Container PDU instance shall be dropped from the queue if it is

<span id="page-32-2"></span>**[SWS\_IpduM\_00193]** dIf [IpduMContainerTxTriggerMode](#page-94-3) is set to [IPDUM\\_TRIG-](#page-94-2)[GERTRANSMIT](#page-94-2), IpduM shall keep and provide buffered data until it is fetched by a call

<span id="page-32-3"></span>**[SWS\_IpduM\_00194]** dIf [IpduMContainerTxTriggerMode](#page-94-3) is set to [IPDUM\\_TRIG-](#page-94-2)[GERTRANSMIT](#page-94-2), [IpduM\\_TriggerTransmit](#page-48-6) shall copy the oldest Container PDU instance in the queue. If the queue is empty/non-existent, the current instance of the Container PDU is copied. If the current instance of the Container PDU is empty/nonexistent as well, E\_NOT\_OK is returned by [IpduM\\_TriggerTransmit](#page-48-6).c*[\(SRS\\_Ip-](#page-16-7)*

33 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

duM shall remove that instance from the queue.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

fetched by [IpduM\\_TriggerTransmit](#page-48-6).c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

to [IpduM\\_TriggerTransmit](#page-48-6).c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

tained I-PDU is visible on the wire.

*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

See also [\[SWS\\_IpduM\\_00199\]](#page-32-5).

latest.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

might not be desired in this case.

timeError.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

*[duM\\_02820\)](#page-16-7)*

PduR\_IpduMTransmit.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

queued in the meantime.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

<span id="page-33-0"></span>**7.3.3.6 Last-is-Best collection semantics**

ported (see [\[SWS\\_IpduM\\_00260\]](#page-104-3)).

nication).

[DIRECT](#page-94-1).

Container PDU.

following points have to be considered:

<span id="page-33-1"></span>**7.3.4 Transmission of Dynamic Containers**

Container PDU.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

SduLength.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

for Dynamic Containers and do not apply to Static Containers.

For Container PDUs where the [IpduMContainedTxPduCollectionSemantics](#page-97-0) is set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-97-1) a queueing of Container PDUs is not sup-

Note: As soon as a contained I-PDU is configured to use last-is-best semantics, the

• not necessarily all instances/values of this contained I-PDU are visible on the wire. This behaviour becomes worse if using FlexRay bus systems and the application scheduling are not synchronized with the FlexRay cycle. This could impact communication where sequence counters are used (e.g. E2E protected commu-

• Extended interrupt runtime has to be considered, if e.g. CAN to CAN routing is used and the routing is performed in the context of the receive interrupt, since this would include at least reception, forwarding of a PDU and assembly of a

<span id="page-33-4"></span>**[SWS\_IpduM\_00220]** dFor contained I-PDUs, with [IpduMContainedTxPduCol](#page-97-0)[lectionSemantics](#page-97-0) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-97-1), IpduM shall use PduR\_IpduMTriggerTransmit to fetch the PDU data from its upper layer immediately before it transfers the container I-PDU to the lower layer.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

While it seems natural to use [IpduMContainedTxPduCollectionSemantics](#page-97-0) [IP-](#page-97-1)[DUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-97-1) in combination with [IpduMContainerTxTrigger-](#page-94-3)[Mode](#page-94-3) [IPDUM\\_TRIGGERTRANSMIT](#page-94-2), it may also be used in combination with [IPDUM\\_-](#page-94-1)

The requirements within this chapter and its subchapters complement the transmission

<span id="page-33-2"></span>**[SWS\_IpduM\_00187]** dIf a Container PDU is assembled (see [\[SWS\\_IpduM\\_00188\]](#page-29-3) and [\[SWS\\_IpduM\\_00256\]](#page-30-1)), IpduM shall calculate the overall size of the Container PDU. The total size builds up by the total of all payloads of the contained I-PDUs plus the total length of the corresponding headers. The result shall be the payload size of the

<span id="page-33-3"></span>**[SWS\_IpduM\_00192]** dIf a Container PDU has [IpduMContainerTxTriggerMode](#page-94-3) set to [IPDUM\\_DIRECT](#page-94-1) and this Container PDU has been assembled and is passed to PduR, the Parameter PduInfoPtr shall contain a pointer to the assembled Container PDU in SduDataPtr and the total length (according to [\[SWS\\_IpduM\\_00187\]](#page-33-2)) in

<span id="page-33-5"></span>**[SWS\_IpduM\_00257]** dIf a Container PDU has [IpduMContainerTxTriggerMode](#page-94-3) set to [IPDUM\\_TRIGGERTRANSMIT](#page-94-2) and this Container PDU has been assembled in

34 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

the context of the [IpduM\\_TriggerTransmit](#page-48-6) call, the Parameter PduInfoPtr shall be updated with the total length (according to [\[SWS\\_IpduM\\_00187\]](#page-33-2)) in SduLength.c

The order regarding the transmission request of the contained I-PDU is retained within the resulting Container PDU, if the Container PDU has [IpduMContainedTxPduCol-](#page-97-0)

Due to the following requirements IpduM will make sure that instances of a contained I-PDU (same PDU-ID) are transmitted (passed to PduR inside their Container PDUs)

<span id="page-34-2"></span>**[SWS\_IpduM\_00179]** dWhen a contained I-PDU with [IpduMContainedTxPduCol](#page-97-0)[lectionSemantics](#page-97-0) set to [IPDUM\\_COLLECT\\_QUEUED](#page-97-3) (see [\[ECUC\\_IpduM\\_00198\]](#page-97-2)) is passed to IpduM via [IpduM\\_Transmit](#page-46-0), IpduM shall identify the associated Container PDU and append the contained I-PDU to its payload even if a previous instance of the contained I-PDU is already present in that Container PDU.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

This way a Container PDU can include more than one instance of the same I-PDU. The resulting behavior is FIFO-like in order to preserve the order of I-PDU instances being transmitted. Thus, the upper layer(s) of the receiving IpduM can implement either

<span id="page-34-3"></span>**[SWS\_IpduM\_00182]** dIf a contained I-PDU has [IpduMContainedTxPduCollec](#page-97-0)[tionSemantics](#page-97-0) set to [IPDUM\\_COLLECT\\_QUEUED](#page-97-3) (see [\[ECUC\\_IpduM\\_00198\]](#page-97-2)), the [IpduMContainerTxTriggerMode](#page-94-3) is set to [IPDUM\\_DIRECT](#page-94-1) and adding this contained I-PDU would exceed the maximum size of the Container I-PDU, first the Container PDU shall be triggered. The contained I-PDU shall be added to a new instance

<span id="page-34-4"></span>**[SWS\_IpduM\_00183]** dIf a contained I-PDU has [IpduMContainedTxPduCollec](#page-97-0)[tionSemantics](#page-97-0) set to [IPDUM\\_COLLECT\\_QUEUED](#page-97-3) (see [\[ECUC\\_IpduM\\_00198\]](#page-97-2)), the [IpduMContainerTxTriggerMode](#page-94-3) is set to [IPDUM\\_TRIGGERTRANSMIT](#page-94-2) and adding this contained I-PDU would exceed maximum size of the Container PDU, first the Container PDU shall be queued. Then the contained I-PDU shall be added to a new in-

In case of contained I-PDUs with [IpduMContainedTxPduCollectionSemantics](#page-97-0) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-97-1), the IpduM collects and stores the transmis-

<span id="page-34-5"></span>**[SWS\_IpduM\_00231]** dIf a contained I-PDU has [IpduMContainedTxPduCollec](#page-97-0)[tionSemantics](#page-97-0) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-97-1), the transmission request

35 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

<span id="page-34-0"></span>**7.3.4.1 Queued collection semantics**

last-is-best or FIFO semantics.

of the Container PDU.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

sion requests for the contained I-PDUs.

stance of the Container PDU.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

<span id="page-34-1"></span>**7.3.4.2 Triggered Transmission and Last-is-Best semantics**

[lectionSemantics](#page-97-0) set to [IPDUM\\_COLLECT\\_QUEUED](#page-97-3).

in exactly the same order as they are passed to IpduM.

is updated and the total length of the payloads plus the corresponding headers of all contained I-PDUs which are requested for transmission would exceed the maximum size of the Container PDU, then the Container PDU shall be triggered.c*[\(SRS\\_IpduM\\_-](#page-16-7)*

Note: the overall size of the updated I-PDUs could fluctuate, if contained I-PDUs have dynamic size configured. Exceeding maxumum size of the Container PDU leads to trigger the Container PDU. In case the Conatiner PDU is assembled in the context of the [IpduM\\_TriggerTransmit](#page-48-6), then the length of contained I-PDU configured with dynamic length colud be updated as long as the call of the [IpduM\\_TriggerTransmit](#page-48-6)

1. If current length < updated length of the Container I-PDU with dynamic length, then may be not all contained I-PDUs could be added to the next transmission of

2. If current length > updated length of the Container I-PDU with dynamic length, then may be the primal trigger condition "exceeding the maximum size of the

In both cases, the Container PDU is assembled and transmitted with the latest available contained I-PDU with respect to maximum size of the Container I-PDU (see

<span id="page-35-1"></span>**[SWS\_IpduM\_00222]** dIf a contained I-PDU has [IpduMContainedTxPduCollec](#page-97-0)[tionSemantics](#page-97-0) [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-97-1), the Container PDU is assembled and if a PduR\_IpduMTriggerTransmit returns E\_NOT\_OK for a contained I-PDU, IpduM shall omit this contained I-PDU silently and proceed with the assembly of

Note: The associated Container PDU has be transmitted anyway without the omitted

The order regarding the transmission request of the contained I-PDU is either retained

• In case the priority for contained I-PDU (see [IpduMContainedTxPduPrior](#page-60-1)[ityHandling](#page-60-1)) is disabled, then the IpduM rotain the order of the contained I-PDUs according to the passed transmission requests for the first occurrence.

• In case the priority for contained I-PDU (see [IpduMContainedTxPduPrior](#page-60-1)[ityHandling](#page-60-1)) is enabled then the IpduM re-sort the order of the contained I-

36 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

*[02820\)](#page-16-7)*

is pending. This could lead to two scenarios:

Container PDU" is not valid anymore

the Container PDU.c*[\(SRS\\_IpduM\\_02821\)](#page-16-9)*

or re-sorted within the resulting Container PDU:

PDUs according to the configured priority.

<span id="page-35-0"></span>**7.3.4.2.1 Order and re-sorting**

the Container PDU.

[\[SWS\\_IpduM\\_00259\]](#page-36-4)).

contained I-PDU.

<span id="page-36-1"></span>**[SWS\_IpduM\_00221]** dWhen a transmission request of a contained I-PDU is assigned to a Container PDU, the contained I-PDU has [IpduMContainedTxPduCollection-](#page-97-0)[Semantics](#page-97-0) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-97-1) and [IpduMContainedTx-](#page-60-1)[PduPriorityHandling](#page-60-1) is set to FALSE, the IpduM shall retain the order in which the transmission requests are passed to IpduM. That is, the contained I-PDU of the first passed transmission request is placed at the beginning at the container and so on.If a transmission request of the same contained I-PDU is passed multiple times, the IpduM shall store it only once at the position matching its first occurrence.c*[\(SRS\\_Ip-](#page-16-9)*

Note: Multiple triggers of the same contained I-Pdu during collection of one Container PDU will result in a Container PDU which contains exactly one instance of this contained I-PDU, in case [IpduMContainedTxPduCollectionSemantics](#page-97-0) is set to [IP-](#page-97-1)

<span id="page-36-2"></span>**[SWS\_IpduM\_00249]** dWhen transmission requests of contained I-PDUs are assigned to a Container PDU, the contained I-PDUs with [IpduMContainedTxP](#page-97-0)[duCollectionSemantics](#page-97-0) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-97-1) and [IpduM-](#page-60-1)[ContainedTxPduPriorityHandling](#page-60-1) is set to TRUE, the IpduM shall collect the transmission request in respect to the [IpduMContainedTxPduPriority](#page-98-1) (highest priority first and so on). Transmission requests of contained I-PDUs with the same [IpduMContainedTxPduPriority](#page-98-1) shall be collected in the order the transmission

<span id="page-36-3"></span>**[SWS\_IpduM\_00258]** dIf a container PDU is assembled and the contained PDUs have [IpduMContainedTxPduCollectionSemantics](#page-97-0) set to [IPDUM\\_COLLECT\\_LAST\\_-](#page-97-1) [IS\\_BEST](#page-97-1), the IpduM shall place the contained I-PDUs in the container I-PDU with respect to the configuration and resulting order according to [\[SWS\\_IpduM\\_00221\]](#page-36-1) and

<span id="page-36-4"></span>**[SWS\_IpduM\_00259]** dIf a container PDU is assembled, the contained PDUs have [IpduMContainedTxPduCollectionSemantics](#page-97-0) set to [IPDUM\\_COLLECT\\_LAST\\_-](#page-97-1) [IS\\_BEST](#page-97-1) and placing a contained I-PDU would exceed maximum size of the Container PDU, the IpduM shall finish the assembly process and keep the remaining transmission

The requirements within this chapter and its subchatpers complement the transmission

<span id="page-36-5"></span>**[SWS\_IpduM\_00234]**{DRAFT} dFor Container PDUs with static container layout and [IpduMContainerTxTriggerMode](#page-94-3) is set to [IPDUM\\_DIRECT](#page-94-1), the IpduM shall trigger the Container PDU when all contained I-PDUs were updated by the upper layer.c

Since, Static Container might include not updated contained I-PDUs, there are means to detect the currentness of contained I-PDUs on receiver side. Either update-bits

37 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

*[duM\\_02821\)](#page-16-9)*

[DUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-97-1).

request occurred.c*[\(SRS\\_IpduM\\_02823\)](#page-17-0)*

[\[SWS\\_IpduM\\_00249\]](#page-36-2).c*[\(SRS\\_IpduM\\_02823\)](#page-17-0)*

<span id="page-36-0"></span>**7.3.5 Transmission of Static Containers**

*[\(SRS\\_IpduM\\_02825\)](#page-17-1)*

requests for the next transmission.c*[\(SRS\\_IpduM\\_02823\)](#page-17-0)*

for Static Containers and do not apply to Dynamic Containers.

for contained I-PDUs or an unsed area default pattern might be configured. For the

<span id="page-37-3"></span>**[SWS\_IpduM\_00235]**{DRAFT} dIn case a contained I-PDU has a configured [IpduMP](#page-99-3)[duUpdateBitPosition](#page-99-3), the IpduM shall ensure that the update bit of this contained I-PDU is set if and only if the contained I-PDU was successfully updated.c*[\(SRS\\_Ip-](#page-17-1)*

<span id="page-37-2"></span>**[SWS\_IpduM\_00233]**{DRAFT} dIn case a Static Container has a configured [Ipdu-](#page-95-0)[MUnusedAreasDefault](#page-95-0), the IpduM shall ensure that all not updated areas of the Container are set to the value of [IpduMUnusedAreasDefault](#page-95-0) before the Container

This allows the IpduM to handle contained I-PDUs with dynamic length also within static containers. However, the receiving IpduM is not able to detect if the SWC or the sending IpduM set the [IpduMUnusedAreasDefault](#page-95-0)-value. Hence, always the

It must be observed, that some bus-systems (eg. CAN-FD and FlexRay) cannot transfer PDUs of arbitrary length and might fill up the sent I-PDU to the next possible length with their own default value. Hence, the configuration of the [IpduMUnusedAreasDe-](#page-95-0)

**[SWS\_IpduM\_00253]** dWhen sending a Static Container PDU, the IPduM shall reduce the size of the Container PDU by omitting not updated data behind the last updated

Caveat: By reducing the size of a Container PDU and applying a padding by the underlying bus, it is possible that on receiver side a contained PDU with the padding pattern of th ebus is received. If this is not acceptable, it shoud be considered using update-bits for the contained PDUs or the system designer has to cope with this by other means.

There exist two possible ways how the reception of a received Container PDU can be

• accept all (only for [IPDUM\\_HEADERTYPE\\_LONG](#page-85-2) and [IPDUM\\_HEADERTYPE\\_-](#page-85-3)

<span id="page-37-1"></span>**[SWS\_IpduM\_00202]** dIf [IpduMContainerPduProcessing](#page-85-4) is set to [IPDUM\\_PRO-](#page-85-5)[CESSING\\_IMMEDIATE](#page-85-5), the processing of the received Container PDUs shall be executed in the context of [IpduM\\_RxIndication](#page-46-6). Otherwise, it is deferred to the next call to [IpduM\\_MainFunctionRx](#page-49-1). All deferred Container PDUs shall be processed in

38 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

concrete configuration and configuration rules, see Chapter [10.](#page-56-0)

complete, thus eventually filled up contained I-PDU, will be received.

[fault](#page-95-0) value and the bus-specifc padding-pattern should be aligned.

*[duM\\_02825\)](#page-17-1)*

PDU is sent.c*[\(SRS\\_IpduM\\_02825\)](#page-17-1)*

PDU and the last update bit.c*()*

<span id="page-37-0"></span>**7.3.6 Reception**

[SHORT](#page-85-3))

processed by the IpduM:

• accept configured

the order of their reception.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

<span id="page-38-2"></span>**[SWS\_IpduM\_00203]** dIf by a call of [IpduM\\_RxIndication](#page-46-6) a Container PDU is re-

<span id="page-38-6"></span>**[SWS\_IpduM\_00205]** dIf for the received Container PDU the configuration parameter [IpduMContainerRxAcceptContainedPdu](#page-86-1) is set to [IPDUM\\_ACCEPT\\_CONFIG-](#page-86-2)[URED](#page-86-2), IpduM shall expect and match only contained I-PDUs ([IpduMContainedRx-](#page-87-1)[Pdu](#page-87-1)) that reference the [IpduMContainerRxPdu](#page-85-6) in [IpduMContainedRxInCon-](#page-89-0)

Note that it is well possible to define several [IpduMContainedRxPdu](#page-87-1)s with the same [IpduMContainedRxPduLongHeaderId](#page-88-0)/[IpduMContainedRxP](#page-89-1)[duShortHeaderId](#page-89-1) as long as the [IpduMContainedRxPdu](#page-87-1)s are assigned to different [IpduMContainerRxPdu](#page-85-6)s (via [IpduMContainedRxInContainerPduRef](#page-89-0)) with each [IpduMContainerRxPdu](#page-85-6) having [IpduMContainerRxAcceptContainedPdu](#page-86-1)

<span id="page-38-7"></span>**[SWS\_IpduM\_00250]** dFor an [IpduMContainerRxPdu](#page-85-6) with[IpduMContainerRx-](#page-86-1)[AcceptContainedPdu](#page-86-1) = [IPDUM\\_ACCEPT\\_CONFIGURED](#page-86-2) and [IpduMContainer-](#page-85-1)[HeaderSize](#page-85-1) = [IPDUM\\_HEADERTYPE\\_LONG](#page-85-2) or [IPDUM\\_HEADERTYPE\\_SHORT](#page-85-3) the fol-

• [IpduMContainedRxPdu](#page-87-1)s with an [IpduMContainedRxInContainerPduRef](#page-89-0) to that specific [IpduMContainerRxPdu](#page-85-6) shall have unique [IpduMContaine](#page-88-0)[dRxPduLongHeaderId](#page-88-0) or [IpduMContainedRxPduShortHeaderId](#page-89-1), respec-

<span id="page-38-5"></span>**[SWS\_IpduM\_00209]** dEach contained I-PDU shall be notified to PduR via PduR\_IpduMRxIndication. IpduM shall indicate the contained I-PDUs in the same order as the I-PDUs are located inside the Container PDU.c*[\(SRS\\_IpduM\\_02821\)](#page-16-9)*

<span id="page-38-3"></span>**[SWS\_IpduM\_00211]** dIf a Container PDU is received and [IpduMContainer-](#page-85-4)[PduProcessing](#page-85-4) is set to [IPDUM\\_PROCESSING\\_DEFERRED](#page-85-7), the Container PDU shall

<span id="page-38-4"></span>**[SWS\_IpduM\_00212]** dIf receiving a new instance of a Container PDU would exceed [IpduMContainerQueueSize](#page-86-0) the oldest instance shall be discarded and [IPDUM\\_E\\_-](#page-42-7) [QUEUEOVFL](#page-42-7) shall be reported to [\[9,](#page-10-11) DET] via Det\_ReportRuntimeError.c*[\(SRS\\_-](#page-16-7)*

The requirements within this chapter and its subchapters complement the reception of

39 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

tively, defined in the context of that [IpduMContainerRxPdu](#page-85-6).

ceived, the contained I-PDUs shall be extracted.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

[tainerPduRef](#page-89-0).c*[\(SRS\\_IpduM\\_02824\)](#page-17-2)*

= [IPDUM\\_ACCEPT\\_CONFIGURED](#page-86-2).

lowing constraint applies:

c*[\(SRS\\_IpduM\\_02824\)](#page-17-2)*

<span id="page-38-0"></span>**7.3.6.1 Queueing**

*[IpduM\\_02820\)](#page-16-7)*

be queued.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

<span id="page-38-1"></span>**7.3.7 Reception of Dynamic Containers**

Dynamic Containers and do not apply to Static Containers.

<span id="page-39-1"></span>**[SWS\_IpduM\_00204]** dFor each contained I-PDU of a received Container PDU where the [IpduMContainerRxPdu](#page-85-6) has [IpduMContainerRxAcceptContainedPdu](#page-86-1) = [IPDUM\\_ACCEPT\\_ALL](#page-86-3) the ID from the PDU header shall be used to identify the cor-

• If the received Container PDU uses long or short header ([IpduMContainer-](#page-85-1)[HeaderSize](#page-85-1) = [IPDUM\\_HEADERTYPE\\_LONG](#page-85-2) or [IPDUM\\_HEADERTYPE\\_SHORT](#page-85-3), respectively) the ID shall be compared with the [IpduMContainedRxPduLong-](#page-88-0)[HeaderId](#page-88-0) or [IpduMContainedRxPduShortHeaderId](#page-89-1), respectively, in the set of [IpduMContainedRxPdu](#page-87-1)s which do not have an [IpduMContainedRxIn-](#page-89-0)

<span id="page-39-2"></span>**[SWS\_IpduM\_00206]** dFor a received Container PDU with [IpduMContainerRxAc](#page-86-1)[ceptContainedPdu](#page-86-1)=[IPDUM\\_ACCEPT\\_ALL](#page-86-3), IpduM shall expect and match only [Ip](#page-87-1)[duMContainedRxPdu](#page-87-1)s which do not have an [IpduMContainedRxInContainerP-](#page-89-0)

<span id="page-39-3"></span>**[SWS\_IpduM\_00251]** dAll [IpduMContainedRxPdu](#page-87-1)s with no [IpduMContainedRx-](#page-89-0)[InContainerPduRef](#page-89-0) and a defined [IpduMContainedRxPduLongHeaderId](#page-88-0) or [IpduMContainedRxPduShortHeaderId](#page-89-1), shall have a unique [IpduMContaine](#page-88-0)[dRxPduLongHeaderId](#page-88-0) or [IpduMContainedRxPduShortHeaderId](#page-89-1), respectively.c

Note that due to [\[SWS\\_IpduM\\_00206\]](#page-39-2) it is NOT allowed to define several [IpduMCon](#page-87-1)[tainedRxPdu](#page-87-1)s with the same [IpduMContainedRxPduShortHeaderId](#page-89-1) / [IpduM-](#page-88-0)[ContainedRxPduLongHeaderId](#page-88-0) and no assignment to [IpduMContainerRxPdu](#page-85-6)

Note that it is well possible to have two [IpduMContainedRxPdu](#page-87-1)s with no assignment to [IpduMContainerRxPdu](#page-85-6) (no [IpduMContainedRxInContainerPduRef](#page-89-0) defined) which have the same header id value defined, as long as one [IpduMCon](#page-87-1)[tainedRxPdu](#page-87-1) has an [IpduMContainedRxPduShortHeaderId](#page-89-1) defined and the other [IpduMContainedRxPdu](#page-87-1) has an [IpduMContainedRxPduLongHeaderId](#page-88-0) de-

Note that due to two ways how [IpduMContainedRxPdu](#page-87-1)s can interact with [IpduM-](#page-85-6)[ContainerRxPdu](#page-85-6) ([IPDUM\\_ACCEPT\\_CONFIGURED](#page-86-2) and [IPDUM\\_ACCEPT\\_ALL](#page-86-3) definition at the [IpduMContainerRxPdu](#page-85-6)) it is well possible that [IpduMContainedRxPdu](#page-87-1)s with the same [IpduMContainedRxPduShortHeaderId](#page-89-1) / [IpduMContainedRxP](#page-88-0)[duLongHeaderId](#page-88-0) exist as long as the constraints defined in [\[SWS\\_IpduM\\_00250\]](#page-38-7),

<span id="page-39-0"></span>**[SWS\_IpduM\_00207]** dIf a contained I-PDU of a received [IpduMContainerRxPdu](#page-85-6) with [IpduMContainerRxAcceptContainedPdu](#page-86-1) = [IPDUM\\_ACCEPT\\_ALL](#page-86-3) can not be matched according to [\[SWS\\_IpduM\\_00206\]](#page-39-2) then this contained I-PDU shall be dis-

40 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

(no [IpduMContainedRxInContainerPduRef](#page-89-0) defined).

carded silently.c*[\(SRS\\_IpduM\\_02820,](#page-16-7) [SRS\\_IpduM\\_02824\)](#page-17-2)*

responding contained I-PDU:

c*[\(SRS\\_IpduM\\_02824\)](#page-17-2)*

*[\(SRS\\_IpduM\\_02824\)](#page-17-2)*

fined.

[ContainerPduRef](#page-89-0) defined.

[duRef](#page-89-0) defined.c*[\(SRS\\_IpduM\\_02824\)](#page-17-2)*

[\[SWS\\_IpduM\\_00251\]](#page-39-3) are fulfilled.

<span id="page-40-2"></span>**[SWS\_IpduM\_00208]** dFor each contained I-PDU the length given in its header shall

<span id="page-40-3"></span>**[SWS\_IpduM\_00210]** dWhen processing a received Container PDU and detecting a header containing the ID 0 the processing for this Container PDU shall be stopped and

Rationale: A header ID of 0 means that Container PDU has been filled with padding

[\[SWS\\_IpduM\\_00210\]](#page-40-3) does not mean that always a 0 has to be expected at the end of

The requirements within this chapter and its subchatpers complement the reception of

In order for the receiving IpduM module to be able to determine which of the PDUs in a received Static Container have actually been updated on the transmitter side, additional update information, so called PDU update bits within the Container Pdu, can be

<span id="page-40-5"></span>**[SWS\_IpduM\_00236]**{DRAFT} dIn case a received contained I-PDU has a configured update bit, the IpduM module shall only process and indicate it to the upper layer if its

The above requirement results in silently ignoring contained I-PDUs with configured

With respect to [\[SWS\\_IpduM\\_00236\]](#page-40-5) expected contained I-PDUs without a configured update-bit are always processed and indicated to the upper layer. They are assumed

There are bus systems where it is not possible to set an arbitrary size for the transmitted L-PDU (e.g. CanFD). The valid payload length of a Container PDU can be derived from the contained headers. Therefore, the difference to the actual length of the Container

Assumption is that underlying bus modules are configured such that the padded values

<span id="page-40-4"></span>**[SWS\_IpduM\_00213]** dWhen processing a received Container PDU and detecting a header where the payload length exceeds the remaining bytes of the container the processing for this Container PDU shall be stopped and the remaining bytes shall be

41 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

be used as the length of the corresponding I-PDU.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

the remaining bytes shall be ignored.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

Static Containers and do not apply to Dynamic Containers.

configured per contained I-PDU (see [\[ECUC\\_IpduM\\_00207\]](#page-89-2)).

received update-bit is set.c*[\(SRS\\_IpduM\\_02825\)](#page-17-1)*

but not set update bits.

<span id="page-40-1"></span>**7.3.9 Errorhandling**

PDU can be considered padding.

do not build up a valid header.

allways valid.

bytes and no further data is contained.

<span id="page-40-0"></span>**7.3.8 Reception of Static Containers**

the payload.

ignored. Furthermore, [IPDUM\\_E\\_HEADER](#page-42-8) shall be reported to [\[9,](#page-10-11) DET] via Det\_-

A header with a payload length greater than the remaining byte is invalid. No further

<span id="page-41-2"></span>**[SWS\_IpduM\_00214]** dIf the remaining bytes in a Container PDU are less than the configured [IpduMContainerHeaderSize](#page-92-3) the remaining bytes shall be ignored.c

<span id="page-41-5"></span>**[SWS\_IpduM\_00237]**{DRAFT} dWhen processing a received Container PDU with [Ip](#page-92-3)[duMContainerHeaderSize](#page-92-3) set to [IPDUM\\_HEADERTYPE\\_NONE](#page-85-8), the IpduM shall ignore all contained PDUs that are according to their configuration not or not completely contained in the received Container PDU. Such contained I-PDUs shall not be indicated to the upper layer. If Development Error Detection is configured ([IpduMDevErrorDe](#page-61-2)[tect](#page-61-2)) [IPDUM\\_E\\_CONTAINER](#page-42-9) shall be reported to [\[9,](#page-10-11) DET] via Det\_ReportError.c

The requirements of this section only apply if [IpduMMetaDataSupport](#page-62-0) is configured

<span id="page-41-3"></span>**[SWS\_IpduM\_00228]** dIn case a Container PDU supports MetaData, the IpduM shall use the MetaData last collected from the contained I-PDUs when sending the Con-

<span id="page-41-4"></span>**[SWS\_IpduM\_00229]** dIn case the IpduM receives a Container PDU with MetaData, the IpduM shall forward the MetaData of the Container PDU along with all contained

The IpduM does not rearrange MetaData. Thus, it only supports contained I-PDUs assigned to the same Container PDUs, which have no MetaData or have the same

In order to provide a load distribution amongst different partitions (cores), the different parts of the Com-Stack shall be allocated to the different partitions. Hereby it shall be supported that such a partitioning happens on a per-network-type basis, i.e., the FlexRay, CAN, and Ethernet part of the Com-Stack shall be locatable onto different

In order to support such a flexible allocation with reducing the amount of cross-partition communication (and thus (potentially blocking) synchronization) the main threads of execution in the IpduM module (namely the respective MainFunctions) can be split into different MainFunctions (at least one per partition). This way the flow of reception

42 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

ReportRuntimeError.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

header is to be expected behind it.

*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

*[\(SRS\\_IpduM\\_02825\)](#page-17-1)*

to true.

<span id="page-41-0"></span>**7.3.10 Metadata handling**

tainer PDU.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

I-PDU that support MetaData.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

MetaDataType, see [\[SWS\\_IpduM\\_00230\]](#page-104-1).

<span id="page-41-1"></span>**7.4 Basic Software Distribution**

distinct partitions (cores).

/ transmission stays within the scope of a single network (and thus within a single partition) and therefore does not require special multi- partition capable communication

In order to manage different timing requirements each MainFunction instance defines

**[SWS\_IpduM\_00252]**{DRAFT} dIpduM Container Pdus shall be processed within the MainFunction, which is referenced by the Container Pdu configuration parameters (i.e.

<span id="page-42-4"></span>**[SWS\_IpduM\_91003] Definiton of development errors in module IpduM** d

Invalid configuration set selection IPDUM\_E\_INIT\_FAILED 0x21

<span id="page-42-5"></span>**[SWS\_IpduM\_91004] Definiton of runtime errors in module IpduM** d

*Type of error Related error code Error value* Erroneous header detected IPDUM\_E\_HEADER 0x30 Container Queue overflow IPDUM\_E\_QUEUEOVFL 0x31 Partly or erroneous container received IPDUM\_E\_CONTAINER 0x32

43 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

*Type of error Related error code Error value* API service called with wrong parameter IPDUM\_E\_PARAM 0x10 NULL pointer checking IPDUM\_E\_PARAM\_POINTER 0x11

<span id="page-42-11"></span><span id="page-42-10"></span><span id="page-42-9"></span><span id="page-42-8"></span><span id="page-42-7"></span><span id="page-42-6"></span>IPDUM\_E\_UNINIT 0x20

[IpduMContainerRxPdu](#page-85-6) and [IpduMContainerTxPdu](#page-92-6)).c*()*

and synchronization primitives.

<span id="page-42-0"></span>**7.5 Error Classification**

API service (except IpduM\_MainFunctionTx,Ipdu M\_MainFunctionRx and IpduM\_GetVersionInfo)

c*[\(SRS\\_BSW\\_00337,](#page-15-6) [SRS\\_BSW\\_00414\)](#page-15-7)*

c*[\(SRS\\_IpduM\\_02820,](#page-16-7) [SRS\\_IpduM\\_02825\)](#page-17-1)*

used without module initialization

<span id="page-42-2"></span>**7.5.2 Runtime Errors**

<span id="page-42-3"></span>**7.5.3 Transient Faults**

There are no transient faults.

<span id="page-42-1"></span>**7.5.1 Development Errors**

its time base individually.

<span id="page-43-0"></span>**7.5.4 Production Errors**

There are no production errors.

<span id="page-43-1"></span>**7.5.5 Extended Production Errors**

There are no extended production errors.

44 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-44-1"></span>**8 API specification**

<span id="page-44-2"></span>**8.1 Imported types**

ComStack\_Types

c*[\(SRS\\_BSW\\_00357\)](#page-15-9)*

<span id="page-44-3"></span>**8.2 Type definitions**

<span id="page-44-4"></span>**8.2.1 IpduM\_ConfigType**

*Kind* Structure

*Available via* IpduM.h

c*[\(SRS\\_BSW\\_00438\)](#page-15-10)*

<span id="page-44-8"></span>*Name* IpduM\_ConfigType

<span id="page-44-5"></span>**8.3 Function definitions**

<span id="page-44-0"></span>**[SWS\_IpduM\_00028]** dIf [IpduMDevErrorDetect](#page-61-2) is configured to TRUE, all IpduM APIs shall check their input parameters and report detected errors to [\[9,](#page-10-11) DET] via Det\_ReportError. [IPDUM\\_E\\_PARAM](#page-42-10) shall be reported for normal parameters and

[IPDUM\\_E\\_PARAM\\_POINTER](#page-42-11) for pointer parameters.c*[\(SRS\\_BSW\\_00323\)](#page-15-8)*

This chapter lists all imported types and the corresponding modules.

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

<span id="page-44-7"></span>**[SWS\_IpduM\_00159] Definition of datatype IpduM\_ConfigType** d

This is a list of functions provided for upper layer modules.

*Description* This is the type of the data structure containing the initialization data for the I-PDU multiplexer.

45 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

ComStack\_Types.h PduLengthType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

<span id="page-44-6"></span>**[SWS\_IpduM\_00102] Definition of imported datatypes of module IpduM** d

<span id="page-45-1"></span>**8.3.1 IpduM\_Init**

*Service Name* IpduM\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IpduM.h

*Syntax* void IpduM\_Init (

)

*Description* Initializes the I-PDU Multiplexer.

global variables.c*[\(SRS\\_BSW\\_00101\)](#page-15-13)*

<span id="page-45-2"></span>**8.3.2 IpduM\_GetVersionInfo**

*Service ID [hex]* 0x01

*Return value* None

*Available via* IpduM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* IpduM\_GetVersionInfo

*Syntax* void IpduM\_GetVersionInfo (

*Description* Service returns the version information of this module.

c*[\(SRS\\_BSW\\_00407,](#page-15-16) [SRS\\_BSW\\_00369,](#page-15-14) [SRS\\_BSW\\_00003\)](#page-15-17)*

)

[IpduM\\_Init](#page-45-6) is made.c*[\(SRS\\_BSW\\_00406\)](#page-15-15)*

<span id="page-45-0"></span>**[SWS\_IpduM\_00032] Definition of API function IpduM\_Init** d

<span id="page-45-6"></span>[const IpduM\\_ConfigType\\*](#page-44-8) config

*Parameters (in)* config Implementation specific structure with configuration parameters.

c*[\(SRS\\_BSW\\_00344,](#page-15-11) [SRS\\_BSW\\_00405,](#page-15-12) [SRS\\_BSW\\_00101,](#page-15-13) [SRS\\_BSW\\_00369\)](#page-15-14)*

<span id="page-45-4"></span>**[SWS\_IpduM\_00033]** dThe function [IpduM\\_Init](#page-45-6) shall initialize all module-related

<span id="page-45-5"></span>**[SWS\_IpduM\_00084]** dThe behavior of the IpduM is unspecified until a correct call to

<span id="page-45-3"></span>**[SWS\_IpduM\_00037] Definition of API function IpduM\_GetVersionInfo** d

<span id="page-45-7"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

46 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

In configurations, in which IpduM is assigned to more than one partition (i.e. IpduM\_Main Functions are mapped to partitions), IpduM may provide one init function per partition.

<span id="page-46-1"></span>**8.3.3 IpduM\_Transmit**

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* IpduM.h

<span id="page-46-2"></span>**8.4 Callback notifications**

*Service Name* IpduM\_RxIndication

*Syntax* void IpduM\_RxIndication (

)

c*[\(SRS\\_BSW\\_00369,](#page-15-14) [SRS\\_IpduM\\_02817\)](#page-16-6)*

<span id="page-46-6"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

47 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-46-3"></span>**8.4.1 IpduM\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IpduM.h

*Sync/Async* Synchronous

c*[\(SRS\\_BSW\\_00369\)](#page-15-14)*

*Sync/Async* Synchronous

*Service Name* IpduM\_Transmit

*Syntax* Std\_ReturnType IpduM\_Transmit (

)

*Description* Requests transmission of a PDU.

For a detailed description read Chapter [7.2.4.1.](#page-22-0)

<span id="page-46-5"></span>**[SWS\_IpduM\_00043] Definition of API function IpduM\_Transmit** d

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

<span id="page-46-4"></span>**[SWS\_IpduM\_00040] Definition of callback function IpduM\_RxIndication** d

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

E\_NOT\_OK: Transmit request has not been accepted.

<span id="page-46-0"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

<span id="page-47-2"></span>**[SWS\_IpduM\_00041]** dIf there is a static part configured in a multiplexed SDU received from the PDU Router, the function [IpduM\\_RxIndication](#page-46-6) transforms the incoming I-PDU ID into the correct I-PDU ID for the static part's destination and then forwards the SDU via the PDU Router, see PduR\_IpduMRxIndication in the [\[10,](#page-10-12) SWS PDU

<span id="page-47-3"></span>**[SWS\_IpduM\_00042]** dWhen a multiplexed I-PDU is received from the PDU Router the function [IpduM\\_RxIndication](#page-46-6) uses the incoming I-PDU ID and the selector field to find out the correct I-PDU ID for the dynamic part's destination and then forwards the I-PDU via the PDU Router, see PduR\_IpduMRxIndication in the [\[10,](#page-10-12) SWS PDU

<span id="page-47-6"></span>**[SWS\_IpduM\_00217]** dWhen a Container PDU is received from the PDU Router, the function [IpduM\\_RxIndication](#page-46-6) forwards the contained I-PDUs via the PDU Router, using PduR\_IpduMRxIndication (see [\[SWS\\_IpduM\\_00105\]](#page-50-5)).c*[\(SRS\\_Ip-](#page-16-7)*

<span id="page-47-4"></span>**[SWS\_IpduM\_00086]** dThe function [IpduM\\_RxIndication](#page-46-6) shall be callable in inter-

<span id="page-47-1"></span>**[SWS\_IpduM\_00044] Definition of callback function IpduM\_TxConfirmation** d

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

<span id="page-47-5"></span>**[SWS\_IpduM\_00088]** dThe function [IpduM\\_TxConfirmation](#page-47-7) shall translate the confirmation received from the PDU Router into confirmations for the I-PDUs which where contained in the sent multiplexed I-PDU or Container PDU.c*[\(SRS\\_IpduM\\_-](#page-16-2)*

These confirmations are given again to the PDU Router that has to route them to COM.

48 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

rupt context, e.g. from receive interrupt.c*[\(SRS\\_IpduM\\_02812\)](#page-16-0)*

<span id="page-47-7"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

Router].c*[\(SRS\\_IpduM\\_02812\)](#page-16-0)*

Router].c*[\(SRS\\_IpduM\\_02812\)](#page-16-0)*

<span id="page-47-0"></span>**8.4.2 IpduM\_TxConfirmation**

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IpduM.h

c*[\(SRS\\_BSW\\_00369\)](#page-15-14)*

*[02814\)](#page-16-2)*

*Sync/Async* Synchronous

*Service Name* IpduM\_TxConfirmation

*Syntax* void IpduM\_TxConfirmation (

)

*[duM\\_02820\)](#page-16-7)*

<span id="page-48-7"></span>data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

<span id="page-48-5"></span>**[SWS\_IpduM\_00087]** dThe function [IpduM\\_TxConfirmation](#page-47-7) shall be callable in in-

<span id="page-48-0"></span>**[SWS\_IpduM\_00060] Definition of callback function IpduM\_TriggerTransmit** d

terrupt context, e.g. from a transmit interrupt.c*[\(SRS\\_IpduM\\_02814\)](#page-16-2)*

*Syntax* Std\_ReturnType IpduM\_TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

<span id="page-48-3"></span>**[SWS\_IpduM\_00090]** dWithin the function [IpduM\\_TriggerTransmit](#page-48-6), the IpduM shall copy the contents of its I-PDU transmit buffer to the PDU buffer given by [PduIn](#page-48-7)[foPtr](#page-48-7)->SduDataPtr and update [PduInfoPtr](#page-48-7)->SduLength with length of the copied

<span id="page-48-4"></span>**[SWS\_IpduM\_00091]** dThe IpduM shall take care about the data consistency during

Use case: This function is used e.g. by the LIN Master for sending out a LIN frame. In this case, the trigger transmit can be initiated by the Master schedule table itself or a

This function is also used by the FlexRay Interface for requesting PDUs to be sent in

<span id="page-48-2"></span>**[SWS\_IpduM\_00089]** dThe function [IpduM\\_TriggerTransmit](#page-48-6) shall be callable in

49 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

<span id="page-48-1"></span>**8.4.3 IpduM\_TriggerTransmit**

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* IpduM.h

data accordingly.c*[\(SRS\\_IpduM\\_02810\)](#page-16-10)*

providing the data.c*[\(SRS\\_IpduM\\_02810\)](#page-16-10)*

interrupt context.c*[\(SRS\\_IpduM\\_02810\)](#page-16-10)*

static part (synchronous to the FlexRay global time).

c*[\(SRS\\_BSW\\_00369\)](#page-15-14)*

received LIN header.

*Sync/Async* Synchronous

*Service Name* IpduM\_TriggerTransmit

<span id="page-48-6"></span>)

<span id="page-49-0"></span>**8.5 Scheduled functions**

*Service Name* IpduM\_MainFunctionTx

*Service ID [hex]* 0x12

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Available via* IpduM\_SchM.h

*Service ID [hex]* 0x11

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Available via* IpduM\_SchM.h

*Service Name* IpduM\_MainFunctionRx

*Syntax* void IpduM\_MainFunctionRx ( void )

c*()*

c*()*

*Syntax* void IpduM\_MainFunctionTx ( void )

Many of the functions of the IpduM module are called synchronous in the context of the upper layer (for transmission) and in the context of the lower layer (for reception). However, some functionality is excuted deferred. Therefore, it is performed in either [IpduM\\_MainFunctionTx](#page-49-2) or [IpduM\\_MainFunctionRx](#page-49-1), dependent on the respec-

*Description* This function performs the processing of the transmission activities that are not directly handled

Per configured IpduMMainFunctionTx instance one IpduM\_MainFunctionTx\_<shortName> shall be implemented. Hereby <shortName> is the short name of the IpduMMainFunctionTx

Per configured IpduMMainFunctionRx instance one IpduM\_MainFunctionRx\_<shortName> shall be implemented. Hereby <shortName> is the short name of the IpduMMainFunctionRx

tive functionality is associated to the sender or receiver side respectively.

*Reentrancy* Reentrant for different instances. Non reentrant for the same instance.

<span id="page-49-1"></span>configuration container in the ECU configuration.

**[SWS\_IpduM\_91001] Definition of API function IpduM\_MainFunctionRx** d

*Description* This function performs the processing of the reception activities that are not directly handled

50 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

configuration container in the ECU configuration.

*Reentrancy* Reentrant for different instances. Non reentrant for the same instance.

within the calls from PduR.

<span id="page-49-2"></span>within the calls from PduR.

**[SWS\_IpduM\_91002] Definition of API function IpduM\_MainFunctionTx** d

been configured then this callout shall be called.

communication interface module.

changing PduInfoPtr.

transmit a PDU.

module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->Sdu Length. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->Sdu Length. If not, it returns E\_NOT\_OK without

confirms the transmission of a PDU, or the failure to

<span id="page-50-1"></span>**8.6 Expected interfaces**

<span id="page-50-2"></span>**8.6.1 Mandatory Interfaces**

c*[\(SRS\\_BSW\\_00009\)](#page-15-18)*

c*[\(SRS\\_BSW\\_00009\)](#page-15-18)*

Not applicable.

<span id="page-50-4"></span>**8.6.3 Configurable interfaces**

the module.

<span id="page-50-3"></span>**8.6.2 Optional Interfaces**

module.

In this chapter, all interfaces required from other modules are listed.

*API Function Header File Description*

*API Function Header File Description*

This chapter defines all interfaces that are required to fulfill the core functionality of the

<span id="page-50-0"></span>**[SWS\_IpduM\_00104] Definition of mandatory interfaces in module IpduM** d

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This chapter defines all interfaces that are required to fulfill an optional functionality of

<span id="page-50-5"></span>**[SWS\_IpduM\_00105] Definition of optional interfaces in module IpduM** d

Det\_ReportError Det.h Service to report development errors.

PduR\_IpduMTransmit PduR\_IpduM.h Requests transmission of a PDU.

PduR\_IpduMRxIndication PduR\_IpduM.h Indication of a received PDU from a lower layer

PduR\_IpduMTriggerTransmit PduR\_IpduM.h Within this API, the upper layer module (called

PduR\_IpduMTxConfirmation PduR\_IpduM.h The lower layer communication interface module

51 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-51-0"></span>**9 Sequence diagrams**

**tion**

the multiplexed I-PDU.

<span id="page-51-1"></span>**9.1 Transmission of a multiplexed I-PDU and Transmit confirma-**

The following sequence chart shows a transmit request initiated by the COM layer. The transmit request is for an I-PDU which has to be transmitted within a multiplexed I-PDU. In the IpduM module is configured that this transmitted I-PDU triggers the sending of

52 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

 -

!-

Assemble PDU ()

start timeout for TxConfirmation observation()

«module» IpduM

-

PduR\_CanIfTxConfirmation()

PduR\_CanIfTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_CanIfTxConfirmation()

PduR\_CanIfTxConfirmation(PduIdType, Std\_ReturnType)

CanIf\_Transmit()

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_IpduMTxConfirmation()

PduR\_IpduMTxConfirmation(PduIdType, Std\_ReturnType)

IpduM\_TxConfirmation(PduIdType, Std\_ReturnType)

IpduM\_TxConfirmation()

**Figure 9.1: Transmission and confirmation of multiplexed I-PDU with triggering**

53 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

IpduM\_TxConfirmation()

PduR\_IpduMTxConfirmation()

PduR\_IpduMTxConfirmation(PduIdType, Std\_ReturnType)

IpduM\_TxConfirmation(PduIdType, Std\_ReturnType)

IpduM\_Transmit()

PduR\_IpduMTransmit()

IpduM\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_IpduMTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*):

Std\_ReturnType

 --

 --

I-PDUs()

-

-

-

evaluate I-PDU ID to confirm the correct COM

 

-

I-PDUs()

 --

evaluate I-PDU ID to confirm the correct COM

 

 

-

-

 

«module» Com

Std\_ReturnType

alt TxConfirmation [expected TxConfirmation]

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

Com\_TxConfirmation()

Com\_TxConfirmation()

PduR\_ComTransmit()

[unexpected TxConfirmation]

«module» PduR

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*):

AUTOSAR CP R23-11

«module» CanIf

 

&

# \$
# %-

copy data from IPduM buffer()

 
 -

"-

<span id="page-53-0"></span>**9.2 Transmission of a multiplexed I-PDU without Trigger**

takes place. For configuration see [\[ECUC\\_IpduM\\_00052\]](#page-65-1).

PduR\_ComTransmit()

<span id="page-53-1"></span>**9.3 Reception of the multiplexed I-PDU**

to the PDU Router module.

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*):

«module» Com

Std\_ReturnType

The following sequence chart shows a transmit request initiated by the COM layer. Because of the configuration of the IpduM, no transmit request for the IpduM I-PDU

> «module» PduR

**Figure 9.2: Transmission of a multiplexed I-PDU without triggering**

The following sequence chart shows a reception of a multiplexed I-PDU. The I-PDU contains a static and a dynamic part and both are configured to create an RxIndication

54 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

- -

- - 

 

 -

 

IpduM\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

IpduM\_Transmit()

  -

 - -

AUTOSAR CP R23-11

«module» IpduM

Assemble PDU ()

- 

- -

 

«module» IpduM

PduR\_CanIfRxIndication(PduIdType, const uint8\*)

  -

 # - \$%&!'  -

 -

 -

Assemble the one or two COM I-PDUs out of the IPduM I-PDU()

evaluate Selector Field Value and look for IDs of the COM I-PDUs()

  !" -

\$%&!

«module» Com

«module» PduR

PduInfoType\*)

!" -

const uint8\*)

IpduM\_RxIndication(PduIdType, const

!" -

Com\_RxIndication()

Com\_RxIndication(PduIdType,

Com\_RxIndication(PduIdType,

PduInfoType\*)

<span id="page-54-0"></span>**9.4 Trigger Transmit**

PduInfoType\*)

Com\_RxIndication()

  - " \*\$%&'

IpduM\_RxIndication()

**Figure 9.3: Reception of a multiplexed I-PDU**

The following sequence chart shows a Trigger Transmit request from an interface layer.

55 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

PduR\_IpduMRxIndication()

 - " \*\$%& '

PduR\_IpduMRxIndication()

PduR\_IpduMRxIndication(PduIdType,

 -

 -

PduR\_IpduMRxIndication(PduIdType, const uint8\*)

 () \*\$%& % -

PduR\_CanIfRxIndication()

 () \*\$%& % -

AUTOSAR CP R23-11

«module» CanIf

 -

 

 -

  -

 -

" #\$

«module» IpduM

-

 - 

PduR\_FrIfTriggerTransmit()

IpduM\_TriggerTransmit()

**Figure 9.4: Trigger Transmit request from interface layer**

56 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

IpduM\_TriggerTransmit(Std\_ReturnType, PduIdType,

PduInfoType\*)

PduR\_FrIfTriggerTransmit(uint8, PduIdType, uint8\*)

 -

«module» Com

«module» PduR

AUTOSAR CP R23-11

«module» FrIf

 ! "

<span id="page-56-0"></span>**10 Configuration specification**

<span id="page-56-1"></span>**10.1 How to read this chapter**

IpduM.

SWS\_BSWGeneral.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-56-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-56-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

57 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

intend to leave Chapter [10.1](#page-56-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-102-0) specifies published information of the module IpduM.

<span id="page-56-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-18-0) and Chapter [8.](#page-44-1)

IpduMMainTxPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> IpduMSelectorField: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

IpduMRxIndication: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

+subContainer

+subContainer

IpduMRxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMConfig: EcucParamConfContainerDef

+subContainer

IpduMTxStaticSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

IpduMTxDynamicSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

IpduMMainRxPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

IpduMMainFunctionTx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

IpduMMainTxTimeBase: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

EcucPartition: EcucParamConfContainerDef

+destination

IpduMTxPathway: EcucParamConfContainerDef

+subContainer

+subContainer

**Figure 10.1: IpduM Configuration Overview (for I-PDU Multiplexing)**

58 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

+subContainer

IpduMMainFunctionRx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

IpduMMainRxTimeBase: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+subContainer

IpduMTxStaticPart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 0

IpduMTxRequest: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

+subContainer

<span id="page-57-0"></span>**10.2.1 Configuration overview**

IpduMGeneral: EcucParamConfContainerDef

+container

IpduM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> IpduMTxDynamicPart: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+container

<span id="page-58-1"></span>• The IpduMTxPathway subcontainer includes information

• The IpduMRxPathway includes information about received

PublishedInformation container. Note that these parameters do not have any configuration class setting, since they are published

> IpduMMaxTxBufferSize: EcucIntegerParamDef

> > IpduMContainedRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

IpduMMainFunctionTx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

• The IpduMContainerTxPdu and IpduMContainedTxPdu include information about the sending of ContainerPdus. • The IpduMContainerRxPdu and IpduMContainedRxPdu include information about the reception of ContainerPdus.

<span id="page-58-0"></span>**10.2.2 IpduM**

**Included Containers**

IpduM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+module

IpduMTxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+container

+container

+subContainer

IpduMContainerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSARParameterDefinition: EcucDefinitionCollection

**SWS Item [ECUC\_IpduM\_00204]**

**Description** Configuration of the IpduM (Ipdu Multiplexer) module.

**Container Name Multiplicity Scope / Dependency**

IpduMGeneral: EcucParamConfContainerDef

> IpduMRxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

> > IpduMContainedTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer +subContainer

**Figure 10.2: IpduM**

59 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

+subContainer

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[IpduMGeneral](#page-60-2) 1 Contains the general configuration parameters of IpduM. [IpduMPublishedInformation](#page-102-4) 1 Additional published parameters not covered by Common

[IpduMConfig](#page-59-1) 1 This container contains the sub containers of the IpduM module.

about sent I-PDUs.

I-PDUs.

information.

+subContainer

IpduMConfig: EcucParamConfContainerDef

IpduMMainFunctionRx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

IpduMMaxTxPathwayCnt: EcucIntegerParamDef

+parameter

+subContainer +parameter

IpduMContainerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Module Name** IpduM

**Post-Build Variant Support** true

<span id="page-59-0"></span>**10.2.3 IpduMConfig**

**Configuration Parameters**

**SWS Item [ECUC\_IpduM\_00059]**

**SWS Item [ECUC\_IpduM\_00166] Parameter Name** IpduMMaxTxBufferSize

**Type** EcucIntegerParamDef

**Parent Container** [IpduMConfig](#page-59-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [IpduMConfig](#page-59-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Range** 0 .. 65535

**SWS Item [ECUC\_IpduM\_00165] Parameter Name** IpduMMaxTxPathwayCnt

**Type** EcucIntegerParamDef

**Description** This container contains the sub containers of the IpduM module.

the sending of ContainerPdus.

the reception of ContainerPdus.

**Description** Maximum total size of all Tx buffers. This parameter is needed only in case of

**Post-build time** –

**Post-build time** –

**Description** Maximum number of transmitted IPdus. This parameter is needed only in case of

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

60 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-59-1"></span>• The IpduMTxPathway subcontainer includes information about sent I-PDUs.

• The IpduMContainerTxPdu and IpduMContainedTxPdu include information about

• The IpduMContainerRxPdu and IpduMContainedRxPdu include information about

• The IpduMRxPathway includes information about received I-PDUs.

post-build loadable implementation using static memory allocation.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

post-build loadable implementation using static memory allocation.

**Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Container Name** IpduMConfig **Parent Container** [IpduM](#page-58-1)

VARIANT-POST-BUILD

FunctionRx, in case multi-core distribution feature is active.

FunctionTx, in case multi-core distribution feature is active

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

several ContainedPdus.

<span id="page-60-2"></span>(mutual exclusive to ComTimeBase).

<span id="page-60-1"></span>IpduMContainedTxPduCollectionSemantics IPDUM\_LAST\_IS\_BEST. true: enabled

**Post-build time** –

**Post-build time** –

[IpduMContainerRxPdu](#page-85-6) 0..\* Configuration of a receiver ContainerPdu which may collect

[IpduMMainFunctionRx](#page-100-2) 0..\* Each element of this container defines one instance IpduM\_Main

[IpduMMainFunctionTx](#page-101-2) 0..\* Each element of this container defines one instance IpduM\_Main

**Description** This parameter enables/disables handling of priority for IpduMContainedTxPdu's with

**Link time** –

**Post-build time** –

**Link time** –

5

61 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Pre-compile time** X All Variants

[IpduMContainedRxPdu](#page-87-1) 0..\* Configuration of a received contained Pdu. [IpduMContainedTxPdu](#page-96-2) 0..\* Configuration of a sender ContainedPdu.

[IpduMContainerTxPdu](#page-92-6) 0..\* Configuration of a transmitted container Pdu.

[IpduMRxPathway](#page-74-1) 0..\* includes information about received I-PDUs [IpduMTxPathway](#page-63-1) 0..\* includes information about sent I-PDUs

**Description** Contains the general configuration parameters of IpduM.

false: disabled

**Value Configuration Class Pre-compile time** X All Variants

**Value Configuration Class**

**Included Containers**

<span id="page-60-0"></span>**10.2.4 IpduMGeneral**

**Configuration Parameters**

**SWS Item [ECUC\_IpduM\_00130]**

**SWS Item [ECUC\_IpduM\_00209]**

**Type** EcucBooleanParamDef

**Parameter Name** IpduMContainedTxPduPriorityHandling

**Container Name** IpduMGeneral **Parent Container** [IpduM](#page-58-1)

**Parent Container** [IpduMGeneral](#page-60-2)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

<span id="page-61-2"></span>4

**Post-build time** –

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

<span id="page-61-0"></span>**Post-build time** –

**Description** This parameter defines the ByteOrder of the headers inside a Container I-PDU.

**Link time** –

<span id="page-61-1"></span>**Post-build time** –

**Description** Maximum number of retries to send a container message in case PduR\_IPdu MTransmit returns E\_NOT\_OK.

**Link time** –

**Post-build time** –

5

62 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

IPDUM\_BIG\_ENDIAN Headers inside a Container I-PDU shall be

IPDUM\_LITTLE\_ENDIAN Headers inside a Container I-PDU shall be

ordered big endian.

ordered little endian.

**Description** Switches the development error detection and notification on or off.

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [IpduMGeneral](#page-60-2)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [IpduMGeneral](#page-60-2)

**Range** 0 .. 65535 **Default value** 10 **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00219] Parameter Name** IpduMMaxTransmitRetries

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_IpduM\_00132] Parameter Name** IpduMDevErrorDetect **Parent Container** [IpduMGeneral](#page-60-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_IpduM\_00197] Parameter Name** IpduMHeaderByteOrder

**Type** EcucEnumerationParamDef

<span id="page-62-0"></span>4

**Description** This parameter enables/disables the support of meta-data feature. true: enabled false:

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

add static parts after compilation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

63 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Description** This is to allow optimizations in the case the IpduM will never be used with a static part.

True: A static part may exist. False: A static part will never exist.

**Pre-compile time** X All Variants

true: version information activated false: version information deactivated

**Pre-compile time** X All Variants

Note that this is a pre-compile option. If this is set to False then it will not be possible to

**Scope / Dependency** scope: local

**Parent Container** [IpduMGeneral](#page-60-2)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00133] Parameter Name** IpduMStaticPartExists **Parent Container** [IpduMGeneral](#page-60-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_IpduM\_00134] Parameter Name** IpduMVersionInfoApi **Parent Container** [IpduMGeneral](#page-60-2)

**Type** EcucBooleanParamDef

**Description** Active/Deactivate the version information API.

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00205] Parameter Name** IpduMMetaDataSupport

**Type** EcucBooleanParamDef

disabled

4

IpduMDevErrorDetect: EcucBooleanParamDef

IpduMStaticPartExists: EcucBooleanParamDef

IpduMHeaderByteOrder: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> IpduMMetaDataSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

**Container Name Multiplicity Scope / Dependency** [IpduMTxRequest](#page-65-2) 1 configuration for a TxRequest

+parameter

+parameter

+parameter

IpduMMaxTransmitRetries: EcucIntegerParamDef min = 0 max = 65535 defaultValue = 10 lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.3: IpduMGeneral**

**Description** Contains the configuration parameters transmitted I-PDUs by the IpduM module.

64 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-63-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

defaultValue = false IpduMVersionInfoApi:

+parameter

+literal

+literal

+parameter

EcucBooleanParamDef defaultValue = false

IpduMContainedTxPduPriorityHandling: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

IPDUM\_LITTLE\_ENDIAN: EcucEnumerationLiteralDef

IPDUM\_BIG\_ENDIAN: EcucEnumerationLiteralDef

**Scope / Dependency** scope: local

IpduM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

IpduMGeneral: EcucParamConfContainerDef

+container

<span id="page-63-0"></span>**10.2.5 IpduMTxPathway**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_IpduM\_00070] Container Name** IpduMTxPathway **Parent Container** [IpduMConfig](#page-59-1)

**No Included Containers**

IpduMTxConfirmationPduId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

IpduMSelectorFieldPosition: EcucIntegerParamDef

EcucEnumerationLiteralDef

BIG\_ENDIAN: EcucEnumerationLiteralDef

+parameter

+parameter

+parameter

+parameter

IpduMSelectorFieldLength: EcucIntegerParamDef

+literal

+literal

min = 0 max = 2031

EcucEnumerationParamDef LITTLE\_ENDIAN:

**Figure 10.4: IpduMTxPathwayRequest part 1**

65 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

+literal

+literal

+literal

+literal

+parameter

+parameter

min = 1 max = 16

NONE: EcucEnumerationLiteralDef

IpduMSegmentLength: EcucIntegerParamDef min = 1 max = 2032 lowerMultiplicity = 1 upperMultiplicity = 1

IpduMSegmentPosition: EcucIntegerParamDef min = 0 max = 2031 lowerMultiplicity = 1 upperMultiplicity = 1

STATIC\_OR\_DYNAMIC\_PART\_TRIGGER: EcucEnumerationLiteralDef

IpduMTxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMTxRequest: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

IpduMIPduUnusedAreasDefault: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 max = 255 min = 0

+parameter

+parameter

+parameter

+subContainer

+subContainer

+subContainer

IpduMTxTriggerMode: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 1

IpduMSelectorField: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

IpduMByteOrder:

IpduMTxStaticSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMTxDynamicSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

STATIC\_PART\_TRIGGER: EcucEnumerationLiteralDef

+parameter

DYNAMIC\_PART\_TRIGGER: EcucEnumerationLiteralDef

+destination

IpduMTxDynamicHandleId: EcucIntegerParamDef

+destination

IpduMTxDynamicPduRef: EcucReferenceDef

IpduMTxDynamicConfirmation: EcucBooleanParamDef

> IpduMJitUpdate: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

IpduMTxStaticHandleId: EcucIntegerParamDef

IpduMTxStaticPduRef: EcucReferenceDef

IpduMTxStaticConfirmation: EcucBooleanParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

<span id="page-65-2"></span><span id="page-65-1"></span>one instance of this container for each I-PDU that can be requested for transmission

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

+parameter

+reference +destination

+parameter

+parameter

+parameter

+reference

+parameter

**Figure 10.5: IpduMTxPathwayRequest part 2**

**Description** This container is used to specify the configuration for Transmit requests. There will be

66 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

(the outgoing I-PDUs) by the IpduM.

IpduMTxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMTxRequest: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

IpduMOutgoingPduRef: EcucReferenceDef

+reference

+subContainer

+subContainer

**SWS Item [ECUC\_IpduM\_00052] Container Name** IpduMTxRequest **Parent Container** [IpduMTxPathway](#page-63-1)

<span id="page-65-0"></span>**10.2.6 IpduMTxRequest**

**Configuration Parameters**

IpduMInitialDynamicPart: EcucReferenceDef

IpduMTxDynamicPart: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

IpduMTxStaticPart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**SWS Item [ECUC\_IpduM\_00162] Parameter Name** IpduMByteOrder **Parent Container** [IpduMTxRequest](#page-65-2)

**Type** EcucEnumerationParamDef

**Range** BIG\_ENDIAN –

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00158] Parameter Name** IpduMTxConfirmationPduId

**Parent Container** [IpduMTxRequest](#page-65-2)

**Multiplicity** 0..1

**Default value** –

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00121]**

**Type** EcucIntegerParamDef

**Parent Container** [IpduMTxRequest](#page-65-2)

**Parameter Name** IpduMIPduUnusedAreasDefault

**Value Configuration Class**

**Description** This parameter defines the ByteOrder for all segments (static and dynamic part) and for the selectorField within the MultiplexedPdu.

significant bit in an IPDU.

LITTLE\_ENDIAN –

**Description** IpduM module fills not used areas of an I-PDU with this bit-pattern If this attribute is omitted the IpduM module does not fill the I-PDU.

**Description** Handle Id used by the PduR for confirmation (IpduM\_TxConfirmation) and for Trigger

5

67 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-66-0"></span>The absolute position of a segment in the MultiplexedIPdu is determined by the definition of the ByteOrder parameter: If BIG\_ENDIAN is specified, the Segment Position indicates the bit position of the most significant bit in an IPDU. If LITTLE\_ ENDIAN is specified, the SegmentPosition indicates the bit position of the least

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-66-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-66-3"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-66-2"></span>Transmit (IpduM\_TriggerTransmit). The existence of this parameter is essential for the PduR generation tool to actually find a symbolicNameValue for the OutgoingPdu.

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Selects whether to send the multiplexed I-PDU immediately or at some later date.

STATIC\_OR\_DYNAMIC\_PART\_

TRIGGER

<span id="page-67-2"></span><span id="page-67-1"></span>withAuto = true

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

DYNAMIC\_PART\_TRIGGER Writing the I-PDU representing the dynamic part

<span id="page-67-3"></span>NONE Only the buffer in the IpduM are written but not

STATIC\_PART\_TRIGGER Writing the I-PDU representing the static part

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-67-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Reference to the dynamic part that shall be used to initialize this multiplexed TX-I-PDU.

5

68 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

does trigger a sending of the I-PDU.

are requested by TriggerTransmit.

does trigger a sending of the I-PDU.

send is triggered, used for IpduM I-PDUs which

Writing the I-PDU representing the static or the dynamic part does trigger a sending of the I-PDU.

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00120] Parameter Name** IpduMOutgoingPduRef **Parent Container** [IpduMTxRequest](#page-65-2)

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00157] Parameter Name** IpduMInitialDynamicPart **Parent Container** [IpduMTxRequest](#page-65-2)

**Type** Reference to [IpduMTxDynamicPart](#page-68-1)

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_IpduM\_00125] Parameter Name** IpduMTxTriggerMode **Parent Container** [IpduMTxRequest](#page-65-2)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

4 **Description** Reference to the PDU defining the outgoing I-PDU. When the outgoing I-PDU is sent

[IpduMSelectorField](#page-81-3) 1 Specifies the position of the selector field in the outgoing I-PDU. [IpduMTxDynamicPart](#page-68-1) 1..\* This (These) included container(s) must exist for each unique

[IpduMTxDynamicSegment](#page-70-2) 1..\* The dynamic part of the multiplexed outgoing I-Pdu (referenced

[IpduMTxStaticPart](#page-71-1) 0..1 This included container configures the static part, if present. [IpduMTxStaticSegment](#page-73-1) 0..\* The static part of the multiplexed outgoing I-Pdu (referenced by

**Description** Configuration parameters for an instance of a TxRequest call into the IpduM. When a

5

69 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

there will be one instance of this container for the dynamic part.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Included Containers**

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-68-0"></span>**10.2.7 IpduMTxDynamicPart**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**SWS Item [ECUC\_IpduM\_00056] Container Name** IpduMTxDynamicPart **Parent Container** [IpduMTxRequest](#page-65-2)

**Container Name Multiplicity Scope / Dependency**

this is the I-PDU ID to give it. It is the IpduM I-PDU ID of the assembled I-PDU.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

length of the segment.

Parts is always identical.

selector field value for this outgoing IpduM I-PDU.

by IpduMOutgoingPduRef) can be separated into several segments. For each segment one IpduMTxDynamicSegment container shall be created that contains the location and the

Please note that each configured segment will be copied out of the source I-Pdu that is referenced in the IpduMTxDynamicPart container and will be copied to the same location in the multiplexed outgoing I-Pdu. The segment layout for all dynamic

IpduMOutgoingPduRef) can be separated into several segments. For each segment one IpduMTxStaticSegment container shall be created that contains the location and the length of the segment. Please note that each segment in the source I-Pdu that is referenced in the IpduMTxStaticPart container will be copied to

the same location in the multiplexed outgoing I-Pdu.

<span id="page-68-1"></span>Tx Request with the IpduMTxDynamicHandleId is received by the IpduM, all segments (defined in the IpduMDynamicSegment container) are copied from the incoming I-PDU into the outgoing I-PDU buffer and then the send mode honored. This container is used by the dynamic part of a TxRequest configuration. Therefore, for each outgoing I-PDU

<span id="page-69-1"></span>4

**Description** If configured to true fetch the data of this part Just-In-Time via the triggerTransmit API

**Description** A transmit request can be confirmed by the lower layer. If this parameter is set to true a

**Description** This defines an incoming handle id. When the handle of an incoming Tx Request

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

70 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

Mode is honored.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-69-0"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-69-2"></span>confirmation of the I-PDU in COM representing the dynamic part is generated.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

matches this id, the configured dynamic segments are copied and the IpduMTxTrigger

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00163] Parameter Name** IpduMTxDynamicConfirmation

**Parent Container** [IpduMTxDynamicPart](#page-68-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_IpduM\_00127] Parameter Name** IpduMTxDynamicHandleId **Parent Container** [IpduMTxDynamicPart](#page-68-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00167] Parameter Name** IpduMJitUpdate **Parent Container** [IpduMTxDynamicPart](#page-68-1)

**Type** EcucBooleanParamDef

of the PduR.

<span id="page-70-1"></span>4

**Description** Reference to the Pdu representation in the ECU Configuration Description exchange

**Description** The dynamic part of the multiplexed outgoing I-Pdu (referenced by IpduMOutgoingPdu

5

71 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-70-2"></span>Ref) can be separated into several segments. For each segment one IpduMTxDynamic Segment container shall be created that contains the location and the length of the

Please note that each configured segment will be copied out of the source I-Pdu that is referenced in the IpduMTxDynamicPart container and will be copied to the same location in the multiplexed outgoing I-Pdu. The segment layout for all dynamic Parts is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

withAuto = true

file to be transmitted.

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_IpduM\_00126] Parameter Name** IpduMTxDynamicPduRef **Parent Container** [IpduMTxDynamicPart](#page-68-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-70-0"></span>**10.2.8 IpduMTxDynamicSegment**

**SWS Item [ECUC\_IpduM\_00168] Container Name** IpduMTxDynamicSegment

**SWS Item [ECUC\_IpduM\_00114] Parameter Name** IpduMSegmentLength **Parent Container** [IpduMTxDynamicSegment](#page-70-2) **Description** Length of the segment in bits.

**Type** EcucIntegerParamDef

segment.

always identical.

**Parent Container** [IpduMTxRequest](#page-65-2)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Range** 1 .. 2032 **Default value** – **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Configuration Parameters**

4

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-71-0"></span>**10.2.9 IpduMTxStaticPart**

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Configuration Parameters**

**Range** 0 .. 2031 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00082] Container Name** IpduMTxStaticPart **Parent Container** [IpduMTxRequest](#page-65-2)

**SWS Item [ECUC\_IpduM\_00167] Parameter Name** IpduMJitUpdate **Parent Container** [IpduMTxStaticPart](#page-71-1)

**Type** EcucBooleanParamDef

of the PduR.

**SWS Item [ECUC\_IpduM\_00159] Parameter Name** IpduMSegmentPosition **Parent Container** [IpduMTxDynamicSegment](#page-70-2)

**Type** EcucIntegerParamDef

**Description** Segments bit position in the multiplexed Pdu.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-71-1"></span>Tx Request with the IpduMTxStaticHandleId is received by the IpduM, all segments (defined in the IpduMStaticSegment container) are copied from the incoming I-PDU into the outgoing I-PDU buffer and then the send mode honored. This container is used for the static part of a TxRequest configuration. Therefore, for each outgoing I-PDU

there will be one instance of this container for the static part if it exists.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Configuration parameters for an instance of a Tx\_Request call into the IpduM. When a

**Description** If configured to true fetch the data of this part Just-In-Time via the triggerTransmit API

5

72 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

4

**Description** A transmit request can be confirmed by the lower layer. If this parameter is set to true a

**Description** This defines an incoming handle id. When the handle of an incoming Tx Request

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Reference to the Pdu representation in the ECU Configuration Description exchange

<span id="page-72-0"></span>5

73 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

Mode is honored.

withAuto = true

file to be transmitted.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-72-1"></span>confirmation of the I-PDU in COM representing the static part is generated.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

matches this id, the configured static segments are copied and the IpduMTxTrigger

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_IpduM\_00128] Parameter Name** IpduMTxStaticPduRef **Parent Container** [IpduMTxStaticPart](#page-71-1)

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00164] Parameter Name** IpduMTxStaticConfirmation

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_IpduM\_00129] Parameter Name** IpduMTxStaticHandleId **Parent Container** [IpduMTxStaticPart](#page-71-1)

**Parent Container** [IpduMTxStaticPart](#page-71-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Description** The static part of the multiplexed outgoing I-Pdu (referenced by IpduMOutgoingPdu

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-73-1"></span>Ref) can be separated into several segments. For each segment one IpduMTxStatic Segment container shall be created that contains the location and the length of the

Please note that each segment in the source I-Pdu that is referenced in the IpduMTx StaticPart container will be copied to the same location in the multiplexed outgoing

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

74 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-73-0"></span>**10.2.10 IpduMTxStaticSegment**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Range** 1 .. 2032 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00159] Parameter Name** IpduMSegmentPosition **Parent Container** [IpduMTxStaticSegment](#page-73-1)

**Description** Segments bit position in the multiplexed Pdu.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00171] Container Name** IpduMTxStaticSegment **Parent Container** [IpduMTxRequest](#page-65-2)

**SWS Item [ECUC\_IpduM\_00114] Parameter Name** IpduMSegmentLength **Parent Container** [IpduMTxStaticSegment](#page-73-1) **Description** Length of the segment in bits.

**Type** EcucIntegerParamDef

segment.

I-Pdu.

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

4

**Description** Contains the configuration parameters received I-PDUs by the IpduM module.

75 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-74-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-74-0"></span>**10.2.11 IpduMRxPathway**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**Range** 0 .. 2031 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00071] Container Name** IpduMRxPathway **Parent Container** [IpduMConfig](#page-59-1)

**Container Name Multiplicity Scope / Dependency** [IpduMRxIndication](#page-76-2) 1 configuration for RxIndication

**Type** EcucIntegerParamDef

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

IpduMOutgoingStaticPduRef: EcucReferenceDef

> IpduMSegmentLength: EcucIntegerParamDef

IpduMSegmentPosition: EcucIntegerParamDef

min = 1 max = 2032 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 2031 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

IpduMOutgoingDynamicPduRef: EcucReferenceDef

+destination

+destination

IpduMRxSelectorValue: EcucIntegerParamDef max = 65535 min = 0

IpduMSelectorFieldPosition: EcucIntegerParamDef

LITTLE\_ENDIAN: EcucEnumerationLiteralDef BIG\_ENDIAN: EcucEnumerationLiteralDef

IpduMSelectorFieldLength: EcucIntegerParamDef

> min = 0 max = 2031

+parameter

+parameter

+parameter

+reference

+literal

+literal

min = 1 max = 16

+reference

IpduMRxIndication: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

IpduMRxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMRxHandleId: EcucIntegerParamDef

IpduMRxIndicationPduRef: EcucReferenceDef

IpduMRxDynamicPart: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMSelectorField: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

IpduMByteOrder: EcucEnumerationParamDef

IpduMRxStaticSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+subContainer

+subContainer

+parameter

+subContainer

+reference

+parameter

IpduMRxDynamicSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer +parameter

**Figure 10.6: IpduMRxPathwayIndication**

76 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

IpduMRxStaticPart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

min = 0 max = 65535 withAuto = true symbolicNameValue = true

<span id="page-76-0"></span>**10.2.12 IpduMRxIndication**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_IpduM\_00108] Parameter Name** IpduMRxIndicationPduRef **Parent Container** [IpduMRxIndication](#page-76-2)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00109] Parameter Name** IpduMRxHandleId **Parent Container** [IpduMRxIndication](#page-76-2)

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00047] Container Name** IpduMRxIndication **Parent Container** [IpduMRxPathway](#page-74-1)

**SWS Item [ECUC\_IpduM\_00162] Parameter Name** IpduMByteOrder **Parent Container** [IpduMRxIndication](#page-76-2)

**Type** EcucEnumerationParamDef

**Range** BIG\_ENDIAN –

**Description** Contains the configuration for incoming RxIndication calls.

significant bit in an IPDU.

LITTLE\_ENDIAN –

**Description** This is the I-PDU ID of the incoming I-PDU. If an incoming RxIndication's I-PDU ID

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

77 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

withAuto = true

**Description** This parameter defines the ByteOrder for all segments (static and dynamic part) and for the selectorField within the MultiplexedPdu.

> <span id="page-76-2"></span><span id="page-76-1"></span>The absolute position of a segment in the MultiplexedIPdu is determined by the definition of the ByteOrder parameter: If BIG\_ENDIAN is specified, the Segment Position indicates the bit position of the most significant bit in an IPDU. If LITTLE\_ ENDIAN is specified, the SegmentPosition indicates the bit position of the least

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

matches this value then it is unpacked according to the specification in this container.

4 **Description** Reference to the received Pdu representation in the ECU Configuration Description

[IpduMRxDynamicPart](#page-77-0) 0..\* Each of these containers contains the configuration for one value

[IpduMRxDynamicSegment](#page-79-1) 0..\* The dynamic part of the multiplexed incoming I-Pdu (referenced

[IpduMRxStaticPart](#page-80-2) 0..1 This contains the configuration for the incoming I-PDU's static

[IpduMRxStaticSegment](#page-80-3) 0..\* The static part of the multiplexed incoming I-Pdu (referenced by

[IpduMSelectorField](#page-81-3) 1 This contains the location of the selector field. At run-time, the

<span id="page-77-0"></span>5

78 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

length of the segment.

Parts is always identical.

length of the segment.

multiplexed incoming I-Pdu.

of the selector field for the incoming I-PDU's dynamic part.

by IpduMRxIndicationPduRef) can be separated into several segments. For each segment one IpduMRxDynamicSegment container shall be created that contains the location and the

Please note that each configured segment will be copied into the destination I-Pdu that is referenced in the IpduMRxDynamicPart container and will be copied from the same location in the multiplexed incoming I-Pdu. The segment layout for all dynamic

part. If the incoming I-PDU has no static part then this is omitted.

Please note that each configured segment will be copied into the destination I-Pdu that is referenced in the IpduMRxStaticPart container and will be copied from the same location in the

selector field is used to select which dynamic part is unpacked.

IpduMRxIndicationPduRef) can be separated into several segments. For each segment one IpduMRxStaticSegment container shall be created that contains the location and the

exchange file.

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Included Containers**

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-77-1"></span>**10.2.13 IpduMRxDynamicPart**

**SWS Item [ECUC\_IpduM\_00048] Container Name** IpduMRxDynamicPart **Parent Container** [IpduMRxIndication](#page-76-2)

4 **Description** This container contains the configuration for the dynamic part of incoming RxIndication

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00112]**

**Parent Container** [IpduMRxDynamicPart](#page-77-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Parameter Name** IpduMOutgoingDynamicPduRef

**SWS Item [ECUC\_IpduM\_00113] Parameter Name** IpduMRxSelectorValue **Parent Container** [IpduMRxDynamicPart](#page-77-0)

**Type** EcucIntegerParamDef

**Description** This is the selector value that this container refers to.

**Multiplicity Configuration Class**

**Configuration Parameters**

I-PDU ID referenced by IpduMOutgoingDynamicPduRef.

which is only interested in the static part of the MultiplexedIPdu.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-78-0"></span>**Post-build time** X VARIANT-POST-BUILD

PDU representation in the ECU Configuration Description exchange file.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** When the new I-PDU is sent out it is sent with this I-PDU ID. Reference to the sent

79 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

calls. When an incoming received I-PDU's selector field matches the IpduMRxSelector Value, the new outgoing I-PDU for the dynamic part is constructed as defined by the segments (defined in the IpduMDynamicSegment container) and sent out with the

In case no dynamic part shall be extracted from this received I-PDU this container does not exist. This use-case can occur in case a MultiplexedIPdu is received by an ECU

<span id="page-79-0"></span>**10.2.14 IpduMRxDynamicSegment**

**SWS Item [ECUC\_IpduM\_00170] Container Name** IpduMRxDynamicSegment

**SWS Item [ECUC\_IpduM\_00114] Parameter Name** IpduMSegmentLength **Parent Container** [IpduMRxDynamicSegment](#page-79-1) **Description** Length of the segment in bits.

**Type** EcucIntegerParamDef

**Description** The dynamic part of the multiplexed incoming I-Pdu (referenced by IpduMRxIndication

of the segment.

always identical.

<span id="page-79-1"></span>PduRef) can be separated into several segments. For each segment one IpduMRx DynamicSegment container shall be created that contains the location and the length

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

80 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

Please note that each configured segment will be copied into the destination I-Pdu that is referenced in the IpduMRxDynamicPart container and will be copied from the same location in the multiplexed incoming I-Pdu. The segment layout for all dynamic Parts is

**Parent Container** [IpduMRxIndication](#page-76-2)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Range** 1 .. 2032 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 2031 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00159] Parameter Name** IpduMSegmentPosition **Parent Container** [IpduMRxDynamicSegment](#page-79-1)

**Type** EcucIntegerParamDef

**Description** Segments bit position in the multiplexed Pdu.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

<span id="page-80-0"></span>**10.2.15 IpduMRxStaticPart**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_IpduM\_00049] Container Name** IpduMRxStaticPart **Parent Container** [IpduMRxIndication](#page-76-2)

**SWS Item [ECUC\_IpduM\_00115] Parameter Name** IpduMOutgoingStaticPduRef

**Parent Container** [IpduMRxStaticPart](#page-80-2)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-80-1"></span>**10.2.16 IpduMRxStaticSegment**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_IpduM\_00169] Container Name** IpduMRxStaticSegment **Parent Container** [IpduMRxIndication](#page-76-2)

segment.

**Description** This container contains the configuration for the static part of incoming RxIndication

I-PDU ID referenced by IpduMOutgoingStaticPduRef.

**Description** When the new I-PDU is sent out it is sent with this I-PDU ID. Reference to the sent Pdu

**Description** The static part of the multiplexed incoming I-Pdu (referenced by IpduMRxIndicationPdu

location in the multiplexed incoming I-Pdu.

81 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-80-2"></span>calls. On reception, the new outgoing I-PDU for the static part is constructed as defined by the segments (defined in the IpduMStaticSegment container) and sent out with the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

representation in the ECU Configuration Description exchange file.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-80-3"></span>Ref) can be separated into several segments. For each segment one IpduMRxStatic Segment container shall be created that contains the location and the length of the

Please note that each configured segment will be copied into the destination I-Pdu that is referenced in the IpduMRxStaticPart container and will be copied from the same

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-81-3"></span><span id="page-81-2"></span>**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_IpduM\_00114] Parameter Name** IpduMSegmentLength **Parent Container** [IpduMRxStaticSegment](#page-80-3) **Description** Length of the segment in bits.

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 2032 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 2031 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-81-1"></span>**10.2.17 IpduMSelectorField**

**SWS Item [ECUC\_IpduM\_00054] Container Name** IpduMSelectorField

**SWS Item [ECUC\_IpduM\_00160] Parameter Name** IpduMSelectorFieldLength **Parent Container** [IpduMSelectorField](#page-81-3)

**Type** EcucIntegerParamDef

**Parent Container** [IpduMRxIndication,](#page-76-2) [IpduMTxRequest](#page-65-2)

**Description** Length of the selector field in bits.

**Description** This contains the location and the length of the selector field.

<span id="page-81-0"></span>5

82 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**SWS Item [ECUC\_IpduM\_00159] Parameter Name** IpduMSegmentPosition **Parent Container** [IpduMRxStaticSegment](#page-80-3)

**Type** EcucIntegerParamDef

**Description** Segments bit position in the multiplexed Pdu.

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Range: 0..63 for CAN/ LIN I-PDUs, 0..511 for CAN FD I-PDUs, 0..2031 for FlexRay

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

83 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Range** 1 .. 16 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 2031 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00161] Parameter Name** IpduMSelectorFieldPosition **Parent Container** [IpduMSelectorField](#page-81-3)

**Type** EcucIntegerParamDef

**Description** Selector field bit position in the multiplexed Pdu.

I-PDUs.

**Value Configuration Class**

IPDUM\_HEADERTYPE\_LONG: EcucEnumerationLiteralDef IPDUM\_HEADERTYPE\_SHORT: EcucEnumerationLiteralDef

+destination

+literal

+literal

+literal

IPDUM\_HEADERTYPE\_NONE: EcucEnumerationLiteralDef

IPDUM\_PROCESSING\_DEFERRED: EcucEnumerationLiteralDef IPDUM\_PROCESSING\_IMMEDIATE: EcucEnumerationLiteralDef

IpduMContainedRxInContainerPduRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

IpduMContainedRxPduRef: EcucReferenceDef IpduMContainedRxPduShortHeaderId: EcucIntegerParamDef

IpduMContainedRxPduLongHeaderId: EcucIntegerParamDef

> IpduMContainedPduOffset: EcucIntegerParamDef

IpduMPduUpdateBitPosition: EcucIntegerParamDef

min = 1 max = 16777215 lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

**Figure 10.7: Configuration Overview RxContainer**

84 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

+parameter

+reference

+parameter

+reference

+literal

+literal

+parameter

IPDUM\_ACCEPT\_CONFIGURED: EcucEnumerationLiteralDef IPDUM\_ACCEPT\_ALL: EcucEnumerationLiteralDef

IpduMContainerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> IpduMConfig: EcucParamConfContainerDef

+subContainer

IpduMMainFunctionRx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

IpduMMainFunctionRxRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+destination

IpduMContainedRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IpduMContainerRxPduRef: EcucReferenceDef IpduMContainerRxHandleId: EcucIntegerParamDef

IpduMContainerQueueSize: EcucIntegerParamDef

IpduMContainerPduProcessing: EcucEnumerationParamDef

IpduMContainerRxAcceptContainedPdu: EcucEnumerationParamDef

min = 1 max = 255 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 withAuto = true symbolicNameValue = true IpduMContainerHeaderSize: EcucEnumerationParamDef

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+destination

+subContainer

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

IpduMContainedTxPduConfirmation: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

IPDUM\_TRIGGER\_NEVER: EcucEnumerationLiteralDef IPDUM\_TRIGGER\_ALWAYS: EcucEnumerationLiteralDef

> IPDUM\_COLLECT\_QUEUED: EcucEnumerationLiteralDef IPDUM\_COLLECT\_LAST\_IS\_BEST: EcucEnumerationLiteralDef

> > IpduMContainedPduOffset: EcucIntegerParamDef

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

IpduMContainerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IpduMContainedTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IpduMContainerTxPduRef: EcucReferenceDef

+reference

+destination

+reference

+reference

+parameter

+parameter

IpduMContainedTxInContainerPduRef: EcucReferenceDef

IpduMContainedTxPduRef: EcucReferenceDef

IpduMContainedTxPduHandleId: EcucIntegerParamDef

IpduMContainedTxPduSendTimeout: EcucFloatParamDef

IpduMContainedTxPduTrigger: EcucEnumerationParamDef

IpduMContainedTxPduPriority: EcucIntegerParamDef

IpduMContainedTxPduCollectionSemantics: EcucEnumerationParamDef

+literal

+literal

+parameter

+literal

+literal

+parameter

IpduMPduUpdateBitPosition: EcucIntegerParamDef

**Figure 10.8: Configuration Overview Contained Rx Pdu**

85 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 defaultValue = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 withAuto = true symbolicNameValue = true IpduMContainedPduHeaderId: EcucIntegerParamDef

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-85-0"></span>**10.2.18 IpduMContainerRxPdu**

**Parent Container** [IpduMConfig](#page-59-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00184] Parameter Name** IpduMContainerPduProcessing

**Parent Container** [IpduMContainerRxPdu](#page-85-6)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Range**

**SWS Item [ECUC\_IpduM\_00188] Container Name** IpduMContainerRxPdu

**SWS Item [ECUC\_IpduM\_00183] Parameter Name** IpduMContainerHeaderSize **Parent Container** [IpduMContainerRxPdu](#page-85-6)

**Type** EcucEnumerationParamDef

**Description** Configuration of a receiver ContainerPdu which may collect several ContainedPdus.

**Description** Defines the layout of the header information (header id and length).

<span id="page-85-6"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

IPDUM\_HEADERTYPE\_LONG Header size is 64 bit:

IPDUM\_HEADERTYPE\_NONE Static Container Layout

IPDUM\_HEADERTYPE\_SHORT Header size is 32 bit:

**Description** Defines whether the handling of this ContainerPdu shall be done in the context of the

86 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

IPDUM\_PROCESSING\_

IPDUM\_PROCESSING\_

<span id="page-85-7"></span>DEFERRED

<span id="page-85-5"></span>IMMEDIATE

**Range** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

caller (IMMEDIATE) or in the next call to IpduM\_MainFunctionRx (DEFERRED).

<span id="page-85-4"></span>–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-85-2"></span><span id="page-85-1"></span>• Header Id 32 bit • Dlc 32 bit

<span id="page-85-8"></span><span id="page-85-3"></span>**Tags:** atp.Status=draft

• Header Id 24 bit • Dlc 8 bit

**SWS Item [ECUC\_IpduM\_00185] Parameter Name** IpduMContainerQueueSize **Parent Container** [IpduMContainerRxPdu](#page-85-6)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 255 **Default value** 1 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00187] Parameter Name** IpduMContainerRxHandleId **Parent Container** [IpduMContainerRxPdu](#page-85-6)

**Description** Handle Id used by the PduR for RxIndication.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

5

87 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_IpduM\_00186]**

**Parent Container** [IpduMContainerRxPdu](#page-85-6)

**Type** EcucEnumerationParamDef

**Parameter Name** IpduMContainerRxAcceptContainedPdu

closed set.

**Description** Defines a local queue for handling of each ContainerPdu. Defined in number of instances of this ContainerPdu.

**Description** Defines for the received IpduMContainerRxPdu whether the list of referencing Ipdu

<span id="page-86-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

MContainedRxPdus (via the reference IpduMContainedPduContainerRefRx) is a

IPDUM\_ACCEPT\_ALL The IpduMContainedRxPdus which are

IPDUM\_ACCEPT\_CONFIGURED Only the IpduMContainedRxPdus which are

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-86-3"></span><span id="page-86-1"></span>referencing this IpduMContainerRxPdu are expected inside this IpduMContainerRxPdu, but there may also occur other Pdus inside this Ipdu MContainerRxPdu as well. This also supports the case where no IpduMContainedRxPdu references the IpduMContainerRxPdu.

<span id="page-86-2"></span>referencing this IpduMContainerRxPdu are expected inside this IpduMContainerRxPdu.

4

**Link time** –

**Post-build time** –

**Description** Reference to the Pdu which represents the container and is used for reception.

**Description** Reference to the IpduM\_MainFunctionRx instance this container PDU belongs to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-87-1"></span>5

88 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

withAuto = true

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Mandatory, if more than one IpduM\_MainFunctionRx is defined.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-87-0"></span>**10.2.19 IpduMContainedRxPdu**

**Parent Container** [IpduMConfig](#page-59-1)

**SWS Item [ECUC\_IpduM\_00174] Container Name** IpduMContainedRxPdu

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_IpduM\_00189] Parameter Name** IpduMContainerRxPduRef **Parent Container** [IpduMContainerRxPdu](#page-85-6)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_IpduM\_00212] Parameter Name** IpduMMainFunctionRxRef **Parent Container** [IpduMContainerRxPdu](#page-85-6)

**Type** Reference to [IpduMMainFunctionRx](#page-100-2)

**Value Configuration Class**

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: - only valid if IpduMContainerHeaderSize is set to IPDUM\_ HEADERTYPE\_NONE. - only the ContainedPdu with the highest offset within a

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Only valid if IpduMContainerHeaderSize is set to IPDUM\_

89 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-88-0"></span>ContainerPdu may have variable length.

**Description** LongHeader Id which is part of the ContainerPdu when this ContainedPdu is inside.

HEADERTYPE\_LONG

**Description** Configuration of a received contained Pdu.

**Description** Static offset (in bytes) of the ContainedPdu.

**Tags:** atp.Status=draft

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00203]**

**Parent Container** [IpduMContainedRxPdu](#page-87-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Parameter Name** IpduMContainedRxPduLongHeaderId

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00206] Parameter Name** IpduMContainedPduOffset **Parent Container** [IpduMContainedRxPdu](#page-87-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_IpduM\_00202]**

**Parent Container** [IpduMContainedRxPdu](#page-87-1)

**Type** EcucIntegerParamDef

**Range** 1 .. 16777215

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00173]**

**Parent Container** [IpduMContainedRxPdu](#page-87-1)

**Parameter Name** IpduMContainedRxInContainerPduRef

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00207] Parameter Name** IpduMPduUpdateBitPosition **Parent Container** [IpduMContainedRxPdu](#page-87-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** IpduMContainedRxPduShortHeaderId

**Description** ShortHeader Id which is part of the ContainerPdu when this ContainedPdu is inside.

<span id="page-89-2"></span>HEADERTYPE\_SHORT

**Tags:** atp.Status=draft

HEADERTYPE\_NONE.

**Description** This value specifies where the PDU's Update-Bit is stored in the Container PDU (bit location of PDU's Update-Bit in the Container PDU).

<span id="page-89-0"></span>5

90 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-89-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Only valid if IpduMContainerHeaderSize is set to IPDUM\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: - only valid if IpduMContainerHeaderSize is set to IPDUM\_

4 **Description** Optional reference to an IpduMContainerRxPdu this IpduMContainedRxPdu may be

RxInContainerPduRef shall NOT be defined.

**Description** Reference to the Pdu which represents this ContainedPdu and is used for reception

91 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

the IpduMContainedRxInContainerPduRef shall be defined.

If this IpduMContainedRxPdu shall be received in exactly one IpduMContainerRxPdu with IpduMContainerRxAcceptContainedPdu=IPDUM\_ACCEPT\_CONFIGURED then

If this IpduMContainedRxPdu can be received in any IpduMContainerRxPdu with Ipdu MContainerRxAcceptContainedPdu=IPDUM\_ACCEPT\_ALL then the IpduMContained

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

received in.

**Type** Reference to [IpduMContainerRxPdu](#page-85-6)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_IpduM\_00175] Parameter Name** IpduMContainedRxPduRef **Parent Container** [IpduMContainedRxPdu](#page-87-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

indication.

**Multiplicity Configuration Class**

**Value Configuration Class**

IpduMMainFunctionTx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> > +destination

IPDUM\_HEADERTYPE\_LONG: EcucEnumerationLiteralDef IPDUM\_HEADERTYPE\_SHORT: EcucEnumerationLiteralDef

+destination

+destination

IPDUM\_HEADERTYPE\_NONE: EcucEnumerationLiteralDef

> IPDUM\_DIRECT: EcucEnumerationLiteralDef IPDUM\_TRIGGERTRANSMIT: EcucEnumerationLiteralDef

> > IpduMContainerQueueSize: EcucIntegerParamDef

IpduMContainedTxInContainerPduRef: EcucReferenceDef

IpduMContainedTxPduRef: EcucReferenceDef

min = 1 max = 255 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+literal

+literal

+reference

+reference

IpduMContainerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0

IpduMConfig: EcucParamConfContainerDef

+subContainer

upperMultiplicity = \* IpduMContainerTxPduRef:

+reference

+reference

+parameter

+parameter

EcucReferenceDef

IpduMMainFunctionTxRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

IpduMContainerTxHandleId: EcucIntegerParamDef

IpduMContainerTxFirstContainedPduTrigger: EcucBooleanParamDef

+literal

+literal

+literal

IpduMContainerTxSizeThreshold: EcucIntegerParamDef

IpduMContainerTxTriggerMode: EcucEnumerationParamDef

IpduMUnusedAreasDefault: EcucIntegerParamDef

IpduMContainerTxSendTimeout: EcucFloatParamDef

IpduMContainedTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.9: Configuration Overview TxContainer**

92 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

min = 0 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+destination

+subContainer

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true IpduMContainerHeaderSize: EcucEnumerationParamDef

> min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-92-0"></span>**10.2.20 IpduMContainerTxPdu**

**Parent Container** [IpduMConfig](#page-59-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** 1 .. 255 **Default value** 1 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00185] Parameter Name** IpduMContainerQueueSize **Parent Container** [IpduMContainerTxPdu](#page-92-6)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Range**

**SWS Item [ECUC\_IpduM\_00192] Container Name** IpduMContainerTxPdu

**SWS Item [ECUC\_IpduM\_00183] Parameter Name** IpduMContainerHeaderSize **Parent Container** [IpduMContainerTxPdu](#page-92-6)

**Type** EcucEnumerationParamDef

**Description** Configuration of a transmitted container Pdu.

**Description** Defines the layout of the header information (header id and length).

<span id="page-92-6"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

IPDUM\_HEADERTYPE\_LONG Header size is 64 bit:

IPDUM\_HEADERTYPE\_NONE Static Container Layout

IPDUM\_HEADERTYPE\_SHORT Header size is 32 bit:

**Description** Defines a local queue for handling of each ContainerPdu. Defined in number of instances of this ContainerPdu.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

93 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-92-5"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-92-3"></span><span id="page-92-2"></span>• Header Id 32 bit • Dlc 32 bit

<span id="page-92-4"></span><span id="page-92-1"></span>**Tags:** atp.Status=draft

• Header Id 24 bit • Dlc 8 bit

<span id="page-93-0"></span>4

**Description** Defines if the transmission of this IpduMContainerTxPdu shall be requested right after the first IpduMContainedTxPdu was put into it.

**Description** Handle Id used by the PduR for TxConfirmation and for TriggerTransmit of the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** When this timeout expires the ContainerPdu is triggered for sending. The respective

<span id="page-93-1"></span>5

94 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

timer is started when the first Pdu is put into the ContainerPdu. Defined in seconds.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

ContainerPdu.

withAuto = true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** –

**SWS Item [ECUC\_IpduM\_00194]**

**Parent Container** [IpduMContainerTxPdu](#page-92-6)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Parameter Name** IpduMContainerTxSendTimeout

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00199]**

**Parent Container** [IpduMContainerTxPdu](#page-92-6)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_IpduM\_00191] Parameter Name** IpduMContainerTxHandleId **Parent Container** [IpduMContainerTxPdu](#page-92-6)

**Parameter Name** IpduMContainerTxFirstContainedPduTrigger

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**Description** Defines the size threshold in bytes which, when exceeded, triggers the sending of the

not been reached yet.

**Description** Defines whether this ContainerPdu is fetched via trigger transmit.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: only valid if IpduMContainerHeaderSize is set to IPDUM\_

<span id="page-94-1"></span>IPDUM\_DIRECT The IpduM sends this ContainerPdu when this

IPDUM\_TRIGGERTRANSMIT This ContainerPdu is stored in the IpduM and

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

95 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-94-3"></span><span id="page-94-2"></span>ContainerPdu is triggered.

fetched via trigger transmit.

HEADERTYPE\_SHORT or IPDUM\_HEADERTYPE\_LONG

<span id="page-94-0"></span>ContainerPdu although the maxium Pdu size (PduLength parameter of Pdu object) has

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_IpduM\_00196] Parameter Name** IpduMContainerTxTriggerMode

**Parent Container** [IpduMContainerTxPdu](#page-92-6)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00195]**

**Parent Container** [IpduMContainerTxPdu](#page-92-6)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parameter Name** IpduMContainerTxSizeThreshold

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00208] Parameter Name** IpduMUnusedAreasDefault **Parent Container** [IpduMContainerTxPdu](#page-92-6)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00193] Parameter Name** IpduMContainerTxPduRef **Parent Container** [IpduMContainerTxPdu](#page-92-6)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_IpduM\_00214] Parameter Name** IpduMMainFunctionTxRef **Parent Container** [IpduMContainerTxPdu](#page-92-6)

**Type** Reference to [IpduMMainFunctionTx](#page-101-2)

**Description** IpduM fills not updated areas of the Container PDU with this byte-pattern.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Only valid if IpduMContainerHeaderSize is set to IPDUM\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Mandatory, if more than one IpduM\_MainFunctionTx is defined.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to the Pdu which represents the container and is used for transmission.

**Description** Reference to the IpduM\_MainFunctionTx instance this container PDU belongs to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

96 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

HEADERTYPE\_NONE / should be aligned to bus-specific padding value if available.

<span id="page-95-0"></span>**Tags:** atp.Status=draft

<span id="page-96-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: only valid if IpduMContainerHeaderSize is set to IPDUM\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: - only valid if IpduMContainerHeaderSize is set to IPDUM\_ HEADERTYPE\_NONE. - only the ContainedPdu with the highest offset within a

ContainerPdu may have variable length.

97 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-96-1"></span>HEADERTYPE\_SHORT or IPDUM\_HEADERTYPE\_LONG.

**Description** Header Id which is part of the ContainerPdu when this ContainedPdu is inside.

<span id="page-96-0"></span>**10.2.21 IpduMContainedTxPdu**

**Parent Container** [IpduMConfig](#page-59-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00206] Parameter Name** IpduMContainedPduOffset **Parent Container** [IpduMContainedTxPdu](#page-96-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Static offset (in bytes) of the ContainedPdu.

**Tags:** atp.Status=draft

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_IpduM\_00177] Container Name** IpduMContainedTxPdu

**SWS Item [ECUC\_IpduM\_00172] Parameter Name** IpduMContainedPduHeaderId **Parent Container** [IpduMContainedTxPdu](#page-96-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Description** Configuration of a sender ContainedPdu.

<span id="page-97-0"></span>The IpduMContainedTxPdu data will be fetched via TriggerTransmit just before the transmission

stored to the IpduMContainerTxPdu in the

<span id="page-97-4"></span>context of the Transmit API.

<span id="page-97-3"></span>executes.

IPDUM\_COLLECT\_QUEUED The IpduMContainedTxPdu data will instantly be

provided. If set to TRUE a TxConfirmation is issued. It is not used when an I-PDU is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_IpduM\_00198]**

**Parent Container** [IpduMContainedTxPdu](#page-96-2)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Range** 0 .. 65535

**SWS Item [ECUC\_IpduM\_00179]**

**Parent Container** [IpduMContainedTxPdu](#page-96-2)

**Parameter Name** IpduMContainedTxPduHandleId

**Description** Handle Id of the ContainedPdu.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00178]**

**Parent Container** [IpduMContainedTxPdu](#page-96-2)

**Type** EcucBooleanParamDef

**Parameter Name** IpduMContainedTxPduConfirmation

**Value Configuration Class**

**Range**

**Parameter Name** IpduMContainedTxPduCollectionSemantics

<span id="page-97-1"></span>BEST

<span id="page-97-2"></span>queued semantics.

IPDUM\_COLLECT\_LAST\_IS\_

**Description** Defines whether this IpduMContainedTxPdu shall be collected using a last-is-best or

**Description** This Parameter determines whether for this contained I-PDU a TxConfirmation shall be

If this Parameter is omitted, the default value shall be used.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

requested using the trigger transmit API.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

5

98 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-98-1"></span>4

**Link time** – **Post-build time** –

**Description** Defines a priority of a ContainedTxPdu. 255 represents the lowest priority and 0

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-98-0"></span>MContainedTxPduPriorityHandling is set to TRUE.

**Description** Defines a ContainedPdu specific sender timeout which can reduce the ContainerPdu

dependency: The IpduMContainedTxPduPriority shall only be considered if Ipdu

timer when this ContainedPdu is put inside the ContainerPdu. Defined in seconds.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

99 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

represent the highest priority.

withAuto = true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 255 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IpduM\_00181]**

**Parent Container** [IpduMContainedTxPdu](#page-96-2)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Parameter Name** IpduMContainedTxPduSendTimeout

**SWS Item [ECUC\_IpduM\_00210] Parameter Name** IpduMContainedTxPduPriority **Parent Container** [IpduMContainedTxPdu](#page-96-2)

**Type** EcucIntegerParamDef

<span id="page-99-2"></span><span id="page-99-1"></span><span id="page-99-0"></span>ContainerPdu (other trigger criteria might still trigger sending of the ContainerPdu).

**SWS Item [ECUC\_IpduM\_00182] Parameter Name** IpduMContainedTxPduTrigger **Parent Container** [IpduMContainedTxPdu](#page-96-2)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00176]**

**Parent Container** [IpduMContainedTxPdu](#page-96-2)

**Parameter Name** IpduMContainedTxInContainerPduRef

**Type** Reference to [IpduMContainerTxPdu](#page-92-6)

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00207] Parameter Name** IpduMPduUpdateBitPosition **Parent Container** [IpduMContainedTxPdu](#page-96-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

**Range**

**Description** Defines whether this Pdu triggers the sending of the ContainerPdu.

IPDUM\_TRIGGER\_ALWAYS This Pdu directly triggers the sending of the ContainerPdu.

IPDUM\_TRIGGER\_NEVER This Pdu does not triggers the sending of the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-99-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: - only valid if IpduMContainerHeaderSize is set to IPDUM\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** This value specifies where the PDU's Update-Bit is stored in the Container PDU (bit location of PDU's Update-Bit in the Container PDU).

**Tags:** atp.Status=draft

<span id="page-99-4"></span>HEADERTYPE\_NONE.

**Description** Reference to the container Pdu which this contained Pdu shall be collected in.

100 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**SWS Item [ECUC\_IpduM\_00180] Parameter Name** IpduMContainedTxPduRef **Parent Container** [IpduMContainedTxPdu](#page-96-2)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-100-0"></span>**10.2.22 IpduMMainFunctionRx**

**Parent Container** [IpduMConfig](#page-59-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_IpduM\_00211] Container Name** IpduMMainFunctionRx

**SWS Item [ECUC\_IpduM\_00216] Parameter Name** IpduMMainRxTimeBase **Parent Container** [IpduMMainFunctionRx](#page-100-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Description** Reference to the Pdu which represents this ContainedPdu and is used for transmission.

**Description** Each element of this container defines one instance IpduM\_MainFunctionRx, in case multi-core distribution feature is active.

**Description** The period between successive calls to according instance of IpduM\_MainFunctionRx

scheduled according to the value configured here.

**Pre-compile time** X All Variants

timing handling is implementation specific.

**Link time** –

**Post-build time** –

101 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-100-1"></span>in seconds. This parameter may be used by the IpduM generator to transform the values of the reception related timing configuration parameters of the IpduM module to internal implementation specific counter or tick values. The IpduM module's internal

The IpduM module (generator) may rely on the fact that IpduM\_MainFunctionRx is

**Link time** –

**Post-build time** –

<span id="page-100-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_IpduM\_00215] Parameter Name** IpduMMainRxPartitionRef **Parent Container** [IpduMMainFunctionRx](#page-100-2)

**Type** Reference to EcucPartition

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-101-0"></span>**10.2.23 IpduMMainFunctionTx**

**Parent Container** [IpduMConfig](#page-59-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Range** ]0 .. INF[ **Default value** –

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_IpduM\_00213] Container Name** IpduMMainFunctionTx

**SWS Item [ECUC\_IpduM\_00218] Parameter Name** IpduMMainTxTimeBase **Parent Container** [IpduMMainFunctionTx](#page-101-2)

**Type** EcucFloatParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

assigned to.

**Description** Reference to EcucPartition, where the according IpduM\_MainFunction instance is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Each element of this container defines one instance IpduM\_MainFunctionTx, in case

**Link time** –

**Post-build time** –

**Description** The period between successive calls to IpduM\_MainFunctionTx in seconds. This

scheduled according to the value configured here.

5

102 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

handling is implementation specific.

**Pre-compile time** X All Variants

<span id="page-101-2"></span>multi-core distribution feature is active (mutual exclusive to ComTimeBase).

<span id="page-101-1"></span>parameter may be used by the IpduM generator to transform the values of the reception related timing configuration parameters of the IpduM module to internal implementation specific counter or tick values. The IpduM module's internal timing

The IpduM module (generator) may rely on the fact that IpduM\_MainFunctionTx is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

**Description** Reference to EcucPartition, where the according IpduM\_MainFunction instance is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

**Description** Additional published parameters not covered by CommonPublishedInformation

<span id="page-102-2"></span>5

103 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-102-3"></span>since they are published information.

<span id="page-102-4"></span>container. Note that these parameters do not have any configuration class setting,

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-102-0"></span>**10.3 Published Information**

<span id="page-102-1"></span>**10.3.1 IpduMPublishedInformation**

**Parent Container** [IpduM](#page-58-1)

**Configuration Parameters**

**SWS Item [ECUC\_IpduM\_00141] Container Name** IpduMPublishedInformation

**SWS Item [ECUC\_IpduM\_00142] Parameter Name** IpduMRxDirectComInvocation **Parent Container** [IpduMPublishedInformation](#page-102-4)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IpduM\_00217] Parameter Name** IpduMMainTxPartitionRef **Parent Container** [IpduMMainFunctionTx](#page-101-2)

**Type** Reference to EcucPartition

assigned to.

**Value Configuration Class**

4

IpduM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

IpduMPublishedInformation: EcucParamConfContainerDef

IpduMRxDirectComInvocation: EcucBooleanParamDef

**Figure 10.10: IpduMPublishedInformation**

<span id="page-103-3"></span>**[SWS\_IpduM\_00011]** dThe number of values used of the selector field, i.e. values used to distinguish between different I-PDU layouts, does not have to be the whole

values; it shall be allowed to use only an arbitrary subset of these values. The used

<span id="page-103-4"></span>**[SWS\_IpduM\_00224]** dAll static and dynamic parts shall be configured to allocate exactly the same bits in the multiplexed and the de-multiplexed I-PDUs.c*[\(SRS\\_IpduM\\_-](#page-16-1)*

104 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

+parameter

+container

**Description** If set to TRUE the COM invocation optimization as defined in IPDUM140 is

implemented.

**Value Configuration Class Published Information** X All Variants

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-103-0"></span>**10.4 Configuration Rules**

subset needs no to be contiguous.

*[02816,](#page-16-1) [SRS\\_IpduM\\_02817\)](#page-16-6)*

range of possible values.c*[\(SRS\\_IpduM\\_02803\)](#page-15-19)*

<span id="page-103-2"></span>**10.4.2 Placement of static and dynamic parts**

Example: The size of a selector field with 3 bits leads to 2

<span id="page-103-1"></span>**10.4.1 Selector Field**

**Type** EcucBooleanParamDef

AUTOSAR CP R23-11

<sup>3</sup> possible selector field

The above requirement assures that the IpduM does not need to shift or swap any bits or bytes but is able to construct the (de-) multiplexed I-PDUs by masking and copying operations. The IpduM handles all segments as opaque data and performs no

<span id="page-104-2"></span>**[SWS\_IpduM\_00219]** dIpduM shall reject configurations in which the transmit properties (see [IpduMContainedTxPduCollectionSemantics](#page-97-0)) of the contained I-PDUs which are assigned to a specific Container PDU are mixed. A Container PDU shall contain either solely I-PDUs with [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-97-1) or solely I-PDUs

Container PDUs that have only I-PDUs assigned with [IPDUM\\_COLLECT\\_LAST\\_IS\\_-](#page-97-1)

<span id="page-104-3"></span>**[SWS\_IpduM\_00260]** dIpduM shall reject configurations in which contained I-PDUs have [IpduMContainedTxPduCollectionSemantics](#page-97-0) set to [IPDUM\\_COLLECT\\_-](#page-97-1) [LAST\\_IS\\_BEST](#page-97-1) and the according Container PDU has queue ([IpduMContain-](#page-86-0)

<span id="page-104-1"></span>**[SWS\_IpduM\_00230]** dIpduM shall reject configurations in which contained I-PDU supporting MetaData have a different MetaDataType from the MetaDataType of the

The above requirement implies that multiple contained I-PDUs supporting MetaData

<span id="page-104-4"></span>**[SWS\_IpduM\_00238]**{DRAFT} dFor a Container PDU with [IpduMContainerHead](#page-85-1)[erSize](#page-85-1) set to [IPDUM\\_HEADERTYPE\\_NONE](#page-92-4), all contained I-PDUs shall have [IpduM-](#page-97-0)[ContainedTxPduCollectionSemantics](#page-97-0) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_-](#page-97-1)

<span id="page-104-6"></span>**[SWS\_IpduM\_00241]**{DRAFT} dFor a Container PDU with [IpduMContainerHead](#page-85-1)[erSize](#page-85-1) set to [IPDUM\\_HEADERTYPE\\_NONE](#page-92-4), all contained I-PDUs shall have a config-

<span id="page-104-7"></span>**[SWS\_IpduM\_00242]**{DRAFT} dFor a Container PDU with [IpduMContainerHead](#page-85-1)[erSize](#page-85-1) set to [IPDUM\\_HEADERTYPE\\_NONE](#page-92-4) and [IpduMUnusedAreasDefault](#page-95-0) not set, all contained I-PDUs shall have a configured [IpduMPduUpdateBitPosition](#page-99-3).c

<span id="page-104-5"></span>**[SWS\_IpduM\_00240]**{DRAFT} dContained I-PDUs with a configured [IpduMPduUp](#page-99-3)[dateBitPosition](#page-99-3) shall only be assigned to Container PDUs with [IpduMContain-](#page-92-3)

<span id="page-104-8"></span>**[SWS\_IpduM\_00246]**{DRAFT} dOnly the last contained IPdu (according to [IpduM-](#page-96-1)[ContainedPduOffset](#page-96-1)) of a ContainerIPdu with static container layout (i.e. [Ip](#page-92-3)[duMContainerHeaderSize](#page-92-3) set to [IPDUM\\_HEADERTYPE\\_NONE](#page-92-4)) may be a dynamic

105 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

[erHeaderSize](#page-92-3) set to [IPDUM\\_HEADERTYPE\\_NONE](#page-92-4).c*[\(SRS\\_IpduM\\_02825\)](#page-17-1)*

endianness or sign conversion of the copied data.

<span id="page-104-0"></span>**10.4.3 Multiple PDU to Container Mapping**

[BEST](#page-97-1) semantic to can be realized buffer efficiently.

Container PDU.c*[\(SRS\\_IpduM\\_02820\)](#page-16-7)*

[BEST](#page-97-1).c*[\(SRS\\_IpduM\\_02825\)](#page-17-1)*

*[\(SRS\\_IpduM\\_02825\)](#page-17-1)*

with [IPDUM\\_COLLECT\\_QUEUED](#page-97-3) semantic.c*[\(SRS\\_IpduM\\_02821\)](#page-16-9)*

[erQueueSize](#page-86-0) is available) configured.c*[\(SRS\\_IpduM\\_02821\)](#page-16-9)*

ured [IpduMContainedPduOffset](#page-96-1).c*[\(SRS\\_IpduM\\_02825\)](#page-17-1)*

assigned to the same Container PDU have the same MetaDataType.

length PDU (i.e, a PDU that at runtime may exhibit a length different from the one statically configured via Pdu.length of the respective Pdu). All other contained PDUs of a ContainerIPdu with static container layout have to be static length PDUs.c*[\(SRS\\_Ip-](#page-17-1)*

This constraint is in line with similar constraints in Com ([SWS\_Com\_00754] and

<span id="page-105-2"></span>**[SWS\_IpduM\_00245]**{DRAFT} dAll [IpduMPduUpdateBitPosition](#page-99-3)s shall be con-

**[SWS\_IpduM\_CONSTR\_00263]** dThe [IpduMContainedTxPduPriorityHan](#page-60-1)[dling](#page-60-1) shall be set to TRUE, if at least one [IpduMContainerTxPdu](#page-92-6) is referenced by at least two [IpduMContainedTxPdu](#page-96-2) via [IpduMContainedTxInContain](#page-99-4)[erPduRef](#page-99-4) and the configured [IpduMContainedTxPduPriority](#page-98-1) of those

Note: If all [IpduMContainedTxPdu](#page-96-2) which refer to the same [IpduMContainerTx-](#page-92-6)[Pdu](#page-92-6) have the same [IpduMContainedTxPduPriority](#page-98-1) set and this applies to all configured [IpduMContainedTxPdu](#page-96-2)s, then a prioritization cannot be performed. In this case, this is even true, if the configured [IpduMContainedTxPduPriority](#page-98-1) differ

<span id="page-105-1"></span>**[SWS\_IpduM\_00248]** dAll contained I-Pdus with Collection Semantic [IPDUM\\_-](#page-97-1) [COLLECT\\_LAST\\_IS\\_BEST](#page-97-1) and [IpduMContainedTxPduPriorityHandling](#page-60-1) is set to TRUE, shall have an [IpduMContainedTxPduPriority](#page-98-1). If the [IpduMCon](#page-98-1)[tainedTxPduPriority](#page-98-1) is not configured, the [IpduMContainedTxPduPriority](#page-98-1)

106 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

shall be set to default value 255 (lowest available priority).c*[\(SRS\\_IpduM\\_02823\)](#page-17-0)*

figured to their own not otherwise occupied bit position.c*[\(SRS\\_IpduM\\_02825\)](#page-17-1)*

[SWS\_Com\_00755]) and in the FrIf ([SWS\_FrIf\_05244]).

[IpduMContainedTxPdu](#page-96-2) differ from each other.c*()*

*[duM\\_02825\)](#page-17-1)*

<span id="page-105-0"></span>**10.4.4 Priority**

per [IpduMContainerTxPdu](#page-92-6).

<span id="page-106-0"></span>**A History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**According to AUTOSAR Release R23-11**

<span id="page-106-2"></span>**A.1.1 Added Specification Items in R23-11**

<span id="page-106-3"></span>**A.1.2 Changed Specification Items in R23-11**

<span id="page-106-4"></span>**A.1.3 Deleted Specification Items in R23-11**

<span id="page-106-5"></span>**A.1.4 Added Constraints in R23-11**

<span id="page-106-6"></span>**A.1.5 Changed Constraints in R23-11**

<span id="page-106-7"></span>**A.1.6 Deleted Constraints in R23-11**

none

[00254\]](#page-30-0)

none

none

none

none

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-106-1"></span>**A.1 Constraint and Specification Item History of this Document**

[\[SWS\\_IpduM\\_00232\]](#page-27-5) [\[SWS\\_IpduM\\_00235\]](#page-37-3) [\[SWS\\_IpduM\\_00241\]](#page-104-6) [\[SWS\\_IpduM\\_-](#page-30-0)

107 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-107-0"></span>**B Not applicable requirements**

*BSW\_00325, SRS\_BSW\_00314, SRS\_BSW\_00377)*

**[SWS\_IpduM\_NA]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00171, SRS\_BSW\_00375, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00427, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_- BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_- BSW\_00386, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164, SRS\_-*

108 of 108 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer