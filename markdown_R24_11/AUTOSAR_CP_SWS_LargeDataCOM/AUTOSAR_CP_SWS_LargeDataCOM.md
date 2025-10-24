<span id="page-0-0"></span>**Document Title** Specification of Large Data COM

**Document Change History**

• Cleaned up header references

• Migrate from Word to LaTeX

parameters

functions

published

published

5

1 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

• Minor corrections

• Minor corrections

• Clean up error section

• Header File Cleanup

editorial changes

• Removed all HandleId configuration

• Introduced the support for "Software Clusters". Therefore extend the LdComUser configuration and

introduced handle-id-based call-back

• Changed Document Status from Final to

• Changed Document Status from Final to

• Clean up diagrams in chapter 10

• minor corrections / clarifications /

• For details please refer to the ChangeDocumentation

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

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

2 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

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

3 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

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

[8 API specification](#page-21-0) 22

4 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

[8.1 Imported types](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2 Type definitions](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.1 LdCom\\_ConfigType](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.3 Function definitions](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.1 LdCom\\_Init](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.2 LdCom\\_DeInit](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.3 LdCom\\_GetVersionInfo](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . 24

[7.1 Initialization](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 De-initialization](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.3 Overall](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4 Transmission](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.4.1 IF](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.4.2 TP](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.5 Reception](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5.1 IF](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5.2 TP](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.6 Error Classification](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6.1 Development Errors](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6.2 Runtime Errors](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.6.3 Production Errors](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.6.4 Extended Production Errors](#page-20-2) . . . . . . . . . . . . . . . . . . . . 21

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 LdCom Users](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 RTE](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.2 SwCluC](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.2 PDU Router](#page-10-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.3 Default Error Tracer \(DET\)](#page-10-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.4 File structure](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[8.3.4 LdCom\\_Transmit](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.4 Callback notifications](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.4.1 LdCom\\_CopyTxData](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [8.4.2 LdCom\\_TpTxConfirmation](#page-27-0) . . . . . . . . . . . . . . . . . . . . 28 [8.4.3 LdCom\\_StartOfReception](#page-27-1) . . . . . . . . . . . . . . . . . . . . . 28 [8.4.4 LdCom\\_CopyRxData](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29 [8.4.5 LdCom\\_TpRxIndication](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . 30 [8.4.6 LdCom\\_RxIndication](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31 [8.4.7 LdCom\\_TxConfirmation](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . 31 [8.4.8 LdCom\\_TriggerTransmit](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32 [8.5 Scheduled functions](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6 Expected interfaces](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.1 Mandatory interfaces](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.2 Optional interfaces](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.3 Configurable interfaces](#page-32-4) . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.3.1 LdComCbkCopyTxData](#page-33-0) . . . . . . . . . . . . . . . . . 34 [8.6.3.2 LdComCbkTpTxConfirmation](#page-34-0) . . . . . . . . . . . . . . 35 [8.6.3.3 LdComCbkStartOfReception](#page-34-1) . . . . . . . . . . . . . . 35 [8.6.3.4 LdComCbkCopyRxData](#page-35-0) . . . . . . . . . . . . . . . . . 36 [8.6.3.5 LdComCbkTpRxIndication](#page-36-0) . . . . . . . . . . . . . . . . 37 [8.6.3.6 LdComCbkRxIndication](#page-37-0) . . . . . . . . . . . . . . . . . 38 [8.6.3.7 LdComCbkTriggerTransmit](#page-37-1) . . . . . . . . . . . . . . . 38 [8.6.3.8 LdComCbkTxConfirmation](#page-38-0) . . . . . . . . . . . . . . . . 39

[8.7 Service Interfaces](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[9.1 Transmission](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [9.1.1 TP-API](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [9.1.2 IF-API](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [9.1.3 TriggerTransmit](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [9.2 Reception](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [9.2.1 TP-API](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [9.2.2 IF-API](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[9 Sequence diagrams](#page-40-0) 41

[10 Configuration specification](#page-43-0) 44

5 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

[10.1 How to read this chapter](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.2 Containers and configuration parameters](#page-43-2) . . . . . . . . . . . . . . . . . . 44 [10.2.1 LdCom](#page-43-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.2.2 LdComConfig](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.2.3 LdComGeneral](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [10.2.4 LdComIPdu](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.2.5 LdComUserModule](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . 51 [10.2.6 LdComUserUriDefSet](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . 56 [10.2.7 LdComUserModuleCnf](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . 56 [10.2.8 LdComUserCallback](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . 58 [10.2.9 LdComUserIPdu](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.3 Published Information](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[A Not applicable requirements](#page-63-0) 64

[B Change history of AUTOSAR traceable items](#page-64-0) 65

[lease R22-11](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

[lease R23-11](#page-64-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [B.2.1 Added Specification Items in R23-11](#page-64-3) . . . . . . . . . . . . . . . 65 [B.2.2 Changed Specification Items in R23-11](#page-64-4) . . . . . . . . . . . . . 65 [B.2.3 Deleted Specification Items in R23-11](#page-64-5) . . . . . . . . . . . . . . 65 [B.2.4 Added Constraints in R23-11](#page-64-6) . . . . . . . . . . . . . . . . . . . 65 [B.2.5 Changed Constraints in R23-11](#page-64-7) . . . . . . . . . . . . . . . . . 65 [B.2.6 Deleted Constraints in R23-11](#page-65-0) . . . . . . . . . . . . . . . . . . 66

[lease R24-11](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [B.3.1 Added Constraints in R24-11](#page-65-2) . . . . . . . . . . . . . . . . . . . 66 [B.3.2 Changed Constraints in R24-11](#page-65-3) . . . . . . . . . . . . . . . . . 66 [B.3.3 Deleted Constraints in R24-11](#page-65-4) . . . . . . . . . . . . . . . . . . 66 [B.3.4 Added Specification Items in R24-11](#page-65-5) . . . . . . . . . . . . . . . 66 [B.3.5 Changed Specification Items in R24-11](#page-65-6) . . . . . . . . . . . . . 66 [B.3.6 Deleted Specification Items in R24-11](#page-65-7) . . . . . . . . . . . . . . 66

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-64-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-64-2)

[B.3 Traceable item history of this document according to AUTOSAR Re-](#page-65-1)

6 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-6-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module LdCom.

SwCluC\_LdComProxy)

wareArchitecture].

Main Features:

This specification describes the functionality, API and the configuration for the AU-

Within the AUTOSAR Layered Architecture the AUTOSAR LdCom module is placed between RTE / SwCluC\_LdComProxy and the PDU Router, see [\[1,](#page-8-2) EXP LayeredSoft-

The AUTOSAR LdCom module provides an alternative Interaction Layer Mechanism. By focusing on spontaneous, non-cyclic communication without serializing, filtering and conversion an efficient implementation of the module without local buffers is achieved.

• Provision of signal oriented data interface for its users (the RTE,

7 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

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

8 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-8-0"></span>**3 Related documentation**

General], which is also valid for LdCom.

quired specification for LdCom.

<span id="page-8-3"></span>[2] Glossary

<span id="page-8-2"></span>[1] Layered Software Architecture

AUTOSAR\_FO\_TR\_Glossary

<span id="page-8-5"></span>[4] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

AUTOSAR\_CP\_RS\_RTE

<span id="page-8-7"></span>[7] Specification of PDU Router

AUTOSAR\_CP\_SWS\_BSWGeneral

[5] Requirements on Runtime Environment

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-8-9"></span>[9] General Requirements on Basic Software Modules

<span id="page-8-8"></span>[8] Specification of Default Error Tracer

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_TPS\_ECUConfiguration

9 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-8-10"></span>[10] Requirements on Communication AUTOSAR\_CP\_RS\_COM

<span id="page-8-12"></span>[12] Specification of ECU Configuration

<span id="page-8-11"></span>[11] System Template

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-8-4"></span>[3] General Specification of Basic Software Modules

<span id="page-8-6"></span>[6] Specification of Software Cluster Connection module AUTOSAR\_CP\_SWS\_SoftwareClusterConnection

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-8-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

<span id="page-9-0"></span>**4 Constraints and assumptions**

Large data COM supports communication of linear opaque byte wise data in a very resource-saving way. It does so by skipping all functionality not required for event

Large data COM does not apply any changes like for instance endianness conversion

10 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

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

11 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

I-PDUs either unfragmented via simple L-PDUs or fragmented via TP.

<span id="page-10-1"></span>**5.1 LdCom Users**

further information, see [\[4,](#page-8-5) SWS RTE].

For further information, see [\[6\]](#page-8-6).

from the underlying layer PDU Router:

• Indication of incoming I-PDUs

TOSAR LdCom module

<span id="page-10-5"></span>**5.3 Default Error Tracer (DET)**

[\[8\]](#page-8-8)).

been sent by the communication controller

• Data forwarding for TP communication

For further information, see [\[7,](#page-8-7) SWS PDURouter].

<span id="page-10-4"></span>**5.2 PDU Router**

<span id="page-10-2"></span>**5.1.1 RTE**

<span id="page-10-3"></span>**5.1.2 SwCluC**

<span id="page-11-0"></span>**5.4 File structure**

<span id="page-11-1"></span>**[SWS\_LdCom\_00050]**

abled.c

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-12-1)

dThe LdCom implementation shall include Det.h if [LdComDevErrorDetect](#page-45-1) is en-

12 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

[\[SWS\\_LDCOM\\_00024\]](#page-23-2) [\[SWS\\_LdCom\\_00045\]](#page-24-2)

[\[SWS\\_LDCOM\\_00022\]](#page-22-2) [\[SWS\\_LdCom\\_00007\]](#page-14-4)

[\[SWS\\_LDCOM\\_00020\]](#page-21-5) [\[SWS\\_LDCOM\\_00035\]](#page-32-5)

[\[SWS\\_LDCOM\\_00022\]](#page-22-2) [\[SWS\\_LDCOM\\_00052\]](#page-21-4)

[\[SWS\\_LDCOM\\_00024\]](#page-23-2) [\[SWS\\_LdCom\\_00045\]](#page-24-2)

[\[SWS\\_LDCOM\\_91008\]](#page-38-1) [\[SWS\\_LdCom\\_00061\]](#page-17-1)

[\[SWS\\_LdCom\\_00058\]](#page-15-0) [\[SWS\\_LdCom\\_00061\]](#page-17-1)

[\[SWS\\_LdCom\\_00008\]](#page-14-5)

[\[SWS\\_LDCOM\\_00023\]](#page-23-3)

[\[SWS\\_LDCOM\\_00022\]](#page-22-2)

[\[SWS\\_LdCom\\_00050\]](#page-11-1)

[\[SWS\\_LDCOM\\_00022\]](#page-22-2)

[\[SWS\\_LDCOM\\_00052\]](#page-21-4)

[\[SWS\\_LDCOM\\_00022\]](#page-22-2)

[\[SWS\\_LDCOM\\_00022\]](#page-22-2)

[\[SWS\\_LDCOM\\_00052\]](#page-21-4)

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

<span id="page-12-3"></span>**[SRS\_Com\_02108]** Support of Large Data COM [\[SWS\\_LDCOM\\_00035\]](#page-32-5) [\[SWS\\_LdCom\\_00057\]](#page-14-6)

5

13 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-12-6"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-12-9"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

The following tables reference the requirements specified in [\[9\]](#page-8-9) and [\[10\]](#page-8-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

version and identification information

<span id="page-12-10"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_LDCOM\\_00052\]](#page-21-4)

<span id="page-12-5"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_LdCom\\_00018\]](#page-19-2)

Modules shall allow the enabling/ disabling of detection and reporting of

implemented by AUTOSAR Basic Software Modules shall be void

specifications shall specify at least in the description which other modules

multiple sets of parameters after code has been loaded and started

development errors.

[\[SWS\\_LDCOM\\_00027\]](#page-25-1) [\[SWS\\_LDCOM\\_00028\]](#page-27-2) [\[SWS\\_LDCOM\\_00029\]](#page-27-3) [\[SWS\\_LDCOM\\_00030\]](#page-28-1) [\[SWS\\_LDCOM\\_00031\]](#page-29-1) [\[SWS\\_LDCOM\\_00035\]](#page-32-5) [\[SWS\\_LDCOM\\_91001\]](#page-33-1) [\[SWS\\_LDCOM\\_91002\]](#page-34-2) [\[SWS\\_LDCOM\\_91003\]](#page-34-3) [\[SWS\\_LDCOM\\_91004\]](#page-35-1) [\[SWS\\_LDCOM\\_91005\]](#page-36-1) [\[SWS\\_LdCom\\_00012\]](#page-17-2) [\[SWS\\_LdCom\\_00048\]](#page-24-3) [\[SWS\\_LdCom\\_00049\]](#page-25-2) [\[SWS\\_LdCom\\_00063\]](#page-17-3) [\[SWS\\_LdCom\\_00065\]](#page-18-3) [\[SWS\\_LdCom\\_00066\]](#page-18-4) [\[SWS\\_LdCom\\_00067\]](#page-19-3)

[\[SWS\\_LDCOM\\_00026\]](#page-24-4) [\[SWS\\_LDCOM\\_00032\]](#page-30-2) [\[SWS\\_LDCOM\\_00035\]](#page-32-5) [\[SWS\\_LDCOM\\_00056\]](#page-30-3) [\[SWS\\_LDCOM\\_91006\]](#page-37-2) [\[SWS\\_LdCom\\_00010\]](#page-16-2) [\[SWS\\_LdCom\\_00054\]](#page-25-3) [\[SWS\\_LdCom\\_00055\]](#page-25-4) [\[SWS\\_LdCom\\_00061\]](#page-17-1) [\[SWS\\_LdCom\\_00064\]](#page-18-5)

[\[SWS\\_LDCOM\\_00033\]](#page-31-1) [\[SWS\\_LDCOM\\_91007\]](#page-37-3) [\[SWS\\_LdCom\\_00047\]](#page-31-2) [\[SWS\\_LdCom\\_00060\]](#page-16-3)

[\[SWS\\_LDCOM\\_91001\]](#page-33-1) [\[SWS\\_LDCOM\\_91002\]](#page-34-2) [\[SWS\\_LDCOM\\_91003\]](#page-34-3) [\[SWS\\_LDCOM\\_91004\]](#page-35-1) [\[SWS\\_LDCOM\\_91005\]](#page-36-1) [\[SWS\\_LDCOM\\_91006\]](#page-37-2) [\[SWS\\_LDCOM\\_91007\]](#page-37-3) [\[SWS\\_LDCOM\\_91008\]](#page-38-1) [\[SWS\\_LdCom\\_00057\]](#page-14-6) [\[SWS\\_LdCom\\_00058\]](#page-15-0) [\[SWS\\_LdCom\\_00060\]](#page-16-3) [\[SWS\\_LdCom\\_00061\]](#page-17-1) [\[SWS\\_LdCom\\_00063\]](#page-17-3) [\[SWS\\_LdCom\\_00064\]](#page-18-5) [\[SWS\\_LdCom\\_00065\]](#page-18-3) [\[SWS\\_LdCom\\_00066\]](#page-18-4)

[\[SWS\\_LdCom\\_00067\]](#page-19-3)

[\[SWS\\_LDCOM\\_91006\]](#page-37-2)

4

**Table 6.1: Requirements Tracing**

14 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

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

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-12-2)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-12-2)

*Upstream requirements:* [SRS\\_Com\\_02108,](#page-12-3) [SRS\\_Com\\_02114](#page-13-0)

dThe AUTOSAR LdCom module's initialization function LdCom\_Init shall initialize all

dThe AUTOSAR LdCom module shall provide the API function LdCom\_DeInit for de-initialization of the AUTOSAR LdCom module. Inside this function call all de-

dWhen called by its users (e.g. RTE, SwCluC LdCom Proxy), LdCom shall use the Signal Id ("id" parameter in the call) as LdComHandleId (ECUC\_LdCom\_00005), to lookup the correct LdComIPdu in the LdCom configuration. Using the LdComPduRef configuration parameter (ECUC\_LdCom\_00010) the corresponding PDU Id in the PduR'S configuration shall be derived. This PDU Id shall then be used when forwarding the

See [Table](#page-0-0) [7.1:](#page-0-0) API to Parameter mapping for a mapping of API names used in this document to the ECUC Parameter containing the actual name configured for this API per signal. The LdCom user callback handle Id (LdComUserCbkHandleId) parameter

15 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-14-1"></span>**7.1 Initialization**

<span id="page-14-4"></span>**[SWS\_LdCom\_00007]**

<span id="page-14-2"></span>**7.2 De-initialization**

initialization shall take place.c

<span id="page-14-5"></span>**[SWS\_LdCom\_00008]**

<span id="page-14-3"></span>**7.3 Overall**

<span id="page-14-6"></span>**[SWS\_LdCom\_00057]**

call towards the PduR.c

identifies the corresponding Signal/PDU.

internal data.c

API-Name ECUC Parameter

<span id="page-15-0"></span>**[SWS\_LdCom\_00058]**

call towards the PduR.c

*Status:* DRAFT

**[SWS\_LdCom\_CONSTR\_00001]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Com\\_02108,](#page-12-3) [SRS\\_Com\\_02114](#page-13-0)

<LdComUser\_LdComCbkCopyTxData> {DRAFT} LdComUserCallbackName with LdComUserCallbackType

<LdComUser\_LdComCbkTpTxConfirmation>{DRAFT} LdComUserCallbackName with LdComUserCallbackType

<LdComUser\_LdComCbkRxIndication>{DRAFT} LdComUserCallbackName with LdComUserCallbackType

<LdComUser\_LdComCbkStartOfReception>{DRAFT} LdComUserCallbackName with LdComUserCallbackType

<LdComUser\_LdComCbkCopyRxData>{DRAFT} LdComUserCallbackName with LdComUserCallbackType

<LdComUser\_LdComCbkTpRxIndication>{DRAFT} LdComUserCallbackName with LdComUserCallbackType

<LdComUser\_LdComCbkTriggerTransmit>{DRAFT} LdComUserCallbackName with LdComUserCallbackType

<LdComUser\_LdComCbkTxConfirmation>{DRAFT} LdComUserCallbackName with LdComUserCallbackType

**Table 7.1: API to Parameter mapping**

dWhen called by its users (e.g. RTE, SwCluC LdCom Proxy), LdCom shall use the Signal Id ("id" parameter in the call) as LdComHandleId (ECUC\_LdCom\_00005) to look-up the correct LdComIPdu in the LdCom configuration. Using the LdComPduRef configuration parameter (ECUC\_LdCom\_00010) the corresponding PDU Id in the PduR'S configuration shall be derived. This PDU Id shall then be used when forwarding the

Even if the concept of LdCom user provides a lot of flexibility to support access by multiple users including their notifications some limitations needs to be considered.

In general, multiple writers can cause race conditions if the writers are not coordinated. In addition, neither the behavior of TriggerTransmit interfacing nor the TP interfacing

16 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

does support notification towards multiple users for the same IPdu.

dSent IPdus shall be owned by at most one LdCom user.c

set to LDCOM\_

set to LDCOM\_

set to LDCOM\_

set to LDCOM\_

set to LDCOM\_

set to LDCOM\_

set to LDCOM\_

set to LDCOM\_

TP\_COPY\_TX\_DATA {DRAFT}

TP\_COPY\_TX\_CONFIRMATION{DRAFT}

TP\_COPY\_RX\_INDICATION{DRAFT}

RX\_START\_OF\_RECEPTION {DRAFT}

TP\_COPY\_RX\_INDICATION {DRAFT}

TP\_COPY\_TX\_TRIGGER\_TRANSMIT {DRAFT}

TP\_COPY\_RX\_DATA {DRAFT}

TX\_CONFIRMATION{DRAFT}

Nevertheless, reading an IPdu by several LdCom Users in the same or different Software Clusters is possible but the partititon assignment of the IPdus needs to be re-

dAll LdCom users registering notifications for IPdus shall reside on the EcucPartition

Transmission is initiated by the LdCom user (e.g. RTE, SwCluC\_LdComProxy) by invoking LdCom\_Transmit or PduR (TriggerTransmit) but not by LdCom on its own.

dWhen LdCom\_Transmit is invoked, LdCom shall invoke PduR\_LdComTransmit by re-

dWhen LdCom\_TriggerTransmit is invoked, LdCom shall use the passed PDU Id as Handle Id (LdComHandleId ECUC\_LdCom\_00005) to derive the corresponding <Ld-ComUser\_LdComCbkTriggerTransmit> user notification callback and call it with the ac-

dOnly a single LdCom user can be notified with <LdCo-

17 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

spected.

<span id="page-16-1"></span>**7.4.1 IF**

*Status:* DRAFT

<span id="page-16-0"></span>**7.4 Transmission**

<span id="page-16-2"></span>**[SWS\_LdCom\_00010]**

<span id="page-16-3"></span>**[SWS\_LdCom\_00060]**

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Com\\_02110](#page-13-1)

cording LdCom user callback handle Id.c

**[SWS\_LdCom\_CONSTR\_00003]**

mUser\_LdComCbkTriggerTransmit>.c

placing the Signal Id by the according PDU Id.c

*Upstream requirements:* [SRS\\_Com\\_02111,](#page-13-2) [SRS\\_Com\\_02114](#page-13-0)

**[SWS\_LdCom\_CONSTR\_00002]**

on which the LdCom module handles the related IPdu.c

<span id="page-17-1"></span>**[SWS\_LdCom\_00061]**

*Status:* DRAFT

<span id="page-17-0"></span>**7.4.2 TP**

<span id="page-17-2"></span>**[SWS\_LdCom\_00012]**

<span id="page-17-3"></span>**[SWS\_LdCom\_00063]**

*Status:* DRAFT

*Status:* DRAFT

**[SWS\_LdCom\_CONSTR\_00005]**

*Status:* DRAFT

[02114](#page-13-0)

cording LdCom user callback handle Id.c

**[SWS\_LdCom\_CONSTR\_00004]**

mUser\_LdComCbkTriggerTransmit>.c

*Upstream requirements:* [SRS\\_Com\\_02109](#page-13-3)

placing the Signal Id by the according PDU Id.c

*Upstream requirements:* [SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114](#page-13-0)

it with the according LdCom user callback handle Id.c

*Upstream requirements:* [SRS\\_Com\\_02044,](#page-12-4) [SRS\\_Com\\_02108,](#page-12-3) [SRS\\_Com\\_02110,](#page-13-1) [SRS\\_Com\\_-](#page-13-0)

dWhen LdCom\_TxConfirmation is invoked, LdCom shall use the passed PDU Id as Handle Id (LdComHandleId ECUC\_LdCom\_00005) to derive the corresponding <Ld-ComUser\_LdComCbkTxConfirmation> user notification callback and call it with the ac-

dOnly a single LdCom user can be notified with <LdCo-

dLdCom shall pass invocations of LdCom\_Transmit to PduR\_LdComTransmit by re-

dWhen LdCom\_CopyTxData and LdCom\_TpTxConfirmation are invoked, LdCom shall use the passed PDU Id as Handle Id (LdComHandleId ECUC\_LdCom\_00005) to derive the corresponding <LdComUser\_LdComCbkCopyTxData> or <LdComUser\_LdComCbkTpTxConfir-mation> user notification callback and call

dOnly a single LdCom user can be notified with <LdComUser\_LdComCbkCopyTxData> or <LdComUser\_LdComCbkTpTxConfirmation>.c

18 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-18-0"></span>**7.5 Reception**

<span id="page-18-5"></span>**[SWS\_LdCom\_00064]**

<span id="page-18-3"></span>**[SWS\_LdCom\_00065]**

*Status:* DRAFT

*Status:* DRAFT

<span id="page-18-4"></span>**[SWS\_LdCom\_00066]**

*Status:* DRAFT

ing LdCom user callback handle Id.c

**[SWS\_LdCom\_CONSTR\_00007]**

mUser\_LdComCbkCopyRxData>.c

*Status:* DRAFT

**[SWS\_LdCom\_CONSTR\_00006]**

mUser\_LdComCbkStartOfReception>.c

*Status:* DRAFT

cording LdCom user callback handle Id.c

according LdCom user callback handle Id.c

*Upstream requirements:* [SRS\\_Com\\_02110,](#page-13-1) [SRS\\_Com\\_02114](#page-13-0)

*Upstream requirements:* [SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114](#page-13-0)

*Upstream requirements:* [SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114](#page-13-0)

dWhen LdCom\_RxIndication is invoked, LdCom shall use the passed PDU Id as Handle Id (LdComHandleId ECUC\_LdCom\_00005) to derive the corresponding <LdComUser\_LdComCbkRxIndication> user notification callbacks and call them with the ac-

dWhen LdCom\_StartOfReception is invoked, LdCom shall use the passed PDU Id as Handle Id (LdComHandleId ECUC\_LdCom\_00005) to derive the corresponding <Ld-ComUser\_LdComCbkStartOfReception> user notification callback and call it with the

dOnly a single LdCom user can be notified with <LdCo-

dWhen LdCom\_CopyRxData is invoked, LdCom shall use the passed PDU Id as Handle Id (LdComHandleId ECUC\_LdCom\_00005) to derive the corresponding <LdComUser\_LdComCbkCopyRxData> user notification callback and call it with the accord-

dOnly a single LdCom user can be notified with <LdCo-

19 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-18-1"></span>**7.5.1 IF**

<span id="page-18-2"></span>**7.5.2 TP**

<span id="page-19-3"></span>**[SWS\_LdCom\_00067]**

*Status:* DRAFT

BSW modules.

d

*Status:* DRAFT

ing LdCom user callback handle Id.c

**[SWS\_LdCom\_CONSTR\_00008]**

mUser\_LdComTpRxIndication>.c

<span id="page-19-0"></span>**7.6 Error Classification**

the respective subsections below.

<span id="page-19-2"></span>**[SWS\_LdCom\_00018] Development Error Types**

Type of error Related error code Value [hex]

API service called with wrong PDU-ID LDCOM\_E\_INVALID\_PDU\_SDU\_ID 0x04 API service called with wrong Signal-ID LDCOM\_E\_INVALID\_SIGNAL\_ID 0x05

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-12-5)

<span id="page-19-1"></span>**7.6.1 Development Errors**

Error code if any other API service, except LdCom\_GetVersionInfo is called before the AUTOSAR LdCom module was initialized with LdCom\_Init or after a call to LdCom\_Deinit

API service called with a NULL pointer. In case of this error, the API service shall return immediately without any further action, except for reporting this

development error.

*Upstream requirements:* [SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114](#page-13-0)

dWhen LdCom\_TpRxIndication is invoked, LdCom shall use the passed PDU Id as Handle Id (LdComHandleId ECUC\_LdCom\_00005) to derive the corresponding <Ld-ComUser\_LdComTpRxIndication> user notification callback and call it with the accord-

dOnly a single LdCom user can be notified with <LdCo-

Section "Error Handling" of the document [\[3\]](#page-8-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

LDCOM\_E\_UNINIT 0x02

LDCOM\_E\_PARAM\_POINTER 0x03

5

20 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

4

21 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

Type of error Related error code Value [hex] Invalid configuration set selection LDCOM\_E\_INIT\_FAILED 0x06

c

<span id="page-20-0"></span>**7.6.2 Runtime Errors**

There are no runtime errors.

<span id="page-20-1"></span>**7.6.3 Production Errors**

There are no production errors.

<span id="page-20-2"></span>**7.6.4 Extended Production Errors**

There are no extended production errors.

<span id="page-21-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-12-6)

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

<span id="page-21-6"></span>[00305](#page-12-10)

implementation specific *Type* –

In this chapter all types included from the following files are listed.

<span id="page-21-5"></span>**[SWS\_LDCOM\_00020] Definition of imported datatypes of module LdCom**

ComStack\_Types.h BufReq\_ReturnType ComStack\_Types.h CbkHandleIdType (draft)

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_VersionInfoType

<span id="page-21-4"></span>**[SWS\_LDCOM\_00052] Definition of datatype LdCom\_ConfigType**

*Upstream requirements:* [SRS\\_BSW\\_00400,](#page-12-7) [SRS\\_BSW\\_00438,](#page-12-8) [SRS\\_BSW\\_00404,](#page-12-9) [SRS\\_BSW\\_-](#page-12-10)

specific

22 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

*Description* This type contains the implementation-specific post build configuration structure.

*Comment* The contents of the initialization data structure are implementation

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

<span id="page-21-1"></span>**8.1 Imported types**

<span id="page-21-2"></span>**8.2 Type definitions**

<span id="page-21-3"></span>**8.2.1 LdCom\_ConfigType**

*Name* LdCom\_ConfigType

*Kind* Structure

*Available via* LdCom.h

d

c

d

c

*Elements*

Comtype

<span id="page-22-0"></span>**8.3 Function definitions**

• LdCom\_GetVersionInfo

*Service Name* LdCom\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LdCom.h

*Syntax* void LdCom\_Init (

)

the following ones:

• LdCom\_Init

<span id="page-22-1"></span>**8.3.1 LdCom\_Init**

d

c

This is a list of functions provided for upper layer modules.

<span id="page-22-2"></span>**[SWS\_LDCOM\_00022] Definition of API function LdCom\_Init**

module for the further processing.

[const LdCom\\_ConfigType\\*](#page-21-6) config

Note: All functions in this chapter requires previous initialization (LdCom\_Init), except

*Upstream requirements:* [SRS\\_BSW\\_00344,](#page-12-11) [SRS\\_BSW\\_00404,](#page-12-9) [SRS\\_BSW\\_00405,](#page-12-12) [SRS\\_BSW\\_-](#page-12-2) [00101,](#page-12-2) [SRS\\_BSW\\_00358,](#page-12-13) [SRS\\_BSW\\_00414](#page-12-14)

*Parameters (in)* config Pointer to the AUTOSAR LdCom module's configuration data.

*Description* This service initializes internal and external interfaces and variables of the AUTOSAR LdCom

23 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-23-0"></span>**8.3.2 LdCom\_DeInit**

d

c

d

c

*Upstream requirements:* [SRS\\_BSW\\_00336](#page-12-15)

*Syntax* void LdCom\_DeInit (

void )

*Service Name* LdCom\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LdCom.h

<span id="page-23-1"></span>**8.3.3 LdCom\_GetVersionInfo**

*Service Name* LdCom\_GetVersionInfo

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* LdCom.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void LdCom\_GetVersionInfo (

*Description* Returns the version information of this module.

)

<span id="page-23-3"></span>**[SWS\_LDCOM\_00023] Definition of API function LdCom\_DeInit**

*Description* With a call to LdCom\_DeInit the AUTOSAR LdCom module is put into an not initialized state.

<span id="page-23-2"></span>**[SWS\_LDCOM\_00024] Definition of API function LdCom\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

24 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-12-16) [SRS\\_BSW\\_00003](#page-12-17)

<span id="page-24-2"></span>**[SWS\_LdCom\_00045]**

<span id="page-24-0"></span>**8.3.4 LdCom\_Transmit**

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* LdCom.h

<span id="page-24-1"></span>**8.4 Callback notifications**

*Upstream requirements:* [SRS\\_Com\\_02109](#page-13-3)

Type configured to LDCOM\_TP.c

<span id="page-24-3"></span>**[SWS\_LdCom\_00048]**

*Sync/Async* Synchronous

d

c

*Upstream requirements:* [SRS\\_Com\\_02110](#page-13-1)

)

*Description* Requests transmission of a signal.

This is a list of functions provided for other modules.

*Syntax* Std\_ReturnType LdCom\_Transmit (

PduIdType Id,

*Reentrancy* Reentrant for different Ids. Non reentrant for the same Id.

*Service Name* LdCom\_Transmit

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-12-16) [SRS\\_BSW\\_00003](#page-12-17)

dThe API LdCom\_GetVersionInfo shall be configured byLdComVersionInfoAPI.c

<span id="page-24-4"></span>**[SWS\_LDCOM\_00026] Definition of API function LdCom\_Transmit**

const PduInfoType\* InfoPtr

*Parameters (in)* Id Identifier of the signal to be transmitted.

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

dLdCom\_CopyTxData, LdCom\_TpTxConfirmation shall only be available if at least one LdComIPdu has LdComIPduDirection configured to LDCOM\_SEND and LdComApi-

25 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

InfoPtr Length of and pointer to the signal data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

<span id="page-25-2"></span>**[SWS\_LdCom\_00049]**

<span id="page-25-3"></span>**[SWS\_LdCom\_00054]**

<span id="page-25-4"></span>**[SWS\_LdCom\_00055]**

<span id="page-25-0"></span>**8.4.1 LdCom\_CopyTxData**

*Upstream requirements:* [SRS\\_Com\\_02109](#page-13-3)

)

*Syntax* BufReq\_ReturnType LdCom\_CopyTxData ( PduIdType id,

> const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

*Parameters (in)* id Identification of the transmitted I-PDU.

5

26 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

*Service Name* LdCom\_CopyTxData

*Service ID [hex]* 0x43

*Sync/Async* Synchronous *Reentrancy* Reentrant

COM\_IF.c

COM\_IF.c

rectly.

d

*Upstream requirements:* [SRS\\_Com\\_02109](#page-13-3)

*Upstream requirements:* [SRS\\_Com\\_02110](#page-13-1)

*Upstream requirements:* [SRS\\_Com\\_02110](#page-13-1)

dLdCom\_StartOfReception, LdCom\_CopyRxData, LdCom\_TpRxIndicationshall only be available if at least one LdComIPdu has LdComIPduDirection configured to LD-

dLdCom\_TxConfirmation shall only be available if at least one LdComIPdu has Ld-ComIPduDirection configured to LDCOM\_SEND and LdComApiType configured to LD-

dLdCom\_RxIndication shall only be available if at least one LdComIPdu has LdComIPduDirection configured to LDCOM\_RECEIVE and LdComApiType configured to LD-

Note: All functions in this chapter requires that the LdCom module is initialized cor-

<span id="page-25-1"></span>**[SWS\_LDCOM\_00027] Definition of callback function LdCom\_CopyTxData**

COM\_RECEIVE and LdComApiType configured to LDCOM\_TP.c

4

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR. retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

to determine the size of the following CFs.

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

*Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

27 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr.

*Parameters (inout)* None

*Available via* LdCom.h

c

retransmit data after transmission problems.

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

<span id="page-27-0"></span>**8.4.2 LdCom\_TpTxConfirmation**

*Upstream requirements:* [SRS\\_Com\\_02109](#page-13-3)

*Service Name* LdCom\_TpTxConfirmation

)

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LdCom.h

<span id="page-27-1"></span>**8.4.3 LdCom\_StartOfReception**

*Upstream requirements:* [SRS\\_Com\\_02109](#page-13-3)

*Service Name* LdCom\_StartOfReception

)

*Service ID [hex]* 0x46

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* BufReq\_ReturnType LdCom\_StartOfReception ( PduIdType id,

*Parameters (in)* id Identification of the I-PDU.

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void LdCom\_TpTxConfirmation (

PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

d

c

d

<span id="page-27-2"></span>**[SWS\_LDCOM\_00028] Definition of callback function LdCom\_TpTxConfirmation**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates

<span id="page-27-3"></span>**[SWS\_LDCOM\_00029] Definition of callback function LdCom\_StartOfReception**

5

28 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

whether the transmission was successful or not.

4

TpSduLength Total length of the N-SDU to be received.

protocol module.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

<span id="page-28-1"></span>**[SWS\_LDCOM\_00030] Definition of callback function LdCom\_CopyRxData**

Length equal to 0.

*Syntax* BufReq\_ReturnType LdCom\_CopyRxData ( PduIdType id,

> const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Parameters (in)* id Identification of the received I-PDU.

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

5

29 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

*Parameters (inout)* None

*Available via* LdCom.h

<span id="page-28-0"></span>**8.4.4 LdCom\_CopyRxData**

*Upstream requirements:* [SRS\\_Com\\_02109](#page-13-3)

)

*Service Name* LdCom\_CopyRxData

*Service ID [hex]* 0x44

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

c

d

info Pointer to a PduInfoType structure containing the payload data

shall be indicated by bufferSizePtr.

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

info Provides the source buffer (SduDataPtr) and the number of bytes

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

aborted. bufferSizePtr remains unchanged.

(without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

will be used to compute the Block Size (BS) in the transport

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

4

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

<span id="page-29-1"></span>**[SWS\_LDCOM\_00031] Definition of callback function LdCom\_TpRxIndication**

layer. Each call to this function provides the next part of the I-PDU data. The size of the

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

PDU failed.

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

30 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

*Available via* LdCom.h

<span id="page-29-0"></span>**8.4.5 LdCom\_TpRxIndication**

*Upstream requirements:* [SRS\\_Com\\_02109](#page-13-3)

*Service Name* LdCom\_TpRxIndication

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LdCom.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void LdCom\_TpRxIndication (

)

PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

transmission was successful or not.

c

d

c

<span id="page-30-0"></span>**8.4.6 LdCom\_RxIndication**

d

c

d

*Upstream requirements:* [SRS\\_Com\\_02110](#page-13-1)

*Syntax* void LdCom\_RxIndication (

)

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

<span id="page-30-3"></span>**[SWS\_LDCOM\_00056] Definition of callback function LdCom\_TxConfirmation**

*Service Name* LdCom\_RxIndication

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LdCom.h

<span id="page-30-1"></span>**8.4.7 LdCom\_TxConfirmation**

*Upstream requirements:* [SRS\\_Com\\_02110](#page-13-1)

*Service Name* LdCom\_TxConfirmation

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Syntax* void LdCom\_TxConfirmation (

)

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

*Sync/Async* Synchronous

<span id="page-30-2"></span>**[SWS\_LDCOM\_00032] Definition of callback function LdCom\_RxIndication**

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

5

31 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

4

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

<span id="page-31-1"></span>**[SWS\_LDCOM\_00033] Definition of callback function LdCom\_TriggerTransmit**

failure to transmit a PDU.

*Syntax* Std\_ReturnType LdCom\_TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

dLdCom\_TriggerTransmit shall only be available if at least one LdComIPdu has Ld-

32 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

*Return value* None

*Available via* LdCom.h

<span id="page-31-0"></span>**8.4.8 LdCom\_TriggerTransmit**

*Upstream requirements:* [SRS\\_Com\\_02111](#page-13-2)

*Service Name* LdCom\_TriggerTransmit

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* LdCom.h

*Upstream requirements:* [SRS\\_Com\\_02111](#page-13-2)

ComTxTriggerTransmit configured.c

<span id="page-31-2"></span>**[SWS\_LdCom\_00047]**

*Sync/Async* Synchronous

)

c

d

c

<span id="page-32-0"></span>**8.5 Scheduled functions**

<span id="page-32-1"></span>**8.6 Expected interfaces**

<span id="page-32-2"></span>**8.6.1 Mandatory interfaces**

<span id="page-32-3"></span>**8.6.2 Optional interfaces**

<span id="page-32-4"></span>**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

[02110](#page-13-1)

*API Function Header File Description*

In this chapter all interfaces required from other modules are listed.

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-32-5"></span>**[SWS\_LDCOM\_00035] Definition of optional interfaces requested by module Ld**

*Upstream requirements:* [SRS\\_BSW\\_00384,](#page-12-6) [SRS\\_Com\\_02108,](#page-12-3) [SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_-](#page-13-1)

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

See [Table](#page-0-0) [7.1:](#page-0-0) API to Parameter mapping for the configuration of the actual API names.

33 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

Det\_ReportError Det.h Service to report development errors. PduR\_LdComTransmit PduR\_LdCom.h Requests transmission of a PDU.

None.

None.

**Com**

d

c

of the module.

<span id="page-33-0"></span>**8.6.3.1 LdComCbkCopyTxData**

*Status:* DRAFT

*Sync/Async* Synchronous

*Parameters (inout)* None

*Upstream requirements:* [SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114](#page-13-0)

*Service Name* <LdComUser\_LdComCbkCopyTxData> (draft)

)

*Syntax* BufReq\_ReturnType <LdComUser\_LdComCbkCopyTxData> (

const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

*Reentrancy* Non Reentrant for same LdComUserCbkHandleId, otherwise Reentrant

CbkHandleIdType LdComUserCbkHandleId,

I-PDU

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

*Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

34 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr

**Tags:** atp.Status=draft *Available via* LdComUserHeaderInclude ([ECUC\_LdCom\_xxx04])

LdComUserCbkHandleId LdCom user callback handle Id corresponding to the transmitted

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

to determine the size of the following CFs.

retry Will not be handled by LdCom and its upper layer.

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

**CbkCopyTxData>**

*Parameters (in)*

d

c

<span id="page-33-1"></span>**[SWS\_LDCOM\_91001] Definition of configurable interface <LdComUser\_LdCom**

<span id="page-34-0"></span>**8.6.3.2 LdComCbkTpTxConfirmation**

)

<span id="page-34-1"></span>**8.6.3.3 LdComCbkStartOfReception**

)

*Upstream requirements:* [SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114](#page-13-0)

*Service Name* <LdComUser\_LdComCbkTpTxConfirmation> (draft) *Syntax* void <LdComUser\_LdComCbkTpTxConfirmation> (

**Tags:** atp.Status=draft *Available via* LdComUserHeaderInclude ([ECUC\_LdCom\_xxx04])

*Upstream requirements:* [SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114](#page-13-0)

*Service Name* <LdComUser\_LdComCbkStartOfReception> (draft)

*Syntax* BufReq\_ReturnType <LdComUser\_LdComCbkStartOfReception> ( CbkHandleIdType LdComUserCbkHandleId,

> const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

*Reentrancy* Non Reentrant for same LdComUserCbkHandleId, otherwise Reentrant

Std\_ReturnType result

*Reentrancy* Non Reentrant for same LdComUserCbkHandleId, otherwise Reentrant

**CbkTpTxConfirmation>**

d

c

d

*Status:* DRAFT

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**CbkStartOfReception>**

*Status:* DRAFT

*Sync/Async* Synchronous

*Parameters (in)*

<span id="page-34-2"></span>**[SWS\_LDCOM\_91002] Definition of configurable interface <LdComUser\_LdCom**

CbkHandleIdType LdComUserCbkHandleId,

I-PDU

*Description* This function is called after a Signal has been transmitted via the TP-API on its network.

<span id="page-34-3"></span>**[SWS\_LDCOM\_91003] Definition of configurable interface <LdComUser\_LdCom**

5

35 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

successful

LdComUserCbkHandleId LdCom user callback handle Id corresponding to the transmitted

result E\_OK - transmission successful E\_NOT\_OK - transmission not

4

TpSduLength Total length of the N-SDU to be received.

protocol module.

shall be indicated by bufferSizePtr.

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

aborted. bufferSizePtr remains unchanged.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

<span id="page-35-1"></span>**[SWS\_LDCOM\_91004] Definition of configurable interface <LdComUser\_LdCom**

Length equal to 0. **Tags:** atp.Status=draft *Available via* LdComUserHeaderInclude ([ECUC\_LdCom\_xxx04])

*Upstream requirements:* [SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114](#page-13-0)

*Service Name* <LdComUser\_LdComCbkCopyRxData> (draft)

)

*Syntax* BufReq\_ReturnType <LdComUser\_LdComCbkCopyRxData> (

const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Reentrancy* Non Reentrant for same LdComUserCbkHandleId, otherwise Reentrant

CbkHandleIdType LdComUserCbkHandleId,

*Parameters (in)* LdComUserCbkHandleId LdCom user callback handle Id corresponding to the received I-PDU 5

36 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-35-0"></span>**8.6.3.4 LdComCbkCopyRxData**

*Status:* DRAFT

*Sync/Async* Synchronous

**CbkCopyRxData>**

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

*Parameters (in)*

c

d

*Parameters (inout)* None

LdComUserCbkHandleId LdCom user callback handle Id corresponding to the I-PDU info Pointer to a PduInfoType structure containing the payload data

> (without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

will be used to compute the Block Size (BS) in the transport

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

4

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining data is written to the position indicated by bufferSizePtr.

<span id="page-36-1"></span>**[SWS\_LDCOM\_91005] Definition of configurable interface <LdComUser\_LdCom**

CbkHandleIdType LdComUserCbkHandleId,

result Result of the reception.

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

37 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

I-PDU

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

**Tags:** atp.Status=draft *Available via* LdComUserHeaderInclude ([ECUC\_LdCom\_xxx04])

*Upstream requirements:* [SRS\\_Com\\_02109,](#page-13-3) [SRS\\_Com\\_02114](#page-13-0)

*Service Name* <LdComUser\_LdComCbkTpRxIndication> (draft) *Syntax* void <LdComUser\_LdComCbkTpRxIndication> (

)

Std\_ReturnType result

transmission was successful or not.

**Tags:** atp.Status=draft *Available via* LdComUserHeaderInclude ([ECUC\_LdCom\_xxx04])

*Reentrancy* Non Reentrant for same LdComUserCbkHandleId, otherwise Reentrant

*Parameters (inout)* None

<span id="page-36-0"></span>**8.6.3.5 LdComCbkTpRxIndication**

**CbkTpRxIndication>**

*Status:* DRAFT

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Parameters (in)*

c

d

c

info Provides the source buffer (SduDataPtr) and the number of bytes

layer. Each call to this function provides the next part of the I-PDU data. The size of the

LdComUserCbkHandleId LdCom user callback handle Id corresponding to the received

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

<span id="page-37-0"></span>**8.6.3.6 LdComCbkRxIndication**

*Status:* DRAFT

*Sync/Async* Asynchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**CbkTriggerTransmit>**

*Status:* DRAFT

*Sync/Async* Synchronous

**CbkRxIndication>**

d

c

d

<span id="page-37-2"></span>**[SWS\_LDCOM\_91006] Definition of configurable interface <LdComUser\_LdCom**

*Upstream requirements:* [SRS\\_Rte\\_00246,](#page-13-4) [SRS\\_Com\\_02110,](#page-13-1) [SRS\\_Com\\_02114](#page-13-0)

const PduInfoType\* PduInfoPtr

*Reentrancy* Non Reentrant for same LdComUserCbkHandleId, otherwise Reentrant

*Description* Indication of a received PDU from a lower layer communication interface module.

CbkHandleIdType LdComUserCbkHandleId,

*Parameters (in)* LdComUserCbkHandleId LdCom user callback handle Id corresponding to received I-PDU

<span id="page-37-3"></span>**[SWS\_LDCOM\_91007] Definition of configurable interface <LdComUser\_LdCom**

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

*Service Name* <LdComUser\_LdComCbkRxIndication> (draft) *Syntax* void <LdComUser\_LdComCbkRxIndication> (

**Tags:** atp.Status=draft *Available via* LdComUserHeaderInclude ([ECUC\_LdCom\_xxx04])

*Upstream requirements:* [SRS\\_Com\\_02111,](#page-13-2) [SRS\\_Com\\_02114](#page-13-0)

*Service Name* <LdComUser\_LdComCbkTriggerTransmit> (draft)

)

*Syntax* Std\_ReturnType <LdComUser\_LdComCbkTriggerTransmit> (

*Reentrancy* Non Reentrant for same LdComUserCbkHandleId, otherwise Reentrant

PduInfoType\* PduInfoPtr

CbkHandleIdType LdComUserCbkHandleId,

*Parameters (in)* LdComUserCbkHandleId LdCom user callback handle Id corresponding to the ID of the

5

38 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

SDU that is requested to be transmitted

)

<span id="page-37-1"></span>**8.6.3.7 LdComCbkTriggerTransmit**

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

4

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

**Tags:** atp.Status=draft *Available via* LdComUserHeaderInclude ([ECUC\_LdCom\_xxx04])

*Upstream requirements:* [SRS\\_Com\\_02044,](#page-12-4) [SRS\\_Com\\_02114](#page-13-0)

*Service Name* <LdComUser\_LdComCbkTxConfirmation> (draft) *Syntax* void <LdComUser\_LdComCbkTxConfirmation> (

)

Std\_ReturnType result

failure to transmit a PDU. **Tags:** atp.Status=draft *Available via* LdComUserHeaderInclude ([ECUC\_LdCom\_xxx04])

*Reentrancy* Non Reentrant for same LdComUserCbkHandleId, otherwise Reentrant

<span id="page-38-0"></span>**8.6.3.8 LdComCbkTxConfirmation**

**CbkTxConfirmation>**

*Status:* DRAFT

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Parameters (in)*

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

<span id="page-38-1"></span>**[SWS\_LDCOM\_91008] Definition of configurable interface <LdComUser\_LdCom**

CbkHandleIdType LdComUserCbkHandleId,

*Parameters (inout)* None *Parameters (out)* None

c

d

c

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

39 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-39-0"></span>**8.7 Service Interfaces**

40 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

None.

PduR\_LdComTransmit(Std\_ReturnType, PduIdType,

E\_OK()

LdCom\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

BUFREQ\_OK()

LdCom\_TpTxConfirmation(PduIdType, Std\_ReturnType)

const PduInfoType\*)

<span id="page-40-0"></span>**9 Sequence diagrams**

<span id="page-40-1"></span>**9.1 Transmission**

loop until all segments transmitted

<LdComUser\_LdComCbkCopyTxData> (CbkHandleIdType, BufReq\_ReturnType, const PduInfoType\*, const RetryInfoType\*, PduLengthType\*\*)

<LdComUser\_LdComCbkTpTxConfirmation> (CbkHandleIdType, Std\_ReturnType)

E\_OK()

LdCom\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

BUFREQ\_OK()

<span id="page-40-2"></span>**9.1.1 TP-API**

«module» LdComUser

This chapter contains sequence charts showing the involvement of LdCom into inter-

«module» LdCom

**Figure 9.1: Transmission via TP-API**

41 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

actions between its users (e.g. RTE, SwCluC LdCom Proxy) and PduR.

AUTOSAR CP R24-11

«module» PduR

E\_OK()

PduR\_LdComTransmit(Std\_ReturnType, PduIdType, const

LdComTxConfirmation(PduIdType, Std\_ReturnType)

E\_OK()

E\_OK()

LdCom\_TxConfirmation(PduIdType, Std\_ReturnType)

LdCom\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

PduR\_LdComTransmit(Std\_ReturnType, PduIdType, const

«module» LdCom

**Figure 9.2: Transmission via IF-API**

«module» LdCom

**Figure 9.3: TriggerTransmit**

42 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

PduInfoType\*)

PduInfoType\*)

<span id="page-41-0"></span>**9.1.2 IF-API**

«module» LdComUser

opt TxConfirmation

<span id="page-41-1"></span>**9.1.3 TriggerTransmit**

«module» LdComUser

opt

opt

E\_OK()

E\_OK()

<LdComUser\_LdComCbkTriggerTransmit> (CbkHandleIdType, Std\_ReturnType, PduInfoType\*\*)

<LdComUser\_LdComCbkTxConfirmation> (CbkHandleIdType, Std\_ReturnType)

E\_OK()

LdCom\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

<LdComUser\_LdComCbkTxConfirmation> (CbkHandleIdType, Std\_ReturnType)

LdCom\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

AUTOSAR CP R24-11

«module» PduR

«module» PduR

«module» LdCom

**Figure 9.4: Reception via TP-API**

**Figure 9.5: Reception via IF-API**

43 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

«module» LdCom

LdCom\_TpRxIndication(PduIdType, Std\_ReturnType)

BUFREQ\_OK()

BUFREQ\_OK()

LdCom\_RxIndication(PduIdType, const PduInfoType\*)

PduLengthType, PduLengthType\*)

LdCom\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

LdCom\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*,

<span id="page-42-0"></span>**9.2 Reception**

loop until all segments received

<span id="page-42-2"></span>**9.2.2 IF-API**

«module» LdComUser

<LdComUser\_LdComCbkTpRxIndication> (CbkHandleIdType, Std\_ReturnType)

<LdComUser\_LdComCbkCopyRxData> (CnkHandleIdType, BufReq\_ReturnType, const PduInfoType\*, PduLengthType\*\*)

BUFREQ\_OK()

BUFREQ\_OK()

<LdComUser\_LdComCbkRxIndication>(CbkHandleIdType, const PduInfoType\*)

<LdComUser\_LdComCbkStartOfReception> (CbkHandleIdType, BufReq\_ReturnType, const PduInfoType\*, PduLengthType, PduLengthType\*\*)

<span id="page-42-1"></span>**9.2.1 TP-API**

«module» LdComUser AUTOSAR CP R24-11

«module» PduR

> «module» PduR

<span id="page-43-0"></span>**10 Configuration specification**

<span id="page-43-1"></span>**10.1 How to read this chapter**

**Module Name** LdCom

**Post-Build Variant Support** true

LdCom.

SWS BSW General].

<span id="page-43-3"></span>**10.2.1 LdCom**

**Included Containers**

c

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-43-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-43-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3,](#page-8-4)

The following chapters summarize all configuration parameters. The detailed meanings

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[LdComConfig](#page-44-1) 1 This container contains the configuration parameters and sub

[LdComGeneral](#page-45-2) 1 Contains the general configuration parameters of the LdCom module.

44 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-43-4"></span>containers of the AUTOSAR LdCom module.

intend to leave Chapter [10.1](#page-43-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-62-0) specifies published information of the module LdCom.

<span id="page-43-2"></span>**10.2 Containers and configuration parameters**

**[ECUC\_LdCom\_00001] Definition of EcucModuleDef LdCom** d

**Description** Configuration of the AUTOSAR LdCom module.

**Container Name Multiplicity Scope / Dependency**

of the parameters describe Chapter [7](#page-14-0) and Chapter [8.](#page-21-0)

LdComVersionInfoApi: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

LdComDevErrorDetect: EcucBooleanParamDef defaultValue = false

AUTOSARParameterDefinition: EcucDefinitionCollection

LdCom: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+module

+container

+subContainer

<span id="page-44-0"></span>**10.2.2 LdComConfig**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

d

c

LdComConfig: EcucParamConfContainerDef

LdComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Container Name** LdComConfig **Parent Container** [LdCom](#page-43-4)

LdComGeneral: EcucParamConfContainerDef

**Figure 10.1: Configuration LdCom**

**[ECUC\_LdCom\_00003] Definition of EcucParamConfContainerDef LdComConfig**

**Description** This container contains the configuration parameters and sub containers of the

[LdComIPdu](#page-46-1) 0..\* Contains the configuration parameters of the LdCom's signal

modules.

45 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

[LdComUserModule](#page-50-1) 0..\* Contains the configuration parameters of the LdCom user

(IPdu) inside LdCom.

**Tags:** atp.Status=draft

<span id="page-44-1"></span>AUTOSAR LdCom module.

**Container Name Multiplicity Scope / Dependency**

+container

**[ECUC\_LdCom\_00004] Definition of EcucParamConfContainerDef LdComGen-**

<span id="page-45-3"></span>**[ECUC\_LdCom\_00020] Definition of EcucBooleanParamDef LdComDevErrorDe-**

<span id="page-45-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

46 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

**Pre-compile time** X All Variants

**Description** Contains the general configuration parameters of the LdCom module.

[LdComDevErrorDetect](#page-45-1) 1 [\[ECUC\\_LdCom\\_00020\]](#page-45-3) [LdComVersionInfoApi](#page-46-2) 1 [\[ECUC\\_LdCom\\_00012\]](#page-46-3)

**Description** Switches the development error detection and notification on or off.

**Parameter Name Multiplicity ECUC ID**

<span id="page-45-0"></span>**10.2.3 LdComGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

<span id="page-45-2"></span>**Container Name** LdComGeneral **Parent Container** [LdCom](#page-43-4)

**Parameter Name** LdComDevErrorDetect **Parent Container** [LdComGeneral](#page-45-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**eral** d

c

c

**tect** d

<span id="page-46-3"></span>**[ECUC\_LdCom\_00012] Definition of EcucBooleanParamDef LdComVersionInfo**

<span id="page-46-2"></span>**Pre-compile time** X All Variants

**Description** Activate/Deactivate the version information API (LdCom\_GetVersionInfo). • True: version information API activated • False: version information API deactivated

**Link time** –

**Post-build time** –

**[ECUC\_LdCom\_00006] Definition of EcucParamConfContainerDef LdComIPdu** d

**Description** Contains the configuration parameters of the LdCom's signal (IPdu) inside LdCom.

**Parameter Name Multiplicity ECUC ID**

[LdComApiType](#page-47-0) 1 [\[ECUC\\_LdCom\\_00002\]](#page-47-1) [LdComHandleId](#page-47-2) 1 [\[ECUC\\_LdCom\\_00005\]](#page-47-3) [LdComIPduDirection](#page-47-4) 1 [\[ECUC\\_LdCom\\_00007\]](#page-47-5) [LdComPduRef](#page-48-0) 1 [\[ECUC\\_LdCom\\_00010\]](#page-48-1) [LdComSystemTemplateSignalRef](#page-48-2) 0..1 [\[ECUC\\_LdCom\\_00011\]](#page-48-3)

47 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-46-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Api** d

c

**Parameter Name** LdComVersionInfoApi **Parent Container** [LdComGeneral](#page-45-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

<span id="page-46-0"></span>**10.2.4 LdComIPdu**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** LdComIPdu **Parent Container** [LdComConfig](#page-44-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

VARIANT-POST-BUILD

<span id="page-47-1"></span>**[ECUC\_LdCom\_00002] Definition of EcucEnumerationParamDef LdComApiType**

**Description** Defines if this I-PDU is a normal I-PDU that shall be sent unfragmented or if this is a

**Range** LDCOM\_IF sent or received via interface API.

**Post-build time** –

<span id="page-47-3"></span>**[ECUC\_LdCom\_00005] Definition of EcucIntegerParamDef LdComHandleId** d

**Description** This is the ID used by the LdCom users (e.g. RTE) to invoke LdCom. A corresponding

**Pre-compile time** X All Variants

same ID is used for invocations by PduR.

**Link time** –

**Post-build time** –

<span id="page-47-5"></span>**[ECUC\_LdCom\_00007] Definition of EcucEnumerationParamDef LdComIPduDi-**

**Description** The direction defines if this IPdu, and therefore the contributing signal, shall be sent or

<span id="page-47-4"></span>5

48 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

withAuto = true

received.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

This setting is used by RTE to invoke the proper API.

<span id="page-47-0"></span>large I-PDU that shall be sent via the Transport Protocol of the underlying bus.

LDCOM\_TP sent or received via transport protocol API.

<span id="page-47-2"></span>shortName is created, which is used for the invocations of the users (e.g. RTE). The

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

d

c

c

**rection** d

**Parameter Name** LdComApiType **Parent Container** [LdComIPdu](#page-46-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** LdComHandleId **Parent Container** [LdComIPdu](#page-46-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** LdComIPduDirection

**Parent Container** [LdComIPdu](#page-46-1)

**Value Configuration Class**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-48-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

49 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

LDCOM\_SEND –

**Post-build time** –

<span id="page-48-1"></span>**[ECUC\_LdCom\_00010] Definition of EcucReferenceDef LdComPduRef** d

**Post-build time** –

<span id="page-48-3"></span>**[ECUC\_LdCom\_00011] Definition of EcucForeignReferenceDef LdComSystem**

**Description** Reference to the ISignalToIPduMapping that contains a reference to the ISignal

<span id="page-48-2"></span>(System Template).

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** LdComPduRef **Parent Container** [LdComIPdu](#page-46-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Parent Container** [LdComIPdu](#page-46-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**TemplateSignalRef** d

**Post-Build Variant Value** false

**Description** Reference to the global Pdu.

**Parameter Name** LdComSystemTemplateSignalRef

**Value Configuration Class**

c

c

**Type** EcucEnumerationParamDef

**Range** LDCOM\_RECEIVE –

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: UnlimitedInteger [0..1] + transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: UnlimitedInteger [0..1]

LDCOM\_RECEIVE: EcucEnumerationLiteralDef

LDCOM\_TP: EcucEnumerationLiteralDef

LDCOM\_IF: EcucEnumerationLiteralDef

+destination

LDCOM\_SEND: EcucEnumerationLiteralDef

System Template

Identifiable

PduLength: EcucIntegerParamDef min = 0 max = 4294967295

4

LdComHandleId: EcucIntegerParamDef

LdComPduRef: EcucReferenceDef

+subContainer +parameter

lowerMultiplicity = 0 upperMultiplicity = 1

LdComIPduDirection: EcucEnumerationParamDef

LdComApiType: EcucEnumerationParamDef

LdComSystemTemplateSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

+literal

+literal

+literal

+literal

**Figure 10.2: Configuration LdComIPdu**

50 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

+reference

+parameter

+parameter

**Scope / Dependency** scope: ECU

(See also [\[11,](#page-8-11) TPS SystemTemplate])

LdComConfig: EcucParamConfContainerDef

LdComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

c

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

**[ECUC\_LdCom\_00029] Definition of EcucParamConfContainerDef LdComUser**

<span id="page-50-1"></span>**Pre-compile time** X All Variants

**Description** Contains the configuration parameters of the LdCom user modules. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Link time** –

**Post-build time** –

[LdComUserModuleCnfRef](#page-51-0) 1 [\[ECUC\\_LdCom\\_00032\]](#page-51-1)

51 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

+systemSignal 0..1

LdComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

**temTemplateSystemSignalRef)**

<span id="page-50-0"></span>**10.2.5 LdComUserModule**

**Container Name** LdComUserModule **Parent Container** [LdComConfig](#page-44-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Module**

d

*Status:* DRAFT

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

LdComSystemTemplateSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

ComSystemTemplateSystemSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

<span id="page-51-1"></span>**[ECUC\_LdCom\_00032] Definition of EcucUriReferenceDef LdComUserModule**

**Pre-compile time** X All Variants

**No Included Containers**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

user(s) in the model.

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** LdComUserModuleCnfRef **Parent Container** [LdComUserModule](#page-50-1)

**Description** Reference to the LdCom user module configuration.

<span id="page-51-0"></span>**Tags:** atp.Status=draft

**Type** Reference to destinationUri [LdComUserUriDefSet/](#page-55-2)[LdComUser](#page-55-3)

**Link time** –

**Post-build time** –

The concept of "Software Clusters" enables the splitting of the software of an AU-TOSAR Classic Platform Architecture into smaller units has an impact on the LdCom module as well. In fact, the LdCom module can now have an arbitrary of users (RTE, SwCluC, and CDD), and therefore relies on the usage of URI References (See [\[12,](#page-8-12) Specification of ECU Configuration], Section URI Reference) to link the LdCom to its

To guarantee the compatibility between configurations of the LdCom module and its users, the LdComUserUriDefSet (see ECUC\_LdCom\_00034 :) defines the required parameters and containers. This means, an LdCom user shall configure LdComUser-ModuleCnf container (including its sub-containers), which holds the configuration of

An LdCom user may span over one or multiple ECUC partitions. However, it is an implementation specific decision of the respective LdCom user how this can be achieved.

52 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

the LdCom IPdus it transmits and receives (via dedicated notification callbacks).

Two different architecture patterns therefore apply:

• ECUC Partition specific LCom user

c

d

c

**CnfRef**

**Figure 10.4: ECUC Partition specific LdCom user Overview**

With this approach, the LdCom user module provides dedicated instances for each configured partition, on which LdCom (notification callback) invocations shall take place. However, this mandates that the LdCom user provides multiple main functions, each one bound to the relevant partition. The LdCom user's notification callbacks are invoked in the context of one partition only. Identification of the partition context can be

53 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

done with a simple "callback function partition" lookup table.

• ECUC Partition agnostic LdCom user

**Figure 10.5: ECUC Partition agnostic LCom user Overview**

In this architecture pattern, the LdCom user is partition independent and therefore has to provide one common set of notification callbacks, which are invoked in the context of different partitions. Furthermore, it shall provide a reentrant implementation of the

54 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

notification callbacks for different LdComIPdus on different ECUC partitions.

System Template

CoreCommunication::ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: UnlimitedInteger [0..1] + transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: UnlimitedInteger [0..1]

LdComUserSystemTemplateSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

LdComSystemTemplateSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

LdComUserCbkHandleId: EcucIntegerParamDef symbolicNameValue = true

LdComUserCallbackType: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

LdComUserCallbackName: EcucFunctionNameDef lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535

+parameter

+reference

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

55 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

LdComUserCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+reference

LdComUserCallbackRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

LdComUser: EcucDestinationUriDef

:EcucDestinationUriPolicy destinationUriNestingContract = vertexOfTargetContainer

+destinationUriPolicy

+destinationUriDef

+subContainer

+subContainer

+parameter

+subContainer

+destinationUri +destinationUri

LdComUserUriDefSet: EcucDestinationUriDefSet AUTOSAR CP R24-11

Identifiable

<span id="page-55-0"></span>**10.2.6 LdComUserUriDefSet**

**Included EcucDestinationUriDefs**

**Configuration Parameters**

**Included Containers**

**ModuleCnf** d

**EcucDestinationUriDefSet Name** LdComUserUriDefSet

**Name Description**

**EcucDestinationUriDef Name** LdComUser

<span id="page-55-1"></span>**10.2.7 LdComUserModuleCnf**

**Container Name** LdComUserModuleCnf

**Destination Uri Definition** [LdComUser](#page-55-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Parent Container** RteLdComUser, SwCluCLdComProxyBaseSocket

**Description** Contains the configuration parameters of the LdCom user module.

**Link time** –

**Post-build time** –

5

56 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

**Destination Uri Definition Set** [LdComUserUriDefSet](#page-55-2)

**destinationUriNestingContract** vertexOfTargetContainer

**DefSet** d

c

c

**[ECUC\_LdCom\_00034] Definition of EcucDestinationUriDefSet LdComUserUri**

[LdComUser](#page-55-3) Defines the configuration container content of the LdCom user modules relevant

**[ECUC\_LdCom\_00035] Definition of EcucDestinationUriDef LdComUser** d

**Description** Defines the configuration container content of the LdCom user modules relevant

[LdComUserModuleCnf](#page-55-4) 0..1 Contains the configuration parameters of the LdCom user

module.

<span id="page-55-5"></span>**[ECUC\_LdCom\_00030] Definition of EcucParamConfContainerDef LdComUser**

<span id="page-55-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE,

VARIANT-POST-BUILD

**Description** Defines the set of DestinationUriDefs for the LdCom module.

<span id="page-55-2"></span>settings.

<span id="page-55-3"></span>settings.

**Container Name Multiplicity Scope / Dependency**

4

[LdComUserCallback](#page-57-1) 0..\* This container defines a LdCom callback function for a LdCom IPdu. [LdComUserIPdu](#page-59-1) 0..\* Contains the configuration parameters for the LdCom's signal

<span id="page-56-1"></span>**[ECUC\_LdCom\_00027] Definition of EcucStringParamDef LdComUserHeaderIn-**

**Description** Defines the header file where the LdLom user provides the function declarations for

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

For SwCluC, a LdCom user is represented by one or several SwCluCLdComBaseSock-

Effectively, a Base Socket links a fixed set of notification callbacks in the LdCom to a specific ECUC partition in the Application Software Cluster. As consequence, this

57 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

• requires direct access to the LdCom APIs initiating transmission requests

ets. A Base Socket is required for each partition, in which the LdCom user

• provides notification callbacks w.r.t transmission and reception

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Pre-compile time** X VARIANT-PRE-COMPILE,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-56-0"></span>configured callbacks.

(LdComIPdu) inside a LdCom user module.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** LdComUserHeaderInclude **Parent Container** [LdComUserModuleCnf](#page-55-4)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

[LdComUserHeaderInclude](#page-56-0) 0..1 [\[ECUC\\_LdCom\\_00027\]](#page-56-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

Note:

means:

**clude** d

The LdCom LowProxy has to map each LdComUserIPdu via LdComUserSystemTemplateSignalRef to an LdComIPdu. There is one LdComUserModuleCnf associated to a SwCluCLdComBaseSocket per EcucPartition. This having the effect that there is also a dedicated range of Handle IDs per EcucPartition, easing the check that IDs are

• The LdCom shall provide its APIs for transmission requests of the relevant LdCom IPdus on the ECUC partition configured in the Base Socket. (Please note that a bottom-up approach, where the LdCom configures on which ECUC partitions

• The LdCom High Proxy shall provide a compatible configuration structure and content for the RTE. It derives its configuraton of LdCom IPdus from the LdCom. For the partition assignment, the LdCom High Proxy creates "virtual" main functions (Rx/Tx) and maps the LdCom IPdus to them. These main functions exist

The system must provide the required ECUC partitions in the Application and Host Software Cluster. A requirement, which must be considered during system design

**[ECUC\_LdCom\_00022] Definition of EcucParamConfContainerDef LdComUser**

<span id="page-57-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

uniquely configured for LdComIPdus.

<span id="page-57-0"></span>**10.2.8 LdComUserCallback**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** LdComUserCallback **Parent Container** [LdComUserModuleCnf](#page-55-4)

**Callback** d

which LdCom IPdus are provided, is also possible).

only in the configuration but do not have an implementation.

**Description** This container defines a LdCom callback function for a LdComIPdu.

**Parameter Name Multiplicity ECUC ID**

**Post-build time** –

[LdComUserCallbackName](#page-58-0) 1 [\[ECUC\\_LdCom\\_00023\]](#page-58-1) [LdComUserCallbackType](#page-58-2) 1 [\[ECUC\\_LdCom\\_00025\]](#page-58-3)

58 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-58-1"></span>**[ECUC\_LdCom\_00023] Definition of EcucFunctionNameDef LdComUserCallback**

**Post-build time** –

**Post-build time** –

LDCOM\_RX\_START\_OF\_

RECEPTION

LDCOM\_TP\_TX\_ CONFIRMATION

<span id="page-58-3"></span>**[ECUC\_LdCom\_00025] Definition of EcucEnumerationParamDef LdComUser**

5

59 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-58-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

LDCOM\_RX\_INDICATION LdComCbkRxIndication callback indicates a

LDCOM\_TP\_COPY\_RX\_DATA LdComCbkCopyRxData callback to provide the

LDCOM\_TP\_RX\_INDICATION LdComCbkTpRxIndication callback called after

LDCOM\_TX\_CONFIRMATION LdComCbkTxConfirmation callback which is

interface module.

the upper layer. LDCOM\_TP\_COPY\_TX\_DATA LdComCbkCopyTxData callback to acquire the

TP-API on its network.

<span id="page-58-2"></span>received PDU from a lower layer communication

LdComCbkStartOfReception callback called at

received data of an I-PDU segment (N-PDU) to

an I-PDU has been received via the TP API

LdComCbkTpTxConfirmation callback called after a Signal has been transmitted via the

called when the lower layer communication interface module confirms the transmission of a PDU, or the failure to transmit a PDU.

the start of receiving an N-SDU.

transmit data of an I-PDU segment.

**Name** d

**Parameter Name** LdComUserCallbackName **Parent Container** [LdComUserCallback](#page-57-1)

**Type** EcucFunctionNameDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** LdComUserCallbackType **Parent Container** [LdComUserCallback](#page-57-1)

**Description** The type of the LdCom callback

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**CallbackType** d

**Range**

**Multiplicity** 1

c

**Description** The name of the callback function to be called.

LdComCbkTxConfirmation callback which is called when the lower layer communication interface module confirms the transmission of a PDU, or the failure to transmit a PDU.

4

**Post-build time** –

**Post-build time** –

**[ECUC\_LdCom\_00028] Definition of EcucParamConfContainerDef LdComUser**

**Description** Contains the configuration parameters for the LdCom's signal (LdComIPdu) inside a Ld

60 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

**Link time** –

[LdComUserCbkHandleId](#page-60-0) 1 [\[ECUC\\_LdCom\\_00026\]](#page-60-1) [LdComUserCallbackRef](#page-60-2) 0..\* [\[ECUC\\_LdCom\\_00024\]](#page-60-3) [LdComUserSystemTemplateSignalRef](#page-61-0) 1 [\[ECUC\\_LdCom\\_00033\]](#page-61-1)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-59-1"></span>Com user module.

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

LDCOM\_TX\_TRIGGER\_

TRANSMIT

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** LdComUserIPdu **Parent Container** [LdComUserModuleCnf](#page-55-4)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Multiplicity Configuration Class**

<span id="page-59-0"></span>**10.2.9 LdComUserIPdu**

**Value Configuration Class**

c

**IPdu** d

VARIANT-POST-BUILD

<span id="page-60-1"></span>**[ECUC\_LdCom\_00026] Definition of EcucIntegerParamDef LdComUserCbkHan-**

<span id="page-60-0"></span>This is the ID used by LdCom to invoke callbacks of a LdCom user (Rte, ScCluC Ld Com Low Proxy or CDDs) using LdComUserCbkHandleId parameter respectively. A corresponding symbolic name reference is created, which may be used for the

**Pre-compile time** X VARIANT-PRE-COMPILE,

<span id="page-60-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Description** The numerical value used as the LdCom user callback handle Id.

invocations of the user.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

61 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-60-3"></span>**[ECUC\_LdCom\_00024] Definition of EcucReferenceDef LdComUserCallbackRef**

**dleId** d

c

d

c

**Parameter Name** LdComUserCbkHandleId **Parent Container** [LdComUserIPdu](#page-59-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** LdComUserCallbackRef **Parent Container** [LdComUserIPdu](#page-59-1)

**Type** Reference to [LdComUserCallback](#page-57-1)

**Description** Reference(s) to all callback(s) of this LdComIPdu.

<span id="page-61-1"></span>**[ECUC\_LdCom\_00033] Definition of EcucForeignReferenceDef LdComUserSys-**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** Reference to the ISignalToIPduMapping that contains a reference to the ISignal

**Link time** –

**Link time** –

**[SWS\_LdCom\_CONSTR\_00009]** dIf there exists a LdComUserIPdu with the Ld-ComIPduDirection set to LDCOM\_SEND and LdComApiType set to LDCOM\_TP which

**[SWS\_LdCom\_CONSTR\_00010]** dIf there exists a LdComUserIPdu with the Ld-ComIPduDirection set to LDCOM\_RECEIVE and LdComApiType set to LDCOM\_TP,

**[SWS\_LdCom\_CONSTR\_00011]** dIf there exists a LdComUserIPdu with the Ld-ComIPduDirection set to LDCOM\_RECEIVE and LdComApiType set to LDCOM\_IF,

62 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

**temTemplateSignalRef** d

**Multiplicity** 1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

references an ISignal, the respective

• <LdComUser\_LdComCbkCopyTxData>

Notification callbacks shall be configured too.c

• <LdComUser\_LdComCbkTpTxConfirmation>

• <LdComUser\_LdComCbkStartOfReception>

• <LdComUser\_LdComCbkCopyRxData>

• <LdComUser\_LdComTpRxIndication>

Notification callbacks shall be configured too.c

• <LdComUser\_LdComCbkRxIndication>

Notification callback shall be configured too.c

**Multiplicity Configuration Class**

**Value Configuration Class**

the respective

the respective

c

**Parameter Name** LdComUserSystemTemplateSignalRef

<span id="page-61-0"></span>(System Template).

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

**Parent Container** [LdComUserIPdu](#page-59-1)

<span id="page-62-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in [\[3,](#page-8-4) SWS BSW General].

63 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

<span id="page-63-0"></span>**A Not applicable requirements**

64 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

None at this point in time.

<span id="page-64-0"></span>**B Change history of AUTOSAR traceable items**

**TOSAR Release R22-11**

**TOSAR Release R23-11**

<span id="page-64-3"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-64-4"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-64-5"></span>**B.2.3 Deleted Specification Items in R23-11**

[COM\\_91004\]](#page-35-1) [\[SWS\\_LDCOM\\_91007\]](#page-37-3)

<span id="page-64-6"></span>**B.2.4 Added Constraints in R23-11**

<span id="page-64-7"></span>**B.2.5 Changed Constraints in R23-11**

none

none

none

none

No change history due to document migration.

<span id="page-64-1"></span>**B.1 Traceable item history of this document according to AU-**

<span id="page-64-2"></span>**B.2 Traceable item history of this document according to AU-**

[\[SWS\\_LDCOM\\_00020\]](#page-21-5) [\[SWS\\_LDCOM\\_00026\]](#page-24-4) [\[SWS\\_LDCOM\\_00027\]](#page-25-1) [\[SWS\\_LD-](#page-27-3)[COM\\_00029\]](#page-27-3) [\[SWS\\_LDCOM\\_00030\]](#page-28-1) [\[SWS\\_LDCOM\\_00033\]](#page-31-1) [\[SWS\\_LDCOM\\_00035\]](#page-32-5) [\[SWS\\_LDCOM\\_00052\]](#page-21-4) [\[SWS\\_LDCOM\\_91001\]](#page-33-1) [\[SWS\\_LDCOM\\_91003\]](#page-34-3) [\[SWS\\_LD-](#page-35-1)

65 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

Traceable item history of this document according to AUTOSAR Release R23-11

<span id="page-65-0"></span>**B.2.6 Deleted Constraints in R23-11**

**TOSAR Release R24-11**

<span id="page-65-2"></span>**B.3.1 Added Constraints in R24-11**

<span id="page-65-3"></span>**B.3.2 Changed Constraints in R24-11**

<span id="page-65-4"></span>**B.3.3 Deleted Constraints in R24-11**

<span id="page-65-5"></span>**B.3.4 Added Specification Items in R24-11**

<span id="page-65-6"></span>**B.3.5 Changed Specification Items in R24-11**

<span id="page-65-7"></span>**B.3.6 Deleted Specification Items in R24-11**

<span id="page-65-1"></span>**B.3 Traceable item history of this document according to AU-**

[\[ECUC\\_LdCom\\_00026\]](#page-60-1) [\[ECUC\\_LdCom\\_00027\]](#page-56-1) [\[ECUC\\_LdCom\\_00030\]](#page-55-5) [\[SWS\\_LD-](#page-21-5)

66 of 66 Document ID 655: AUTOSAR\_CP\_SWS\_LargeDataCOM

Traceable item history of this document according to AUTOSAR Release R24-11

none

none

none

none

none

none

[COM\\_00020\]](#page-21-5)