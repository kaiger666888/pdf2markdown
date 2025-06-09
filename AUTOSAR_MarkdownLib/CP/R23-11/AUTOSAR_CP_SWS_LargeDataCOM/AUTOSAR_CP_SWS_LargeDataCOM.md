• Removed all HandleId configuration

• Introduced the support for "Software Clusters". Therefore extend the LdComUser configuration and

introduced handle-id-based call-back

• Changed Document Status from Final to

• Changed Document Status from Final to

• Clean up diagrams in chapter 10

• minor corrections / clarifications /

• For details please refer to the ChangeDocumentation

• Migrate from Word to LaTeX

parameters

functions

published

published

5

1 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

• Minor corrections

• Minor corrections

• Clean up error section

• Header File Cleanup

editorial changes

**Document Title** Specification of Large Data COM

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 655

• Minor corrections / clarifications /

• Introduced reliable TxConfirmation

• Fixed TriggerTransmit for dynamic length

• Added PreCompile configuration class for all symbolicNameValue parameters

• for details please refer to the ChangeDocumentation

editorial changes

• Minor corrections

• Initial Release

PDUs

4

2 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-14-0) 15

[8 API specification](#page-19-0) 20

4 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

[8.1 Imported types](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2 Type definitions](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2.1 LdCom\\_ConfigType](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3 Function definitions](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3.1 LdCom\\_Init](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.3.2 LdCom\\_DeInit](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[7.1 Initialization](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 De-initialization](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.3 Overall](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4 Transmission](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4.1 IF](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.4.2 TP](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.5 Reception](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.5.1 IF](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.5.2 TP](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.6 Error Classification](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.6.1 Development Errors](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.6.2 Runtime Errors](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.6.3 Transient Faults](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.6.4 Production Errors](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.6.5 Extended Production Errors](#page-18-4) . . . . . . . . . . . . . . . . . . . . 19

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 LdCom Users](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 RTE](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.2 SwCluC](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.2 PDU Router](#page-10-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.3 Default Error Tracer \(DET\)](#page-10-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.4 File structure](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[8.3.3 LdCom\\_GetVersionInfo](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . 22 [8.3.4 LdCom\\_Transmit](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.4 Callback notifications](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.4.1 LdCom\\_CopyTxData](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . 23 [8.4.2 LdCom\\_TpTxConfirmation](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [8.4.3 LdCom\\_StartOfReception](#page-24-0) . . . . . . . . . . . . . . . . . . . . . 25 [8.4.4 LdCom\\_CopyRxData](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [8.4.5 LdCom\\_TpRxIndication](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . 26 [8.4.6 LdCom\\_RxIndication](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27 [8.4.7 LdCom\\_TxConfirmation](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . 27 [8.4.8 LdCom\\_TriggerTransmit](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [8.5 Scheduled functions](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.6 Expected interfaces](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.6.1 Mandatory interfaces](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . 28 [8.6.2 Optional interfaces](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.6.3 Configurable interfaces](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . 29 [8.6.3.1 LdComCbkCopyTxData](#page-28-2) . . . . . . . . . . . . . . . . . 29 [8.6.3.2 LdComCbkTpTxConfirmation](#page-29-0) . . . . . . . . . . . . . . 30 [8.6.3.3 LdComCbkStartOfReception](#page-30-0) . . . . . . . . . . . . . . 31 [8.6.3.4 LdComCbkCopyRxData](#page-31-0) . . . . . . . . . . . . . . . . . 32 [8.6.3.5 LdComCbkTpRxIndication](#page-31-1) . . . . . . . . . . . . . . . . 32 [8.6.3.6 LdComCbkRxIndication](#page-32-0) . . . . . . . . . . . . . . . . . 33 [8.6.3.7 LdComCbkTriggerTransmit](#page-32-1) . . . . . . . . . . . . . . . 33 [8.6.3.8 LdComCbkTxConfirmation](#page-33-0) . . . . . . . . . . . . . . . . 34

[8.7 Service Interfaces](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[9.1 Transmission](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [9.1.1 TP-API](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [9.1.2 IF-API](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.1.3 TriggerTransmit](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.2 Reception](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [9.2.1 TP-API](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [9.2.2 IF-API](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38

[9 Sequence diagrams](#page-35-0) 36

[10 Configuration specification](#page-38-0) 39

5 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

[10.1 How to read this chapter](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [10.2 Containers and configuration parameters](#page-38-2) . . . . . . . . . . . . . . . . . . 39 [10.2.1 LdCom](#page-38-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [10.2.2 LdComConfig](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.2.3 LdComGeneral](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.2.4 LdComIPdu](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.2.5 LdComUserModule](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.2.6 LdComUserUriDefSet](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50 [10.2.7 LdComUserModuleCnf](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . 50 [10.2.8 LdComUserCallback](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.2.9 LdComUserIPdu](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 53

[10.3 Published Information](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55

[A Not applicable requirements](#page-55-0) 56

[B Change history of AUTOSAR traceable items](#page-56-0) 57

[lease R22-11](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57

[lease R23-11](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [B.2.1 Added Specification Items in R23-11](#page-56-3) . . . . . . . . . . . . . . . 57 [B.2.2 Changed Specification Items in R23-11](#page-56-4) . . . . . . . . . . . . . 57 [B.2.3 Deleted Specification Items in R23-11](#page-56-5) . . . . . . . . . . . . . . 57

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-56-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-56-2)

6 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-6-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module LdCom.

SwCluC\_LdComProxy)

wareArchitecture].

Main Features:

This specification describes the functionality, API and the configuration for the AU-

Within the AUTOSAR Layered Architecture the AUTOSAR LdCom module is placed between RTE / SwCluC\_LdComProxy and the PDU Router, see [\[1,](#page-8-2) EXP LayeredSoft-

The AUTOSAR LdCom module provides an alternative Interaction Layer Mechanism. By focusing on spontaneous, non-cyclic communication without serializing, filtering and conversion an efficient implementation of the module without local buffers is achieved.

• Provision of signal oriented data interface for its users (the RTE,

7 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

• Provision of received signals to its users (RTE, SwCluC\_LdComProxy)

• Support of large and dynamic length data types

• Provision of PDU oriented data interface towards PduR

• Support of IF- and TP-based communication

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

DEM Diagnostic Event Manager DET Default Error Tracer

**Abbreviation / Acronym: Description:**

ule that are not included in the [\[2,](#page-8-3) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the LdCom mod-

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

8 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-8-0"></span>**3 Related documentation**

General], which is also valid for LdCom.

quired specification for LdCom.

<span id="page-8-3"></span>[2] Glossary

<span id="page-8-2"></span>[1] Layered Software Architecture

AUTOSAR\_FO\_TR\_Glossary

<span id="page-8-5"></span>[4] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-8-7"></span>[6] Specification of PDU Router

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-8-10"></span>[9] Requirements on Communication AUTOSAR\_CP\_SRS\_COM

<span id="page-8-12"></span>[11] Specification of ECU Configuration

<span id="page-8-11"></span>[10] System Template

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-8-9"></span>[8] General Requirements on Basic Software Modules

<span id="page-8-8"></span>[7] Specification of Default Error Tracer

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-8-4"></span>[3] General Specification of Basic Software Modules

<span id="page-8-6"></span>[5] Specification of Software Cluster Connection module AUTOSAR\_CP\_SWS\_SoftwareClusterConnection

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-8-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-9-0"></span>**4 Constraints and assumptions**

Large data COM supports communication of linear opaque byte wise data in a very resource-saving way. It does so by skipping all functionality not required for event

Large data COM does not apply any changes like for instance endianness conversion

10 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

• The Signal is of type byte array with either fixed or dynamic length

• Transmission mode is either triggered or triggered without repetition

<span id="page-9-1"></span>**4.1 Limitations**

to the data it transports.

based non-cyclic communication.

• No update bit is used

• No Rx/Tx Filtering

• No TP Fan-out

No restrictions.

• No Signal Invalidation

Prerequisites for usage of Efficient COM:

• No minimum delay time is used

• No timeout supervision is used

• No byte order conversion is used

<span id="page-9-2"></span>**4.2 Applicability to car domains**

• PDU contains only 1 Signal and no ISignalGroup

• Transmission mode selection is not used

<span id="page-10-0"></span>**5 Dependencies to other modules**

For RTE the AUTOSAR LdCom module is an additional mean to send and receive signals. In AUTOSAR, the RTE is the higher layer above the LdCom module. For

For SwCluC the AUTOSAR LdCom module is also an additional mean to send and receive signals. In AUTOSAR, the SwCluC\_LdComProxy (LowProxy) is the higher layer (in the HOST Software Cluster) above the LdCom module responsible for dispatching the Callback invocations from the LdCom towards the Application Software Clusters.

The AUTOSAR LdCom module uses both sets of PDU Router's upper layer module APIs. That is the APIs for upper layer modules that use TP and the APIs for upper layer modules that do not use TP. This is necessary since the LdCom module forwards

The following summarizes the functionality of the AUTOSAR LdCom module needs

• Sending interface for outgoing I-PDUs including the confirmation if an I-PDU has

• Trigger interface to enable the PDU router to cause a transmission from the AU-

The DET provides services to store development errors (for further information, see

11 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

I-PDUs either unfragmented via simple L-PDUs or fragmented via TP.

<span id="page-10-1"></span>**5.1 LdCom Users**

further information, see [\[4,](#page-8-5) SWS RTE].

For further information, see [\[5\]](#page-8-6).

from the underlying layer PDU Router:

• Indication of incoming I-PDUs

TOSAR LdCom module

<span id="page-10-5"></span>**5.3 Default Error Tracer (DET)**

[\[7\]](#page-8-8)).

been sent by the communication controller

• Data forwarding for TP communication

For further information, see [\[6,](#page-8-7) SWS PDURouter].

<span id="page-10-4"></span>**5.2 PDU Router**

<span id="page-10-2"></span>**5.1.1 RTE**

<span id="page-10-3"></span>**5.1.2 SwCluC**

<span id="page-11-1"></span>**[SWS\_LdCom\_00050]** dThe LdCom implementation shall include Det.h if [LdComDe-](#page-40-1)

12 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-11-0"></span>**5.4 File structure**

[vErrorDetect](#page-40-1) is enabled.c*[\(SRS\\_BSW\\_00350\)](#page-12-1)*

[\[SWS\\_LDCOM\\_00024\]](#page-21-2) [\[SWS\\_LdCom\\_00045\]](#page-21-3)

[\[SWS\\_LDCOM\\_00022\]](#page-20-2) [\[SWS\\_LdCom\\_00007\]](#page-14-4)

[\[SWS\\_LDCOM\\_00020\]](#page-19-6) [\[SWS\\_LDCOM\\_00035\]](#page-28-3)

[\[SWS\\_LDCOM\\_00022\]](#page-20-2) [\[SWS\\_LDCOM\\_00052\]](#page-19-5)

[\[SWS\\_LDCOM\\_00024\]](#page-21-2) [\[SWS\\_LdCom\\_00045\]](#page-21-3)

[\[SWS\\_LDCOM\\_91008\]](#page-33-1) [\[SWS\\_LdCom\\_00061\]](#page-16-2)

[\[SWS\\_LdCom\\_00058\]](#page-15-1) [\[SWS\\_LdCom\\_00061\]](#page-16-2)

[\[SWS\\_LdCom\\_00008\]](#page-14-5)

[\[SWS\\_LDCOM\\_00023\]](#page-20-3)

[\[SWS\\_LDCOM\\_00022\]](#page-20-2)

[\[SWS\\_LdCom\\_00050\]](#page-11-1)

[\[SWS\\_LDCOM\\_00022\]](#page-20-2)

[\[SWS\\_LDCOM\\_00052\]](#page-19-5)

[\[SWS\\_LDCOM\\_00022\]](#page-20-2)

[\[SWS\\_LDCOM\\_00022\]](#page-20-2)

[\[SWS\\_LDCOM\\_00052\]](#page-19-5)

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-17"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-12-2"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-12-15"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-12-11"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-12-1"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-12-13"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-12-7"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from

<span id="page-12-12"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-12-16"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-12-14"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-12-8"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-12-4"></span>**[SRS\_Com\_02044]** AUTOSAR COM and LargeDataCOM

function

implementation

they require

post-build configuration

function to read out the version information of a dedicated module

configuration structure as single

shall provide a transmit confirmation

<span id="page-12-3"></span>**[SRS\_Com\_02108]** Support of Large Data COM [\[SWS\\_LDCOM\\_00035\]](#page-28-3) [\[SWS\\_LdCom\\_00057\]](#page-14-6)

5

13 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-12-6"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-12-9"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

The following tables reference the requirements specified in [\[8\]](#page-8-9) and [\[9\]](#page-8-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

version and identification information

<span id="page-12-10"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_LDCOM\\_00052\]](#page-19-5)

<span id="page-12-5"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_LdCom\\_00018\]](#page-18-5)

Modules shall allow the enabling/ disabling of detection and reporting of

implemented by AUTOSAR Basic Software Modules shall be void

specifications shall specify at least in the description which other modules

multiple sets of parameters after code has been loaded and started

development errors.

[\[SWS\\_LDCOM\\_00027\]](#page-22-2) [\[SWS\\_LDCOM\\_00028\]](#page-23-1) [\[SWS\\_LDCOM\\_00029\]](#page-24-1) [\[SWS\\_LDCOM\\_00030\]](#page-25-2) [\[SWS\\_LDCOM\\_00031\]](#page-25-3) [\[SWS\\_LDCOM\\_00035\]](#page-28-3) [\[SWS\\_LDCOM\\_91001\]](#page-28-4) [\[SWS\\_LDCOM\\_91002\]](#page-29-1) [\[SWS\\_LDCOM\\_91003\]](#page-30-1) [\[SWS\\_LDCOM\\_91004\]](#page-31-2) [\[SWS\\_LDCOM\\_91005\]](#page-31-3) [\[SWS\\_LdCom\\_00012\]](#page-16-3) [\[SWS\\_LdCom\\_00048\]](#page-22-3) [\[SWS\\_LdCom\\_00049\]](#page-22-4) [\[SWS\\_LdCom\\_00063\]](#page-16-4) [\[SWS\\_LdCom\\_00065\]](#page-17-4) [\[SWS\\_LdCom\\_00066\]](#page-17-5) [\[SWS\\_LdCom\\_00067\]](#page-17-6)

[\[SWS\\_LDCOM\\_00026\]](#page-21-4) [\[SWS\\_LDCOM\\_00032\]](#page-26-2) [\[SWS\\_LDCOM\\_00035\]](#page-28-3) [\[SWS\\_LDCOM\\_00056\]](#page-26-3) [\[SWS\\_LDCOM\\_91006\]](#page-32-2) [\[SWS\\_LdCom\\_00010\]](#page-16-5) [\[SWS\\_LdCom\\_00054\]](#page-22-5) [\[SWS\\_LdCom\\_00055\]](#page-22-6) [\[SWS\\_LdCom\\_00061\]](#page-16-2) [\[SWS\\_LdCom\\_00064\]](#page-17-7)

[\[SWS\\_LDCOM\\_00033\]](#page-27-4) [\[SWS\\_LDCOM\\_91007\]](#page-32-3) [\[SWS\\_LdCom\\_00047\]](#page-27-5) [\[SWS\\_LdCom\\_00060\]](#page-16-6)

[\[SWS\\_LDCOM\\_91001\]](#page-28-4) [\[SWS\\_LDCOM\\_91002\]](#page-29-1) [\[SWS\\_LDCOM\\_91003\]](#page-30-1) [\[SWS\\_LDCOM\\_91004\]](#page-31-2) [\[SWS\\_LDCOM\\_91005\]](#page-31-3) [\[SWS\\_LDCOM\\_91006\]](#page-32-2) [\[SWS\\_LDCOM\\_91007\]](#page-32-3) [\[SWS\\_LDCOM\\_91008\]](#page-33-1) [\[SWS\\_LdCom\\_00057\]](#page-14-6) [\[SWS\\_LdCom\\_00058\]](#page-15-1) [\[SWS\\_LdCom\\_00060\]](#page-16-6) [\[SWS\\_LdCom\\_00061\]](#page-16-2) [\[SWS\\_LdCom\\_00063\]](#page-16-4) [\[SWS\\_LdCom\\_00064\]](#page-17-7) [\[SWS\\_LdCom\\_00065\]](#page-17-4) [\[SWS\\_LdCom\\_00066\]](#page-17-5)

[\[SWS\\_LdCom\\_CONSTR\\_00009\]](#page-53-0) [\[SWS\\_LdCom\\_CONSTR\\_00010\]](#page-54-1) [\[SWS\\_LdCom\\_CONSTR\\_00011\]](#page-54-2)

[\[SWS\\_LdCom\\_00067\]](#page-17-6)

[\[SWS\\_LDCOM\\_91006\]](#page-32-2)

**Table 6.1: RequirementsTracing**

14 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

[\[SWS\\_LdCom\\_CONSTR\\_00001\]](#page-15-2) [\[SWS\\_LdCom\\_CONSTR\\_00002\]](#page-15-3) [\[SWS\\_LdCom\\_CONSTR\\_00003\]](#page-16-7) [\[SWS\\_LdCom\\_CONSTR\\_00004\]](#page-16-8) [\[SWS\\_LdCom\\_CONSTR\\_00005\]](#page-16-9) [\[SWS\\_LdCom\\_CONSTR\\_00006\]](#page-17-8) [\[SWS\\_LdCom\\_CONSTR\\_00007\]](#page-17-9) [\[SWS\\_LdCom\\_CONSTR\\_00008\]](#page-17-10) [\[SWS\\_LdCom\\_CONSTR\\_00009\]](#page-53-0) [\[SWS\\_LdCom\\_CONSTR\\_00010\]](#page-54-1) [\[SWS\\_LdCom\\_CONSTR\\_00011\]](#page-54-2)

4

**Requirement Description Satisfied by**

Interface-like communication

shall support independent

Transmission Triggered by lower layer

development of CP Software Clusters

Transport Protocol-like communication

<span id="page-13-3"></span>**[SRS\_Com\_02109]** Large Data COM shall support

<span id="page-13-1"></span>**[SRS\_Com\_02110]** Large Data COM shall support

<span id="page-13-2"></span>**[SRS\_Com\_02111]** Large Data COM shall support

<span id="page-13-0"></span>**[SRS\_Com\_02114]** AUTOSAR COM and LargeDataCOM

<span id="page-13-4"></span>**[SRS\_Rte\_00246]** Support of Efficient COM for large data

<span id="page-14-0"></span>**7 Functional specification**

Com\_Init shall initialize all internal data.c*[\(SRS\\_BSW\\_00101\)](#page-12-2)*

call all de-initialization shall take place.c*[\(SRS\\_BSW\\_00101\)](#page-12-2)*

<span id="page-14-4"></span>**[SWS\_LdCom\_00007]** dThe AUTOSAR LdCom module's initialization function Ld-

<span id="page-14-5"></span>**[SWS\_LdCom\_00008]** dThe AUTOSAR LdCom module shall provide the API function LdCom\_DeInit for de-initialization of the AUTOSAR LdCom module. Inside this function

<span id="page-14-6"></span>**[SWS\_LdCom\_00057]** dWhen called by its users (e.g. RTE, SwCluC LdCom Proxy), LdCom shall use the Signal Id ("id" parameter in the call) as LdComHandleId (ECUC\_LdCom\_00005), to look-up the correct LdComIPdu in the LdCom configuration. Using the LdComPduRef configuration parameter (ECUC\_LdCom\_00010) the corresponding PDU Id in the PduR'S configuration shall be derived. This PDU Id shall then be used when forwarding the call towards the PduR.c*[\(SRS\\_Com\\_02108,](#page-12-3) [SRS\\_-](#page-13-0)*

See [Table](#page-14-7) [7.1:](#page-14-7) API to Parameter mapping for a mapping of API names used in this document to the ECUC Parameter containing the actual name configured for this API per signal. The LdCom user callback handle Id (LdComUserCbkHandleId) parameter

<LdComUser\_LdComCbkCopyTxData> {DRAFT} LdComUserCallbackName with LdComUserCallbackType

<LdComUser\_LdComCbkTpTxConfirmation>{DRAFT} LdComUserCallbackName with LdComUserCallbackType

<LdComUser\_LdComCbkRxIndication>{DRAFT} LdComUserCallbackName with LdComUserCallbackType

<LdComUser\_LdComCbkStartOfReception>{DRAFT} LdComUserCallbackName with LdComUserCallbackType

5

15 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

set to LDCOM\_

set to LDCOM\_

set to LDCOM\_

set to LDCOM\_

TP\_COPY\_TX\_DATA {DRAFT}

TP\_COPY\_TX\_CONFIRMATION{DRAFT}

TP\_COPY\_RX\_INDICATION{DRAFT}

RX\_START\_OF\_RECEPTION {DRAFT}

<span id="page-14-1"></span>**7.1 Initialization**

<span id="page-14-2"></span>**7.2 De-initialization**

<span id="page-14-3"></span>**7.3 Overall**

*[Com\\_02114\)](#page-13-0)*

identifies the corresponding Signal/PDU.

<span id="page-14-7"></span>API-Name ECUC Parameter

4

set to LDCOM\_

set to LDCOM\_

set to LDCOM\_

set to LDCOM\_

TP\_COPY\_RX\_DATA {DRAFT}

TX\_CONFIRMATION{DRAFT}

TP\_COPY\_RX\_INDICATION {DRAFT}

TP\_COPY\_TX\_TRIGGER\_TRANSMIT {DRAFT}

<LdComUser\_LdComCbkCopyRxData>{DRAFT} LdComUserCallbackName with LdComUserCallbackType

<LdComUser\_LdComCbkTpRxIndication>{DRAFT} LdComUserCallbackName with LdComUserCallbackType

<LdComUser\_LdComCbkTriggerTransmit>{DRAFT} LdComUserCallbackName with LdComUserCallbackType

<LdComUser\_LdComCbkTxConfirmation>{DRAFT} LdComUserCallbackName with LdComUserCallbackType

**Table 7.1: API to Parameter mapping**

<span id="page-15-1"></span>**[SWS\_LdCom\_00058]**{DRAFT} dWhen called by its users (e.g. RTE, SwCluC LdCom Proxy), LdCom shall use the Signal Id ("id" parameter in the call) as LdComHandleId (ECUC\_LdCom\_00005) to look-up the correct LdComIPdu in the LdCom configuration. Using the LdComPduRef configuration parameter (ECUC\_LdCom\_00010) the corresponding PDU Id in the PduR'S configuration shall be derived. This PDU Id shall then be used when forwarding the call towards the PduR.c*[\(SRS\\_Com\\_02108,](#page-12-3) [SRS\\_-](#page-13-0)*

Even if the concept of LdCom user provides a lot of flexibility to support access by multiple users including their notifications some limitations needs to be considered.

In general, multiple writers can cause race conditions if the writers are not coordinated. In addition, neither the behavior of TriggerTransmit interfacing nor the TP interfacing

<span id="page-15-2"></span>**[SWS\_LdCom\_CONSTR\_00001]**{DRAFT} dSent IPdus shall be owned by at most one

Nevertheless, reading an IPdu by several LdCom Users in the same or different Software Clusters is possible but the partititon assignment of the IPdus needs to be re-

<span id="page-15-3"></span>**[SWS\_LdCom\_CONSTR\_00002]**{DRAFT} dAll LdCom users registering notifications for IPdus shall reside on the EcucPartition on which the LdCom module handles the

Transmission is initiated by the LdCom user (e.g. RTE, SwCluC\_LdComProxy) by invoking LdCom\_Transmit or PduR (TriggerTransmit) but not by LdCom on its own.

16 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

does support notification towards multiple users for the same IPdu.

API-Name ECUC Parameter

*[Com\\_02114\)](#page-13-0)*

spected.

LdCom user.c*[\(SRS\\_Com\\_02114\)](#page-13-0)*

related IPdu.c*[\(SRS\\_Com\\_02114\)](#page-13-0)*

<span id="page-15-0"></span>**7.4 Transmission**

<span id="page-16-5"></span>**[SWS\_LdCom\_00010]** dWhen LdCom\_Transmit is invoked, LdCom shall invoke PduR\_LdComTransmit by replacing the Signal Id by the according PDU Id.c*[\(SRS\\_-](#page-13-1)*

<span id="page-16-6"></span>**[SWS\_LdCom\_00060]**{DRAFT} dWhen LdCom\_TriggerTransmit is invoked, LdCom shall use the passed PDU Id as Handle Id (LdComHandleId ECUC\_LdCom\_00005) to derive the corresponding <LdComUser\_LdComCbkTriggerTransmit> user notification callback and call it with the according LdCom user callback handle Id.c*[\(SRS\\_Com\\_-](#page-13-2)*

<span id="page-16-7"></span>**[SWS\_LdCom\_CONSTR\_00003]**{DRAFT} dOnly a single LdCom user can be notified

<span id="page-16-2"></span>**[SWS\_LdCom\_00061]**{DRAFT} dWhen LdCom\_TxConfirmation is invoked, LdCom shall use the passed PDU Id as Handle Id (LdComHandleId ECUC\_LdCom\_00005) to derive the corresponding <LdComUser\_LdComCbkTxConfirmation> user notification callback and call it with the according LdCom user callback handle Id.c*[\(SRS\\_Com\\_-](#page-12-4)*

<span id="page-16-8"></span>**[SWS\_LdCom\_CONSTR\_00004]**{DRAFT} dOnly a single LdCom user can be notified

<span id="page-16-3"></span>**[SWS\_LdCom\_00012]** dLdCom shall pass invocations of LdCom\_Transmit to PduR\_LdComTransmit by replacing the Signal Id by the according PDU Id.c*[\(SRS\\_-](#page-13-3)*

<span id="page-16-4"></span>**[SWS\_LdCom\_00063]**{DRAFT} dWhen LdCom\_CopyTxData and Ld-Com\_TpTxConfirmation are invoked, LdCom shall use the passed PDU Id as Handle Id (LdComHandleId ECUC\_LdCom\_00005) to derive the corresponding <Ld-ComUser\_LdComCbkCopyTxData> or <LdComUser\_LdComCbkTpTxConfir-mation> user notification callback and call it with the according LdCom user callback handle

<span id="page-16-9"></span>**[SWS\_LdCom\_CONSTR\_00005]**{DRAFT} dOnly a single LdCom user can be notified with <LdComUser\_LdComCbkCopyTxData> or <LdCo-

17 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

with <LdComUser\_LdComCbkTriggerTransmit>.c*[\(SRS\\_Com\\_02114\)](#page-13-0)*

*[02044,](#page-12-4) [SRS\\_Com\\_02108,](#page-12-3) [SRS\\_Com\\_02110,](#page-13-1) [SRS\\_Com\\_02114\)](#page-13-0)*

with <LdComUser\_LdComCbkTriggerTransmit>.c*[\(SRS\\_Com\\_02114\)](#page-13-0)*

<span id="page-16-0"></span>**7.4.1 IF**

*[Com\\_02110\)](#page-13-1)*

<span id="page-16-1"></span>**7.4.2 TP**

*[Com\\_02109\)](#page-13-3)*

Id.c*[\(SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114\)](#page-13-0)*

mUser\_LdComCbkTpTxConfirmation>.c*[\(SRS\\_Com\\_02114\)](#page-13-0)*

*[02111,](#page-13-2) [SRS\\_Com\\_02114\)](#page-13-0)*

<span id="page-17-7"></span>**[SWS\_LdCom\_00064]**{DRAFT} dWhen LdCom\_RxIndication is invoked, LdCom shall use the passed PDU Id as Handle Id (LdComHandleId ECUC\_LdCom\_00005) to derive the corresponding <LdComUser\_LdComCbkRxIndication> user notification callbacks and call them with the according LdCom user callback handle Id.c*[\(SRS\\_Com\\_-](#page-13-1)*

<span id="page-17-4"></span>**[SWS\_LdCom\_00065]**{DRAFT} dWhen LdCom\_StartOfReception is invoked, LdCom shall use the passed PDU Id as Handle Id (LdComHandleId ECUC\_LdCom\_00005) to derive the corresponding <LdComUser\_LdComCbkStartOfReception> user notification callback and call it with the according LdCom user callback handle Id.c*[\(SRS\\_-](#page-13-3)*

<span id="page-17-8"></span>**[SWS\_LdCom\_CONSTR\_00006]**{DRAFT} dOnly a single LdCom user can be notified

<span id="page-17-5"></span>**[SWS\_LdCom\_00066]**{DRAFT} dWhen LdCom\_CopyRxData is invoked, LdCom shall use the passed PDU Id as Handle Id (LdComHandleId ECUC\_LdCom\_00005) to derive the corresponding <LdComUser\_LdComCbkCopyRxData> user notification callback and call it with the according LdCom user callback handle Id.c*[\(SRS\\_Com\\_02109,](#page-13-3)*

<span id="page-17-9"></span>**[SWS\_LdCom\_CONSTR\_00007]**{DRAFT} dOnly a single LdCom user can be notified

<span id="page-17-6"></span>**[SWS\_LdCom\_00067]**{DRAFT} dWhen LdCom\_TpRxIndication is invoked, LdCom shall use the passed PDU Id as Handle Id (LdComHandleId ECUC\_LdCom\_00005) to derive the corresponding <LdComUser\_LdComTpRxIndication> user notification callback and call it with the according LdCom user callback handle Id.c*[\(SRS\\_Com\\_02109,](#page-13-3)*

<span id="page-17-10"></span>**[SWS\_LdCom\_CONSTR\_00008]**{DRAFT} dOnly a single LdCom user can be notified

Section "Error Handling" of the document [\[3\]](#page-8-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

18 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

with <LdComUser\_LdComCbkStartOfReception>.c*[\(SRS\\_Com\\_02114\)](#page-13-0)*

with <LdComUser\_LdComCbkCopyRxData>.c*[\(SRS\\_Com\\_02114\)](#page-13-0)*

with <LdComUser\_LdComTpRxIndication>.c*[\(SRS\\_Com\\_02114\)](#page-13-0)*

<span id="page-17-0"></span>**7.5 Reception**

*[02110,](#page-13-1) [SRS\\_Com\\_02114\)](#page-13-0)*

*[Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114\)](#page-13-0)*

*[SRS\\_Com\\_02114\)](#page-13-0)*

*[SRS\\_Com\\_02114\)](#page-13-0)*

BSW modules.

<span id="page-17-3"></span>**7.6 Error Classification**

<span id="page-17-1"></span>**7.5.1 IF**

<span id="page-17-2"></span>**7.5.2 TP**

Based on this foundation, the following section specifies particular errors arranged in

LDCOM\_E\_UNINIT 0x02

LDCOM\_E\_PARAM\_POINTER 0x03

**Table 7.2: Development Error Types**

19 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

Type of error Related error code Value [hex]

API service called with wrong PDU-ID LDCOM\_E\_INVALID\_PDU\_SDU\_ID 0x04 API service called with wrong Signal-ID LDCOM\_E\_INVALID\_SIGNAL\_ID 0x05 Invalid configuration set selection LDCOM\_E\_INIT\_FAILED 0x06

the respective subsections below.

<span id="page-18-0"></span>**7.6.1 Development Errors**

<span id="page-18-5"></span>**[SWS\_LdCom\_00018]** d

Error code if any other API service, except LdCom\_GetVersionInfo is called before the AUTOSAR LdCom module was initialized with LdCom\_Init or after a call to LdCom\_Deinit

API service called with a NULL pointer. In case of this error, the API service shall return immediately without any further action, except for reporting this

development error.

c*[\(SRS\\_BSW\\_00337\)](#page-12-5)*

<span id="page-18-1"></span>**7.6.2 Runtime Errors**

<span id="page-18-2"></span>**7.6.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-18-3"></span>**7.6.4 Production Errors**

There are no production errors.

<span id="page-18-4"></span>**7.6.5 Extended Production Errors**

There are no extended production errors.

<span id="page-19-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

implementation specific *Type* –

This is a list of functions provided for upper layer modules.

<span id="page-19-6"></span>**[SWS\_LDCOM\_00020] Definition of imported datatypes of module LdCom** d

ComStack\_Types.h BufReq\_ReturnType ComStack\_Types.h CbkHandleIdType (draft)

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_VersionInfoType

<span id="page-19-5"></span>**[SWS\_LDCOM\_00052] Definition of datatype LdCom\_ConfigType** d

<span id="page-19-7"></span>specific

c*[\(SRS\\_BSW\\_00400,](#page-12-7) [SRS\\_BSW\\_00438,](#page-12-8) [SRS\\_BSW\\_00404,](#page-12-9) [SRS\\_BSW\\_00305\)](#page-12-10)*

Note: All functions in this chapter requires previous initialization (LdCom\_Init), except

20 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

*Description* This type contains the implementation-specific post build configuration structure.

*Comment* The contents of the initialization data structure are implementation

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

<span id="page-19-1"></span>**8.1 Imported types**

ComStack\_Types

c*[\(SRS\\_BSW\\_00384\)](#page-12-6)*

<span id="page-19-2"></span>**8.2 Type definitions**

<span id="page-19-3"></span>**8.2.1 LdCom\_ConfigType**

*Kind* Structure

*Available via* LdCom.h

the following ones:

• LdCom\_Init

<span id="page-19-4"></span>**8.3 Function definitions**

*Elements*

*Name* LdCom\_ConfigType

• LdCom\_GetVersionInfo

*Service Name* LdCom\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LdCom.h

<span id="page-20-1"></span>**8.3.2 LdCom\_DeInit**

*Service Name* LdCom\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LdCom.h

c*[\(SRS\\_BSW\\_00336\)](#page-12-15)*

*Syntax* void LdCom\_DeInit (

void )

*[SRS\\_BSW\\_00358,](#page-12-13) [SRS\\_BSW\\_00414\)](#page-12-14)*

*Syntax* void LdCom\_Init (

)

<span id="page-20-2"></span>**[SWS\_LDCOM\_00022] Definition of API function LdCom\_Init** d

module for the further processing.

<span id="page-20-3"></span>**[SWS\_LDCOM\_00023] Definition of API function LdCom\_DeInit** d

[const LdCom\\_ConfigType\\*](#page-19-7) config

*Parameters (in)* config Pointer to the AUTOSAR LdCom module's configuration data.

*Description* This service initializes internal and external interfaces and variables of the AUTOSAR LdCom

c*[\(SRS\\_BSW\\_00344,](#page-12-11) [SRS\\_BSW\\_00404,](#page-12-9) [SRS\\_BSW\\_00405,](#page-12-12) [SRS\\_BSW\\_00101,](#page-12-2)*

*Description* With a call to LdCom\_DeInit the AUTOSAR LdCom module is put into an not initialized state.

21 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-20-0"></span>**8.3.1 LdCom\_Init**

<span id="page-21-0"></span>**8.3.3 LdCom\_GetVersionInfo**

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

<span id="page-21-1"></span>**8.3.4 LdCom\_Transmit**

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* LdCom.h

c*[\(SRS\\_Com\\_02110\)](#page-13-1)*

*Sync/Async* Synchronous

*Service Name* LdCom\_Transmit

*Available via* LdCom.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* LdCom\_GetVersionInfo

*Syntax* void LdCom\_GetVersionInfo (

*Description* Returns the version information of this module.

*Syntax* Std\_ReturnType LdCom\_Transmit (

)

*Description* Requests transmission of a signal.

PduIdType Id,

*Reentrancy* Reentrant for different Ids. Non reentrant for the same Id.

ComVersionInfoAPI.c*[\(SRS\\_BSW\\_00407,](#page-12-16) [SRS\\_BSW\\_00003\)](#page-12-17)*

<span id="page-21-4"></span>**[SWS\_LDCOM\_00026] Definition of API function LdCom\_Transmit** d

const PduInfoType\* InfoPtr

*Parameters (in)* Id Identifier of the signal to be transmitted.

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

22 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

)

c*[\(SRS\\_BSW\\_00407,](#page-12-16) [SRS\\_BSW\\_00003\)](#page-12-17)*

<span id="page-21-2"></span>**[SWS\_LDCOM\_00024] Definition of API function LdCom\_GetVersionInfo** d

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

<span id="page-21-3"></span>**[SWS\_LdCom\_00045]** dThe API LdCom\_GetVersionInfo shall be configured byLd-

InfoPtr Length of and pointer to the signal data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

Std\_VersionInfoType\* versioninfo

<span id="page-22-0"></span>**8.4 Callback notifications**

LDCOM\_TP.c*[\(SRS\\_Com\\_02109\)](#page-13-3)*

<span id="page-22-1"></span>**8.4.1 LdCom\_CopyTxData**

*Service ID [hex]* 0x43

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* LdCom\_CopyTxData

)

rectly.

This is a list of functions provided for other modules.

Type configured to LDCOM\_IF.c*[\(SRS\\_Com\\_02110\)](#page-13-1)*

Type configured to LDCOM\_IF.c*[\(SRS\\_Com\\_02110\)](#page-13-1)*

*Syntax* BufReq\_ReturnType LdCom\_CopyTxData ( PduIdType id,

> const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

*Parameters (in)* id Identification of the transmitted I-PDU.

<span id="page-22-3"></span>**[SWS\_LdCom\_00048]** dLdCom\_CopyTxData, LdCom\_TpTxConfirmation shall only be available if at least one LdComIPdu has LdComIPduDirection configured to LD-COM\_SEND and LdComApiType configured to LDCOM\_TP.c*[\(SRS\\_Com\\_02109\)](#page-13-3)*

<span id="page-22-4"></span>**[SWS\_LdCom\_00049]** dLdCom\_StartOfReception, LdCom\_CopyRxData, Ld-Com\_TpRxIndicationshall only be available if at least one LdComIPdu has LdComIPduDirection configured to LDCOM\_RECEIVE and LdComApiType configured to

<span id="page-22-5"></span>**[SWS\_LdCom\_00054]** dLdCom\_TxConfirmation shall only be available if at least one LdComIPdu has LdComIPduDirection configured to LDCOM\_SEND and LdComApi-

<span id="page-22-6"></span>**[SWS\_LdCom\_00055]** dLdCom\_RxIndication shall only be available if at least one Ld-ComIPdu has LdComIPduDirection configured to LDCOM\_RECEIVE and LdComApi-

Note: All functions in this chapter requires that the LdCom module is initialized cor-

<span id="page-22-2"></span>**[SWS\_LDCOM\_00027] Definition of callback function LdCom\_CopyTxData** d

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

5

23 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

4

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

*Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

<span id="page-23-1"></span>**[SWS\_LDCOM\_00028] Definition of callback function LdCom\_TpTxConfirmation**

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr.

*Parameters (inout)* None

*Available via* LdCom.h

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-23-0"></span>**8.4.2 LdCom\_TpTxConfirmation**

*Service Name* LdCom\_TpTxConfirmation

)

*Syntax* void LdCom\_TpTxConfirmation (

PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

c*[\(SRS\\_Com\\_02109\)](#page-13-3)*

d

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

5

24 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

to determine the size of the following CFs.

retransmit data after transmission problems.

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

4

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates

<span id="page-24-1"></span>**[SWS\_LDCOM\_00029] Definition of callback function LdCom\_StartOfReception**

id Identification of the I-PDU.

TpSduLength Total length of the N-SDU to be received.

protocol module.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

25 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

info Pointer to a PduInfoType structure containing the payload data

shall be indicated by bufferSizePtr.

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

aborted. bufferSizePtr remains unchanged.

(without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

will be used to compute the Block Size (BS) in the transport

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

whether the transmission was successful or not.

*Return value* None

*Available via* LdCom.h

<span id="page-24-0"></span>**8.4.3 LdCom\_StartOfReception**

*Service Name* LdCom\_StartOfReception

)

*Service ID [hex]* 0x46

*Parameters (inout)* None

*Available via* LdCom.h

c*[\(SRS\\_Com\\_02109\)](#page-13-3)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* BufReq\_ReturnType LdCom\_StartOfReception ( PduIdType id,

Length equal to 0.

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

c*[\(SRS\\_Com\\_02109\)](#page-13-3)*

d

<span id="page-25-0"></span>**8.4.4 LdCom\_CopyRxData**

*Service ID [hex]* 0x44

*Parameters (inout)* None

*Available via* LdCom.h

<span id="page-25-1"></span>**8.4.5 LdCom\_TpRxIndication**

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LdCom.h

c*[\(SRS\\_Com\\_02109\)](#page-13-3)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* LdCom\_TpRxIndication

*Syntax* void LdCom\_TpRxIndication (

)

PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

transmission was successful or not.

c*[\(SRS\\_Com\\_02109\)](#page-13-3)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* LdCom\_CopyRxData

)

*Syntax* BufReq\_ReturnType LdCom\_CopyRxData ( PduIdType id,

> const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Parameters (in)* id Identification of the received I-PDU.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

<span id="page-25-3"></span>**[SWS\_LDCOM\_00031] Definition of callback function LdCom\_TpRxIndication** d

<span id="page-25-2"></span>**[SWS\_LDCOM\_00030] Definition of callback function LdCom\_CopyRxData** d

info Provides the source buffer (SduDataPtr) and the number of bytes

layer. Each call to this function provides the next part of the I-PDU data. The size of the

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

PDU failed.

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

26 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

<span id="page-26-0"></span>**8.4.6 LdCom\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LdCom.h

<span id="page-26-1"></span>**8.4.7 LdCom\_TxConfirmation**

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LdCom.h

c*[\(SRS\\_Com\\_02110\)](#page-13-1)*

*Sync/Async* Synchronous

*Service Name* LdCom\_TxConfirmation

*Syntax* void LdCom\_TxConfirmation (

)

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

c*[\(SRS\\_Com\\_02110\)](#page-13-1)*

*Sync/Async* Synchronous

*Service Name* LdCom\_RxIndication

*Syntax* void LdCom\_RxIndication (

)

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

<span id="page-26-3"></span>**[SWS\_LDCOM\_00056] Definition of callback function LdCom\_TxConfirmation** d

<span id="page-26-2"></span>**[SWS\_LDCOM\_00032] Definition of callback function LdCom\_RxIndication** d

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

27 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

<span id="page-27-0"></span>**8.4.8 LdCom\_TriggerTransmit**

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* LdCom.h

<span id="page-27-1"></span>**8.5 Scheduled functions**

<span id="page-27-2"></span>**8.6 Expected interfaces**

<span id="page-27-3"></span>**8.6.1 Mandatory interfaces**

c*[\(SRS\\_Com\\_02111\)](#page-13-2)*

None.

None.

*Sync/Async* Synchronous

*Service Name* LdCom\_TriggerTransmit

)

*Syntax* Std\_ReturnType LdCom\_TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

<span id="page-27-5"></span>**[SWS\_LdCom\_00047]** dLdCom\_TriggerTransmit shall only be available if at least one

28 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

LdComIPdu has LdComTxTriggerTransmit configured.c*[\(SRS\\_Com\\_02111\)](#page-13-2)*

In this chapter all interfaces required from other modules are listed.

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

<span id="page-27-4"></span>**[SWS\_LDCOM\_00033] Definition of callback function LdCom\_TriggerTransmit** d

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-28-3"></span>**[SWS\_LDCOM\_00035] Definition of optional interfaces in module LdCom** d

c*[\(SRS\\_BSW\\_00384,](#page-12-6) [SRS\\_Com\\_02108,](#page-12-3) [SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02110\)](#page-13-1)*

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

See [Table](#page-14-7) [7.1:](#page-14-7) API to Parameter mapping for the configuration of the actual API names.

<span id="page-28-4"></span>**[SWS\_LDCOM\_91001]**{DRAFT} **Definition of configurable interface <LdCom**

I-PDU

5

29 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

LdComUserCbkHandleId LdCom user callback handle Id corresponding to the transmitted

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

retry Will not be handled by LdCom and its upper layer.

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

CbkHandleIdType LdComUserCbkHandleId,

Det\_ReportError Det.h Service to report development errors. PduR\_LdComTransmit PduR\_LdCom.h Requests transmission of a PDU.

*API Function Header File Description*

<span id="page-28-0"></span>**8.6.2 Optional interfaces**

<span id="page-28-1"></span>**8.6.3 Configurable interfaces**

<span id="page-28-2"></span>**8.6.3.1 LdComCbkCopyTxData**

**User\_LdComCbkCopyTxData>** d

*Sync/Async* Synchronous

*Parameters (inout)* None

*Parameters (in)*

are not fixed because they are configurable.

*Service Name* <LdComUser\_LdComCbkCopyTxData> (draft)

)

*Syntax* BufReq\_ReturnType <LdComUser\_LdComCbkCopyTxData> (

const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

*Reentrancy* Non Reentrant for same LdComUserCbkHandleId, otherwise Reentrant

of the module.

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

to determine the size of the following CFs.

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

LdComUserCbkHandleId LdCom user callback handle Id corresponding to the transmitted

result E\_OK - transmission successful E\_NOT\_OK - transmission not

4 *Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr

**Tags:** atp.Status=draft *Available via* LdComUserHeaderInclude ([ECUC\_LdCom\_xxx04])

*Service Name* <LdComUser\_LdComCbkTpTxConfirmation> (draft) *Syntax* void <LdComUser\_LdComCbkTpTxConfirmation> (

**Tags:** atp.Status=draft *Available via* LdComUserHeaderInclude ([ECUC\_LdCom\_xxx04])

Std\_ReturnType result

*Reentrancy* Non Reentrant for same LdComUserCbkHandleId, otherwise Reentrant

c*[\(SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114\)](#page-13-0)*

<span id="page-29-0"></span>**8.6.3.2 LdComCbkTpTxConfirmation**

**User\_LdComCbkTpTxConfirmation>** d

)

c*[\(SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114\)](#page-13-0)*

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Parameters (in)*

*Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

<span id="page-29-1"></span>**[SWS\_LDCOM\_91002]**{DRAFT} **Definition of configurable interface <LdCom**

I-PDU

*Description* This function is called after a Signal has been transmitted via the TP-API on its network.

30 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

successful

CbkHandleIdType LdComUserCbkHandleId,

<span id="page-30-0"></span>**8.6.3.3 LdComCbkStartOfReception**

**User\_LdComCbkStartOfReception>** d

)

*Sync/Async* Synchronous

*Parameters (inout)* None

*Parameters (in)*

*Service Name* <LdComUser\_LdComCbkStartOfReception> (draft)

Length equal to 0. **Tags:** atp.Status=draft *Available via* LdComUserHeaderInclude ([ECUC\_LdCom\_xxx04])

c*[\(SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114\)](#page-13-0)*

<span id="page-30-1"></span>**[SWS\_LDCOM\_91003]**{DRAFT} **Definition of configurable interface <LdCom**

LdComUserCbkHandleId LdCom user callback handle Id corresponding to the I-PDU info Pointer to a PduInfoType structure containing the payload data

TpSduLength Total length of the N-SDU to be received.

protocol module.

shall be indicated by bufferSizePtr.

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

aborted. bufferSizePtr remains unchanged.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

31 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

(without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

will be used to compute the Block Size (BS) in the transport

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

*Syntax* BufReq\_ReturnType <LdComUser\_LdComCbkStartOfReception> ( CbkHandleIdType LdComUserCbkHandleId,

> const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

*Reentrancy* Non Reentrant for same LdComUserCbkHandleId, otherwise Reentrant

<span id="page-31-0"></span>**8.6.3.4 LdComCbkCopyRxData**

**User\_LdComCbkCopyRxData>** d

*Sync/Async* Synchronous

*Parameters (inout)* None

*Parameters (in)*

)

*Service Name* <LdComUser\_LdComCbkCopyRxData> (draft)

*Syntax* BufReq\_ReturnType <LdComUser\_LdComCbkCopyRxData> (

const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Reentrancy* Non Reentrant for same LdComUserCbkHandleId, otherwise Reentrant

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

**Tags:** atp.Status=draft *Available via* LdComUserHeaderInclude ([ECUC\_LdCom\_xxx04])

*Service Name* <LdComUser\_LdComCbkTpRxIndication> (draft) *Syntax* void <LdComUser\_LdComCbkTpRxIndication> (

Std\_ReturnType result

*Reentrancy* Non Reentrant for same LdComUserCbkHandleId, otherwise Reentrant

c*[\(SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114\)](#page-13-0)*

<span id="page-31-1"></span>**8.6.3.5 LdComCbkTpRxIndication**

**User\_LdComCbkTpRxIndication>** d

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Parameters (in)*

)

<span id="page-31-2"></span>**[SWS\_LDCOM\_91004]**{DRAFT} **Definition of configurable interface <LdCom**

I-PDU

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining data is written to the position indicated by bufferSizePtr.

<span id="page-31-3"></span>**[SWS\_LDCOM\_91005]**{DRAFT} **Definition of configurable interface <LdCom**

I-PDU

5

32 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

CbkHandleIdType LdComUserCbkHandleId,

result Result of the reception.

LdComUserCbkHandleId LdCom user callback handle Id corresponding to the received

layer. Each call to this function provides the next part of the I-PDU data. The size of the

LdComUserCbkHandleId LdCom user callback handle Id corresponding to the received

info Provides the source buffer (SduDataPtr) and the number of bytes

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

CbkHandleIdType LdComUserCbkHandleId,

4

<span id="page-32-2"></span>**[SWS\_LDCOM\_91006]**{DRAFT} **Definition of configurable interface <LdCom**

*Parameters (in)* LdComUserCbkHandleId LdCom user callback handle Id corresponding to received I-PDU

<span id="page-32-3"></span>**[SWS\_LDCOM\_91007]**{DRAFT} **Definition of configurable interface <LdCom**

5

33 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

CbkHandleIdType LdComUserCbkHandleId,

const PduInfoType\* PduInfoPtr

*Reentrancy* Non Reentrant for same LdComUserCbkHandleId, otherwise Reentrant

*Description* Indication of a received PDU from a lower layer communication interface module.

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

transmission was successful or not.

**Tags:** atp.Status=draft *Available via* LdComUserHeaderInclude ([ECUC\_LdCom\_xxx04])

*Service Name* <LdComUser\_LdComCbkRxIndication> (draft) *Syntax* void <LdComUser\_LdComCbkRxIndication> (

**Tags:** atp.Status=draft *Available via* LdComUserHeaderInclude ([ECUC\_LdCom\_xxx04])

c*[\(SRS\\_Rte\\_00246,](#page-13-4) [SRS\\_Com\\_02110,](#page-13-1) [SRS\\_Com\\_02114\)](#page-13-0)*

*Service Name* <LdComUser\_LdComCbkTriggerTransmit> (draft)

*Syntax* Std\_ReturnType <LdComUser\_LdComCbkTriggerTransmit> (

*Reentrancy* Non Reentrant for same LdComUserCbkHandleId, otherwise Reentrant

PduInfoType\* PduInfoPtr

CbkHandleIdType LdComUserCbkHandleId,

c*[\(SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114\)](#page-13-0)*

<span id="page-32-0"></span>**8.6.3.6 LdComCbkRxIndication**

**User\_LdComCbkRxIndication>** d

*Sync/Async* Asynchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

)

<span id="page-32-1"></span>**8.6.3.7 LdComCbkTriggerTransmit**

**User\_LdComCbkTriggerTransmit>** d

)

*Sync/Async* Synchronous

4

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

**Tags:** atp.Status=draft *Available via* LdComUserHeaderInclude ([ECUC\_LdCom\_xxx04])

*Service Name* <LdComUser\_LdComCbkTxConfirmation> (draft) *Syntax* void <LdComUser\_LdComCbkTxConfirmation> (

Std\_ReturnType result

failure to transmit a PDU. **Tags:** atp.Status=draft *Available via* LdComUserHeaderInclude ([ECUC\_LdCom\_xxx04])

*Reentrancy* Non Reentrant for same LdComUserCbkHandleId, otherwise Reentrant

c*[\(SRS\\_Com\\_02111,](#page-13-2) [SRS\\_Com\\_02114\)](#page-13-0)*

<span id="page-33-0"></span>**8.6.3.8 LdComCbkTxConfirmation**

**User\_LdComCbkTxConfirmation>** d

)

c*[\(SRS\\_Com\\_02044,](#page-12-4) [SRS\\_Com\\_02114\)](#page-13-0)*

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Parameters (in)*

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

<span id="page-33-1"></span>**[SWS\_LDCOM\_91008]**{DRAFT} **Definition of configurable interface <LdCom**

CbkHandleIdType LdComUserCbkHandleId,

*Parameters (in)*

*Parameters (inout)* None *Parameters (out)* None

LdComUserCbkHandleId LdCom user callback handle Id corresponding to the ID of the SDU that is requested to be transmitted

PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

LdComUserCbkHandleId LdCom user callback handle Id corresponding to the PDU that

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

has been transmitted

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

34 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

<span id="page-34-0"></span>**8.7 Service Interfaces**

35 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

None.

LdCom\_TpTxConfirmation(PduIdType, Std\_ReturnType)

BUFREQ\_OK()

LdCom\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_LdComTransmit(Std\_ReturnType, PduIdType,

E\_OK()

const PduInfoType\*)

<span id="page-35-0"></span>**9 Sequence diagrams**

<span id="page-35-1"></span>**9.1 Transmission**

loop until all segments transmitted

<LdComUser\_LdComCbkCopyTxData> (CbkHandleIdType, BufReq\_ReturnType, const PduInfoType\*, const RetryInfoType\*, PduLengthType\*\*)

E\_OK()

BUFREQ\_OK()

<LdComUser\_LdComCbkTpTxConfirmation> (CbkHandleIdType, Std\_ReturnType)

LdCom\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

<span id="page-35-2"></span>**9.1.1 TP-API**

«module» LdComUser

This chapter contains sequence charts showing the involvement of LdCom into inter-

«module» LdCom

**Figure 9.1: Transmission via TP-API**

36 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

actions between its users (e.g. RTE, SwCluC LdCom Proxy) and PduR.

AUTOSAR CP R23-11

«module» PduR

PduR\_LdComTransmit(Std\_ReturnType, PduIdType, const

E\_OK()

LdComTxConfirmation(PduIdType, Std\_ReturnType)

LdCom\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

E\_OK()

PduR\_LdComTransmit(Std\_ReturnType, PduIdType, const

LdCom\_TxConfirmation(PduIdType, Std\_ReturnType)

E\_OK()

«module» LdCom

**Figure 9.2: Transmission via IF-API**

«module» LdCom

**Figure 9.3: TriggerTransmit**

37 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

PduInfoType\*)

PduInfoType\*)

<span id="page-36-0"></span>**9.1.2 IF-API**

«module» LdComUser

opt TxConfirmation

<span id="page-36-1"></span>**9.1.3 TriggerTransmit**

«module» LdComUser

opt

opt

E\_OK()

<LdComUser\_LdComCbkTxConfirmation> (CbkHandleIdType, Std\_ReturnType)

<LdComUser\_LdComCbkTriggerTransmit> (CbkHandleIdType, Std\_ReturnType, PduInfoType\*\*)

<LdComUser\_LdComCbkTxConfirmation> (CbkHandleIdType, Std\_ReturnType)

E\_OK()

E\_OK()

LdCom\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

LdCom\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

AUTOSAR CP R23-11

«module» PduR

«module» PduR

LdCom\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*,

PduLengthType, PduLengthType\*)

LdCom\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

BUFREQ\_OK()

LdCom\_RxIndication(PduIdType, const PduInfoType\*)

LdCom\_TpRxIndication(PduIdType, Std\_ReturnType)

BUFREQ\_OK()

«module» LdCom

**Figure 9.4: Reception via TP-API**

**Figure 9.5: Reception via IF-API**

38 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

«module» LdCom

<span id="page-37-0"></span>**9.2 Reception**

<span id="page-37-1"></span>**9.2.1 TP-API**

«module» LdComUser

loop until all segments received

<span id="page-37-2"></span>**9.2.2 IF-API**

«module» LdComUser

<LdComUser\_LdComCbkTpRxIndication> (CbkHandleIdType, Std\_ReturnType)

<LdComUser\_LdComCbkCopyRxData> (CnkHandleIdType, BufReq\_ReturnType, const PduInfoType\*, PduLengthType\*\*)

<LdComUser\_LdComCbkStartOfReception> (CbkHandleIdType, BufReq\_ReturnType, const PduInfoType\*, PduLengthType, PduLengthType\*\*)

BUFREQ\_OK()

BUFREQ\_OK()

<LdComUser\_LdComCbkRxIndication>(CbkHandleIdType, const PduInfoType\*)

AUTOSAR CP R23-11

«module» PduR

> «module» PduR

<span id="page-38-0"></span>**10 Configuration specification**

<span id="page-38-1"></span>**10.1 How to read this chapter**

LdCom.

SWS BSW General].

<span id="page-38-3"></span>**10.2.1 LdCom**

**Included Containers**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-38-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-38-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3,](#page-8-4)

The following chapters summarize all configuration parameters. The detailed meanings

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[LdComConfig](#page-39-2) 1 This container contains the configuration parameters and sub

[LdComGeneral](#page-39-3) 1 Contains the general configuration parameters of the LdCom module.

39 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-38-4"></span>containers of the AUTOSAR LdCom module.

intend to leave Chapter [10.1](#page-38-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-54-0) specifies published information of the module LdCom.

<span id="page-38-2"></span>**10.2 Containers and configuration parameters**

**Description** Configuration of the AUTOSAR LdCom module.

**Container Name Multiplicity Scope / Dependency**

of the parameters describe Chapter [7](#page-14-0) and Chapter [8.](#page-19-0)

**SWS Item [ECUC\_LdCom\_00001]**

**Module Name** LdCom

**Post-Build Variant Support** true

LdComVersionInfoApi: EcucBooleanParamDef defaultValue = false

LdComDevErrorDetect: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

AUTOSARParameterDefinition: EcucDefinitionCollection

LdCom: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+module

+container

LdComConfig: EcucParamConfContainerDef

LdComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**SWS Item [ECUC\_LdCom\_00003]**

**SWS Item [ECUC\_LdCom\_00004]**

**Container Name** LdComGeneral **Parent Container** [LdCom](#page-38-4)

**Container Name** LdComConfig **Parent Container** [LdCom](#page-38-4)

+subContainer

<span id="page-39-0"></span>**10.2.2 LdComConfig**

**Configuration Parameters**

<span id="page-39-1"></span>**10.2.3 LdComGeneral**

**Configuration Parameters**

**Included Containers**

LdComGeneral: EcucParamConfContainerDef

**Figure 10.1: Configuration LdCom**

**Description** This container contains the configuration parameters and sub containers of the

[LdComIPdu](#page-40-2) 0..\* Contains the configuration parameters of the LdCom's signal

modules.

[LdComUserModule](#page-44-1) 0..\* Contains the configuration parameters of the LdCom user

**Description** Contains the general configuration parameters of the LdCom module.

40 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

(IPdu) inside LdCom.

<span id="page-39-3"></span>**Tags:** atp.Status=draft

<span id="page-39-2"></span>AUTOSAR LdCom module.

**Container Name Multiplicity Scope / Dependency**

+container

**SWS Item [ECUC\_LdCom\_00020] Parameter Name** LdComDevErrorDetect **Parent Container** [LdComGeneral](#page-39-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_LdCom\_00012] Parameter Name** LdComVersionInfoApi **Parent Container** [LdComGeneral](#page-39-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_LdCom\_00006]**

**Container Name** LdComIPdu **Parent Container** [LdComConfig](#page-39-2)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-40-0"></span>**10.2.4 LdComIPdu**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Switches the development error detection and notification on or off.

<span id="page-40-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** Activate/Deactivate the version information API (LdCom\_GetVersionInfo). • True: version information API activated • False: version information API deactivated

**Link time** –

**Post-build time** –

**Description** Contains the configuration parameters of the LdCom's signal (IPdu) inside LdCom.

41 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-40-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

VARIANT-POST-BUILD

**SWS Item [ECUC\_LdCom\_00002]**

**Type** EcucEnumerationParamDef

**Description** Defines if this I-PDU is a normal I-PDU that shall be sent unfragmented or if this is a

**Range** LDCOM\_IF sent or received via interface API.

**Post-build time** –

**Description** This is the ID used by the LdCom users (e.g. RTE) to invoke LdCom. A corresponding

**Pre-compile time** X All Variants

same ID is used for invocations by PduR.

**Link time** –

**Post-build time** –

**Description** The direction defines if this IPdu, and therefore the contributing signal, shall be sent or

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

LDCOM\_SEND –

**Post-build time** –

42 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

withAuto = true

received.

**Range** LDCOM\_RECEIVE –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

This setting is used by RTE to invoke the proper API.

large I-PDU that shall be sent via the Transport Protocol of the underlying bus.

LDCOM\_TP sent or received via transport protocol API.

shortName is created, which is used for the invocations of the users (e.g. RTE). The

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** LdComApiType **Parent Container** [LdComIPdu](#page-40-2)

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [LdComIPdu](#page-40-2)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_LdCom\_00007] Parameter Name** LdComIPduDirection

**Type** EcucEnumerationParamDef

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_LdCom\_00005] Parameter Name** LdComHandleId **Parent Container** [LdComIPdu](#page-40-2)

**Value Configuration Class**

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

43 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

**Post-build time** –

**Description** Reference to the ISignalToIPduMapping that contains a reference to the ISignal

(System Template).

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

**SWS Item [ECUC\_LdCom\_00010]**

**Description** Reference to the global Pdu.

**Parameter Name** LdComPduRef **Parent Container** [LdComIPdu](#page-40-2)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Parent Container** [LdComIPdu](#page-40-2)

**Scope / Dependency** scope: ECU

(See also [\[10,](#page-8-11) TPS SystemTemplate])

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_LdCom\_00011]**

**Parameter Name** LdComSystemTemplateSignalRef

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: UnlimitedInteger [0..1] + transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: UnlimitedInteger [0..1]

LDCOM\_RECEIVE: EcucEnumerationLiteralDef

LDCOM\_TP: EcucEnumerationLiteralDef

LDCOM\_IF: EcucEnumerationLiteralDef

+destination

+parameter

LDCOM\_SEND: EcucEnumerationLiteralDef

System Template

PduLength: EcucIntegerParamDef min = 0 max = 4294967295

LdComConfig: EcucParamConfContainerDef

LdComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

LdComHandleId: EcucIntegerParamDef

LdComPduRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

LdComIPduDirection: EcucEnumerationParamDef

LdComApiType: EcucEnumerationParamDef

LdComSystemTemplateSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

> +literal +literal

**Figure 10.2: Configuration LdComIPdu**

44 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

+literal

+literal

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference

+parameter

+parameter

+reference

+parameter

AUTOSAR CP R23-11

Identifiable

Identifiable

ARElement

FibexElement UploadableDesignElement

ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: UnlimitedInteger [0..1] + transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: UnlimitedInteger [0..1]

System Template

SystemSignal

ISignal + dataTypePolicy: DataTypePolicyEnum [0..1] + iSignalType: ISignalTypeEnum [0..1] + length: UnlimitedInteger [0..1]

+iSignal 0..1

+ dynamicLength: Boolean [0..1]

**Figure 10.3: handled by LdCom (LdComSystemTemplateSignalRef) or by Com (ComSys-**

<span id="page-44-1"></span>**Pre-compile time** X All Variants

**Description** Contains the configuration parameters of the LdCom user modules. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

5

45 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

+systemSignal 0..1

LdComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

**temTemplateSystemSignalRef)**

<span id="page-44-0"></span>**10.2.5 LdComUserModule**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Configuration Parameters**

**SWS Item [ECUC\_LdCom\_00029] Container Name** LdComUserModule **Parent Container** [LdComConfig](#page-39-2)

**SWS Item [ECUC\_LdCom\_00032] Parameter Name** LdComUserModuleCnfRef **Parent Container** [LdComUserModule](#page-44-1)

**Description** Reference to the LdCom user module configuration.

**Tags:** atp.Status=draft

**Type** Reference to destinationUri [LdComUserUriDefSet/](#page-49-2)[LdComUser](#page-49-3)

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

LdComSystemTemplateSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

ComSystemTemplateSystemSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

4

The concept of "Software Clusters" enables the splitting of the software of an AU-TOSAR Classic Platform Architecture into smaller units has an impact on the LdCom module as well. In fact, the LdCom module can now have an arbitrary of users (RTE, SwCluC, and CDD), and therefore relies on the usage of URI References (See [\[11,](#page-8-12) Specification of ECU Configuration], Section URI Reference) to link the LdCom to its

To guarantee the compatibility between configurations of the LdCom module and its users, the LdComUserUriDefSet (see ECUC\_LdCom\_00034 :) defines the required parameters and containers. This means, an LdCom user shall configure LdComUser-ModuleCnf container (including its sub-containers), which holds the configuration of

An LdCom user may span over one or multiple ECUC partitions. However, it is an implementation specific decision of the respective LdCom user how this can be achieved.

46 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

the LdCom IPdus it transmits and receives (via dedicated notification callbacks).

Two different architecture patterns therefore apply:

• ECUC Partition specific LCom user

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

user(s) in the model.

**Figure 10.4: ECUC Partition specific LdCom user Overview**

With this approach, the LdCom user module provides dedicated instances for each configured partition, on which LdCom (notification callback) invocations shall take place. However, this mandates that the LdCom user provides multiple main functions, each one bound to the relevant partition. The LdCom user's notification callbacks are invoked in the context of one partition only. Identification of the partition context can be

47 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

done with a simple "callback function partition" lookup table.

• ECUC Partition agnostic LdCom user

**Figure 10.5: ECUC Partition agnostic LCom user Overview**

In this architecture pattern, the LdCom user is partition independent and therefore has to provide one common set of notification callbacks, which are invoked in the context of different partitions. Furthermore, it shall provide a reentrant implementation of the

48 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

notification callbacks for different LdComIPdus on different ECUC partitions.

System Template

CoreCommunication::ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: UnlimitedInteger [0..1] + transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: UnlimitedInteger [0..1]

LdComSystemTemplateSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

LdComUserCbkHandleId: EcucIntegerParamDef symbolicNameValue = true

LdComUserCallbackType: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

LdComUserCallbackName: EcucFunctionNameDef lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

LdComUserSystemTemplateSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

min = 0 max = 65535

+reference

+parameter

+parameter

+parameter

LdComUserModule: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

LdComConfig: EcucParamConfContainerDef

LdComUserModuleCnfRef: EcucUriReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+subContainer

LdComUserModuleCnf: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

LdComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

LdComUserIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

LdComUserHeaderInclude: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.6: Configuration of the LdCom User Module**

49 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

LdComUserCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+reference

+subContainer

+parameter

+subContainer

LdComUserCallbackRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

LdComUser: EcucDestinationUriDef

:EcucDestinationUriPolicy destinationUriNestingContract = vertexOfTargetContainer

+destinationUriPolicy

+destinationUriDef

+subContainer

+destinationUri

+destinationUri

LdComUserUriDefSet: EcucDestinationUriDefSet AUTOSAR CP R23-11

Identifiable

<span id="page-49-0"></span>**10.2.6 LdComUserUriDefSet**

**Included EcucDestinationUriDefs**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_LdCom\_00034] EcucDestinationUriDefSet Name** LdComUserUriDefSet

**SWS Item [ECUC\_LdCom\_00035]**

**Destination Uri Definition Set** [LdComUserUriDefSet](#page-49-2)

**destinationUriNestingContract** vertexOfTargetContainer

**Name Description**

**EcucDestinationUriDef Name** LdComUser

<span id="page-49-1"></span>**10.2.7 LdComUserModuleCnf**

**Destination Uri Definition** [LdComUser](#page-49-3)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Regular Expression** –

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_LdCom\_00030] Container Name** LdComUserModuleCnf

**SWS Item [ECUC\_LdCom\_00027] Parameter Name** LdComUserHeaderInclude **Parent Container** [LdComUserModuleCnf](#page-49-4)

**Type** EcucStringParamDef

**Description** Defines the set of DestinationUriDefs for the LdCom module.

<span id="page-49-2"></span>settings.

<span id="page-49-3"></span>settings.

**Container Name Multiplicity Scope / Dependency**

**Parent Container** RteLdComUser, SwCluCLdComProxyBaseSocket

**Description** Contains the configuration parameters of the LdCom user module.

configured callbacks.

**Link time** –

**Post-build time** –

**Description** Defines the header file where the LdLom user provides the function declarations for

5

50 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

[LdComUser](#page-49-3) Defines the configuration container content of the LdCom user modules relevant

**Description** Defines the configuration container content of the LdCom user modules relevant

[LdComUserModuleCnf](#page-49-4) 0..1 Contains the configuration parameters of the LdCom user

<span id="page-49-4"></span>module.

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[LdComUserCallback](#page-51-1) 0..\* This container defines a LdCom callback function for a LdCom IPdu. [LdComUserIPdu](#page-52-1) 0..\* Contains the configuration parameters for the LdCom's signal

For SwCluC, a LdCom user is represented by one or several SwCluCLdComBaseSock-

Effectively, a Base Socket links a fixed set of notification callbacks in the LdCom to a specific ECUC partition in the Application Software Cluster. As consequence, this

The LdCom LowProxy has to map each LdComUserIPdu via LdComUserSystemTemplateSignalRef to an LdComIPdu. There is one LdComUserModuleCnf associated to a SwCluCLdComBaseSocket per EcucPartition. This having the effect that there is also a dedicated range of Handle IDs per EcucPartition, easing the check that IDs are

• The LdCom shall provide its APIs for transmission requests of the relevant LdCom IPdus on the ECUC partition configured in the Base Socket. (Please note that a bottom-up approach, where the LdCom configures on which ECUC partitions

• The LdCom High Proxy shall provide a compatible configuration structure and content for the RTE. It derives its configuraton of LdCom IPdus from the LdCom. For the partition assignment, the LdCom High Proxy creates "virtual" main functions (Rx/Tx) and maps the LdCom IPdus to them. These main functions exist

The system must provide the required ECUC partitions in the Application and Host Software Cluster. A requirement, which must be considered during system design

51 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

• requires direct access to the LdCom APIs initiating transmission requests

ets. A Base Socket is required for each partition, in which the LdCom user

• provides notification callbacks w.r.t transmission and reception

which LdCom IPdus are provided, is also possible).

only in the configuration but do not have an implementation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

(LdComIPdu) inside a LdCom user module.

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

uniquely configured for LdComIPdus.

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

Note:

means:

<span id="page-51-0"></span>**10.2.8 LdComUserCallback**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Range**

**SWS Item [ECUC\_LdCom\_00025] Parameter Name** LdComUserCallbackType **Parent Container** [LdComUserCallback](#page-51-1)

**Description** The type of the LdCom callback

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_LdCom\_00022] Container Name** LdComUserCallback **Parent Container** [LdComUserModuleCnf](#page-49-4)

**SWS Item [ECUC\_LdCom\_00023] Parameter Name** LdComUserCallbackName **Parent Container** [LdComUserCallback](#page-51-1)

**Type** EcucFunctionNameDef

**Description** The name of the callback function to be called.

**Description** This container defines a LdCom callback function for a LdComIPdu.

**Post-build time** –

**Post-build time** –

**Post-build time** –

LDCOM\_RX\_START\_OF\_

5

52 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

RECEPTION

<span id="page-51-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

LDCOM\_RX\_INDICATION LdComCbkRxIndication callback indicates a

LDCOM\_TP\_COPY\_RX\_DATA LdComCbkCopyRxData callback to provide the

LDCOM\_TP\_RX\_INDICATION LdComCbkTpRxIndication callback called after

interface module.

the upper layer. LDCOM\_TP\_COPY\_TX\_DATA LdComCbkCopyTxData callback to acquire the

received PDU from a lower layer communication

LdComCbkStartOfReception callback called at

received data of an I-PDU segment (N-PDU) to

an I-PDU has been received via the TP API

the start of receiving an N-SDU.

transmit data of an I-PDU segment.

LdComCbkTpTxConfirmation callback called after a Signal has been transmitted via the

called when the lower layer communication interface module confirms the transmission of a PDU, or the failure to transmit a PDU.

LdComCbkTxConfirmation callback which is called when the lower layer communication interface module confirms the transmission of a PDU, or the failure to transmit a PDU.

TP-API on its network.

LDCOM\_TX\_CONFIRMATION LdComCbkTxConfirmation callback which is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

This is the ID used by LdCom to invoke callbacks of a LdCom user (Rte, ScCluC Ld Com Low Proxy or CDDs) using LdComUserCbkHandleId parameter respectively. A corresponding symbolic name reference is created, which may be used for the

4

LDCOM\_TP\_TX\_ CONFIRMATION

LDCOM\_TX\_TRIGGER\_

**Post-build time** –

**Post-build time** –

**Description** Contains the configuration parameters for the LdCom's signal (LdComIPdu) inside a Ld

**Link time** –

**Description** The numerical value used as the LdCom user callback handle Id.

invocations of the user.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

5

53 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-52-1"></span>Com user module.

TRANSMIT

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_LdCom\_00028] Container Name** LdComUserIPdu **Parent Container** [LdComUserModuleCnf](#page-49-4)

**SWS Item [ECUC\_LdCom\_00026] Parameter Name** LdComUserCbkHandleId **Parent Container** [LdComUserIPdu](#page-52-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-52-0"></span>**10.2.9 LdComUserIPdu**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Range** 0 .. 65535

**Multiplicity Configuration Class**

**Configuration Parameters**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the ISignalToIPduMapping that contains a reference to the ISignal

**Link time** –

**Link time** –

<span id="page-53-0"></span>**[SWS\_LdCom\_CONSTR\_00009]** dIf there exists a LdComUserIPdu with the Ld-ComIPduDirection set to LDCOM\_SEND and LdComApiType set to LDCOM\_TP which

54 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [LdComUserIPdu](#page-52-1)

**Multiplicity** 1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

references an ISignal, the respective

• <LdComUser\_LdComCbkCopyTxData>

• <LdComUser\_LdComCbkTpTxConfirmation>

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_LdCom\_00033]**

**Parameter Name** LdComUserSystemTemplateSignalRef

(System Template).

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_LdCom\_00024] Parameter Name** LdComUserCallbackRef **Parent Container** [LdComUserIPdu](#page-52-1)

**Type** Reference to [LdComUserCallback](#page-51-1)

**Description** Reference(s) to all callback(s) of this LdComIPdu.

**Value Configuration Class**

Notification callbacks shall be configured too.c*[\(SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114\)](#page-13-0)*

<span id="page-54-1"></span>**[SWS\_LdCom\_CONSTR\_00010]** dIf there exists a LdComUserIPdu with the Ld-ComIPduDirection set to LDCOM\_RECEIVE and LdComApiType set to LDCOM\_TP,

Notification callbacks shall be configured too.c*[\(SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114\)](#page-13-0)*

<span id="page-54-2"></span>**[SWS\_LdCom\_CONSTR\_00011]** dIf there exists a LdComUserIPdu with the Ld-ComIPduDirection set to LDCOM\_RECEIVE and LdComApiType set to LDCOM\_IF,

Notification callback shall be configured too.c*[\(SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114\)](#page-13-0)*

For details refer to the chapter 10.3 "Published Information" in [\[3,](#page-8-4) SWS BSW General].

55 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

• <LdComUser\_LdComCbkStartOfReception>

• <LdComUser\_LdComCbkCopyRxData>

• <LdComUser\_LdComTpRxIndication>

• <LdComUser\_LdComCbkRxIndication>

<span id="page-54-0"></span>**10.3 Published Information**

the respective

the respective

<span id="page-55-0"></span>**A Not applicable requirements**

56 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

None at this point in time.

<span id="page-56-0"></span>**B Change history of AUTOSAR traceable items**

**TOSAR Release R22-11**

**TOSAR Release R23-11**

<span id="page-56-3"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-56-4"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-56-5"></span>**B.2.3 Deleted Specification Items in R23-11**

[COM\\_91004\]](#page-31-2) [\[SWS\\_LDCOM\\_91007\]](#page-32-3)

none

none

No change history due to document migration.

<span id="page-56-1"></span>**B.1 Traceable item history of this document according to AU-**

<span id="page-56-2"></span>**B.2 Traceable item history of this document according to AU-**

[\[SWS\\_LDCOM\\_00020\]](#page-19-6) [\[SWS\\_LDCOM\\_00026\]](#page-21-4) [\[SWS\\_LDCOM\\_00027\]](#page-22-2) [\[SWS\\_LD-](#page-24-1)[COM\\_00029\]](#page-24-1) [\[SWS\\_LDCOM\\_00030\]](#page-25-2) [\[SWS\\_LDCOM\\_00033\]](#page-27-4) [\[SWS\\_LDCOM\\_00035\]](#page-28-3) [\[SWS\\_LDCOM\\_00052\]](#page-19-5) [\[SWS\\_LDCOM\\_91001\]](#page-28-4) [\[SWS\\_LDCOM\\_91003\]](#page-30-1) [\[SWS\\_LD-](#page-31-2)

57 of 57 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

Traceable item history of this document according to AUTOSAR Release R23-11