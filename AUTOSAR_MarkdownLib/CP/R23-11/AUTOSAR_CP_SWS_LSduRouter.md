**Document Title** Specification of Linklayer Sdu

**Document Change History**

1 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1094

Routing Module

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-16-0) 17

[7.1 L-SDU handling](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.1 L-SDU Reception to upper layer module](#page-18-0) . . . . . . . . . . . . . 19 [7.1.1.1 Communication Interface](#page-18-1) . . . . . . . . . . . . . . . . 19 [7.1.2 L-SDU Transmission from upper layer module\(s\)](#page-19-0) . . . . . . . . 20 [7.1.2.1 Communication Interface](#page-19-1) . . . . . . . . . . . . . . . . 20

[7.2 Zero Cost Operation](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3 State Management](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.4 Complex Driver Interaction](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5 Security Events](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.6 API parameter checking](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.7 Error Classification](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.7.1 Development Errors](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.7.2 Runtime Errors](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.7.3 Transient Faults](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.7.4 Production Errors](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.7.5 Extended Production Errors](#page-25-3) . . . . . . . . . . . . . . . . . . . . 26

[8 API specification](#page-26-0) 27

3 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

[8.1 Imported types](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2 Type definitions](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[5.1 File structure](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Code file structure](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.2 Header file structure](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 Version check](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.1 Limitations on supported functionality](#page-11-2) . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . 12

[1.1 AUTOSAR architecture](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 L-SDU Router module function overview](#page-7-0) . . . . . . . . . . . . . . . . . . 8 [1.3 L-SDU handling](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[8.2.1 LSduR\\_PBConfigType](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.2 LSduR\\_PBConfigIdType](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28 [8.2.3 LSduR\\_StateType](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3 Function definitions](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.1 General functions provided by the L-SDU Router](#page-28-1) . . . . . . . . 29 [8.3.1.1 LSduR\\_Init](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.1.2 LSduR\\_GetVersionInfo](#page-28-3) . . . . . . . . . . . . . . . . . . 29 [8.3.1.3 LSduR\\_GetConfigurationId](#page-29-0) . . . . . . . . . . . . . . . 30

[8.3.2 Configurable interfaces definitions for interaction with upper](#page-30-0)

[8.3.3 Configurable interfaces definitions for lower layer communi-](#page-31-1)

[8.4 Callback notifications](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.5 Scheduled functions](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.6 Expected interfaces](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.6.1 Mandatory interfaces](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [8.6.2 Optional interfaces](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.7 Service Interfaces](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[9 Sequence diagrams](#page-35-0) 36

[10 Configuration specification](#page-37-0) 38

[A Not applicable requirements](#page-50-0) 51

[B Change history of AUTOSAR traceable items](#page-51-0) 52

4 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

[lease R23-11](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [B.1.1 Added Specification Items in R23-11](#page-51-2) . . . . . . . . . . . . . . . 52 [B.1.2 Changed Specification Items in R23-11](#page-51-3) . . . . . . . . . . . . . 52

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-51-1)

[9.1 L-SDU transmission](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [9.2 L-SDU reception](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37

[10.1 How to read this chapter](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.1.1 Variants](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.2 Containers and configuration parameters](#page-38-0) . . . . . . . . . . . . . . . . . . 39 [10.2.1 LSduR](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [10.2.2 LSduRGeneral](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.2.3 LSduRConfig](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.2.4 LSduRPath](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [10.2.5 LSduRBswModules](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . 46 [10.3 Published Information](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50

[layer module](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[cation interface module interaction](#page-31-1) . . . . . . . . . . . . . . . . 32

[8.3.2.1 LSduR\\_<User:Up>Transmit](#page-30-1) . . . . . . . . . . . . . . . 31 [8.3.2.2 LSduR\\_<User:Up>ImmediateTransmit](#page-30-2) . . . . . . . . . 31 [8.3.2.3 LSduR\\_<User:Up>ReleaseRxBuffer](#page-31-0) . . . . . . . . . . 32

[8.3.3.1 LSduR\\_<User:Lo>RxIndication](#page-32-0) . . . . . . . . . . . . . 33 [8.3.3.2 LSduR\\_<User:Lo>TxConfirmation](#page-32-1) . . . . . . . . . . . 33 [8.3.3.3 LSduR\\_<User:Lo>TriggerTransmit](#page-33-0) . . . . . . . . . . . 34

[B.1.3 Deleted Specification Items in R23-11](#page-51-4) . . . . . . . . . . . . . . 52

5 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

6 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**Known Limitations**

• No content

<span id="page-6-0"></span>**1 Introduction and functional overview**

<Provider:Lo> APIs, e.g. EthIf, IEEE1722Tp;

Interface and the IEEE1722Tp module.

ware abstraction layer and communication service layer.

[Figure](#page-7-1) [1.1](#page-7-1) gives an overview of the AUTOSAR communication structure

ule types:

EthIf).

Please note:

the PDU Router.

<span id="page-6-1"></span>**1.1 AUTOSAR architecture**

the IEEE1722Tp module(see [\[1\]](#page-10-3)).

This specification describes the functionality, API and the configuration for the AU-TOSAR Basic Software module L-SDU Router. The L-SDU Router module provides services for routing L-SDUs (Link Layer Service Data Units) using the following mod-

• Communication interface modules, that use the <Provider:Up> or

The routing of L-SDUs is performed based on statically defined L-SDU identifiers. Thus, no L-SDU is routed dynamically during run-time, e.g. dependent on its payload.

The location of related modules can be "upper" (e.g. IEEE1722Tp) and/or "lower" (e.g.

• R23-11: The L-SDU Router act as pass-through module between the Ethernet

• After R23-11: The L-SDU Router will be extended to act as mandatory upper layer of all communication interface modules and as mandatory lower layer of all direct linked modules: PduR, <Bus>Nm, <Bus>Tp, <Bus>TSyn, XCPon<Bus>. The L-SDU Router will be extended to provide similar gateway functionality as

The L-SDU Router module is based on a generic approach of interfaced modules. The module that is interfaced is configured in the L-SDU Router module configuration.

The L-SDU Router act as pass-through module between the Ethernet Interface and

Please note: After R23-11 the L-SDU Router module will be extended to act as central module in the AUTOSAR communicaton structure between the communication hard-

7 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-7-1"></span>**Figure 1.1: Communication Structure**

<span id="page-7-2"></span>**Figure 1.2: Detailed L-SDU Router Structure**

8 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-7-0"></span>**1.2 L-SDU Router module function overview**

The detailed L-SDU Router module structure is shown in [Figure](#page-7-2) [1.2.](#page-7-2)

The L-SDU Router module mainly consists of two parts:

<span id="page-8-0"></span>**1.3 L-SDU handling**

for the EthIf\_Transmit).

1. L-SDU Forwarding

module.

**–** Routing L-SDU from source(s) to destination(s),

The following list summarizes the routing capabilities of LSduR:

• Transmission from upper layer

• Reception to upper layer

**–** Communication Interface

interface module.

**–** Communication Interface

to a local module.

• The **L-SDU Router routing paths**: static routing paths describing the routing attributes for each L-SDU to be routed. The routing paths can be (if supported) updated post-build loadable in the programming state of the ECU or selected when initializing the L-SDU Router by post-build selectable (see section [10.1.1\)](#page-37-2).

• The **L-SDU Router Engine**: the actual code performing routing actions according to the L-SDU Router routing paths. The L-SDU Router Engine has to deal with:

IEEE1722Tp\_RxIndication to IEEE1722Tp\_RxIndication,

L-SDUs are identified by static L-SDU IDs. The L-SDU Router module determines the destination of an L-SDU by using the L-SDU ID in a static configuration table. L-SDUs are used for the data exchange of the modules directly above the L-SDU Router module, e.g. the IEEE1722Tp module. The routing operation of the L-SDU Router module does not modify the L-SDU, it simply forwards the L-SDU to the destination

The L-SDU ID is set in the configuration that also implements the API. This will allow an efficient implementation of look-up tables in each module receiving an L-SDU ID (e.g. the L-SDU Router module's configuration contains the L-SDU ID for the LSduR\_ EthIfTxConfirmation, while EthIf module's configuration contains the L-SDU ID

∗ Singlecast (1:1) an L-SDU from a local module to a communication

∗ Singlecast (1:1) an L-SDU from a communication interface module

9 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**–** Translating the source L-SDU ID to the destination L-SDU ID (e.g. LSduR\_

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:** PDU Protocol Data Unit.

I-PDU ID I-PDU Identifier.

L-PDU ID L-PDU Identifier. SDU Service Data Unit.

L-SDU ID L-SDU identifier

ule that are not included in the [\[2,](#page-10-4) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the LSduR mod-

I-PDU Interaction Layer PDU. An I-PDU consists of data (buffer), length and I-PDU ID.

L-PDU is bus specific, e.g. Ethernet frame.

L-SDU ID and may L-PDU specific information transported via meta data.

L-SDU Router module can be utilized for internal routing purposes.

L-PDU Data Link Layer PDU. One or more I-PDUs are packed into one L-PDU. The

L-SDU Data link layer service data unit. An L-SDU consists of data(buffer), length,

L-SDU Router Module that transfers L-SDUs from one module to another module. The

Lower Layer Modules (Lo) Modules below the L-SDU Router. This layer includes the Ethernet

The SrcLo is always one. <DstLo> Lower layer Communication Interface module acting as a destination of the L-SDU. The DstLo may by one to many.

<Lo> Lower layer communication interface module. <Up> Upper layer communication Interface module

Upper Layer Modules (Up) Modules above the L-SDU Router. This layer usually includes IEEE1722Tp.

Communication Interface module. <SrcLo> Lower layer Communication Interface module acting as a source of the L-SDU.

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

10 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-3"></span>[1] Layered Software Architecture

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-7"></span>[5] Requirements on Gateway

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_TR\_BSWModuleList

AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR\_CP\_SRS\_Gateway

<span id="page-10-9"></span>[7] List of Basic Software Modules

<span id="page-10-2"></span>**3.2 Related specification**

quired specification for LSduR.

General], which is also valid for LSduR.

<span id="page-10-10"></span>[8] Specification of ECU Configuration

<span id="page-10-4"></span>[2] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-10-5"></span>[3] General Specification of Basic Software Modules

<span id="page-10-6"></span>[4] General Requirements on Basic Software Modules

<span id="page-10-8"></span>[6] Specification of IEEE1722 Transport Protocol Module AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-10-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-11-0"></span>**4 Constraints and assumptions**

• have mechanisms for signal extraction or conversion,

• make any L-SDU payload dependent routing decisions,

• Gateway functionality is excluded from the L-SDU router

• The L-SDU router interacts only with IEEE1722Tp and the EthIf

• have mechanisms for data integrity checking (like checksums),

In R23-11 the L-SDU Router is considered to act a pass-trough module between the

R23-11: The L-SDU Router is used in all ECUs where communication via IEEE1722Tp

After R23-11: The L-SDU Router is used in all ECUs where communication is neces-

12 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-11-1"></span>**4.1 Limitations**

The L-SDU Router module does not:

• change or modify the L-SDU,

IEEE1722Tp and the EthIf

module is necessary.

sary.

<span id="page-11-2"></span>**4.1.1 Limitations on supported functionality**

<span id="page-11-3"></span>**4.2 Applicability to car domains**

<span id="page-12-0"></span>**5 Dependencies to other modules**

• <Lo>\_Transmit (e.g. EthIf\_Transmit)

Communication Interface modules:

modules:

<span id="page-12-1"></span>**5.1 File structure**

<span id="page-12-2"></span>**5.1.1 Code file structure**

<span id="page-12-3"></span>**5.1.2 Header file structure**

Det.h.c*[\(SRS\\_BSW\\_00350\)](#page-14-2)*

of source code and configuration.

duR\_EthIf.h.

The L-SDU Router module depends on the APIs and capabilities of the used communication hardware abstraction layer modules and the used communication service layer

Upper layer modules which process I-PDUs originating from Communication Interface

For details refer to the Chapter 5.1.6 "Code file structure" in [\[3,](#page-10-5) SWS\_BSWGeneral].

The code file structure is not defined within this specification completely. However to

<span id="page-12-6"></span>**[CP\_SWS\_LSduR\_00001]**{DRAFT} dThe L-SDU Router module shall provide the functions used by the different modules in separate header files.c*[\(SRS\\_BSW\\_00415\)](#page-14-1)*

Example: If EthIf is used then the L-SDU Router module shall provide LS-

<span id="page-12-5"></span>**[CP\_SWS\_LSduR\_00002]**{DRAFT} dThe L-SDU Router implementation shall include

<span id="page-12-4"></span>**[CP\_SWS\_LSduR\_00003]**{DRAFT} dAll L-SDU Router header files shall contain a

This structure allows the separation between platform, compiler and implementation specific definitions and declarations from general definitions as well as the separation

13 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

modules. Basically the API functions required by the L-SDU Router module are:

• <Up>\_RxIndication (e.g. IEEE1722Tp\_RxIndication),

allow integration to other modules the following structure is needed.

software and specification version number.c*[\(SRS\\_BSW\\_00003\)](#page-14-3)*

• <Up>\_TxConfirmation (e.g. IEEE1722Tp\_TxConfirmation), )

For details refer to the chapter 5.1.8 "Version Check" in [\[3,](#page-10-5) SWS\_BSWGeneral].

14 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-13-0"></span>**5.2 Version check**

[\[CP\\_SWS\\_LSduR\\_00003\]](#page-12-4)

[\[CP\\_SWS\\_LSduR\\_91005\]](#page-27-3)

[\[CP\\_SWS\\_LSduR\\_00002\]](#page-12-5)

[\[CP\\_SWS\\_LSduR\\_91003\]](#page-26-4)

[\[CP\\_SWS\\_LSduR\\_91003\]](#page-26-4)

[\[CP\\_SWS\\_LSduR\\_91004\]](#page-27-2)

[\[CP\\_SWS\\_LSduR\\_00001\]](#page-12-6)

[\[CP\\_SWS\\_LSduR\\_91006\]](#page-28-4) [\[CP\\_SWS\\_LSduR\\_91007\]](#page-28-5)

[\[CP\\_SWS\\_LSduR\\_91007\]](#page-28-5) [\[CP\\_SWS\\_LSduR\\_91008\]](#page-29-1) [\[CP\\_SWS\\_LSduR\\_91009\]](#page-30-3) [\[CP\\_SWS\\_LSduR\\_91010\]](#page-30-4) [\[CP\\_SWS\\_LSduR\\_91011\]](#page-32-2) [\[CP\\_SWS\\_LSduR\\_91012\]](#page-31-2) [\[CP\\_SWS\\_LSduR\\_91013\]](#page-32-3) [\[CP\\_SWS\\_LSduR\\_91014\]](#page-33-4)

[\[CP\\_SWS\\_LSduR\\_00034\]](#page-24-4) [\[CP\\_SWS\\_LSduR\\_91001\]](#page-24-5)

[\[CP\\_SWS\\_LSduR\\_91006\]](#page-28-4) [\[CP\\_SWS\\_LSduR\\_91007\]](#page-28-5)

[\[CP\\_SWS\\_LSduR\\_91015\]](#page-34-3) [\[CP\\_SWS\\_LSduR\\_91016\]](#page-34-4)

[\[CP\\_SWS\\_LSduR\\_00035\]](#page-26-5) [\[CP\\_SWS\\_LSduR\\_00037\]](#page-37-3) [\[CP\\_SWS\\_LSduR\\_00038\]](#page-37-4) [\[CP\\_SWS\\_LSduR\\_00039\]](#page-37-5)

[\[CP\\_SWS\\_LSduR\\_00026\]](#page-22-0) [\[CP\\_SWS\\_LSduR\\_00027\]](#page-22-1) [\[CP\\_SWS\\_LSduR\\_00028\]](#page-22-2) [\[CP\\_SWS\\_LSduR\\_00029\]](#page-22-3) [\[CP\\_SWS\\_LSduR\\_00030\]](#page-22-4) [\[CP\\_SWS\\_LSduR\\_00031\]](#page-22-5) [\[CP\\_SWS\\_LSduR\\_00032\]](#page-22-6) [\[CP\\_SWS\\_LSduR\\_91005\]](#page-27-3)

[\[CP\\_SWS\\_LSduR\\_91006\]](#page-28-4) [\[CP\\_SWS\\_LSduR\\_91007\]](#page-28-5)

The following tables reference the requirements specified in [\[4,](#page-10-6) CP\_SRS\_BSWGeneral] and [\[5,](#page-10-7) CP\_SRS\_Gateway] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this

<span id="page-14-10"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[CP\\_SWS\\_LSduR\\_91003\]](#page-26-4) [\[CP\\_SWS\\_LSduR\\_91004\]](#page-27-2)

<span id="page-14-5"></span>**[SRS\_BSW\_00310]** API naming convention [\[CP\\_SWS\\_LSduR\\_00033\]](#page-23-1) [\[CP\\_SWS\\_LSduR\\_91006\]](#page-28-4)

<span id="page-14-0"></span>**6 Requirements Tracing**

<span id="page-14-3"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-14-13"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-14-6"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-14-2"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-14-14"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-14-8"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from

<span id="page-14-11"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-14-4"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-14-15"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-14-1"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

they require

post-build configuration

<span id="page-14-16"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-14-9"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

means that this requirement is not fulfilled by this document.

able to initialize variables and hardware in a separate initialization

Modules shall check passed API

Modules shall allow the enabling/ disabling of detection and reporting of

implemented by AUTOSAR Basic Software Modules shall be void

specifications shall specify at least in the description which other modules

multiple sets of parameters after code has been loaded and started

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

configuration structure as single

exclusively for one module shall be separated into a dedicated header file

5

15 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-14-12"></span><span id="page-14-7"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[CP\\_SWS\\_LSduR\\_91005\]](#page-27-3) **[SRS\_BSW\_00337]** Classification of development errors [\[CP\\_SWS\\_LSduR\\_91001\]](#page-24-5)

parameters for validity

development errors.

version and identification information

**Requirement Description Satisfied by**

[\[CP\\_SWS\\_LSduR\\_00035\]](#page-26-5) [\[CP\\_SWS\\_LSduR\\_91003\]](#page-26-4)

[\[CP\\_SWS\\_LSduR\\_00031\]](#page-22-5) [\[CP\\_SWS\\_LSduR\\_00038\]](#page-37-4)

[\[CP\\_SWS\\_LSduR\\_00036\]](#page-29-2) [\[CP\\_SWS\\_LSduR\\_00039\]](#page-37-5) [\[CP\\_SWS\\_LSduR\\_91004\]](#page-27-2) [\[CP\\_SWS\\_LSduR\\_91008\]](#page-29-1)

[\[CP\\_SWS\\_LSduR\\_00007\]](#page-17-1) [\[CP\\_SWS\\_LSduR\\_00008\]](#page-18-2) [\[CP\\_SWS\\_LSduR\\_00010\]](#page-18-3) [\[CP\\_SWS\\_LSduR\\_00011\]](#page-19-2) [\[CP\\_SWS\\_LSduR\\_00012\]](#page-19-3) [\[CP\\_SWS\\_LSduR\\_00013\]](#page-19-4) [\[CP\\_SWS\\_LSduR\\_00014\]](#page-19-5) [\[CP\\_SWS\\_LSduR\\_00015\]](#page-19-6) [\[CP\\_SWS\\_LSduR\\_00016\]](#page-20-0) [\[CP\\_SWS\\_LSduR\\_00017\]](#page-20-1) [\[CP\\_SWS\\_LSduR\\_00018\]](#page-20-2) [\[CP\\_SWS\\_LSduR\\_00019\]](#page-20-3) [\[CP\\_SWS\\_LSduR\\_00020\]](#page-20-4) [\[CP\\_SWS\\_LSduR\\_00021\]](#page-20-5) [\[CP\\_SWS\\_LSduR\\_00022\]](#page-21-2) [\[CP\\_SWS\\_LSduR\\_00030\]](#page-22-4)

[\[CP\\_SWS\\_LSduR\\_91009\]](#page-30-3) [\[CP\\_SWS\\_LSduR\\_91010\]](#page-30-4) [\[CP\\_SWS\\_LSduR\\_91011\]](#page-32-2) [\[CP\\_SWS\\_LSduR\\_91012\]](#page-31-2) [\[CP\\_SWS\\_LSduR\\_91013\]](#page-32-3) [\[CP\\_SWS\\_LSduR\\_91014\]](#page-33-4)

[\[CP\\_SWS\\_LSduR\\_91009\]](#page-30-3) [\[CP\\_SWS\\_LSduR\\_91010\]](#page-30-4) [\[CP\\_SWS\\_LSduR\\_91011\]](#page-32-2) [\[CP\\_SWS\\_LSduR\\_91012\]](#page-31-2) [\[CP\\_SWS\\_LSduR\\_91013\]](#page-32-3) [\[CP\\_SWS\\_LSduR\\_91014\]](#page-33-4)

[\[CP\\_SWS\\_LSduR\\_00010\]](#page-18-3) [\[CP\\_SWS\\_LSduR\\_00024\]](#page-21-4)

[\[CP\\_SWS\\_LSduR\\_00037\]](#page-37-3)

[\[CP\\_SWS\\_LSduR\\_00034\]](#page-24-4)

[\[CP\\_SWS\\_LSduR\\_00023\]](#page-21-3)

[\[CP\\_SWS\\_LSduR\\_00025\]](#page-21-5)

4

<span id="page-15-0"></span>**[SRS\_GTW\_06141]** L-SDU Router transparent routing [\[CP\\_SWS\\_LSduR\\_00005\]](#page-16-2) [\[CP\\_SWS\\_LSduR\\_00006\]](#page-17-0)

**Table 6.1: RequirementsTracing**

16 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**Requirement Description Satisfied by**

<span id="page-15-5"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[CP\\_SWS\\_LSduR\\_91001\]](#page-24-5)

reconfigured while the configuration table to be reconfigured is not in use

shall be updateable at post-build time

be identified by an unique ID number

<span id="page-15-6"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-15-3"></span>**[SRS\_GTW\_06001]** Gateway shall be only be

<span id="page-15-10"></span>**[SRS\_GTW\_06002]** The Routing Configuration

<span id="page-15-4"></span>**[SRS\_GTW\_06142]** L-SDU Router error handling for

<span id="page-15-8"></span>**[SRS\_GTW\_06144]** L-SDU Router interface (API) for IEEE1722Tp

<span id="page-15-2"></span>**[SRS\_GTW\_06143]** L-SDU Router error handling for local

<span id="page-15-9"></span>**[SRS\_GTW\_06145]** L-SDU Router interface (API) for bus

<span id="page-15-1"></span>**[SRS\_GTW\_06146]** L-SDU Router resource usage shall

unknown PDU-ID

reception or transmission

and network interfaces

be scalable to zero

<span id="page-15-7"></span>**[SRS\_GTW\_06097]** A Routing Configuration shall

<span id="page-16-0"></span>**7 Functional specification**

• **PDU Reception to local module(s)**:

more upper layer modules,

module on request of one upper layer module,

EthIf), 0x42, [LSDUR\\_E\\_PDU\\_INSTANCES\\_LOST](#page-25-4)) shall be called.

Id when calling the Default Error Tracer module.c*()*

[Figure](#page-7-1) [1.1.](#page-7-1)

Id.

<span id="page-16-1"></span>**7.1 L-SDU handling**

nation module(s).c*[\(SRS\\_GTW\\_06141\)](#page-15-0)*

IEEE1722Tp module.

classes of operations:

The L-SDU Router module is an L-SDU transfer unit placed above Ethernet Interface module (lower layer module) and below IEEE1722Tp module (upper layer module), see

Beside the L-SDU Router module there is the IEEE1722Tp module [\[6\]](#page-10-8) that support IEEE1722-stream related communication. The IEEE1722Tp module is the upper layer module, which request transmission by calling Transmit of the the L-SDU Router module. The L-SDU Router module forward reception of data by calling RxIndication or indicate transmission confirmation by calling TxConfirmation of the

From the ECU point of view, the L-SDU Router module can perform two different

**–** receive L-SDUs from one lower layer module and forward them to one or

• **PDU Transmission from local module(s)**: transmit L-SDUs to one lower layer

<span id="page-16-3"></span>**[CP\_SWS\_LSduR\_00004]**{DRAFT} dWhen the LSduR reports a development, runtime, or transient error, it shall use the moduleId of the caller module as instance

For example: When an error is detected during the LSduR\_EthIfRxIndication, Det\_ReportError(51 (Module id of LSduR), 65 (ModuleId (used as InstanceId) of

Note: The standardized module ID is found in the List of Basic Software Modules document [\[7\]](#page-10-9). The parameter [LSduRBswModuleRef](#page-48-0) identifies the module used. With this information the moduleId can be retrieved in the BswModuleDescription.module

<span id="page-16-2"></span>**[CP\_SWS\_LSduR\_00005]**{DRAFT} dThe L-SDU Router module shall transfer an L-SDU without modification in a consistent manner from the source module to the desti-

An L-SDU is identified by the L-SDU ID and/or the symbolic name (i.e. the Symbolic NameValue of the container of the PDU [\[8,](#page-10-10) Specification of ECU Configuration]). For post-build the L-SDU ID is required because the L-SDU must be identified after the L-SDU Router module is compiled. If the L-SDU Router module is pre-compile (i.e. in

17 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

source code) the symbolic names may be used, see [\[8,](#page-10-10) Specification of ECU Configu-

Each BSW module that handles L-SDUs and provides an API for L-SDUs must contain a list of L-SDU IDs [\[8\]](#page-10-10). This means that each called module will have a look-up table

Example: The IEEE1722Tp module calls LSduR\_IEEE1722TpTransmit (here the L-SDU Router module configuration contains the L-SDU ID), the L-SDU Router module will call EthIf\_Transmit (here the EthIf module configuration contains the L-SDU ID), the EthIf will call LSduR\_EthIfTxConfirmation (here the L-SDU Router module configuration contains the L-SDU ID), and L-SDU Router module will call IEEE1722Tp\_TxConfirmation (here the IEEE1722Tp module configuration contains the L-SDU ID). The example is illustrated in the following [Figure](#page-17-2) [7.1](#page-17-2) (only L-SDU

<span id="page-17-2"></span>**Figure 7.1: I-SDU ID Example**

<span id="page-17-0"></span>**[CP\_SWS\_LSduR\_00006]**{DRAFT} dThe L-SDU Router module shall identify a routing path uniquely by the combination of source module L-SDU ID (located in the L-SDU Router configuration) and destination L-SDU IDs (located in the called destination

<span id="page-17-1"></span>**[CP\_SWS\_LSduR\_00007]**{DRAFT} dThe L-SDU Router module shall convert the L-SDU ID to the destination module(s) for both Transmit path and TxConfirmation/

Example: The IEEE1722Tp module transmits an L-SDU to EthIf. The LSduR\_ IEEE1722TpTransmit is called. The L-SDU Router module will convert the source

18 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

module configurations).c*[\(SRS\\_GTW\\_06141\)](#page-15-0)*

RxIndication path.c*[\(SRS\\_GTW\\_06141\)](#page-15-0)*

ration].

identifying the PDU.

ID is shown as parameter):

L-SDU ID (L-SDU Router module configuration) to one L-SDU ID for EthIf (EthIf module configuration). The PduInfoType value received from the IEEE1722Tp module is

Example: The EthIf module will call LSduR\_EthIfTxConfirmation with an L-SDU ID and, dependent on the success of the transmission, with a [result](#page-32-4) E\_OK (successful transmission) or E\_NOT\_OK (not successful transmission). Then the L-SDU Router module will convert this L-SDU ID and forward the call to IEEE1722Tp using IEEE1722Tp\_TxConfirmation with the converted L-SDU ID and the received

<span id="page-18-2"></span>**[CP\_SWS\_LSduR\_00008]**{DRAFT} dThe L-PDU Router module shall only route L-SDUs according to the routing paths given in the configuration.c*[\(SRS\\_GTW\\_06141\)](#page-15-0)*

<span id="page-18-4"></span>**[CP\_SWS\_LSduR\_00009]**{DRAFT} dLSduR generator (validation) shall deny configurations where L-SDUs with different MetaDataTypes are connected by a routing

The receive operation of the L-SDU Router module is either finalized by an RxIndication ([LSduR\\_<User:Lo>RxIndication](#page-32-5)) from a lower layer module (Communication Interface) or , if configured, by a call of ReleaseRxBuffer ([LSduR\\_<User:Up>](#page-31-3) [ReleaseRxBuffer](#page-31-3)) from the receiving upper layer module (e.g. IEEE1722 applica-

The RxIndication function is originated from the lower layer either in the context of a cyclic function after polling a communication driver or in the context of an interrupt.

The ReleaseRxBuffer function is originated from the upper layer either in context of the RxIndication or in the context context of a cyclic function after RxIndication

The source Communication Interface module indicates a received L-SDU by calling [LSduR\\_<User:Lo>RxIndication](#page-32-5). The L-SDU may have multiple local destination

<span id="page-18-3"></span>**[CP\_SWS\_LSduR\_00010]**{DRAFT} dThe L-SDU Router module shall provide 1:n routing for an L-SDU received from a Communication Interface module and routed to one

19 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

or more upper layer module(s).c*[\(SRS\\_GTW\\_06141,](#page-15-0) [SRS\\_GTW\\_06146\)](#page-15-1)*

Example: An L-SDU is received on EthIf and forwarded to IEEE1722Tp.

tion) after RxIndication from a lower layer module has been called.

copied to the EthIf module without change.

<span id="page-18-0"></span>**7.1.1 L-SDU Reception to upper layer module**

[result](#page-32-4).

path.c*()*

has been called.

<span id="page-18-1"></span>**7.1.1.1 Communication Interface**

modules configured by the routing path.

<span id="page-19-2"></span>**[CP\_SWS\_LSduR\_00011]**{DRAFT} dWhen the [LSduR\\_<User:Lo>RxIndication](#page-32-5) is called the L-SDU Router module shall call <Up>\_RxIndication for each destina-

<span id="page-19-3"></span>**[CP\_SWS\_LSduR\_00012]**{DRAFT} dIf an L-SDU received by a local module is directly forwarded, the L-SDU Router shall not check the length of the L-SDU.c*[\(SRS\\_GTW\\_-](#page-15-0)*

Since the L-SDU Router module will not buffer this L-SDU it does not have to reject

<span id="page-19-4"></span>**[CP\_SWS\_LSduR\_00013]**{DRAFT} dIn case of a singlecast (1:1) reception, when upper layer source module calls [LSduR\\_<User:Up>ReleaseRxBuffer](#page-31-3) the L-SDU Router shall call <Lo>\_ReleaseRxBuffer of the corresponding Communication

<span id="page-19-5"></span>**[CP\_SWS\_LSduR\_00014]**{DRAFT} dIn case of a multicast (1:n, n>1) reception, the L-SDU Router shall call the <Lo>\_ReleaseRxBuffer of the corresponding Communication Interface module when the last [LSduR\\_<User:Up>ReleaseRxBuffer](#page-31-3) call of the corresponding upper layer module has been received.c*[\(SRS\\_GTW\\_06141\)](#page-15-0)*

The transmit operations of the lower layer destination modules are always asynchronous. This means that a transmission service request returns immediately after the I-PDU has been passed by the L-SDU Router module to the lower layer destination(s). If the L-SDU Router module is notified by lower layer destination modules via [LSduR\\_<User:Lo>TxConfirmation](#page-32-6) (Communication Interface) after successful or failed transmission of the L-SDU, the L-PDU Router module will forward this confirmation to the upper layer module via <Up>\_TxConfirmation (Communication

The transmit operation of the L-SDU Router module is triggered by a L-SDU Transmit request from an upper layer source module and the L-SDU Router forwards the request

<span id="page-19-6"></span>**[CP\_SWS\_LSduR\_00015]**{DRAFT} dThe L-SDU shall not be buffered in the L-SDU Router module in case of L-SDU transmission from an upper layer source mod-

There are four ways that L-SDUs can be transmitted on Communication Interface:

1. Direct data provision - where the upper layer module is calling the [LS](#page-30-5)[duR\\_<User:Up>Transmit](#page-30-5) function, the L-SDU Router module forwards the call

20 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

tion upper layer module.c*[\(SRS\\_GTW\\_06141\)](#page-15-0)*

L-SDU that are longer/shorter than configured.

<span id="page-19-0"></span>**7.1.2 L-SDU Transmission from upper layer module(s)**

Interface module.c*[\(SRS\\_GTW\\_06141\)](#page-15-0)*

*[06141\)](#page-15-0)*

Interface).

to lower layer destination(s).

ule.c*[\(SRS\\_GTW\\_06141\)](#page-15-0)*

<span id="page-19-1"></span>**7.1.2.1 Communication Interface**

to <Lo>\_Transmit and the data is copied by the lower Communication Interface

2. Direct data provision - where the upper layer module is calling the [LS](#page-30-6)[duR\\_<User:Up>ImmediateTransmit](#page-30-6) function, the L-SDU Router module forwards the call to <Lo>\_ImmediateTransmit and the data is copied by the

3. Trigger transmit provision - where the lower Communication Interface module requests transmission of an L-SDU by using the [LSduR\\_-](#page-33-5) [<User:Lo>TriggerTransmit](#page-33-5), and L-SDU Router module forwards the call to <Up>\_TriggerTransmit and the data is copied to the destination's buffer by

4. Trigger transmit provision - Where the upper layer module calls the [LSduR\\_<User:Up>Transmit](#page-30-5) function, the L-SDU Router module forwards the call to <Lo>\_Transmit and the data is not copied by the lower module (Communication Interface module). The data will later be requested by the lower layer

The confirmation of the transmission of the L-SDU is the same for the direct and

<span id="page-20-0"></span>**[CP\_SWS\_LSduR\_00016]**{DRAFT} dWhen the Communication Interface module calls [LSduR\\_<User:Lo>TxConfirmation](#page-32-6) the L-SDU Router shall call <Up>\_TxConfirmation in the upper layer module and forward the transmission [result](#page-32-4) from the

<span id="page-20-1"></span>**[CP\_SWS\_LSduR\_00017]**{DRAFT} dIf the L-SDU is transmitted by an upper layer module the L-SDU Router module shall not check the length of the L-SDU.c*[\(SRS\\_-](#page-15-0)*

<span id="page-20-2"></span>**[CP\_SWS\_LSduR\_00018]**{DRAFT} dWhen upper layer source module calls [LSduR\\_-](#page-30-5) [<User:Up>Transmit](#page-30-5) the L-SDU Router shall call <Lo>\_Transmit for each Com-

<span id="page-20-3"></span>**[CP\_SWS\_LSduR\_00019]**{DRAFT} dIf singlecast (1:1) the return value of the <Lo>\_ Transmit call shall be forwarded to the upper layer source module.c*[\(SRS\\_GTW\\_-](#page-15-0)*

<span id="page-20-4"></span>**[CP\_SWS\_LSduR\_00020]**{DRAFT} dWhen upper layer source module calls [LS](#page-30-6)[duR\\_<User:Up>ImmediateTransmit](#page-30-6) the L-SDU Router shall call <Lo>\_ImmediateTransmit for each Communication Interface destination module.c*[\(SRS\\_GTW\\_-](#page-15-0)*

<span id="page-20-5"></span>**[CP\_SWS\_LSduR\_00021]**{DRAFT} dIf singlecast (1:1) the return value of the <Lo>\_ ImmediateTransmit call shall be forwarded to the upper layer source module.c

21 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

lower Communication Interface module in the call.

using [LSduR\\_<User:Lo>TxConfirmation](#page-32-6).

lower to the upper layer module.c*[\(SRS\\_GTW\\_06141\)](#page-15-0)*

munication Interface destination module.c*[\(SRS\\_GTW\\_06141\)](#page-15-0)*

module in the call.

the upper layer module.

trigger transmit data provision:

*[GTW\\_06141\)](#page-15-0)*

*[06141\)](#page-15-0)*

*[06141\)](#page-15-0)*

*[\(SRS\\_GTW\\_06141\)](#page-15-0)*

**7.1.2.1.1 Trigger transmit data provision**

*[GTW\\_06141\)](#page-15-0)*

**7.1.2.1.2 Error handling**

upper layer source module.

<span id="page-21-0"></span>**7.2 Zero Cost Operation**

functions.c*[\(SRS\\_GTW\\_06146\)](#page-15-1)*

<span id="page-21-1"></span>**7.3 State Management**

*[06143\)](#page-15-2)*

Compile.

The upper layer module must be informed whether it has to reset the update-bits.

<span id="page-21-2"></span>**[CP\_SWS\_LSduR\_00022]**{DRAFT} dThe L-SDU Router module shall forward a [LS](#page-33-5)[duR\\_<User:Lo>TriggerTransmit](#page-33-5) request by the Communication Interface lower layer module to the upper layer module by calling <Up>\_TriggerTransmit.c*[\(SRS\\_-](#page-15-0)*

<span id="page-21-3"></span>**[CP\_SWS\_LSduR\_00023]**{DRAFT} dThe L-SDU Router module shall copy the return value from the <Up>\_TriggerTransmit to the lower layer module.c*[\(SRS\\_GTW\\_-](#page-15-2)*

For errors occurred using singlecast or multicast over Communication Interface modules, no specific error handling is done. Errors in return values are forwarded to the

Zero cost operation is an optimization that may be done where source and destination modules are single and in source code (one of the modules must be in source code otherwise the L-SDU Router must create glue-code for the function call). For example an ECU with a IEEE1722Tp module and a single Ethernet network, the LSduR\_ IEEE1722Transmit may directly call the EthIf\_Transmit without any logic inside

This optimization is only possible where routing paths are of configuration class Pre-

<span id="page-21-4"></span>**[CP\_SWS\_LSduR\_00024]**{DRAFT} dIf [LSduRZeroCostOperation](#page-40-0) is set to true and all routing paths are of configuration class Pre-Compile; modules directly above or below the L-SDU Router may directly call each other without using LSduR module

<span id="page-21-5"></span>**[CP\_SWS\_LSduR\_00025]**{DRAFT} dIf [LSduRZeroCostOperation](#page-40-0) is set to true and at least one routing path is not of configuration class Pre-Compile; the L-SDU Router module configuration generator shall report an error.c*[\(SRS\\_GTW\\_06146\)](#page-15-1)*

22 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

the L-SDU Router Module. The L-SDU Router becomes a macro layer.

The state machine of the L-SDU Router module is depicted in [Figure](#page-22-7) [7.2.](#page-22-7)

<span id="page-22-0"></span>**[CP\_SWS\_LSduR\_00026]**{DRAFT} dOnly one instance of the state machine shall ex-

<span id="page-22-1"></span>**[CP\_SWS\_LSduR\_00027]**{DRAFT} dThe L-SDU Router module shall consist of two states, [LSDUR\\_UNINIT](#page-27-4) and [LSDUR\\_ONLINE](#page-27-5) as defined in [LSduR\\_StateType](#page-27-6)c

<span id="page-22-2"></span>**[CP\_SWS\_LSduR\_00028]**{DRAFT} dThe L-SDU Router module shall be in the state [LSDUR\\_UNINIT](#page-27-4) after power up the L-SDU Router module (i.e. before calling the

<span id="page-22-3"></span>**[CP\_SWS\_LSduR\_00029]**{DRAFT} dThe L-SDU Router module shall change to the state [LSDUR\\_ONLINE](#page-27-5) when the L-SDU Router has successfully been initialized via the

<span id="page-22-7"></span>**Figure 7.2: L-SDU Router states**

<span id="page-22-4"></span>**[CP\_SWS\_LSduR\_00030]**{DRAFT} dThe L-SDU Router module shall perform routing of L-SDUs according to the L-SDU Router routing tables only when it is in the online

<span id="page-22-5"></span>**[CP\_SWS\_LSduR\_00031]**{DRAFT} dThe L-SDU Router module shall perform no routing when it is in the uninitialized state [LSDUR\\_UNINIT](#page-27-4)c*[\(SRS\\_BSW\\_00406,](#page-14-4) [SRS\\_-](#page-15-3)*

<span id="page-22-6"></span>**[CP\_SWS\_LSduR\_00032]**{DRAFT} dIf the L-SDU Router module has not been initialized (state [LSDUR\\_UNINIT](#page-27-4) all functions except [LSduR\\_Init](#page-28-6) and [LSduR\\_GetVer](#page-28-7)[sionInfo](#page-28-7) shall report the error [LSDUR\\_E\\_UNINIT](#page-24-6) via the DET when called, when

23 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

state [LSDUR\\_ONLINE](#page-27-5)c*[\(SRS\\_BSW\\_00406,](#page-14-4) [SRS\\_GTW\\_06141\)](#page-15-0)*

[LSduRDevErrorDetect](#page-39-1) is enabled.c*[\(SRS\\_BSW\\_00406\)](#page-14-4)*

ist in the L-SDU Router module.c*[\(SRS\\_BSW\\_00406\)](#page-14-4)*

[LSduR\\_Init](#page-28-6) function).c*[\(SRS\\_BSW\\_00406\)](#page-14-4)*

function [LSduR\\_Init](#page-28-6)c*[\(SRS\\_BSW\\_00406\)](#page-14-4)*

*[\(SRS\\_BSW\\_00406\)](#page-14-4)*

*[GTW\\_06001\)](#page-15-3)*

Besides the AUTOSAR IEEE1722Tp module, Complex Drivers (CDD) are also possible

Whether a CDD is an upper layer or a lower layer module for the LSduR is configurable via the [LSduRUpperModule](#page-48-1) or [LSduRLowerModule](#page-46-0) configuration parameters of the

A CDD can require Communication Interface API, depending on the configuration parameters LSduRCommunicationInterface (e.g. [LSduRTransmit](#page-47-0)) of the [LS](#page-45-1)[duRBswModules](#page-45-1) configuration. The API functions provided by the LSduR for the CDD interaction contain the CDD's service prefix as specified by the apiServicePrefix

The LSduR provides the unique transmit function LSduR\_<Cdd>Transmit for each upper layer CDD. When a callout function of the LSduR is invoked from a lower layer module for a L-SDU that is transmitted or received by an upper layer CDD, the LSduR

For a lower layer CDD that requires a Communication Interface API, the LSduR provides a unique set of Communication Interface API functions LSduR\_<Cdd>Rx Indication and - if configured - LSduR\_<Cdd>TxConfirmation and LS-

When an API function of the LSduR is invoked from an upper layer module for a L-SDU that is transmitted or received by a lower layer CDD, the L-SduR invokes the

To determine if a L-SDU is transmitted or received by a CDD, the LSduR has to examine

• If the source L-SDU of a routing path references a PDU in the PDU list that is also referenced by an upper layer CDD, the L-SDU is transmitted by the CDD.

• If the destination L-SDU of a routing path references a PDU in the PDU list that is also referenced by an upper layer CDD, the L-SDU is received by the CDD.

• If the source L-SDU of a routing path references a PDU in the PDU list that is also referenced by a lower layer CDD, the L-SDU is received from the CDD.

• If the destination L-SDU of a routing path references a PDU in the PDU list that is also referenced by a lower layer CDD, the L-SDU is transmitted via the CDD.

<span id="page-23-1"></span>**[CP\_SWS\_LSduR\_00033]**{DRAFT} dThe LSduR shall use the apiServicePrefix attribute of the CDD's vendor specific module definition (EcucModuleDef element) to replace the <Lo> and <Up> tags of the GenericComServices APIs. The CDD's vendor specific module definition can be indirectly accessed via the configuration parameter [LSduRBswModuleRef](#page-48-0) which references the top-level element of the concrete configuration of the CDD (i.e., EcucModuleConfigurationValues element)

24 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-23-0"></span>**7.4 Complex Driver Interaction**

[LSduRBswModules](#page-45-1) configuration.

as upper or lower layer modules for the LSduR.

configuration parameter, see [\[CP\\_SWS\\_LSduR\\_00033\]](#page-23-1).

invokes the corresponding target function of the CDD.

duR\_<Cdd>TriggerTransmit, see Section [8.3.3.](#page-31-1)

the origin of the references to the PDU list in the EcuC module:

corresponding target function of the CDD.

which references the CDD's vendor specific module definition (EcucModuleDef el-

<span id="page-24-4"></span>**[CP\_SWS\_LSduR\_00034]**{DRAFT} dIf development error detection is enabled, a PDU identifier is not within the specified range, and the PDU identifier is configured to be used by the L-SDU Router module, the L-SDU Router module shall report the error [LSDUR\\_E\\_PDU\\_ID\\_INVALID](#page-24-7) to the DET module, when [LSduRDevErrorDetect](#page-39-1) is

Section "Error Handling" of the document [\[3,](#page-10-5) SWS BSW General] "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-24-5"></span>**[CP\_SWS\_LSduR\_91001]**{DRAFT} **Definiton of development errors in module**

25 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-24-7"></span><span id="page-24-6"></span>LSDUR\_E\_UNINIT 0x01

*Type of error Related error code Error value* Invalid configuration pointer LSDUR\_E\_INIT\_FAILED 0x00

Invalid PDU identifier LSDUR\_E\_PDU\_ID\_INVALID 0x02 Null pointer has been passed as an argument LSDUR\_E\_PARAM\_POINTER 0x03

c*[\(SRS\\_BSW\\_00337,](#page-14-7) [SRS\\_BSW\\_00323,](#page-14-6) [SRS\\_BSW\\_00452\)](#page-15-5)*

ement).c*[\(SRS\\_BSW\\_00310\)](#page-14-5)*

<span id="page-24-0"></span>**7.5 Security Events**

The module does not report security events.

enabled.c*[\(SRS\\_GTW\\_06142,](#page-15-4) [SRS\\_BSW\\_00323\)](#page-14-6)*

<span id="page-24-1"></span>**7.6 API parameter checking**

<span id="page-24-2"></span>**7.7 Error Classification**

which may occur in BSW modules.

the respective subsections below.

API service (except LSduR\_GetVersionInfo) used without module initialization or LSduR\_Init called in any state other than LSDUR\_UNINIT

<span id="page-24-3"></span>**7.7.1 Development Errors**

**LSduR** d

<span id="page-25-4"></span>LSDUR\_E\_PDU\_INSTANCES\_LOST 0x04

<span id="page-25-5"></span>**[CP\_SWS\_LSduR\_91002]**{DRAFT} **Definiton of runtime errors in module LSduR** d

*Type of error Related error code Error value*

<span id="page-25-0"></span>**7.7.2 Runtime Errors**

<span id="page-25-1"></span>**7.7.3 Transient Faults**

<span id="page-25-2"></span>**7.7.4 Production Errors**

<span id="page-25-3"></span>**7.7.5 Extended Production Errors**

operation)

c*()*

Loss of a PDU instance (buffer overrun in gateway

The LSduR module does not define transient faults.

The IEEE1722Tp module does not define production errors.

The LSduR module does not define extended production errors.

26 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-26-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

The post-build-time configuration fulfills two functionalities:

ration may be reprogrammed after compile-time

<span id="page-26-6"></span>Implementation specific *Type* –

**Tags:** atp.Status=draft

*Comment* –

*Description* Data structure containing post-build-time configuration data of the L-SDU Router.

c*[\(SRS\\_BSW\\_00400,](#page-14-8) [SRS\\_BSW\\_00438,](#page-15-6) [SRS\\_BSW\\_00404,](#page-14-9) [SRS\\_BSW\\_00305\)](#page-14-10)*

<span id="page-26-5"></span>**[CP\_SWS\_LSduR\_00035]**{DRAFT} dThe type [LSduR\\_PBConfigType](#page-26-6) is an external data structure containing post-build-time configuration data of the L-SDU Router mod-

27 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

and one is selected at init of the L-SDU Router module

<span id="page-26-7"></span>**[CP\_SWS\_LSduR\_91017] Definition of imported datatypes of module LSduR** d

• Post-build selectable, where more than one configuration is located in the ECU,

• Post-build loadable, where one configuration is located in the ECU. This configu-

Basically there is no restriction to mix both selectable and loadable. Typically the postbuild loadable is located in its own flash sector where it can be reprogrammed without

<span id="page-26-4"></span>**[CP\_SWS\_LSduR\_91003]**{DRAFT} **Definition of datatype LSduR\_PBConfigType** d

<span id="page-26-1"></span>**8.1 Imported types**

<span id="page-26-2"></span>**8.2 Type definitions**

<span id="page-26-3"></span>**8.2.1 LSduR\_PBConfigType**

affecting other modules/applications.

*Name* LSduR\_PBConfigType (draft)

*Kind* Structure

*Available via* LSduR.h

*Elements*

ComStack\_Types

c*()*

ule which shall be implemented in LSduR\_PBcfg.c.c*[\(SRS\\_BSW\\_00438,](#page-15-6) [SRS\\_BSW\\_-](#page-14-9)*

<span id="page-27-2"></span>**[CP\_SWS\_LSduR\_91004]**{DRAFT}**Definition of datatype LSduR\_PBConfigIdType**

*Description* Identification of the post-build configuration currently used for routing L-SDUs. An ECU may contain several configurations (post-build selectable), each have unique Id.

<span id="page-27-3"></span>**[CP\_SWS\_LSduR\_91005]**{DRAFT} **Definition of datatype LSduR\_StateType** d

28 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-27-6"></span><span id="page-27-5"></span><span id="page-27-4"></span>LSDUR\_ONLINE – L-SDU Router initialized successfully

*Range* LSDUR\_UNINIT – L-SDU Router not initialized

This type is returned by the [LSduR\\_GetConfigurationId](#page-29-3) API.

*[00404\)](#page-14-9)*

d

Note: see chapter [section](#page-12-1) [5.1](#page-12-1)

*Kind* Type *Derived from* uint16

*Available via* LSduR.h

<span id="page-27-1"></span>**8.2.3 LSduR\_StateType**

*Kind* Enumeration

*Available via* LSduR.h

*Name* LSduR\_StateType (draft)

*Description* States of the L-SDU Router

**Tags:** atp.Status=draft

c*[\(SRS\\_BSW\\_00305,](#page-14-10) [SRS\\_BSW\\_00335,](#page-14-12) [SRS\\_BSW\\_00406\)](#page-14-4)*

<span id="page-27-0"></span>**8.2.2 LSduR\_PBConfigIdType**

*Name* LSduR\_PBConfigIdType (draft)

<span id="page-27-7"></span>**Tags:** atp.Status=draft

c*[\(SRS\\_BSW\\_00405,](#page-14-11) [SRS\\_BSW\\_00305,](#page-14-10) [SRS\\_GTW\\_06097\)](#page-15-7)*

This type is returned by the [LSduR\\_GetConfigurationId](#page-29-3) API.

<span id="page-28-0"></span>**8.3 Function definitions**

*Service Name* LSduR\_Init (draft) *Syntax* void LSduR\_Init (

)

*Description* Initializes the L-SDU Router

<span id="page-28-2"></span>**8.3.1.1 LSduR\_Init**

*Service ID [hex]* 0x1

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LSduR.h

<span id="page-28-3"></span>**8.3.1.2 LSduR\_GetVersionInfo**

*Service ID [hex]* 0x2

*Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* LSduR\_GetVersionInfo (draft) *Syntax* void LSduR\_GetVersionInfo (

)

**Info** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-28-1"></span>**8.3.1 General functions provided by the L-SDU Router**

<span id="page-28-4"></span>**[CP\_SWS\_LSduR\_91006]**{DRAFT} **Definition of API function LSduR\_Init** d

<span id="page-28-6"></span>[const LSduR\\_PBConfigType\\*](#page-26-6) ConfigPtr

c*[\(SRS\\_BSW\\_00101,](#page-14-13) [SRS\\_BSW\\_00358,](#page-14-14) [SRS\\_BSW\\_00414,](#page-14-15) [SRS\\_BSW\\_00310\)](#page-14-5)*

important that the PDU Router module is initialized before interfaced modules. Note: NULL pointer checking is specified within document [\[3,](#page-10-5) SWS BSW General].

<span id="page-28-7"></span>Std\_VersionInfoType versionInfo

Integration note: To avoid problems calling the PDU Router module uninitialized it is

<span id="page-28-5"></span>**[CP\_SWS\_LSduR\_91007]**{DRAFT} **Definition of API function LSduR\_GetVersion**

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

5

29 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

*Parameters (in)* ConfigPtr Pointer to post build configuration

**Tags:** atp.Status=draft

4

c*[\(SRS\\_BSW\\_00101,](#page-14-13) [SRS\\_BSW\\_00358,](#page-14-14) [SRS\\_BSW\\_00414,](#page-14-15) [SRS\\_BSW\\_00310\)](#page-14-5)*

<span id="page-29-1"></span>**[CP\_SWS\_LSduR\_91008]**{DRAFT} **Definition of API function LSduR\_GetConfig-**

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

*Available via* LSduR.h

*Service ID [hex]* 0x3

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* LSduR.h

c*[\(SRS\\_GTW\\_06097,](#page-15-7) [SRS\\_BSW\\_00310\)](#page-14-5)*

Router module.c*[\(SRS\\_GTW\\_06097\)](#page-15-7)*

**urationId** d

<span id="page-29-0"></span>**8.3.1.3 LSduR\_GetConfigurationId**

*Service Name* LSduR\_GetConfigurationId (draft)

<span id="page-29-3"></span>void )

*Syntax* [LSduR\\_PBConfigIdType](#page-27-7) LSduR\_GetConfigurationId (

*Return value* [LSduR\\_PBConfigIdType](#page-27-7) Identifier of the post-build time configuration

**Tags:** atp.Status=draft

*Description* Returns the unique identifier of the post-build time configuration of the L-SDU Router

<span id="page-29-2"></span>**[CP\_SWS\_LSduR\_00036]**{DRAFT} dThe function [LSduR\\_GetConfigurationId](#page-29-3) shall return the unique identifier of the post-build time configuration of the L-SDU

30 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-30-0"></span>**8.3.2 Configurable interfaces definitions for interaction with upper layer mod-**

<span id="page-30-3"></span>**[CP\_SWS\_LSduR\_91009]**{DRAFT} **Definition of API function LSdu**

<span id="page-30-4"></span>**[CP\_SWS\_LSduR\_91010]**{DRAFT} **Definition of API function LSdu**

5

31 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

E\_NOT\_OK: Transmit request has not been accepted.

**ule**

**R\_<User:Up>Transmit** d

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

<span id="page-30-1"></span>**8.3.2.1 LSduR\_<User:Up>Transmit**

*Service Name* LSduR\_<User:Up>Transmit (draft)

)

*Description* Requests transmission of a PDU.

<span id="page-30-2"></span>**8.3.2.2 LSduR\_<User:Up>ImmediateTransmit**

*Service Name* LSduR\_<User:Up>ImmediateTransmit (draft)

*Available via* LSduR\_<module>.h

**R\_<User:Up>ImmediateTransmit** d

*Service ID [hex]* 0x5

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

)

**Tags:** atp.Status=draft

c*[\(SRS\\_GTW\\_06144,](#page-15-8) [SRS\\_GTW\\_06145,](#page-15-9) [SRS\\_BSW\\_00310\)](#page-14-5)*

*Syntax* Std\_ReturnType LSduR\_<User:Up>ImmediateTransmit ( PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

<span id="page-30-6"></span>const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

*Syntax* Std\_ReturnType LSduR\_<User:Up>Transmit ( PduIdType TxPduId,

<span id="page-30-5"></span>const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

4

<span id="page-31-2"></span>**[CP\_SWS\_LSduR\_91012]**{DRAFT} **Definition of API function LSdu**

<span id="page-31-1"></span>**8.3.3 Configurable interfaces definitions for lower layer communication inter-**

Since the API description now has a generic approach, the serviceIds of the lower layer API functions are generic as well. To differentiate between several lower layers, the LSduR uses the moduleIds of the lower layer modules as the instanceId

32 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

*Description* Requests transmission of a PDU for an immediate transmit. **Tags:** atp.Status=draft

c*[\(SRS\\_GTW\\_06144,](#page-15-8) [SRS\\_GTW\\_06145,](#page-15-9) [SRS\\_BSW\\_00310\)](#page-14-5)*

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId *Parameters (in)* RxPduId Identifier of the received PDU.

**Tags:** atp.Status=draft

c*[\(SRS\\_GTW\\_06144,](#page-15-8) [SRS\\_GTW\\_06145,](#page-15-9) [SRS\\_BSW\\_00310\)](#page-14-5)*

argument in the Det call originated from APIs listed in this section.

*Description* Indication from the upper layer to release the lower layer reception buffer.

*Available via* LSduR\_<module>.h

**R\_<User:Up>ReleaseRxBuffer** d

*Service ID [hex]* 0x7

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Available via* LSduR\_<module>.h

**face module interaction**

<span id="page-31-0"></span>**8.3.2.3 LSduR\_<User:Up>ReleaseRxBuffer**

*Service Name* LSduR\_<User:Up>ReleaseRxBuffer (draft) *Syntax* void LSduR\_<User:Up>ReleaseRxBuffer ( PduIdType RxPduId

<span id="page-31-3"></span>)

<span id="page-32-0"></span>**8.3.3.1 LSduR\_<User:Lo>RxIndication**

*Service Name* LSduR\_<User:Lo>RxIndication (draft)

)

*Syntax* void LSduR\_<User:Lo>RxIndication ( PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

transmission was successful or not.

**Tags:** atp.Status=draft

c*[\(SRS\\_GTW\\_06144,](#page-15-8) [SRS\\_GTW\\_06145,](#page-15-9) [SRS\\_BSW\\_00310\)](#page-14-5)*

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

> failure to transmit a PDU. **Tags:** atp.Status=draft

c*[\(SRS\\_GTW\\_06144,](#page-15-8) [SRS\\_GTW\\_06145,](#page-15-9) [SRS\\_BSW\\_00310\)](#page-14-5)*

**R\_<User:Lo>RxIndication** d

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* LSduR\_<module>.h

**R\_<User:Lo>TxConfirmation** d

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Available via* LSduR\_<module>.h

<span id="page-32-1"></span>**8.3.3.2 LSduR\_<User:Lo>TxConfirmation**

*Service Name* LSduR\_<User:Lo>TxConfirmation (draft) *Syntax* void LSduR\_<User:Lo>TxConfirmation (

)

<span id="page-32-2"></span>**[CP\_SWS\_LSduR\_91011]**{DRAFT} **Definition of callback function LSdu**

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

<span id="page-32-4"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

<span id="page-32-6"></span>the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

33 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-32-5"></span>PDU failed.

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

<span id="page-32-3"></span>**[CP\_SWS\_LSduR\_91013]**{DRAFT} **Definition of callback function LSdu**

<span id="page-33-5"></span>data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

<span id="page-33-0"></span>**8.3.3.3 LSduR\_<User:Lo>TriggerTransmit**

*Service Name* LSduR\_<User:Lo>TriggerTransmit (draft)

)

*Syntax* Std\_ReturnType LSduR\_<User:Lo>TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

**Tags:** atp.Status=draft

c*[\(SRS\\_GTW\\_06144,](#page-15-8) [SRS\\_GTW\\_06145,](#page-15-9) [SRS\\_BSW\\_00310\)](#page-14-5)*

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

As any L-SDU Router operation is triggered by an adjacent communication module the

The L-SDU router module is modeled as a generic module that can interface to different upper and lower modules. The approach taken to model this generic approach is to

34 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

**R\_<User:Lo>TriggerTransmit** d

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* LSduR\_<module>.h

<span id="page-33-1"></span>**8.4 Callback notifications**

<span id="page-33-2"></span>**8.5 Scheduled functions**

<span id="page-33-3"></span>**8.6 Expected interfaces**

There are no callback notifications defined.

L-SDU Router does not require scheduled functions.

In this chapter all interfaces required from other modules are listed.

*Sync/Async* Synchronous

<span id="page-33-4"></span>**[CP\_SWS\_LSduR\_91014]**{DRAFT} **Definition of callback function LSdu**

been configured then this callout shall be called.

communication interface module.

changing PduInfoPtr.

transmit a PDU.

module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->Sdu Length. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->Sdu Length. If not, it returns E\_NOT\_OK without

confirms the transmission of a PDU, or the failure to

have a virtual module called GenericComServices. This virtual module contains a set of APIs that the L-SDU router will call in upper layer or lower layer modules. These APIs are generic in the way that they contain a tag <Lo> and <Up> that is replaced with the interfaced module. The tag is set by the configuration in the [LSduRBswModules](#page-45-1)

The L-SDU Router does not require mandatory interfaces. The required API functions

<span id="page-34-3"></span>**[CP\_SWS\_LSduR\_91015] Definition of mandatory interfaces in module LSduR** d

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-34-4"></span>**[CP\_SWS\_LSduR\_91016] Definition of optional interfaces in module LSduR** d

<Provider:Up>\_RxIndication – Indication of a received PDU from a lower layer

<Provider:Up>\_TriggerTransmit – Within this API, the upper layer module (called

<Provider:Up>\_TxConfirmation – The lower layer communication interface module

35 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<Provider:Lo>\_Transmit – Requests transmission of a PDU.

container using the [LSduRBswModuleRef](#page-48-0) reference parameter.

*API Function Header File Description*

*API Function Header File Description*

<span id="page-34-0"></span>**8.6.1 Mandatory interfaces**

depend on the configuration.

c*[\(SRS\\_BSW\\_00384\)](#page-14-16)*

c*[\(SRS\\_BSW\\_00384\)](#page-14-16)*

<span id="page-34-2"></span>**8.7 Service Interfaces**

There are no service interfaces defined.

of the module.

<span id="page-34-1"></span>**8.6.2 Optional interfaces**

The goal of this chapter is to make the understanding of the PDU Router easier. For this purpose sequence diagrams which show different communication scenarios are used. Please consider that the sequence diagrams are not exhaustive and are only used to support the functional specification (Chapter [7\)](#page-16-0) and API specification (Chapter [8\)](#page-26-0)

Focus of the sequence diagrams is the L-SDU Router and therefore interactions be-

Note: The diagrams in this chapter show specific use-cases. They do not reflect re-

«module» LSduR

-

-

 -

**Figure 9.1: IEEE1722Tp to EthIf L-SDU transmission**

36 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

 -

 

LSduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

EthIf\_ImmediateTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

tween other modules (e.g. between an interface and its driver) are not shown.

quirements for an implementation of the L-SDU Router module.

<span id="page-35-0"></span>**9 Sequence diagrams**

<span id="page-35-1"></span>**9.1 L-SDU transmission**

LSdur\_EthIfImmediateTransmit(PduIdType, constPduinforType\*)

IEEE1722Tp\_TxConfirmation(PduIdType, Std\_ReturnType)

«module» IEEE1722Tp AUTOSAR CP R23-11

«module» EthIf

LSduR\_<User:Lo>RxIndication(PduIdType, const PduInfoType\*)

EthIf\_ReleaseRxBuffer(PduIdType)

«module» LSduR

<span id="page-36-0"></span>**9.2 L-SDU reception**

-

--

 -

-

 -

 -

 - -

LSduR\_<User:Up>ReleaseRxBuffer(PduIdType)

- --

-

-

 -

 - - --

!"# \$

 

IEEE1722Tp\_RxIndication(PduIdType, const PduInfoType\*)

 --

 -

> -

 

 

**Figure 9.2: EthIf to IEEE1722Tp L-SDU reception**

37 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

 -

 

 - - -

 

 

«module» IEEE1722Tp AUTOSAR CP R23-11

«module» EthIf

<span id="page-37-0"></span>**10 Configuration specification**

<span id="page-37-1"></span>**10.1 How to read this chapter**

Router module, see further section [10.1.1.](#page-37-2)

ized.c*[\(SRS\\_GTW\\_06001,](#page-15-3) [SRS\\_BSW\\_00404\)](#page-14-9)*

figurationIdc*[\(SRS\\_GTW\\_06097,](#page-15-7) [SRS\\_BSW\\_00404\)](#page-14-9)*

LSduR.

SWS\_BSWGeneral.

<span id="page-37-2"></span>**10.1.1 Variants**

update the ECU.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-37-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-38-0) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

<span id="page-37-3"></span>**[CP\_SWS\_LSduR\_00037]**{DRAFT} dThe L-SDU Router module shall support the update of the routing configuration (i.e. the L-SDU Router routing tables) at post build-time

Support of post-build update of the routing table is not always desired. Therefore postbuild update of the routing table is only supported in the variant post-build of the L-SDU

The post-build comes in two flavors: Selectable and Loadable, there is no restriction on using any of them in the L-SDU Router module or even a combination of them.

<span id="page-37-4"></span>**[CP\_SWS\_LSduR\_00038]**{DRAFT} dIf the variant post-build is supported, the update of the routing tables shall only be possible when the L-SDU Router module is uninitial-

Remark: The process how the update of the routing tables is performed is not restricted. Most likely a reflashing of the memory segment that holds the table will be done by the bootloader - a separate program which may be loaded after a reboot to

<span id="page-37-5"></span>**[CP\_SWS\_LSduR\_00039]**{DRAFT} dThe post-build time configuration of the L-SDU Router module shall be identifiable by the unique configuration identifier: LSduRCon-

Remark: The unique configuration identifier is not used to select one of multiple postbuild configuration sets of the L-SDU Router module, but for unique identification of the current L-SDU Router module post-build configuration, e.g. for Diagnostics or for checking at runtime that the post-build configurations of related communication mod-

38 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

intend to leave Chapter [10.1](#page-37-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-49-0) specifies published information of the module LSduR.

if this variant is supported.c*[\(SRS\\_GTW\\_06002,](#page-15-10) [SRS\\_BSW\\_00404\)](#page-14-9)*

ules match. The configuration identifier can be read via the API [LSduR\\_GetConfig-](#page-29-3)

The following chapters summarize all configuration parameters. The detailed meanings

+container

+container

+container

<span id="page-38-2"></span>**Figure 10.1: LSduR**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[LSduRBswModules](#page-45-1) 0..\* Each container describes a specific BSW module (upper/CDD/

[LSduRConfig](#page-41-1) 1 This container contains the configuration parameters and sub

[LSduRGeneral](#page-39-2) 1 Specifies the general configuration parameters of the LSduR.

39 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

LSduRGeneral: EcucParamConfContainerDef

LSduRConfig: EcucParamConfContainerDef

LSduRBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lower/IEEE1722Tp) that the L-SDU Router shall interface to. The reason to have it as own configuration container instead of implication of the routing path is to be able to configure CDDs properly and to force modules to be used in a post-build situation even though no routing is made to/from this module (future

configurations may include these modules).

containers of the AUTOSAR LSduR module.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-38-0"></span>**10.2 Containers and configuration parameters**

LSduR: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

of the parameters describe Chapter [7](#page-16-0) and Chapter [8.](#page-26-0)

**SWS Item [ECUC\_LSduR\_00001]**

**Description** Configuration of the LSduR module.

**Container Name Multiplicity Scope / Dependency**

**Module Name** LSduR

**Post-Build Variant Support** true

**Included Containers**

[urationId](#page-29-3) see section [8.3.1.3.](#page-29-0)

<span id="page-38-1"></span>**10.2.1 LSduR**

LSduRDevErrorDetect: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

<span id="page-39-2"></span>**Figure 10.2: LSduRGeneral**

+parameter

+parameter

LSduRVersionInfoApi: EcucBooleanParamDef defaultValue = false

LSduRZeroCostOperation: EcucBooleanParamDef

LSduRMetaDataSupport: EcucBooleanParamDef

<span id="page-39-0"></span>**10.2.2 LSduRGeneral**

LSduR: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

**SWS Item [ECUC\_LSduR\_00002]**

**SWS Item [ECUC\_LSduR\_00003] Parameter Name** LSduRDevErrorDetect **Parent Container** [LSduRGeneral](#page-39-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_LSduR\_00014] Parameter Name** LSduRMetaDataSupport

**Container Name** LSduRGeneral **Parent Container** [LSduR](#page-38-2)

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [LSduRGeneral](#page-39-2)

LSduRGeneral: EcucParamConfContainerDef

**Description** Specifies the general configuration parameters of the LSduR. **Tags:** atp.Status=draft

**Description** Switches the development error detection and notification on or off.

**Tags:** atp.Status=draft

<span id="page-39-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

5

40 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**Pre-compile time** X All Variants

MetaDataType of the global PDU definitions. This feature may be used for efficient forwarding of frame attributes (e.g. EtherType), where the MetaData contains the Ether

4 **Description** Enable support for MetaData handling. The MetaData is defined by the referenced

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-40-0"></span>cannot be fulfilled. This parameter shall be seen as an input requirement to the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** If set, the LSduR configuration generator will report an error if zero-cost-operation

**Link time** –

**Post-build time** –

41 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

configuration generator. **Tags:** atp.Status=draft

Type.

**Description** If true the LSduR\_GetVersionInfo API is available.

**Tags:** atp.Status=draft

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [LSduRGeneral](#page-39-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_LSduR\_00004] Parameter Name** LSduRVersionInfoApi **Parent Container** [LSduRGeneral](#page-39-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_LSduR\_00013] Parameter Name** LSduRZeroCostOperation

**Type** EcucBooleanParamDef

**Tags:** atp.Status=draft

+destination

LSduRPathSourcePduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+destination +reference

LSduRPathSourcePduId: EcucIntegerParamDef

LSduRPathDestinationPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

LSduRPathDestinationPduId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

<span id="page-41-1"></span>**Figure 10.3: LSduRConfig**

**Description** This container contains the configuration parameters and sub containers of the

[LSduRPath](#page-42-1) 0..\* This container defines a LSduR path (1:1 or 1:n) for one source

42 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

Pdu to 1 or n destination Pdus.

**Tags:** atp.Status=draft

AUTOSAR LSduR module. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

<span id="page-41-0"></span>**10.2.3 LSduRConfig**

LSduRPathSourcePdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

LSduRPathDestinationPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**SWS Item [ECUC\_LSduR\_00005]**

**Container Name** LSduRConfig **Parent Container** [LSduR](#page-38-2)

**Configuration Parameters**

**Included Containers**

+subContainer

+subContainer

LSduRConfig: EcucParamConfContainerDef

+container

LSduR: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

> LSduRPath: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+parameter

+reference

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-42-0"></span>**10.2.4 LSduRPath**

**SWS Item [ECUC\_LSduR\_00006]**

**SWS Item [ECUC\_LSduR\_00007] Container Name** LSduRPathSourcePdu

**SWS Item [ECUC\_LSduR\_00009] Parameter Name** LSduRPathSourcePduId **Parent Container** [LSduRPathSourcePdu](#page-42-2)

**Parent Container** [LSduRPath](#page-42-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Description** This container defines a LSduR path (1:1 or 1:n) for one source Pdu to 1 or n

[LSduRPathDestinationPdu](#page-43-0) 1..\* This container defines the EcuC Pdu representing one or more

[LSduRPathSourcePdu](#page-42-2) 1 This container defines the EcuC Pdu representing the source of

**Description** This container defines the EcuC Pdu representing the source of the routing path.

**Description** Definition of the Handle Pdu Id representing the source of the routing path.

**Link time** –

**Post-build time** –

5

43 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

destinations of the routing path.

**Tags:** atp.Status=draft

<span id="page-42-2"></span>the routing path. **Tags:** atp.Status=draft

<span id="page-42-1"></span>destination Pdus. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Container Name** LSduRPath **Parent Container** [LSduRConfig](#page-41-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Configuration Parameters**

**Included Containers**

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

withAuto = true

**Description** Reference to the EcuC Pdu representing the source of the routing path.

**Description** This container defines the EcuC Pdu representing one or more destinations of the

**Description** Definition of the Handle Pdu Id representing the destination of the routing path.

**Link time** –

**Post-build time** –

5

44 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_LSduR\_00008] Parameter Name** LSduRPathSourcePduRef **Parent Container** [LSduRPathSourcePdu](#page-42-2)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Parent Container** [LSduRPath](#page-42-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_LSduR\_00010] Container Name** LSduRPathDestinationPdu

**SWS Item [ECUC\_LSduR\_00012] Parameter Name** LSduRPathDestinationPduId **Parent Container** [LSduRPathDestinationPdu](#page-43-0)

<span id="page-43-0"></span>routing path.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

45 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**Description** Reference to the EcuC Pdu representing one destination of the routing path.

withAuto = true

**Tags:** atp.Status=draft

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_LSduR\_00011] Parameter Name** LSduRPathDestinationPduRef **Parent Container** [LSduRPathDestinationPdu](#page-43-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

Ecu Configuration Description Template

EcucModuleConfigurationValues

LSduRBswModuleRef: EcucForeignReferenceDef destinationType = ECUC-MODULE-CONFIGURATION-VALUES

ARElement

LSduRTxConfirmation: EcucBooleanParamDef

LSduRUpperModule: EcucBooleanParamDef

<span id="page-45-1"></span>LSduRLowerModule: EcucBooleanParamDef

**Figure 10.4: LSduRBswModules**

**Description** Each container describes a specific BSW module (upper/CDD/lower/IEEE1722Tp) that

configurations may include these modules).

**Link time** –

**Post-build time** –

46 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

The reason to have it as own configuration container instead of implication of the routing path is to be able to configure CDDs properly and to force modules to be used in a post-build situation even though no routing is made to/from this module (future

**Pre-compile time** X VARIANT-PRE-COMPILE,

VARIANT-POST-BUILD

the L-SDU Router shall interface to.

**Tags:** atp.Status=draft

LSduRTransmit: EcucBooleanParamDef

LSduRImmediateTransmit: EcucBooleanParamDef

LSduRProvideTxBuffer: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

LSduRReleaseRxBuffer: EcucBooleanParamDef

LSduRRxIndication: EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-45-0"></span>**10.2.5 LSduRBswModules**

LSduR: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

LSduRBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**SWS Item [ECUC\_LSduR\_00015] Container Name** LSduRBswModules

**Parent Container** [LSduR](#page-38-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

+container

**SWS Item [ECUC\_LSduR\_00018] Parameter Name** LSduRImmediateTransmit **Parent Container** [LSduRBswModules](#page-45-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_LSduR\_00024] Parameter Name** LSduRLowerModule **Parent Container** [LSduRBswModules](#page-45-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_LSduR\_00019] Parameter Name** LSduRProvideTxBuffer **Parent Container** [LSduRBswModules](#page-45-1)

**Type** EcucBooleanParamDef

<span id="page-46-0"></span>APIs.

**Tags:** atp.Status=draft

API is supported. **Tags:** atp.Status=draft

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Description** Specifies if BSW module supports the (IF) ImmediateTransmit API or not. Value true

**Link time** –

**Post-build time** –

**Description** The LSduRLowerModule will decide who will call the APIs and who will implement the

EthIf\_Transmit API. Other APIs are of course also covered.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Specifies if BSW module supports the (IF) ProvideTxBuffer API or not. Value true the

**Link time** –

**Post-build time** –

47 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**Pre-compile time** X All Variants

For example, if the EthIf module is referenced then the L-SDU Router module will implement the LSduR\_EthIfRxIndication API and the L-SDU Router module will call the

An upper module can also be an lower module (e.g. the IEEE1722Tp module).

**Pre-compile time** X All Variants

the API is supported. **Tags:** atp.Status=draft

**SWS Item [ECUC\_LSduR\_00020] Parameter Name** LSduRReleaseRxBuffer **Parent Container** [LSduRBswModules](#page-45-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_LSduR\_00016] Parameter Name** LSduRRxIndication **Parent Container** [LSduRBswModules](#page-45-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_LSduR\_00017]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_LSduR\_00021] Parameter Name** LSduRTxConfirmation **Parent Container** [LSduRBswModules](#page-45-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** LSduRTransmit **Parent Container** [LSduRBswModules](#page-45-1)

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

is supported.

supported.

<span id="page-47-0"></span>supported.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** Specifies if BSW module supports the ReleaseRxBuffer API or not. Value true the API

**Link time** –

**Post-build time** –

**Description** Specifies if BSW module supports the RxIndication API or not. Value true the API is

**Link time** –

**Post-build time** –

**Description** Specifies if BSW module supports the (IF) Transmit API or not. Value true the API is

**Link time** –

**Post-build time** –

5

48 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4 **Description** Specifies if the BSW module supports the TxConfirmation API or not. Value true the

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** The LSduRUpperModule will decide who will call the APIs and who will implement the

For example, if the IEEE1722Tp module is referenced then the L-SDU Router module will implement the LSduR\_Transmit API and the L-SDU Router module will call the

Example, there could be several configurations of EthIf and this reference selects one

An upper module can also be an lower module (e.g. the IEEE1722Tp module).

IEEE1722\_RxIndication API. Other APIs are of course also covered.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This is a reference to one BSW module's configuration (i.e. not the ECUC parameter

**Pre-compile time** X All Variants

API is supported. **Tags:** atp.Status=draft

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_LSduR\_00023] Parameter Name** LSduRUpperModule **Parent Container** [LSduRBswModules](#page-45-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_LSduR\_00022] Parameter Name** LSduRBswModuleRef **Parent Container** [LSduRBswModules](#page-45-1)

<span id="page-48-1"></span>APIs.

**Tags:** atp.Status=draft

<span id="page-48-0"></span>definition template).

**Tags:** atp.Status=draft

**Type** Foreign reference to ECUC-MODULE-CONFIGURATION-VALUES

**Link time** –

**Post-build time** –

49 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

of them.

<span id="page-49-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

50 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-50-0"></span>**A Not applicable requirements**

<span id="page-50-1"></span>**[SWS\_LSduR\_NA]**{DRAFT} dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00493, SRS\_BSW\_00492, SRS\_BSW\_00491, SRS\_BSW\_00490, SRS\_BSW\_00489, SRS\_BSW\_00488, SRS\_BSW\_00487, SRS\_BSW\_00486, SRS\_- BSW\_00485, SRS\_BSW\_00484, SRS\_BSW\_00483, SRS\_BSW\_00482, SRS\_- BSW\_00481, SRS\_BSW\_00480, SRS\_BSW\_00479, SRS\_BSW\_00478, SRS\_- BSW\_00477, SRS\_BSW\_00473, SRS\_BSW\_00472, SRS\_BSW\_00471, SRS\_- BSW\_00470, SRS\_BSW\_00469, SRS\_BSW\_00467, SRS\_BSW\_00466, SRS\_- BSW\_00465, SRS\_BSW\_00464, SRS\_BSW\_00463, SRS\_BSW\_00462, SRS\_- BSW\_00461, SRS\_BSW\_00460, SRS\_BSW\_00459, SRS\_BSW\_00458, SRS\_- BSW\_00457, SRS\_BSW\_00456, SRS\_BSW\_00454, SRS\_BSW\_00453, SRS\_- BSW\_00451, SRS\_BSW\_00450, SRS\_BSW\_00449, SRS\_BSW\_00448, SRS\_- BSW\_00447, SRS\_BSW\_00441, SRS\_BSW\_00440, SRS\_BSW\_00439, SRS\_- BSW\_00437, SRS\_BSW\_00004, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_- BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00159, SRS\_- BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_- BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00171, SRS\_- BSW\_00172, SRS\_BSW\_00300, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_- BSW\_00304, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_- BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00318, SRS\_- BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00327, SRS\_BSW\_00328, SRS\_- BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_- BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_- BSW\_00343, SRS\_BSW\_00344, SRS\_BSW\_00345, SRS\_BSW\_00346, SRS\_- BSW\_00347, SRS\_BSW\_00348, SRS\_BSW\_00351, SRS\_BSW\_00353, SRS\_- BSW\_00357, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00369, SRS\_- BSW\_00373, SRS\_BSW\_00374, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_- BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_- BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_- BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_- BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_- BSW\_00399, SRS\_BSW\_00401, SRS\_BSW\_00402, SRS\_BSW\_00403, SRS\_- BSW\_00407, SRS\_BSW\_00408, SRS\_BSW\_00409, SRS\_BSW\_00410, SRS\_- BSW\_00411, SRS\_BSW\_00413, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_- BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_- BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_-*

*BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00494)*

51 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-51-0"></span>**B Change history of AUTOSAR traceable items**

specification items do not appear as hyperlinks in the document.

**TOSAR Release R23-11**

<span id="page-51-2"></span>**B.1.1 Added Specification Items in R23-11**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-51-1"></span>**B.1 Traceable item history of this document according to AU-**

[\[CP\\_SWS\\_LSduR\\_00001\]](#page-12-6) [\[CP\\_SWS\\_LSduR\\_00002\]](#page-12-5) [\[CP\\_SWS\\_LSduR\\_00003\]](#page-12-4) [\[CP\\_SWS\\_LSduR\\_00004\]](#page-16-3) [\[CP\\_SWS\\_LSduR\\_00005\]](#page-16-2) [\[CP\\_SWS\\_LSduR\\_00006\]](#page-17-0) [\[CP\\_SWS\\_LSduR\\_00007\]](#page-17-1) [\[CP\\_SWS\\_LSduR\\_00008\]](#page-18-2) [\[CP\\_SWS\\_LSduR\\_00009\]](#page-18-4) [\[CP\\_SWS\\_LSduR\\_00010\]](#page-18-3) [\[CP\\_SWS\\_LSduR\\_00011\]](#page-19-2) [\[CP\\_SWS\\_LSduR\\_00012\]](#page-19-3) [\[CP\\_SWS\\_LSduR\\_00013\]](#page-19-4) [\[CP\\_SWS\\_LSduR\\_00014\]](#page-19-5) [\[CP\\_SWS\\_LSduR\\_00015\]](#page-19-6) [\[CP\\_SWS\\_LSduR\\_00016\]](#page-20-0) [\[CP\\_SWS\\_LSduR\\_00017\]](#page-20-1) [\[CP\\_SWS\\_LSduR\\_00018\]](#page-20-2) [\[CP\\_SWS\\_LSduR\\_00019\]](#page-20-3) [\[CP\\_SWS\\_LSduR\\_00020\]](#page-20-4) [\[CP\\_SWS\\_LSduR\\_00021\]](#page-20-5) [\[CP\\_SWS\\_LSduR\\_00022\]](#page-21-2) [\[CP\\_SWS\\_LSduR\\_00023\]](#page-21-3) [\[CP\\_SWS\\_LSduR\\_00024\]](#page-21-4) [\[CP\\_SWS\\_LSduR\\_00025\]](#page-21-5) [\[CP\\_SWS\\_LSduR\\_00026\]](#page-22-0) [\[CP\\_SWS\\_LSduR\\_00027\]](#page-22-1) [\[CP\\_SWS\\_LSduR\\_00028\]](#page-22-2) [\[CP\\_SWS\\_LSduR\\_00029\]](#page-22-3) [\[CP\\_SWS\\_LSduR\\_00030\]](#page-22-4) [\[CP\\_SWS\\_LSduR\\_00031\]](#page-22-5) [\[CP\\_SWS\\_LSduR\\_00032\]](#page-22-6) [\[CP\\_SWS\\_LSduR\\_00033\]](#page-23-1) [\[CP\\_SWS\\_LSduR\\_00034\]](#page-24-4) [\[CP\\_SWS\\_LSduR\\_00035\]](#page-26-5) [\[CP\\_SWS\\_LSduR\\_00036\]](#page-29-2) [\[CP\\_SWS\\_LSduR\\_00037\]](#page-37-3) [\[CP\\_SWS\\_LSduR\\_00038\]](#page-37-4) [\[CP\\_SWS\\_LSduR\\_00039\]](#page-37-5) [\[CP\\_SWS\\_LSduR\\_91001\]](#page-24-5) [\[CP\\_SWS\\_LSduR\\_91002\]](#page-25-5) [\[CP\\_SWS\\_LSduR\\_91003\]](#page-26-4) [\[CP\\_SWS\\_LSduR\\_91004\]](#page-27-2) [\[CP\\_SWS\\_LSduR\\_91005\]](#page-27-3) [\[CP\\_SWS\\_LSduR\\_91006\]](#page-28-4) [\[CP\\_SWS\\_LSduR\\_91007\]](#page-28-5) [\[CP\\_SWS\\_LSduR\\_91008\]](#page-29-1) [\[CP\\_SWS\\_LSduR\\_91009\]](#page-30-3) [\[CP\\_SWS\\_LSduR\\_91010\]](#page-30-4) [\[CP\\_SWS\\_LSduR\\_91011\]](#page-32-2) [\[CP\\_SWS\\_LSduR\\_91012\]](#page-31-2) [\[CP\\_SWS\\_LSduR\\_91013\]](#page-32-3) [\[CP\\_SWS\\_LSduR\\_91014\]](#page-33-4) [\[CP\\_SWS\\_LSduR\\_91015\]](#page-34-3)

[\[CP\\_SWS\\_LSduR\\_91016\]](#page-34-4) [\[CP\\_SWS\\_LSduR\\_91017\]](#page-26-7) [\[SWS\\_LSduR\\_NA\]](#page-50-1)

52 of 52 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-51-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-51-4"></span>**B.1.3 Deleted Specification Items in R23-11**

none

none