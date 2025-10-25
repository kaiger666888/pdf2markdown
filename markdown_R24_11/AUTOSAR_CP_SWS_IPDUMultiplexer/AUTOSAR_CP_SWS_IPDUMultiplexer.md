**Document Title** Specification of I-PDU Multiplexer

**Document Change History**

• No content changes

"CP"

PDUs

semantic

sections

multiplicity

5

1 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

• Fixed error tables

• Converted to LATEX

• Added information about automatic

• Changed document name to include

• Clarified priority handling for contained

• Improved retransmission of PDUs

• Rework of assembly strategy of a ContainerIpdu that contains ContainedIpdus with Last-is-Best

• Shorting of IPDUs if possible

bypass for containers

• Avoid possible interpretation of queue

• Clarified [IpduMRxDynamicPart](#page-90-0) lower

• Improved the structure of the Error

handle IDs to configuration

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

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

**Document Identification No** 182

• Introduced BSW Distribution Concept

• Changed Document Status from Final to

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

[IpduMSelectorFieldLength](#page-95-0)

• No major functional change

• Editorial changes and minor corrections

Mapping

5

2 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

• Extension of

(CONC 643) as draft

• Header File Cleanup

• introduced static

• revised error definitions

draft

published

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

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

[\[SWS\\_IpduM\\_00143\]](#page-23-0) and [IPDUM154]

• Removed: [IPDUM013], [IPDUM030], [IPDUM050\_Conf], [IPDUM051\_Conf], [IPDUM063], [IPDUM064], [IPDUM065],

• Added: re-compile configuration variant (Chapter 10), [\[ECUC\\_IpduM\\_00162\]](#page-89-0),

[IPDUM072], [IPDUM099] and

[\[ECUC\\_IpduM\\_00163\]](#page-81-0), [ECUC\_IpudM\_00164] and [SWS\_IpduM\_00165]

[IPDUM154]

5

3 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

• Added configurable JIT-update

optional interfaces, [SWS\_IpduM\_00020], [SWS\_IpduM\_00027], [\[SWS\\_IpduM\\_00028\]](#page-51-0), [\[SWS\\_IpduM\\_00032\]](#page-52-0), [\[SWS\\_IpduM\\_00060\]](#page-56-0), [\[SWS\\_IpduM\\_00068\]](#page-22-0), [SWS\_IpduM\_00083], [\[SWS\\_IpduM\\_00104\]](#page-58-0), [\[ECUC\\_IpduM\\_00112\]](#page-91-0), [IPDUM117\_Conf],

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

• Signature for [IpduM\\_Transmit](#page-53-0) made

Administration

Administration

Administration

Administration • Initial release

4 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-10-0) 11

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other modules](#page-13-0) 14

[6 Requirements Tracing](#page-16-0) 17

[7 Functional specification](#page-19-0) 20

6 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

[7.1 General](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 I-PDU Multiplexing](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Definitions and Layout](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 General](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.3 Initialization](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.4 Transmission](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.4.1 Transmission request](#page-23-2) . . . . . . . . . . . . . . . . . . 24 [7.2.4.2 Transmission trigger](#page-24-0) . . . . . . . . . . . . . . . . . . 25 [7.2.4.3 Just-In-Time update of parts](#page-25-0) . . . . . . . . . . . . . . 26 [7.2.4.4 Transmission confirmation](#page-26-0) . . . . . . . . . . . . . . . 27 [7.2.5 Reception](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2.6 Metadata handling](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.3 Multiple-PDU-to-Container handling](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [7.3.1 Dynamic Container Layout](#page-28-1) . . . . . . . . . . . . . . . . . . . 29 [7.3.2 Static Container Layout](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [7.3.3 Transmission](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.3.3.1 Transmission request](#page-30-2) . . . . . . . . . . . . . . . . . . 31 [7.3.3.2 Transmission trigger condition](#page-31-0) . . . . . . . . . . . . . 32 [7.3.3.3 Assembly of Container PDUs](#page-32-0) . . . . . . . . . . . . . 33 [7.3.3.4 Transmission confirmation](#page-35-0) . . . . . . . . . . . . . . . 36 [7.3.3.5 Queueing](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . 36

[5.1 AUTOSAR OS](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 RTE \(BSW Scheduler\)](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.3 PDU Router](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.4 COM](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.5 File structure](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.5.1 Code file structure](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . 12 [3.2 Related specification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.3 Applicability to safety related environments](#page-12-3) . . . . . . . . . . . . . . . . 13

**Contents**

[7.3.3.6 Last-is-Best collection semantics](#page-37-0) . . . . . . . . . . . 38 [7.3.4 Transmission of Dynamic Containers](#page-38-0) . . . . . . . . . . . . . 39 [7.3.4.1 Queued collection semantics](#page-39-0) . . . . . . . . . . . . . 40 [7.3.4.2 Triggered Transmission and Last-is-Best semantics](#page-40-0) . 41

[7.3.5 Transmission of Static Containers](#page-42-0) . . . . . . . . . . . . . . . 43 [7.3.6 Reception](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.3.6.1 Queueing](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.3.7 Reception of Dynamic Containers](#page-45-0) . . . . . . . . . . . . . . . 46 [7.3.8 Reception of Static Containers](#page-47-0) . . . . . . . . . . . . . . . . . 48 [7.3.9 Errorhandling](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.3.10 Metadata handling](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.4 Basic Software Distribution](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.5 Error Classification](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.5.1 Development Errors](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . 50 [7.5.2 Runtime Errors](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.5.3 Production Errors](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.5.4 Extended Production Errors](#page-50-2) . . . . . . . . . . . . . . . . . . . 51

[8 API specification](#page-51-1) 52

[9 Sequence diagrams](#page-60-0) 61

[10 Configuration specification](#page-65-0) 66

7 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

[10.1 How to read this chapter](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [10.2 Containers and configuration parameters](#page-65-2) . . . . . . . . . . . . . . . . . 66 [10.2.1 Configuration overview](#page-66-0) . . . . . . . . . . . . . . . . . . . . . 67

[9.1 Transmission of a multiplexed I-PDU and Transmit confirmation](#page-60-1) . . . . 61 [9.2 Transmission of a multiplexed I-PDU without Trigger](#page-62-0) . . . . . . . . . . . 63 [9.3 Reception of the multiplexed I-PDU](#page-62-1) . . . . . . . . . . . . . . . . . . . . 63 [9.4 Trigger Transmit](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64

[8.1 Imported types](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.2 Type definitions](#page-51-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.2.1 IpduM\\_ConfigType](#page-51-4) . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.3 Function definitions](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.3.1 IpduM\\_Init](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.3.2 IpduM\\_GetVersionInfo](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . 54 [8.3.3 IpduM\\_Transmit](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.4 Callback notifications](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.4.1 IpduM\\_RxIndication](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . 55 [8.4.2 IpduM\\_TxConfirmation](#page-55-0) . . . . . . . . . . . . . . . . . . . . . 56 [8.4.3 IpduM\\_TriggerTransmit](#page-56-1) . . . . . . . . . . . . . . . . . . . . . 57 [8.5 Scheduled functions](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.6 Expected interfaces](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.6.1 Mandatory Interfaces](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . 59 [8.6.2 Optional Interfaces](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.6.3 Configurable interfaces](#page-59-1) . . . . . . . . . . . . . . . . . . . . . 60

[7.3.4.2.1 Order and re-sorting](#page-41-0) . . . . . . . . . . . . . . . 42

[10.2.2 IpduM](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [10.2.3 IpduMConfig](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [10.2.4 IpduMGeneral](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [10.2.5 IpduMTxPathway](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . 75 [10.2.6 IpduMTxRequest](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . 77 [10.2.7 IpduMTxDynamicPart](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . 81 [10.2.8 IpduMTxDynamicSegment](#page-82-0) . . . . . . . . . . . . . . . . . . . 83 [10.2.9 IpduMTxStaticPart](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . 84 [10.2.10 IpduMTxStaticSegment](#page-85-0) . . . . . . . . . . . . . . . . . . . . . 86 [10.2.11 IpduMRxPathway](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . 87 [10.2.12 IpduMRxIndication](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . 89 [10.2.13 IpduMRxDynamicPart](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . 91 [10.2.14 IpduMRxDynamicSegment](#page-91-1) . . . . . . . . . . . . . . . . . . . 92 [10.2.15 IpduMRxStaticPart](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . 94 [10.2.16 IpduMRxStaticSegment](#page-94-0) . . . . . . . . . . . . . . . . . . . . . 95 [10.2.17 IpduMSelectorField](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . 96 [10.2.18 IpduMContainerRxPdu](#page-98-0) . . . . . . . . . . . . . . . . . . . . . 99 [10.2.19 IpduMContainedRxPdu](#page-102-0) . . . . . . . . . . . . . . . . . . . . . 103 [10.2.20 IpduMContainerTxPdu](#page-107-0) . . . . . . . . . . . . . . . . . . . . . 108 [10.2.21 IpduMContainedTxPdu](#page-112-0) . . . . . . . . . . . . . . . . . . . . . 113 [10.2.22 IpduMMainFunctionRx](#page-117-0) . . . . . . . . . . . . . . . . . . . . . 118 [10.2.23 IpduMMainFunctionTx](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . 120 [10.3 Published Information](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [10.3.1 IpduMPublishedInformation](#page-120-1) . . . . . . . . . . . . . . . . . . . 121 [10.4 Configuration Rules](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [10.4.1 Selector Field](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [10.4.2 Placement of static and dynamic parts](#page-122-0) . . . . . . . . . . . . . 123 [10.4.3 Multiple PDU to Container Mapping](#page-122-1) . . . . . . . . . . . . . . 123 [10.4.4 Priority](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125

[A Not applicable requirements](#page-125-0) 126

[B Change History of AUTOSAR Traceable Items](#page-126-0) 127

[lease R24-11](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [B.1.1 Added Specification Items in R24-11](#page-126-2) . . . . . . . . . . . . . . 127 [B.1.2 Changed Specification Items in R24-11](#page-126-3) . . . . . . . . . . . . 127 [B.1.3 Deleted Specification Items in R24-11](#page-126-4) . . . . . . . . . . . . . 127 [B.1.4 Added Constraints in R24-11](#page-126-5) . . . . . . . . . . . . . . . . . . 127 [B.1.5 Changed Constraints in R24-11](#page-126-6) . . . . . . . . . . . . . . . . 127 [B.1.6 Deleted Constraints in R24-11](#page-126-7) . . . . . . . . . . . . . . . . . 127

[lease R23-11](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [B.2.1 Added Specification Items in R23-11](#page-127-1) . . . . . . . . . . . . . . 128 [B.2.2 Changed Specification Items in R23-11](#page-127-2) . . . . . . . . . . . . 128 [B.2.3 Deleted Specification Items in R23-11](#page-127-3) . . . . . . . . . . . . . 128 [B.2.4 Added Constraints in R23-11](#page-127-4) . . . . . . . . . . . . . . . . . . 128

[B.1 Traceable Item History of this Document According to AUTOSAR Re-](#page-126-1)

[B.2 Traceable Item History of this Document According to AUTOSAR Re-](#page-127-0)

8 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

[B.2.5 Changed Constraints in R23-11](#page-127-5) . . . . . . . . . . . . . . . . 128 [B.2.6 Deleted Constraints in R23-11](#page-127-6) . . . . . . . . . . . . . . . . . 128

9 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-9-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module I-PDU Multiplexer IpduM.

the contents of the multiplexed PDUs from each other.

nication system.

the selector field.

This specification describes the functionality, APIs and the configuration of the

PDU multiplexing means using the same PCI (Protocol Control Information) of a PDU (Protocol Data Unit) with more than one unique layout of its SDU (Service Data Unit). A selector field is a piece of the SDU of the multiplexed PDU. It is used to distinguish

Multiplexing of PDUs is currently known from CAN, but is not restricted to this commu-

On sender-side, the I-PDU Multiplexer module is responsible to combine appropriate I-PDUs from COM to new, multiplexed I-PDUs and send them back to the PDU Router. On receiver-side, it is responsible to interpret the content of multiplexed I-PDUs and provide COM with its appropriate separated I-PDUs taking into account the value of

10 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

IpduM I-PDU Multiplexer

multiplexed I-PDU see IpduM I-PDU

dynamic part see [\[2\]](#page-11-4)

selector field see [\[2\]](#page-11-4) signal see [\[3\]](#page-11-5) signal group see [\[3\]](#page-11-5) static part see [\[2\]](#page-11-4)

plexer module that are not included in the [\[1,](#page-11-3) AUTOSAR glossary].

instance of an I-PDU IpduM I-PDU with one specific layout and content

Container PDU PDU containing I-PDUs and headers

Instances of a Container Instances of the same Container PDU

COM I-PDU I-PDU assembled in the COM module out of COM Signals contained I-PDU I-PDU assembled into or extracted from a Container PDU

IpduM I-PDU I-PDU assembled in the IpduM module out of two COM I-PDUs

The glossary below includes acronyms and abbreviations relevant to the I-PDU Multi-

segment The static or dynamic part may consist of more than one piece. These pieces are

**Table 2.1: Descriptions of abbreviations and acronyms used in this document**

11 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

called segments. See also Chapter [7.2.1](#page-19-3) and Figure [7.1.](#page-20-0)

<span id="page-11-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-11-4"></span>[2] Specification of I-PDU Multiplexer

<span id="page-11-5"></span>[3] Specification of Communication AUTOSAR\_CP\_SWS\_COM

<span id="page-11-8"></span>[6] Layered Software Architecture

<span id="page-11-9"></span>[7] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-11-12"></span>[10] Specification of PDU Router

<span id="page-11-2"></span>**3.2 Related specification**

<span id="page-11-10"></span>[8] Requirements on I-PDU Multiplexer AUTOSAR\_CP\_RS\_IPDUMultiplexer

<span id="page-11-11"></span>[9] Specification of Diagnostic Event Manager

General], which is also valid for I-PDU Multiplexer.

quired specification for I-PDU Multiplexer.

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

AUTOSAR\_CP\_SWS\_IPDUMultiplexer

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-11-6"></span>[4] General Specification of Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-11-3"></span>[1] Glossary

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-7"></span>[5] Functional safety of electrical/electronic/programmable electronic safety-related systems - Part 1: General requirements (see Functional Safety and IEC 61508)

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-11-6) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

12 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-12-0"></span>**4 Constraints and assumptions**

<span id="page-12-2"></span>**4.2 Applicability to car domains**

taken into account. For more details, see [\[3\]](#page-11-5) and Chapter [7.2.4.1.](#page-23-2)

<span id="page-12-3"></span>**4.3 Applicability to safety related environments**

repeating certain process steps as required in the [\[5,](#page-11-7) IEC 61508].

ensured if two or more contained PDUs have each MDT configuration.

For transmission of multiplexed I-PDUs, minimum delay time observation cannot be

For transmission of container PDUs with static layout, minimum delay time cannot be

This document has been created in absence of a safety case and a safety plan. Thus, the direct results of this document can only be used within safety relevant systems after

13 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-12-1"></span>**4.1 Limitations**

No restrictions.

<span id="page-13-0"></span>**5 Dependencies to other modules**

the modules.

AUTOSAR[\[6\]](#page-11-8); see Figure [5.1.](#page-13-2)

<span id="page-13-1"></span>**5.1 AUTOSAR OS**

<span id="page-13-3"></span>**[SWS\_IpduM\_00107]**

*Upstream requirements:* [SRS\\_BSW\\_00429](#page-16-1)

dThe IpduM shall not directly access the AUTOSAR OS.c

This chapter lists all the features from other modules that are used by the AUTOSAR IpduM and functionalities that are provided by AUTOSAR IpduM to other modules.

Because the IpduM module deals with PDUs that are either sourced or sunk by other modules, care must be taken that shared configuration items are consistent between

The IpduM is arranged next to the PDU Router in the layered architecture of

<span id="page-13-2"></span>**Figure 5.1: I-PDU Multiplexer in the AUTOSAR Architecture**

14 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-14-0"></span>**5.2 RTE (BSW Scheduler)**

<span id="page-14-1"></span>**5.3 PDU Router**

PDU Router module:

<span id="page-14-2"></span>**5.4 COM**

more details see Chapter [8.6\)](#page-58-1):

The RTE includes the BSW-Scheduler (see [\[7\]](#page-11-9)).

• confirmation of I-PDUs which went out

sembled into a Container PDU

part of a multiplexed I-PDU

• Container PDUs to be disassembled

or [IpduMMainTxTimeBase](#page-119-1) respectively.

The IpduM module relies on the BSW-scheduler calling [IpduM\\_MainFunctionRx](#page-58-3) and [IpduM\\_MainFunctionTx](#page-57-1) at a period as configured in [IpduMMainRxTimeBase](#page-118-0)

The following summarizes the functionality IpduM needs from the PDU Router (for

The following list summarizes the functionality provided by the IpduM module for the

• indication interface for incoming I-PDUs, which are de-multiplexed and for incom-

• sending interface for to be multiplexed I-PDUs and I-PDUs, which are to be as-

The configuration of the PDU Router module (e.g. look-up tables) must be such that the I-PDUs, which belong to multiplexed I-PDUs and represent a static or a dynamic

The configuration of the PDU-Router module (e.g. look-up tables) must be such that

The configuration of the IpduM module relies on a corresponding configuration of the AUTOSAR COM module. For each multiplexed I-PDU, there need to be different I-

15 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

• I-PDUs, which consist of static and dynamic parts to be de-multiplexed

• I-PDUs, which are to be assembled into a Container PDU

• I-PDUs, which belong to multiplexed I-PDUs and represent a static or a dynamic

• sending interface for outgoing I-PDUs (Container or Multiplexed PDUs)

• indication of incoming multiplexed or contained I-PDUs

ing Container-PDUs, which are to be disassembled

part of a multiplexed I-PDU, are routed to the IpduM module.

• confirmation interface for transmitted I-PDUs

the relevant I-PDUs are routed to IpduM. These are:

PDUs for the static part and each layout of the dynamic part. For further information

The IpduM further assumes that the correct selector field values are already contained in the COM's modules I-PDU representing the dynamic parts. See also

The configuration of Container PDUs/ contained I-PDUs does not depend on the COM

16 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

configured in the COM module, see Chapter [7.1](#page-19-1) and especially Figure [7.1.](#page-20-0)

This IpduM SWS does not define the code file structure completely.

[\[SWS\\_IpduM\\_00098\]](#page-21-1).

<span id="page-15-0"></span>**5.5 File structure**

<span id="page-15-1"></span>**5.5.1 Code file structure**

configuration.

<span id="page-16-0"></span>**6 Requirements Tracing**

<span id="page-16-17"></span>**[SRS\_BSW\_00003]** All software modules shall provide

standard.

<span id="page-16-13"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-16-11"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-16-9"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-16-12"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-16-16"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-16-7"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-16-10"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

shall be configurable

<span id="page-16-4"></span>**[SRS\_IpduM\_02801]** The size in bits of the selector field

<span id="page-16-5"></span>**[SRS\_IpduM\_02802]** The position of the selector field

<span id="page-16-19"></span>**[SRS\_IpduM\_02803]** It shall be possible not to assign a

<span id="page-16-2"></span>**[SRS\_IpduM\_02807]** The I-PDU Multiplexer module shall

<span id="page-16-3"></span>**[SRS\_IpduM\_02809]** The initial values of the static part

field values

configuration

implementation

<span id="page-16-14"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-16-8"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-16-18"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be

The following tables reference the requirements specified in [\[8\]](#page-11-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

[\[SWS\\_IpduM\\_00037\]](#page-53-3)

[\[SWS\\_IpduM\\_00028\]](#page-51-0)

[\[SWS\\_IpduM\\_00032\]](#page-52-0)

[\[SWS\\_IpduM\\_00102\]](#page-51-5)

[\[SWS\\_IpduM\\_00032\]](#page-52-0)

[\[SWS\\_IpduM\\_00037\]](#page-53-3)

[\[SWS\\_IpduM\\_91003\]](#page-49-2)

[\[SWS\\_IpduM\\_00159\]](#page-51-6)

[\[SWS\\_IpduM\\_00173\]](#page-21-2)

[\[SWS\\_IpduM\\_00173\]](#page-21-2)

[\[SWS\\_IpduM\\_00011\]](#page-121-2)

[\[SWS\\_IpduM\\_00097\]](#page-19-4)

[\[SWS\\_IpduM\\_00067\]](#page-22-2) [\[SWS\\_IpduM\\_00068\]](#page-22-0) [\[SWS\\_IpduM\\_00098\]](#page-21-1) [\[SWS\\_IpduM\\_00143\]](#page-23-0)

[\[SWS\\_IpduM\\_00104\]](#page-58-0) [\[SWS\\_IpduM\\_00105\]](#page-59-2)

[\[SWS\\_IpduM\\_00032\]](#page-52-0) [\[SWS\\_IpduM\\_00033\]](#page-52-3)

[\[SWS\\_IpduM\\_00032\]](#page-52-0) [\[SWS\\_IpduM\\_00037\]](#page-53-3) [\[SWS\\_IpduM\\_00040\]](#page-54-2) [\[SWS\\_IpduM\\_00043\]](#page-53-4) [\[SWS\\_IpduM\\_00044\]](#page-55-1) [\[SWS\\_IpduM\\_00060\]](#page-56-0)

ment this means that this requirement is not fulfilled by this document.

version and identification information

documented according to a common

able to initialize variables and hardware in a separate initialization

Modules shall check passed API

<span id="page-16-6"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_IpduM\\_91003\]](#page-49-2)

standard return type shall be defined

Modules shall not return specific development error codes via the API

<span id="page-16-15"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_IpduM\\_00084\]](#page-52-4)

function to read out the version information of a dedicated module

configuration structure as single

<span id="page-16-1"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_IpduM\\_00107\]](#page-13-3)

within the PDU shall be configurable

SDU layout to the unused selector

be designed in a way that it does not produce any additional runtime

5

17 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

shall be derived from the COM

parameters for validity

**Requirement Description Satisfied by**

[\[SWS\\_IpduM\\_00089\]](#page-57-2) [\[SWS\\_IpduM\\_00090\]](#page-57-3)

[\[SWS\\_IpduM\\_00021\]](#page-24-1) [\[SWS\\_IpduM\\_00168\]](#page-25-1)

[\[SWS\\_IpduM\\_00041\]](#page-54-3) [\[SWS\\_IpduM\\_00042\]](#page-55-2) [\[SWS\\_IpduM\\_00086\]](#page-55-3) [\[SWS\\_IpduM\\_00140\]](#page-22-3)

[\[SWS\\_IpduM\\_00087\]](#page-56-2) [\[SWS\\_IpduM\\_00088\]](#page-56-3)

[\[SWS\\_IpduM\\_00015\]](#page-23-3) [\[SWS\\_IpduM\\_00017\]](#page-24-3) [\[SWS\\_IpduM\\_00169\]](#page-25-2) [\[SWS\\_IpduM\\_00171\]](#page-26-2) [\[SWS\\_IpduM\\_00172\]](#page-26-3) [\[SWS\\_IpduM\\_00223\]](#page-26-4) [\[SWS\\_IpduM\\_00224\]](#page-122-2) [\[SWS\\_IpduM\\_00225\]](#page-27-2)

[\[SWS\\_IpduM\\_00040\]](#page-54-2) [\[SWS\\_IpduM\\_00224\]](#page-122-2)

[\[SWS\\_IpduM\\_00180\]](#page-32-1) [\[SWS\\_IpduM\\_00181\]](#page-31-1) [\[SWS\\_IpduM\\_00182\]](#page-39-2) [\[SWS\\_IpduM\\_00183\]](#page-39-3) [\[SWS\\_IpduM\\_00184\]](#page-31-2) [\[SWS\\_IpduM\\_00185\]](#page-32-2) [\[SWS\\_IpduM\\_00186\]](#page-32-3) [\[SWS\\_IpduM\\_00187\]](#page-38-1) [\[SWS\\_IpduM\\_00188\]](#page-33-0) [\[SWS\\_IpduM\\_00189\]](#page-35-2) [\[SWS\\_IpduM\\_00190\]](#page-36-0) [\[SWS\\_IpduM\\_00191\]](#page-36-1) [\[SWS\\_IpduM\\_00192\]](#page-38-2) [\[SWS\\_IpduM\\_00193\]](#page-37-1) [\[SWS\\_IpduM\\_00194\]](#page-37-2) [\[SWS\\_IpduM\\_00195\]](#page-36-2) [\[SWS\\_IpduM\\_00196\]](#page-35-3) [\[SWS\\_IpduM\\_00199\]](#page-36-3) [\[SWS\\_IpduM\\_00200\]](#page-37-3) [\[SWS\\_IpduM\\_00201\]](#page-31-3) [\[SWS\\_IpduM\\_00202\]](#page-43-1) [\[SWS\\_IpduM\\_00203\]](#page-43-2) [\[SWS\\_IpduM\\_00207\]](#page-46-0) [\[SWS\\_IpduM\\_00208\]](#page-46-1) [\[SWS\\_IpduM\\_00210\]](#page-46-2) [\[SWS\\_IpduM\\_00211\]](#page-44-1) [\[SWS\\_IpduM\\_00212\]](#page-45-1) [\[SWS\\_IpduM\\_00213\]](#page-47-2) [\[SWS\\_IpduM\\_00214\]](#page-48-2) [\[SWS\\_IpduM\\_00217\]](#page-55-4) [\[SWS\\_IpduM\\_00220\]](#page-38-3) [\[SWS\\_IpduM\\_00228\]](#page-48-3) [\[SWS\\_IpduM\\_00229\]](#page-48-4) [\[SWS\\_IpduM\\_00230\]](#page-122-3) [\[SWS\\_IpduM\\_00231\]](#page-40-1) [\[SWS\\_IpduM\\_00254\]](#page-33-1) [\[SWS\\_IpduM\\_00256\]](#page-33-2) [\[SWS\\_IpduM\\_00257\]](#page-38-4) [\[SWS\\_IpduM\\_00261\]](#page-35-4) [\[SWS\\_IpduM\\_00262\]](#page-36-4)

[\[SWS\\_IpduM\\_00209\]](#page-44-2) [\[SWS\\_IpduM\\_00219\]](#page-122-4) [\[SWS\\_IpduM\\_00221\]](#page-41-1) [\[SWS\\_IpduM\\_00222\]](#page-40-2)

[\[SWS\\_IpduM\\_00091\]](#page-57-4)

[\[SWS\\_IpduM\\_00022\]](#page-26-1)

[\[SWS\\_IpduM\\_00152\]](#page-24-2)

[\[SWS\\_IpduM\\_00226\]](#page-28-2)

[\[SWS\\_IpduM\\_00227\]](#page-28-3)

[\[SWS\\_IpduM\\_00022\]](#page-26-1)

[\[SWS\\_IpduM\\_91004\]](#page-50-3)

[\[SWS\\_IpduM\\_00260\]](#page-122-5)

[\[SWS\\_IpduM\\_00177\]](#page-29-0)

5

18 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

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

<span id="page-17-7"></span>**[SRS\_IpduM\_02820]** Dynamic I-PDU Mapping [\[SWS\\_IpduM\\_00175\]](#page-28-4) [\[SWS\\_IpduM\\_00179\]](#page-39-1)

triggering conditions configurable that

<span id="page-17-10"></span>**[SRS\_IpduM\_02810]** The PduR shall be configured to send

lower layer

<span id="page-17-0"></span>**[SRS\_IpduM\_02812]** The PduR shall be configured to send

<span id="page-17-4"></span>**[SRS\_IpduM\_02813]** The PduR shall be configured to send

<span id="page-17-2"></span>**[SRS\_IpduM\_02814]** The confirmation shall depend upon selector field

<span id="page-17-1"></span>**[SRS\_IpduM\_02816]** On sender side the IPduM shall

M

<span id="page-17-6"></span>**[SRS\_IpduM\_02817]** On receiver side the IPduM extracts

<span id="page-17-5"></span>**[SRS\_IpduM\_02818]** The IPduM confirms to COM the

<span id="page-17-9"></span>**[SRS\_IpduM\_02821]** The temporal order of I-PDUs shall be preserved

<span id="page-17-8"></span>**[SRS\_IpduM\_02822]** Two different Header Sizes shall be supported

multiplexed I-PDU

and the dynamic part

layer

<span id="page-17-3"></span>**[SRS\_IpduM\_02811]** There shall be three different

[\[SWS\\_IpduM\\_00178\]](#page-29-1) [\[SWS\\_IpduM\\_00248\]](#page-124-1) [\[SWS\\_IpduM\\_00249\]](#page-41-2) [\[SWS\\_IpduM\\_00258\]](#page-41-3)

[\[SWS\\_IpduM\\_00204\]](#page-45-2) [\[SWS\\_IpduM\\_00205\]](#page-44-3) [\[SWS\\_IpduM\\_00206\]](#page-45-3) [\[SWS\\_IpduM\\_00207\]](#page-46-0) [\[SWS\\_IpduM\\_00250\]](#page-44-4) [\[SWS\\_IpduM\\_00251\]](#page-45-4)

[\[SWS\\_IpduM\\_00234\]](#page-42-3) [\[SWS\\_IpduM\\_00235\]](#page-42-4) [\[SWS\\_IpduM\\_00236\]](#page-47-3) [\[SWS\\_IpduM\\_00237\]](#page-48-5) [\[SWS\\_IpduM\\_00238\]](#page-123-0) [\[SWS\\_IpduM\\_00240\]](#page-123-1) [\[SWS\\_IpduM\\_00241\]](#page-123-2) [\[SWS\\_IpduM\\_00242\]](#page-123-3) [\[SWS\\_IpduM\\_00245\]](#page-124-2) [\[SWS\\_IpduM\\_00246\]](#page-123-4)

[\[SWS\\_IpduM\\_00259\]](#page-42-1)

[\[SWS\\_IpduM\\_91004\]](#page-50-3)

4

<span id="page-18-1"></span>**[SRS\_IpduM\_02825]** Static I-PDU Mapping [\[SWS\\_IpduM\\_00232\]](#page-30-3) [\[SWS\\_IpduM\\_00233\]](#page-42-2)

**Table 6.1: Requirements Tracing**

19 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Requirement Description Satisfied by**

Container shall be dynamic

independent of the Container

<span id="page-18-0"></span>**[SRS\_IpduM\_02823]** The position of I-PDUs inside a

<span id="page-18-2"></span>**[SRS\_IpduM\_02824]** The ID used in the header shall be

<span id="page-19-0"></span>**7 Functional specification**

PDU being transferred on the bus:

of this I-PDU; see also [\[6\]](#page-11-8).

There are two different approaches of multiplexing several I-PDUs into one resulting

I-PDU Multiplexing means using the same I-PDU ID transferred from the PDU Router to the Communication Hardware Abstraction Layer with more than one unique layout

Multiple PDU to Container Mapping means collecting several I-PDUs into one Container PDU. This Container PDU is then transferred via PduR as one (large) I-PDU. This way advantage of the larger frame sizes of newer bus systems can be taken, allowing an efficient usage of the bandwidth in combination with smaller I-PDU sizes

dThe IpduM shall be implemented so that no other modules depend on it and that it is

A multiplexed I-PDU consists of a static part and a dynamic part, where the static part consists of zero or more signals or signal groups. The dynamic part consists of the

The dynamic part of an I-PDU is comparable with a union of the programming language C. Depending on the value of the selector field inside the I-PDU, the actual layout of

The position of the static and the dynamic part are configurable per I-PDU. The static

Only one selector field can be defined for each multiplexed I-PDU. The value of the selector field defines how the content of the dynamic part of the I-PDU will be interpreted. The selector field has a configurable size between 1 and 16 contiguous bits and its

See Chapter [10.2.1](#page-66-0) for an overview of the IpduM configuration. Chapter [10.4](#page-121-0) defines

20 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

be possible to build a system without the IpduM module if it is not needed.c

selector field and one or more signals or signal groups; see Figure [7.1.](#page-20-0)

and the dynamic part can be subdivided into different segments.

position can be defined by configuration, see [\[ECUC\\_IpduM\\_00054\]](#page-95-2).

<span id="page-19-1"></span>**7.1 General**

(usually 8 bytes).

<span id="page-19-4"></span>**[SWS\_IpduM\_00097]**

<span id="page-19-2"></span>**7.2 I-PDU Multiplexing**

<span id="page-19-3"></span>**7.2.1 Definitions and Layout**

the I-PDU is selected.

the configuration rules.

*Upstream requirements:* [SRS\\_IpduM\\_02807](#page-16-2)

Multiplexing of PDUs is originally known from CAN, but it is not restricted to this communication system. The IpduM is layered next to the PDU Router above the interface layer (Communication Hardware Abstraction) in the AUTOSAR layer architecture and therefore this feature could be used for all bus systems, which can be handled by the

<span id="page-20-0"></span>**Figure 7.1: Possible layout of a multiplexed I-PDU with shortened static part**

21 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

PDU Router, for example FlexRay.

**Figure 7.2: Possible layout of a multiplexed I-PDU with shortened dynamic parts**

There is one COM I-PDU for the static part and one COM I-PDU for each layout of the dynamic part of one multiplexed IpduM I-PDU, so the IpduM combines at most two

The IpduM module relies on the configuration of the COM module. For each dynamic layout, an I-PDU needs to be configured in COM. Such I-PDUs already have to contain the correct selector field value. The selector field values in COM can be initialized by configuring them as signals that are initialized with an init value but are never written

dThe IpduM shall respect the [IpduMByteOrder](#page-89-1) when interpreting the selector field

For a detailed description of the transmission and reception of a multiplexed I-PDU see

22 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-21-0"></span>**7.2.2 General**

I-PDUs of COM.

after initialization.

value.c

<span id="page-21-2"></span>**[SWS\_IpduM\_00173]**

Chapter [7.2.4](#page-23-1) and [7.2.5.](#page-27-0)

<span id="page-21-1"></span>**[SWS\_IpduM\_00098]**

*Upstream requirements:* [SRS\\_IpduM\\_02809](#page-16-3)

dThe IpduM module shall not set the selector field.c

*Upstream requirements:* [SRS\\_IpduM\\_02801,](#page-16-4) [SRS\\_IpduM\\_02802](#page-16-5)

<span id="page-22-3"></span>**[SWS\_IpduM\_00140]**

[\[ECUC\\_IpduM\\_00142\]](#page-121-4).c

clude Com.h.

<span id="page-22-1"></span>**7.2.3 Initialization**

of the IpduM module.

configuration as follows:

<span id="page-22-2"></span>1. **[SWS\_IpduM\_00067]**

<span id="page-22-0"></span>2. **[SWS\_IpduM\_00068]**

*Upstream requirements:* [SRS\\_IpduM\\_02809](#page-16-3)

*Upstream requirements:* [SRS\\_IpduM\\_02809](#page-16-3)

[duMTxDynamicPart](#page-80-1) -> [IpduMTxDynamicPduRef](#page-82-1)).c

[IpduMIPduUnusedAreasDefault](#page-77-0).c

*Upstream requirements:* [SRS\\_IpduM\\_02812](#page-17-0)

dIt shall be allowed to optimize the Rx- and Tx-Confirmation path from the IpduM module via the PDU Router module to the COM layer to call the COM API directly from the IpduM module without including the PDU Router. This shall be indicated by setting the published parameter [IpduMRxDirectComInvocation](#page-121-3) to TRUE, see

In case of the COM invocation, optimization as defined above IpduM.c needs to in-

The IpduM module provides an initialization function [IpduM\\_Init](#page-52-5) defined in [\[SWS\\_IpduM\\_00032\]](#page-52-0). This function initializes all internal global variables and the

The environment of the IpduM shall call [IpduM\\_Init](#page-52-5) before calling any other function

The implementer has to ensure that [IPDUM\\_E\\_UNINIT](#page-49-3) is returned in development mode in case an API function (except [IpduM\\_MainFunctionTx](#page-57-1), [IpduM\\_MainFunc](#page-58-3)[tionRx](#page-58-3) and [IpduM\\_GetVersionInfo](#page-53-5)) is called before the module is initialized.

For the I-PDU data transmission pathway through the IpduM module, a buffer is allocated inside the IpduM module. This buffer needs to be initialized because it might be transmitted before it has been fully populated with data by the COM module. The initialization data of this buffer is derived from the initial values of the COM module's

dThe IpduM shall initialize its internal transmit buffers with the configured pattern

dThe initial signal values of the initial dynamic part shall be set according to initial values of the referenced COM I-PDU ([IpduMInitialDynamicPart](#page-79-0) -> [Ip-](#page-80-1)

23 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

buffers of the IpduM I-PDUs. For more details, see Chapter [8.3.1.](#page-52-2)

<span id="page-23-0"></span>3. **[SWS\_IpduM\_00143]**

[icPduRef](#page-84-0)).c

fore is initialized implicitly.

<span id="page-23-1"></span>**7.2.4 Transmission**

<span id="page-23-3"></span>**[SWS\_IpduM\_00015]**

See also [Figure](#page-13-2) [5.1.](#page-13-2)

own I-PDU IDs.

part of a multiplexed I-PDU.

to the PDU Router module.c

<span id="page-23-2"></span>**7.2.4.1 Transmission request**

*Upstream requirements:* [SRS\\_IpduM\\_02816](#page-17-1)

time and then copied at run-time.

*Upstream requirements:* [SRS\\_IpduM\\_02809](#page-16-3)

dThe initial signal values of the static part shall be set according to the intial values of the referenced COM I-PDU ([IpduMTxStaticPart](#page-83-1) -> [IpduMTxStat-](#page-84-0)

The selector field is contained within one segment of the intial dynamic part and there-

For optimization, the initial bit pattern for the buffer can be worked out at configuration-

Inside COM, there are separated I-PDUs for the static part and one for each dynamic

The static part and the dynamic parts are treated in COM as separate I-PDUs with their

dFor a multiplexed I-PDU IpduM shall merge the corresponding two COM I-PDUs representing the associated static part and the last received dynamic part into one single IpduM I-PDU with a new unique I-PDU ID. IpduM shall send out this new IpduM I-PDU

All control functionalities like deadline monitoring of the COM I-PDUs and update-bit evaluation are out of the scope of the IpduM and have to be done by the COM layer. For details about the timing-behavior of the new combined I-PDU see Chapter [7.2.4.2.](#page-24-0)

The IpduM module provides an [IpduM\\_Transmit](#page-53-0) function so that the PDU Router is

24 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

For details about the trigger of the transmission, see Chapter [7.2.4.2.](#page-24-0)

able to initiate the transmission of an I-PDU; see [\[SWS\\_IpduM\\_00043\]](#page-53-4).

<span id="page-24-3"></span>**[SWS\_IpduM\_00017]**

<span id="page-24-2"></span>**[SWS\_IpduM\_00152]**

between two transmissions.

<span id="page-24-1"></span>**[SWS\_IpduM\_00021]**

<span id="page-24-0"></span>**7.2.4.2 Transmission trigger**

• receiving a static part

• receiving a dynamic part

*Upstream requirements:* [SRS\\_IpduM\\_02811](#page-17-3)

• receiving a static or a dynamic part

I-PDU.c

layer.

module.

modes:

*Upstream requirements:* [SRS\\_IpduM\\_02816](#page-17-1)

*Upstream requirements:* [SRS\\_IpduM\\_02814](#page-17-2)

dThe function [IpduM\\_Transmit](#page-53-0) shall assemble the multiplexed I-PDU, using the related static and dynamic part, and transmit it according to the trigger conditions/ modes

As defined in Chapter [7.2.3,](#page-22-1) each outgoing I-PDU has an initial value so that, should an I-PDU be transmitted by the IpduM module before both static and dynamic parts have been sent from COM to the IpduM, a value defined by the configuration is transmitted.

dAs long as no transmission confirmation for the IpduM I-PDU is received (regardless of the result), the function [IpduM\\_Transmit](#page-53-0) shall return E\_NOT\_OK for any new transmission request from the upper layer with a COM I-PDU belonging to the same IpduM

The IpduM module relies here on a configured transmission configuration in the lower

In case a multiplexed I-PDU is only triggered for sending by either updating the dynamic or static part, the non-triggering part might be overwritten if updated multiple times

The IpduM module receives the static and the dynamic part of a multiplexed I-PDU by separated two transmission requests as two single COM I-PDUs from the PDU Router

dThe IpduM module shall be configurable to send a transmission request for the new multiplexed I-PDU to the PDU Router because of the following trigger conditions/-

• does not trigger transmission because of receiving anything of this I-PDU ([Ip-](#page-78-1)

25 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

[duMTxTriggerMode](#page-78-1) None) in case of TriggerTransmit

as defined in [\[SWS\\_IpduM\\_00021\]](#page-24-1) and [\[ECUC\\_IpduM\\_00125\]](#page-78-0).c

For configuration, see [\[ECUC\\_IpduM\\_00052\]](#page-76-1).c

[TriggerTransmit](#page-56-4), see also [\[ECUC\\_IpduM\\_00158\]](#page-78-3).

plexed I-PDU is sent out via PduR\_IpduMTransmit.c

<span id="page-25-0"></span>**7.2.4.3 Just-In-Time update of parts**

*Upstream requirements:* [SRS\\_IpduM\\_02811](#page-17-3)

*Upstream requirements:* [SRS\\_IpduM\\_02816](#page-17-1)

<span id="page-25-1"></span>**[SWS\_IpduM\_00168]**

<span id="page-25-2"></span>**[SWS\_IpduM\_00169]**

single I-PDUs sent by COM, see also [\[3\]](#page-11-5).

of an I-PDU.

The four trigger conditions/ modes defined by [\[SWS\\_IpduM\\_00021\]](#page-24-1) allow controlling the transmission mode of the new assembled I-PDU by the transmission modes of the

Not all of four trigger conditions/ modes defined by [\[SWS\\_IpduM\\_00021\]](#page-24-1) guarantee the minimum delay time between consecutive transmissions of different instances of multiplexed I-PDUs, because if the transmission is triggered by static and dynamic part or only by the dynamic part, COM does not take care for the minimum delay time. COM treats the static part and the different dynamic parts as unrelated stand-alone I-PDUs.

The configuration "does not trigger transmission because of receiving anything" is needed if an I-PDU is only sent out because of a TriggerTransmit of a lower layer. With the API [IpduM\\_TriggerTransmit](#page-56-4) it is possible for lower layers to trigger a send out

In case the [IpduMTxTriggerMode](#page-78-1) is None and the lower layer triggers the transmission via [IpduM\\_TriggerTransmit](#page-56-4), the [IpduMTxConfirmationPduId](#page-78-2) needs to be configured since this ID is also used for resolving the I-PDU in case of [IpduM\\_-](#page-56-4)

Sometimes it may be unwanted that the IpduM module not just sends out the locally stored parts, since these parts may contain outdated information e.g. update-bits. Therefore, the IpduM supports a per part configurable just-in-time update mechanism.

dIn case the transmission of a multiplexed I-PDU is triggered by the update of one part and [IpduMJitUpdate](#page-80-2) is configured to true for the second part, the IpduM module shall update the second part via PduR\_IpduMTriggerTransmit before the multi-

dIn case the contents of a multiplexed I-PDU is requested via [IpduM\\_TriggerTrans](#page-56-4)[mit](#page-56-4), the IpduM module shall update all parts which have [IpduMJitUpdate](#page-80-2) config-

26 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

ured to true before returning the contents of the multiplexed I-PDU.c

<span id="page-26-4"></span>**[SWS\_IpduM\_00223]**

<span id="page-26-2"></span>**[SWS\_IpduM\_00171]**

returns E\_NOT\_OK.c

<span id="page-26-3"></span>**[SWS\_IpduM\_00172]**

<span id="page-26-1"></span>**[SWS\_IpduM\_00022]**

Examples:

*Upstream requirements:* [SRS\\_IpduM\\_02816](#page-17-1)

*Upstream requirements:* [SRS\\_IpduM\\_02816](#page-17-1)

*Upstream requirements:* [SRS\\_IpduM\\_02816](#page-17-1)

<span id="page-26-0"></span>**7.2.4.4 Transmission confirmation**

confirmation is generated.

PduR\_IpduMTriggerTransmit return E\_NOT\_OK.c

ing to the configuration of the I-PDUs in the PDU Router.

*Upstream requirements:* [SRS\\_IpduM\\_02813,](#page-17-4) [SRS\\_IpduM\\_02818](#page-17-5)

contained in the last sent out multiplexed IpduM I-PDU.c

layer does not depend on the [IpduMTxTriggerMode](#page-78-1).

[MInitialDynamicPart](#page-79-0) if no dynamic part was sent before.c

dIn case the IpduM shall update the dynamic part just-in-time, the latest dynamic part sent by the upper layer shall be updated or the dynamic part referenced by [Ipdu-](#page-79-0)

dIn case the transmission of a multiplexed I-PDU is triggered by the update of one part and [IpduMJitUpdate](#page-80-2) is configured to true for the second part, the multiplexed I-PDU shall not be send if the JIT-update request via PduR\_IpduMTriggerTransmit

dIn case the contents of a multiplexed I-PDU is requested via [IpduM\\_Trigger-](#page-56-4)[Transmit](#page-56-4) and [IpduMJitUpdate](#page-80-2) is configured to true for any multiplexed part, [Ip](#page-56-4)[duM\\_TriggerTransmit](#page-56-4) shall return E\_NOT\_OK if any of the JIT-update requests via

Transmission confirmations are given to the IpduM module by the PDU Router accord-

dIf the IpduM receives a TxConfirmation for a specific IpduM I-PDU, it shall translate this confirmation into the corresponding confirmations for the COM I-PDUs, which were

Depending on the configuration of [IpduMTxDynamicConfirmation](#page-81-1) and [Ip](#page-84-1)[duMTxStaticConfirmation](#page-84-1), the IpduM will pass zero, one or two confirmations towards COM for one send request. The number of confirmations given to the upper

• If neither [IpduMTxDynamicConfirmation](#page-81-1) nor [IpduMTxStaticConfirma](#page-84-1)[tion](#page-84-1) for the corresponding [IpduMTxRequest](#page-76-2) is configured to true, no COM

27 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

• If [IpduMTxStaticConfirmation](#page-84-1) is configured to true but and [IpduMTxDy](#page-81-1)[namicConfirmation](#page-81-1) is configured to false (or vice versa), then only one COM

• If both [IpduMTxStaticConfirmation](#page-84-1) and [IpduMTxDynamicConfirma](#page-81-1)[tion](#page-81-1) is configured to true, then two COM confirmations are generated; to the I-PDU representing the static part and the I-PDU representing the dynamic part.

In case two transmission confirmatios are generated, they are obviously equal, since

Every I-PDU which is received by the Communication Hardware Abstraction (CAN Interface, Lin Interface, FlexRay Interface) is given to the PDU Router. The PDU Router routes multiplexed I-PDUs to the IpduM module. The IpduM module separately routes

It is known at configuration-time which incoming I-PDU IDs correspond to multiplexed I-PDUs with a static part configured. The I-PDU ID is all that is necessary to work out

There are no requirements to handle or notify wrongly configured parts. Hence, if the received I-PDU contains segments not configured for reception on this ECU, they will be ignored silently. Furthermore, if an I-PDU is configured with a PduLength of 0, it will

This situation might occur in a gateway setting, if a multiplexed I-PDU is always routed onto another bus by the PDU Router, but contains a signal in one dynamic part that must be passed to the application. In this case, the multiplexed PDU would have to be

The requirements of this section only apply if [IpduMMetaDataSupport](#page-72-0) is configured

dIf [IpduMTxTriggerMode](#page-78-1) is configured to a different value than [NONE](#page-79-1), the IpduM shall use the MetaData of the triggering part for sending of the multiplexed I-PDU.c

28 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

the static and dynamic parts of the multiplexed I-PDU to their destinations.

also be ignored silently, since no meaningful processing can be configured.

they are derived from the same I-PDUM transmission confirmation.

confirmation is generated.

<span id="page-27-0"></span>**7.2.5 Reception**

if there is a static part present.

routed to the IpduM as well.

<span id="page-27-1"></span>**7.2.6 Metadata handling**

<span id="page-27-2"></span>**[SWS\_IpduM\_00225]**

*Upstream requirements:* [SRS\\_IpduM\\_02816](#page-17-1)

to true.

<span id="page-28-2"></span>**[SWS\_IpduM\_00226]**

<span id="page-28-3"></span>**[SWS\_IpduM\_00227]**

tiplexed parts.c

*Upstream requirements:* [SRS\\_IpduM\\_02816](#page-17-1)

*Upstream requirements:* [SRS\\_IpduM\\_02817](#page-17-6)

<span id="page-28-0"></span>**7.3 Multiple-PDU-to-Container handling**

PDU and received Container-PDUs to IpduM.

<span id="page-28-1"></span>**7.3.1 Dynamic Container Layout**

<span id="page-28-4"></span>**[SWS\_IpduM\_00175]**

*Status:* DRAFT

in front of the contained I-PDU.c

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

of the last updated part for sending of the multiplexed I-PDU.c

dIf [IpduMTxTriggerMode](#page-78-1) is configured to [NONE](#page-79-1), the IpduM shall use the MetaData

dOn receiver side the IpduM shall forward the received MetaData along with all demul-

IpduM supports a mapping of several I-PDUs to one Container PDU. Both contained and Container PDUs are *regular* PDUs from PduR's point of view. The Container layout can either be dynamically defined using headers in front of the contained I-PDUs or

IpduM relies on PduR beeing configured to forward send-PDUs mapped to a Container-

<span id="page-28-5"></span>**Figure 7.3: Layout of a dynamic Container**

dInside a dynamic Container PDU IpduM shall place the header of a contained I-PDU

29 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

statically without headers but defined static positions for contained I-PDUs.

For dynamic Container PDUs, there is no configuration of the positions of contained I-PDUs inside the Container PDU, thus the position of an arbitrary contained I-PDU is determined by the length of payload (DLC) and headers of the preceding (added

The number of I-PDUs contained in a Container PDU is limited by the maximum size

The following approaches regarding the order inside the Container I-PDU are possible:

• retained order (see [\[SWS\\_IpduM\\_00179\]](#page-39-1) and [\[SWS\\_IpduM\\_00209\]](#page-44-2)): the order of the contained I-PDUs inside the Container PDU will be retained. This way all contained I-PDUs are extracted in the same order as they have been put into the

• order by priority: the order of the contained I-PDUs inside the Container PDU is

The IpduM supports two different header sizes for dynamic Container PDUs (see

The header sizes are configured per Container PDU via [IpduMContainerHeader-](#page-99-0)[Size](#page-99-0). Thus, it is valid for the whole Container PDU. Mixing of header sizes inside one

dEach I-PDU header shall consist of ID field and length field in the byte order deter-

dPlacing of headers and payloads of contained I-PDUs inside a dynamic Container

Rationale: This allows iterating over a Container PDU by considering the header size

This has to be ensured by the implementation of the container collection algorithm, since contained I-PDUs have no dedicated (configured) position inside a Container

30 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

• [IPDUM\\_HEADERTYPE\\_SHORT](#page-99-1) with 24 bit ID and 8 bit length

• [IPDUM\\_HEADERTYPE\\_LONG](#page-99-2) with 32 bit ID and 32 bit length

See also Figure [7.3.](#page-28-5)

before) contained I-PDUs.

Container PDU.

of the Container PDU (PDULength of ECUC-PDU).

based on the configured priority.

[IpduMContainerHeaderSize](#page-99-0)):

Container PDU is not supported.

*Upstream requirements:* [SRS\\_IpduM\\_02822](#page-17-8)

*Upstream requirements:* [SRS\\_IpduM\\_02823](#page-18-0)

PDU shall be contiguous without any gap.c

and payload lengths (DLC from header).

mined by [IpduMHeaderByteOrder](#page-71-0).c

<span id="page-29-0"></span>**[SWS\_IpduM\_00177]**

<span id="page-29-1"></span>**[SWS\_IpduM\_00178]**

PDU.

*Status:* DRAFT

<span id="page-30-0"></span>**7.3.2 Static Container Layout**

*Status:* DRAFT

(see [\[ECUC\\_IpduM\\_00198\]](#page-113-2)).

<span id="page-30-2"></span>**7.3.3.1 Transmission request**

tained I-PDU internally.

buffer of the corresponding upper layer.

I-PDU is assigned to a Container PDU".

<span id="page-30-1"></span>**7.3.3 Transmission**

*Upstream requirements:* [SRS\\_IpduM\\_02825](#page-18-1)

Dynamic Containers and Static Containers.

<span id="page-30-3"></span>**[SWS\_IpduM\_00232]**

To enable the static container layout, the [IpduMContainerHeaderSize](#page-99-0) of the Con-

dIf the [IpduMContainerHeaderSize](#page-108-0) is set to [IPDUM\\_HEADERTYPE\\_NONE](#page-99-3), the IpduM module shall statically place the contained I-PDUs within the Container PDU ac-

For the Static Container Layout only contained I-PDUs with [IpduMContainedTx-](#page-113-1)[PduCollectionSemantics](#page-113-1) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0) is supported

The requirements within this section and its subsections apply to the transmission of

IpduM collect transmission requests for contained I-PDUs from the upper layers per Container PDU. Along with a transmission erquest the IpduM has to provide a buffer

• In case the Container PDU has [IpduMContainedTxPduCollectionSeman](#page-113-1)[tics](#page-113-1) set to [IPDUM\\_COLLECT\\_QUEUED](#page-114-1), the IpduM store the cerresponding con-

• In case the Container PDU has [IpduMContainedTxPduCollectionSeman](#page-113-1)[tics](#page-113-1) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0), the IpduM has to store transmission requests. If a Container PDU is transmitted, the IpduM fetching the data of the contained I-PDUs according to the transmission requests from the I-PDU

Independent of the buffer strategy, if a transmission request for a Contained I-PDU is indicated, the specification use the term that a "transmission request of a contained

31 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

for the corresponding contained I-PDUs based on the configuration:

tainer PDU has to be configured to [IPDUM\\_HEADERTYPE\\_NONE](#page-99-3).

cording to their configured [IpduMContainedPduOffset](#page-113-0).c

<span id="page-31-0"></span>**7.3.3.2 Transmission trigger condition**

• [IpduMContainerTxSendTimeout](#page-109-0)

• [IpduMContainedTxPduSendTimeout](#page-115-0)

• [IpduMContainerTxSizeThreshold](#page-110-0)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

Container PDU shall be queued for transmission.c

[Timeout](#page-109-0) and [IpduMContainedTxPduSendTimeout](#page-115-0).c

• Exceed maximum size of the Container PDU

configurable transmission trigger:

[GER\\_NEVER](#page-116-2)

<span id="page-31-1"></span>**[SWS\_IpduM\_00181]**

<span id="page-31-3"></span>**[SWS\_IpduM\_00201]**

<span id="page-31-2"></span>**[SWS\_IpduM\_00184]**

The trigger condition for a transmission of a Container PDU is influenced by several

dWhen assigning a transmission request of a contained I-PDU to a Container PDU which has not been triggered yet, and if [IpduMContainedTxPduTrigger](#page-116-0) is set to

dWhen assigning a transmission request of a contained I-PDU to a Container PDU with the parameter [IpduMContainerTxFirstContainedPduTrigger](#page-108-1) set to TRUE, the

dWhen assigning the first transmission request of a contained I-PDU to a Container PDU and either [IpduMContainerTxSendTimeout](#page-109-0) of the Container PDU or [IpduM-](#page-115-0)[ContainedTxPduSendTimeout](#page-115-0) of the contained I-PDU is configured greater than zero, the IpduM module shall start the transmission timer of the Container PDU. The timer shall be initialized with the smaller non zero value of [IpduMContainerTxSend-](#page-109-0)

32 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

[IPDUM\\_TRIGGER\\_ALWAYS](#page-116-1), the Container PDU shall be triggered immediately.c

Rationale: This way a transmission is requested for a time-triggered bus.

• [IpduMContainerTxFirstContainedPduTrigger](#page-108-1)

• [IpduMContainedTxPduTrigger](#page-116-0): [IPDUM\\_TRIGGER\\_ALWAYS](#page-116-1), [IPDUM\\_TRIG-](#page-116-2)

<span id="page-32-2"></span>**[SWS\_IpduM\_00185]**

time of the Container PDU.c

<span id="page-32-3"></span>**[SWS\_IpduM\_00186]**

<span id="page-32-1"></span>**[SWS\_IpduM\_00180]**

[\[SWS\\_IpduM\\_00231\]](#page-40-1).

triggered.c

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

<span id="page-32-0"></span>**7.3.3.3 Assembly of Container PDUs**

[IPDUM\\_TRIGGERTRANSMIT](#page-110-2)):

the Container PDU.

to fetch the data from the according upper layer.

has elapsed, the Container PDU shall be triggered.c

tainer PDU (no timeout-based triggering for the Container PDU).

dWhen a transmission request of a contained I-PDU is assigned to a Container PDU, the transmission timer of the Container PDU shall be updated with the contained I-PDU's timeout ([IpduMContainedTxPduSendTimeout](#page-115-0)) if it is less than the remaining

dWhen the transmission timer of the Container PDU defined by [\[SWS\\_IpduM\\_00184\]](#page-31-2)

Note: If neither the [IpduMContainedTxPduSendTimeout](#page-115-0) nor the [IpduMContain](#page-109-0)[erTxSendTimeout](#page-109-0) is provided to the Container PDU and its Contained PDUs, the IpduM module will not trigger the Container PDU by the transmission timer of the Con-

dWhen assigning a transmission request of a contained I-PDU to a Container PDU that has not been triggered yet, and if the resulting payload of this Container PDU is bigger than [IpduMContainerTxSizeThreshold](#page-110-0), then the Container PDU shall be

Note: The transmission trigger condition if exceeding the maximum size of the Container PDU is specified in [\[SWS\\_IpduM\\_00182\]](#page-39-2), [\[SWS\\_IpduM\\_00183\]](#page-39-3) and

Please note, "assembly of a Container PDU" is a generic phrase to describe the delivery of a Container PDU to the lower layer. If queueing is used (see chapter [7.3.3.5\)](#page-35-1), then the phrase denote to fetch an instance of a Container PDU from the internal queue. If last is best collection semantic is used (see [7.3.3.6\)](#page-37-0), then the phrase denotes

According to the evaluated trigger conditions, a Container PDU is triggered for transmission. The transmission process depends on the configuration ([IPDUM\\_DIRECT](#page-110-1) or

• In case [IpduMContainerTxTriggerMode](#page-110-3) is set to [IPDUM\\_DIRECT](#page-110-1), the Container PDU is assembled when the trigger condition result in a transmission of

33 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

• In case [IpduMContainerTxTriggerMode](#page-110-3) is set to [IPDUM\\_TRIGGERTRANS-](#page-110-2)[MIT](#page-110-2), the Container PDU is assembled when the lower layer indicate via [Ip](#page-56-4)[duM\\_TriggerTransmit](#page-56-4) the readiness of the hardware to transmit the Con-

Independent how the Container PDU is conveyed to the transmission hardware buffer,

dWhen a Container PDU is triggered and [IpduMContainerTxTriggerMode](#page-110-3) is set to [IPDUM\\_DIRECT](#page-110-1), IpduM shall assemble the Container PDU and handle the transmission process with respect to the configuration for the transmission queue (please refer

dWhen a Container PDU is triggered and [IpduMContainerTxTriggerMode](#page-110-3) is set to [IPDUM\\_TRIGGERTRANSMIT](#page-110-2), IpduM shall invoke PduR\_IpduMTransmit with Sdu-

• For static Container PDUs the SduLength shall be calculated with respect to [IpduMPduUpdateBitPosition](#page-116-3) (see [\[SWS\\_IpduM\\_00241\]](#page-123-2)), [IpduMCon](#page-113-0)[tainedPduOffset](#page-113-0) (see [\[SWS\\_IpduM\\_00242\]](#page-123-3)) and length of last contained I-PDU, if having dynamic PDU length configured (see [\[SWS\\_IpduM\\_00246\]](#page-123-4)).

• For dynamic Container PDUs the SduLength shall be calculated as specified in

dWhen a Container PDU has been triggered and [IpduMContainerTxTriggerMode](#page-110-3) is set to [IPDUM\\_TRIGGERTRANSMIT](#page-110-2), IpduM shall assemble the Container PDU in the

• [\[SWS\\_IpduM\\_00189\]](#page-35-2) has to be considered for the transmissionprocess

• Container PDUs with [IpduMContainerTxTriggerMode](#page-110-3) set to [IPDUM\\_-](#page-110-2) [TRIGGERTRANSMIT](#page-110-2) are assembled in the context of [IpduM\\_TriggerTrans](#page-56-4)[mit](#page-56-4). Therefore the IpduM has to consider the following points for call of

34 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

DataPtr set to NULL and SduLength according to the following preconditions:

the trigger of a Container PDU result in a call of PduR\_IpduMTransmit.

tainer PDU.

<span id="page-33-0"></span>**[SWS\_IpduM\_00188]**

<span id="page-33-1"></span>**[SWS\_IpduM\_00254]**

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

[\[SWS\\_IpduM\\_00187\]](#page-38-1).

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

PduR\_IpduMTransmit:

context of the API call [IpduM\\_TriggerTransmit](#page-56-4).c

<span id="page-33-2"></span>**[SWS\_IpduM\_00256]**

c

Note:

to [\[SWS\\_IpduM\\_00261\]](#page-35-4) and [\[SWS\\_IpduM\\_00262\]](#page-36-4)).c

**–** The SduDataPtr has to be set to NULL, to indicate that the Container is

**–** The SduLength has to be set to the length with respect to the current available transmission requests. This is the minimum requested length to be considered by the lower layer. In the subsequential corresponding [IpduM\\_-](#page-56-4) [TriggerTransmit](#page-56-4) call, the lower layer has to provide an available buffer

length which is equal or greater than the minimum requested length.

• Container PDUs with [IpduMContainerTxTriggerMode](#page-110-3) set to [IPDUM\\_TRIG-](#page-110-2)[GERTRANSMIT](#page-110-2), transmission requests are continuously collected, even after a

**–** For contained I-PDUs where [IpduMContainedTxPduCollectionSe](#page-113-1)[mantics](#page-113-1) set to [IPDUM\\_COLLECT\\_QUEUED](#page-114-1): Contained I-PDUs could be added to Container PDUs until the Container PDU is fetched (see [\[SWS\\_IpduM\\_00194\]](#page-37-2)) or unless maximum size of the Container PDU is not

**–** For contained I-PDUs where [IpduMContainedTxPduCollectionSe](#page-113-1)[mantics](#page-113-1) is set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0): transmission requests or updates of contained PDUs are considered until the Container

**–** The calculated minimum requested SduLength of a Container PDU within the call of PduR\_IpduMTransmit (requested SduLength) could be different from the calculated SduLength of a Container PDU, when the Container PDU is assembled within the call of [IpduM\\_TriggerTransmit](#page-56-4) (actual Sd-

∗ If using [IpduMContainedTxPduCollectionSemantics](#page-113-1) set to [IP-](#page-114-1)[DUM\\_COLLECT\\_QUEUED](#page-114-1), actual SduLength could be equal or greater

∗ If using [IpduMContainedTxPduCollectionSemantics](#page-113-1) set to [IP-](#page-114-0)[DUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0), actual SduLength could be equal, greater or shorter as the requested SduLength. A shorter length is possible, if a contained I-PDU with dynamic PDU length was updated to a shorter lnegth after PduR\_IpduMTransmit was called and before

the corresponding call of [IpduM\\_TriggerTransmit](#page-56-4).

35 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

PDU is fetched (see [\[SWS\\_IpduM\\_00256\]](#page-33-2)).

as the requested SduLength.

not assembled yet.

call of PduR\_IpduMTransmit:

exceeded.

uLength):

<span id="page-35-0"></span>**7.3.3.4 Transmission confirmation**

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

tained in the last transmission of this specific Container PDU.

more than once in this transmitted specific Container PDU.c

contained I-PDUs can be added to this instance.

not set (or set to 1), IpduM shall call PduR\_IpduMTransmit.c

tained I-PDU is visible on the wire.

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

<span id="page-35-4"></span>**[SWS\_IpduM\_00261]**

Container PDU in the lower layer.

dThe IpduM shall wait for the transmission confirmation (regardless of the result) of a Container PDU before invoking PduR\_IpduMTransmit for the next instance of that

Note: The IpduM module relies here on a configured transmission confirmation for that

dIf the IpduM receives a transmission confirmation for a specific Container PDU, it shall translate this confirmation into the corresponding confirmations for those contained I-PDUs having [IpduMContainedTxPduConfirmation](#page-114-2) set to TRUE and were con-

This shall result in multiple TxConfirmations, if the same contained I-PDU was present

For contained I-PDUs where the [IpduMContainedTxPduCollectionSemantics](#page-113-1) set to [IPDUM\\_COLLECT\\_QUEUED](#page-114-1) a queueing of Container PDUs can be used (see [\[SWS\\_IpduM\\_00260\]](#page-122-5)). In this case more than one instance of a Container PDU has to be kept by the IpduM, up to [IpduMContainerQueueSize](#page-108-2) instances can be stored in addition to the current instance. The current instance is one instance of the Container PDU that currently contained I-PDUs are being added to. After this instance has either been queued or copied to the lower layer, i.e. after a TriggerTransmit or Transmit API call depending on the configuration of [IpduMContainerTxTriggerMode](#page-110-3), no more

Note: Queued collection semantics guarantees that every instance/value of the con-

dIf a PDU Container is queued for transmission, and [IpduMContainerQueueSize](#page-108-2) is

36 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-35-2"></span>**[SWS\_IpduM\_00189]**

<span id="page-35-3"></span>**[SWS\_IpduM\_00196]**

<span id="page-35-1"></span>**7.3.3.5 Queueing**

Container PDU.c

<span id="page-36-4"></span>**[SWS\_IpduM\_00262]**

<span id="page-36-2"></span>**[SWS\_IpduM\_00195]**

<span id="page-36-0"></span>**[SWS\_IpduM\_00190]**

<span id="page-36-1"></span>**[SWS\_IpduM\_00191]**

<span id="page-36-3"></span>**[SWS\_IpduM\_00199]**

that instance from the queue.c

might not be desired in this case.

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

See also [\[SWS\\_IpduM\\_00199\]](#page-36-3).

> 1, IpduM shall store the Container PDU in a queue.c

dIf a PDU Container is queued for transmission, and [IpduMContainerQueueSize](#page-108-2) is

dIf PduR\_IpduMTransmit has returned E\_NOT\_OK, the same transmit request shall be repeated during the next call to [IpduM\\_MainFunctionTx](#page-57-1) up to [IpduMMaxTrans](#page-71-1)[mitRetries](#page-71-1) times. The instance of that Container PDU is queued in the meantime.c

dIn case the transmission confirmation for that Container PDU was received, the IpduM shall invoke PduR\_IpduMTransmit for the next oldest instance of that Container PDU

dIn case [IpduMContainerTxTriggerMode](#page-110-3) is set to [IPDUM\\_DIRECT](#page-110-1), and PduR\_IpduMTransmit returns E\_OK for that Container PDU, IpduM shall remove

In this case instances of a Container-PDU can be lost, if a queue inside CanIf is used since a newer instance could overwrite a previous one. Such last-is-best behavior

dIf creating a new instance of a Container PDU would exceed [IpduMContain](#page-100-0)[erQueueSize](#page-100-0) the oldest instance shall be discarded. If [IpduMContainerQueue-](#page-100-0)[Size](#page-100-0) is not configured the local instance shall be discarded. In both cases [IPDUM\\_-](#page-50-4)

37 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

[E\\_QUEUEOVFL](#page-50-4) shall be reported to [\[9,](#page-11-11) DET] via Det\_ReportRuntimeError.c

during the next call to [IpduM\\_MainFunctionTx](#page-57-1) at the latest.c

<span id="page-37-3"></span>**[SWS\_IpduM\_00200]**

<span id="page-37-1"></span>**[SWS\_IpduM\_00193]**

<span id="page-37-2"></span>**[SWS\_IpduM\_00194]**

[gerTransmit](#page-56-4).c

[Transmit](#page-56-4).c

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

is returned by [IpduM\\_TriggerTransmit](#page-56-4).c

<span id="page-37-0"></span>**7.3.3.6 Last-is-Best collection semantics**

ported (see [\[SWS\\_IpduM\\_00260\]](#page-122-5)).

nication).

Container PDU.

following points have to be considered:

dIf [IpduMContainerTxTriggerMode](#page-110-3) is set to [IPDUM\\_TRIGGERTRANSMIT](#page-110-2), a Container PDU instance shall be dropped from the queue if it is fetched by [IpduM\\_Trig-](#page-56-4)

dIf [IpduMContainerTxTriggerMode](#page-110-3) is set to [IPDUM\\_TRIGGERTRANSMIT](#page-110-2), IpduM shall keep and provide buffered data until it is fetched by a call to [IpduM\\_Trigger-](#page-56-4)

dIf [IpduMContainerTxTriggerMode](#page-110-3) is set to [IPDUM\\_TRIGGERTRANSMIT](#page-110-2), [Ip](#page-56-4)[duM\\_TriggerTransmit](#page-56-4) shall copy the oldest Container PDU instance in the queue. If the queue is empty/non-existent, the current instance of the Container PDU is copied. If the current instance of the Container PDU is empty/non-existent as well, E\_NOT\_OK

For Container PDUs where the [IpduMContainedTxPduCollectionSemantics](#page-113-1) is set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0) a queueing of Container PDUs is not sup-

Note: As soon as a contained I-PDU is configured to use last-is-best semantics, the

• not necessarily all instances/values of this contained I-PDU are visible on the wire. This behaviour becomes worse if using FlexRay bus systems and the application scheduling are not synchronized with the FlexRay cycle. This could impact communication where sequence counters are used (e.g. E2E protected commu-

• Extended interrupt runtime has to be considered, if e.g. CAN to CAN routing is used and the routing is performed in the context of the receive interrupt, since this would include at least reception, forwarding of a PDU and assembly of a

38 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-38-3"></span>**[SWS\_IpduM\_00220]**

<span id="page-38-1"></span>**[SWS\_IpduM\_00187]**

the Container PDU.c

<span id="page-38-2"></span>**[SWS\_IpduM\_00192]**

<span id="page-38-4"></span>**[SWS\_IpduM\_00257]**

[DIRECT](#page-110-1).

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

<span id="page-38-0"></span>**7.3.4 Transmission of Dynamic Containers**

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

for Dynamic Containers and do not apply to Static Containers.

dFor contained I-PDUs, with [IpduMContainedTxPduCollectionSe](#page-113-1)[mantics](#page-113-1) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0), IpduM shall use PduR\_IpduMTriggerTransmit to fetch the PDU data from its upper layer im-

While it seems natural to use [IpduMContainedTxPduCollectionSemantics](#page-113-1) [IP-](#page-114-0)[DUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0) in combination with [IpduMContainerTxTrigger-](#page-110-3)[Mode](#page-110-3) [IPDUM\\_TRIGGERTRANSMIT](#page-110-2), it may also be used in combination with [IPDUM\\_-](#page-110-1)

The requirements within this chapter and its subchapters complement the transmission

dIf a Container PDU is assembled (see [\[SWS\\_IpduM\\_00188\]](#page-33-0) and [\[SWS\\_IpduM\\_00256\]](#page-33-2)), IpduM shall calculate the overall size of the Container PDU. The total size builds up by the total of all payloads of the contained I-PDUs plus the total length of the corresponding headers. The result shall be the payload size of

dIf a Container PDU has [IpduMContainerTxTriggerMode](#page-110-3) set to [IPDUM\\_DIRECT](#page-110-1) and this Container PDU has been assembled and is passed to PduR, the Parameter PduInfoPtr shall contain a pointer to the assembled Container PDU in SduDataPtr

dIf a Container PDU has [IpduMContainerTxTriggerMode](#page-110-3) set to [IPDUM\\_TRIG-](#page-110-2)[GERTRANSMIT](#page-110-2) and this Container PDU has been assembled in the context of the [IpduM\\_TriggerTransmit](#page-56-4) call, the Parameter PduInfoPtr shall be updated with

39 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

and the total length (according to [\[SWS\\_IpduM\\_00187\]](#page-38-1)) in SduLength.c

the total length (according to [\[SWS\\_IpduM\\_00187\]](#page-38-1)) in SduLength.c

mediately before it transfers the container I-PDU to the lower layer.c

<span id="page-39-0"></span>**7.3.4.1 Queued collection semantics**

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

is already present in that Container PDU.c

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

last-is-best or FIFO semantics.

<span id="page-39-2"></span>**[SWS\_IpduM\_00182]**

<span id="page-39-3"></span>**[SWS\_IpduM\_00183]**

PDU.c

<span id="page-39-1"></span>**[SWS\_IpduM\_00179]**

[lectionSemantics](#page-113-1) set to [IPDUM\\_COLLECT\\_QUEUED](#page-114-1).

in exactly the same order as they are passed to IpduM.

The order regarding the transmission request of the contained I-PDU is retained within the resulting Container PDU, if the Container PDU has [IpduMContainedTxPduCol-](#page-113-1)

Due to the following requirements IpduM will make sure that instances of a contained I-PDU (same PDU-ID) are transmitted (passed to PduR inside their Container PDUs)

dWhen a contained I-PDU with [IpduMContainedTxPduCollectionSemantics](#page-113-1) set to [IPDUM\\_COLLECT\\_QUEUED](#page-114-1) (see [\[ECUC\\_IpduM\\_00198\]](#page-113-2)) is passed to IpduM via [IpduM\\_Transmit](#page-53-0), IpduM shall identify the associated Container PDU and append the contained I-PDU to its payload even if a previous instance of the contained I-PDU

This way a Container PDU can include more than one instance of the same I-PDU. The resulting behavior is FIFO-like in order to preserve the order of I-PDU instances being transmitted. Thus, the upper layer(s) of the receiving IpduM can implement either

dIf a contained I-PDU has [IpduMContainedTxPduCollectionSemantics](#page-113-1) set to [IPDUM\\_COLLECT\\_QUEUED](#page-114-1) (see [\[ECUC\\_IpduM\\_00198\]](#page-113-2)), the [IpduMContainerTx-](#page-110-3)[TriggerMode](#page-110-3) is set to [IPDUM\\_DIRECT](#page-110-1) and adding this contained I-PDU would exceed the maximum size of the Container I-PDU, first the Container PDU shall be triggered. The contained I-PDU shall be added to a new instance of the Container PDU.c

dIf a contained I-PDU has [IpduMContainedTxPduCollectionSemantics](#page-113-1) set to [IPDUM\\_COLLECT\\_QUEUED](#page-114-1) (see [\[ECUC\\_IpduM\\_00198\]](#page-113-2)), the [IpduMContainerTx-](#page-110-3)[TriggerMode](#page-110-3) is set to [IPDUM\\_TRIGGERTRANSMIT](#page-110-2) and adding this contained I-PDU would exceed maximum size of the Container PDU, first the Container PDU shall be queued. Then the contained I-PDU shall be added to a new instance of the Container

40 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-40-0"></span>**7.3.4.2 Triggered Transmission and Last-is-Best semantics**

sion requests for the contained I-PDUs.

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

then the Container PDU shall be triggered.c

is pending. This could lead to two scenarios:

Container PDU" is not valid anymore

*Upstream requirements:* [SRS\\_IpduM\\_02821](#page-17-9)

the Container PDU.

[\[SWS\\_IpduM\\_00259\]](#page-42-1)).

<span id="page-40-2"></span>**[SWS\_IpduM\_00222]**

tainer PDU.c

contained I-PDU.

<span id="page-40-1"></span>**[SWS\_IpduM\_00231]**

In case of contained I-PDUs with [IpduMContainedTxPduCollectionSemantics](#page-113-1) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0), the IpduM collects and stores the transmis-

dIf a contained I-PDU has [IpduMContainedTxPduCollectionSemantics](#page-113-1) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0), the transmission request is updated and the total length of the payloads plus the corresponding headers of all contained I-PDUs which are requested for transmission would exceed the maximum size of the Container PDU,

Note: the overall size of the updated I-PDUs could fluctuate, if contained I-PDUs have dynamic size configured. Exceeding maxumum size of the Container PDU leads to trigger the Container PDU. In case the Conatiner PDU is assembled in the context of the [IpduM\\_TriggerTransmit](#page-56-4), then the length of contained I-PDU configured with dynamic length colud be updated as long as the call of the [IpduM\\_TriggerTransmit](#page-56-4)

1. If current length < updated length of the Container I-PDU with dynamic length, then may be not all contained I-PDUs could be added to the next transmission of

2. If current length > updated length of the Container I-PDU with dynamic length, then may be the primal trigger condition "exceeding the maximum size of the

In both cases, the Container PDU is assembled and transmitted with the latest available contained I-PDU with respect to maximum size of the Container I-PDU (see

dIf a contained I-PDU has [IpduMContainedTxPduCollectionSemantics](#page-113-1) [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0), the Container PDU is assembled and if a PduR\_IpduMTriggerTransmit returns E\_NOT\_OK for a contained I-PDU, IpduM shall omit this contained I-PDU silently and proceed with the assembly of the Con-

Note: The associated Container PDU has be transmitted anyway without the omitted

41 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-41-0"></span>**7.3.4.2.1 Order and re-sorting**

<span id="page-41-1"></span>**[SWS\_IpduM\_00221]**

or re-sorted within the resulting Container PDU:

PDUs according to the configured priority.

only once at the position matching its first occurrence.c

*Upstream requirements:* [SRS\\_IpduM\\_02821](#page-17-9)

[DUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0).

*Upstream requirements:* [SRS\\_IpduM\\_02823](#page-18-0)

*Upstream requirements:* [SRS\\_IpduM\\_02823](#page-18-0)

<span id="page-41-2"></span>**[SWS\_IpduM\_00249]**

<span id="page-41-3"></span>**[SWS\_IpduM\_00258]**

The order regarding the transmission request of the contained I-PDU is either retained

• In case the priority for contained I-PDU (see [IpduMContainedTxPduPrior](#page-70-0)[ityHandling](#page-70-0)) is disabled, then the IpduM rotain the order of the contained I-PDUs according to the passed transmission requests for the first occurrence.

• In case the priority for contained I-PDU (see [IpduMContainedTxPduPrior](#page-70-0)[ityHandling](#page-70-0)) is enabled then the IpduM re-sort the order of the contained I-

dWhen a transmission request of a contained I-PDU is assigned to a Container PDU, the contained I-PDU has [IpduMContainedTxPduCollectionSemantics](#page-113-1) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0) and [IpduMContainedTxPduPriorityHan](#page-70-0)[dling](#page-70-0) is set to FALSE, the IpduM shall retain the order in which the transmission requests are passed to IpduM. That is, the contained I-PDU of the first passed transmission request is placed at the beginning at the container and so on.If a transmission request of the same contained I-PDU is passed multiple times, the IpduM shall store it

Note: Multiple triggers of the same contained I-Pdu during collection of one Container PDU will result in a Container PDU which contains exactly one instance of this contained I-PDU, in case [IpduMContainedTxPduCollectionSemantics](#page-113-1) is set to [IP-](#page-114-0)

dWhen transmission requests of contained I-PDUs are assigned to a Container PDU, the contained I-PDUs with [IpduMContainedTxPduCollectionSemantics](#page-113-1) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0) and [IpduMContainedTxPduPriority-](#page-70-0)[Handling](#page-70-0) is set to TRUE, the IpduM shall collect the transmission request in respect to the [IpduMContainedTxPduPriority](#page-115-1) (highest priority first and so on). Transmission requests of contained I-PDUs with the same [IpduMContainedTxPduPriority](#page-115-1)

dIf a container PDU is assembled and the contained PDUs have [IpduMCon](#page-113-1)[tainedTxPduCollectionSemantics](#page-113-1) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0), the IpduM shall place the contained I-PDUs in the container I-PDU with respect

42 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

shall be collected in the order the transmission request occurred.c

to the configuration and resulting order according to [\[SWS\\_IpduM\\_00221\]](#page-41-1) and

dIf a container PDU is assembled, the contained PDUs have [IpduMContainedTx-](#page-113-1)[PduCollectionSemantics](#page-113-1) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0) and placing a contained I-PDU would exceed maximum size of the Container PDU, the IpduM shall finish the assembly process and keep the remaining transmission requests for the next

The requirements within this chapter and its subchatpers complement the transmission

dFor Container PDUs with static container layout and [IpduMContainerTxTrigger-](#page-110-3)[Mode](#page-110-3) is set to [IPDUM\\_DIRECT](#page-110-1), the IpduM shall trigger the Container PDU when all

Since, Static Container might include not updated contained I-PDUs, there are means to detect the currentness of contained I-PDUs on receiver side. Either update-bits for contained I-PDUs or an unsed area default pattern might be configured. For the

dIn case a contained I-PDU has a configured [IpduMPduUpdateBitPosition](#page-116-3), the IpduM shall ensure that the update bit of this contained I-PDU is set if and only if the

dIn case a Static Container has a configured [IpduMUnusedAreasDefault](#page-111-0), the IpduM shall ensure that all not updated areas of the Container are set to the value of

43 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

[\[SWS\\_IpduM\\_00249\]](#page-41-2).c

<span id="page-42-1"></span>**[SWS\_IpduM\_00259]**

<span id="page-42-3"></span>**[SWS\_IpduM\_00234]**

<span id="page-42-4"></span>**[SWS\_IpduM\_00235]**

<span id="page-42-2"></span>**[SWS\_IpduM\_00233]**

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_IpduM\\_02825](#page-18-1)

contained I-PDU was successfully updated.c

*Upstream requirements:* [SRS\\_IpduM\\_02825](#page-18-1)

*Status:* DRAFT

transmission.c

*Upstream requirements:* [SRS\\_IpduM\\_02823](#page-18-0)

<span id="page-42-0"></span>**7.3.5 Transmission of Static Containers**

*Upstream requirements:* [SRS\\_IpduM\\_02825](#page-18-1)

contained I-PDUs were updated by the upper layer.c

for Static Containers and do not apply to Dynamic Containers.

concrete configuration and configuration rules, see Chapter [10.](#page-65-0)

[IpduMUnusedAreasDefault](#page-111-0) before the Container PDU is sent.c

This allows the IpduM to handle contained I-PDUs with dynamic length also within static containers. However, the receiving IpduM is not able to detect if the SWC or the sending IpduM set the [IpduMUnusedAreasDefault](#page-111-0)-value. Hence, always the

It must be observed, that some bus-systems (eg. CAN-FD and FlexRay) cannot transfer PDUs of arbitrary length and might fill up the sent I-PDU to the next possible length with their own default value. Hence, the configuration of the [IpduMUnusedAreasDe-](#page-111-0)

**[SWS\_IpduM\_00253]** dWhen sending a Static Container PDU, the IPduM shall reduce the size of the Container PDU by omitting not updated data behind the last updated

Caveat: By reducing the size of a Container PDU and applying a padding by the underlying bus, it is possible that on receiver side a contained PDU with the padding pattern of th ebus is received. If this is not acceptable, it shoud be considered using update-bits for the contained PDUs or the system designer has to cope with this by other means.

There exist two possible ways how the reception of a received Container PDU can be

• accept all (only for [IPDUM\\_HEADERTYPE\\_LONG](#page-99-2) and [IPDUM\\_HEADERTYPE\\_-](#page-99-1)

dIf [IpduMContainerPduProcessing](#page-100-1) is set to [IPDUM\\_PROCESSING\\_IMMEDIATE](#page-100-2), the processing of the received Container PDUs shall be executed in the context of [IpduM\\_RxIndication](#page-54-4). Otherwise, it is deferred to the next call to [IpduM\\_Main-](#page-58-3)[FunctionRx](#page-58-3). All deferred Container PDUs shall be processed in the order of their

dIf by a call of [IpduM\\_RxIndication](#page-54-4) a Container PDU is received, the contained

44 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

complete, thus eventually filled up contained I-PDU, will be received.

[fault](#page-111-0) value and the bus-specifc padding-pattern should be aligned.

PDU and the last update bit.c

<span id="page-43-0"></span>**7.3.6 Reception**

[SHORT](#page-99-1))

reception.c

<span id="page-43-1"></span>**[SWS\_IpduM\_00202]**

<span id="page-43-2"></span>**[SWS\_IpduM\_00203]**

I-PDUs shall be extracted.c

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

processed by the IpduM:

• accept configured

<span id="page-44-3"></span>**[SWS\_IpduM\_00205]**

*Upstream requirements:* [SRS\\_IpduM\\_02824](#page-18-2)

= [IPDUM\\_ACCEPT\\_CONFIGURED](#page-101-1).

*Upstream requirements:* [SRS\\_IpduM\\_02824](#page-18-2)

*Upstream requirements:* [SRS\\_IpduM\\_02821](#page-17-9)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

<span id="page-44-4"></span>**[SWS\_IpduM\_00250]**

<span id="page-44-2"></span>**[SWS\_IpduM\_00209]**

<span id="page-44-0"></span>**7.3.6.1 Queueing**

<span id="page-44-1"></span>**[SWS\_IpduM\_00211]**

inside the Container PDU.c

c

dIf for the received Container PDU the configuration parameter [IpduMContainerRx-](#page-101-0)[AcceptContainedPdu](#page-101-0) is set to [IPDUM\\_ACCEPT\\_CONFIGURED](#page-101-1), IpduM shall expect and match only contained I-PDUs ([IpduMContainedRxPdu](#page-103-0)) that reference the [Ip-](#page-99-4)

Note that it is well possible to define several [IpduMContainedRxPdu](#page-103-0)s with the same [IpduMContainedRxPduLongHeaderId](#page-104-0)/[IpduMContainedRxP](#page-104-1)[duShortHeaderId](#page-104-1) as long as the [IpduMContainedRxPdu](#page-103-0)s are assigned to different [IpduMContainerRxPdu](#page-99-4)s (via [IpduMContainedRxInContainerPduRef](#page-105-0)) with each [IpduMContainerRxPdu](#page-99-4) having [IpduMContainerRxAcceptContainedPdu](#page-101-0)

dFor an [IpduMContainerRxPdu](#page-99-4) with[IpduMContainerRxAcceptContainedPdu](#page-101-0) = [IPDUM\\_ACCEPT\\_CONFIGURED](#page-101-1) and [IpduMContainerHeaderSize](#page-99-0) = [IPDUM\\_-](#page-99-2) [HEADERTYPE\\_LONG](#page-99-2) or [IPDUM\\_HEADERTYPE\\_SHORT](#page-99-1) the following constraint applies:

• [IpduMContainedRxPdu](#page-103-0)s with an [IpduMContainedRxInContainerPduRef](#page-105-0) to that specific [IpduMContainerRxPdu](#page-99-4) shall have unique [IpduMContaine](#page-104-0)[dRxPduLongHeaderId](#page-104-0) or [IpduMContainedRxPduShortHeaderId](#page-104-1), respec-

dEach contained I-PDU shall be notified to PduR via PduR\_IpduMRxIndication. IpduM shall indicate the contained I-PDUs in the same order as the I-PDUs are located

dIf a Container PDU is received and [IpduMContainerPduProcessing](#page-100-1) is set to

45 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

[IPDUM\\_PROCESSING\\_DEFERRED](#page-100-3), the Container PDU shall be queued.c

tively, defined in the context of that [IpduMContainerRxPdu](#page-99-4).

[duMContainerRxPdu](#page-99-4) in [IpduMContainedRxInContainerPduRef](#page-105-0).c

<span id="page-45-1"></span>**[SWS\_IpduM\_00212]**

<span id="page-45-2"></span>**[SWS\_IpduM\_00204]**

<span id="page-45-3"></span>**[SWS\_IpduM\_00206]**

<span id="page-45-4"></span>**[SWS\_IpduM\_00251]**

I-PDU:

c

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

<span id="page-45-0"></span>**7.3.7 Reception of Dynamic Containers**

*Upstream requirements:* [SRS\\_IpduM\\_02824](#page-18-2)

[ContainerPduRef](#page-105-0) defined.

*Upstream requirements:* [SRS\\_IpduM\\_02824](#page-18-2)

*Upstream requirements:* [SRS\\_IpduM\\_02824](#page-18-2)

[IpduMContainedRxPduShortHeaderId](#page-104-1), respectively.c

be reported to [\[9,](#page-11-11) DET] via Det\_ReportRuntimeError.c

Dynamic Containers and do not apply to Static Containers.

dIf receiving a new instance of a Container PDU would exceed [IpduMContain](#page-100-0)[erQueueSize](#page-100-0) the oldest instance shall be discarded and [IPDUM\\_E\\_QUEUEOVFL](#page-50-4) shall

The requirements within this chapter and its subchapters complement the reception of

dFor each contained I-PDU of a received Container PDU where the [IpduMContain](#page-99-4)[erRxPdu](#page-99-4) has [IpduMContainerRxAcceptContainedPdu](#page-101-0) = [IPDUM\\_ACCEPT\\_ALL](#page-101-2) the ID from the PDU header shall be used to identify the corresponding contained

• If the received Container PDU uses long or short header ([IpduMContainer-](#page-99-0)[HeaderSize](#page-99-0) = [IPDUM\\_HEADERTYPE\\_LONG](#page-99-2) or [IPDUM\\_HEADERTYPE\\_SHORT](#page-99-1), respectively) the ID shall be compared with the [IpduMContainedRxPduLong-](#page-104-0)[HeaderId](#page-104-0) or [IpduMContainedRxPduShortHeaderId](#page-104-1), respectively, in the set of [IpduMContainedRxPdu](#page-103-0)s which do not have an [IpduMContainedRxIn-](#page-105-0)

dFor a received Container PDU with [IpduMContainerRxAcceptContainedPdu](#page-101-0)[=](#page-101-2) [IPDUM\\_ACCEPT\\_ALL](#page-101-2), IpduM shall expect and match only [IpduMContainedRxPdu](#page-103-0)s

dAll [IpduMContainedRxPdu](#page-103-0)s with no [IpduMContainedRxInContainerPduRef](#page-105-0) and a defined [IpduMContainedRxPduLongHeaderId](#page-104-0) or [IpduMContainedRxP](#page-104-1)[duShortHeaderId](#page-104-1), shall have a unique [IpduMContainedRxPduLongHeaderId](#page-104-0) or

46 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

which do not have an [IpduMContainedRxInContainerPduRef](#page-105-0) defined.c

Note that due to [\[SWS\\_IpduM\\_00206\]](#page-45-3) it is NOT allowed to define several [IpduMCon](#page-103-0)[tainedRxPdu](#page-103-0)s with the same [IpduMContainedRxPduShortHeaderId](#page-104-1) / [IpduM-](#page-104-0)[ContainedRxPduLongHeaderId](#page-104-0) and no assignment to [IpduMContainerRxPdu](#page-99-4)

Note that it is well possible to have two [IpduMContainedRxPdu](#page-103-0)s with no assignment to [IpduMContainerRxPdu](#page-99-4) (no [IpduMContainedRxInContainerPduRef](#page-105-0) defined) which have the same header id value defined, as long as one [IpduMCon](#page-103-0)[tainedRxPdu](#page-103-0) has an [IpduMContainedRxPduShortHeaderId](#page-104-1) defined and the other [IpduMContainedRxPdu](#page-103-0) has an [IpduMContainedRxPduLongHeaderId](#page-104-0) de-

Note that due to two ways how [IpduMContainedRxPdu](#page-103-0)s can interact with [IpduM-](#page-99-4)[ContainerRxPdu](#page-99-4) ([IPDUM\\_ACCEPT\\_CONFIGURED](#page-101-1) and [IPDUM\\_ACCEPT\\_ALL](#page-101-2) definition at the [IpduMContainerRxPdu](#page-99-4)) it is well possible that [IpduMContainedRxPdu](#page-103-0)s with the same [IpduMContainedRxPduShortHeaderId](#page-104-1) / [IpduMContainedRxP](#page-104-0)[duLongHeaderId](#page-104-0) exist as long as the constraints defined in [\[SWS\\_IpduM\\_00250\]](#page-44-4),

dIf a contained I-PDU of a received [IpduMContainerRxPdu](#page-99-4) with [IpduMContain](#page-101-0)[erRxAcceptContainedPdu](#page-101-0) = [IPDUM\\_ACCEPT\\_ALL](#page-101-2) can not be matched according

dFor each contained I-PDU the length given in its header shall be used as the length

dWhen processing a received Container PDU and detecting a header containing the ID 0 the processing for this Container PDU shall be stopped and the remaining bytes

Rationale: A header ID of 0 means that Container PDU has been filled with padding

[\[SWS\\_IpduM\\_00210\]](#page-46-2) does not mean that always a 0 has to be expected at the end of

47 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

to [\[SWS\\_IpduM\\_00206\]](#page-45-3) then this contained I-PDU shall be discarded silently.c

(no [IpduMContainedRxInContainerPduRef](#page-105-0) defined).

*Upstream requirements:* [SRS\\_IpduM\\_02820,](#page-17-7) [SRS\\_IpduM\\_02824](#page-18-2)

fined.

[\[SWS\\_IpduM\\_00251\]](#page-45-4) are fulfilled.

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

bytes and no further data is contained.

<span id="page-46-0"></span>**[SWS\_IpduM\_00207]**

<span id="page-46-1"></span>**[SWS\_IpduM\_00208]**

<span id="page-46-2"></span>**[SWS\_IpduM\_00210]**

shall be ignored.c

the payload.

of the corresponding I-PDU.c

<span id="page-47-0"></span>**7.3.8 Reception of Static Containers**

<span id="page-47-3"></span>**[SWS\_IpduM\_00236]**

but not set update bits.

<span id="page-47-1"></span>**7.3.9 Errorhandling**

PDU can be considered padding.

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

header is to be expected behind it.

do not build up a valid header.

<span id="page-47-2"></span>**[SWS\_IpduM\_00213]**

allways valid.

*Status:* DRAFT

*Upstream requirements:* [SRS\\_IpduM\\_02825](#page-18-1)

Static Containers and do not apply to Dynamic Containers.

configured per contained I-PDU (see [\[ECUC\\_IpduM\\_00207\]](#page-105-1)).

The requirements within this chapter and its subchatpers complement the reception of

In order for the receiving IpduM module to be able to determine which of the PDUs in a received Static Container have actually been updated on the transmitter side, additional update information, so called PDU update bits within the Container Pdu, can be

dIn case a received contained I-PDU has a configured update bit, the IpduM module shall only process and indicate it to the upper layer if its received update-bit is set.c

The above requirement results in silently ignoring contained I-PDUs with configured

With respect to [\[SWS\\_IpduM\\_00236\]](#page-47-3) expected contained I-PDUs without a configured update-bit are always processed and indicated to the upper layer. They are assumed

There are bus systems where it is not possible to set an arbitrary size for the transmitted L-PDU (e.g. CanFD). The valid payload length of a Container PDU can be derived from the contained headers. Therefore, the difference to the actual length of the Container

Assumption is that underlying bus modules are configured such that the padded values

dWhen processing a received Container PDU and detecting a header where the payload length exceeds the remaining bytes of the container the processing for this Container PDU shall be stopped and the remaining bytes shall be ignored. Furthermore, [IPDUM\\_E\\_HEADER](#page-50-5) shall be reported to [\[9,](#page-11-11) DET] via Det\_ReportRuntimeError.c

A header with a payload length greater than the remaining byte is invalid. No further

48 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-48-2"></span>**[SWS\_IpduM\_00214]**

<span id="page-48-5"></span>**[SWS\_IpduM\_00237]**

*Status:* DRAFT

<span id="page-48-0"></span>**7.3.10 Metadata handling**

<span id="page-48-3"></span>**[SWS\_IpduM\_00228]**

<span id="page-48-4"></span>**[SWS\_IpduM\_00229]**

to true.

Data.c

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02825](#page-18-1)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

MetaDataType, see [\[SWS\\_IpduM\\_00230\]](#page-122-3).

<span id="page-48-1"></span>**7.4 Basic Software Distribution**

be reported to [\[9,](#page-11-11) DET] via Det\_ReportError.c

[tainerHeaderSize](#page-108-0) the remaining bytes shall be ignored.c

dIf the remaining bytes in a Container PDU are less than the configured [IpduMCon-](#page-108-0)

dWhen processing a received Container PDU with [IpduMContainerHeaderSize](#page-108-0) set to [IPDUM\\_HEADERTYPE\\_NONE](#page-99-3), the IpduM shall ignore all contained PDUs that are according to their configuration not or not completely contained in the received Container PDU. Such contained I-PDUs shall not be indicated to the upper layer. If Development Error Detection is configured ([IpduMDevErrorDetect](#page-71-2)) [IPDUM\\_E\\_CONTAINER](#page-50-6) shall

The requirements of this section only apply if [IpduMMetaDataSupport](#page-72-0) is configured

dIn case a Container PDU supports MetaData, the IpduM shall use the MetaData last

dIn case the IpduM receives a Container PDU with MetaData, the IpduM shall forward the MetaData of the Container PDU along with all contained I-PDU that support Meta-

The IpduM does not rearrange MetaData. Thus, it only supports contained I-PDUs assigned to the same Container PDUs, which have no MetaData or have the same

In order to provide a load distribution amongst different partitions (cores), the different parts of the Com-Stack shall be allocated to the different partitions. Hereby it shall

49 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

collected from the contained I-PDUs when sending the Container PDU.c

be supported that such a partitioning happens on a per-network-type basis, i.e., the FlexRay, CAN, and Ethernet part of the Com-Stack shall be locatable onto different

In order to support such a flexible allocation with reducing the amount of cross-partition communication (and thus (potentially blocking) synchronization) the main threads of execution in the IpduM module (namely the respective MainFunctions) can be split into different MainFunctions (at least one per partition). This way the flow of reception / transmission stays within the scope of a single network (and thus within a single partition) and therefore does not require special multi- partition capable communication

In order to manage different timing requirements each MainFunction instance defines

dIpduM Container Pdus shall be processed within the MainFunction, which is referenced by the Container Pdu configuration parameters (i.e. [IpduMContainerRxPdu](#page-99-4)

<span id="page-49-2"></span>**[SWS\_IpduM\_91003] Definiton of development errors in module IpduM**

*Type of error Related error code Error value* API service called with wrong parameter IPDUM\_E\_PARAM 0x10 NULL pointer checking IPDUM\_E\_PARAM\_POINTER 0x11

Invalid configuration set selection IPDUM\_E\_INIT\_FAILED 0x21

50 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-49-5"></span><span id="page-49-4"></span><span id="page-49-3"></span>IPDUM\_E\_UNINIT 0x20

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-16-6) [SRS\\_BSW\\_00414](#page-16-7)

distinct partitions (cores).

and synchronization primitives.

and [IpduMContainerTxPdu](#page-108-3)).c

<span id="page-49-0"></span>**7.5 Error Classification**

API service (except IpduM\_MainFunctionTx,Ipdu M\_MainFunctionRx and IpduM\_GetVersionInfo)

used without module initialization

<span id="page-49-1"></span>**7.5.1 Development Errors**

its time base individually.

**[SWS\_IpduM\_00252]**

*Status:* DRAFT

d

c

<span id="page-50-0"></span>**7.5.2 Runtime Errors**

<span id="page-50-1"></span>**7.5.3 Production Errors**

There are no production errors.

<span id="page-50-2"></span>**7.5.4 Extended Production Errors**

There are no extended production errors.

d

c

<span id="page-50-3"></span>**[SWS\_IpduM\_91004] Definiton of runtime errors in module IpduM**

<span id="page-50-6"></span><span id="page-50-5"></span><span id="page-50-4"></span>*Type of error Related error code Error value* Erroneous header detected IPDUM\_E\_HEADER 0x30 Container Queue overflow IPDUM\_E\_QUEUEOVFL 0x31 Partly or erroneous container received IPDUM\_E\_CONTAINER 0x32

51 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

*Upstream requirements:* [SRS\\_IpduM\\_02820,](#page-17-7) [SRS\\_IpduM\\_02825](#page-18-1)

<span id="page-51-1"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-16-8)

*Upstream requirements:* [SRS\\_BSW\\_00357](#page-16-9)

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

[POINTER](#page-49-5) for pointer parameters.c

<span id="page-51-2"></span>**8.1 Imported types**

<span id="page-51-3"></span>**8.2 Type definitions**

<span id="page-51-4"></span>**8.2.1 IpduM\_ConfigType**

*Upstream requirements:* [SRS\\_BSW\\_00438](#page-16-10)

<span id="page-51-7"></span>*Name* IpduM\_ConfigType

*Kind* Structure

*Available via* IpduM.h

d

c

d

Comtype

dIf [IpduMDevErrorDetect](#page-71-2) is configured to TRUE, all IpduM APIs shall check their input parameters and report detected errors to [\[9,](#page-11-11) DET] via Det\_ReportError. [IPDUM\\_E\\_PARAM](#page-49-4) shall be reported for normal parameters and [IPDUM\\_E\\_PARAM\\_-](#page-49-5)

This chapter lists all imported types and the corresponding modules.

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

<span id="page-51-6"></span>**[SWS\_IpduM\_00159] Definition of datatype IpduM\_ConfigType**

*Description* This is the type of the data structure containing the initialization data for the I-PDU multiplexer.

52 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

ComStack\_Types.h PduLengthType

Std\_Types.h Std\_VersionInfoType

<span id="page-51-5"></span>**[SWS\_IpduM\_00102] Definition of imported datatypes of module IpduM**

<span id="page-51-0"></span>**[SWS\_IpduM\_00028]**

c

d

c

<span id="page-52-1"></span>**8.3 Function definitions**

*Service Name* IpduM\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IpduM.h

<span id="page-52-3"></span>**[SWS\_IpduM\_00033]**

<span id="page-52-4"></span>**[SWS\_IpduM\_00084]**

*Syntax* void IpduM\_Init (

)

*Description* Initializes the I-PDU Multiplexer.

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-16-13)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-16-15)

<span id="page-52-2"></span>**8.3.1 IpduM\_Init**

This is a list of functions provided for upper layer modules.

<span id="page-52-0"></span>**[SWS\_IpduM\_00032] Definition of API function IpduM\_Init**

<span id="page-52-5"></span>[const IpduM\\_ConfigType\\*](#page-51-7) config

[00369](#page-16-14)

*Upstream requirements:* [SRS\\_BSW\\_00344,](#page-16-11) [SRS\\_BSW\\_00405,](#page-16-12) [SRS\\_BSW\\_00101,](#page-16-13) [SRS\\_BSW\\_-](#page-16-14)

*Parameters (in)* config Implementation specific structure with configuration parameters.

dThe function [IpduM\\_Init](#page-52-5) shall initialize all module-related global variables.c

dThe behavior of the IpduM is unspecified until a correct call to [IpduM\\_Init](#page-52-5) is made.c

53 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

In configurations, in which IpduM is assigned to more than one partition (i.e. IpduM\_Main Functions are mapped to partitions), IpduM may provide one init function per partition.

<span id="page-53-1"></span>**8.3.2 IpduM\_GetVersionInfo**

*Service Name* IpduM\_GetVersionInfo

*Service ID [hex]* 0x01

*Return value* None

*Available via* IpduM.h

<span id="page-53-2"></span>**8.3.3 IpduM\_Transmit**

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-16-14)

)

*Description* Requests transmission of a PDU.

*Syntax* Std\_ReturnType IpduM\_Transmit (

*Service Name* IpduM\_Transmit

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void IpduM\_GetVersionInfo (

*Description* Service returns the version information of this module.

<span id="page-53-4"></span>**[SWS\_IpduM\_00043] Definition of API function IpduM\_Transmit**

<span id="page-53-0"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

5

54 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

)

d

c

d

<span id="page-53-3"></span>**[SWS\_IpduM\_00037] Definition of API function IpduM\_GetVersionInfo** *Upstream requirements:* [SRS\\_BSW\\_00407,](#page-16-16) [SRS\\_BSW\\_00369,](#page-16-14) [SRS\\_BSW\\_00003](#page-16-17)

<span id="page-53-5"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

4

<span id="page-54-2"></span>**[SWS\_IpduM\_00040] Definition of callback function IpduM\_RxIndication**

*Upstream requirements:* [SRS\\_BSW\\_00369,](#page-16-14) [SRS\\_IpduM\\_02817](#page-17-6)

<span id="page-54-4"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

Router, see PduR\_IpduMRxIndication in the [\[10,](#page-11-12) SWS PDU Router].c

dIf there is a static part configured in a multiplexed SDU received from the PDU Router, the function [IpduM\\_RxIndication](#page-54-4) transforms the incoming I-PDU ID into the correct I-PDU ID for the static part's destination and then forwards the SDU via the PDU

55 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

*Available via* IpduM.h

<span id="page-54-0"></span>**8.4 Callback notifications**

*Service Name* IpduM\_RxIndication

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IpduM.h

<span id="page-54-3"></span>**[SWS\_IpduM\_00041]**

*Sync/Async* Synchronous

*Syntax* void IpduM\_RxIndication (

)

*Upstream requirements:* [SRS\\_IpduM\\_02812](#page-17-0)

<span id="page-54-1"></span>**8.4.1 IpduM\_RxIndication**

For a detailed description read Chapter [7.2.4.1.](#page-23-2)

c

d

c

<span id="page-55-2"></span>**[SWS\_IpduM\_00042]**

<span id="page-55-4"></span>**[SWS\_IpduM\_00217]**

<span id="page-55-3"></span>**[SWS\_IpduM\_00086]**

receive interrupt.c

d

c

*Upstream requirements:* [SRS\\_IpduM\\_02812](#page-17-0)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02812](#page-17-0)

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-16-14)

*Service Name* IpduM\_TxConfirmation

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IpduM.h

*Sync/Async* Synchronous

*Syntax* void IpduM\_TxConfirmation (

)

<span id="page-55-5"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

<span id="page-55-0"></span>**8.4.2 IpduM\_TxConfirmation**

PduR\_IpduMRxIndication (see [\[SWS\\_IpduM\\_00105\]](#page-59-2)).c

dWhen a multiplexed I-PDU is received from the PDU Router the function [IpduM\\_-](#page-54-4) [RxIndication](#page-54-4) uses the incoming I-PDU ID and the selector field to find out the correct I-PDU ID for the dynamic part's destination and then forwards the I-PDU via the

dWhen a Container PDU is received from the PDU Router, the function [Ip](#page-54-4)[duM\\_RxIndication](#page-54-4) forwards the contained I-PDUs via the PDU Router, using

dThe function [IpduM\\_RxIndication](#page-54-4) shall be callable in interrupt context, e.g. from

<span id="page-55-1"></span>**[SWS\_IpduM\_00044] Definition of callback function IpduM\_TxConfirmation**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

56 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

PDU Router, see PduR\_IpduMRxIndication in the [\[10,](#page-11-12) SWS PDU Router].c

<span id="page-56-3"></span>**[SWS\_IpduM\_00088]**

<span id="page-56-2"></span>**[SWS\_IpduM\_00087]**

from a transmit interrupt.c

d

c

<span id="page-56-1"></span>**8.4.3 IpduM\_TriggerTransmit**

*Upstream requirements:* [SRS\\_IpduM\\_02814](#page-17-2)

multiplexed I-PDU or Container PDU.c

*Upstream requirements:* [SRS\\_IpduM\\_02814](#page-17-2)

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-16-14)

*Service Name* IpduM\_TriggerTransmit

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* IpduM.h

*Sync/Async* Synchronous

<span id="page-56-4"></span>)

*Syntax* Std\_ReturnType IpduM\_TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

57 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

<span id="page-56-5"></span>data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

dThe function [IpduM\\_TxConfirmation](#page-55-5) shall translate the confirmation received from the PDU Router into confirmations for the I-PDUs which where contained in the sent

These confirmations are given again to the PDU Router that has to route them to COM.

dThe function [IpduM\\_TxConfirmation](#page-55-5) shall be callable in interrupt context, e.g.

<span id="page-56-0"></span>**[SWS\_IpduM\_00060] Definition of callback function IpduM\_TriggerTransmit**

<span id="page-57-3"></span>**[SWS\_IpduM\_00090]**

<span id="page-57-4"></span>**[SWS\_IpduM\_00091]**

received LIN header.

<span id="page-57-2"></span>**[SWS\_IpduM\_00089]**

*Upstream requirements:* [SRS\\_IpduM\\_02810](#page-17-10)

*Upstream requirements:* [SRS\\_IpduM\\_02810](#page-17-10)

*Upstream requirements:* [SRS\\_IpduM\\_02810](#page-17-10)

<span id="page-57-0"></span>**8.5 Scheduled functions**

*Service Name* IpduM\_MainFunctionTx

*Service ID [hex]* 0x12

*Syntax* void IpduM\_MainFunctionTx ( void )

<span id="page-57-1"></span>within the calls from PduR.

static part (synchronous to the FlexRay global time).

dWithin the function [IpduM\\_TriggerTransmit](#page-56-4), the IpduM shall copy the contents of its I-PDU transmit buffer to the PDU buffer given by [PduInfoPtr](#page-56-5)->SduDataPtr and

update [PduInfoPtr](#page-56-5)->SduLength with length of the copied data accordingly.c

dThe IpduM shall take care about the data consistency during providing the data.c

Use case: This function is used e.g. by the LIN Master for sending out a LIN frame. In this case, the trigger transmit can be initiated by the Master schedule table itself or a

This function is also used by the FlexRay Interface for requesting PDUs to be sent in

dThe function [IpduM\\_TriggerTransmit](#page-56-4) shall be callable in interrupt context.c

Many of the functions of the IpduM module are called synchronous in the context of the upper layer (for transmission) and in the context of the lower layer (for reception). However, some functionality is excuted deferred. Therefore, it is performed in either [IpduM\\_MainFunctionTx](#page-57-1) or [IpduM\\_MainFunctionRx](#page-58-3), dependent on the respec-

**[SWS\_IpduM\_91002] Definition of scheduled function IpduM\_MainFunctionTx** d

*Description* This function performs the processing of the transmission activities that are not directly handled

5

58 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

Per configured IpduMMainFunctionTx instance one IpduM\_MainFunctionTx\_<shortName> shall be implemented. Hereby <shortName> is the short name of the IpduMMainFunctionTx

tive functionality is associated to the sender or receiver side respectively.

configuration container in the ECU configuration.

<span id="page-58-3"></span>4

**[SWS\_IpduM\_91001] Definition of scheduled function IpduM\_MainFunctionRx** d

*Description* This function performs the processing of the reception activities that are not directly handled

This chapter defines all interfaces that are required to fulfill the core functionality of the

<span id="page-58-0"></span>**[SWS\_IpduM\_00104] Definition of mandatory interfaces required by module Ipdu**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

59 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

been configured then this callout shall be called.

configuration container in the ECU configuration.

In this chapter, all interfaces required from other modules are listed.

Per configured IpduMMainFunctionRx instance one IpduM\_MainFunctionRx\_<shortName> shall be implemented. Hereby <shortName> is the short name of the IpduMMainFunctionRx

*Available via* IpduM\_SchM.h

*Service Name* IpduM\_MainFunctionRx

*Service ID [hex]* 0x11

*Available via* IpduM\_SchM.h

<span id="page-58-1"></span>**8.6 Expected interfaces**

<span id="page-58-2"></span>**8.6.1 Mandatory Interfaces**

*Upstream requirements:* [SRS\\_BSW\\_00009](#page-16-18)

*API Function Header File Description*

*Syntax* void IpduM\_MainFunctionRx ( void )

within the calls from PduR.

c

c

module.

**M**

d

c

communication interface module.

changing PduInfoPtr.

transmit a PDU.

module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->Sdu Length. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->Sdu Length. If not, it returns E\_NOT\_OK without

confirms the transmission of a PDU, or the failure to

This chapter defines all interfaces that are required to fulfill an optional functionality of

<span id="page-59-2"></span>**[SWS\_IpduM\_00105] Definition of optional interfaces requested by module Ipdu**

Det\_ReportError Det.h Service to report development errors.

PduR\_IpduMTransmit PduR\_IpduM.h Requests transmission of a PDU.

PduR\_IpduMRxIndication PduR\_IpduM.h Indication of a received PDU from a lower layer

PduR\_IpduMTriggerTransmit PduR\_IpduM.h Within this API, the upper layer module (called

PduR\_IpduMTxConfirmation PduR\_IpduM.h The lower layer communication interface module

60 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-59-0"></span>**8.6.2 Optional Interfaces**

*Upstream requirements:* [SRS\\_BSW\\_00009](#page-16-18)

<span id="page-59-1"></span>**8.6.3 Configurable interfaces**

Not applicable.

*API Function Header File Description*

the module.

**M**

d

c

<span id="page-60-0"></span>**9 Sequence diagrams**

**tion**

the multiplexed I-PDU.

<span id="page-60-1"></span>**9.1 Transmission of a multiplexed I-PDU and Transmit confirma-**

The following sequence chart shows a transmit request initiated by the COM layer. The transmit request is for an I-PDU which has to be transmitted within a multiplexed I-PDU. In the IpduM module is configured that this transmitted I-PDU triggers the sending of

61 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

 -

!-

Assemble PDU ()

start timeout for TxConfirmation observation()

«module» IpduM

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

CanIf\_Transmit()

PduR\_CanIfTxConfirmation(PduIdType, Std\_ReturnType)

-

PduR\_CanIfTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_CanIfTxConfirmation()

PduR\_CanIfTxConfirmation()

IpduM\_TxConfirmation(PduIdType, Std\_ReturnType)

IpduM\_TxConfirmation()

**Figure 9.1: Transmission and confirmation of multiplexed I-PDU with triggering**

62 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

IpduM\_TxConfirmation()

PduR\_IpduMTxConfirmation()

PduR\_IpduMTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_IpduMTxConfirmation()

PduR\_IpduMTransmit()

IpduM\_Transmit()

IpduM\_TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_IpduMTxConfirmation(PduIdType, Std\_ReturnType)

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

[unexpected TxConfirmation]

Com\_TxConfirmation()

PduR\_ComTransmit()

Com\_TxConfirmation()

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

«module» PduR

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*):

AUTOSAR CP R24-11

«module» CanIf

 

&

# \$
# %-

copy data from IPduM buffer()

 
 -

"-

<span id="page-62-0"></span>**9.2 Transmission of a multiplexed I-PDU without Trigger**

takes place. For configuration see [\[ECUC\\_IpduM\\_00052\]](#page-76-1).

PduR\_ComTransmit()

<span id="page-62-1"></span>**9.3 Reception of the multiplexed I-PDU**

to the PDU Router module.

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*):

«module» Com

Std\_ReturnType

The following sequence chart shows a transmit request initiated by the COM layer. Because of the configuration of the IpduM, no transmit request for the IpduM I-PDU

> «module» PduR

**Figure 9.2: Transmission of a multiplexed I-PDU without triggering**

The following sequence chart shows a reception of a multiplexed I-PDU. The I-PDU contains a static and a dynamic part and both are configured to create an RxIndication

63 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

- -

- - 

 

 -

 

IpduM\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

IpduM\_Transmit()

  -

 - -

AUTOSAR CP R24-11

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

Com\_RxIndication(PduIdType,

Com\_RxIndication()

Com\_RxIndication()

Com\_RxIndication(PduIdType,

PduInfoType\*)

<span id="page-63-0"></span>**9.4 Trigger Transmit**

PduInfoType\*)

«module» PduR

PduInfoType\*)

!" -

const uint8\*)

IpduM\_RxIndication(PduIdType, const

!" -

  - " \*\$%&'

IpduM\_RxIndication()

**Figure 9.3: Reception of a multiplexed I-PDU**

The following sequence chart shows a Trigger Transmit request from an interface layer.

64 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

PduR\_IpduMRxIndication()

 - " \*\$%&'

PduR\_IpduMRxIndication()

PduR\_IpduMRxIndication(PduIdType,

 -

 -

PduR\_IpduMRxIndication(PduIdType, const uint8\*)

 () \*\$%& % -

PduR\_CanIfRxIndication()

 () \*\$%& % -

AUTOSAR CP R24-11

«module» CanIf

 -

 

 -

  -

 -

" #\$

«module» IpduM

PduR\_FrIfTriggerTransmit(uint8, PduIdType, uint8\*)

PduR\_FrIfTriggerTransmit()

IpduM\_TriggerTransmit()

**Figure 9.4: Trigger Transmit request from interface layer**

65 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

IpduM\_TriggerTransmit(Std\_ReturnType, PduIdType,

PduInfoType\*)

-

 - 

 -

«module» Com

«module» PduR

AUTOSAR CP R24-11

«module» FrIf

 ! "

<span id="page-65-0"></span>**10 Configuration specification**

<span id="page-65-1"></span>**10.1 How to read this chapter**

IpduM.

SWS\_BSWGeneral.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-65-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-65-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

66 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

intend to leave Chapter [10.1](#page-65-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-120-0) specifies published information of the module IpduM.

<span id="page-65-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-19-0) and Chapter [8.](#page-51-1)

IpduMMainTxPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> IpduMSelectorField: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

IpduMRxIndication: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

IpduMRxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMConfig: EcucParamConfContainerDef

+reference +reference

+subContainer

IpduMTxStaticSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMTxDynamicSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

IpduMMainRxPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

IpduMMainFunctionTx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IpduMMainTxTimeBase: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

EcucPartition: EcucParamConfContainerDef

+destination

IpduMTxPathway: EcucParamConfContainerDef

+subContainer

+subContainer

+subContainer

**Figure 10.1: IpduM Configuration Overview (for I-PDU Multiplexing)**

67 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

IpduMMainFunctionRx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

IpduMMainRxTimeBase: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

IpduMTxStaticPart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 0

IpduMTxRequest: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

+subContainer

**[ECUC\_IpduM\_00204] Definition of EcucModuleDef IpduM** d

<span id="page-66-0"></span>**10.2.1 Configuration overview**

IpduMGeneral: EcucParamConfContainerDef

+container

<span id="page-66-1"></span>**10.2.2 IpduM**

IpduM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> IpduMTxDynamicPart: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+container

+subContainer

<span id="page-67-0"></span>• The IpduMTxPathway subcontainer includes information

• The IpduMRxPathway includes information about received

PublishedInformation container. Note that these parameters do not have any configuration class setting, since they are published

• The IpduMContainerTxPdu and IpduMContainedTxPdu include information about the sending of ContainerPdus. • The IpduMContainerRxPdu and IpduMContainedRxPdu include information about the reception of ContainerPdus.

**Module Name** IpduM

**Post-Build Variant Support** true

**Included Containers**

c

IpduM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+module

AUTOSARParameterDefinition: EcucDefinitionCollection

**Description** Configuration of the IpduM (Ipdu Multiplexer) module.

**Container Name Multiplicity Scope / Dependency**

IpduMGeneral: EcucParamConfContainerDef

> IpduMRxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+subContainer +subContainer

IpduMContainedTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.2: IpduM**

68 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

IpduMTxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+container

+container

+subContainer

IpduMContainerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[IpduMGeneral](#page-70-1) 1 Contains the general configuration parameters of IpduM. [IpduMPublishedInformation](#page-120-2) 1 Additional published parameters not covered by Common

[IpduMConfig](#page-68-1) 1 This container contains the sub containers of the IpduM module.

about sent I-PDUs.

I-PDUs.

information.

IpduMConfig: EcucParamConfContainerDef

IpduMMainFunctionRx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

IpduMMaxTxPathwayCnt: EcucIntegerParamDef

+subContainer +subContainer

IpduMContainerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IpduMMaxTxBufferSize: EcucIntegerParamDef

> IpduMContainedRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter +parameter

+subContainer +subContainer

IpduMMainFunctionTx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**[ECUC\_IpduM\_00059] Definition of EcucParamConfContainerDef IpduMConfig** d

<span id="page-68-1"></span>• The IpduMTxPathway subcontainer includes information about sent I-PDUs.

• The IpduMContainerTxPdu and IpduMContainedTxPdu include information about

• The IpduMContainerRxPdu and IpduMContainedRxPdu include information about

• The IpduMRxPathway includes information about received I-PDUs.

**Description** This container contains the sub containers of the IpduM module.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** IpduMMaxTxBufferSize

**Type** EcucIntegerParamDef

**Parent Container** [IpduMConfig](#page-68-1)

**Multiplicity** 0..1

**Range** 0 .. 65535

the sending of ContainerPdus.

the reception of ContainerPdus.

[IpduMMaxTxBufferSize](#page-68-2) 0..1 [\[ECUC\\_IpduM\\_00166\]](#page-68-3) [IpduMMaxTxPathwayCnt](#page-69-1) 0..1 [\[ECUC\\_IpduM\\_00165\]](#page-69-2)

[IpduMContainedRxPdu](#page-103-0) 0..\* Configuration of a received contained Pdu. [IpduMContainedTxPdu](#page-112-1) 0..\* Configuration of a sender ContainedPdu.

[IpduMContainerTxPdu](#page-108-3) 0..\* Configuration of a transmitted container Pdu.

[IpduMRxPathway](#page-86-1) 0..\* includes information about received I-PDUs [IpduMTxPathway](#page-74-1) 0..\* includes information about sent I-PDUs

[IpduMContainerRxPdu](#page-99-4) 0..\* Configuration of a receiver ContainerPdu which may collect

[IpduMMainFunctionRx](#page-117-1) 0..\* Each element of this container defines one instance IpduM\_Main

[IpduMMainFunctionTx](#page-119-2) 0..\* Each element of this container defines one instance IpduM\_Main

<span id="page-68-3"></span>**[ECUC\_IpduM\_00166] Definition of EcucIntegerParamDef IpduMMaxTxBuffer**

5

69 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-68-2"></span>post-build loadable implementation using static memory allocation.

**Description** Maximum total size of all Tx buffers. This parameter is needed only in case of

several ContainedPdus.

(mutual exclusive to ComTimeBase).

FunctionRx, in case multi-core distribution feature is active.

FunctionTx, in case multi-core distribution feature is active

<span id="page-68-0"></span>**10.2.3 IpduMConfig**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Size** d

**Container Name** IpduMConfig **Parent Container** [IpduM](#page-67-0)

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

<span id="page-69-2"></span>**[ECUC\_IpduM\_00165] Definition of EcucIntegerParamDef IpduMMaxTxPathway**

**Description** Maximum number of transmitted IPdus. This parameter is needed only in case of

**Post-build time** –

**Post-build time** –

**[ECUC\_IpduM\_00130] Definition of EcucParamConfContainerDef IpduMGeneral**

70 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-69-1"></span>post-build loadable implementation using static memory allocation.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [IpduMConfig](#page-68-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-69-0"></span>**10.2.4 IpduMGeneral**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** IpduMMaxTxPathwayCnt

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

d

**Cnt** d

<span id="page-70-1"></span>**Container Name** IpduMGeneral **Parent Container** [IpduM](#page-67-0)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**PduPriorityHandling** d

**Parent Container** [IpduMGeneral](#page-70-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Description** Contains the general configuration parameters of IpduM.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** IpduMContainedTxPduPriorityHandling

false: disabled

[IpduMContainedTxPduPriorityHandling](#page-70-0) 0..1 [\[ECUC\\_IpduM\\_00209\]](#page-70-2) [IpduMDevErrorDetect](#page-71-2) 1 [\[ECUC\\_IpduM\\_00132\]](#page-71-3) [IpduMHeaderByteOrder](#page-71-0) 0..1 [\[ECUC\\_IpduM\\_00197\]](#page-71-4) [IpduMMaxTransmitRetries](#page-71-1) 1 [\[ECUC\\_IpduM\\_00219\]](#page-71-5) [IpduMMetaDataSupport](#page-72-0) 0..1 [\[ECUC\\_IpduM\\_00205\]](#page-72-1) [IpduMStaticPartExists](#page-72-2) 1 [\[ECUC\\_IpduM\\_00133\]](#page-72-3) [IpduMVersionInfoApi](#page-73-0) 1 [\[ECUC\\_IpduM\\_00134\]](#page-73-1)

<span id="page-70-2"></span>**[ECUC\_IpduM\_00209] Definition of EcucBooleanParamDef IpduMContainedTx**

**Description** This parameter enables/disables handling of priority for IpduMContainedTxPdu's with

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

71 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-70-0"></span>IpduMContainedTxPduCollectionSemantics IPDUM\_LAST\_IS\_BEST. true: enabled

<span id="page-71-3"></span>**[ECUC\_IpduM\_00132] Definition of EcucBooleanParamDef IpduMDevErrorDetect**

<span id="page-71-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-71-4"></span>**[ECUC\_IpduM\_00197] Definition of EcucEnumerationParamDef IpduMHeader**

IPDUM\_BIG\_ENDIAN Headers inside a Container I-PDU shall be

IPDUM\_LITTLE\_ENDIAN Headers inside a Container I-PDU shall be

**Pre-compile time** X All Variants

<span id="page-71-0"></span>ordered big endian.

ordered little endian.

**Description** This parameter defines the ByteOrder of the headers inside a Container I-PDU.

**Link time** –

**Post-build time** –

**Description** Maximum number of retries to send a container message in case PduR\_IPdu MTransmit returns E\_NOT\_OK.

<span id="page-71-5"></span>**[ECUC\_IpduM\_00219] Definition of EcucIntegerParamDef IpduMMaxTransmitRe-**

<span id="page-71-1"></span>5

72 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

d

c

**ByteOrder** d

**Range**

c

**tries** d

**Parameter Name** IpduMDevErrorDetect **Parent Container** [IpduMGeneral](#page-70-1)

**Type** EcucBooleanParamDef

**Parameter Name** IpduMHeaderByteOrder

**Type** EcucEnumerationParamDef

**Parent Container** [IpduMGeneral](#page-70-1)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IpduMMaxTransmitRetries

**Parent Container** [IpduMGeneral](#page-70-1)

**Multiplicity** 1

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

4

**Link time** –

**Post-build time** –

<span id="page-72-1"></span>**[ECUC\_IpduM\_00205] Definition of EcucBooleanParamDef IpduMMetaDataSup-**

**Description** This parameter enables/disables the support of meta-data feature. true: enabled false:

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-72-3"></span>**[ECUC\_IpduM\_00133] Definition of EcucBooleanParamDef IpduMStaticPartEx-**

**Description** This is to allow optimizations in the case the IpduM will never be used with a static part.

5

73 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

True: A static part may exist. False: A static part will never exist.

add static parts after compilation.

<span id="page-72-2"></span>Note that this is a pre-compile option. If this is set to False then it will not be possible to

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef

**Range** 0 .. 65535 **Default value** 10 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IpduMMetaDataSupport

**Type** EcucBooleanParamDef

<span id="page-72-0"></span>disabled

**Parent Container** [IpduMGeneral](#page-70-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** IpduMStaticPartExists **Parent Container** [IpduMGeneral](#page-70-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

**ists** d

**port** d

4

<span id="page-73-1"></span>**[ECUC\_IpduM\_00134] Definition of EcucBooleanParamDef IpduMVersionInfoApi**

<span id="page-73-0"></span>true: version information activated false: version information deactivated

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

74 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

d

c

**Scope / Dependency** scope: local

**Parameter Name** IpduMVersionInfoApi **Parent Container** [IpduMGeneral](#page-70-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Active/Deactivate the version information API.

**Pre-compile time** X All Variants

EcucBooleanParamDef defaultValue = false

IpduMContainedTxPduPriorityHandling: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

IPDUM\_LITTLE\_ENDIAN: EcucEnumerationLiteralDef

IPDUM\_BIG\_ENDIAN: EcucEnumerationLiteralDef

IpduM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

IpduMGeneral: EcucParamConfContainerDef

+container

<span id="page-74-0"></span>**10.2.5 IpduMTxPathway**

**Container Name** IpduMTxPathway **Parent Container** [IpduMConfig](#page-68-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**way** d

IpduMDevErrorDetect: EcucBooleanParamDef

IpduMStaticPartExists: EcucBooleanParamDef

IpduMHeaderByteOrder: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> IpduMMetaDataSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

IpduMMaxTransmitRetries: EcucIntegerParamDef min = 0 max = 65535 defaultValue = 10 lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.3: IpduMGeneral**

**[ECUC\_IpduM\_00070] Definition of EcucParamConfContainerDef IpduMTxPath-**

**Description** Contains the configuration parameters transmitted I-PDUs by the IpduM module.

75 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-74-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

+parameter

**Container Name Multiplicity Scope / Dependency** [IpduMTxRequest](#page-76-2) 1 configuration for a TxRequest

+parameter

+parameter

+parameter

+parameter

defaultValue = false IpduMVersionInfoApi:

+parameter

+literal

+literal

+parameter

NONE: EcucEnumerationLiteralDef

IpduMSegmentLength: EcucIntegerParamDef min = 1 max = 2032 lowerMultiplicity = 1 upperMultiplicity = 1

IpduMSegmentPosition: EcucIntegerParamDef min = 0 max = 2031 lowerMultiplicity = 1 upperMultiplicity = 1

STATIC\_OR\_DYNAMIC\_PART\_TRIGGER: EcucEnumerationLiteralDef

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

min = 1 max = 16

c

IpduMTxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMTxRequest: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

IpduMIPduUnusedAreasDefault: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 max = 255 min = 0

IpduMTxTriggerMode: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 1

IpduMSelectorField: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

IpduMByteOrder:

IpduMTxStaticSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMTxDynamicSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+subContainer

+parameter

+subContainer

+parameter

+parameter

EcucEnumerationParamDef LITTLE\_ENDIAN:

**Figure 10.4: IpduMTxPathwayRequest part 1**

76 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

+literal

+literal

+literal

+literal

+parameter

+parameter

STATIC\_PART\_TRIGGER: EcucEnumerationLiteralDef

+parameter

DYNAMIC\_PART\_TRIGGER: EcucEnumerationLiteralDef

+destination

IpduMTxDynamicHandleId: EcucIntegerParamDef

+destination

IpduMTxDynamicPduRef: EcucReferenceDef

IpduMTxDynamicConfirmation: EcucBooleanParamDef

IpduMJitUpdate: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

IpduMTxStaticHandleId: EcucIntegerParamDef

IpduMTxStaticPduRef: EcucReferenceDef

IpduMTxStaticConfirmation: EcucBooleanParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

<span id="page-76-2"></span>one instance of this container for each I-PDU that can be requested for transmission

+parameter

+parameter

+parameter

+reference

+parameter

**Figure 10.5: IpduMTxPathwayRequest part 2**

<span id="page-76-1"></span>**[ECUC\_IpduM\_00052] Definition of EcucParamConfContainerDef IpduMTxRe-**

**Description** This container is used to specify the configuration for Transmit requests. There will be

77 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

(the outgoing I-PDUs) by the IpduM.

+parameter

+reference

+parameter

min = 0 max = 65535 withAuto = true symbolicNameValue = true

IpduMTxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMTxRequest: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

IpduMOutgoingPduRef: EcucReferenceDef

+reference

+reference

+subContainer

+subContainer

<span id="page-76-0"></span>**10.2.6 IpduMTxRequest**

**Configuration Parameters**

**Container Name** IpduMTxRequest **Parent Container** [IpduMTxPathway](#page-74-1)

**quest** d

IpduMInitialDynamicPart: EcucReferenceDef

IpduMTxDynamicPart: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

IpduMTxStaticPart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

**Included Parameters**

**Included Containers**

c

tainer [IpduMRxIndication.](#page-88-1)

**Parameter Name** IpduMIPduUnusedAreasDefault

**Parent Container** [IpduMTxRequest](#page-76-2)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true

**easDefault** d

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[IpduMByteOrder](#page-77-1) 1 [\[ECUC\\_IpduM\\_00162\]](#page-89-0) [IpduMIPduUnusedAreasDefault](#page-77-0) 0..1 [\[ECUC\\_IpduM\\_00121\]](#page-77-2) [IpduMTxConfirmationPduId](#page-78-2) 0..1 [\[ECUC\\_IpduM\\_00158\]](#page-78-3) [IpduMTxTriggerMode](#page-78-1) 1 [\[ECUC\\_IpduM\\_00125\]](#page-78-0) [IpduMInitialDynamicPart](#page-79-0) 1 [\[ECUC\\_IpduM\\_00157\]](#page-79-2) [IpduMOutgoingPduRef](#page-79-3) 1 [\[ECUC\\_IpduM\\_00120\]](#page-79-4)

[IpduMSelectorField](#page-95-3) 1 Specifies the position of the selector field in the outgoing I-PDU. [IpduMTxDynamicPart](#page-80-1) 1..\* This (These) included container(s) must exist for each unique

[IpduMTxDynamicSegment](#page-82-2) 1..\* The dynamic part of the multiplexed outgoing I-Pdu (referenced

[IpduMTxStaticPart](#page-83-1) 0..1 This included container configures the static part, if present. [IpduMTxStaticSegment](#page-85-1) 0..\* The static part of the multiplexed outgoing I-Pdu (referenced by

<span id="page-77-1"></span>For parameter table [\[ECUC\\_IpduM\\_00162\]](#page-89-0) [IpduMByteOrder,](#page-89-1) see definition below con-

<span id="page-77-2"></span>**[ECUC\_IpduM\_00121] Definition of EcucIntegerParamDef IpduMIPduUnusedAr-**

**Description** IpduM module fills not used areas of an I-PDU with this bit-pattern If this attribute is omitted the IpduM module does not fill the I-PDU.

<span id="page-77-0"></span>5

78 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

length of the segment.

Parts is always identical.

selector field value for this outgoing IpduM I-PDU.

by IpduMOutgoingPduRef) can be separated into several segments. For each segment one IpduMTxDynamicSegment container shall be created that contains the location and the

Please note that each configured segment will be copied out of the source I-Pdu that is referenced in the IpduMTxDynamicPart container and will be copied to the same location in the multiplexed outgoing I-Pdu. The segment layout for all dynamic

IpduMOutgoingPduRef) can be separated into several segments. For each segment one IpduMTxStaticSegment container shall be created that contains the location and the length of the segment. Please note that each segment in the source I-Pdu that is referenced in the IpduMTxStaticPart container will be copied to

the same location in the multiplexed outgoing I-Pdu.

4

<span id="page-78-3"></span>**[ECUC\_IpduM\_00158] Definition of EcucIntegerParamDef IpduMTxConfirmation**

**Description** Handle Id used by the PduR for confirmation (IpduM\_TxConfirmation) and for Trigger

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-78-0"></span>**[ECUC\_IpduM\_00125] Definition of EcucEnumerationParamDef IpduMTxTrigger**

**Description** Selects whether to send the multiplexed I-PDU immediately or at some later date.

**Range** DYNAMIC\_PART\_TRIGGER Writing the I-PDU representing the dynamic part

<span id="page-78-1"></span>5

79 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

does trigger a sending of the I-PDU.

withAuto = true

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-78-2"></span>Transmit (IpduM\_TriggerTransmit). The existence of this parameter is essential for the PduR generation tool to actually find a symbolicNameValue for the OutgoingPdu.

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** IpduMTxConfirmationPduId

**Parent Container** [IpduMTxRequest](#page-76-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** IpduMTxTriggerMode **Parent Container** [IpduMTxRequest](#page-76-2)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Mode** d

**PduId** d

send is triggered, used for IpduM I-PDUs which

Writing the I-PDU representing the static or the dynamic part does trigger a sending of the I-PDU.

are requested by TriggerTransmit.

does trigger a sending of the I-PDU.

4

<span id="page-79-2"></span>**[ECUC\_IpduM\_00157] Definition of EcucReferenceDef IpduMInitialDynamicPart**

**Description** Reference to the dynamic part that shall be used to initialize this multiplexed TX-I-PDU.

<span id="page-79-4"></span>**[ECUC\_IpduM\_00120] Definition of EcucReferenceDef IpduMOutgoingPduRef** d

**Description** Reference to the PDU defining the outgoing I-PDU. When the outgoing I-PDU is sent

80 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

STATIC\_OR\_DYNAMIC\_PART\_

TRIGGER

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** IpduMOutgoingPduRef **Parent Container** [IpduMTxRequest](#page-76-2)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** IpduMInitialDynamicPart **Parent Container** [IpduMTxRequest](#page-76-2)

**Type** Reference to [IpduMTxDynamicPart](#page-80-1)

**Value Configuration Class**

c

d

c

c

<span id="page-79-1"></span>NONE Only the buffer in the IpduM are written but not

STATIC\_PART\_TRIGGER Writing the I-PDU representing the static part

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-79-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-79-3"></span>this is the I-PDU ID to give it. It is the IpduM I-PDU ID of the assembled I-PDU.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-80-0"></span>**10.2.7 IpduMTxDynamicPart**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** IpduMJitUpdate

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [IpduMTxDynamicPart,](#page-80-1) [IpduMTxStaticPart](#page-83-1)

<span id="page-80-2"></span>of the PduR.

c

**Container Name** IpduMTxDynamicPart **Parent Container** [IpduMTxRequest](#page-76-2)

**namicPart** d

**[ECUC\_IpduM\_00056] Definition of EcucParamConfContainerDef IpduMTxDy-**

**Description** Configuration parameters for an instance of a TxRequest call into the IpduM. When a

**Parameter Name Multiplicity ECUC ID**

[IpduMJitUpdate](#page-80-2) 0..1 [\[ECUC\\_IpduM\\_00167\]](#page-80-3) [IpduMTxDynamicConfirmation](#page-81-1) 1 [\[ECUC\\_IpduM\\_00163\]](#page-81-0) [IpduMTxDynamicHandleId](#page-81-2) 1 [\[ECUC\\_IpduM\\_00127\]](#page-81-3) [IpduMTxDynamicPduRef](#page-82-1) 1 [\[ECUC\\_IpduM\\_00126\]](#page-82-3)

<span id="page-80-3"></span>**[ECUC\_IpduM\_00167] Definition of EcucBooleanParamDef IpduMJitUpdate** d

**Description** If configured to true fetch the data of this part Just-In-Time via the triggerTransmit API

5

81 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

there will be one instance of this container for the dynamic part.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-80-1"></span>Tx Request with the IpduMTxDynamicHandleId is received by the IpduM, all segments (defined in the IpduMDynamicSegment container) are copied from the incoming I-PDU into the outgoing I-PDU buffer and then the send mode honored. This container is used by the dynamic part of a TxRequest configuration. Therefore, for each outgoing I-PDU

4

<span id="page-81-0"></span>**[ECUC\_IpduM\_00163] Definition of EcucBooleanParamDef IpduMTxDynamic**

**Description** A transmit request can be confirmed by the lower layer. If this parameter is set to true a

<span id="page-81-3"></span>**[ECUC\_IpduM\_00127] Definition of EcucIntegerParamDef IpduMTxDynamicHan-**

**Description** This defines an incoming handle id. When the handle of an incoming Tx Request

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

82 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

Mode is honored.

withAuto = true

<span id="page-81-1"></span>confirmation of the I-PDU in COM representing the dynamic part is generated.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-81-2"></span>matches this id, the configured dynamic segments are copied and the IpduMTxTrigger

**Scope / Dependency** scope: local

**Parameter Name** IpduMTxDynamicConfirmation

**Parent Container** [IpduMTxDynamicPart](#page-80-1)

**Type** EcucBooleanParamDef

**Parameter Name** IpduMTxDynamicHandleId **Parent Container** [IpduMTxDynamicPart](#page-80-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

**dleId** d

**Confirmation** d

<span id="page-82-3"></span>**[ECUC\_IpduM\_00126] Definition of EcucReferenceDef IpduMTxDynamicPduRef**

**Description** Reference to the Pdu representation in the ECU Configuration Description exchange

**[ECUC\_IpduM\_00168] Definition of EcucParamConfContainerDef IpduMTxDy-**

**Description** The dynamic part of the multiplexed outgoing I-Pdu (referenced by IpduMOutgoingPdu

<span id="page-82-2"></span>Ref) can be separated into several segments. For each segment one IpduMTxDynamic Segment container shall be created that contains the location and the length of the

Please note that each configured segment will be copied out of the source I-Pdu that is referenced in the IpduMTxDynamicPart container and will be copied to the same location in the multiplexed outgoing I-Pdu. The segment layout for all dynamic Parts is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-82-1"></span>file to be transmitted.

**Parameter Name** IpduMTxDynamicPduRef **Parent Container** [IpduMTxDynamicPart](#page-80-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-82-0"></span>**10.2.8 IpduMTxDynamicSegment**

**Container Name** IpduMTxDynamicSegment

segment.

always identical.

**Parameter Name Multiplicity ECUC ID**

[IpduMSegmentLength](#page-83-2) 1 [\[ECUC\\_IpduM\\_00114\]](#page-92-0) [IpduMSegmentPosition](#page-83-3) 1 [\[ECUC\\_IpduM\\_00159\]](#page-93-1)

83 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Parent Container** [IpduMTxRequest](#page-76-2)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**namicSegment** d

d

c

<span id="page-83-2"></span>For parameter table [\[ECUC\\_IpduM\\_00114\]](#page-92-0) [IpduMSegmentLength,](#page-92-1) see definition be-

<span id="page-83-3"></span>For parameter table [\[ECUC\\_IpduM\\_00159\]](#page-93-1) [IpduMSegmentPosition,](#page-93-2) see definition be-

**[ECUC\_IpduM\_00082] Definition of EcucParamConfContainerDef IpduMTxStatic**

**Description** Configuration parameters for an instance of a Tx\_Request call into the IpduM. When a

**Parameter Name Multiplicity ECUC ID**

[IpduMJitUpdate](#page-83-4) 0..1 [\[ECUC\\_IpduM\\_00167\]](#page-80-3) [IpduMTxStaticConfirmation](#page-84-1) 1 [\[ECUC\\_IpduM\\_00164\]](#page-84-2) [IpduMTxStaticHandleId](#page-84-3) 1 [\[ECUC\\_IpduM\\_00129\]](#page-84-4) [IpduMTxStaticPduRef](#page-84-0) 1 [\[ECUC\\_IpduM\\_00128\]](#page-84-5)

<span id="page-83-4"></span>For parameter table [\[ECUC\\_IpduM\\_00167\]](#page-80-3) [IpduMJitUpdate,](#page-80-2) see definition below con-

84 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-83-1"></span>Tx Request with the IpduMTxStaticHandleId is received by the IpduM, all segments (defined in the IpduMStaticSegment container) are copied from the incoming I-PDU into the outgoing I-PDU buffer and then the send mode honored. This container is used for the static part of a TxRequest configuration. Therefore, for each outgoing I-PDU

there will be one instance of this container for the static part if it exists.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

low container [IpduMRxDynamicSegment.](#page-92-2)

low container [IpduMRxDynamicSegment.](#page-92-2)

**Container Name** IpduMTxStaticPart **Parent Container** [IpduMTxRequest](#page-76-2)

<span id="page-83-0"></span>**10.2.9 IpduMTxStaticPart**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

tainer [IpduMTxDynamicPart.](#page-80-1)

c

**Part** d

<span id="page-84-2"></span>**[ECUC\_IpduM\_00164] Definition of EcucBooleanParamDef IpduMTxStaticConfir-**

**Description** A transmit request can be confirmed by the lower layer. If this parameter is set to true a

<span id="page-84-4"></span>**[ECUC\_IpduM\_00129] Definition of EcucIntegerParamDef IpduMTxStaticHandle**

**Description** This defines an incoming handle id. When the handle of an incoming Tx Request

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-84-5"></span>**[ECUC\_IpduM\_00128] Definition of EcucReferenceDef IpduMTxStaticPduRef** d

**Description** Reference to the Pdu representation in the ECU Configuration Description exchange

5

85 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

Mode is honored.

withAuto = true

<span id="page-84-0"></span>file to be transmitted.

<span id="page-84-1"></span>confirmation of the I-PDU in COM representing the static part is generated.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-84-3"></span>matches this id, the configured static segments are copied and the IpduMTxTrigger

**mation** d

c

**Id** d

c

**Parameter Name** IpduMTxStaticConfirmation

**Parent Container** [IpduMTxStaticPart](#page-83-1)

**Type** EcucBooleanParamDef

**Parameter Name** IpduMTxStaticHandleId **Parent Container** [IpduMTxStaticPart](#page-83-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** IpduMTxStaticPduRef **Parent Container** [IpduMTxStaticPart](#page-83-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Value Configuration Class**

4

**[ECUC\_IpduM\_00171] Definition of EcucParamConfContainerDef IpduMTxStatic**

**Description** The static part of the multiplexed outgoing I-Pdu (referenced by IpduMOutgoingPdu

**Value Configuration Class**

c

**Segment** d

**Scope / Dependency** scope: ECU

<span id="page-85-0"></span>**10.2.10 IpduMTxStaticSegment**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** IpduMTxStaticSegment **Parent Container** [IpduMTxRequest](#page-76-2)

low container [IpduMRxDynamicSegment.](#page-92-2)

low container [IpduMRxDynamicSegment.](#page-92-2)

segment.

I-Pdu.

**Parameter Name Multiplicity ECUC ID**

[IpduMSegmentLength](#page-85-2) 1 [\[ECUC\\_IpduM\\_00114\]](#page-92-0) [IpduMSegmentPosition](#page-85-3) 1 [\[ECUC\\_IpduM\\_00159\]](#page-93-1)

<span id="page-85-2"></span>For parameter table [\[ECUC\\_IpduM\\_00114\]](#page-92-0) [IpduMSegmentLength,](#page-92-1) see definition be-

<span id="page-85-3"></span>For parameter table [\[ECUC\\_IpduM\\_00159\]](#page-93-1) [IpduMSegmentPosition,](#page-93-2) see definition be-

86 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-85-1"></span>Ref) can be separated into several segments. For each segment one IpduMTxStatic Segment container shall be created that contains the location and the length of the

Please note that each segment in the source I-Pdu that is referenced in the IpduMTx StaticPart container will be copied to the same location in the multiplexed outgoing

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_IpduM\_00071] Definition of EcucParamConfContainerDef IpduMRxPath-**

87 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-86-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Contains the configuration parameters received I-PDUs by the IpduM module.

<span id="page-86-0"></span>**10.2.11 IpduMRxPathway**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Container Name** IpduMRxPathway **Parent Container** [IpduMConfig](#page-68-1)

**Container Name Multiplicity Scope / Dependency** [IpduMRxIndication](#page-88-1) 1 configuration for RxIndication

**way** d

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

IpduMOutgoingStaticPduRef: EcucReferenceDef

> IpduMSegmentLength: EcucIntegerParamDef

IpduMSegmentPosition: EcucIntegerParamDef

min = 1 max = 2032 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 2031 lowerMultiplicity = 1 upperMultiplicity = 1

IpduMOutgoingDynamicPduRef: EcucReferenceDef

+destination

+destination

+reference

+parameter

+reference

+parameter

+parameter

+literal

+literal

IpduMRxSelectorValue: EcucIntegerParamDef max = 65535 min = 0

IpduMSelectorFieldPosition: EcucIntegerParamDef

LITTLE\_ENDIAN: EcucEnumerationLiteralDef BIG\_ENDIAN: EcucEnumerationLiteralDef

IpduMSelectorFieldLength: EcucIntegerParamDef

> min = 0 max = 2031

+parameter

+parameter

+parameter

+parameter

min = 1 max = 16

IpduMRxIndication: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

IpduMRxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMRxHandleId: EcucIntegerParamDef

IpduMRxIndicationPduRef: EcucReferenceDef

IpduMRxDynamicPart: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMSelectorField: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

+parameter

+subContainer

+subContainer

IpduMByteOrder: EcucEnumerationParamDef

IpduMRxStaticSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMRxDynamicSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

**Figure 10.6: IpduMRxPathwayIndication**

88 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

IpduMRxStaticPart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

+subContainer

+subContainer

<span id="page-88-0"></span>**10.2.12 IpduMRxIndication**

**Container Name** IpduMRxIndication **Parent Container** [IpduMRxPathway](#page-86-1)

**cation** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**[ECUC\_IpduM\_00047] Definition of EcucParamConfContainerDef IpduMRxIndi-**

[IpduMRxDynamicPart](#page-90-0) 0..\* Each of these containers contains the configuration for one value

[IpduMRxDynamicSegment](#page-92-2) 0..\* The dynamic part of the multiplexed incoming I-Pdu (referenced

[IpduMRxStaticPart](#page-93-3) 0..1 This contains the configuration for the incoming I-PDU's static

[IpduMRxStaticSegment](#page-94-1) 0..\* The static part of the multiplexed incoming I-Pdu (referenced by

[IpduMSelectorField](#page-95-3) 1 This contains the location of the selector field. At run-time, the

89 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

length of the segment.

Parts is always identical.

length of the segment.

multiplexed incoming I-Pdu.

<span id="page-88-1"></span>of the selector field for the incoming I-PDU's dynamic part.

by IpduMRxIndicationPduRef) can be separated into several segments. For each segment one IpduMRxDynamicSegment container shall be created that contains the location and the

Please note that each configured segment will be copied into the destination I-Pdu that is referenced in the IpduMRxDynamicPart container and will be copied from the same location in the multiplexed incoming I-Pdu. The segment layout for all dynamic

part. If the incoming I-PDU has no static part then this is omitted.

Please note that each configured segment will be copied into the destination I-Pdu that is referenced in the IpduMRxStaticPart container and will be copied from the same location in the

selector field is used to select which dynamic part is unpacked.

IpduMRxIndicationPduRef) can be separated into several segments. For each segment one IpduMRxStaticSegment container shall be created that contains the location and the

**Description** Contains the configuration for incoming RxIndication calls.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[IpduMByteOrder](#page-89-1) 1 [\[ECUC\\_IpduM\\_00162\]](#page-89-0) [IpduMRxHandleId](#page-89-2) 1 [\[ECUC\\_IpduM\\_00109\]](#page-89-3) [IpduMRxIndicationPduRef](#page-90-2) 1 [\[ECUC\\_IpduM\\_00108\]](#page-90-3)

<span id="page-89-0"></span>**[ECUC\_IpduM\_00162] Definition of EcucEnumerationParamDef IpduMByteOrder**

**Description** This parameter defines the ByteOrder for all segments (static and dynamic part) and for the selectorField within the MultiplexedPdu.

significant bit in an IPDU.

LITTLE\_ENDIAN –

<span id="page-89-3"></span>**[ECUC\_IpduM\_00109] Definition of EcucIntegerParamDef IpduMRxHandleId** d

**Description** This is the I-PDU ID of the incoming I-PDU. If an incoming RxIndication's I-PDU ID

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

90 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

withAuto = true

<span id="page-89-1"></span>The absolute position of a segment in the MultiplexedIPdu is determined by the definition of the ByteOrder parameter: If BIG\_ENDIAN is specified, the Segment Position indicates the bit position of the most significant bit in an IPDU. If LITTLE\_ ENDIAN is specified, the SegmentPosition indicates the bit position of the least

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-89-2"></span>matches this value then it is unpacked according to the specification in this container.

d

c

c

**Parameter Name** IpduMByteOrder

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** IpduMRxHandleId **Parent Container** [IpduMRxIndication](#page-88-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parent Container** [IpduMRxIndication,](#page-88-1) [IpduMTxRequest](#page-76-2)

**Type** EcucEnumerationParamDef

**Range** BIG\_ENDIAN –

<span id="page-90-3"></span>**[ECUC\_IpduM\_00108] Definition of EcucReferenceDef IpduMRxIndicationPduRef**

**Description** Reference to the received Pdu representation in the ECU Configuration Description

**[ECUC\_IpduM\_00048] Definition of EcucParamConfContainerDef IpduMRxDy-**

**Description** This container contains the configuration for the dynamic part of incoming RxIndication

**Parameter Name Multiplicity ECUC ID**

[IpduMRxSelectorValue](#page-91-2) 1 [\[ECUC\\_IpduM\\_00113\]](#page-91-3) [IpduMOutgoingDynamicPduRef](#page-91-4) 1 [\[ECUC\\_IpduM\\_00112\]](#page-91-0)

91 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

I-PDU ID referenced by IpduMOutgoingDynamicPduRef.

which is only interested in the static part of the MultiplexedIPdu.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-90-0"></span>calls. When an incoming received I-PDU's selector field matches the IpduMRxSelector Value, the new outgoing I-PDU for the dynamic part is constructed as defined by the segments (defined in the IpduMDynamicSegment container) and sent out with the

In case no dynamic part shall be extracted from this received I-PDU this container does not exist. This use-case can occur in case a MultiplexedIPdu is received by an ECU

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** IpduMRxIndicationPduRef **Parent Container** [IpduMRxIndication](#page-88-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-90-1"></span>**10.2.13 IpduMRxDynamicPart**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** IpduMRxDynamicPart **Parent Container** [IpduMRxIndication](#page-88-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-90-2"></span>exchange file.

d

c

**namicPart** d

<span id="page-91-3"></span>**[ECUC\_IpduM\_00113] Definition of EcucIntegerParamDef IpduMRxSelectorValue**

<span id="page-91-0"></span>**[ECUC\_IpduM\_00112] Definition of EcucReferenceDef IpduMOutgoingDynamic**

**Description** When the new I-PDU is sent out it is sent with this I-PDU ID. Reference to the sent

**[ECUC\_IpduM\_00170] Definition of EcucParamConfContainerDef IpduMRxDy-**

92 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-91-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-91-4"></span>PDU representation in the ECU Configuration Description exchange file.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

d

c

c

**PduRef** d

**Parameter Name** IpduMRxSelectorValue **Parent Container** [IpduMRxDynamicPart](#page-90-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**namicSegment** d

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** IpduMOutgoingDynamicPduRef

**Parent Container** [IpduMRxDynamicPart](#page-90-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-91-1"></span>**10.2.14 IpduMRxDynamicSegment**

**Description** This is the selector value that this container refers to.

**Container Name** IpduMRxDynamicSegment

of the segment.

always identical.

**Parameter Name Multiplicity ECUC ID**

<span id="page-92-1"></span>[MTxStaticSegment](#page-85-1)

[IpduMSegmentLength](#page-92-1) 1 [\[ECUC\\_IpduM\\_00114\]](#page-92-0) [IpduMSegmentPosition](#page-93-2) 1 [\[ECUC\\_IpduM\\_00159\]](#page-93-1)

<span id="page-92-0"></span>**[ECUC\_IpduM\_00114] Definition of EcucIntegerParamDef IpduMSegmentLength**

**Parent Container** [IpduMRxDynamicSegment,](#page-92-2) [IpduMRxStaticSegment,](#page-94-1) [IpduMTxDynamicSegment,](#page-82-2) [Ipdu](#page-85-1)

93 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** The dynamic part of the multiplexed incoming I-Pdu (referenced by IpduMRxIndication

<span id="page-92-2"></span>PduRef) can be separated into several segments. For each segment one IpduMRx DynamicSegment container shall be created that contains the location and the length

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Please note that each configured segment will be copied into the destination I-Pdu that is referenced in the IpduMRxDynamicPart container and will be copied from the same location in the multiplexed incoming I-Pdu. The segment layout for all dynamic Parts is

**Parent Container** [IpduMRxIndication](#page-88-1)

**Parameter Name** IpduMSegmentLength

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 2032 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Description** Length of the segment in bits.

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

<span id="page-93-1"></span>**[ECUC\_IpduM\_00159] Definition of EcucIntegerParamDef IpduMSegmentPosi-**

**Parent Container** [IpduMRxDynamicSegment,](#page-92-2) [IpduMRxStaticSegment,](#page-94-1) [IpduMTxDynamicSegment,](#page-82-2) [Ipdu](#page-85-1)

**[ECUC\_IpduM\_00049] Definition of EcucParamConfContainerDef IpduMRxStatic**

**Description** This container contains the configuration for the static part of incoming RxIndication

**Parameter Name Multiplicity ECUC ID**

[IpduMOutgoingStaticPduRef](#page-94-2) 1 [\[ECUC\\_IpduM\\_00115\]](#page-94-3)

94 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

I-PDU ID referenced by IpduMOutgoingStaticPduRef.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-93-3"></span>calls. On reception, the new outgoing I-PDU for the static part is constructed as defined by the segments (defined in the IpduMStaticSegment container) and sent out with the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-93-2"></span>[MTxStaticSegment](#page-85-1)

**Description** Segments bit position in the multiplexed Pdu.

**tion** d

c

**Part** d

**Parameter Name** IpduMSegmentPosition

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 2031 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-93-0"></span>**10.2.15 IpduMRxStaticPart**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** IpduMRxStaticPart **Parent Container** [IpduMRxIndication](#page-88-1)

<span id="page-94-3"></span>**[ECUC\_IpduM\_00115] Definition of EcucReferenceDef IpduMOutgoingStaticPdu**

**Description** When the new I-PDU is sent out it is sent with this I-PDU ID. Reference to the sent Pdu

**[ECUC\_IpduM\_00169] Definition of EcucParamConfContainerDef IpduMRxStatic**

**Description** The static part of the multiplexed incoming I-Pdu (referenced by IpduMRxIndicationPdu

location in the multiplexed incoming I-Pdu.

<span id="page-94-1"></span>Ref) can be separated into several segments. For each segment one IpduMRxStatic Segment container shall be created that contains the location and the length of the

Please note that each configured segment will be copied into the destination I-Pdu that is referenced in the IpduMRxStaticPart container and will be copied from the same

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-94-2"></span>representation in the ECU Configuration Description exchange file.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** IpduMOutgoingStaticPduRef

**Parent Container** [IpduMRxStaticPart](#page-93-3)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-94-0"></span>**10.2.16 IpduMRxStaticSegment**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** IpduMRxStaticSegment **Parent Container** [IpduMRxIndication](#page-88-1)

segment.

**Parameter Name Multiplicity ECUC ID**

[IpduMSegmentLength](#page-95-4) 1 [\[ECUC\\_IpduM\\_00114\]](#page-92-0) [IpduMSegmentPosition](#page-95-5) 1 [\[ECUC\\_IpduM\\_00159\]](#page-93-1)

95 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Ref** d

c

**Segment** d

<span id="page-95-4"></span>For parameter table [\[ECUC\\_IpduM\\_00114\]](#page-92-0) [IpduMSegmentLength,](#page-92-1) see definition be-

<span id="page-95-5"></span>For parameter table [\[ECUC\\_IpduM\\_00159\]](#page-93-1) [IpduMSegmentPosition,](#page-93-2) see definition be-

<span id="page-95-2"></span>**[ECUC\_IpduM\_00054] Definition of EcucParamConfContainerDef IpduMSelector**

<span id="page-95-6"></span>**[ECUC\_IpduM\_00160] Definition of EcucIntegerParamDef IpduMSelectorField**

96 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-95-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

low container [IpduMRxDynamicSegment.](#page-92-2)

low container [IpduMRxDynamicSegment.](#page-92-2)

<span id="page-95-3"></span>**Container Name** IpduMSelectorField

**Parameter Name** IpduMSelectorFieldLength **Parent Container** [IpduMSelectorField](#page-95-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 16 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Description** Length of the selector field in bits.

**Parent Container** [IpduMRxIndication,](#page-88-1) [IpduMTxRequest](#page-76-2)

**Description** This contains the location and the length of the selector field.

**Parameter Name Multiplicity ECUC ID**

[IpduMSelectorFieldLength](#page-95-0) 1 [\[ECUC\\_IpduM\\_00160\]](#page-95-6) [IpduMSelectorFieldPosition](#page-96-0) 1 [\[ECUC\\_IpduM\\_00161\]](#page-96-1)

<span id="page-95-1"></span>**10.2.17 IpduMSelectorField**

**Field** d

c

c

**Length** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

<span id="page-96-1"></span>**[ECUC\_IpduM\_00161] Definition of EcucIntegerParamDef IpduMSelectorFieldPo-**

<span id="page-96-0"></span>Range: 0..63 for CAN/ LIN I-PDUs, 0..511 for CAN FD I-PDUs, 0..2031 for FlexRay

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

97 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**sition** d

c

**Parameter Name** IpduMSelectorFieldPosition **Parent Container** [IpduMSelectorField](#page-95-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 2031 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Description** Selector field bit position in the multiplexed Pdu.

I-PDUs.

IPDUM\_HEADERTYPE\_LONG: EcucEnumerationLiteralDef IPDUM\_HEADERTYPE\_SHORT: EcucEnumerationLiteralDef

+destination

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

98 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

+parameter

+parameter

+reference

+parameter

+reference

+literal +literal

+literal

+literal +literal

> IPDUM\_ACCEPT\_CONFIGURED: EcucEnumerationLiteralDef IPDUM\_ACCEPT\_ALL: EcucEnumerationLiteralDef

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

min = 0 max = 65535 withAuto = true symbolicNameValue = true IpduMContainerHeaderSize: EcucEnumerationParamDef

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+destination

min = 1 max = 255 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IpduMContainedTxPduConfirmation: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

+destination

IPDUM\_TRIGGER\_NEVER: EcucEnumerationLiteralDef IPDUM\_TRIGGER\_ALWAYS: EcucEnumerationLiteralDef

> IPDUM\_COLLECT\_QUEUED: EcucEnumerationLiteralDef IPDUM\_COLLECT\_LAST\_IS\_BEST: EcucEnumerationLiteralDef

> > IpduMContainedPduOffset: EcucIntegerParamDef

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+literal

+literal

+literal

+literal

+parameter

IpduMContainerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IpduMContainedTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IpduMContainerTxPduRef: EcucReferenceDef

> IpduMContainedTxInContainerPduRef: EcucReferenceDef

+reference +destination

IpduMContainedTxPduRef: EcucReferenceDef

IpduMContainedTxPduHandleId: EcucIntegerParamDef

IpduMContainedTxPduSendTimeout: EcucFloatParamDef

IpduMContainedTxPduTrigger: EcucEnumerationParamDef

IpduMContainedTxPduCollectionSemantics: EcucEnumerationParamDef

IpduMContainedTxPduPriority: EcucIntegerParamDef

> IpduMPduUpdateBitPosition: EcucIntegerParamDef

**Figure 10.8: Configuration Overview Contained Rx Pdu**

**[ECUC\_IpduM\_00188] Definition of EcucParamConfContainerDef IpduMCon-**

99 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 defaultValue = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

<span id="page-98-0"></span>**10.2.18 IpduMContainerRxPdu**

**tainerRxPdu** d

+parameter

+parameter

+parameter

+parameter

+reference

+destination

+reference

min = 0 max = 65535 withAuto = true symbolicNameValue = true IpduMContainedPduHeaderId: EcucIntegerParamDef

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

**Container Name** IpduMContainerRxPdu

**Parameter Name** IpduMContainerHeaderSize

**Type** EcucEnumerationParamDef

**Parent Container** [IpduMContainerRxPdu,](#page-99-4) [IpduMContainerTxPdu](#page-108-3)

**Description** Defines the layout of the header information (header id and length).

**Description** Configuration of a receiver ContainerPdu which may collect several ContainedPdus.

**Parameter Name Multiplicity ECUC ID**

[IpduMContainerHeaderSize](#page-99-0) 1 [\[ECUC\\_IpduM\\_00183\]](#page-99-5) [IpduMContainerPduProcessing](#page-100-1) 1 [\[ECUC\\_IpduM\\_00184\]](#page-100-4) [IpduMContainerQueueSize](#page-100-0) 0..1 [\[ECUC\\_IpduM\\_00185\]](#page-100-5) [IpduMContainerRxAcceptContainedPdu](#page-101-0) 1 [\[ECUC\\_IpduM\\_00186\]](#page-101-3) [IpduMContainerRxHandleId](#page-101-4) 1 [\[ECUC\\_IpduM\\_00187\]](#page-101-5) [IpduMContainerRxPduRef](#page-102-1) 1 [\[ECUC\\_IpduM\\_00189\]](#page-102-2) [IpduMMainFunctionRxRef](#page-102-3) 0..1 [\[ECUC\\_IpduM\\_00212\]](#page-102-4)

<span id="page-99-5"></span>**[ECUC\_IpduM\_00183] Definition of EcucEnumerationParamDef IpduMContainer**

IPDUM\_HEADERTYPE\_LONG Header size is 64 bit:

IPDUM\_HEADERTYPE\_NONE Static Container Layout

IPDUM\_HEADERTYPE\_SHORT Header size is 32 bit:

100 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-99-2"></span><span id="page-99-0"></span>• Header Id 32 bit • Dlc 32 bit

<span id="page-99-3"></span><span id="page-99-1"></span>**Tags:** atp.Status=draft

• Header Id 24 bit • Dlc 8 bit

<span id="page-99-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [IpduMConfig](#page-68-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**HeaderSize** d

**Range**

c

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

<span id="page-100-4"></span>**[ECUC\_IpduM\_00184] Definition of EcucEnumerationParamDef IpduMContainer**

**Description** Defines whether the handling of this ContainerPdu shall be done in the context of the

<span id="page-100-5"></span>**[ECUC\_IpduM\_00185] Definition of EcucIntegerParamDef IpduMContainerQueue**

**Description** Defines a local queue for handling of each ContainerPdu. Defined in number of instances of this ContainerPdu.

IPDUM\_PROCESSING\_

IPDUM\_PROCESSING\_

<span id="page-100-3"></span>DEFERRED

<span id="page-100-2"></span>IMMEDIATE

**Range** –

caller (IMMEDIATE) or in the next call to IpduM\_MainFunctionRx (DEFERRED).

<span id="page-100-1"></span>–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-100-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

101 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**PduProcessing** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 255 **Default value** 1 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Size** d

**Parameter Name** IpduMContainerPduProcessing

**Parent Container** [IpduMContainerRxPdu](#page-99-4)

**Type** EcucEnumerationParamDef

**Parameter Name** IpduMContainerQueueSize

**Type** EcucIntegerParamDef

**Parent Container** [IpduMContainerRxPdu,](#page-99-4) [IpduMContainerTxPdu](#page-108-3)

<span id="page-101-2"></span><span id="page-101-0"></span>referencing this IpduMContainerRxPdu are expected inside this IpduMContainerRxPdu, but there may also occur other Pdus inside this Ipdu MContainerRxPdu as well. This also supports the case where no IpduMContainedRxPdu references the IpduMContainerRxPdu.

<span id="page-101-1"></span>referencing this IpduMContainerRxPdu are expected inside this IpduMContainerRxPdu.

<span id="page-101-3"></span>**[ECUC\_IpduM\_00186] Definition of EcucEnumerationParamDef IpduMContainer**

**Description** Defines for the received IpduMContainerRxPdu whether the list of referencing Ipdu

MContainedRxPdus (via the reference IpduMContainedPduContainerRefRx) is a

IPDUM\_ACCEPT\_ALL The IpduMContainedRxPdus which are

IPDUM\_ACCEPT\_CONFIGURED Only the IpduMContainedRxPdus which are

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-101-4"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-101-5"></span>**[ECUC\_IpduM\_00187] Definition of EcucIntegerParamDef IpduMContainerRx**

**Pre-compile time** X All Variants

**RxAcceptContainedPdu** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

**Parameter Name** IpduMContainerRxHandleId **Parent Container** [IpduMContainerRxPdu](#page-99-4)

**Description** Handle Id used by the PduR for RxIndication.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

102 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Value Configuration Class**

**Range**

c

c

**HandleId** d

**Parameter Name** IpduMContainerRxAcceptContainedPdu

closed set.

**Parent Container** [IpduMContainerRxPdu](#page-99-4)

**Type** EcucEnumerationParamDef

<span id="page-102-2"></span>**[ECUC\_IpduM\_00189] Definition of EcucReferenceDef IpduMContainerRxPduRef**

<span id="page-102-4"></span>**[ECUC\_IpduM\_00212] Definition of EcucReferenceDef IpduMMainFunctionRxRef**

**Description** Reference to the IpduM\_MainFunctionRx instance this container PDU belongs to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_IpduM\_00174] Definition of EcucParamConfContainerDef IpduMCon-**

103 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-102-3"></span>Mandatory, if more than one IpduM\_MainFunctionRx is defined.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-102-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Reference to the Pdu which represents the container and is used for reception.

**Parameter Name** IpduMContainerRxPduRef **Parent Container** [IpduMContainerRxPdu](#page-99-4)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Parameter Name** IpduMMainFunctionRxRef **Parent Container** [IpduMContainerRxPdu](#page-99-4)

**Type** Reference to [IpduMMainFunctionRx](#page-117-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-102-0"></span>**10.2.19 IpduMContainedRxPdu**

**Multiplicity Configuration Class**

**Value Configuration Class**

**tainedRxPdu** d

**Value Configuration Class**

d

c

d

c

<span id="page-103-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Container Name** IpduMContainedRxPdu

**Parameter Name** IpduMContainedPduOffset

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parent Container** [IpduMContainedRxPdu,](#page-103-0) [IpduMContainedTxPdu](#page-112-1) **Description** Static offset (in bytes) of the ContainedPdu.

<span id="page-103-1"></span>**Tags:** atp.Status=draft

**Description** Configuration of a received contained Pdu.

**Parameter Name Multiplicity ECUC ID**

[IpduMContainedPduOffset](#page-103-1) 0..1 [\[ECUC\\_IpduM\\_00206\]](#page-103-2) [IpduMContainedRxPduLongHeaderId](#page-104-0) 0..1 [\[ECUC\\_IpduM\\_00203\]](#page-104-2) [IpduMContainedRxPduShortHeaderId](#page-104-1) 0..1 [\[ECUC\\_IpduM\\_00202\]](#page-104-3) [IpduMPduUpdateBitPosition](#page-105-2) 0..1 [\[ECUC\\_IpduM\\_00207\]](#page-105-1) [IpduMContainedRxInContainerPduRef](#page-105-0) 0..1 [\[ECUC\\_IpduM\\_00173\]](#page-105-3) [IpduMContainedRxPduRef](#page-106-0) 1 [\[ECUC\\_IpduM\\_00175\]](#page-106-1)

<span id="page-103-2"></span>**[ECUC\_IpduM\_00206] Definition of EcucIntegerParamDef IpduMContainedPdu**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: - only valid if IpduMContainerHeaderSize is set to IPDUM\_ HEADERTYPE\_NONE. - only the ContainedPdu with the highest offset within a

ContainerPdu may have variable length.

104 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Parent Container** [IpduMConfig](#page-68-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

c

d

c

**Offset**

<span id="page-104-2"></span>**[ECUC\_IpduM\_00203] Definition of EcucIntegerParamDef IpduMContainedRx**

**Description** LongHeader Id which is part of the ContainerPdu when this ContainedPdu is inside.

<span id="page-104-1"></span>HEADERTYPE\_LONG

HEADERTYPE\_SHORT

**Parameter Name** IpduMContainedRxPduShortHeaderId

**Parent Container** [IpduMContainedRxPdu](#page-103-0)

**Type** EcucIntegerParamDef

**Range** 1 .. 16777215

**Scope / Dependency** scope: local

<span id="page-104-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Only valid if IpduMContainerHeaderSize is set to IPDUM\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Only valid if IpduMContainerHeaderSize is set to IPDUM\_

105 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-104-3"></span>**[ECUC\_IpduM\_00202] Definition of EcucIntegerParamDef IpduMContainedRx**

**Description** ShortHeader Id which is part of the ContainerPdu when this ContainedPdu is inside.

**PduLongHeaderId** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**PduShortHeaderId** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Parameter Name** IpduMContainedRxPduLongHeaderId

**Parent Container** [IpduMContainedRxPdu](#page-103-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

<span id="page-105-1"></span>**[ECUC\_IpduM\_00207] Definition of EcucIntegerParamDef IpduMPduUpdateBit**

**Description** This value specifies where the PDU's Update-Bit is stored in the Container PDU (bit location of PDU's Update-Bit in the Container PDU).

<span id="page-105-3"></span>**[ECUC\_IpduM\_00173] Definition of EcucReferenceDef IpduMContainedRxInCon-**

**Description** Optional reference to an IpduMContainerRxPdu this IpduMContainedRxPdu may be

RxInContainerPduRef shall NOT be defined.

106 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

the IpduMContainedRxInContainerPduRef shall be defined.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: - only valid if IpduMContainerHeaderSize is set to IPDUM\_

If this IpduMContainedRxPdu shall be received in exactly one IpduMContainerRxPdu with IpduMContainerRxAcceptContainedPdu=IPDUM\_ACCEPT\_CONFIGURED then

If this IpduMContainedRxPdu can be received in any IpduMContainerRxPdu with Ipdu MContainerRxAcceptContainedPdu=IPDUM\_ACCEPT\_ALL then the IpduMContained

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Position**

d

c

*Status:* DRAFT

**Parameter Name** IpduMPduUpdateBitPosition

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**tainerPduRef** d

**Parent Container** [IpduMContainedRxPdu,](#page-103-0) [IpduMContainedTxPdu](#page-112-1)

<span id="page-105-2"></span>**Tags:** atp.Status=draft

HEADERTYPE\_NONE.

**Parameter Name** IpduMContainedRxInContainerPduRef

**Type** Reference to [IpduMContainerRxPdu](#page-99-4)

<span id="page-105-0"></span>received in.

**Parent Container** [IpduMContainedRxPdu](#page-103-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

<span id="page-106-1"></span>**[ECUC\_IpduM\_00175] Definition of EcucReferenceDef IpduMContainedRxPdu**

**Description** Reference to the Pdu which represents this ContainedPdu and is used for reception

107 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Ref** d

c

**Parameter Name** IpduMContainedRxPduRef **Parent Container** [IpduMContainedRxPdu](#page-103-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-106-0"></span>indication.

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

+reference

+reference

IpduMContainerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0

IpduMConfig: EcucParamConfContainerDef

<span id="page-107-0"></span>**10.2.20 IpduMContainerTxPdu**

+subContainer

**tainerTxPdu** d

upperMultiplicity = \* IpduMContainerTxPduRef:

+reference

+parameter

+reference

+parameter

EcucReferenceDef

IpduMMainFunctionTxRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

IpduMContainerTxHandleId: EcucIntegerParamDef

IpduMContainerTxFirstContainedPduTrigger: EcucBooleanParamDef

+literal

+literal

+literal

+literal

+parameter

IpduMContainerTxSizeThreshold: EcucIntegerParamDef

+parameter +literal

IpduMContainerTxTriggerMode: EcucEnumerationParamDef

IpduMUnusedAreasDefault: EcucIntegerParamDef

IpduMContainerTxSendTimeout: EcucFloatParamDef

IpduMContainedTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.9: Configuration Overview TxContainer**

**[ECUC\_IpduM\_00192] Definition of EcucParamConfContainerDef IpduMCon-**

108 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

min = 0 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true IpduMContainerHeaderSize: EcucEnumerationParamDef

> min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+destination

+subContainer

<span id="page-108-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Container Name** IpduMContainerTxPdu

**Description** Configuration of a transmitted container Pdu.

**Parameter Name Multiplicity ECUC ID**

[IpduMContainerHeaderSize](#page-108-0) 1 [\[ECUC\\_IpduM\\_00183\]](#page-99-5) [IpduMContainerQueueSize](#page-108-2) 0..1 [\[ECUC\\_IpduM\\_00185\]](#page-100-5) [IpduMContainerTxFirstContainedPduTrigger](#page-108-1) 1 [\[ECUC\\_IpduM\\_00199\]](#page-108-4) [IpduMContainerTxHandleId](#page-109-1) 0..1 [\[ECUC\\_IpduM\\_00191\]](#page-109-2) [IpduMContainerTxSendTimeout](#page-109-0) 0..1 [\[ECUC\\_IpduM\\_00194\]](#page-109-3) [IpduMContainerTxSizeThreshold](#page-110-0) 0..1 [\[ECUC\\_IpduM\\_00195\]](#page-110-4) [IpduMContainerTxTriggerMode](#page-110-3) 1 [\[ECUC\\_IpduM\\_00196\]](#page-110-5) [IpduMUnusedAreasDefault](#page-111-0) 0..1 [\[ECUC\\_IpduM\\_00208\]](#page-111-1) [IpduMContainerTxPduRef](#page-111-2) 1 [\[ECUC\\_IpduM\\_00193\]](#page-111-3) [IpduMMainFunctionTxRef](#page-112-2) 0..1 [\[ECUC\\_IpduM\\_00214\]](#page-112-3)

<span id="page-108-0"></span>For parameter table [\[ECUC\\_IpduM\\_00183\]](#page-99-5) [IpduMContainerHeaderSize,](#page-99-0) see definition

<span id="page-108-2"></span>For parameter table [\[ECUC\\_IpduM\\_00185\]](#page-100-5) [IpduMContainerQueueSize,](#page-100-0) see definition

<span id="page-108-4"></span>**[ECUC\_IpduM\_00199] Definition of EcucBooleanParamDef IpduMContainerTx**

**Description** Defines if the transmission of this IpduMContainerTxPdu shall be requested right after the first IpduMContainedTxPdu was put into it.

<span id="page-108-1"></span>5

109 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Link time** X VARIANT-LINK-TIME

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Parent Container** [IpduMConfig](#page-68-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

below container [IpduMContainerRxPdu.](#page-99-4)

below container [IpduMContainerRxPdu.](#page-99-4)

**Parent Container** [IpduMContainerTxPdu](#page-108-3)

**Type** EcucBooleanParamDef

**Parameter Name** IpduMContainerTxFirstContainedPduTrigger

**FirstContainedPduTrigger** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

c

4

<span id="page-109-2"></span>**[ECUC\_IpduM\_00191] Definition of EcucIntegerParamDef IpduMContainerTx**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Handle Id used by the PduR for TxConfirmation and for TriggerTransmit of the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-109-3"></span>**[ECUC\_IpduM\_00194] Definition of EcucFloatParamDef IpduMContainerTxSend**

**Description** When this timeout expires the ContainerPdu is triggered for sending. The respective

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

110 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-109-0"></span>timer is started when the first Pdu is put into the ContainerPdu. Defined in seconds.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-109-1"></span>ContainerPdu.

withAuto = true

**Parameter Name** IpduMContainerTxSendTimeout

**Parent Container** [IpduMContainerTxPdu](#page-108-3)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** IpduMContainerTxHandleId **Parent Container** [IpduMContainerTxPdu](#page-108-3)

c

c

**Timeout** d

**HandleId** d

**Post-build time** X VARIANT-POST-BUILD

4

<span id="page-110-4"></span>**[ECUC\_IpduM\_00195] Definition of EcucIntegerParamDef IpduMContainerTxSize**

**Description** Defines the size threshold in bytes which, when exceeded, triggers the sending of the

not been reached yet.

**Scope / Dependency** scope: local

**Parameter Name** IpduMContainerTxSizeThreshold

**Parent Container** [IpduMContainerTxPdu](#page-108-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** IpduMContainerTxTriggerMode

**Type** EcucEnumerationParamDef

**Parent Container** [IpduMContainerTxPdu](#page-108-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

**TxTriggerMode** d

**Multiplicity** 1

**Post-Build Variant Value** true

c

c

**Range**

**Threshold** d

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-110-0"></span>ContainerPdu although the maxium Pdu size (PduLength parameter of Pdu object) has

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: only valid if IpduMContainerHeaderSize is set to IPDUM\_

<span id="page-110-1"></span>IPDUM\_DIRECT The IpduM sends this ContainerPdu when this

IPDUM\_TRIGGERTRANSMIT This ContainerPdu is stored in the IpduM and

**Link time** X VARIANT-LINK-TIME

<span id="page-110-3"></span><span id="page-110-2"></span>ContainerPdu is triggered.

fetched via trigger transmit.

HEADERTYPE\_SHORT or IPDUM\_HEADERTYPE\_LONG

<span id="page-110-5"></span>**[ECUC\_IpduM\_00196] Definition of EcucEnumerationParamDef IpduMContainer**

**Description** Defines whether this ContainerPdu is fetched via trigger transmit.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

111 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

4

<span id="page-111-1"></span>**[ECUC\_IpduM\_00208] Definition of EcucIntegerParamDef IpduMUnusedAreas**

**Description** IpduM fills not updated areas of the Container PDU with this byte-pattern.

<span id="page-111-0"></span>**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Parameter Name** IpduMUnusedAreasDefault **Parent Container** [IpduMContainerTxPdu](#page-108-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** IpduMContainerTxPduRef **Parent Container** [IpduMContainerTxPdu](#page-108-3)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

c

d

c

d

c

**Default**

*Status:* DRAFT

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Only valid if IpduMContainerHeaderSize is set to IPDUM\_

<span id="page-111-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-111-3"></span>**[ECUC\_IpduM\_00193] Definition of EcucReferenceDef IpduMContainerTxPduRef**

**Description** Reference to the Pdu which represents the container and is used for transmission.

112 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

HEADERTYPE\_NONE / should be aligned to bus-specific padding value if available.

<span id="page-112-3"></span>**[ECUC\_IpduM\_00214] Definition of EcucReferenceDef IpduMMainFunctionTxRef**

**Description** Reference to the IpduM\_MainFunctionTx instance this container PDU belongs to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_IpduM\_00177] Definition of EcucParamConfContainerDef IpduMCon-**

<span id="page-112-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-112-2"></span>Mandatory, if more than one IpduM\_MainFunctionTx is defined.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** IpduMMainFunctionTxRef **Parent Container** [IpduMContainerTxPdu](#page-108-3)

**Type** Reference to [IpduMMainFunctionTx](#page-119-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-112-0"></span>**10.2.21 IpduMContainedTxPdu**

**Container Name** IpduMContainedTxPdu

**Description** Configuration of a sender ContainedPdu.

**Parameter Name Multiplicity ECUC ID**

[IpduMContainedPduHeaderId](#page-113-3) 0..1 [\[ECUC\\_IpduM\\_00172\]](#page-113-4) [IpduMContainedPduOffset](#page-113-0) 0..1 [\[ECUC\\_IpduM\\_00206\]](#page-103-2) [IpduMContainedTxPduCollectionSemantics](#page-113-1) 1 [\[ECUC\\_IpduM\\_00198\]](#page-113-2) [IpduMContainedTxPduConfirmation](#page-114-2) 0..1 [\[ECUC\\_IpduM\\_00178\]](#page-114-3) [IpduMContainedTxPduHandleId](#page-114-4) 1 [\[ECUC\\_IpduM\\_00179\]](#page-114-5) [IpduMContainedTxPduPriority](#page-115-1) 0..1 [\[ECUC\\_IpduM\\_00210\]](#page-115-2) [IpduMContainedTxPduSendTimeout](#page-115-0) 0..1 [\[ECUC\\_IpduM\\_00181\]](#page-115-3)

5

113 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Parent Container** [IpduMConfig](#page-68-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Multiplicity Configuration Class**

**Value Configuration Class**

**tainedTxPdu** d

d

c

4

<span id="page-113-4"></span>**[ECUC\_IpduM\_00172] Definition of EcucIntegerParamDef IpduMContainedPdu**

<span id="page-113-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: only valid if IpduMContainerHeaderSize is set to IPDUM\_

HEADERTYPE\_SHORT or IPDUM\_HEADERTYPE\_LONG.

<span id="page-113-0"></span>For parameter table [\[ECUC\\_IpduM\\_00206\]](#page-103-2) [IpduMContainedPduOffset,](#page-103-1) see definition

<span id="page-113-2"></span>**[ECUC\_IpduM\_00198] Definition of EcucEnumerationParamDef IpduMContained**

**Description** Defines whether this IpduMContainedTxPdu shall be collected using a last-is-best or

<span id="page-113-1"></span>5

114 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Description** Header Id which is part of the ContainerPdu when this ContainedPdu is inside.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** IpduMContainedPduHeaderId **Parent Container** [IpduMContainedTxPdu](#page-112-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

below container [IpduMContainedRxPdu.](#page-103-0)

**Parent Container** [IpduMContainedTxPdu](#page-112-1)

**Type** EcucEnumerationParamDef

**Parameter Name** IpduMContainedTxPduCollectionSemantics

queued semantics.

**TxPduCollectionSemantics** d

**Multiplicity** 1

**Value Configuration Class**

[IpduMContainedTxPduTrigger](#page-116-0) 1 [\[ECUC\\_IpduM\\_00182\]](#page-116-4) [IpduMPduUpdateBitPosition](#page-116-3) 0..1 [\[ECUC\\_IpduM\\_00207\]](#page-105-1) [IpduMContainedTxInContainerPduRef](#page-116-5) 1 [\[ECUC\\_IpduM\\_00176\]](#page-116-6) [IpduMContainedTxPduRef](#page-117-2) 1 [\[ECUC\\_IpduM\\_00180\]](#page-117-3)

**Included Parameters**

**No Included Containers**

**HeaderId** d

c

c

The IpduMContainedTxPdu data will be fetched via TriggerTransmit just before the transmission

stored to the IpduMContainerTxPdu in the

context of the Transmit API.

4

<span id="page-114-3"></span>**[ECUC\_IpduM\_00178] Definition of EcucBooleanParamDef IpduMContainedTx**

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

<span id="page-114-5"></span>**[ECUC\_IpduM\_00179] Definition of EcucIntegerParamDef IpduMContainedTxPdu**

<span id="page-114-4"></span>5

115 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-114-1"></span>executes.

IPDUM\_COLLECT\_QUEUED The IpduMContainedTxPdu data will instantly be

<span id="page-114-2"></span>provided. If set to TRUE a TxConfirmation is issued. It is not used when an I-PDU is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

IPDUM\_COLLECT\_LAST\_IS\_

<span id="page-114-0"></span>BEST

**Parameter Name** IpduMContainedTxPduConfirmation

**Parent Container** [IpduMContainedTxPdu](#page-112-1)

**Type** EcucBooleanParamDef

**Range**

c

c

**HandleId** d

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IpduMContainedTxPduHandleId

**Description** Handle Id of the ContainedPdu.

**Parent Container** [IpduMContainedTxPdu](#page-112-1)

**Multiplicity** 1

**Range** 0 .. 65535

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**PduConfirmation** d

4

<span id="page-115-2"></span>**[ECUC\_IpduM\_00210] Definition of EcucIntegerParamDef IpduMContainedTxPdu**

**Description** Defines a priority of a ContainedTxPdu. 255 represents the lowest priority and 0

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

MContainedTxPduPriorityHandling is set to TRUE.

<span id="page-115-3"></span>**[ECUC\_IpduM\_00181] Definition of EcucFloatParamDef IpduMContainedTxPdu**

**Description** Defines a ContainedPdu specific sender timeout which can reduce the ContainerPdu

<span id="page-115-0"></span>5

116 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

dependency: The IpduMContainedTxPduPriority shall only be considered if Ipdu

timer when this ContainedPdu is put inside the ContainerPdu. Defined in seconds.

<span id="page-115-1"></span>represent the highest priority.

**Link time** –

**Post-build time** –

withAuto = true

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**SendTimeout** d

**Range** 0 .. 255 **Default value** 255 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** IpduMContainedTxPduSendTimeout

**Parent Container** [IpduMContainedTxPdu](#page-112-1)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 0..1

**Default value** –

**Parameter Name** IpduMContainedTxPduPriority **Parent Container** [IpduMContainedTxPdu](#page-112-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

c

c

**Priority** d

4

<span id="page-116-4"></span>**[ECUC\_IpduM\_00182] Definition of EcucEnumerationParamDef IpduMContained**

**Description** Defines whether this Pdu triggers the sending of the ContainerPdu.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

IPDUM\_TRIGGER\_ALWAYS This Pdu directly triggers the sending of the ContainerPdu.

IPDUM\_TRIGGER\_NEVER This Pdu does not triggers the sending of the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-116-3"></span>For parameter table [\[ECUC\\_IpduM\\_00207\]](#page-105-1) [IpduMPduUpdateBitPosition,](#page-105-2) see definition

<span id="page-116-6"></span>**[ECUC\_IpduM\_00176] Definition of EcucReferenceDef IpduMContainedTxInCon-**

<span id="page-116-5"></span>5

117 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Description** Reference to the container Pdu which this contained Pdu shall be collected in.

<span id="page-116-2"></span><span id="page-116-1"></span><span id="page-116-0"></span>ContainerPdu (other trigger criteria might still trigger sending of the ContainerPdu).

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** IpduMContainedTxPduTrigger **Parent Container** [IpduMContainedTxPdu](#page-112-1)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**TxPduTrigger** d

**Range**

c

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

below container [IpduMContainedRxPdu.](#page-103-0)

**Parent Container** [IpduMContainedTxPdu](#page-112-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Parameter Name** IpduMContainedTxInContainerPduRef

**Type** Reference to [IpduMContainerTxPdu](#page-108-3)

**Value Configuration Class**

**tainerPduRef** d

c

4

<span id="page-117-3"></span>**[ECUC\_IpduM\_00180] Definition of EcucReferenceDef IpduMContainedTxPdu**

**Description** Reference to the Pdu which represents this ContainedPdu and is used for transmission.

**[ECUC\_IpduM\_00211] Definition of EcucParamConfContainerDef IpduMMain**

**Description** Each element of this container defines one instance IpduM\_MainFunctionRx, in case multi-core distribution feature is active.

**Link time** –

**Post-build time** –

[IpduMMainRxTimeBase](#page-118-0) 1 [\[ECUC\\_IpduM\\_00216\]](#page-118-1) [IpduMMainRxPartitionRef](#page-118-2) 0..1 [\[ECUC\\_IpduM\\_00215\]](#page-118-3)

118 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Parameter Name Multiplicity ECUC ID**

<span id="page-117-1"></span>**Pre-compile time** X All Variants

**Value Configuration Class**

c

c

**Ref** d

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**FunctionRx** d

**Parameter Name** IpduMContainedTxPduRef **Parent Container** [IpduMContainedTxPdu](#page-112-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-117-0"></span>**10.2.22 IpduMMainFunctionRx**

**Container Name** IpduMMainFunctionRx

**Parent Container** [IpduMConfig](#page-68-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-117-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-118-1"></span>**[ECUC\_IpduM\_00216] Definition of EcucFloatParamDef IpduMMainRxTimeBase**

**Description** The period between successive calls to according instance of IpduM\_MainFunctionRx

scheduled according to the value configured here.

**Pre-compile time** X All Variants

timing handling is implementation specific.

**Link time** –

**Post-build time** –

<span id="page-118-3"></span>**[ECUC\_IpduM\_00215] Definition of EcucReferenceDef IpduMMainRxPartitionRef**

**Description** Reference to EcucPartition, where the according IpduM\_MainFunction instance is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

119 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-118-0"></span>in seconds. This parameter may be used by the IpduM generator to transform the values of the reception related timing configuration parameters of the IpduM module to internal implementation specific counter or tick values. The IpduM module's internal

The IpduM module (generator) may rely on the fact that IpduM\_MainFunctionRx is

c

d

c

d

c

**Parameter Name** IpduMMainRxTimeBase **Parent Container** [IpduMMainFunctionRx](#page-117-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** IpduMMainRxPartitionRef **Parent Container** [IpduMMainFunctionRx](#page-117-1)

**Type** Reference to EcucPartition

<span id="page-118-2"></span>assigned to.

<span id="page-119-0"></span>**10.2.23 IpduMMainFunctionTx**

**Container Name** IpduMMainFunctionTx

**Parameter Name** IpduMMainTxTimeBase **Parent Container** [IpduMMainFunctionTx](#page-119-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [IpduMConfig](#page-68-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

**FunctionTx** d

**[ECUC\_IpduM\_00213] Definition of EcucParamConfContainerDef IpduMMain**

**Description** Each element of this container defines one instance IpduM\_MainFunctionTx, in case

**Link time** –

**Post-build time** –

[IpduMMainTxTimeBase](#page-119-1) 1 [\[ECUC\\_IpduM\\_00218\]](#page-119-3) [IpduMMainTxPartitionRef](#page-120-3) 0..1 [\[ECUC\\_IpduM\\_00217\]](#page-120-4)

<span id="page-119-3"></span>**[ECUC\_IpduM\_00218] Definition of EcucFloatParamDef IpduMMainTxTimeBase**

**Description** The period between successive calls to IpduM\_MainFunctionTx in seconds. This

scheduled according to the value configured here.

**Pre-compile time** X All Variants

handling is implementation specific.

**Link time** –

**Post-build time** –

120 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-119-1"></span>parameter may be used by the IpduM generator to transform the values of the reception related timing configuration parameters of the IpduM module to internal implementation specific counter or tick values. The IpduM module's internal timing

The IpduM module (generator) may rely on the fact that IpduM\_MainFunctionTx is

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X All Variants

<span id="page-119-2"></span>multi-core distribution feature is active (mutual exclusive to ComTimeBase).

<span id="page-120-4"></span>**[ECUC\_IpduM\_00217] Definition of EcucReferenceDef IpduMMainTxPartitionRef**

**Description** Reference to EcucPartition, where the according IpduM\_MainFunction instance is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

**[ECUC\_IpduM\_00141] Definition of EcucParamConfContainerDef IpduMPub-**

<span id="page-120-2"></span>container. Note that these parameters do not have any configuration class setting,

**Description** Additional published parameters not covered by CommonPublishedInformation

since they are published information.

[IpduMRxDirectComInvocation](#page-121-3) 1 [\[ECUC\\_IpduM\\_00142\]](#page-121-4)

121 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** IpduMMainTxPartitionRef **Parent Container** [IpduMMainFunctionTx](#page-119-2)

**Type** Reference to EcucPartition

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-120-0"></span>**10.3 Published Information**

<span id="page-120-1"></span>**10.3.1 IpduMPublishedInformation**

**Parent Container** [IpduM](#page-67-0)

**Container Name** IpduMPublishedInformation

**Multiplicity Configuration Class**

**Value Configuration Class**

**lishedInformation** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-120-3"></span>assigned to.

d

c

<span id="page-121-4"></span>**[ECUC\_IpduM\_00142] Definition of EcucBooleanParamDef IpduMRxDirectCom**

IpduM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

IpduMPublishedInformation: EcucParamConfContainerDef

+container

+parameter

IpduMRxDirectComInvocation: EcucBooleanParamDef

**Figure 10.10: IpduMPublishedInformation**

dThe number of values used of the selector field, i.e. values used to distinguish between different I-PDU layouts, does not have to be the whole range of possible values.c

values; it shall be allowed to use only an arbitrary subset of these values. The used

122 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**Description** If set to TRUE the COM invocation optimization as defined in IPDUM140 is

<span id="page-121-3"></span>implemented.

**Value Configuration Class Published Information** X All Variants

**Invocation** d

c

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-121-0"></span>**10.4 Configuration Rules**

*Upstream requirements:* [SRS\\_IpduM\\_02803](#page-16-19)

subset needs no to be contiguous.

Example: The size of a selector field with 3 bits leads to 2

<span id="page-121-1"></span>**10.4.1 Selector Field**

<span id="page-121-2"></span>**[SWS\_IpduM\_00011]**

**Parameter Name** IpduMRxDirectComInvocation **Parent Container** [IpduMPublishedInformation](#page-120-2)

**Type** EcucBooleanParamDef

AUTOSAR CP R24-11

<sup>3</sup> possible selector field

<span id="page-122-0"></span>**10.4.2 Placement of static and dynamic parts**

the multiplexed and the de-multiplexed I-PDUs.c

endianness or sign conversion of the copied data.

<span id="page-122-1"></span>**10.4.3 Multiple PDU to Container Mapping**

[BEST](#page-114-0) semantic to can be realized buffer efficiently.

*Upstream requirements:* [SRS\\_IpduM\\_02821](#page-17-9)

*Upstream requirements:* [SRS\\_IpduM\\_02820](#page-17-7)

*Upstream requirements:* [SRS\\_IpduM\\_02821](#page-17-9)

*Upstream requirements:* [SRS\\_IpduM\\_02816,](#page-17-1) [SRS\\_IpduM\\_02817](#page-17-6)

dAll static and dynamic parts shall be configured to allocate exactly the same bits in

The above requirement assures that the IpduM does not need to shift or swap any bits or bytes but is able to construct the (de-) multiplexed I-PDUs by masking and copying operations. The IpduM handles all segments as opaque data and performs no

dIpduM shall reject configurations in which the transmit properties (see [IpduMCon](#page-113-1)[tainedTxPduCollectionSemantics](#page-113-1)) of the contained I-PDUs which are assigned to a specific Container PDU are mixed. A Container PDU shall contain either solely I-PDUs with [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0) or solely I-PDUs with [IPDUM\\_COL-](#page-114-1)

Container PDUs that have only I-PDUs assigned with [IPDUM\\_COLLECT\\_LAST\\_IS\\_-](#page-114-0)

dIpduM shall reject configurations in which contained I-PDUs have [IpduMCon](#page-113-1)[tainedTxPduCollectionSemantics](#page-113-1) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0) and the according Container PDU has queue ([IpduMContainerQueueSize](#page-100-0) is avail-

dIpduM shall reject configurations in which contained I-PDU supporting MetaData have

The above requirement implies that multiple contained I-PDUs supporting MetaData

123 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

a different MetaDataType from the MetaDataType of the Container PDU.c

assigned to the same Container PDU have the same MetaDataType.

<span id="page-122-2"></span>**[SWS\_IpduM\_00224]**

<span id="page-122-4"></span>**[SWS\_IpduM\_00219]**

[LECT\\_QUEUED](#page-114-1) semantic.c

<span id="page-122-5"></span>**[SWS\_IpduM\_00260]**

able) configured.c

<span id="page-122-3"></span>**[SWS\_IpduM\_00230]**

<span id="page-123-0"></span>**[SWS\_IpduM\_00238]**

<span id="page-123-2"></span>**[SWS\_IpduM\_00241]**

<span id="page-123-3"></span>**[SWS\_IpduM\_00242]**

<span id="page-123-1"></span>**[SWS\_IpduM\_00240]**

[HEADERTYPE\\_NONE](#page-99-3).c

<span id="page-123-4"></span>**[SWS\_IpduM\_00246]**

[set](#page-113-0).c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_IpduM\\_02825](#page-18-1)

*Upstream requirements:* [SRS\\_IpduM\\_02825](#page-18-1)

*Upstream requirements:* [SRS\\_IpduM\\_02825](#page-18-1)

*Upstream requirements:* [SRS\\_IpduM\\_02825](#page-18-1)

*Upstream requirements:* [SRS\\_IpduM\\_02825](#page-18-1)

layout have to be static length PDUs.c

[SWS\_Com\_00755]) and in the FrIf ([SWS\_FrIf\_05244]).

have a configured [IpduMPduUpdateBitPosition](#page-116-3).c

[Semantics](#page-113-1) set to [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0).c

dFor a Container PDU with [IpduMContainerHeaderSize](#page-99-0) set to [IPDUM\\_HEADER-](#page-99-3)[TYPE\\_NONE](#page-99-3), all contained I-PDUs shall have [IpduMContainedTxPduCollection-](#page-113-1)

dFor a Container PDU with [IpduMContainerHeaderSize](#page-99-0) set to [IPDUM\\_HEADER-](#page-99-3)[TYPE\\_NONE](#page-99-3), all contained I-PDUs shall have a configured [IpduMContainedPduOff-](#page-113-0)

dFor a Container PDU with [IpduMContainerHeaderSize](#page-99-0) set to [IPDUM\\_HEADER-](#page-99-3)[TYPE\\_NONE](#page-99-3) and [IpduMUnusedAreasDefault](#page-111-0) not set, all contained I-PDUs shall

dContained I-PDUs with a configured [IpduMPduUpdateBitPosition](#page-116-3) shall only be assigned to Container PDUs with [IpduMContainerHeaderSize](#page-108-0) set to [IPDUM\\_-](#page-99-3)

dOnly the last contained IPdu (according to [IpduMContainedPduOffset](#page-113-0)) of a ContainerIPdu with static container layout (i.e. [IpduMContainerHeaderSize](#page-108-0) set to [IPDUM\\_HEADERTYPE\\_NONE](#page-99-3)) may be a dynamic length PDU (i.e, a PDU that at runtime may exhibit a length different from the one statically configured via Pdu.length of the respective Pdu). All other contained PDUs of a ContainerIPdu with static container

This constraint is in line with similar constraints in Com ([SWS\_Com\_00754] and

124 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-124-2"></span>**[SWS\_IpduM\_00245]**

occupied bit position.c

<span id="page-124-0"></span>**10.4.4 Priority**

*Status:* DRAFT

per [IpduMContainerTxPdu](#page-108-3).

*Upstream requirements:* [SRS\\_IpduM\\_02823](#page-18-0)

<span id="page-124-1"></span>**[SWS\_IpduM\_00248]**

est available priority).c

*Upstream requirements:* [SRS\\_IpduM\\_02825](#page-18-1)

[IpduMContainedTxPdu](#page-112-1) differ from each other.c

dAll [IpduMPduUpdateBitPosition](#page-116-3)s shall be configured to their own not otherwise

**[SWS\_IpduM\_CONSTR\_00263]** dThe [IpduMContainedTxPduPriorityHan](#page-70-0)[dling](#page-70-0) shall be set to TRUE, if at least one [IpduMContainerTxPdu](#page-108-3) is referenced by at least two [IpduMContainedTxPdu](#page-112-1) via [IpduMContainedTxInContain](#page-116-5)[erPduRef](#page-116-5) and the configured [IpduMContainedTxPduPriority](#page-115-1) of those

Note: If all [IpduMContainedTxPdu](#page-112-1) which refer to the same [IpduMContainerTx-](#page-108-3)[Pdu](#page-108-3) have the same [IpduMContainedTxPduPriority](#page-115-1) set and this applies to all configured [IpduMContainedTxPdu](#page-112-1)s, then a prioritization cannot be performed. In this case, this is even true, if the configured [IpduMContainedTxPduPriority](#page-115-1) differ

dAll contained I-Pdus with Collection Semantic [IPDUM\\_COLLECT\\_LAST\\_IS\\_BEST](#page-114-0) and [IpduMContainedTxPduPriorityHandling](#page-70-0) is set to TRUE, shall have an [IpduM-](#page-115-1)[ContainedTxPduPriority](#page-115-1). If the [IpduMContainedTxPduPriority](#page-115-1) is not configured, the [IpduMContainedTxPduPriority](#page-115-1) shall be set to default value 255 (low-

125 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-125-0"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00168, SRS\_BSW\_00171, SRS\_BSW\_00336, SRS\_BSW\_-

00432, SRS\_BSW\_00433, SRS\_BSW\_00437

126 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

00339, SRS\_BSW\_00375, SRS\_BSW\_00386, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00427, SRS\_BSW\_-

**[SWS\_IpduM\_NA\_00001]**

<span id="page-126-0"></span>**B Change History of AUTOSAR Traceable Items**

links in the document.

none

none

none

none

none

none

**AUTOSAR Release R24-11**

<span id="page-126-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-126-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-126-4"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-126-5"></span>**B.1.4 Added Constraints in R24-11**

<span id="page-126-6"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-126-7"></span>**B.1.6 Deleted Constraints in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-126-1"></span>**B.1 Traceable Item History of this Document According to**

127 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

<span id="page-127-0"></span>**B.2 Traceable Item History of this Document According to**

[\[SWS\\_IpduM\\_00232\]](#page-30-3) [\[SWS\\_IpduM\\_00235\]](#page-42-4) [\[SWS\\_IpduM\\_00241\]](#page-123-2) [\[SWS\\_IpduM\\_-](#page-33-1)

128 of 128 Document ID 182: AUTOSAR\_CP\_SWS\_IPDUMultiplexer

**AUTOSAR Release R23-11**

<span id="page-127-1"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-127-2"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-127-3"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-127-4"></span>**B.2.4 Added Constraints in R23-11**

<span id="page-127-5"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-127-6"></span>**B.2.6 Deleted Constraints in R23-11**

none

[00254\]](#page-33-1)

none

none

none

none