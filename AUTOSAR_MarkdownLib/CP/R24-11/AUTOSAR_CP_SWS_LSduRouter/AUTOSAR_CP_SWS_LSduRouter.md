• [LSduR](#page-10-0) is a mandatory upper layer for all communication interface modules and a mandatory lower layer for all direct linked

• Added support for Multicore Distribution

**Document Title** Specification of Linklayer Sdu

**Document Change History**

1 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

modules.

• Editorial changes

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1094

Routing Module

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-10-1) 11

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other modules](#page-13-0) 14

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-17-0) 18

[7.1 L-SDU handling](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.1 L-SDU Reception to upper layer module](#page-20-0) . . . . . . . . . . . . . 21 [7.1.1.1 Communication Interface](#page-20-1) . . . . . . . . . . . . . . . . 21 [7.1.2 L-SDU Transmission from upper layer module\(s\)](#page-22-0) . . . . . . . . 23 [7.1.2.1 Multicast](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.2.2 Communication Interface](#page-23-0) . . . . . . . . . . . . . . . . 24 [7.1.2.3 Error handling](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26

[7.2 Zero Cost Operation](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3 State Management](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.4 Complex Driver Interaction](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.5 Security Events](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.6 Multicore Distribution](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.6.1 Intra-partition Routing Path](#page-30-0) . . . . . . . . . . . . . . . . . . . . 31 [7.6.2 Inter-partition Routing Path](#page-31-0) . . . . . . . . . . . . . . . . . . . . 32 [7.6.2.1 Upper layer module interaction](#page-31-1) . . . . . . . . . . . . . 32 [7.6.2.2 Lower layer Communication Interface module interaction3](#page-32-0)3 [7.6.2.3 Communication Interface Gatewaying](#page-33-0) . . . . . . . . . 34

[7.7 API parameter checking](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.8 Error Classification](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.8.1 Development Errors](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . 35

3 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

[5.1 File structure](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 Code file structure](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.2 Header file structure](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 Version check](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . . 12 [3.2 Related specification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.1.1 Limitations on supported functionality](#page-12-2) . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . 13

[1.1 AUTOSAR architecture](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 L-SDU Router module function overview](#page-7-0) . . . . . . . . . . . . . . . . . . 8 [1.3 L-SDU handling](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[7.8.2 Runtime Errors](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.8.3 Production Errors](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.8.4 Extended Production Errors](#page-34-3) . . . . . . . . . . . . . . . . . . . . 35

[8 API specification](#page-35-0) 36

[8.1 Imported types](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2 Type definitions](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2.1 LSduR\\_PBConfigType](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2.2 LSduR\\_PBConfigIdType](#page-36-0) . . . . . . . . . . . . . . . . . . . . . 37 [8.2.3 LSduR\\_StateType](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.3 Function definitions](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.1 General functions provided by the L-SDU Router](#page-37-1) . . . . . . . . 38 [8.3.1.1 LSduR\\_Init](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.1.2 LSduR\\_GetVersionInfo](#page-38-0) . . . . . . . . . . . . . . . . . . 39 [8.3.1.3 LSduR\\_GetConfigurationId](#page-38-1) . . . . . . . . . . . . . . . 39

[8.3.2 Configurable interfaces definitions for interaction with upper](#page-39-0)

[8.3.3 Configurable interfaces definitions for lower layer communi-](#page-41-1)

[8.4 Callback notifications](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.5 Scheduled functions](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6 Expected interfaces](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6.1 Mandatory interfaces](#page-44-3) . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6.2 Optional interfaces](#page-44-4) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.7 Service Interfaces](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

[9 Sequence diagrams](#page-46-0) 47

[10 Configuration specification](#page-48-0) 49

4 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

[9.1 L-SDU transmission](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [9.2 L-SDU reception](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48

[10.1 How to read this chapter](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.1.1 Variants](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.2 Containers and configuration parameters](#page-49-0) . . . . . . . . . . . . . . . . . . 50 [10.2.1 LSduR](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.2.2 LSduRGeneral](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [10.2.3 LSduRConfig](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [10.2.4 LSduRPath](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [10.2.5 LSduRBswModules](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.3 Published Information](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64

[layer module](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[cation interface module interaction](#page-41-1) . . . . . . . . . . . . . . . . 42

[8.3.2.1 LSduR\\_<User:Up>Transmit](#page-39-1) . . . . . . . . . . . . . . . 40 [8.3.2.2 LSduR\\_<User:Up>CancelTransmit](#page-40-0) . . . . . . . . . . . 41 [8.3.2.3 LSduR\\_<User:Up>ReleaseRxBuffer](#page-41-0) . . . . . . . . . . 42

[8.3.3.1 LSduR\\_<User:Lo>RxIndication](#page-42-0) . . . . . . . . . . . . . 43 [8.3.3.2 LSduR\\_<User:Lo>TxConfirmation](#page-42-1) . . . . . . . . . . . 43 [8.3.3.3 LSduR\\_<User:Lo>TriggerTransmit](#page-43-0) . . . . . . . . . . . 44

[A Not applicable requirements](#page-64-0) 65

[B Change history of AUTOSAR traceable items](#page-65-0) 66

[lease R23-11](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [B.1.1 Added Specification Items in R23-11](#page-65-2) . . . . . . . . . . . . . . . 66 [B.1.2 Changed Specification Items in R23-11](#page-65-3) . . . . . . . . . . . . . 66 [B.1.3 Deleted Specification Items in R23-11](#page-65-4) . . . . . . . . . . . . . . 66

[lease R24-11](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [B.2.1 Added Specification Items in R24-11](#page-66-1) . . . . . . . . . . . . . . . 67 [B.2.2 Changed Specification Items in R24-11](#page-66-2) . . . . . . . . . . . . . 67 [B.2.3 Deleted Specification Items in R24-11](#page-66-3) . . . . . . . . . . . . . . 67 [B.2.4 Added Constraints in R24-11](#page-66-4) . . . . . . . . . . . . . . . . . . . 67 [B.2.5 Changed Constraints in R24-11](#page-66-5) . . . . . . . . . . . . . . . . . 67 [B.2.6 Deleted Constraints in R24-11](#page-66-6) . . . . . . . . . . . . . . . . . . 67

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-65-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-66-0)

5 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

6 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**Known Limitations**

• No content

<span id="page-6-0"></span>**1 Introduction and functional overview**

<Provider:Lo> APIs, e.g. EthIf, IEEE1722Tp;

figuration and implementation could result in one module.

upper or lower layer modules of the L-SDU Router.

or "lower layer modules" (e.g. EthIf).

<span id="page-6-1"></span>**1.1 AUTOSAR architecture**

SAEJ1939Tp, V2XGeoNetworking module.

ule types:

layer.

This specification describes the functionality, API and the configuration for the AU-TOSAR Basic Software module L-SDU Router. The L-SDU Router module provides services for routing L-SDUs (Link Layer Service Data Units) using the following mod-

• Communication interface modules, that use the <Provider:Up> or

The routing of L-SDUs is performed based on statically defined L-SDU identifiers. Thus, no L-SDU is routed dynamically during run-time, e.g. dependent on its payload.

The location of related modules can be "upper layer modules" (e.g. IEEE1722Tp) and/

The L-SDU Router act as mandatory upper layer of all communication interface modules and as mandatory lower layer of all direct linked modules, e.g. PduR, <Bus>Nm, <Bus>Tp, <Bus>TSyn, XCPon<Bus>, TcpIp, Firewall, Busmirroring, SAEJ1939Nm,

The L-SDU Router and PDU Router share similar functionality and therefore the con-

The L-SDU Router can be easily configured to support other upper and lower layer modules. This approach also allows to integrate Complex Device Drivers (CDDs) as

The L-SDU Router act as central module in the AUTOSAR communication structure between the communication hardware abstraction layer and communication service

7 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

[Figure](#page-7-1) [1.1](#page-7-1) gives an overview of the AUTOSAR communication structure

<span id="page-7-1"></span>**Figure 1.1: Communication Structure**

8 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-7-0"></span>**1.2 L-SDU Router module function overview**

The detailed L-SDU Router module structure is shown in [Figure](#page-8-1) [1.2.](#page-8-1)

<span id="page-8-1"></span>**Figure 1.2: Detailed L-SDU Router Structure**

• The **L-SDU Router routing paths**: static routing paths describing the routing attributes for each L-SDU to be routed. The routing paths can be (if supported) updated post-build loadable in the programming state of the ECU or selected when initializing the L-SDU Router by post-build selectable (see section [10.1.1\)](#page-48-2).

• The **L-SDU Router Engine**: the actual code performing routing actions according to the L-SDU Router routing paths. The L-SDU Router Engine has to deal with:

IEEE1722Tp\_RxIndication to IEEE1722Tp\_RxIndication,

L-SDUs are identified by static L-SDU IDs. The L-SDU Router module determines the destination of an L-SDU by using the L-SDU ID in a static configuration table. L-SDUs are used for the data exchange of the modules directly above the L-SDU Router module, e.g. the IEEE1722Tp module. The routing operation of the L-SDU Router module does not modify the L-SDU, it simply forwards the L-SDU to the destination

9 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**–** Translating the source L-SDU ID to the destination L-SDU ID (e.g. LSduR\_

The L-SDU Router module mainly consists of two parts:

<span id="page-8-0"></span>**1.3 L-SDU handling**

module.

**–** Routing L-SDU from source(s) to destination(s),

The L-SDU ID is set in the configuration that also implements the API. This will allow an efficient implementation of look-up tables in each module receiving an L-SDU ID (e.g. the L-SDU Router module's configuration contains the L-SDU ID for the LSduR\_ EthIfTxConfirmation, while EthIf module's configuration contains the L-SDU ID

∗ Singlecast (1:1) an L-SDU from a local module to a communication

∗ Multicast (1:n) an L-SDU from a local module to communication in-

∗ Singlecast (1:1) an L-SDU from a communication interface module

∗ Multicast (1:n) an I-PDU from a communication interface module to

∗ Fan-in (n:1) an I-PDU from communication interface modules to a

10 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

The following list summarizes the routing capabilities of LSduR:

• Transmission from upper layer

**–** Communication Interface

interface module.

terface modules.

**–** Communication Interface

to a local module.

local modules.

local module.

• Reception to upper layer

for the EthIf\_Transmit).

1. L-SDU Forwarding

<span id="page-10-1"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:** PDU Protocol Data Unit.

I-PDU ID I-PDU Identifier.

L-PDU ID L-PDU Identifier. SDU Service Data Unit.

L-SDU ID L-SDU identifier

ule that are not included in the [\[1,](#page-11-3) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the LSduR mod-

I-PDU Interaction Layer PDU. An I-PDU consists of data (buffer), length and I-PDU ID.

L-PDU is bus specific, e.g. Ethernet frame.

L-SDU ID and may L-PDU specific information transported via meta data.

Router module can be utilized for internal routing purposes, and in combination

(a) direct data provision: data to be transmitted are provided directly at the transmit request. The destination Communication Interface may behave in two ways, either copy the data directly or defer the copy to a trigger transmit. (b) trigger transmit data provision: data to be transmitted are not provided at the transmit request, but will be retrieved by the Communication

L-SDU Router module can be utilized for internal routing purposes.

L-PDU Data Link Layer PDU. One or more I-PDUs are packed into one L-PDU. The

L-SDU Data link layer service data unit. An L-SDU consists of data(buffer), length,

<span id="page-10-0"></span>L-SDU Router Module that transfers L-SDUs from one module to another module. The

Upper Layer Modules (Up) Modules above the L-SDU Router. This layer includes e.g. PDU Router, IEEE1722Tp or TcpIp module. Lower Layer Modules (Lo) Module that transfers L-SDUs from one module to another module. The L-SDU

The SrcLo is always one. <DstLo> Lower layer Communication Interface module acting as a destination of the L-SDU. The DstLo may by one to many.

multicast operation Simultaneous transmission of L-SDUs to a group of receivers, i.e. 1:n routing.

Interface module via a callback function.

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

11 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<Lo> Lower layer communication interface module. <Up> Upper layer communication Interface module

data provision Provision of data to interface modules.

with PDU Router for gateway operations. <SrcLo> Lower layer Communication Interface module acting as a source of the L-SDU.

<span id="page-11-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_Gateway

<span id="page-11-8"></span>[6] Specification of ECU Configuration

AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR\_CP\_EXP\_BSWDistributionGuide

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-11-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

12 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-11-6"></span>[4] Requirements on Gateway

<span id="page-11-9"></span>[7] Guide to BSW Distribution

<span id="page-11-2"></span>**3.2 Related specification**

quired specification for LSduR.

General], which is also valid for LSduR.

<span id="page-11-4"></span>[2] General Specification of Basic Software Modules

<span id="page-11-5"></span>[3] General Requirements on Basic Software Modules

<span id="page-11-7"></span>[5] Specification of IEEE1722 Transport Protocol Module AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-11-3"></span>[1] Glossary

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-12-0"></span>**4 Constraints and assumptions**

• have mechanisms for signal extraction or conversion,

• make any L-SDU payload dependent routing decisions,

• have mechanisms for data integrity checking (like checksums),

the upper layer module is not aware how many destinations there are:

the last TxConfirmation from destination lower layer.

upper layer only if all destination lower layers return E\_OK.

the last destination has confirmed the transmission.

at least one destination lower layer reports E\_OK.

for upper layer module (e.g. IEEE1722Tp module):

L-SDU Router module will affect these functionalities.

<span id="page-12-3"></span>**4.2 Applicability to car domains**

• support routing of I-PDUs between Communication Interface modules with rate

The L-SDU Router module supports fan-out of L-SDUs transmitted from a local module (e.g. IEEE1722Tp) to more than one destinations. There are some limitations if the L-SDU shall be transmitted to more than one destination (fan-out 1:n; n>1), because

• The L-SDU Router reports E\_OK for a Transmit request from an upper layer if

• The L-SDU Router gives a TxConfirmation to the upper layer when it receives

• The L-SDU Router returns E\_OK for a ReleaseRxBuffer requested from the

• The TxConfirmation of the Communication Interface API will be handled in the way that the local module (e.g. IEEE1722Tp module) will be informed when

If the L-SDU fan-out is performed by the L-SDU Router, this has further consequences

Note that above limitations are not set as requirements since they do not concern functionality provided by the L-SDU router module. But implication of the use of the

13 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

The L-SDU Router is used in all ECUs where communication is necessary.

<span id="page-12-1"></span>**4.1 Limitations**

conversion.

The L-SDU Router module does not:

• change or modify the L-SDU,

<span id="page-12-2"></span>**4.1.1 Limitations on supported functionality**

<span id="page-13-0"></span>**5 Dependencies to other modules**

• <Lo>\_Transmit (e.g. EthIf\_Transmit)

Communication Interface modules:

modules:

<span id="page-13-1"></span>**5.1 File structure**

<span id="page-13-2"></span>**5.1.1 Code file structure**

<span id="page-13-3"></span>**5.1.2 Header file structure**

<span id="page-13-5"></span>**[CP\_SWS\_LSduR\_00001]** *Status:* DRAFT

in separate header files.c

<span id="page-13-4"></span>**[CP\_SWS\_LSduR\_00002]** *Status:* DRAFT

duR\_EthIf.h.

*Upstream requirements:* [SRS\\_BSW\\_00415](#page-15-1)

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-15-2)

dThe L-SDU Router implementation shall include Det.h.c

The L-SDU Router module depends on the APIs and capabilities of the used communication hardware abstraction layer modules and the used communication service layer

Upper layer modules which process I-PDUs originating from Communication Interface

For details refer to the Chapter 5.1.6 "Code file structure" in [\[2,](#page-11-4) SWS\_BSWGeneral].

The code file structure is not defined within this specification completely. However to

dThe L-SDU Router module shall provide the functions used by the different modules

Example: If EthIf is used then the L-SDU Router module shall provide LS-

14 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

modules. Basically the API functions required by the L-SDU Router module are:

• <Up>\_RxIndication (e.g. IEEE1722Tp\_RxIndication),

allow integration to other modules the following structure is needed.

• <Up>\_TxConfirmation (e.g. IEEE1722Tp\_TxConfirmation)

<span id="page-14-1"></span>**[CP\_SWS\_LSduR\_00003]** *Status:* DRAFT

ber.c

*Upstream requirements:* [SRS\\_BSW\\_00003](#page-15-3)

of source code and configuration.

<span id="page-14-0"></span>**5.2 Version check**

dAll L-SDU Router header files shall contain a software and specification version num-

This structure allows the separation between platform, compiler and implementation specific definitions and declarations from general definitions as well as the separation

For details refer to the chapter 5.1.8 "Version Check" in [\[2,](#page-11-4) SWS\_BSWGeneral].

15 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

[\[CP\\_SWS\\_LSduR\\_00003\]](#page-14-1)

[\[CP\\_SWS\\_LSduR\\_91005\]](#page-37-4)

[\[CP\\_SWS\\_LSduR\\_91014\]](#page-43-1)

[\[CP\\_SWS\\_LSduR\\_00002\]](#page-13-4)

[\[CP\\_SWS\\_LSduR\\_91003\]](#page-35-4)

[\[CP\\_SWS\\_LSduR\\_91003\]](#page-35-4)

[\[CP\\_SWS\\_LSduR\\_91004\]](#page-36-2)

[\[CP\\_SWS\\_LSduR\\_00001\]](#page-13-5)

[\[CP\\_SWS\\_LSduR\\_91006\]](#page-37-3) [\[CP\\_SWS\\_LSduR\\_91007\]](#page-38-2)

[\[CP\\_SWS\\_LSduR\\_91007\]](#page-38-2) [\[CP\\_SWS\\_LSduR\\_91008\]](#page-38-3) [\[CP\\_SWS\\_LSduR\\_91009\]](#page-39-2) [\[CP\\_SWS\\_LSduR\\_91011\]](#page-42-2) [\[CP\\_SWS\\_LSduR\\_91012\]](#page-41-2) [\[CP\\_SWS\\_LSduR\\_91013\]](#page-42-3)

[\[CP\\_SWS\\_LSduR\\_00034\]](#page-33-3) [\[CP\\_SWS\\_LSduR\\_91001\]](#page-34-4)

[\[CP\\_SWS\\_LSduR\\_91006\]](#page-37-3) [\[CP\\_SWS\\_LSduR\\_91007\]](#page-38-2)

[\[CP\\_SWS\\_LSduR\\_91015\]](#page-44-5) [\[CP\\_SWS\\_LSduR\\_91016\]](#page-45-1)

[\[CP\\_SWS\\_LSduR\\_00035\]](#page-36-3) [\[CP\\_SWS\\_LSduR\\_00037\]](#page-48-3) [\[CP\\_SWS\\_LSduR\\_00038\]](#page-48-4) [\[CP\\_SWS\\_LSduR\\_00039\]](#page-49-2)

[\[CP\\_SWS\\_LSduR\\_00028\]](#page-26-3) [\[CP\\_SWS\\_LSduR\\_00029\]](#page-26-4) [\[CP\\_SWS\\_LSduR\\_00030\]](#page-27-0) [\[CP\\_SWS\\_LSduR\\_00031\]](#page-27-1) [\[CP\\_SWS\\_LSduR\\_00032\]](#page-27-2) [\[CP\\_SWS\\_LSduR\\_91005\]](#page-37-4)

[\[CP\\_SWS\\_LSduR\\_91006\]](#page-37-3) [\[CP\\_SWS\\_LSduR\\_91007\]](#page-38-2)

The following tables reference the requirements specified in [\[3,](#page-11-5) CP\_SRS\_BSWGeneral] and [\[4,](#page-11-6) CP\_SRS\_Gateway] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this

<span id="page-15-10"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[CP\\_SWS\\_LSduR\\_91003\]](#page-35-4) [\[CP\\_SWS\\_LSduR\\_91004\]](#page-36-2)

<span id="page-15-5"></span>**[SRS\_BSW\_00310]** API naming convention [\[CP\\_SWS\\_LSduR\\_00033\]](#page-28-1) [\[CP\\_SWS\\_LSduR\\_91006\]](#page-37-3)

<span id="page-15-4"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[CP\\_SWS\\_LSduR\\_00026\]](#page-26-1) [\[CP\\_SWS\\_LSduR\\_00027\]](#page-26-2)

5

16 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-15-0"></span>**6 Requirements Tracing**

<span id="page-15-3"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-15-13"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-15-6"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-15-2"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-15-14"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-15-8"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from

<span id="page-15-11"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-15-15"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-15-1"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

they require

post-build configuration

configuration structure as single

exclusively for one module shall be separated into a dedicated header file

<span id="page-15-16"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-15-9"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

means that this requirement is not fulfilled by this document.

able to initialize variables and hardware in a separate initialization

Modules shall check passed API

Modules shall allow the enabling/ disabling of detection and reporting of

implemented by AUTOSAR Basic Software Modules shall be void

specifications shall specify at least in the description which other modules

multiple sets of parameters after code has been loaded and started

<span id="page-15-12"></span><span id="page-15-7"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[CP\\_SWS\\_LSduR\\_91005\]](#page-37-4) **[SRS\_BSW\_00337]** Classification of development errors [\[CP\\_SWS\\_LSduR\\_91001\]](#page-34-4)

parameters for validity

development errors.

version and identification information

**Requirement Description Satisfied by**

[\[CP\\_SWS\\_LSduR\\_00035\]](#page-36-3) [\[CP\\_SWS\\_LSduR\\_91003\]](#page-35-4)

[\[CP\\_SWS\\_LSduR\\_00031\]](#page-27-1) [\[CP\\_SWS\\_LSduR\\_00038\]](#page-48-4)

[\[CP\\_SWS\\_LSduR\\_00036\]](#page-39-3) [\[CP\\_SWS\\_LSduR\\_00039\]](#page-49-2) [\[CP\\_SWS\\_LSduR\\_91004\]](#page-36-2) [\[CP\\_SWS\\_LSduR\\_91008\]](#page-38-3)

[\[CP\\_SWS\\_LSduR\\_00042\]](#page-23-2) [\[CP\\_SWS\\_LSduR\\_00043\]](#page-23-1)

[\[CP\\_SWS\\_LSduR\\_00040\]](#page-21-0) [\[CP\\_SWS\\_LSduR\\_00041\]](#page-21-1)

[\[CP\\_SWS\\_LSduR\\_00007\]](#page-19-1) [\[CP\\_SWS\\_LSduR\\_00008\]](#page-20-2) [\[CP\\_SWS\\_LSduR\\_00010\]](#page-20-3) [\[CP\\_SWS\\_LSduR\\_00011\]](#page-21-2) [\[CP\\_SWS\\_LSduR\\_00012\]](#page-21-3) [\[CP\\_SWS\\_LSduR\\_00013\]](#page-21-4) [\[CP\\_SWS\\_LSduR\\_00014\]](#page-22-2) [\[CP\\_SWS\\_LSduR\\_00015\]](#page-22-3) [\[CP\\_SWS\\_LSduR\\_00016\]](#page-24-0) [\[CP\\_SWS\\_LSduR\\_00017\]](#page-24-1) [\[CP\\_SWS\\_LSduR\\_00018\]](#page-24-2) [\[CP\\_SWS\\_LSduR\\_00019\]](#page-24-3) [\[CP\\_SWS\\_LSduR\\_00022\]](#page-25-2) [\[CP\\_SWS\\_LSduR\\_00030\]](#page-27-0)

[\[CP\\_SWS\\_LSduR\\_91009\]](#page-39-2) [\[CP\\_SWS\\_LSduR\\_91011\]](#page-42-2) [\[CP\\_SWS\\_LSduR\\_91012\]](#page-41-2) [\[CP\\_SWS\\_LSduR\\_91013\]](#page-42-3)

[\[CP\\_SWS\\_LSduR\\_91009\]](#page-39-2) [\[CP\\_SWS\\_LSduR\\_91011\]](#page-42-2) [\[CP\\_SWS\\_LSduR\\_91012\]](#page-41-2) [\[CP\\_SWS\\_LSduR\\_91013\]](#page-42-3)

[\[CP\\_SWS\\_LSduR\\_00010\]](#page-20-3) [\[CP\\_SWS\\_LSduR\\_00024\]](#page-25-4)

[\[CP\\_SWS\\_LSduR\\_00049\]](#page-30-1)

[\[CP\\_SWS\\_LSduR\\_00037\]](#page-48-3)

[\[CP\\_SWS\\_LSduR\\_00034\]](#page-33-3)

[\[CP\\_SWS\\_LSduR\\_00023\]](#page-25-3)

[\[CP\\_SWS\\_LSduR\\_91014\]](#page-43-1)

[\[CP\\_SWS\\_LSduR\\_91014\]](#page-43-1)

[\[CP\\_SWS\\_LSduR\\_00025\]](#page-26-5)

4

<span id="page-16-0"></span>**[SRS\_GTW\_06141]** L-SDU Router transparent routing [\[CP\\_SWS\\_LSduR\\_00005\]](#page-18-1) [\[CP\\_SWS\\_LSduR\\_00006\]](#page-19-0)

**Table 6.1: Requirements Tracing**

17 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**Requirement Description Satisfied by**

<span id="page-16-10"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[CP\\_SWS\\_LSduR\\_91001\]](#page-34-4)

<span id="page-16-8"></span>**[SRS\_BSW\_00460]** Reentrancy Levels [\[CP\\_SWS\\_LSduR\\_00049\]](#page-30-1)

execute a service offered by a BSW module in different partitions

reconfigured while the configuration table to be reconfigured is not in use

shall be updateable at post-build time

be identified by an unique ID number

shall behave such that the source module does not need to know that there is more than one destination

than one source to one destination using a FIFO shall be supported by

<span id="page-16-4"></span>**[SRS\_GTW\_06119]** Confirmation in case of multicast [\[CP\\_SWS\\_LSduR\\_00043\]](#page-23-1)

<span id="page-16-11"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-16-7"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

<span id="page-16-15"></span>**[SRS\_GTW\_06002]** The Routing Configuration

<span id="page-16-12"></span>**[SRS\_GTW\_06097]** A Routing Configuration shall

<span id="page-16-3"></span>**[SRS\_GTW\_06125]** Multicast implementation in PduR

<span id="page-16-2"></span>**[SRS\_GTW\_06126]** Routing of non-TP PDUs from more

<span id="page-16-9"></span>**[SRS\_GTW\_06142]** L-SDU Router error handling for

<span id="page-16-13"></span>**[SRS\_GTW\_06144]** L-SDU Router interface (API) for IEEE1722Tp

<span id="page-16-5"></span>**[SRS\_GTW\_06143]** L-SDU Router error handling for local

<span id="page-16-14"></span>**[SRS\_GTW\_06145]** L-SDU Router interface (API) for bus

<span id="page-16-1"></span>**[SRS\_GTW\_06146]** L-SDU Router resource usage shall

module configured

the PDU Router

unknown PDU-ID

reception or transmission

and network interfaces

be scalable to zero

<span id="page-16-6"></span>**[SRS\_GTW\_06001]** Gateway shall be only be

<span id="page-17-0"></span>**7 Functional specification**

Services (upper layer module), see [Figure](#page-7-1) [1.1.](#page-7-1)

• **PDU Reception to local module(s)**:

more upper layer modules,

module on request of one upper layer module,

gatewayed via the PduR to another lower layer module.

EthIf), 0x42, [LSDUR\\_E\\_PDU\\_INSTANCES\\_LOST](#page-34-5)) shall be called.

the IEEE1722Tp module.

<span id="page-17-1"></span>**[CP\_SWS\_LSduR\_00004]**

*Status:* DRAFT

module.c

Id.

classes of operations:

The L-SDU Router module is an L-SDU transfer unit placed above Communication Interface modules (lower layer module) and below the modules of of the Communication

For example, the IEEE1722Tp module [\[5\]](#page-11-7) support IEEE1722-stream related communication and resides in the Communication Service layer. The IEEE1722Tp module is the upper layer module, which request transmission by calling Transmit of the the L-SDU Router module. The L-SDU Router module forward reception of data by calling RxIndication or indicate transmission confirmation by calling TxConfirmation of

From the ECU point of view, the L-SDU Router module can perform two different

**–** receive L-SDUs from one lower layer module and forward them to one or

• **PDU Transmission from local module(s)**: transmit L-SDUs to one lower layer

The combination of L-SDU Reception and L-SDU Gateway via the PduR is allowed. Example: The IEEE1722Tp module is receiving an L-SDU in the same time that it is

dWhen the LSduR reports a development, runtime, or transient error, it shall use the moduleId of the caller module as instanceId when calling the Default Error Tracer

For example: When an error is detected during the LSduR\_EthIfRxIndication, Det\_ReportError(51 (Module id of LSduR), 65 (ModuleId (used as InstanceId) of

Note: The standardized module ID is found in the List of Basic Software Modules document [\[2\]](#page-11-4). The parameter [LSduRBswModuleRef](#page-63-1) identifies the module used. With this information the moduleId can be retrieved in the BswModuleDescription.module

18 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-18-0"></span>**7.1 L-SDU handling**

<span id="page-18-1"></span>**[CP\_SWS\_LSduR\_00005]** *Status:* DRAFT

ration].

identifying the PDU.

ID is shown as parameter):

*Upstream requirements:* [SRS\\_GTW\\_06141](#page-16-0)

dThe L-SDU Router module shall transfer an L-SDU without modification in a consis-

An L-SDU is identified by the L-SDU ID and/or the symbolic name (i.e. the Symbolic NameValue of the container of the PDU [\[6,](#page-11-8) Specification of ECU Configuration]). For post-build the L-SDU ID is required because the L-SDU must be identified after the L-SDU Router module is compiled. If the L-SDU Router module is pre-compile (i.e. in source code) the symbolic names may be used, see [\[6,](#page-11-8) Specification of ECU Configu-

Each BSW module that handles L-SDUs and provides an API for L-SDUs must contain a list of L-SDU IDs [\[6\]](#page-11-8). This means that each called module will have a look-up table

Example: The IEEE1722Tp module calls LSduR\_IEEE1722TpTransmit (here the L-SDU Router module configuration contains the L-SDU ID), the L-SDU Router module will call EthIf\_Transmit (here the EthIf module configuration contains the L-SDU ID), the EthIf will call LSduR\_EthIfTxConfirmation (here the L-SDU Router module configuration contains the L-SDU ID), and L-SDU Router module will call IEEE1722Tp\_TxConfirmation (here the IEEE1722Tp module configuration contains the L-SDU ID). The example is illustrated in the following [Figure](#page-19-2) [7.1](#page-19-2) (only L-SDU

19 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

tent manner from the source module to the destination module(s).c

<span id="page-19-2"></span>**Figure 7.1: I-SDU ID Example**

dThe L-SDU Router module shall identify a routing path uniquely by the combination of source module L-SDU ID (located in the L-SDU Router configuration) and destination

dThe L-SDU Router module shall convert the L-SDU ID to the destination module(s) for both Transmit path and TxConfirmation/RxIndication/ReleaseRxBuffer

Example: The IEEE1722Tp module transmits an L-SDU to EthIf. The LSduR\_ IEEE1722TpTransmit is called. The L-SDU Router module will convert the source L-SDU ID (L-SDU Router module configuration) to one L-SDU ID for EthIf (EthIf module configuration). The PduInfoType value received from the IEEE1722Tp module is

Example: The EthIf module will call LSduR\_EthIfTxConfirmation with an L-SDU ID and, dependent on the success of the transmission, with a [result](#page-43-2) E\_OK (successful transmission) or E\_NOT\_OK (not successful transmission). Then the L-

20 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

L-SDU IDs (located in the called destination module configurations).c

<span id="page-19-0"></span>**[CP\_SWS\_LSduR\_00006]** *Status:* DRAFT

<span id="page-19-1"></span>**[CP\_SWS\_LSduR\_00007]** *Status:* DRAFT

path.c

*Upstream requirements:* [SRS\\_GTW\\_06141](#page-16-0)

*Upstream requirements:* [SRS\\_GTW\\_06141](#page-16-0)

copied to the EthIf module without change.

SDU Router module will convert this L-SDU ID and forward the call to IEEE1722Tp using IEEE1722Tp\_TxConfirmation with the converted L-SDU ID and the received

dThe L-SDU Router module shall only route L-SDUs according to the routing paths

dLSduR generator (validation) shall deny configurations where L-SDUs with different

The receive operation of the L-SDU Router module is either finalized by an RxIndication ([LSduR\\_<User:Lo>RxIndication](#page-42-4)) from a lower layer module (Communication Interface) or , if configured, by a call of ReleaseRxBuffer ([LSduR\\_<User:Up>](#page-41-3) [ReleaseRxBuffer](#page-41-3)) from the receiving upper layer module (e.g. IEEE1722 applica-

The RxIndication function is originated from the lower layer either in the context of a cyclic function after polling a communication driver or in the context of an interrupt.

The ReleaseRxBuffer function is originated from the upper layer either in context of the RxIndication or in the context context of a cyclic function after RxIndication

The source Communication Interface module indicates a received L-SDU by calling [LSduR\\_<User:Lo>RxIndication](#page-42-4). The L-SDU may have multiple local destination

dThe L-SDU Router module shall provide 1:n routing for an L-SDU received from a Communication Interface module and routed to one or more upper layer module(s).c

21 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-20-3"></span>**[CP\_SWS\_LSduR\_00010] Support of 1:n routing for an received L-SDU**

*Upstream requirements:* [SRS\\_GTW\\_06141,](#page-16-0) [SRS\\_GTW\\_06146](#page-16-1)

tion) after RxIndication from a lower layer module has been called.

[result](#page-43-2).

<span id="page-20-2"></span>**[CP\_SWS\_LSduR\_00008]** *Status:* DRAFT

given in the configuration.c

<span id="page-20-4"></span>**[CP\_SWS\_LSduR\_00009]**

*Status:* DRAFT

has been called.

<span id="page-20-1"></span>**7.1.1.1 Communication Interface**

modules configured by the routing path.

*Status:* DRAFT

*Upstream requirements:* [SRS\\_GTW\\_06141](#page-16-0)

MetaDataTypes are connected by a routing path.c

<span id="page-20-0"></span>**7.1.1 L-SDU Reception to upper layer module**

Example: An L-SDU is received on EthIf and forwarded to IEEE1722Tp.

<span id="page-21-2"></span>**[CP\_SWS\_LSduR\_00011]** *Status:* DRAFT

<span id="page-21-3"></span>**[CP\_SWS\_LSduR\_00012]** *Status:* DRAFT

*Upstream requirements:* [SRS\\_GTW\\_06141](#page-16-0)

*Upstream requirements:* [SRS\\_GTW\\_06141](#page-16-0)

L-SDU that are longer/shorter than configured.

<span id="page-21-0"></span>**[CP\_SWS\_LSduR\_00040] Support of n:1 routing for L-PDUs**

communication interface modules to one upper layer module.c

<span id="page-21-1"></span>**[CP\_SWS\_LSduR\_00041] Handling for n:1 routing for L-PDUs**

not check the length of the L-SDU.c

*Status:* DRAFT

*Status:* DRAFT

<span id="page-21-4"></span>**[CP\_SWS\_LSduR\_00013]** *Status:* DRAFT

*Upstream requirements:* [SRS\\_GTW\\_06126](#page-16-2)

*Upstream requirements:* [SRS\\_GTW\\_06126](#page-16-2)

*Upstream requirements:* [SRS\\_GTW\\_06141](#page-16-0)

[PDU\\_INSTANCES\\_LOST](#page-34-5) to the DET module.c

Note: A L-SDU may be received by one or more upper layer modules in the same time as gatewayed via the PduR to one or more Communication Interface destinations.

dWhen the [LSduR\\_<User:Lo>RxIndication](#page-42-4) is called the L-SDU Router module

dIf an L-SDU received by a local module is directly forwarded, the L-SDU Router shall

Since the L-SDU Router module will not buffer this L-SDU it does not have to reject

dThe L-SDU Router module shall provide n:1 routing for L-PDUs received from multiple

dIf [LSduR\\_<User:Lo>RxIndication](#page-42-4) is called for a n:1 routing point and the <Up>\_ RxIndication call of the most recent request has not returned, the L-SDU Router shall return immediately without calling <Up>\_RxIndication and report [LSDUR\\_E\\_-](#page-34-5)

dIn case of a singlecast (1:1) reception, when upper layer source module calls [LSduR\\_<User:Up>ReleaseRxBuffer](#page-41-3) the L-SDU Router shall call <Lo>\_Re-

22 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

leaseRxBuffer of the corresponding Communication Interface module.c

shall call <Up>\_RxIndication for each destination upper layer module.c

<span id="page-22-2"></span>**[CP\_SWS\_LSduR\_00014]** *Status:* DRAFT

has been received.c

Interface).

to lower layer destination(s).

<span id="page-22-3"></span>**[CP\_SWS\_LSduR\_00015]** *Status:* DRAFT

<span id="page-22-1"></span>**7.1.2.1 Multicast**

*Upstream requirements:* [SRS\\_GTW\\_06141](#page-16-0)

feature as described in Section [4.1.1.](#page-12-2)

mission from an upper layer source module.c

*Upstream requirements:* [SRS\\_GTW\\_06141](#page-16-0)

<span id="page-22-0"></span>**7.1.2 L-SDU Transmission from upper layer module(s)**

dIn case of a multicast (1:n, n>1) reception, the L-SDU Router shall call the <Lo>\_ReleaseRxBuffer of the corresponding Communication Interface module when the last [LSduR\\_<User:Up>ReleaseRxBuffer](#page-41-3) call of the corresponding upper layer module

The transmit operations of the lower layer destination modules are always asynchronous. This means that a transmission service request returns immediately after the I-PDU has been passed by the L-SDU Router module to the lower layer destination(s). If the L-SDU Router module is notified by lower layer destination modules via [LSduR\\_<User:Lo>TxConfirmation](#page-42-5) (Communication Interface) after successful or failed transmission of the L-SDU, the L-SDU Router module will forward this confirmation to the upper layer module via <Up>\_TxConfirmation (Communication

The transmit operation of the L-SDU Router module is triggered by a L-SDU Transmit request from an upper layer source module and the L-SDU Router forwards the request

dThe L-SDU shall not be buffered in the L-SDU Router module in case of L-SDU trans-

The multicast feature is separated to an own section since there are issues using this

23 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

Further requirements that are directly handled by the L-SDU Router module:

<span id="page-23-2"></span>**[CP\_SWS\_LSduR\_00042] Handling of multicast transmission request**

dIf the provided L-SDU ID represents a group of PDUs (multicast transmit request) and at least one of the forwarded transmit requests returns successfully, the function

Note that Communication Interfaces returning with E\_OK will transmit their data either

<span id="page-23-1"></span>**[CP\_SWS\_LSduR\_00043] Handling of confirmation upon multicast transmission**

dIn case of a multicast (1:n, n>1) Communication Interface transmission, the L-SDU Router shall call the transmit confirmation API of the upper layer module when the last transmit confirmation from a Communication Interface module which supports

Note: The above requirement even works if not all destinations provide TxConfirma-

Implementation note: When the source module requests a transmission and the LSduR will make a multicast (1:n, n>1), all the L-SDUs in the request and the multicast will have different L-SDU IDs. Therefore the L-SduR must remember the L-SDU ID from

There are four ways that L-SDUs can be transmitted on Communication Interface:

1. Direct data provision - where the upper layer module is calling the [LS](#page-39-4)[duR\\_<User:Up>Transmit](#page-39-4) function, the L-SDU Router module forwards the call to <Lo>\_Transmit and the data is copied by the lower Communication Interface

2. Trigger transmit provision - where the lower Communication Interface module requests transmission of an L-SDU by using the [LSduR\\_-](#page-43-3) [<User:Lo>TriggerTransmit](#page-43-3), and L-SDU Router module forwards the call to <Up>\_TriggerTransmit and the data is copied to the destination's buffer by

3. Trigger transmit provision - Where the upper layer module calls the [LSduR\\_<User:Up>Transmit](#page-39-4) function, the L-SDU Router module forwards the call to <Lo>\_Transmit and the data is not copied by the lower module (Com-

24 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

the transmission request so the transmission can be confirmed correctly

*Status:* DRAFT

directly or via trigger transmit.

*Status:* DRAFT

transmit confirmation has been received.c

<span id="page-23-0"></span>**7.1.2.2 Communication Interface**

module in the call.

the upper layer module.

**request**

tions.

*Upstream requirements:* [SRS\\_GTW\\_06125](#page-16-3)

[LSduR\\_<User:Up>Transmit](#page-39-4) shall return E\_OK.c

*Upstream requirements:* [SRS\\_GTW\\_06125,](#page-16-3) [SRS\\_GTW\\_06119](#page-16-4)

munication Interface module). The data will later be requested by the lower layer

The confirmation of the transmission of the L-SDU is the same for the direct and

dWhen the Communication Interface module calls [LSduR\\_<User:Lo>TxConfirma](#page-42-5)[tion](#page-42-5) the L-SDU Router shall call <Up>\_TxConfirmation in the upper layer module

dIf the L-SDU is transmitted by an upper layer module the L-SDU Router module shall

dWhen upper layer source module calls [LSduR\\_<User:Up>Transmit](#page-39-4) the L-SDU Router shall call <Lo>\_Transmit for each Communication Interface destination

dIf singlecast (1:1) the return value of the <Lo>\_Transmit call shall be forwarded to

The upper layer module must be informed whether it has to reset the update-bits.

25 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

and forward the transmission [result](#page-43-2) from the lower to the upper layer module.c

using [LSduR\\_<User:Lo>TxConfirmation](#page-42-5).

trigger transmit data provision:

*Upstream requirements:* [SRS\\_GTW\\_06141](#page-16-0)

*Upstream requirements:* [SRS\\_GTW\\_06141](#page-16-0)

*Upstream requirements:* [SRS\\_GTW\\_06141](#page-16-0)

*Upstream requirements:* [SRS\\_GTW\\_06141](#page-16-0)

**7.1.2.2.1 Trigger transmit data provision**

not check the length of the L-SDU.c

<span id="page-24-0"></span>**[CP\_SWS\_LSduR\_00016]** *Status:* DRAFT

<span id="page-24-1"></span>**[CP\_SWS\_LSduR\_00017]** *Status:* DRAFT

<span id="page-24-2"></span>**[CP\_SWS\_LSduR\_00018]** *Status:* DRAFT

<span id="page-24-3"></span>**[CP\_SWS\_LSduR\_00019]** *Status:* DRAFT

the upper layer source module.c

module.c

<span id="page-25-2"></span>**[CP\_SWS\_LSduR\_00022]** *Status:* DRAFT

<span id="page-25-3"></span>**[CP\_SWS\_LSduR\_00023]** *Status:* DRAFT

<span id="page-25-0"></span>**7.1.2.3 Error handling**

upper layer source module.

<span id="page-25-4"></span>**[CP\_SWS\_LSduR\_00024]** *Status:* DRAFT

*Upstream requirements:* [SRS\\_GTW\\_06146](#page-16-1)

call each other without using LSduR module functions.c

Compile.

<span id="page-25-1"></span>**7.2 Zero Cost Operation**

*Upstream requirements:* [SRS\\_GTW\\_06141](#page-16-0)

by calling <Up>\_TriggerTransmit.c

*Upstream requirements:* [SRS\\_GTW\\_06143](#page-16-5)

Transmit to the lower layer module.c

dThe L-SDU Router module shall forward a [LSduR\\_<User:Lo>TriggerTransmit](#page-43-3) request by the Communication Interface lower layer module to the upper layer module

dThe L-SDU Router module shall copy the return value from the <Up>\_Trigger

For errors occurred using singlecast or multicast over Communication Interface modules, no specific error handling is done. Errors in return values are forwarded to the

Zero cost operation is an optimization that may be done where source and destination modules are single and in source code (one of the modules must be in source code otherwise the L-SDU Router must create glue-code for the function call). For example an ECU with a IEEE1722Tp module and a single Ethernet network, the LSduR\_ IEEE1722Transmit may directly call the EthIf\_Transmit without any logic inside

This optimization is only possible where routing paths are of configuration class Pre-

dIf [LSduRZeroCostOperation](#page-52-0) is set to true and all routing paths are of configuration class Pre-Compile; modules directly above or below the L-SDU Router may directly

26 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

the L-SDU Router Module. The L-SDU Router becomes a macro layer.

<span id="page-26-5"></span>**[CP\_SWS\_LSduR\_00025]** *Status:* DRAFT

shall report an error.c

<span id="page-26-0"></span>**7.3 State Management**

<span id="page-26-1"></span>**[CP\_SWS\_LSduR\_00026]** *Status:* DRAFT

<span id="page-26-2"></span>**[CP\_SWS\_LSduR\_00027]** *Status:* DRAFT

<span id="page-26-3"></span>**[CP\_SWS\_LSduR\_00028]** *Status:* DRAFT

<span id="page-26-4"></span>**[CP\_SWS\_LSduR\_00029]** *Status:* DRAFT

*Upstream requirements:* [SRS\\_GTW\\_06146](#page-16-1)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-15-4)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-15-4)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-15-4)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-15-4)

[ONLINE](#page-37-6) as defined in [LSduR\\_StateType](#page-37-7)c

dIf [LSduRZeroCostOperation](#page-52-0) is set to true and at least one routing path is not of configuration class Pre-Compile; the L-SDU Router module configuration generator

The state machine of the L-SDU Router module is depicted in [Figure](#page-27-3) [7.2.](#page-27-3)

dOnly one instance of the state machine shall exist in the L-SDU Router module.c

dThe L-SDU Router module shall consist of two states, [LSDUR\\_UNINIT](#page-37-5) and [LSDUR\\_-](#page-37-6)

dThe L-SDU Router module shall be in the state [LSDUR\\_UNINIT](#page-37-5) after power up the

dThe L-SDU Router module shall change to the state [LSDUR\\_ONLINE](#page-37-6) when the L-

27 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

SDU Router has successfully been initialized via the function [LSduR\\_Init](#page-37-8)c

L-SDU Router module (i.e. before calling the [LSduR\\_Init](#page-37-8) function).c

<span id="page-27-3"></span>**Figure 7.2: L-SDU Router states**

dThe L-SDU Router module shall perform routing of L-SDUs according to the L-

dThe L-SDU Router module shall perform no routing when it is in the uninitialized state

dIf the L-SDU Router module has not been initialized (state [LSDUR\\_UNINIT](#page-37-5) all functions except [LSduR\\_Init](#page-37-8) and [LSduR\\_GetVersionInfo](#page-38-4) shall report the error [LS-](#page-34-6)[DUR\\_E\\_UNINIT](#page-34-6) via the DET when called, when [LSduRDevErrorDetect](#page-51-0) is enabled.c

28 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

SDU Router routing tables only when it is in the online state [LSDUR\\_ONLINE](#page-37-6)c

<span id="page-27-0"></span>**[CP\_SWS\_LSduR\_00030]** *Status:* DRAFT

<span id="page-27-1"></span>**[CP\_SWS\_LSduR\_00031]** *Status:* DRAFT

<span id="page-27-2"></span>**[CP\_SWS\_LSduR\_00032]** *Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-15-4)

[LSDUR\\_UNINIT](#page-37-5)c

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-15-4) [SRS\\_GTW\\_06141](#page-16-0)

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-15-4) [SRS\\_GTW\\_06001](#page-16-6)

Besides the modules of the Communication Service layer (e.g. IEEE1722Tp module) and the modules of the Hardware Abstraction layer (e.g. EthIf module), Complex

Whether a CDD is an upper layer or a lower layer module for the LSduR is configurable via the [LSduRUpperModule](#page-62-0) or [LSduRLowerModule](#page-59-0) configuration parameters of the

A CDD can require Communication Interface API, depending on the configuration parameters LSduRCommunicationInterface (e.g. [LSduRTransmit](#page-61-0)) of the [LS](#page-58-1)[duRBswModules](#page-58-1) configuration. The API functions provided by the LSduR for the CDD interaction contain the CDD's service prefix as specified by the apiServicePrefix

The LSduR provides the unique transmit function LSduR\_<Cdd>Transmit for each upper layer CDD. When a callout function of the LSduR is invoked from a lower layer module for a L-SDU that is transmitted or received by an upper layer CDD, the LSduR

For a lower layer CDD that requires a Communication Interface API, the LSduR provides a unique set of Communication Interface API functions LSduR\_<Cdd>Rx Indication and - if configured - LSduR\_<Cdd>TxConfirmation and LS-

When an API function of the LSduR is invoked from an upper layer module for a L-SDU that is transmitted or received by a lower layer CDD, the L-SduR invokes the

To determine if a L-SDU is transmitted or received by a CDD, the LSduR has to examine

• If the source L-SDU of a routing path references a PDU in the PDU list that is also referenced by an upper layer CDD, the L-SDU is transmitted by the CDD.

• If the destination L-SDU of a routing path references a PDU in the PDU list that is also referenced by an upper layer CDD, the L-SDU is received by the CDD.

• If the source L-SDU of a routing path references a PDU in the PDU list that is also referenced by a lower layer CDD, the L-SDU is received from the CDD.

• If the destination L-SDU of a routing path references a PDU in the PDU list that is also referenced by a lower layer CDD, the L-SDU is transmitted via the CDD.

dThe LSduR shall use the apiServicePrefix attribute of the CDD's vendor specific module definition (EcucModuleDef element) to replace the <Lo> and <Up> tags of

29 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

Drivers (CDD) are also possible as upper or lower layer modules for the LSduR.

<span id="page-28-0"></span>**7.4 Complex Driver Interaction**

[LSduRBswModules](#page-58-1) configuration.

configuration parameter, see [\[CP\\_SWS\\_LSduR\\_00033\]](#page-28-1).

invokes the corresponding target function of the CDD.

duR\_<Cdd>TriggerTransmit, see Section [8.3.3.](#page-41-1)

the origin of the references to the PDU list in the EcuC module:

corresponding target function of the CDD.

<span id="page-28-1"></span>**[CP\_SWS\_LSduR\_00033]** *Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-15-5)

the GenericComServices APIs. The CDD's vendor specific module definition can be indirectly accessed via the configuration parameter [LSduRBswModuleRef](#page-63-1) which references the top-level element of the concrete configuration of the CDD (i.e., Ecuc ModuleConfigurationValues element) which references the CDD's vendor spe-

The L-SDU Router module, in collaboration with the PDU Router module, is distributed over all partitions and acts as a central inter-partition dispatcher for any inter-partition

For further explanations about the distribution principles, please see chapter "Com-

<span id="page-29-2"></span>**[CP\_SWS\_LSduR\_00044] L-SDU Router module configuration generation con-**

dThe L-SDU Router module configuration generator shall examine the partition assignment of each source/destination L-SDU of all routing path instances. The L-SDU Router module configuration generator shall consider the PDU Router module

Note: The generation of L-SDU Router and PDU Router module could result in one

<span id="page-29-3"></span>**[CP\_SWS\_LSduR\_00045] L-SDU Router module configuration generation con-**

dThe L-SDU Router module configuration generator shall take over the dedicated partition reference if an EcucPduDedicatedPartition container is available for the respective module, referred by EcucPduDedicatedPartitionBswModuleRef.c

30 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

(inter-core) routing path(s), mainly for gateway and multicast use cases.

configuration to support an optimized multicore routing implementation.c

module, since both modules provide nearly the same functionality

Stack Distribution" within the [\[7,](#page-11-9) Guide to BSW Distribution].

cific module definition (EcucModuleDef element).c

The module does not report security events.

<span id="page-29-1"></span>**7.6 Multicore Distribution**

**sider the partition assignment**

**sider dedicated partition references**

*Status:* DRAFT

*Status:* DRAFT

<span id="page-29-0"></span>**7.5 Security Events**

<span id="page-30-2"></span>**[CP\_SWS\_LSduR\_00046] Utilization of a default partition reference**

<span id="page-30-3"></span>**[CP\_SWS\_LSduR\_00047] Determine intra-partition communication**

<span id="page-30-4"></span>**[CP\_SWS\_LSduR\_00048] Determine inter-partition communication**

<span id="page-30-1"></span>**[CP\_SWS\_LSduR\_00049] Generation of init function per ECUC partition**

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-16-7) [SRS\\_BSW\\_00460](#page-16-8)

dIn case no module individual dedicated partition reference (EcucPduDedicated Partition) is available for the respective module, the L-SDU Router module con-

dThe L-SDU Router module configuration generator shall process a routing path as intra-partition communication, if both connected L-SDUs (source and target) are as-

dThe L-SDU Router module configuration generator shall process a routing path as inter-partition communication, if the connected source and target L-SDU are assigned

dIn configurations, in which upper and/or lower layers reside in different partitions, the L-SDU Router module configuration generator shall provide the possibility to generate

dThe L-SDU Router shall only accept LSduRRoutingPathGroups, which contain [LS-](#page-54-1)

The intra-partition communication behavior should not be altered, even though there

31 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-30-5"></span>**[CP\_SWS\_LSduR\_00050] Determine support of L-SDU routing path groups**

[duRPath](#page-54-1)s having all destination L-SDUs assigned to the same partition.c

are upper and/or lower layers, which reside in different partitions.

figuration generator shall take over the default partition reference of the L-SDU.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

to different partitions.c

*Status:* DRAFT

one init function per ECUC partition.c

<span id="page-30-0"></span>**7.6.1 Intra-partition Routing Path**

signed to the same partition.c

<span id="page-31-4"></span>**[SWS\_LSduR\_CONSTR\_00001] Support of trigger transmit for intra-partion rout-**

dFor routing paths with TriggerTransmit Transmission from an upper layer module the

This chapter describes, how the L-SDU Router module shall handle inter-partition routing paths. This means a destination PDU is mapped to a different ECUC partition than

The LSduR need to perform the actual cross-partition communication with respect to

Note: The [\[7,](#page-11-9) Guide to BSW Distribution] describes the ways how to solve a context switch in a multicore environment within its chapter "BSW Distribution in Multi-Core

<span id="page-31-2"></span>**[CP\_SWS\_LSduR\_00051] Interpretation of return value for transmission via inter-**

dFor inter-partition routing paths, the return value of the function [LSduR\\_<User:Up>](#page-39-4) [Transmit](#page-39-4) shall reflect if the L-SDU Router module itself has accepted the transmit

<span id="page-31-3"></span>**[CP\_SWS\_LSduR\_00052] Execution of code per ECUC partition for transmission**

dFor inter-partition routing paths, the call to the function [LSduR\\_<User:Up>Trans](#page-39-4)[mit](#page-39-4) shall only execute code that is assigned to the same ECUC partition. The L-SDU Router module shall not call the <Provider:Lo>\_Transmit in the call context of [LSduR\\_<User:Up>Transmit](#page-39-4). The L-SDU Router module shall call <Provider:Lo>\_Transmit in the ECUC partition context of the <Provider:Lo> module (in fact of the ECUC partition defined via the EcucPduDefaultPartition Ref or the EcucPduDedicatedPartitionRef of the [LSduRPathDestination-](#page-57-0)

32 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

L-SDU Router shall accept intra-partition routings only.c

<span id="page-31-0"></span>**7.6.2 Inter-partition Routing Path**

<span id="page-31-1"></span>**7.6.2.1 Upper layer module interaction**

the corresponding source Pdu.

data and call context.

**partion routing paths**

**via inter-partion routing paths**

*Status:* DRAFT

request or not.c

*Status:* DRAFT

[PduRef](#page-57-0)).c

Systems".

**ings**

*Status:* DRAFT

<span id="page-32-1"></span>**[CP\_SWS\_LSduR\_00053] Execution of code per ECUC partition for release re-**

dFor inter-partition routing paths, the call to the function [LSduR\\_<User:Up>Re](#page-41-3)[leaseRxBuffer](#page-41-3) shall only execute code that is assigned to the same ECUC partition. The L-SDU Router module shall not call the <Provider:Lo>\_ReleaseRxBuffer in the call context of [LSduR\\_<User:Up>ReleaseRxBuffer](#page-41-3). The L-SDU Router module shall call <Provider:Lo>\_ReleaseRxBuffer in the ECUC partition context of the <Provider:Lo> module (in fact of the ECUC partition defined via the EcucPdu DefaultPartitionRef or the EcucPduDedicatedPartitionRef of the [LSduR-](#page-57-0)

<span id="page-32-2"></span>**[CP\_SWS\_LSduR\_00054] Execution of code per ECUC partition for reception via**

dFor inter-partition routing paths, the call to the function [LSduR\\_<User:Lo>RxIndi](#page-42-4)[cation](#page-42-4) shall only execute code that is assigned to the same ECUC partition. The L-SDU Router module shall not call the <Provider:Up>\_RxIndication in the call context of [LSduR\\_<User:Lo>RxIndication](#page-42-4). L-SDU Router module shall call <Provider:Up>\_RxIndication in the ECUC partition context of the <Provider:Up> module (in fact of the ECUC partition context defined via the Ecuc PduDefaultPartitionRef or the EcucPduDedicatedPartitionRef of the [LS-](#page-56-0)

<span id="page-32-3"></span>**[CP\_SWS\_LSduR\_00055] Execution of code per ECUC partition for transmission**

dFor inter-partition routing paths, the call to the function [LSduR\\_<User:Lo>TxCon](#page-42-5)[firmation](#page-42-5) shall only execute code that is assigned to the same ECUC partition. The L-SDU Router module shall not call the <Provider:Up>\_TxConfirmation in the call context of PduR\_<User:Lo>TxConfirmation. The L-SDU Router module shall call <Provider:Up>\_TxConfirmation in the ECUC partition context of the <Provider:Up> module (in fact of the ECUC partition context defined via the Ecuc PduDefaultPartitionRef or the EcucPduDedicatedPartitionRef of the [LS-](#page-56-0)

33 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-32-0"></span>**7.6.2.2 Lower layer Communication Interface module interaction**

**ception buffer via inter-partion routing paths**

*Status:* DRAFT

[PathDestinationPduRef](#page-57-0)).c

**inter-partion routing paths**

[duRPathSourcePduRef](#page-56-0)).c

[duRPathSourcePduRef](#page-56-0)).c

**confirmation via inter-partion routing paths**

*Status:* DRAFT

*Status:* DRAFT

<span id="page-33-0"></span>**7.6.2.3 Communication Interface Gatewaying**

code that is assigned to the same ECUC partition:

• [LSduR\\_<SrcLo>RxIndication](#page-42-4),

• [LSduR\\_<DstLo>TriggerTransmit](#page-43-3),

• [LSduR\\_<DstLo>TxConfirmation](#page-42-5).

<span id="page-33-1"></span>**7.7 API parameter checking**

<span id="page-33-3"></span>**[CP\_SWS\_LSduR\_00034]** *Status:* DRAFT

<span id="page-33-2"></span>**7.8 Error Classification**

which may occur in BSW modules.

the respective subsections below.

**of interface gatewaying**

*Status:* DRAFT

<span id="page-33-4"></span>**[CP\_SWS\_LSduR\_00056] Execution of code per ECUC partition for transmission, transmission confirmation and reception via an inter-partion routing path**

dFor inter-partition routing paths, the call to the following functions shall only execute

The L-SDU Router module shall not call the <DstLo>\_Transmit in the call context of [LSduR\\_<SrcLo>RxIndication](#page-42-4). The L-SDU Router module call <DstLo>\_Transmit in the ECUC partition context of the <DstLo> module (in fact of the ECUC partition context defined via the EcucPduDefaultPartitionRef or the EcucPduDedi-

dIf development error detection is enabled, a PDU identifier is not within the specified range, and the PDU identifier is configured to be used by the L-SDU Router module, the L-SDU Router module shall report the error [LSDUR\\_E\\_PDU\\_ID\\_INVALID](#page-34-7) to the

Section "Error Handling" of the document [\[2,](#page-11-4) SWS BSW General] "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types

Based on this foundation, the following section specifies particular errors arranged in

34 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

catedPartitionRef of the [LSduRPathDestinationPduRef](#page-57-0)).c

*Upstream requirements:* [SRS\\_GTW\\_06142,](#page-16-9) [SRS\\_BSW\\_00323](#page-15-6)

DET module, when [LSduRDevErrorDetect](#page-51-0) is enabled.c

<span id="page-34-7"></span><span id="page-34-6"></span>LSDUR\_E\_UNINIT 0x01

<span id="page-34-5"></span>LSDUR\_E\_PDU\_INSTANCES\_LOST 0x04

<span id="page-34-4"></span>**[CP\_SWS\_LSduR\_91001] Definiton of development errors in module LSduR**

*Type of error Related error code Error value* Invalid configuration pointer LSDUR\_E\_INIT\_FAILED 0x00

Invalid PDU identifier LSDUR\_E\_PDU\_ID\_INVALID 0x02 Null pointer has been passed as an argument LSDUR\_E\_PARAM\_POINTER 0x03

<span id="page-34-8"></span>**[CP\_SWS\_LSduR\_91002] Definiton of runtime errors in module LSduR**

The IEEE1722Tp module does not define production errors.

The LSduR module does not define extended production errors.

*Type of error Related error code Error value*

35 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-15-7) [SRS\\_BSW\\_00323,](#page-15-6) [SRS\\_BSW\\_00452](#page-16-10)

<span id="page-34-0"></span>**7.8.1 Development Errors**

*Status:* DRAFT

API service (except LSduR\_GetVersionInfo) used without module initialization or LSduR\_Init called in any state other than LSDUR\_UNINIT

Loss of a PDU instance (buffer overrun in gateway

<span id="page-34-3"></span>**7.8.4 Extended Production Errors**

<span id="page-34-2"></span>**7.8.3 Production Errors**

<span id="page-34-1"></span>**7.8.2 Runtime Errors**

*Status:* DRAFT

d

c

d

c

operation)

<span id="page-35-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

The post-build-time configuration fulfills two functionalities:

ration may be reprogrammed after compile-time

[00305](#page-15-10)

and one is selected at init of the L-SDU Router module

<span id="page-35-6"></span>**[CP\_SWS\_LSduR\_91017] Definition of imported datatypes of module LSduR** d

• Post-build selectable, where more than one configuration is located in the ECU,

• Post-build loadable, where one configuration is located in the ECU. This configu-

Basically there is no restriction to mix both selectable and loadable. Typically the postbuild loadable is located in its own flash sector where it can be reprogrammed without

*Upstream requirements:* [SRS\\_BSW\\_00400,](#page-15-8) [SRS\\_BSW\\_00438,](#page-16-11) [SRS\\_BSW\\_00404,](#page-15-9) [SRS\\_BSW\\_-](#page-15-10)

<span id="page-35-5"></span>5

36 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-35-4"></span>**[CP\_SWS\_LSduR\_91003] Definition of datatype LSduR\_PBConfigType**

<span id="page-35-1"></span>**8.1 Imported types**

<span id="page-35-2"></span>**8.2 Type definitions**

<span id="page-35-3"></span>**8.2.1 LSduR\_PBConfigType**

affecting other modules/applications.

*Name* LSduR\_PBConfigType (draft)

*Elements* Implementation specific

*Status:* DRAFT

*Kind* Structure

Comtype

c

d

4

dThe type [LSduR\\_PBConfigType](#page-35-5) is an external data structure containing post-buildtime configuration data of the L-SDU Router module which shall be implemented in

*Description* Data structure containing post-build-time configuration data of the L-SDU Router.

*Type* – *Comment* –

**Tags:** atp.Status=draft

*Upstream requirements:* [SRS\\_BSW\\_00438,](#page-16-11) [SRS\\_BSW\\_00404](#page-15-9)

This type is returned by the [LSduR\\_GetConfigurationId](#page-38-5) API.

<span id="page-36-2"></span>**[CP\_SWS\_LSduR\_91004] Definition of datatype LSduR\_PBConfigIdType**

*Description* Identification of the post-build configuration currently used for routing L-SDUs. An ECU may contain several configurations (post-build selectable), each have unique Id.

37 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

*Upstream requirements:* [SRS\\_BSW\\_00405,](#page-15-11) [SRS\\_BSW\\_00305,](#page-15-10) [SRS\\_GTW\\_06097](#page-16-12)

*Available via* LSduR.h

<span id="page-36-3"></span>**[CP\_SWS\_LSduR\_00035]** *Status:* DRAFT

Note: see chapter [Section](#page-13-1) [5.1](#page-13-1)

<span id="page-36-0"></span>**8.2.2 LSduR\_PBConfigIdType**

*Status:* DRAFT

*Kind* Type *Derived from* uint16

*Available via* LSduR.h

<span id="page-36-1"></span>**8.2.3 LSduR\_StateType**

*Name* LSduR\_PBConfigIdType (draft)

<span id="page-36-4"></span>**Tags:** atp.Status=draft

This type is returned by the [LSduR\\_GetConfigurationId](#page-38-5) API.

LSduR\_PBcfg.c.c

c

d

c

<span id="page-37-4"></span>**[CP\_SWS\_LSduR\_91005] Definition of datatype LSduR\_StateType**

*Upstream requirements:* [SRS\\_BSW\\_00305,](#page-15-10) [SRS\\_BSW\\_00335,](#page-15-12) [SRS\\_BSW\\_00406](#page-15-4)

*Range* LSDUR\_UNINIT – L-SDU Router not initialized

<span id="page-37-7"></span><span id="page-37-6"></span><span id="page-37-5"></span>LSDUR\_ONLINE – L-SDU Router initialized successfully

*Status:* DRAFT

*Kind* Enumeration

*Available via* LSduR.h

<span id="page-37-0"></span>**8.3 Function definitions**

*Status:* DRAFT

*Service Name* LSduR\_Init (draft) *Syntax* void LSduR\_Init (

*Service ID [hex]* 0x1

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LSduR.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Description* Initializes the L-SDU Router

<span id="page-37-2"></span>**8.3.1.1 LSduR\_Init**

*Name* LSduR\_StateType (draft)

*Description* States of the L-SDU Router

**Tags:** atp.Status=draft

<span id="page-37-1"></span>**8.3.1 General functions provided by the L-SDU Router**

[00310](#page-15-5)

<span id="page-37-3"></span>**[CP\_SWS\_LSduR\_91006] Definition of API function LSduR\_Init**

*Parameters (in)* ConfigPtr Pointer to post build configuration

**Tags:** atp.Status=draft

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-15-13) [SRS\\_BSW\\_00358,](#page-15-14) [SRS\\_BSW\\_00414,](#page-15-15) [SRS\\_BSW\\_-](#page-15-5)

38 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-37-8"></span>[const LSduR\\_PBConfigType\\*](#page-35-5) ConfigPtr

d

c

d

c

Integration note: To avoid problems calling the PDU Router module uninitialized it is

important that the PDU Router module is initialized before interfaced modules. Note: NULL pointer checking is specified within document [\[2,](#page-11-4) SWS BSW General].

<span id="page-38-2"></span>**[CP\_SWS\_LSduR\_91007] Definition of API function LSduR\_GetVersionInfo**

<span id="page-38-4"></span>Std\_VersionInfoType versionInfo

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-15-13) [SRS\\_BSW\\_00358,](#page-15-14) [SRS\\_BSW\\_00414,](#page-15-15) [SRS\\_BSW\\_-](#page-15-5)

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

<span id="page-38-3"></span>**[CP\_SWS\_LSduR\_91008] Definition of API function LSduR\_GetConfigurationId**

<span id="page-38-5"></span>5

39 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-38-0"></span>**8.3.1.2 LSduR\_GetVersionInfo**

*Status:* DRAFT

*Service ID [hex]* 0x2

*Return value* None

*Available via* LSduR.h

<span id="page-38-1"></span>**8.3.1.3 LSduR\_GetConfigurationId**

*Service Name* LSduR\_GetConfigurationId (draft)

void )

*Status:* DRAFT

*Service ID [hex]* 0x3

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

d

c

d

[00310](#page-15-5)

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

*Upstream requirements:* [SRS\\_GTW\\_06097,](#page-16-12) [SRS\\_BSW\\_00310](#page-15-5)

*Syntax* [LSduR\\_PBConfigIdType](#page-36-4) LSduR\_GetConfigurationId (

*Service Name* LSduR\_GetVersionInfo (draft) *Syntax* void LSduR\_GetVersionInfo (

)

4

*Return value* [LSduR\\_PBConfigIdType](#page-36-4) Identifier of the post-build time configuration

**Tags:** atp.Status=draft

post-build time configuration of the L-SDU Router module.c

*Description* Returns the unique identifier of the post-build time configuration of the L-SDU Router

dThe function [LSduR\\_GetConfigurationId](#page-38-5) shall return the unique identifier of the

<span id="page-39-0"></span>**8.3.2 Configurable interfaces definitions for interaction with upper layer mod-**

<span id="page-39-2"></span>**[CP\_SWS\_LSduR\_91009] Definition of API function LSduR\_<User:Up>Transmit**

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

*Upstream requirements:* [SRS\\_GTW\\_06144,](#page-16-13) [SRS\\_GTW\\_06145,](#page-16-14) [SRS\\_BSW\\_00310](#page-15-5)

<span id="page-39-4"></span>const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

5

40 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* LSduR.h

<span id="page-39-3"></span>**[CP\_SWS\_LSduR\_00036]** *Status:* DRAFT

**ule**

*Upstream requirements:* [SRS\\_GTW\\_06097](#page-16-12)

<span id="page-39-1"></span>**8.3.2.1 LSduR\_<User:Up>Transmit**

*Service Name* LSduR\_<User:Up>Transmit (draft)

)

*Syntax* Std\_ReturnType LSduR\_<User:Up>Transmit ( PduIdType TxPduId,

*Status:* DRAFT

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

c

d

E\_NOT\_OK: Cancellation was rejected by the destination module.

4

<span id="page-40-1"></span>**[CP\_SWS\_LSduR\_91020] Definition of API function LSduR\_<User:Up>Cancel**

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

41 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

*Description* Requests transmission of a PDU.

<span id="page-40-0"></span>**8.3.2.2 LSduR\_<User:Up>CancelTransmit**

*Service Name* LSduR\_<User:Up>CancelTransmit (draft)

)

module.

**Tags:** atp.Status=draft

*Syntax* Std\_ReturnType LSduR\_<User:Up>CancelTransmit ( PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

*Available via* LSduR\_<module>.h

c

**Transmit**

d

*Status:* DRAFT

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Available via*

c

*Sync/Async* Synchronous

**Tags:** atp.Status=draft

<span id="page-41-0"></span>**8.3.2.3 LSduR\_<User:Up>ReleaseRxBuffer**

*Service Name* LSduR\_<User:Up>ReleaseRxBuffer (draft) *Syntax* void LSduR\_<User:Up>ReleaseRxBuffer ( PduIdType RxPduId

<span id="page-41-3"></span>)

*Status:* DRAFT

*Service ID [hex]* 0x7

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Available via* LSduR\_<module>.h

**face module interaction**

**RxBuffer**

d

c

<span id="page-41-2"></span>**[CP\_SWS\_LSduR\_91012] Definition of API function LSduR\_<User:Up>Release**

*Upstream requirements:* [SRS\\_GTW\\_06144,](#page-16-13) [SRS\\_GTW\\_06145,](#page-16-14) [SRS\\_BSW\\_00310](#page-15-5)

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId *Parameters (in)* RxPduId Identifier of the received PDU.

**Tags:** atp.Status=draft

*Description* Indication from the upper layer to release the lower layer reception buffer.

argument in the Det call originated from APIs listed in this section.

<span id="page-41-1"></span>**8.3.3 Configurable interfaces definitions for lower layer communication inter-**

Since the API description now has a generic approach, the serviceIds of the lower layer API functions are generic as well. To differentiate between several lower layers, the LSduR uses the moduleIds of the lower layer modules as the instanceId

42 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-42-0"></span>**8.3.3.1 LSduR\_<User:Lo>RxIndication**

*Service Name* LSduR\_<User:Lo>RxIndication (draft)

)

*Syntax* void LSduR\_<User:Lo>RxIndication (

<span id="page-42-4"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

**Tags:** atp.Status=draft

*Status:* DRAFT

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LSduR\_<module>.h

*Status:* DRAFT

*Service ID [hex]* 0x40

*Sync/Async* Synchronous

<span id="page-42-1"></span>**8.3.3.2 LSduR\_<User:Lo>TxConfirmation**

*Service Name* LSduR\_<User:Lo>TxConfirmation (draft) *Syntax* void LSduR\_<User:Lo>TxConfirmation (

)

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Sync/Async* Synchronous

**dication**

d

c

d

**Confirmation**

<span id="page-42-2"></span>**[CP\_SWS\_LSduR\_91011] Definition of callback function LSduR\_<User:Lo>RxIn-**

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

*Upstream requirements:* [SRS\\_GTW\\_06144,](#page-16-13) [SRS\\_GTW\\_06145,](#page-16-14) [SRS\\_BSW\\_00310](#page-15-5)

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

<span id="page-42-3"></span>**[CP\_SWS\_LSduR\_91013] Definition of callback function LSduR\_<User:Lo>Tx**

<span id="page-42-5"></span>5

43 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

*Upstream requirements:* [SRS\\_GTW\\_06144,](#page-16-13) [SRS\\_GTW\\_06145,](#page-16-14) [SRS\\_BSW\\_00310](#page-15-5)

<span id="page-43-3"></span>data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

4

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

<span id="page-43-1"></span>**[CP\_SWS\_LSduR\_91014] Definition of callback function LSdu**

*Upstream requirements:* [SRS\\_GTW\\_06144,](#page-16-13) [SRS\\_GTW\\_06145,](#page-16-14) [SRS\\_BSW\\_00310](#page-15-5)

*Syntax* Std\_ReturnType LSduR\_<User:Lo>TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

**Tags:** atp.Status=draft

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

44 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

the PDU failed.

<span id="page-43-2"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

*Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU. **Tags:** atp.Status=draft

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

d

c

*Available via* LSduR\_<module>.h

**R\_<User:Lo>TriggerTransmit** *Status:* DRAFT

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* LSduR\_<module>.h

*Sync/Async* Synchronous

<span id="page-43-0"></span>**8.3.3.3 LSduR\_<User:Lo>TriggerTransmit**

*Service Name* LSduR\_<User:Lo>TriggerTransmit (draft)

)

<span id="page-44-0"></span>**8.4 Callback notifications**

<span id="page-44-1"></span>**8.5 Scheduled functions**

<span id="page-44-2"></span>**8.6 Expected interfaces**

<span id="page-44-3"></span>**8.6.1 Mandatory interfaces**

depend on the configuration.

<span id="page-44-4"></span>**8.6.2 Optional interfaces**

of the module.

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-15-16)

**LSduR**

d

c

There are no callback notifications defined.

L-SDU Router does not require scheduled functions.

In this chapter all interfaces required from other modules are listed.

container using the [LSduRBswModuleRef](#page-63-1) reference parameter.

*API Function Header File Description*

As any L-SDU Router operation is triggered by an adjacent communication module the

The L-SDU router module is modeled as a generic module that can interface to different upper and lower modules. The approach taken to model this generic approach is to have a virtual module called GenericComServices. This virtual module contains a set of APIs that the L-SDU router will call in upper layer or lower layer modules. These APIs are generic in the way that they contain a tag <Lo> and <Up> that is replaced with the interfaced module. The tag is set by the configuration in the [LSduRBswModules](#page-58-1)

The L-SDU Router does not require mandatory interfaces. The required API functions

<span id="page-44-5"></span>**[CP\_SWS\_LSduR\_91015] Definition of mandatory interfaces required by module**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This section defines all interfaces, which are required to fulfill an optional functionality

45 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

been configured then this callout shall be called.

layer reception buffer.

changing PduInfoPtr.

transmit a PDU.

communication interface module.

module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->Sdu Length. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->Sdu Length. If not, it returns E\_NOT\_OK without

confirms the transmission of a PDU, or the failure to

<span id="page-45-1"></span>**[CP\_SWS\_LSduR\_91016] Definition of optional interfaces requested by module**

<Provider:Lo>\_ReleaseRxBuffer LSduR\_<module>.h Indication from the upper layer to release the lower

<Provider:Up>\_RxIndication – Indication of a received PDU from a lower layer

<Provider:Up>\_TriggerTransmit – Within this API, the upper layer module (called

<Provider:Up>\_TxConfirmation – The lower layer communication interface module

46 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<Provider:Lo>\_Transmit – Requests transmission of a PDU.

**LSduR**

d

c

<span id="page-45-0"></span>**8.7 Service Interfaces**

There are no service interfaces defined.

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-15-16)

*API Function Header File Description*

LSduR\_<Lo>TxConfirmation()

<Lo>\_Transmit()

The goal of this chapter is to make the understanding of the PDU Router easier. For this purpose sequence diagrams which show different communication scenarios are used. Please consider that the sequence diagrams are not exhaustive and are only used to support the functional specification (Chapter [7\)](#page-17-0) and API specification (Chapter [8\)](#page-35-0)

Focus of the sequence diagrams is the L-SDU Router and therefore interactions be-

Note: The diagrams in this chapter show specific use-cases. They do not reflect re-

Upper Layer «module» Lower Layer LSduR

**Figure 9.1: L-SDU transmission**

47 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

opt SduDataPtr == NULL\_PTR LSduR\_<Lo>TriggerTransmit()

<Up>\_TxConfirmation()

<Up>\_TriggerTransmit()

LSduR\_<Up>Transmit()

tween other modules (e.g. between an interface and its driver) are not shown.

quirements for an implementation of the L-SDU Router module.

<span id="page-46-0"></span>**9 Sequence diagrams**

<span id="page-46-1"></span>**9.1 L-SDU transmission**

LSduR\_<Lo>RxIndication()

<Lo>\_ReleaseRxBuffer()

Upper Layer «module» Lower Layer LSduR

**Figure 9.2: L-SDU reception**

48 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-47-0"></span>**9.2 L-SDU reception**

opt Pdu.KeepLocalBuffer == True

LSduR\_<Up>ReleaseRxBuffer()

<Up>\_RxIndication()

<span id="page-48-0"></span>**10 Configuration specification**

<span id="page-48-1"></span>**10.1 How to read this chapter**

Router module, see further section [10.1.1.](#page-48-2)

LSduR.

SWS\_BSWGeneral.

<span id="page-48-2"></span>**10.1.1 Variants**

<span id="page-48-3"></span>**[CP\_SWS\_LSduR\_00037]** *Status:* DRAFT

<span id="page-48-4"></span>**[CP\_SWS\_LSduR\_00038]** *Status:* DRAFT

update the ECU.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-48-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-49-0) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

dThe L-SDU Router module shall support the update of the routing configuration (i.e.

Support of post-build update of the routing table is not always desired. Therefore postbuild update of the routing table is only supported in the variant post-build of the L-SDU

The post-build comes in two flavors: Selectable and Loadable, there is no restriction on using any of them in the L-SDU Router module or even a combination of them.

dIf the variant post-build is supported, the update of the routing tables shall only be

Remark: The process how the update of the routing tables is performed is not restricted. Most likely a reflashing of the memory segment that holds the table will be done by the bootloader - a separate program which may be loaded after a reboot to

49 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

the L-SDU Router routing tables) at post build-time if this variant is supported.c

intend to leave Chapter [10.1](#page-48-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-63-0) specifies published information of the module LSduR.

*Upstream requirements:* [SRS\\_GTW\\_06002,](#page-16-15) [SRS\\_BSW\\_00404](#page-15-9)

*Upstream requirements:* [SRS\\_GTW\\_06001,](#page-16-6) [SRS\\_BSW\\_00404](#page-15-9)

possible when the L-SDU Router module is uninitialized.c

<span id="page-49-2"></span>**[CP\_SWS\_LSduR\_00039]** *Status:* DRAFT

[urationId](#page-38-5) see section [8.3.1.3.](#page-38-1)

<span id="page-49-1"></span>**10.2.1 LSduR**

*Status:* DRAFT

**Module Name** LSduR

**Post-Build Variant Support** true

d

*Upstream requirements:* [SRS\\_GTW\\_06097,](#page-16-12) [SRS\\_BSW\\_00404](#page-15-9)

the unique configuration identifier: LSduRConfigurationIdc

<span id="page-49-0"></span>**10.2 Containers and configuration parameters**

LSduR: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

**[ECUC\_LSduR\_00001] Definition of EcucModuleDef LSduR**

**Description** Configuration of the LSduR module.

of the parameters describe Chapter [7](#page-17-0) and Chapter [8.](#page-35-0)

dThe post-build time configuration of the L-SDU Router module shall be identifiable by

Remark: The unique configuration identifier is not used to select one of multiple postbuild configuration sets of the L-SDU Router module, but for unique identification of the current L-SDU Router module post-build configuration, e.g. for Diagnostics or for checking at runtime that the post-build configurations of related communication modules match. The configuration identifier can be read via the API [LSduR\\_GetConfig-](#page-38-5)

The following chapters summarize all configuration parameters. The detailed meanings

+container

<span id="page-49-3"></span>**Figure 10.1: LSduR**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

50 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

+container

+container

LSduRGeneral: EcucParamConfContainerDef

LSduRConfig: EcucParamConfContainerDef

LSduRBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lower/IEEE1722Tp) that the L-SDU Router shall interface to. The reason to have it as own configuration container instead of implication of the routing path is to be able to configure CDDs properly and to force modules to be used in a post-build situation even though no routing is made to/from this module (future

configurations may include these modules).

containers of the AUTOSAR LSduR module.

LSduRDevErrorDetect: EcucBooleanParamDef defaultValue = false

LSduRVersionInfoApi: EcucBooleanParamDef defaultValue = false

LSduRZeroCostOperation: EcucBooleanParamDef

LSduRMetaDataSupport: EcucBooleanParamDef

+parameter

<span id="page-50-1"></span>**Figure 10.2: LSduRGeneral**

**[ECUC\_LSduR\_00002] Definition of EcucParamConfContainerDef LSduRGeneral**

51 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**Description** Specifies the general configuration parameters of the LSduR. **Tags:** atp.Status=draft

+parameter

+parameter

+parameter

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Included Containers**

<span id="page-50-0"></span>**10.2.2 LSduRGeneral**

*Status:* DRAFT

**Configuration Parameters**

**Container Name** LSduRGeneral **Parent Container** [LSduR](#page-49-3)

d

c

**Container Name Multiplicity Scope / Dependency**

LSduR: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

LSduRGeneral: EcucParamConfContainerDef

[LSduRBswModules](#page-58-1) 0..\* Each container describes a specific BSW module (upper/CDD/

[LSduRConfig](#page-54-2) 1 This container contains the configuration parameters and sub

[LSduRGeneral](#page-50-1) 1 Specifies the general configuration parameters of the LSduR.

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** LSduRDevErrorDetect **Parent Container** [LSduRGeneral](#page-50-1)

**Type** EcucBooleanParamDef

**Parameter Name** LSduRMetaDataSupport

Type.

**Tags:** atp.Status=draft

**Parent Container** [LSduRGeneral](#page-50-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

**tect**

d

c

**port**

d

*Status:* DRAFT

**Parameter Name Multiplicity ECUC ID**

[LSduRDevErrorDetect](#page-51-0) 1 [\[ECUC\\_LSduR\\_00003\]](#page-51-1) [LSduRMetaDataSupport](#page-51-2) 1 [\[ECUC\\_LSduR\\_00014\]](#page-51-3) [LSduRVersionInfoApi](#page-52-1) 1 [\[ECUC\\_LSduR\\_00004\]](#page-52-2) [LSduRZeroCostOperation](#page-52-0) 1 [\[ECUC\\_LSduR\\_00013\]](#page-52-3)

**Description** Switches the development error detection and notification on or off.

**Tags:** atp.Status=draft

<span id="page-51-1"></span>**[ECUC\_LSduR\_00003] Definition of EcucBooleanParamDef LSduRDevErrorDe-**

<span id="page-51-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-51-3"></span>**[ECUC\_LSduR\_00014] Definition of EcucBooleanParamDef LSduRMetaDataSup-**

**Description** Enable support for MetaData handling. The MetaData is defined by the referenced

<span id="page-51-2"></span>5

52 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

MetaDataType of the global PDU definitions. This feature may be used for efficient forwarding of frame attributes (e.g. EtherType), where the MetaData contains the Ether

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

<span id="page-52-2"></span>**[ECUC\_LSduR\_00004] Definition of EcucBooleanParamDef LSduRVersionInfo**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-52-3"></span>**[ECUC\_LSduR\_00013] Definition of EcucBooleanParamDef LSduRZeroCostOp-**

**Description** If set, the LSduR configuration generator will report an error if zero-cost-operation

5

53 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

configuration generator. **Tags:** atp.Status=draft

<span id="page-52-0"></span>cannot be fulfilled. This parameter shall be seen as an input requirement to the

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** LSduRVersionInfoApi **Parent Container** [LSduRGeneral](#page-50-1)

**Type** EcucBooleanParamDef

**Parameter Name** LSduRZeroCostOperation

**Type** EcucBooleanParamDef

**Parent Container** [LSduRGeneral](#page-50-1)

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** If true the LSduR\_GetVersionInfo API is available.

<span id="page-52-1"></span>**Tags:** atp.Status=draft

**Value Configuration Class**

*Status:* DRAFT

c

**Api**

d

c

d

**eration**

*Status:* DRAFT

**Type** EcucBooleanParamDef

4

**Link time** –

**Post-build time** –

LSduRPath: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+parameter

+parameter

+reference

**Pre-compile time** X All Variants

LSduRPathSourcePduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

> LSduRPathSourcePduId: EcucIntegerParamDef

LSduRPathDestinationPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+destination

+destination

LSduRPathDestinationPduId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

**Figure 10.3: LSduRConfig**

**[ECUC\_LSduR\_00005] Definition of EcucParamConfContainerDef LSduRConfig**

54 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

LSduRPathSourcePdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

LSduRPathDestinationPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

**Value Configuration Class**

<span id="page-53-0"></span>**10.2.3 LSduRConfig**

LSduRConfig: EcucParamConfContainerDef

+container

*Status:* DRAFT

d

LSduR: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

c

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Container Name** LSduRConfig **Parent Container** [LSduR](#page-49-3)

**Configuration Parameters**

**No Included Parameters**

<span id="page-54-0"></span>**10.2.4 LSduRPath**

*Status:* DRAFT

**Container Name** LSduRPath **Parent Container** [LSduRConfig](#page-54-2)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**Included Containers**

c

d

c

**Description** This container contains the configuration parameters and sub containers of the

[LSduRPath](#page-54-1) 0..\* This container defines a LSduR path (1:1 or 1:n) for one source

**[ECUC\_LSduR\_00006] Definition of EcucParamConfContainerDef LSduRPath**

**Description** This container defines a LSduR path (1:1 or 1:n) for one source Pdu to 1 or n

[LSduRPathDestinationPdu](#page-56-1) 1..\* This container defines the EcuC Pdu representing one or more

[LSduRPathSourcePdu](#page-55-0) 1 This container defines the EcuC Pdu representing the source of

55 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-54-1"></span>destination Pdus. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

Pdu to 1 or n destination Pdus.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

destinations of the routing path.

**Tags:** atp.Status=draft

the routing path. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-54-2"></span>AUTOSAR LSduR module. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**[ECUC\_LSduR\_00007] Definition of EcucParamConfContainerDef LSduRPath**

**Description** This container defines the EcuC Pdu representing the source of the routing path.

<span id="page-55-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[LSduRPathSourcePduId](#page-55-1) 0..1 [\[ECUC\\_LSduR\\_00009\]](#page-55-2) [LSduRPathSourcePduRef](#page-56-0) 1 [\[ECUC\\_LSduR\\_00008\]](#page-56-2)

<span id="page-55-2"></span>**[ECUC\_LSduR\_00009] Definition of EcucIntegerParamDef LSduRPathSourcePdu**

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Definition of the Handle Pdu Id representing the source of the routing path.

**Link time** –

**Post-build time** –

56 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-55-1"></span>**Tags:** atp.Status=draft

withAuto = true

**SourcePdu**

d

c

**Id**

d

c

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Container Name** LSduRPathSourcePdu

**Parameter Name** LSduRPathSourcePduId **Parent Container** [LSduRPathSourcePdu](#page-55-0)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [LSduRPath](#page-54-1)

<span id="page-56-2"></span>**[ECUC\_LSduR\_00008] Definition of EcucReferenceDef LSduRPathSourcePdu**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_LSduR\_00010] Definition of EcucParamConfContainerDef LSduRPath**

**Description** This container defines the EcuC Pdu representing one or more destinations of the

**Description** Reference to the EcuC Pdu representing the source of the routing path.

<span id="page-56-0"></span>**Tags:** atp.Status=draft

**Ref**

d

c

d

c

*Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**DestinationPdu** *Status:* DRAFT

**Parameter Name** LSduRPathSourcePduRef **Parent Container** [LSduRPathSourcePdu](#page-55-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Container Name** LSduRPathDestinationPdu

<span id="page-56-1"></span>routing path.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[LSduRPathDestinationPduId](#page-57-1) 0..1 [\[ECUC\\_LSduR\\_00012\]](#page-57-2) [LSduRPathDestinationPduRef](#page-57-0) 1 [\[ECUC\\_LSduR\\_00011\]](#page-57-3)

57 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**Parent Container** [LSduRPath](#page-54-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

<span id="page-57-2"></span>**[ECUC\_LSduR\_00012] Definition of EcucIntegerParamDef LSduRPathDestina-**

**Description** Definition of the Handle Pdu Id representing the destination of the routing path.

**Link time** –

**Post-build time** –

<span id="page-57-3"></span>**[ECUC\_LSduR\_00011] Definition of EcucReferenceDef LSduRPathDestination**

**Description** Reference to the EcuC Pdu representing one destination of the routing path.

<span id="page-57-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

58 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-57-1"></span>**Tags:** atp.Status=draft

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**tionPduId**

d

c

d

c

**PduRef**

*Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

*Status:* DRAFT

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** LSduRPathDestinationPduRef **Parent Container** [LSduRPathDestinationPdu](#page-56-1)

**Parameter Name** LSduRPathDestinationPduId **Parent Container** [LSduRPathDestinationPdu](#page-56-1)

Ecu Configuration Description Template

EcucModuleConfigurationValues

LSduRBswModuleRef: EcucForeignReferenceDef destinationType = ECUC-MODULE-CONFIGURATION-VALUES

ARElement

LSduRTxConfirmation: EcucBooleanParamDef

LSduRUpperModule: EcucBooleanParamDef

LSduRLowerModule: EcucBooleanParamDef

**Figure 10.4: LSduRBswModules**

<span id="page-58-2"></span>**[ECUC\_LSduR\_00015] Definition of EcucParamConfContainerDef LSduRBsw**

**Description** Each container describes a specific BSW module (upper/CDD/lower/IEEE1722Tp) that

configurations may include these modules).

5

59 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

The reason to have it as own configuration container instead of implication of the routing path is to be able to configure CDDs properly and to force modules to be used in a post-build situation even though no routing is made to/from this module (future

<span id="page-58-1"></span>the L-SDU Router shall interface to.

**Tags:** atp.Status=draft

LSduRTransmit: EcucBooleanParamDef

LSduRProvideTxBuffer: EcucBooleanParamDef

LSduRReleaseRxBuffer: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

LSduRRxIndication: EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-58-0"></span>**10.2.5 LSduRBswModules**

**Modules**

d

*Status:* DRAFT

**Container Name** LSduRBswModules

**Parent Container** [LSduR](#page-49-3)

**Post-Build Variant Multiplicity** false

LSduR: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

LSduRBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

VARIANT-POST-BUILD

4

<span id="page-59-1"></span>**[ECUC\_LSduR\_00024] Definition of EcucBooleanParamDef LSduRLowerModule**

**Description** The LSduRLowerModule will decide who will call the APIs and who will implement the

EthIf\_Transmit API. Other APIs are of course also covered.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

60 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

For example, if the EthIf module is referenced then the L-SDU Router module will implement the LSduR\_EthIfRxIndication API and the L-SDU Router module will call the

An upper module can also be an lower module (e.g. the IEEE1722Tp module).

**Link time** –

**Post-build time** –

[LSduRLowerModule](#page-59-0) 1 [\[ECUC\\_LSduR\\_00024\]](#page-59-1) [LSduRProvideTxBuffer](#page-60-0) 1 [\[ECUC\\_LSduR\\_00019\]](#page-60-1) [LSduRReleaseRxBuffer](#page-60-2) 1 [\[ECUC\\_LSduR\\_00020\]](#page-60-3) [LSduRRxIndication](#page-61-1) 1 [\[ECUC\\_LSduR\\_00016\]](#page-61-2) [LSduRTransmit](#page-61-0) 1 [\[ECUC\\_LSduR\\_00017\]](#page-61-3) [LSduRTxConfirmation](#page-62-1) 1 [\[ECUC\\_LSduR\\_00021\]](#page-62-2) [LSduRUpperModule](#page-62-0) 1 [\[ECUC\\_LSduR\\_00023\]](#page-62-3) [LSduRBswModuleRef](#page-63-1) 1 [\[ECUC\\_LSduR\\_00022\]](#page-63-2)

**Parameter Name Multiplicity ECUC ID**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** LSduRLowerModule **Parent Container** [LSduRBswModules](#page-58-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

<span id="page-59-0"></span>APIs.

**Tags:** atp.Status=draft

c

d

c

**Pre-compile time** X VARIANT-PRE-COMPILE,

<span id="page-60-1"></span>**[ECUC\_LSduR\_00019] Definition of EcucBooleanParamDef LSduRProvideTx**

**Description** Specifies if BSW module supports the (IF) ProvideTxBuffer API or not. Value true the

**Link time** –

**Post-build time** –

<span id="page-60-3"></span>**[ECUC\_LSduR\_00020] Definition of EcucBooleanParamDef LSduRReleaseRx**

**Description** Specifies if BSW module supports the ReleaseRxBuffer API or not. Value true the API

**Link time** –

**Post-build time** –

61 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-60-0"></span>API is supported. **Tags:** atp.Status=draft

**Buffer**

d

c

d

c

**Buffer**

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

*Status:* DRAFT

**Parameter Name** LSduRProvideTxBuffer **Parent Container** [LSduRBswModules](#page-58-1)

**Type** EcucBooleanParamDef

**Parameter Name** LSduRReleaseRxBuffer **Parent Container** [LSduRBswModules](#page-58-1)

**Type** EcucBooleanParamDef

<span id="page-60-2"></span>is supported.

**Tags:** atp.Status=draft

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

<span id="page-61-2"></span>**[ECUC\_LSduR\_00016] Definition of EcucBooleanParamDef LSduRRxIndication**

**Description** Specifies if BSW module supports the RxIndication API or not. Value true the API is

**Link time** –

**Post-build time** –

<span id="page-61-3"></span>**[ECUC\_LSduR\_00017] Definition of EcucBooleanParamDef LSduRTransmit**

**Description** Specifies if BSW module supports the (IF) Transmit API or not. Value true the API is

**Link time** –

**Post-build time** –

62 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

*Status:* DRAFT

**Parameter Name** LSduRRxIndication **Parent Container** [LSduRBswModules](#page-58-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** LSduRTransmit **Parent Container** [LSduRBswModules](#page-58-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

<span id="page-61-1"></span>supported.

<span id="page-61-0"></span>supported.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

d

c

d

c

<span id="page-62-2"></span>**[ECUC\_LSduR\_00021] Definition of EcucBooleanParamDef LSduRTxConfirma-**

**Description** Specifies if the BSW module supports the TxConfirmation API or not. Value true the

**Link time** –

**Post-build time** –

<span id="page-62-3"></span>**[ECUC\_LSduR\_00023] Definition of EcucBooleanParamDef LSduRUpperModule**

**Description** The LSduRUpperModule will decide who will call the APIs and who will implement the

For example, if the IEEE1722Tp module is referenced then the L-SDU Router module will implement the LSduR\_Transmit API and the L-SDU Router module will call the

An upper module can also be an lower module (e.g. the IEEE1722Tp module).

IEEE1722\_RxIndication API. Other APIs are of course also covered.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

63 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

**Pre-compile time** X All Variants

<span id="page-62-1"></span>API is supported. **Tags:** atp.Status=draft

**tion**

d

c

d

c

*Status:* DRAFT

**Parameter Name** LSduRTxConfirmation **Parent Container** [LSduRBswModules](#page-58-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** LSduRUpperModule **Parent Container** [LSduRBswModules](#page-58-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

<span id="page-62-0"></span>APIs.

**Tags:** atp.Status=draft

**Value Configuration Class**

*Status:* DRAFT

<span id="page-63-2"></span>**[ECUC\_LSduR\_00022] Definition of EcucForeignReferenceDef LSduRBswMod-**

**Description** This is a reference to one BSW module's configuration (i.e. not the ECUC parameter

**Pre-compile time** X All Variants

Example, there could be several configurations of EthIf and this reference selects one

<span id="page-63-1"></span>definition template).

**Tags:** atp.Status=draft

**Type** Foreign reference to ECUC-MODULE-CONFIGURATION-VALUES

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

64 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

of them.

**uleRef**

d

c

*Status:* DRAFT

**Parameter Name** LSduRBswModuleRef **Parent Container** [LSduRBswModules](#page-58-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-63-0"></span>**10.3 Published Information**

<span id="page-64-0"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00493, SRS\_BSW\_00492, SRS\_BSW\_00491, SRS\_BSW\_-

00429, SRS\_BSW\_00432, SRS\_BSW\_00433

65 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

dThese requirements are not applicable to this specification.c

00490, SRS\_BSW\_00489, SRS\_BSW\_00488, SRS\_BSW\_00478, SRS\_BSW\_00472, SRS\_BSW\_00471, SRS\_BSW\_00470, SRS\_BSW\_- 00469, SRS\_BSW\_00467, SRS\_BSW\_00466, SRS\_BSW\_00461, SRS\_BSW\_00458, SRS\_BSW\_00451, SRS\_BSW\_00450, SRS\_BSW\_- 00437, SRS\_BSW\_00004, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00171, SRS\_BSW\_- 00336, SRS\_BSW\_00339, SRS\_BSW\_00344, SRS\_BSW\_00345, SRS\_BSW\_00369, SRS\_BSW\_00375, SRS\_BSW\_00380, SRS\_BSW\_- 00383, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_- 00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_- 00402, SRS\_BSW\_00403, SRS\_BSW\_00407, SRS\_BSW\_00409, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_- 00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_-

<span id="page-64-1"></span>**[SWS\_LSduR\_NA]**

*Status:* DRAFT

<span id="page-65-0"></span>**B Change history of AUTOSAR traceable items**

specification items do not appear as hyperlinks in the document.

**TOSAR Release R23-11**

<span id="page-65-2"></span>**B.1.1 Added Specification Items in R23-11**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-65-1"></span>**B.1 Traceable item history of this document according to AU-**

[\[CP\\_SWS\\_LSduR\\_00001\]](#page-13-5) [\[CP\\_SWS\\_LSduR\\_00002\]](#page-13-4) [\[CP\\_SWS\\_LSduR\\_00003\]](#page-14-1) [\[CP\\_SWS\\_LSduR\\_00004\]](#page-17-1) [\[CP\\_SWS\\_LSduR\\_00005\]](#page-18-1) [\[CP\\_SWS\\_LSduR\\_00006\]](#page-19-0) [\[CP\\_SWS\\_LSduR\\_00007\]](#page-19-1) [\[CP\\_SWS\\_LSduR\\_00008\]](#page-20-2) [\[CP\\_SWS\\_LSduR\\_00009\]](#page-20-4) [\[CP\\_SWS\\_LSduR\\_00010\]](#page-20-3) [\[CP\\_SWS\\_LSduR\\_00011\]](#page-21-2) [\[CP\\_SWS\\_LSduR\\_00012\]](#page-21-3) [\[CP\\_SWS\\_LSduR\\_00013\]](#page-21-4) [\[CP\\_SWS\\_LSduR\\_00014\]](#page-22-2) [\[CP\\_SWS\\_LSduR\\_00015\]](#page-22-3) [\[CP\\_SWS\\_LSduR\\_00016\]](#page-24-0) [\[CP\\_SWS\\_LSduR\\_00017\]](#page-24-1) [\[CP\\_SWS\\_LSduR\\_00018\]](#page-24-2) [\[CP\\_SWS\\_LSduR\\_00019\]](#page-24-3) [CP\_SWS\_LSduR\_00020] [CP\_SWS\_LSduR\_00021] [\[CP\\_SWS\\_LSduR\\_00022\]](#page-25-2) [\[CP\\_SWS\\_LSduR\\_00023\]](#page-25-3) [\[CP\\_SWS\\_LSduR\\_00024\]](#page-25-4) [\[CP\\_SWS\\_LSduR\\_00025\]](#page-26-5) [\[CP\\_SWS\\_LSduR\\_00026\]](#page-26-1) [\[CP\\_SWS\\_LSduR\\_00027\]](#page-26-2) [\[CP\\_SWS\\_LSduR\\_00028\]](#page-26-3) [\[CP\\_SWS\\_LSduR\\_00029\]](#page-26-4) [\[CP\\_SWS\\_LSduR\\_00030\]](#page-27-0) [\[CP\\_SWS\\_LSduR\\_00031\]](#page-27-1) [\[CP\\_SWS\\_LSduR\\_00032\]](#page-27-2) [\[CP\\_SWS\\_LSduR\\_00033\]](#page-28-1) [\[CP\\_SWS\\_LSduR\\_00034\]](#page-33-3) [\[CP\\_SWS\\_LSduR\\_00035\]](#page-36-3) [\[CP\\_SWS\\_LSduR\\_00036\]](#page-39-3) [\[CP\\_SWS\\_LSduR\\_00037\]](#page-48-3) [\[CP\\_SWS\\_LSduR\\_00038\]](#page-48-4) [\[CP\\_SWS\\_LSduR\\_00039\]](#page-49-2) [\[CP\\_SWS\\_LSduR\\_91001\]](#page-34-4) [\[CP\\_SWS\\_LSduR\\_91002\]](#page-34-8) [\[CP\\_SWS\\_LSduR\\_91003\]](#page-35-4) [\[CP\\_SWS\\_LSduR\\_91004\]](#page-36-2) [\[CP\\_SWS\\_LSduR\\_91005\]](#page-37-4) [\[CP\\_SWS\\_LSduR\\_91006\]](#page-37-3) [\[CP\\_SWS\\_LSduR\\_91007\]](#page-38-2) [\[CP\\_SWS\\_LSduR\\_91008\]](#page-38-3) [\[CP\\_SWS\\_LSduR\\_91009\]](#page-39-2) [CP\_SWS\_LSduR\_91010] [\[CP\\_SWS\\_LSduR\\_91011\]](#page-42-2) [\[CP\\_SWS\\_LSduR\\_91012\]](#page-41-2) [\[CP\\_SWS\\_LSduR\\_91013\]](#page-42-3) [\[CP\\_SWS\\_LSduR\\_91014\]](#page-43-1) [\[CP\\_SWS\\_LSduR\\_91015\]](#page-44-5)

[\[CP\\_SWS\\_LSduR\\_91016\]](#page-45-1) [\[CP\\_SWS\\_LSduR\\_91017\]](#page-35-6) [\[SWS\\_LSduR\\_NA\]](#page-64-1)

66 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-65-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-65-4"></span>**B.1.3 Deleted Specification Items in R23-11**

none

none

<span id="page-66-0"></span>**B.2 Traceable item history of this document according to AU-**

[\[CP\\_SWS\\_LSduR\\_00040\]](#page-21-0) [\[CP\\_SWS\\_LSduR\\_00041\]](#page-21-1) [\[CP\\_SWS\\_LSduR\\_00042\]](#page-23-2) [\[CP\\_SWS\\_LSduR\\_00043\]](#page-23-1) [\[CP\\_SWS\\_LSduR\\_00044\]](#page-29-2) [\[CP\\_SWS\\_LSduR\\_00045\]](#page-29-3) [\[CP\\_SWS\\_LSduR\\_00046\]](#page-30-2) [\[CP\\_SWS\\_LSduR\\_00047\]](#page-30-3) [\[CP\\_SWS\\_LSduR\\_00048\]](#page-30-4) [\[CP\\_SWS\\_LSduR\\_00049\]](#page-30-1) [\[CP\\_SWS\\_LSduR\\_00050\]](#page-30-5) [\[CP\\_SWS\\_LSduR\\_00051\]](#page-31-2) [\[CP\\_SWS\\_LSduR\\_00052\]](#page-31-3) [\[CP\\_SWS\\_LSduR\\_00053\]](#page-32-1) [\[CP\\_SWS\\_LSduR\\_00054\]](#page-32-2) [\[CP\\_SWS\\_LSduR\\_00055\]](#page-32-3) [\[CP\\_SWS\\_LSduR\\_00056\]](#page-33-4) [\[CP\\_SWS\\_LSduR\\_91020\]](#page-40-1)

[\[CP\\_SWS\\_LSduR\\_00007\]](#page-19-1) [\[CP\\_SWS\\_LSduR\\_00008\]](#page-20-2) [\[CP\\_SWS\\_LSduR\\_91011\]](#page-42-2)

[CP\_SWS\_LSduR\_00020] [CP\_SWS\_LSduR\_00021] [CP\_SWS\_LSduR\_91010]

67 of 67 Document ID 1094: AUTOSAR\_CP\_SWS\_LSduRouter

[\[CP\\_SWS\\_LSduR\\_91016\]](#page-45-1) [\[CP\\_SWS\\_LSduR\\_91017\]](#page-35-6) [\[ECUC\\_LSduR\\_00015\]](#page-58-2)

**TOSAR Release R24-11**

<span id="page-66-1"></span>**B.2.1 Added Specification Items in R24-11**

<span id="page-66-2"></span>**B.2.2 Changed Specification Items in R24-11**

<span id="page-66-3"></span>**B.2.3 Deleted Specification Items in R24-11**

<span id="page-66-4"></span>**B.2.4 Added Constraints in R24-11**

<span id="page-66-5"></span>**B.2.5 Changed Constraints in R24-11**

<span id="page-66-6"></span>**B.2.6 Deleted Constraints in R24-11**

[\[SWS\\_LSduR\\_CONSTR\\_00001\]](#page-31-4)

[ECUC\_LSduR\_00018]

none

none