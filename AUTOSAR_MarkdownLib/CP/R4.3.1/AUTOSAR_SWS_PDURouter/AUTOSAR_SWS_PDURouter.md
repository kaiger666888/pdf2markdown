API parameter RetryInfoType\* retry has become pointer to const in PduR\_<User:LoTp>CopyTxData The ChangeParameter API has been

PDUR\_E\_TP\_TX\_REQ\_REJECTED

PDUR\_E\_PDU\_INSTANCES\_LOST

 Det\_ReportRuntimeError has become a Mandatory Interface and inclusion of

Clarification of the disabled APIs and

their behavior if PduR\_DisableRouting

DET is not optional anymore

 Corrections in description of PduRDestTxBufferRef and

rendered obsolete DET Runtime Errors

and

called

PduRTxBuffer Editorial changes

MetaData

messages

Reliable TxConfirmation

Addressing in Upper Layers using

 Clarification on unknown message length handling for the TP gateway

dependencies when calling DET

 Added support for n:1 routing Added support for FIFO for TP

Removed module specific

introduced

1 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of PDU Router

**Date Release Changed by Change Description**

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 035

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

Release Management

Added support of TriggerTransmit for

Clarification on output parameter

return of E\_NOT\_OK from <DstLoTp\_Transmit> API

PduR\_<User:LoTp>CopyTxData Clarification for releasing of buffer on

Clarified behavior for disabled TxPduId

Clarified Routing PDUs between local

Cleanup of references to former SoAd

Clarification for releasing of buffer on

DET Renaming and Extension

return of E\_NOT\_OK from <DstLoTp\_Transmit> API

 Support multi-frame TP fanout CAN-FD and SecOC Concept

 Improved Cancel Transmission handling in case of gatewaying

for unreached TP threshold

Clarified handling of routing on-the-fly

 Clarify behaviour for TriggerTransmit data provision depending on used

Harmonize descriptions of identical API

dynamic length PDUs

'availableDataPtr' of

of upper layer

Incorporation

incorporation

Editorial changes

buffering strategy Introduced DET when <DstLo>\_Transmit fails

functions

LdCom asupper module

modules

API

2 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

Release Management

Release Management

 Revised list of optional interfaces Deleted handling of misconfigured

abort in case of gatewaying.

Removed chapter(s) on change

Added error handling after destination

 Added support for extended PDUs as part of the heavy duty vehicle support

Removed minimum routing feature

clarifications regarding non-TP PDU

FIFO handling for non-TP PDU routing

clarification regarding multicast routing

 new feature: non-TP PDU routing idependent of the Pdu lengh

Service ID's for generic serivices

DEM error reporting removed

 Introduced new version check Added Std\_ReturnType to

PduR\_<Lo>TriggerTransmit

PduR\_<LoTp>CopyTxData when

Added functionality of

TsSduLength is zero

 Improved multicast behavior Post-build loadable support

clarified / improved

PDUs during run-time. Deleted NotifyResultType

Editorial changes

documentation

routing

introduced

of TP-PDU's

3 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

The PDU Router module is made

generic and handled by the

PDUs has been added.

Legal disclaimer revised

Legal disclaimer revised

Correction figure 3

the specification.

 Change parameter of Transport Protocol parameters has been

 Tables generated from UML-models, UML-diagrams linked to UML-model, general improvements of requirements in preparation of CT-development. No changes in the technical contents of

configuration.

extended.

generic to allow any combination of busses, TPs and upper modules. The upper and lower modules are modeled

 The Transport Protocol API has been redesgined. Compatibility between TP

in AR3.x and AR4.0 is described. Cancel transmission of communication interface I-PDUs has been added. Cancel reception of Tranport Protocol I-

4 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Technical Office

2010-02-02 3.1.4 AUTOSAR

2009-07-24 3.1.3 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-08-10 2.1.17 AUTOSAR

Variants have been renamed.

mation has been added.

PduR\_LinTpChangeParameterConfirm

PduR\_FrTpChangeParameterConfirma

PduR\_CanTpChangeParameterConfir

PduR\_ChangeParameterRequest, PduR\_CancelTransmitRequest has

PduR\_CancelReasonType has been

Document meta information extended

Clarifications added (FIFO, TxConf, ...)

SchM\_PduR.h and MemMap.h added

PduR\_ParameterValueType,

Small layout adaptations made

Corrections of configuration

More details in Chapter 13

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

Document structure adapted to

Major changes in chapter 10

Other changes see chapter

Initial Release

common Release 2.0 SWS Template.

Structure of document changed partly

Unnecessary development errors

New Callbacks

ation,

New API's

added

removed

parameters

been added New Typedefines

tion

5 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2007-07-24 2.1.16 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

6 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

8.2.2 [PduR\\_PBConfigIdType...........................................................................](#page-58-0) 59 8.2.3 PduR\_RoutingPathGroupIdType [............................................................](#page-58-1) 59 8.2.4 PduR\_StateType [....................................................................................](#page-58-2) 59 8.3 [Function definitions.....................................................................................](#page-59-0) 60 8.3.1 [General functions provided by the PDU Router......................................](#page-59-1) 60

[module....................................................................................................](#page-61-0) 62

[interface module interaction....................................................................](#page-63-0) 64

[module interaction...................................................................................](#page-64-0) 65

8.3.2 [Configurable interfaces definitions for interaction with upper layer](#page-61-0) 

8.3.3 [Configurable interfaces definitions for lower layer communication](#page-63-0) 

8.3.4 [Configurable interfaces definitions for lower layer transport protocol](#page-64-0) 

8.4 Scheduled functions [...................................................................................](#page-68-0) 69 8.5 [Expected Interfaces....................................................................................](#page-68-1) 69 8.5.1 Mandatory Interfaces [..............................................................................](#page-68-2) 69 8.5.2 [Optional Interfaces..................................................................................](#page-68-3) 69

9 Sequence diagrams [.........................................................................................](#page-70-0) 71

9.1 [I-PDU Reception.........................................................................................](#page-71-0) 72 9.1.1 CanIf module I-PDU reception [................................................................](#page-71-1) 72 9.1.2 FrIf module I-PDU reception [...................................................................](#page-72-0) 73 9.1.3 [LinIf module reception of I-PDU..............................................................](#page-73-0) 74 9.1.4 [CanTp module reception of I-PDU..........................................................](#page-74-0) 75 9.2 [I-PDU transmission.....................................................................................](#page-75-0) 76 9.2.1 [CanIf module transmission of I-PDU.......................................................](#page-75-1) 76 9.2.2 [FrIf module transmission of I-PDU..........................................................](#page-76-0) 77 9.2.3 [LinIf module transmission of I-PDU.........................................................](#page-77-0) 78 9.2.4 [CanTp module transmission of I-PDU.....................................................](#page-79-0) 80 9.2.5 [Multicast transmission of I-PDU on transport protocol modules..............](#page-80-0) 81 9.3 [Gateway of I-PDU.......................................................................................](#page-81-0) 82 9.3.1 Gateway between two CanIfs [.................................................................](#page-81-1) 82 9.3.2 [Gateway from CAN to FlexRay...............................................................](#page-82-0) 83 9.3.3 Gateway from CAN to LIN [......................................................................](#page-83-0) 84 9.3.4 [Gateway from CAN to CAN and received by the COM module](#page-84-0) .............. 85 9.3.5 [Singlecast-Gateway I-PDU using transport protocol modules](#page-85-0) ................ 86 9.3.6 [Multicast-Gateway I-PDU using transport protocol modules...................](#page-86-0) 87 9.3.7 Gateway Single-Frame [I-PDU from CAN1 to DCM and CAN2](#page-87-0) ............... 88 9.3.8 [Gateway Multi-Frame I-PDU from J1939Tp to DCM, CAN and LIN........](#page-87-1) 88

8 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

10 Configuration specification [...............................................................................](#page-90-0) 91

10.1 [How to read this chapter.............................................................................](#page-90-1) 91 10.1.1 [Variants...................................................................................................](#page-90-2) 91 10.2 [Containers and configuration parameters...................................................](#page-92-0) 93 10.2.1 [PduR.......................................................................................................](#page-92-1) 93 10.2.2 [PduRBswModules...................................................................................](#page-94-0) 95 10.2.3 PduRGeneral [........................................................................................](#page-99-0) 100 10.2.4 PduRRoutingPathGroup [.......................................................................](#page-101-0) 102 10.2.5 PduRRoutingPaths [...............................................................................](#page-103-0) 104 10.2.6 PduRRoutingPath [.................................................................................](#page-105-0) 106 10.2.7 PduRDestPdu [.......................................................................................](#page-107-0) 108 10.2.8 PduRSrcPdu [.........................................................................................](#page-109-0) 110 10.2.9 PduRDefaultValue [................................................................................](#page-111-0) 112

10.2.10 [PduRDefaultValueElement............................................................](#page-111-1) 112 10.2.11 [PduRTxBuffer................................................................................](#page-112-0) 113 10.3 [Published Information...............................................................................](#page-113-0) 114

11 [PDU Router module design notes..................................................................](#page-114-0) 115

12 [Not applicable requirements...........................................................................](#page-120-0) 121

11.1 [Configuration parameter considerations...................................................](#page-114-1) 115 11.2 [Generic interfaces concept.......................................................................](#page-114-2) 115 11.3 [Example structure of Routing tables.........................................................](#page-115-0) 116 11.3.1 [Transmission and multicast via communication interface modules.......](#page-116-0) 117 11.3.2 [Reception and gateway via communication interface modules.............](#page-117-0) 118 11.4 [Configuration generator............................................................................](#page-117-1) 118 11.4.1 [CanIf and COM routing path example...................................................](#page-118-0) 119 11.5 Post-build considerations [.........................................................................](#page-119-0) 120

9 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

10 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

The PDU Router module is a central module in the AUTOSAR communication structure [\[1\].](#page-16-3) The [Figure 1](#page-10-1) gives an overview of the AUTOSAR communication

<span id="page-9-0"></span>**1 Introduction and functional overview**

Protocol Data Units) using the following module types:

module and communication interface module)

Protocol modules

structure.

modules or I-PDU Multiplexer

<span id="page-9-1"></span>**1.1 AUTOSAR architecture**

(CDDs) as upper or lower layer modules of the PDU Router.

combination of upper and lower layer pairs is listed below:

(PduR) module.

FrIf and FrNm

DCM

This specification describes the functionality and API for the AUTOSAR PDU Router

The PDU Router module provides services for routing of I-PDUs (Interaction Layer

<Provider:Up> or <Provider:Lo> API, e.g. Com, IPduM, LinIf, CanIf, CanNm,

 Transport Protocol modules, that are modules using the <Provider:UpTp> or <Provider:LoTp> API, e.g. J1939Tp, LinTp (part of LinIf), CanTp, FrTp, COM,

The routing of I-PDUs is performed based on statically defined I-PDU identifiers. No

The location of related modules can be "upper" (e.g. DLT, DCM, COM, IpduM) and/or "lower" (CanIf, FrIf, LinTp, IpduM, CanNm, FrNm). Note that the IpduM is listed as an upper and a lower module because it has two different roles (upper: Communication between COM module and IpduM module, lower: communication between IpduM

The PDU Router module is based on a generic approach of interfaced modules. The module that is interfaced is configured in the PDU Router module configuration. The listed modules in parenthesis in the previous paragraph are just examples, and not an exhaustive list. The PDU Router can be easily configured to support other upper and lower layer modules. This approach also allows to integrate Complex Drivers

I-PDU is routed dynamically during run-time, e.g. dependent on its payload.

The list of users of the PDU Router module is not fixed. The most common

I-PDU Multiplexer and communication interface modules

AUTOSAR Diagnostic Communication Manager (DCM) and Transport

AUTOSAR COM and communication interface modules, Transport protocol

Communication interface modules, that are modules that use the

> <module> NM

Generic NM Interface

11 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<span id="page-10-0"></span>**1.2 PDU Router module function overview**

<span id="page-10-1"></span>**Figure 1: Communication Structure**

instantiated in every AUTOSAR ECU.

DCM

IPDU

Multiplexer

<module> Transceiver Driver

COM

The PDU Router module is part of the AUTOSAR Basic SW, and is mandatory

**Communication Services**

Debugging

<module> State Manager

Communication Hardware Abstraction

<module> Transport Protocol

DLT

PDU Router

<module> Interface

<module> Driver

> LIN Interface (incl. LIN TP)

Diagnostic Communication Manager

12 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

The **PDU Router routing paths**: static routing paths describing the routing

according to the PDU Router routing paths. The router engine has to deal

o Translating the source I-PDU ID to the destination (e.g. PduR\_Transmit

The **PDU Router Engine**: the actual code performing routing actions

FlexRay Interface CAN Interface

<span id="page-11-0"></span>**Figure 2: Detailed PDU Router Structure showing FlexRAy, CAN and LIN**

to CanIf\_Transmit, PduR\_CanIfTxConfirmation to

o Route the I-PDU from source to destination(s).

attributes for each I-PDU to be routed. The routing paths can be (if supported) updated post-build loadable in the programming state of the ECU or selected when initializing the PDU router by post-build selectable (see section [10.1.1\)](#page-90-2).

Communication HW Abstraction

I-PDU CAN TP I-PDU I-PDU

N-PDU

I-PDU

PDU Router Engine PDU Router

FlexRay Interface CAN Interface CAN Interface

The detailed PDU Router module structure is shown in [Figure 2.](#page-11-0)

COM (incl. Signal GW)

The PDU Router module mainly consists of two parts:

N-PDU

I-PDU

routing tables

FlexRay TP

Com\_TxConfirmation).

with:

IpduM

13 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

I-PDUs are identified by static I-PDU IDs. The PDU Router module determines the destination of an I-PDU by using the I-PDU ID in a static configuration table. I-PDUs

module, e.g. the COM module and DCM module. The routing operation of the PDU Router module does not modify the I-PDU, it simply forwards the I-PDU to the destination module. In case of TP routing, forwarding of the I-PDU may start before

The I-PDU ID is set in the configuration that also implements the API. This will allow an efficient implementation of look-up tables in each module receiving an I-PDU ID

Singlecast (1:1) an I-PDU from a local module to a communication interface

Multicast (1:n) an I-PDU from a local module to communication interface

Singlecast (1:1) an I-PDU (Single Frame (SF) or Multiple frames (FF and

Multicast (1:n) an I-PDU (Single Frame (SF)) from a local module to transport

Singlecast (1:1) an I-PDU from a communication interface module to a local

Multicast (1:n) an I-PDU from a communication interface module to local

Singlecast (1:1) an I-PDU (Single Frame (SF)) from a transport protocol

Gateway (1:1) an I-PDU from a communication interface module to a

Gateway (1:n) an I-PDU from a communication interface module to

Gateway (1:1) an I-PDU from a communication interface module to a

Gateway (1:n) an I-PDU from a communication interface module to

Gateway (n:1) an I-PDU from communication interface modules to a

Gateway (1:1) an I-PDU from a transport protocol module to a transport

Gateway (n:1) an I-PDU from transport protocol modules to a transport

Gateway (1:n) an I-PDU from a transport protocol module to transport protocol

communication interface module using last-is-best buffer.

communication interface modules using last-is-best buffer.

communication interface module using FIFO.

communication interface modules using FIFO.

communication interface module using FIFO.

protocol module using FIFO.

protocol module using FIFO.

modules using FIFO.

Multicast (1:n) an I-PDU (Single Frame (SF)) from a transport protocol module

are used for the data exchange of the modules directly above the PDU Router

(e.g. the PDU Router module's configuration contains the I-PDU ID for the

CFs)) from a local module to a transport protocol module.

<span id="page-12-0"></span>**1.3 I-PDU handling**

PduR\_CanIfTxConfirmation).

The PDU Router module can:

protocol modules.

module to local module.

to local modules.

module.

modules.

module.

modules.

the full I-PDU is received ("gatewaying-on-the-fly").

14 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

For Network Management data exchange the PDU Router module is bypassed.

15 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<span id="page-14-0"></span>**2 Acronyms and abbreviations**

contained in the AUTOSAR glossary.

configuration.

data provision Provision of data to interface modules.

FIFO buffering Buffer concept, which uses first in first out strategy.

is bus specific, e.g. CAN frame.

The DstLo may by one to many.

DstLoTp may by one to many. <Lo> Lower layer communication interface module

SF Single Frame, Transport Protocol term FF First Frame, Transport Protocol term

SrcLo is always one.

SrcLoTp is always one.

<LoTp> Lower layer transport protocol module

CF Consecutive Frame, Transport Protocol term

*Acronym: Description:*

Upper Layer Modules (Up)

Lower Layer Modules (Lo)

gatewaying-on-

the-fly

multicast operation

last-is-best buffering

*Abbreviation: Description:* I-PDU ID PDU Identifier

PDU Protocol Data Unit BSW Basic Software

<Up> Upper layer module

The following acronyms and abbreviations have a local scope and are therefore not

PDU Router Module that transfers I-PDUs from one module to another module. The PDU Router

Modules used are configured in the configuration

from the source network. This saves memory and time.

copy the data directly or defer the copy to a trigger transmit.

Buffering strategy where the latest value overwrites the last value.

I-PDU Interaction Layer PDU. An I-PDU consists of data (buffer), length and I-PDU ID. The PDU router will mainly route I-PDUs (exception is routing-on-the-fly)

N-PDU Network Layer PDU. Used by transport protocol modules to fragment an I-PDU L-PDU Data Link Layer PDU. One or more I-PDUs are packed into one L-PDU. The L-PDU

<SrcLo> Lower layer communication interface module acting as a source of the I-PDU. The

<DstLo> Lower layer communication interface module acting as a destination of the I-PDU.

<SrcLoTp> Lower layer transport protocol module acting as a source of the I-PDU. The

<DstLoTp> Lower layer transport protocol module acting as a destination of the I-PDU. The

Modules above the PDU Router. This layer usually includes COM and Diagnostic Communication Manager (DCM). The upper layer modules are configured in the

Modules below the PDU Router. This layer may include CAN, LIN, FlexRay, Ethernet communication interface modules and the respective TP modules.

module can be utilized for gateway operations and for internal routing purposes.

Simultaneous transmission of PDUs to a group of receivers, i.e. 1:n routing.

Gateway capability; routing between two TP modules where forwarding of data is started (when a specified threshold is reached) before all data have been received. If larger amount of data is transported between two interfaces it is desirable to be able to start the transmission on the destination network before receiving all data

(a) direct data provision: data to be transmitted are provided directly at the transmit request. The destination communication interface may behave in two ways, either

(b) trigger transmit data provision: data to be transmitted are not provided at the transmit request, but will be retrieved by the interface module via a callback function

16 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Abbreviation: Description:*

<module> Any type of module <...>

17 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[10\]](#page-16-4) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-16-0"></span>**3 Related documentation**

<span id="page-16-1"></span>**3.1 Input documents** 

<span id="page-16-3"></span>[1] Layered Software Architecture

[2] Requirements on Gateway,

AUTOSAR\_SRS\_Gateway.pdf

[5] Specification of Default Error Tracer

<span id="page-16-6"></span>[6] Specification of ECU Configuration

<span id="page-16-5"></span>[7] Specification of I-PDU Multiplexer

<span id="page-16-8"></span>[9] List of Basic Software Modules

AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-16-2"></span>**3.2 Related specification**

required specification for PDU Router.

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-16-7"></span>[4] Specification of Communication Stack Types

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_IPDUMultiplexer.pdf

[8] Basic Software Module Description Template,

<span id="page-16-4"></span>[10] General Specification of Basic Software Modules

BSW General), which is also valid for PDU Router.

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf,

[3] General Requirements on Basic Software Modules

AUTOSAR\_SWS\_CommunicationStackTypes.pdf

18 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

destination has confirmed the transmission. This means that deadline monitoring is made with respect to the last tx confirmation (i.e. there is no

difference if all the I-PDUs were transmitted successfully or not).

 The Tx confirmation of the communication interface API will be handled in the way that the local module (e.g. COM module) will be informed when the last

<span id="page-17-0"></span>**4 Constraints and assumptions** 

1. Have mechanisms for signal extraction or conversion.

4. Make any PDU payload dependent routing decisions.

layer module, e.g. the COM module).

<span id="page-17-2"></span>**4.1.1 Limitations on supported functionality**

not aware how many destinations there are:

for the Com as upper layer module:

Update bits will not work

I-PDU sequence counter will not work

least one destination lower layer reports E\_OK.

2. Have mechanisms for data integrity checking (like checksums).

5. Support routing between TP modules and communication interface modules

6. Support routing of I-PDUs between communication interface modules with rate conversion. (This functionality will be supported in cooperation with an upper

The PDU Router module supports fan-out of I-PDUs transmitted from a local module (e.g. COM module). There are some limitations if the I-PDU shall be transmitted to more than one destination (i.e. fan-out 1:n; n>1), because the upper layer module is

The Pdu Router reports E\_OK for a transmit request from an upper layer if at

The Pdu Router returns E\_OK for a transmit cancellation requested from the

If the I-PDU fan-out is performed by the Pdu Router, this has further consequences

 The Pdu Router gives a transmit confirmation to the upper layer when it receives the last transmit confirmation from destination lower layer.

upper layer only if all destination lower layers return E\_OK.

<span id="page-17-1"></span>**4.1 Limitations**

or vice versa.

The PDU Router module does **not**:

3. Change or modify the I-PDU.

19 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

Starting and stopping of I-PDU groups affects all destinations.

The PDU Router is used in all ECUs where communication is necessary.

<span id="page-18-0"></span>module will affect these functionalities.

limited.

**4.2 Applicability to car domains**

Note that above limitations are not set as requirements since they do not concern functionality provided by the PDUR module. But implication of the use of the PDUR

The PDU Router module has not been specified to work with MOST communication network. Thus the applicability to multimedia and telematic car domains may be

20 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral.* The code file structure is not defined within this specification completely. However to

allow integration to other modules the following structure is needed.

<span id="page-19-0"></span>**5 Dependencies to other modules**

module are:

modules:

Communication interface modules:

LinIf\_CancelTransmit)

LinTp\_CancelTransmit)

LinTp\_CancelReceive)

Upper layer modules which use transport protocol modules: <Up>\_StartOfReception (e.g. Dcm\_StartOfReception)

<Up>\_TpTxConfirmation (e.g. Dcm\_TpTxConfirmation)

 <Up>\_CopyRxData (e.g. Dcm\_CopyRxData) <Up>\_CopyTxData (e.g. Dcm\_CopyTxData) <Up>\_TpRxIndication (e.g. Dcm\_TpRxIndication)

<Up>\_RxIndication (e.g. Com\_RxIndication),

 <Up>\_TxConfirmation (e.g. Com\_TxConfirmation), <Up>\_TriggerTransmit (e.g. Com\_TriggerTransmit)

Transport Protocol Modules:

<span id="page-19-1"></span>**5.1 File structure** 

<span id="page-19-2"></span>**5.1.1 Code file structure**

The PDU Router module depends on the API and capabilities of the used

communication hardware abstraction layer modules and the used communication service layer modules. Basically the API functions required by the PDU Router

<Lo>\_Transmit (e.g. CanIf\_Transmit, FrIf\_Transmit, LinIf\_Transmit)

<Lo>\_CancelTransmit (e.g. CanIf\_CancelTransmit, FrIf\_CancelTransmit,

 <LoTp>\_Transmit (e.g. CanTp\_Transmit, FrTp\_Transmit, LinTp\_Transmit) <LoTp>\_CancelTransmit (e.g. CanTp\_CancelTransmit, FrTp\_CancelTransmit,

<LoTp>\_CancelReceive (e.g. CanTp\_CancelReceive, FrTp\_CancelReceive,

Upper layer modules which process I-PDUs originating from communication interface

21 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**[SWS\_PduR\_00292]** ⌈General PDU Router module definitions shall be defined in

**[SWS\_PduR\_00293]** ⌈Type definitions of the PDU Router module shall be defined in

**[SWS\_PduR\_00216]** ⌈The PDU Router module shall provide the functions used by

**[SWS\_PduR\_00132]** ⌈ The PduR implementation shall include the following header files: PduR.h, PduR\_Types.h, PduR\_MemMap.h, PduR\_Cfg.h, PduR\_Lcfg.h and PduR\_PBcfg.h. ⌋ (SRS\_BSW\_00381, SRS\_BSW\_00412, SRS\_BSW\_00415, SRS\_BSW\_00346)

**[SWS\_PduR\_00801]**⌈ Depending on configuration (see PduRBswModules), the PduR implementation shall include the <module>.h and <module>\_Cbk.h header files. <module>.h provides the API of lower layer modules, while <module>\_Cbk.h

Note: The include relations for the PDU Router module are depicted in [Figure 3.](#page-30-0)

**[SWS\_PduR\_00762]** ⌈All PDU Router header files shall contain a software and

Example: If CanIf, CanTp and FrIf are used then the PDU Router module shall

the different modules in separate header files. ⌋ (SRS\_BSW\_00415)

provides the callbacks of upper layer modules.⌋ (SRS\_BSW\_00346)

specification version number. ⌋ (SRS\_BSW\_00003)

**[SWS\_PduR\_00802]**⌈ The PduR implementation shall include Det.h.⌋

provide PduR\_CanIf.h, PduR\_CanTp.h and PduR\_FrIf.h

<span id="page-20-0"></span>**5.1.2 Header file structure**

PduR.h. ⌋ (SRS\_BSW\_00300, SRS\_BSW\_00346)

PduR\_Types.h. ⌋ (SRS\_BSW\_00300)

(SRS\_BSW\_00350)

22 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

This structure allows the separation between platform, compiler and implementation specific definitions and declarations from general definitions as well as the separation

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

**Figure 1: File Structure**

<span id="page-21-0"></span>of source code and configuration.

**5.2 Version check**

23 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<span id="page-22-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall

SRS\_BSW\_00101 The Basic Software Module

beings

SRS\_BSW\_00005 Modules of the µC

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

modules

demands

SRS\_BSW\_00172 The scheduling strategy that

SRS\_BSW\_00300 All AUTOSAR Basic Software

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00168 SW components shall be

SW

SRS\_BSW\_00170 The AUTOSAR SW

provide version and identification information

Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

shall be able to initialize variables and hardware in a separate initialization function

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

Software shall provide a hardware abstraction layer

interrupt service routines shall be done by the Operating System, complex drivers or

tested by a function defined in a common API in the Basis-

Components shall provide information about their dependency from faults, signal qualities, driver

is built inside the Basic Software Modules shall be compatible with the strategy

Modules shall be identified by an unambiguous name

Modules shall only import the

used in the system

AUTOSAR Basic SW module shall be readable for human

**Requirement Description Satisfied by**

SWS\_PduR\_00762

SWS\_PduR\_00777

SWS\_PduR\_00334

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00333

SWS\_PduR\_00292, SWS\_PduR\_00293

SWS\_PduR\_00654, SWS\_PduR\_00742, SWS\_PduR\_00743, SWS\_PduR\_00771

SWS\_PduR\_00341, SWS\_PduR\_00362, SWS\_PduR\_00365, SWS\_PduR\_00369, SWS\_PduR\_00375, SWS\_PduR\_00381, SWS\_PduR\_00406, SWS\_PduR\_00482, SWS\_PduR\_00504, SWS\_PduR\_00507, SWS\_PduR\_00512, SWS\_PduR\_00518, SWS\_PduR\_00615, SWS\_PduR\_00617, SWS\_PduR\_00767, SWS\_PduR\_00769,

SWS\_PduR\_00100, SWS\_PduR\_00221, SWS\_PduR\_00647, SWS\_PduR\_00648, SWS\_PduR\_00649, SWS\_PduR\_00716

SWS\_PduR\_00742, SWS\_PduR\_00777

SWS\_PduR\_00132, SWS\_PduR\_00292,

SWS\_PduR\_00800

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00100

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00801

SWS\_PduR\_00802

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00334

24 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

necessary information

SRS\_BSW\_00310 API naming convention SWS\_PduR\_00334, SWS\_PduR\_00338,

SRS\_BSW\_00305 Data types naming

convention

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00334 All Basic Software Modules

convention

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00343 The unit of time for

informations

able to shutdown

contains all needed

specification and

physical time unit

SRS\_BSW\_00346 All AUTOSAR Basic Software

SRS\_BSW\_00350 All AUTOSAR Basic Software

SRS\_BSW\_00353 All integer type definitions of

header

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00357 For success/failure of an API

shall be defined

configuration of Basic SW modules shall be preferably in

Modules shall provide at least a basic set of module files

Modules shall allow the enabling/disabling of detection and reporting of development errors.

target and compiler specific scope shall be placed and organized in a single type

call a standard return type

functions implemented by AUTOSAR Basic Software

SRS\_BSW\_00336 Basic SW module shall be

SRS\_BSW\_00335 Status values naming

Modules shall check passed API parameters for validity

shall provide an XML file that contains the meta data

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00132

SWS\_PduR\_00777

SWS\_PduR\_00743

SWS\_PduR\_00743

SWS\_PduR\_00771

SWS\_PduR\_00338

SWS\_PduR\_00338

SWS\_PduR\_00132

SWS\_PduR\_00777

SWS\_PduR\_00334

SWS\_PduR\_00424, SWS\_PduR\_91001

SWS\_PduR\_00241, SWS\_PduR\_00281, SWS\_PduR\_00295, SWS\_PduR\_00296,

SWS\_PduR\_00119, SWS\_PduR\_00308, SWS\_PduR\_00324, SWS\_PduR\_00325, SWS\_PduR\_00326, SWS\_PduR\_00328, SWS\_PduR\_00330, SWS\_PduR\_00644, SWS\_PduR\_00645, SWS\_PduR\_00742

25 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

Modules shall be void

keyword header

SRS\_BSW\_00375 Basic Software Modules shall

header file

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00386 The BSW shall specify the

error

SRS\_BSW\_00400 Parameter shall be selected

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00381 The pre-compile time

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and

report wake-up reasons

parameters shall be placed into a separate configuration

specifications shall specify at least in the description which other modules they require

configuration for detecting an

from multiple sets of parameters after code has been loaded and started

post-build configuration

multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

provide a function to read out the version information of a

Modules shall apply a naming rule for enabling/disabling the

parameters shall be placed into a separate h-file

dedicated module implementation

existence of the API

the instances of BSW modules shall be done

pointer to a configuration structure as single parameter

SRS\_BSW\_00411 All AUTOSAR Basic Software

SRS\_BSW\_00412 References to c-configuration

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00361 All mappings of not

SWS\_PduR\_00132, SWS\_PduR\_00216

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00100

SWS\_PduR\_00295

SWS\_PduR\_00766

SWS\_PduR\_00241, SWS\_PduR\_00743

SWS\_PduR\_00296, SWS\_PduR\_00308, SWS\_PduR\_00328, SWS\_PduR\_00330

SWS\_PduR\_00161, SWS\_PduR\_00162,

SWS\_PduR\_00164, SWS\_PduR\_00255, SWS\_PduR\_00256, SWS\_PduR\_00307, SWS\_PduR\_00362, SWS\_PduR\_00365, SWS\_PduR\_00369, SWS\_PduR\_00406, SWS\_PduR\_00430, SWS\_PduR\_00436, SWS\_PduR\_00437, SWS\_PduR\_00621,

26 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

SRS\_BSW\_00415 Interfaces which are provided

SRS\_BSW\_00416 The sequence of modules to

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00425 The BSW module description

objects

SRS\_BSW\_00432 Modules should have

SRS\_BSW\_00437 Memory mapping shall

startup

SRS\_BSW\_00438 Configuration data shall be

SRS\_BSW\_00439 Enable BSW modules to

SRS\_BSW\_00447 Standardizing Include file

SRS\_BSW\_00449 BSW Service APIs used by

SRS\_BSW\_00452 Classification of runtime errors

SRS\_PduR\_06001 Gateway shall be only be

time

SRS\_PduR\_06002 The routing configuration shall

SRS\_PduR\_06003 Static Routing Rules shall be

SRS\_PduR\_06012 PDU router shall route non-

configurable

fully operational.

exclusively for one module shall be separated into a dedicated header file

the SW-C shall report error events only after the DEM is

template shall provide means to model the defined trigger conditions of schedulable

separate main processing functions for read/receive and write/transmit data path

provide the possibility to define RAM segments which are not to be initialized during

defined in a structure

structure of BSW Modules Implementing Autosar Service

Autosar Application Software shall return a Std\_ReturnType

reconfigured while the configuration table to be reconfigured is not in use

defined for gateways

between layers

be updateable at post-build

TP PDUs with transparency

handle interrupts

be initialized shall be

SWS\_PduR\_00626, SWS\_PduR\_00627, SWS\_PduR\_00629, SWS\_PduR\_00638, SWS\_PduR\_00640, SWS\_PduR\_00665, SWS\_PduR\_00666, SWS\_PduR\_00667, SWS\_PduR\_00669, SWS\_PduR\_00670, SWS\_PduR\_00744, SWS\_PduR\_00745, SWS\_PduR\_00746, SWS\_PduR\_00783, SWS\_PduR\_00784, SWS\_PduR\_00785, SWS\_PduR\_00786, SWS\_PduR\_00787, SWS\_PduR\_00788, SWS\_PduR\_00793, SWS\_PDUR\_00807, SWS\_PDUR\_00808

SWS\_PduR\_00287, SWS\_PduR\_00619,

SWS\_PduR\_00299, SWS\_PduR\_00301, SWS\_PduR\_00317, SWS\_PduR\_00375, SWS\_PduR\_00381, SWS\_PduR\_00406, SWS\_PduR\_00428, SWS\_PduR\_00429, SWS\_PduR\_00482, SWS\_PduR\_00507, SWS\_PduR\_00512, SWS\_PduR\_00518, SWS\_PduR\_00549, SWS\_PduR\_00551, SWS\_PduR\_00625, SWS\_PduR\_00629, SWS\_PduR\_00634, SWS\_PduR\_00637, SWS\_PduR\_00638, SWS\_PduR\_00673, SWS\_PduR\_00687, SWS\_PduR\_00689, SWS\_PduR\_00696, SWS\_PduR\_00697, SWS\_PduR\_00705, SWS\_PduR\_00707, SWS\_PduR\_00708, SWS\_PduR\_00727, SWS\_PduR\_00740, SWS\_PduR\_00767, SWS\_PduR\_00789, SWS\_PduR\_00790, SWS\_PduR\_00791, SWS\_PduR\_00792, SWS\_PduR\_00794, SWS\_PduR\_00797, SWS\_PduR\_00798, SWS\_PduR\_00799, SWS\_PDUR\_00808, SWS\_PDUR\_00813, SWS\_PDUR\_00814, SWS\_PDUR\_00815

SWS\_PduR\_00551, SWS\_PduR\_00631, SWS\_PduR\_00632, SWS\_PduR\_00633, SWS\_PduR\_00701, SWS\_PduR\_00717, SWS\_PduR\_00724, SWS\_PduR\_00765, SWS\_PduR\_00789, SWS\_PduR\_00790, SWS\_PduR\_00791, SWS\_PduR\_00792,

SWS\_PduR\_00164, SWS\_PduR\_00436, SWS\_PduR\_00633, SWS\_PduR\_00701, SWS\_PduR\_00717, SWS\_PduR\_00723

SWS\_PduR\_00255, SWS\_PduR\_00303, SWS\_PduR\_00306, SWS\_PduR\_00307, SWS\_PduR\_00369, SWS\_PduR\_00430, SWS\_PduR\_00640, SWS\_PduR\_00662, SWS\_PduR\_00663, SWS\_PduR\_00665, SWS\_PduR\_00666, SWS\_PduR\_00667, SWS\_PduR\_00669, SWS\_PduR\_00670, SWS\_PduR\_00746, SWS\_PduR\_00783, SWS\_PduR\_00784, SWS\_PduR\_00785, SWS\_PduR\_00786, SWS\_PduR\_00787,

SWS\_PDUR\_00812

SWS\_PduR\_00764

27 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

SRS\_PduR\_06020 The PDU Router resource

SRS\_PduR\_06026 Data buffers for TP shall be

SRS\_PduR\_06029 The PDU Router shall be able

SRS\_PduR\_06030 Routing of non TP PDUs to

PDU Router

the PDU Router

SRS\_PduR\_06032 The non-TP transmit buffering

to support routing of TP PDUs independent from the source to more than one destinations

more than one destination independent from the source shall be supported by the

strategy shall be configured for each PDU to be routed by

usage shall be scalable to zero in case no PDU gateway

provided on request

SWS\_PduR\_00793, SWS\_PDUR\_00810

SWS\_PduR\_00280, SWS\_PduR\_00281, SWS\_PduR\_00341, SWS\_PduR\_00771

SWS\_PduR\_00207, SWS\_PduR\_00432, SWS\_PduR\_00623, SWS\_PduR\_00626, SWS\_PduR\_00661, SWS\_PduR\_00676, SWS\_PduR\_00700, SWS\_PduR\_00701

SWS\_PduR\_00256, SWS\_PduR\_00640, SWS\_PduR\_00662, SWS\_PduR\_00687, SWS\_PduR\_00689, SWS\_PduR\_00705, SWS\_PduR\_00732, SWS\_PduR\_00788, SWS\_PduR\_00790, SWS\_PduR\_00791, SWS\_PduR\_00792, SWS\_PduR\_00799, SWS\_PDUR\_00807, SWS\_PDUR\_00815

SWS\_PduR\_00406, SWS\_PduR\_00482, SWS\_PduR\_00767, SWS\_PduR\_00769

SWS\_PduR\_00406, SWS\_PduR\_00482, SWS\_PduR\_00767, SWS\_PduR\_00769

SWS\_PduR\_00160

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00777

SWS\_PduR\_00221

SWS\_PduR\_00670

SRS\_PduR\_06049 PDU Buffer Content shall be

SRS\_PduR\_06055 The signal gateway shall

SRS\_PduR\_06061 Routers shall map only signals

SRS\_PduR\_06064 The signal gateway shall be

SRS\_PduR\_06077 Multiple signals of the same

SRS\_PduR\_06089 The timeout of a deadline

SRS\_PduR\_06097 A configuration shall be

number

SRS\_PduR\_06098 Signal Gateway Error shall be

SRS\_PduR\_06099 Signal Gateway Error shall be

routing

SRS\_PduR\_06103 PDU Router Error shall be

SRS\_PduR\_06104 PDU Router Error shall be

SRS\_PduR\_06105 PDU Router Error shall be

SRS\_PduR\_06106 PDU Router Error shall be

SRS\_PduR\_06114 The PDU Router provides an

functionality

functionality

SRS\_PduR\_06115 The PDU Router provides an

transmission

PDU shall be routed

monitored signal shall be ignored by the SigG

identified by an unique ID

handled with signal routing

handled with signal group

provided for unknown PDU-ID

provided for local reception or

provided in gateway case

provided for FIFO handling

interface (API) for usage by COM, to use the PDU router

interface (API) for usage by DCM, to use the PDU router

consistent during the time needed to read this data.

provide a mechanism to route individual signals between I-PDUs in a 1:n fashion

SRS\_PduR\_06056 Signal Groups shall be routed SWS\_PduR\_00777

scalable to zero size and zero resource usage when signal routing is not required

28 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

SWS\_PduR\_00362, SWS\_PduR\_00365, SWS\_PduR\_00369, SWS\_PduR\_00406, SWS\_PduR\_00482, SWS\_PduR\_00767,

SWS\_PduR\_00362, SWS\_PduR\_00365, SWS\_PduR\_00369, SWS\_PduR\_00800

SWS\_PduR\_00615, SWS\_PduR\_00617, SWS\_PduR\_00647, SWS\_PduR\_00648, SWS\_PduR\_00649, SWS\_PduR\_00654, SWS\_PduR\_00663, SWS\_PduR\_00709, SWS\_PduR\_00710, SWS\_PduR\_00715, SWS\_PduR\_00716, SWS\_PduR\_00717, SWS\_PduR\_00726, SWS\_PDUR\_00810

SWS\_PduR\_00375, SWS\_PduR\_00381, SWS\_PduR\_00507, SWS\_PduR\_00512, SWS\_PduR\_00518, SWS\_PduR\_00800

SWS\_PduR\_00700, SWS\_PduR\_00701, SWS\_PduR\_00710, SWS\_PduR\_00721, SWS\_PduR\_00722, SWS\_PduR\_00723, SWS\_PduR\_00724, SWS\_PduR\_00726, SWS\_PduR\_00727, SWS\_PduR\_00732, SWS\_PduR\_00736, SWS\_PduR\_00769

SWS\_PduR\_00362, SWS\_PduR\_00365,

SWS\_PduR\_00317, SWS\_PduR\_00551, SWS\_PduR\_00637, SWS\_PduR\_00663, SWS\_PduR\_00687, SWS\_PduR\_00689, SWS\_PduR\_00696, SWS\_PduR\_00697, SWS\_PduR\_00705, SWS\_PduR\_00707, SWS\_PduR\_00708, SWS\_PduR\_00740, SWS\_PduR\_00794, SWS\_PduR\_00797, SWS\_PduR\_00798, SWS\_PduR\_00799, SWS\_PDUR\_00808, SWS\_PDUR\_00810, SWS\_PDUR\_00811, SWS\_PDUR\_00813, SWS\_PDUR\_00814, SWS\_PDUR\_00815

SWS\_PduR\_00218, SWS\_PduR\_00589, SWS\_PduR\_00701, SWS\_PduR\_00765

SWS\_PduR\_00769

SWS\_PduR\_00589

SWS\_PduR\_00369

29 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

SRS\_PduR\_06116 The PDU Router provides an

SRS\_PduR\_06117 The PDU Router provides an

SRS\_PduR\_06119 Confirmation in case of multicast

SRS\_PduR\_06120 A predefined set of PDUs

if required

SRS\_PduR\_06121 J1939 TP as an alternative to

SRS\_PduR\_06122 The PDU Router shall provide

SRS\_PduR\_06123 The PDU Router shall provide

networking

the PDU Router

SRS\_PduR\_06124 The TP transmit buffering

SRS\_PduR\_06125 Multicast implementation in

be supported

interface (API) for usage by IPDUM, to use the PDU router functionality

interface (API) for usage by bus interfaces, to use the PDU router functionality

shall be enabled and disabled

CAN TP (ISO 15765-2) shall

a method that enables COM layer to request cancellation of I-PDU transmission

an interface (API) for usage by bus network management,

strategy shall be configured for each PDU to be routed by

PduR shall behave such that the source module does not need to know that there is more than one destination

module configured

to use the PDU router functionality for partial

30 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

SymbolicNameValue of the container of the I-PDU) [\[6\].](#page-16-6) For debugging and post-build the I-PDU ID is required because the I-PDU must be identified after the PDU Router module is compiled. If the PDU router module is pre-compile (i.e. in source code) the

<span id="page-29-0"></span>**7 Functional Specification**

(upper layer modules), see [Figure 1.](#page-10-1)

as lower layer module.

classes of operations:

**PDU Gateway:**

<span id="page-29-1"></span>**7.1 I-PDU handling**

module(s). ⌋ (SRS\_PduR\_06049)

layer module.

The PDU Router module is an I-PDU transfer unit placed above interface modules and transport protocol modules (lower layer modules) and below COM and DCM

Beside the PDU Router module is the I-PDU Multiplexer (IpduM) module [\[7\]](#page-16-5) that provides support for multiplexed I-PDUs. The IpduM has to be considered as an upper layer module when it calls the PDU Router module to transmit multiplexed I-PDUs or when it is called by the PDU Router module for the reception or transmit confirmation of multiplexed I-PDUs or to provide data via trigger transmit. In case the IpduM calls the PDU Router module to forward a transmit confirmation or a receive indication to an upper layer (e.g. COM) or when it is called by the PDU Router

module to update an I-PDU belonging to a multiplexed I-PDU it has to be considered

From the ECU point of view, the PDU Router module can perform three different

 **PDU Reception to local module(s):** receive I-PDUs from lower layer modules and forward them to one or more upper layer modules,

lower layer modules on request of upper layer module,

**PDU Transmission from local module(s):** transmit I-PDUs to one or more

(1) receive I-PDUs from an interface module and transmit the I-PDUs

(2) receive I-PDUs from a transport protocol module and transmit the I-

PDUs via the same or other transport protocol module(s).

The combination PDU Reception and PDU Gateway is allowed. Example: The COM module is receiving an I-PDU in the same time that it is gatewayed to another lower

**[SWS\_PduR\_00160]** ⌈The PDU Router module shall transfer an I-PDU without modification in a consistent manner from the source module to the destination

An I-PDU is identified by the I-PDU ID and/or the symbolic name (i.e. the

symbolic names may be used, see Specification of ECU Configuration [\[6\].](#page-16-6)

immediately via the same or other communication interface module(s)

31 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

PduR\_ComTransmit is called. The PDU Router module will convert the source I-PDU

<span id="page-30-0"></span>**[SWS\_PduR\_00161]** ⌈The PDU Router module shall identify routing path uniquely

**Figure 3 - I-PDU ID example**

configuration) and destination I-PDU IDs (located in the called destination module

**[SWS\_PduR\_00766]** ⌈The PDU Router module shall convert the I-PDU ID to the destination module(s) for both transmission path and confirmation/indication path. ⌋

by the combination of source module I-PDU ID (located in the PDU Router

Example: The COM module transmits an I-PDU to CanIf and LinIf. The

ID (PDU Router module configuration) to one I-PDU ID for LinIf (LinIf module configuration) and one I-PDU ID for CanIf (CanIf module configuration). The

configurations).⌋ (SRS\_PduR\_06003)

(SRS\_PduR\_06003)

Each BSW module that handles I-PDUs and provides an API for I-PDUs must contain a list of I-PDU IDs [\[6\].](#page-16-6) This means that each called module will have a look-

CanIf module configuration will list the I-PDU ID), the CanIf will call

[Figure 3](#page-30-0) (only I-PDU ID is shown as parameter):

Example: The COM module calls PduR\_ComTransmit (here the PDU Router module will list the I-PDU ID), the PDU Router module will call CanIf\_Transmit (here the

PduR\_CanIfTxConfirmation (here the PDU Router module configuration will list the I-PDU ID), and PDU Router module will call Com\_TxConfirmation (here the COM

module configuration will list the I-PDU ID). The example is illustrated in the following

COM

PduR

PduR\_Transmit(11) Com\_TxConfirmation(32)

CanIf\_Transmit(22) PduR\_CanIfTxConfirmation(42)

CanIf

up table identifying the I-PDU.

32 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

PduInfoType value received from the COM module is copied to the CanIf and LinIf

**[SWS\_PduR\_00162]** ⌈The PDU Router module shall only route I-PDUs according to

**[SWS\_PDUR\_00828]** ⌈ PduR generator (validation) shall deny configurations where

indication (PduR\_<Lo>RxIndication or PduR\_<LoTp>RxIndication) from a lower layer

The source communication interface module indicates a received I-PDU by calling PduR\_<Lo>RxIndication. The I-PDU may have multiple destination local modules as

**[SWS\_PduR\_00164]** ⌈The PDU Router module shall provide 1:n routing for an I-PDU received from a communication interface module and routed to one or more

Note: An I-PDU may be received by one or more upper modules in the same time as gatewayed to one or more communication interfaces, see [7.1.3.](#page-37-0) ⌋ (SRS\_PduR\_06012,

**[SWS\_PduR\_00621]** ⌈When the PduR\_<Lo>RxIndication is called the PDU Router

**[SWS\_PduR\_00744]** ⌈If the I-PDU is received by a local module the PDU Router shall not check the length of the I-PDU, just forward the indication to the upper layer

module shall call <Up>\_RxIndication for each destination upper module. ⌋

Example: An I-PDU is received on CanIf and forwarded to COM.

Example: The Linif will call PduR\_LinIfTxConfirmation with a I-PDU ID and, dependent of the success of the transmission, with a result E\_OK (successful transmission) or E\_NOT\_OK (not successful transmission). Then the PDU Router

Com\_TxConfirmation with the converted I-PDU ID and the received result.

<span id="page-31-0"></span>I-PDUs with different MetaDataTypes are connected by a RoutingPath.⌋ ()

The receive operation of the PDU Router module is always be finalized by an

module (communication interface module or transport protocol module). The indication function is executed by the lower layer either in the context of a cyclic function after polling a communication driver or in the context of an interrupt.

module will convert this I-PDU ID and forward the call to COM using

the routing paths given in the configuration. ⌋ (SRS\_PduR\_06003)

**7.1.1 I-PDU Reception to upper module(s)**

**7.1.1.1 Communication Interface**

configured by the routing path.

upper layer module(s).

SRS\_PduR\_06030)

(SRS\_PduR\_06012)

module.

modules without change.

33 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**[SWS\_PduR\_00207]** ⌈If the source transport protocol module reports an error using

Since the PDU Router module will not buffer this I-PDU it does not have to reject I-

In case of the transport protocol module the PDU Router module is first notified with a start of reception notification when receiving a first frame (FF) or single frame (SF).

<Up>\_StartOfReception. The payload of each segment (N-PDU) is to be copied in the destination upper layer module by the within subsequent <Lo>\_CopyRxData calls. After reception of the last N-PDU the transport protocol module will indicate the PDU Router module that the complete I-PDU has been received and the PDU Router

module will forward this indication to the related upper layer module by calling

Reception of I-PDU through Transport Protocol module may have only one upper

**[SWS\_PduR\_00673]** ⌈The PDU Router module shall provide 1:1 routing for an I-PDU received from a source transport protocol module and routed to one destination

Example: A functional addressed request (in a SF) is received from the CanTp

**[SWS\_PduR\_00549]** ⌈When a source transport protocol module indicates the start

PduR\_<LoTp>StartOfReception, the PDU Router module shall forward the request to

**[SWS\_PduR\_00428]** ⌈When a source transport protocol module requests the PDU Router module to copy the received data using PduR\_<LoTp>CopyRxData, the PDU Router module shall forward the request to the destination upper layer module by

module and routed to the DCM module. ⌋ (SRS\_PduR\_06026)

of a reception of a PDU that has only upper layer destinations using

the destination upper layer module by calling <Up>\_StartOfReception.⌋

**[SWS\_PduR\_00429]** ⌈When a source transport protocol module calls

PduR\_<LoTp>RxIndication indicating reception of the complete I-PDU, the PDU Router module shall forward the indication to the destination upper layer module by

**[SWS\_PduR\_00623]** ⌈The PDU Router shall forward the return value of the <Up>\_StartOfReception to the source transport protocol. ⌋ (SRS\_PduR\_06104)

PDU that are longer/shorter than configured. ⌋ (SRS\_PduR\_06012)

This call is be forwarded to the related upper layer module by calling

**7.1.1.2 Transport Protocol**

<Up>\_TpRxIndication.

upper module.

(SRS\_PduR\_06026)

layer module configured by the routing paths.

calling <Up>\_CopyRxData. ⌋ (SRS\_PduR\_06026)

calling <Up>\_TpRxIndication. ⌋ (SRS\_PduR\_06026)

34 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

Note that communication interfaces returning with E\_OK will transmit their data either

PduR\_<LoTp>RxIndication, the PDU Router module shall not perform any error

The PduR is able to handling unknown length I-PDUs (i.e. streaming type of data) using the TP API. The definition of unknown length is indicated by TpSduLength=0.

PduR\_<SrcLoTp>StartOfReception is called with TpSduLength=0, PduR shall call

asynchronous. This means that a transmission service request returns immediately after the I-PDU has been passed by the PDU Router module to the destination lower

transmission of the I-PDU, the PDU Router module will forward this indication to the

The transmit operation of the PDU Router module is triggered by a PDU transmit request from a source upper layer source module and forwards the request to a

**[SWS\_PduR\_00629]** ⌈The I-PDU shall not be buffered in the PDU Router module in

The multicast feature is separated to an own section since there are issues using this

Further requirements that are directly handled by the PDU Router module:

**[SWS\_PduR\_00218]** ⌈If the provided I-PDU ID represents a group of PDUs (multicast transmit request) and at least one of the forwarded transmit requests

returns successfully, the function PduR\_<Up>Transmit shall return E\_OK.⌋

case of PDU transmission from a source upper layer module. ⌋ (SRS\_PduR\_06012,

The transmit operations of the destination lower layer modules are always

layer module. If the PDU Router module is notified by destination lower layer

upper layer module via <Up>\_TxConfirmation (communication interface) or

modules via PduR\_<Lo>TxConfirmation (communication interface) or PduR\_<LoTp>TxConfirmation (transport protocol) after successful or failed

handling other than forwarding the indication to the upper layer module. ⌋

**7.1.1.2.1 Handling I-PDUs with unknown length**

**[SWS\_PDUR\_00821]**⌈ In a local receive situation and

<Up>\_StartOfReception with TpSduLength=0.⌋ ()

<span id="page-33-0"></span>**7.1.2 I-PDU Transmission from upper module(s)**

<Up>\_TpTxConfirmation (transport protocol).

destination lower layer module.

feature as described in section [4.1.1.](#page-17-2)

SRS\_PduR\_06026)

**7.1.2.1 Multicast**

(SRS\_PduR\_06125)

directly or via trigger transmit.

(SRS\_PduR\_06104)

35 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

The other transport protocol modules may return E\_NOT\_OK, and therefore these modules will not call the PduR\_<LoTp>CopyTxData. Since the source upper layer module has been informed that at least one transmission was successful, at least

**[SWS\_PduR\_00633]** ⌈If there are more than one lower layer destination modules in a transmission request (1:n, n>1), all of these modules must either be communication

Example: Above requirement means basically that the COM module cannot request a transmission, and then the PDU Router module routes the transmission to CanTp

**[SWS\_PduR\_00589]** ⌈ In case of a multicast (1:n, n>1), communication interface transmission, the PDU Router shall call the transmit confirmation API of the upper layer module when the last transmit confirmation from a communication interface

module which supports transmit confirmation has been received.⌋ (SRS\_PduR\_06125,

Note: The above requirement even works if not all destinations provide Tx

the transmission request so the transmission can be confirmed correctly.

There are three ways that I-PDUs can be transmitted on the communication

1. Direct data provision - where the upper module is calling the

module requests transmission of an I-PDU by using the

data will later be requested by the lower layer using

PduR\_<Up>Transmit function, the PDU Router module forwards the call to

2. Trigger transmit data provision – where the lower communication interface

3. Where the upper module is calling the PduR\_<Up>Transmit function, the PDU Router module forwards the call to PduR\_<Lo>Transmit and the data is not copied by the lower module (communication interface module). The

PduR\_<Lo>TriggerTransmit, and PDU Router module forwards the call to PduR\_<Up>TriggerTransmit and the data is copied by the upper module.

<Lo>\_Transmit and the data is copied by the lower communication

Implementation note: When the source module requests a transmission and the PduR will make a multicast (1:n, n>1), all the I-PDUs in the request and the multicast will have different I-PDU IDs. Therefore the PduR must remember the I-PDU ID from

one transport protocol module will call PduR\_<LoTp>CopyTxData.

interface modules or transport protocol modules. Not a mix of them. ⌋

(SRS\_PduR\_06029, SRS\_PduR\_06030)

**7.1.2.2 Communication Interface**

interface module in the call.

PduR\_<Lo>TriggerTransmit.

SRS\_PduR\_06119)

confirmations.

interface:

module and CanIf module using the same I-PDU.

36 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

Transmitting I-PDU using transport protocol has two flavors, singlecast and multicast. A singlecast (1:1) transmission consists of one source upper layer module and one destination lower layer transport protocol module. A multicast (1:n, n>1) transmission consists of more than one destination lower layer transport protocol module. The PDU Router module will not check if the transmission request contains a single N-

The confirmation of the transmission of the I-PDU is the same for the direct and

PduR\_<Lo>TxConfirmation the PDU Router shall call <Up>\_TxConfirmation in the upper module and forward the transmission result from the lower to the upper layer

**[SWS\_PduR\_00745]** ⌈If the I-PDU is transmitted by an upper layer module the PDU

**[SWS\_PduR\_00625]** ⌈When source upper layer module calls PduR\_<Up>Transmit

**[SWS\_PduR\_00626]** ⌈If singlecast (1:1) the return value of the <Lo>\_Transmit call

The upper layer module must be informed if it has to reset the update-bits or not and

PduR\_<Lo>TriggerTransmit request by the communication interface module to the upper module by calling <Up>\_TriggerTransmit. ⌋ (SRS\_PduR\_06012, SRS\_PduR\_06032)

**[SWS\_PduR\_00661]** ⌈The PDU Router module shall copy the return value from the

For errors occurred using singlecast or multicast over communication interface modules, no specific error handling is done. Errors in return values are forwarded to

**[SWS\_PduR\_00627]** ⌈When the communication interface module calls

Router module shall not check the length of the I-PDU. ⌋ (SRS\_PduR\_06012)

the PDU Router shall call <Lo>\_Transmit for each destination communication

shall be forwarded to the source upper layer module. ⌋ (SRS\_PduR\_06012,

**[SWS\_PduR\_00430]** ⌈The PDU Router module shall forward a

<Up>\_TriggerTransmit to the lower layer module. ⌋ (SRS\_PduR\_06104)

trigger transmit data provisions:

interface.⌋ (SRS\_PduR\_06012)

SRS\_PduR\_06104)

**7.1.2.2.2 Error handling**

the source upper layer module.

**7.1.2.3 Transport Protocol**

PDU (SF) or multiple N-PDU (FF, CF, …).

interface module. ⌋ (SRS\_PduR\_06026)

**7.1.2.2.1 Trigger transmit data provision**

handle the I-PDU counter in a proper way.

37 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

As the upper layer shall copy the same data several times, the PDU Router will use the RetryInfoPtr [\[4\]](#page-16-7) in order to query the same data several times. The RetryInfoPtr

Initiation of transmission of I-PDU is made by a PduR\_<Up>Transmit request by an

destination lower layer transport protocol modules using <Lo>\_Transmit according to

PduR\_<LoTp>CopyTxData. Retransmission (if supported by the transport protocol) of data is made by the RetryInfoType parameter. Finalizing the transmission the destination module(s) calls the PduR\_<LoTp>TxConfirmation, which is forwarded to

**[SWS\_PduR\_00634]** ⌈When an upper layer module calls the PduR\_<Up>Transmit the PDU Router module shall call <LoTp>\_Transmit for each destination transport

PduR\_<LoTp>CopyTxData the PDU Router module shall call <Up>\_CopyTxData in

upper layer source module. The PduR will forward the request to one or more

the routing paths. Note that the <Lo>\_Transmit may or may not contain data.

The transmission of multicast multi-frames is described in chapter [7.1.2.3.1.](#page-36-0)

**[SWS\_PduR\_00299]** ⌈When a destination transport protocol module calls

**[SWS\_PduR\_00676]** ⌈The return value from the <Up>\_CopyTxData shall be forwarded to the calling destination lower layer transport protocol module. ⌋

**[SWS\_PduR\_00301]** ⌈In case of singlecast the PDU Router module shall forward the confirmation PduR\_<LoTp>TxConfirmation from the lower layer transport

**[SWS\_PduR\_00432]** ⌈In case of singlecast and after calling <Lo>\_Transmit then the

This subsection contains specific requirements for the multicast transmission of I-

Since the 1:n, n>1 routing is made in the PDU Router module the PDU Router module must request the same data several times from the source upper layer module. Also the confirmation of the multicast must be handled specifically.

protocol module to upper layer module using <Up>\_TpTxConfirmation. ⌋

PDU Router module shall return with the same return value to the calling PduR\_<Up>Transmit from source upper layer module. ⌋ (SRS\_PduR\_06104)

The destination module(s) will request data by calling the

the source upper layer module.

protocol module. ⌋ (SRS\_PduR\_06026)

(SRS\_PduR\_06104)

(SRS\_PduR\_06026)

<span id="page-36-0"></span>**7.1.2.3.1 Multicast transmission**

PDU using transport protocol modules.

contains a state type called TpDataState.

the source upper layer module. ⌋ (SRS\_PduR\_06026)

38 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

implementation of the PDU Router module in case gatewaying is not needed. In case the PDU Router module allows gatewaying of I-PDUs, these requirements are seen

**[SWS\_PduR\_00631]** ⌈For each position in the transmission, the request of PduR\_<LoTP>CopyTxData of the first destination lower layer module shall be forwarded with TpDataState set to TP\_CONFPENDING. ⌋ (SRS\_PduR\_06029)

be forwarded with TP\_DATARETRY to allow the same data to be copied. ⌋

PDU Router module may confirm the data to the upper layer module.⌋ (

reported E\_OK. ⌋ (SRS\_PduR\_06029, SRS\_PduR\_06125)

the responsibility of the upper layer module.

**7.1.2.3.3 Handling I-PDUs with unknown length**

**[SWS\_PDUR\_00812]**⌈ After all transport protocols have received their data the

**[SWS\_PduR\_00765]** ⌈ In case of multi cast transmission, the PDU Router module shall call the upper layer module using <Up>\_TpTxConfirmation after receiving the last PduR\_<LoTp>TxConfirmation from the lower layer transport protocol modules. The 'result' parameter shall be E\_OK if at least one PduR\_<LoTp>TxConfirmation

The PDU Router module will not take specific actions on errors occurred, the errors will be forwarded to the source upper layer module. Appropriate error handling is in

The PduR is able to handling unknown length I-PDUs (i.e. streaming type of data) using the TP API. The definition of unknown length is indicated by TpSduLength=0.

**[SWS\_PDUR\_00822]**⌈ In a local transmit situation and PduR\_<Up>Transmit is

shall call <LoTp>\_Transmit with PduInfoType.SduLength=0 to all destination TP

called with PduInfoType.SduLength=0 and I-PDU is routed to a TP-module, the PduR

The PDU Router module supports gatewaying of I-PDUs from one source bus to one or more destination busses. The difference from a transmission and reception from/to a local module is that the PDU Router module must be a receiver and transmitter at

the same time, and in some cases also provides buffering for the I-PDU.

The gateway requirements are deliberately separated to allow an efficient

Following list gives an overview of the features of the I-PDU gateway:

as additional and not replacing previous requirements.

(SRS\_PduR\_06029)

SRS\_PduR\_06029)

**7.1.2.3.2 Error handling**

<span id="page-37-0"></span>modules.⌋ ()

**7.1.3 I-PDU Gateway**

**[SWS\_PduR\_00632]** ⌈All following calls of PduR\_<LoTp>CopyTxData requests shall

39 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

 I-PDUs may be gatewayed from a source communication interface module to one (1:1) or more destination communication interface modules (1:n I-PDU

o For each destination the PDU Router module may buffer each

as gatewayed to n destination communication interface(s). I-PDUs transported using TP may be gatewayed to one or more destination

one destination TP module or local module (e.g. DCM).

module or received by a local module, not both.

applies to both SF and multi-frame I-PDUs.

destination of an I-PDU in configurable depth (i.e. FIFO if more than

o An I-PDU may be received by an upper layer module in the same time

o Both Single Frames and Multi-frames may be gatewayed to more than

o I-PDU transported in multiple N-PDUs may be gatewayed "on-the-fly" to one destination, meaning that complete I-PDU does not need to be received before starting transmission on the destination TP module o I-PDU transported in multiple N-PDUs may be gatewayed to another TP

o I-PDUs transported using TP module may be FIFO buffered. This

 I-PDUs can only be gatewayed between communication interface modules or TP modules, not a mix of them. For example an I-PDU cannot be received

This means the PDU Router module shall forward an I-PDU received from one lower

Note that in this section "Src" and "Dst" are used for the configurable APIs. This is just to be clear which call belongs to the source module and destination module.

**[SWS\_PduR\_00638]** ⌈An I-PDU may only be gatewayed between communication

**[SWS\_PDUR\_00825]**⌈ It shall be possible to gateway I-PDUs in a n:1 fashion.⌋ ()

**[SWS\_PDUR\_00827]**⌈ It shall be possible to forward I-PDUs in a n:1 fashion. Only

PduR\_DisableRouting respectively. PduRIsEnabledAtInit shall be used to ensure this

**[SWS\_PDUR\_00826]**⌈ If using n:1 gatewaying the PduR shall ensure that the

one source shall be enabled at one time, using the PduR\_EnableRouting and

Note: Combined forwarding and gatewaying in n:1 fashion is not supported.

sequence of incoming I-PDUs is preserved on the destination.⌋ ()

layer module (source network) to lower layer modules (destination networks)

Example: An I-PDU received from FrIf may not be gatewayed to CanTp. ⌋

gateway)

one I-PDU).

TP modules, with following scope:

from CanIf and gatewayed to LinTp.

identified by the provided I-PDU ID.

interfaces or TPs, not a mix of them.

(SRS\_PduR\_06012, SRS\_PduR\_06026)

condition at startup.⌋ ()

40 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

destination communication interface may transmit the I-PDU according to a schedule.

**[SWS\_PDUR\_00809]**⌈ In case of last-is best buffering (see PduRQueueDepth), the PduRouter shall buffer the latest I-PDU in case of a trigger transmit data provision.⌋ (

The reason why it must be stored for trigger transmit data provision is that the

Then the communication interface will call the PduR\_<DstLo>TriggerTransmit

**[SWS\_PDUR\_00829]** ⌈ In a gateway situation, Meta Data is contained and buffering is needed, the PduR shall in addition to the I-PDU also buffer the Meta

destination communication interface module (not local module however).

communication interface modules (1:n gatewaying). ⌋ (SRS\_PduR\_06012,

An I-PDU can be configured to be received on one communication interface module and gatewayed to n communication interface modules including local module(s), i.e. 1:n gatewaying. For gatewaying it is also possible to configure a FIFO for each

**[SWS\_PduR\_00436]** ⌈The PDU Router module shall support routing of I-PDUs between a source communication interface module and one or more destination

**[SWS\_PduR\_00437]** ⌈ The PDU Router module shall support routing of I-PDUs between communication interface modules with immediate transmission (without rate

Routing of I-PDUs between communication interface modules with different period or rate (rate conversion) is not supported, this can be done via the COM module using

**[SWS\_PduR\_00303]** ⌈Direct data provision: The PduRDestPduDataProvision

<DstLo>\_Transmit is called the <DstLo> module copies the data and the PDU Router does not buffer the transmitted I-PDU any longer. ⌋ (SRS\_PduR\_06032)

PduRDestPduDataProvision of the destination I-PDU is configured to PDUR\_ TRIGGERTRANSMIT. When <DstLo>\_Transmit is called the <DstLo> module does not copy the data and the PDU Router module shall buffer the I-PDU and wait for the PduR\_<DstLo>TriggerTransmit call from the <DstLo> module. ⌋

signal gateway. In this case the I-PDU has to be routed to the COM module.

interface module. The used flavor is controlled by the configuration:

**[SWS\_PduR\_00306]** ⌈Trigger transmit data provision: The

There are two flavors of gatewaying an I-PDU depending on the the destination

of the destination I-PDU is configured to PDUR\_DIRECT. When

<span id="page-39-0"></span>**7.1.3.1 Communication interface modules**

generation by PDU Router) ⌋ (SRS\_PduR\_06012)

(SRS\_PduR\_06032)

without a preceding <DstLo>\_Transmit call.

(SRS\_PduR\_06032)

Data.⌋ ()

SRS\_PduR\_06030)

41 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

Note: Not processing the TriggerTransmit call as defined in [SWS\_PduR\_00819]

**[SWS\_PduR\_00662]** ⌈In case usage of a FIFO-Buffer (see PduRQueueDepth), if the destination communication interface module is requesting the I-PDU buffer using PduR\_<DstLo>TriggerTransmit and the FIFO is empty the return value E\_NOT\_OK

Note that for a gateway of an I-PDU the PduR\_<Lo>TxConfirmation is not interesting

**[SWS\_PduR\_00640]** ⌈If the destination communication interface module confirms

FIFO buffer the PDU Router module shall not do anything.⌋ (SRS\_PduR\_06012,

It is possible that an I-PDU that will be gatewayed will have different lengths.

PduR\_<DstLo>TxConfirmation and destination is not a direct data provision Pdu with

**[SWS\_PduR\_00783]** ⌈In case the I-PDU is gatewayed without buffering in the PDU Router, the PDU Router shall forward the length without checking, just calling the transmit function(s) of the destination modules.⌋ (SRS\_PduR\_06012, SRS\_PduR\_06032)

**[SWS\_PduR\_00746]** ⌈In case the I-PDU is buffered in the PDU Router module: The

the configured maximum PduLength in the buffer (PduRPduMaxLength). In

Note: [SWS\_PduR\_00746] give the user the possibility to avoid buffer over run when

**[SWS\_PduR\_00784]** ⌈When the I-PDU is transmitted (direct data provision) from the

**[SWS\_PDUR\_00819]** ⌈ When the I-PDU is copied (trigger transmit data provision) from the PduR buffer to the destination module the PduR shall check the lower layer's buffer size provided as SduLength. In case the buffer is too small for the

PduR buffer to the destination module the PduR shall pass the number of bytes which was copied to the buffer as SduLength.⌋ (SRS\_PduR\_06012, SRS\_PduR\_06032)

this case the rest of the received I-PDU shall be dropped. ⌋ (SRS\_PduR\_06012,

PDU Router module shall copy the data of of the I-PDU up to smallest of the

the received data length (PduLength of received I-Pdu)

PduR\_<Lo>TriggerTransmit is called. The user needs to configure

PduRMaxPduLength not greater then the length of the destination I-Pdu.

stored PDU data, the PduR shall return E\_NOT\_OK and not process the

does mean that the PDU shall not be removed from the PduR buffer.

shall be used. ⌋ (SRS\_PduR\_06032, SRS\_PduR\_06105)

the (successful or failed) transmission of the I-PDU using

(except for FIFO of a direct data provision Pdu).

SRS\_PduR\_06032, SRS\_PduR\_06105)

Therefore:

following values:

SRS\_PduR\_06032)

TriggerTransmit call any further.⌋ ()

42 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

bytes. Therefore the SF on CAN is limited to data 5 bytes if gatewayed to the two LIN

The PDU Router module shall not perform any error handling for an I-PDU instance if an interface module rejects a transmit request which belongs to a gateway operation.

**[SWS\_PduR\_00256]** ⌈The PDU Router module shall not retry transmission if the destination communication interface module returns E\_NOT\_OK after calling

Here the destination returned E\_NOT\_OK for some reason, will also report this error.

The PDU Router module cannot do anything else than discarding the I-PDU.

Gatewaying I-PDU from a source transport protocol to one or more destination transport protocol module may either be gatewayed direct as a complete I-PDU (complete set of N-PDUs building up the I-PDU is received before transmitted) or as

In general the PDU Router will gateway the payload only, and will not be aware of transport protocol details such as SF, FF, CF, PCI etc. But the PduR shall also

support gatewaying of I-PDUs with MetaData, configured using the MetaDataType of the global PDU. This type of I-PDUs requires no special treatment during interface

PduR\_<SrcLoTp>StartOfReception shall be stored and provided with the I-PDU to

On a transport protocol module an I-PDU can be transported in multiple N-PDUs (FF and CFs) or in a single N-PDU (SF). One use-case is that an I-PDU transported in multiple N-PDUs is not multicast (i.e. physical addressing) and in single N-PDU may

For example: A SF received on CAN and shall be transmitted on two LIN busses. The received SF can carry up to data 6 bytes but a SF on LIN only up to data 5

Note that an I-PDU transported over transport protocol modules may also be gatewayed frame by frame directly through the communication interfaces (i.e. by

be multicast (i.e. functional addressing). Another use-case is multicast of a multiframe message to a local receiver and to multiple gateway destinations.

fragmented I-PDU (routing on-the-fly) where a configured number of bytes

routing or forwarding, but for TP routing, the additional information has to be forwarded separately. The following requirement is relevant both for direct

**[SWS\_PduR\_00794]** ⌈The MetaData of I-PDUs provided by

<DstLoTp>\_Transmit. ⌋ (SRS\_PduR\_06026, SRS\_PduR\_06124)

<DstLo>\_Transmit. ⌋ (SRS\_PduR\_06012, SRS\_PduR\_06105)

**7.1.3.1.1 Error handling**

**7.1.3.2 Transport Protocol**

(threshold) are received before transmission.

gatewaying and gatewaying on-the-fly:

busses.

43 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**[SWS\_PduR\_00551]** ⌈The <DstLoTp>\_Transmit shall be called on each destination transport protocol module within the PduR\_<SrcLoTp>TpRxIndication, if result is

gatewaying the N-PDUs directly). This requires no special treatment here of the PDU Router module and can be handled by gatewaying through communication interface modules, see [7.1.3.1.](#page-39-0) However, this requires that the source and destination busses

The PduR uses two different buffers for gatewaying of transport protocol PDUs: The pool of large TP buffers configured via PduRRoutingPaths, and the dedicated buffers

configured via PduRDestTxBufferRef. The dedicated buffers are used for single frame routing and must be large enough to contain the largest possible single frame of the involved bus systems. The large PduRTpBuffers are used for multi frame routing, and must be large enough to contain one block of TP data in case of on-thefly gatewaying, and for the complete PDU in case of direct gatewaying. The main reason for having dedicated buffers for single frames is that functional diagnostic requests and especially OBD request have a very high priority and must not be

**[SWS\_PduR\_00797]** ⌈If a gatewayed TP PDU reception is indicated via PduR\_<SrcLoTp>StartOfReception, and the total SDU size reported by the

**[SWS\_PduR\_00798]** ⌈If a gatewayed TP PDU reception is indicated via PduR\_<SrcLoTp>StartOfReception, and the total SDU size reported by the

dedicated buffer, the PduR shall dynamically allocate a buffer from the

**[SWS\_PduR\_00799]** ⌈If no buffer could be allocated during a call of

PduR shall immediately stop further processing of this I-PDU and return BUFREQ\_E\_OVFL. ⌋ (SRS\_PduR\_06026, SRS\_PduR\_06124, SRS\_PduR\_06105)

dedicated buffer referenced by PduRDestTxBufferRef, the PduR shall use the

parameter TpSduLength is larger than the configured PduRPduMaxLength of the

PduR\_<SrcLoTp>StartOfReception for the reception of a gatewayed TP PDU, the

**[SWS\_PDUR\_00818]** ⌈ For TP gateway scenario, the availableDataPtr of the PduR\_<LoTp>CopyTxData indicates the remaining number of bytes that are

parameter TpSduLength is not larger than the configured PduRPduMaxLength of the

have exactly same packing of N-PDUs (e.g. from CAN to CAN).

**7.1.3.2.1 Buffer allocation**

delayed by buffer allocation strategies.

dedicated buffer. ⌋ (SRS\_PduR\_06026, SRS\_PduR\_06124)

PduRTxBuffer. ⌋ (SRS\_PduR\_06026, SRS\_PduR\_06124)

available in the PduR's (gateway) TP buffer.⌋ ()

E\_OK. ⌋ (SRS\_PduR\_06026, SRS\_PduR\_06029, SRS\_PduR\_06124)

**7.1.3.2.2 Direct gatewaying**

44 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

Implementations may choose to report (via DET) whenever the upper layer reception was not successful. The gatewaying to lower layers should not be aborted in this

**[SWS\_PduR\_00697]** ⌈For Single-frame transmission, if

**[SWS\_PduR\_00705]** ⌈For Single-frame transmission, if

any data. ⌋ (SRS\_PduR\_06026, SRS\_PduR\_06124, SRS\_PduR\_06105)

increase the buffer position. ⌋ (SRS\_PduR\_06026, SRS\_PduR\_06124)

**[SWS\_PDUR\_00813]** ⌈For multi-frame transmission, if

data. ⌋ (SRS\_PduR\_06026, SRS\_PduR\_06124)

**7.1.3.2.3 Forwarding to upper layers**

upper layer module.

case.

**[SWS\_PDUR\_00815]** ⌈For multi-frame transmission, if

(SRS\_PduR\_06026, SRS\_PduR\_06124, SRS\_PduR\_06105)

SRS\_PduR\_06124)

PduR\_<DstLoTp>CopyTxData is called with TpDataState TP\_CONFPENDING or TP\_DATACONF or when the RetryInfoType pointer is NULL, the PDU Router shall copy SduLength bytes of data. If not enough data is avilalble, the Pdu Router shall

PduR\_<DstLoTp>CopyTxData is called with TpDataState TP\_DATARETRY, the PDU Router shall set back the current position by TxTpDataCnt bytes and copy SduLength bytes of data. If the Pdu Router cannot set back the position as

or copying any data. If, after resetting the current position, not enough data is

requested, it shall return BUFREQ\_E\_NOT\_OK without changing the current position

available for copying, the Pdu Router shall return BUFREQ\_E\_BUSY without copying

PduR\_<DstLoTp>CopyTxData is called with TpDataState TP\_CONFPENDING or TP\_DATACONF or when the RetryInfoType pointer is NULL, the PDU Router shall copy SduLength bytes of data. Only the call from the last destination module shall

**[SWS\_PDUR\_00814]** ⌈If not enough data is availalble or not all other destination transport protocoll modules have called PduR\_<DstLoTp>CopyTxData for the

PduR\_<DstLoTp>CopyTxData is called with TpDataState TP\_DATARETRY, the

PDU Router shall return BUFREQ\_E\_NOT\_OK without copying any data. ⌋

If the I-PDU is gatewayed (direct Transport Protocol gateway) to one or more destination transport protocol modules, this I-PDU may be also received by a local

The reception to the upper layers part of direct gatewaying is specified below:

for a configured upper layer destination: <UpTp>\_StartOfReception,

**[SWS\_PduR\_00789]** ⌈In case of gatewaying, when a successful RxIndication is received by PduR from the lower layer, the module shall initiate a reception session

previous frame, the Pdu Router shall return BUFREQ\_E\_BUSY without copying any

return BUFREQ\_E\_BUSY without copying any data. ⌋ (SRS\_PduR\_06026,

45 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<UpTp>\_CopyRxData, and <UpTp>\_RxIndication will be called in this order. ⌋

upper layer reception without further interaction with the upper layer ⌋

call <UpTp>\_RxIndication with result = E\_NOT\_OK.⌋ (SRS\_PduR\_06026,

protocol module is allowed. ⌋ (SRS\_PduR\_06026, SRS\_PduR\_06124)

**[SWS\_PDUR\_00811]** ⌈If a TP transmission is started via

SRS\_PduR\_06012, SRS\_PduR\_06026, SRS\_PduR\_06124)

SduLength bytes of data. ⌋ (SRS\_PduR\_06026, SRS\_PduR\_06124)

In gatewaying on-the-fly the PDU Router module will start transmission to the destination transport protocol module when a specific threshold is reached.

**[SWS\_PduR\_00708]** ⌈Using gatewaying on-the-fly only one destination transport

**[SWS\_PduR\_00317]** ⌈The PDU Router module shall start the TP transmission on the destination bus by calling <DstLoTp>\_Transmit as soon as the Tx threshold has

If gatewaying on-the-fly is used the Pdu Router shall not support retransmission of

**[SWS\_PDUR\_00808]**⌈ The PDU Router module shall start the TP transmission on the destination bus by calling <DstLoTp>\_Transmit if result value is E\_OK in the PduR\_<SrcLoTp>RxIndication even if the TP threshold was not reached.⌋ (

**[SWS\_PduR\_00707]** ⌈If PduR\_<DstLoTp>CopyTxData is called with TpDataState TP\_DATACONF or if the RetryInfoType pointer is NULL, the PDU Router shall copy

been reached for the specific destination. ⌋ (SRS\_PduR\_06026, SRS\_PduR\_06124)

PduR\_<SrcLo>StartOfReception, the PDU Router module shall directly call

<DstLoTp>\_Transmit if PduRTpThreshold = 0. ⌋ ( SRS\_PduR\_06124)

(SRS\_PduR\_06026, SRS\_PduR\_06029, SRS\_PduR\_06105)

**[SWS\_PduR\_00790]** ⌈When an error is returned by <UpTp>\_StartOfReception for a multicast TP gatewaying with configured local destination, the PduR shall stop the

**[SWS\_PduR\_00791]** ⌈When <UpTp>\_StartOfReception returns BUFREQ\_OK, but the available buffer is too small to receive the whole message, the PduR shall call <UpTp>\_RxIndication with result = E\_NOT\_OK ⌋ (SRS\_PduR\_06026, SRS\_PduR\_06029,

**[SWS\_PduR\_00792]** ⌈When <UpTp>\_CopyRxData returns an error, the PduR shall

(SRS\_PduR\_06026, SRS\_PduR\_06029)

SRS\_PduR\_06029, SRS\_PduR\_06105)

**7.1.3.2.4 Gatewaying on-the-fly**

already transmitted data:

SRS\_PduR\_06105)

46 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**[SWS\_PduR\_00803]** ⌈In case of gatewaying between TPs, when one destination fails (Transmit returns E\_NOT\_OK or TpTxConfirmation is called with an error), the

**7.1.3.2.5 Common requirements**

(SRS\_PduR\_06026, SRS\_PduR\_06124)

**PDU.**

SRS\_PduR\_06124)

SRS\_PduR\_06105)

<LoTp>\_Transmit failed.

Note:

**7.1.3.2.7 Error handling**

gatewaying.

Following requirements applies to both direct gatewaying and routing-on-the-fly

**[SWS\_PduR\_00696]** ⌈If PduR\_<DstLoTp>CopyTxData is called and state is

**7.1.3.2.6 All destination transport protocol modules will confirm transmission of the I-**

PduR\_<DstLoTp>TxConfirmation, the PDU Router shall free the I-PDU buffer for this

TP\_DATACONF then the PDU Router may free the already copied data. ⌋

PduR\_<LoTp>CopyTxData or PduR\_<LoTp>CopyRxData with length zero

(PduInfoType.SduLength = 0) the PDU Router module shall return the size of the

current available buffer or the current available data respectively. ⌋ (SRS\_PduR\_06026,

Error handling for I-PDUs gatewayed using transport protocol modules is simple, the PDU Router module will not do anything and rely that the transport protocol modules

PduR\_<SrcLoTp>CopyRxData is called and the provided data cannot be stored in the buffer, then BUFREQ\_E\_NOT\_OK shall be returned and the execution of the I-

PduR\_<SrcLoTp>RxIndication, the PDU Router shall immediately stop further processing of the I-PDU.⌋ (SRS\_PduR\_06026, SRS\_PduR\_06124, SRS\_PduR\_06105)

The PDU Router shall not expect a PduR\_<SrcLoTp>RxIndication after

The PDU Router shall not expect a PduR\_<DstLoTp>TxConfirmation after

PDU gateway shall be stopped. ⌋ (SRS\_PduR\_06026, SRS\_PduR\_06124,

**[SWS\_PduR\_00689]** ⌈If the result value is not E\_OK in the

**[SWS\_PduR\_00637]** ⌈When the PDU Router module receives the

**[SWS\_PduR\_00740]** ⌈If the transport protocol module calls

destination. ⌋ (SRS\_PduR\_06026, SRS\_PduR\_06124)

handles the communication errors properly.

PduR\_<SrcLoTp>StartOfRecpetion failed.

other destinations shall continue. ⌋

**[SWS\_PduR\_00687]** ⌈If routing on-the-fly is used and

47 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

PduR\_<SrcLo/SrcLoTp>RxIndication is called and the FIFO queue is empty and no

**[SWS\_PduR\_00804]** ⌈In case of gatewaying between TPs, when all destinations fail,

the reception side shall be stopped by returning BUFREQ\_E\_NOT\_OK for the

The PduR is able to handling unknown length I-PDUs (i.e. streaming type of data) using the TP API. The definition of unknown length is indicated by TpSduLength=0.

PduR\_<SrcLoTp>StartOfReception is called with TpSduLength=0 only gateway-on-

It is possible to Gateway an I-PDU using a FIFO queued behavior from one source to

**[SWS\_PduR\_00785]** ⌈If PduRQueueDepth is configured to a value greater then 1 the Tx Pdu buffer shall have a first in – first out (FIFO) behavior. ⌋ (SRS\_PduR\_06012,

In the following chapter the term "FIFO" or "FIFO queue" is used as a synomym for

The FIFO has states and these states may change when calling various PduR API's

**[SWS\_PduR\_00307]** ⌈It shall be possible to configure a FIFO for each destination I-

**[SWS\_PduR\_00793]** ⌈If direct data provision is used with a FIFO: The PduR shall enqueue new data in the FIFO when PduR\_<SrcLo/SrcLoTp>RxIndication is called and the last transmission of the same PDU has not yet been confirmed via PduR\_<

called from different contexes. E.g. a PduR\_<SrcLo>RxIndication call could be interrupted by a PduR\_<DstLo>TxConfirmation call. Thus there is a need to protect

If a FIFO is used in case of direct data provision the destination I-PDU must be

configured to call the PduR\_<DstLo/DstLoTp>TxConfirmation, see

DstLo/DstLoTp >TxConfirmation.⌋ (SRS\_PduR\_06012, SRS\_PduR\_06032)

**[SWS\_PduR\_00665]** ⌈If direct data provision is used with a FIFO: When

multiple destination lower layer modules. FIFO queues can be used for Communication Interfaces and Transport Protocols (even with multi N-PDU

current call of CopyRxData or StartOfReception.⌋

**[SWS\_PDUR\_00823]**⌈ In a gateway situation and

**7.1.3.2.8 Handling I-PDUs with unknown length**

the-fly is supported.⌋ ()

**7.1.3.3 FIFO**

messages)

SRS\_PduR\_06032)

those concurrent calls.

the Tx I-Pdu buffer of the PduR.

PduRTransmissionConfirmation.

PDU⌋ (SRS\_PduR\_06012, SRS\_PduR\_06032)

48 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

confirmation is outstanding for the same PDU, <DstLo/DstLoTp>\_Transmit shall be

**[SWS\_PduR\_00786]** ⌈When PduR\_<SrcLo/SrcLo>RxIndication is called and the FIFO queue is empty in case of trigger transmit data provision the received I-PDU

**[SWS\_PduR\_00787]** ⌈When PduR\_<SrcLo/SrcLoTp>RxIndication is called and the FIFO queue is not empty then the received I-PDU shall be copied as latest entry. ⌋

**[SWS\_PduR\_00667]** ⌈When PduR\_<DstLo/DstLoTp>TxConfirmation is called and

<DstLo/DstLoTp>\_Transmit shall be called with the oldest I-PDU of the FIFO. The transmitted I-PDU shall be removed afterwards. ⌋ (SRS\_PduR\_06012, SRS\_PduR\_06032)

**[SWS\_PduR\_00666]** ⌈ When PduR\_<DstLo>TriggerTransmit is called and will return E\_OK according to SWS\_PduR\_00819, the oldest FIFO entry shall be copied and then removed. If afterwards the FIFO queue is not empty <DstLo>\_Transmit shall be

Note: In case of the destination module is FrIf the FrIfCounterLimit of the Pdu needs to be configured > 1 because the new transmit will be called before the counter is decremented. For LinIf there is no such a constraint, however FIFO queue routing to

called with the oldest I-PDU of the FIFO. ⌋ (SRS\_PduR\_06012, SRS\_PduR\_06032)

**[SWS\_PDUR\_00830]** ⌈ When PduR\_<SrcLoTp>StartOfReception and FIFO is enabled, the PduR shall reserve enough buffers from PduRTxBuffer (for each

**[SWS\_PDUR\_00831]** ⌈ The PduR shall start transmission on destination Transport Protocol when either PduRTpThreshold or complete (PduR\_<DstLoTp>RxIndication

**[SWS\_PDUR\_00832]** ⌈ If another PduR\_<SrcLoTp>StartOfReception for same

**[SWS\_PDUR\_00833]** ⌈ When PduR\_<DstLoTp>TxConfirmation is received from destination transport protocol module, the PduR shall start transmission of next I-

routing path(s) is called, then PduR shall store the I-PDU in a FIFO.⌋ ()

the FIFO queue is not empty in case of direct data provision

shall be copied to the FIFO and <DstLo/DstLoTp >\_Transmit shall be called. ⌋

(SRS\_PduR\_06012, SRS\_PduR\_06032)

(SRS\_PduR\_06012, SRS\_PduR\_06032)

**7.1.3.3.1 Communication Interface**

sporadic frames is not supported.

**7.1.3.3.2 Transport Protocol**

destination in case of 1:n).⌋ ()

is called) I-PDU is received.⌋ ()

PDU if FIFO is not empty.⌋ ()

called directly. The FIFO stays empty. ⌋ (SRS\_PduR\_06012, SRS\_PduR\_06032)

49 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**[SWS\_PDUR\_00834]** ⌈ It shall be allowed to use routing-on-thefly on gatewaying. If FIFO queue is empty then PduR can call <DstLoTp>\_Transmit each time when the

**[SWS\_PDUR\_00835]** ⌈ If FIFO queue is already containing at least one entry the received message shall be stored in the FIFO, and <DstLoTp>\_Transmit shall be called as soon as this FIFO queue entry is due for transmission (i.e. when this

Note: The effect of Gateway-on-the-fly using FIFO is that it will be a faster way to gateway the TP messages. Obviously if the FIFO is not empty then the received message the message must be stored and not to be forwarded to the desintation TP.

**[SWS\_PduR\_00788]** ⌈If <DstLo>\_Transmit(), called with an I-PDU from the FIFO buffer, returns E\_NOT\_OK the I-PDU shall be removed from the FIFO and the next

FIFO entry shall be transmitted, if available. ⌋ (SRS\_PduR\_06012, SRS\_PduR\_06105)

to the DET module.⌋ ( SRS\_PduR\_06012, SRS\_PduR\_06105)

the other destinations shall continue.⌋ ()

[**SWS\_PDUR\_00807**]⌈ When <DstLo>\_Transmit() returns E\_NOT\_OK for a routing path using a FIFO, the PDU Router shall report PDUR\_E\_PDU\_INSTANCES\_LOST

[**SWS\_PduR\_00806**]⌈ When one destination fails (Transmit returns E\_NOT\_OK),

**[SWS\_PduR\_00255]** ⌈If the FIFO is full and a new PduR\_<SrcLo>RxIndication is

PduRDestPduDataProvision is configured to PDUR\_TRIGGERTRANSMIT the new I-Pdu will be always copied within the next PduR\_<Lo>TriggerTransmit call. That is a

called, the FIFO shall be flushed⌋ (SRS\_PduR\_06012, SRS\_PduR\_06032) Note: That means in case of PduRQueueDepth is configured to 1 and the

**[SWS\_PduR\_00670]** ⌈If the FIFO is flushed the PDU Router shall report

PDUR\_E\_PDU\_INSTANCES\_LOST to the DET module. ⌋ (SRS\_PduR\_06012,

**[SWS\_PduR\_00669]** ⌈If the FIFO is flushed the new I-PDU delivered by the

The new I-PDU that causes the FIFO flush will be served and not discarded.

PduR\_<SrcLo>RxIndication shall be handled as if the FIFO is empty. ⌋

PduRTpThreshold is reached.⌋ ()

message is first ion the FIFO).⌋ ()

**7.1.3.3.3 Error handling**

"Last is best" behaviour.

SRS\_PduR\_06032, SRS\_PduR\_06106)

(SRS\_PduR\_06012, SRS\_PduR\_06032)

50 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<span id="page-49-0"></span>**7.2 Cancel transmission**

multiple destination modules (multicast).

according to the routing path.

PduRCancelTransmit configuration parameter.

action. ⌋ (SRS\_PduR\_06122, SRS\_PduR\_06120)

**[SWS\_PduR\_00721]** ⌈Communication interface module

**[SWS\_PduR\_00723]** ⌈ Communication interface module

PduR\_<Up>CancelTransmit is called:

(SRS\_PduR\_06122, SRS\_PduR\_06030)

**[SWS\_PduR\_00722]** ⌈ Transport protocol module

**[SWS\_PduR\_00724]** ⌈ Transport protocol module

(SRS\_PduR\_06122)

(SRS\_PduR\_06122)

An upper layer module may request cancellation of an I-PDU (transported by communication interface module or transport protocol module). The PDU Router module will forward the request to either one destination module (singlecast) or

and to cancel transport protocol I-PDUs in the case of forwarding.

The PduR\_<Up>CancelTransmit is used to cancel communication interface I-PDU

The cancel transmission is optional and enabled in the configuration per module, see

In case of forwarding, an upper layer module requests cancellation of an I-PDU, and

In case of gatewaying, Cancel transmission can be used by the gateway-part of the PduR to optimize resource handling (i.e. if the destination is not available anymore).

**[SWS\_PduR\_00710]** ⌈If the routing path for the requested I-PDU is disabled, then PduR\_<Up>CancelTransmit shall return E\_NOT\_OK directly without any further

Following requirements describes the behavior in the PDU Router module when the

PduR\_<Up>CancelTransmit and Single Destination. The PDU Router module shall

PduR\_<Up>CancelTransmit and Multiple destinations. The PDU Router module shall

PduR\_<Up>CancelTransmit and Single Destinmation. The PDU Router module shall

call the <Lo>\_CancelTransmit for the destination module of the I-PDU. ⌋

call the <Lo>\_CancelTransmit for each destination module of the I-PDU. ⌋

call the <LoTp>\_CancelTransmit for the destination module of the I-PDU. ⌋

the PDU router will forward the request to one or more destination modules

51 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

PduR\_<Up>CancelTransmit and Multiple Destinations. The PDU Router module shall call the <LoTp>\_CancelTransmit for each destination module of the I-PDU. ⌋

Following requirements describes the behavior in the PDU Router module when the

**[SWS\_PduR\_00700]** ⌈For a Single Destination the PDU Router module shall return

**[SWS\_PduR\_00701]** ⌈For Multi Destination, E\_OK shall be returned to the calling upper layer if all destination modules return E\_OK. Otherwise, E\_NOT\_OK shall be

return value of <Lo>\_CancelTransmit or <LoTp>\_CancelTransmit is received:

same return value to the calling upper layer module. ⌋ (SRS\_PduR\_06122,

returned. ⌋ (SRS\_PduR\_06029, SRS\_PduR\_06030, SRS\_PduR\_06125,

An upper layer module may request cancellation of an I-PDU transported on

layer module as return value of PduR\_<Up>CancelReceive.

received I-PDU for which the reception shall be canceled.

the PDU Router module shall be able to identify this I-PDU correctly. ⌋

protocol module of the I-PDU. ⌋ (SRS\_PduR\_06026, SRS\_PduR\_06122)

transport protocol module(s). The PDU router module will get a request through the PduR\_<Up>CancelReceive. The confirmation of the cancellation request is made through the return value of <LoTp>\_CancelReceive that is forwarded to the upper

**[SWS\_PduR\_00726]** ⌈If the routing path for the requested I-PDUs is disabled, then PduR\_<Up>CancelReceive shall return E\_NOT\_OK directly without any further

The flow of the I-PDU id on the receiving side is from lower to upper modules. Here the flow is from upper to lower modules, since the id belongs to an already (partially)

**[SWS\_PduR\_00736]** ⌈The I-PDU id provided in the call is Rx I-PDU ID and therefore

**[SWS\_PduR\_00727]** ⌈When the PduR\_<Up>CancelReceive is called the PDU Router module shall call the <LoTp>\_CancelReceive for the destination transport

**[SWS\_PduR\_00732]** ⌈The return value of the <LoTp>\_CancelReceive shall be

forwarded to the upper layer module. ⌋ (SRS\_PduR\_06122, SRS\_PduR\_06105)

(SRS\_PduR\_06122, SRS\_PduR\_06029)

SRS\_PduR\_06122, SRS\_PduR\_06104)

action. ⌋ (SRS\_PduR\_06122, SRS\_PduR\_06120)

<span id="page-50-0"></span>**7.3 Cancel reception**

SRS\_PduR\_06104)

(SRS\_PduR\_06122)

52 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**[SWS\_PduR\_00325]** ⌈The PDU Router module shall be in the state PDUR\_UNINIT after power up the PDU Router module (i.e. before calling the PduR\_Init function). ⌋

<span id="page-51-0"></span>**7.4 Zero Cost Operation**

Compile.

(SRS\_PduR\_06020)

(SRS\_BSW\_00406)

(SRS\_BSW\_00406)

<span id="page-51-1"></span>**7.5 State Management**

PDUR module. ⌋ (SRS\_BSW\_00406)

function PduR\_Init. ⌋ (SRS\_BSW\_00406)

Zero cost operation is an optimization that may be done where source and

For example an ECU with a COM module and a single CAN bus, the

PduR Module. The PDU Router becomes a macro layer.

destination modules are single and in source code (one of the modules must be in source code otherwise the PDU Router must create glue-code for the function call).

PduR\_ComTransmit may directly call the CanIf\_Transmit without any logic inside the

This optimization is only possible where routing paths are of configuration class Pre-

**[SWS\_PduR\_00287]** ⌈If PduRZeroCostOperation is set to true and all routing paths are of configuration class Pre-Compile; modules directly above or below the PDU

Router may directly call each other without using PduR module functions. ⌋

configuration generator shall report an error. ⌋ (SRS\_PduR\_06020)

The state machine of the PDU Router module is depicted in [Figure 4.](#page-52-1)

**[SWS\_PduR\_00644]** ⌈Only one instance of the state machine shall exist in the

**[SWS\_PduR\_00324]** ⌈The PDU Router module shall consist of two states,

**[SWS\_PduR\_00326]** ⌈The PDU Router module shall change to the state PDUR\_ONLINE when the PDU Router has successfully been initialized via the

PDUR\_UNINIT and PDUR\_ONLINE, as defined in PduR\_StateType. ⌋

**[SWS\_PduR\_00619]** ⌈If PduRZeroCostOperation is set to true and at least one routing path is not of configuration class Pre-Compile; the PDU Router module

**PDUR\_UNINIT**

PduR\_Init(ConfigPtr) without error

**PDUR\_ONLINE**

53 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**stm PduR State Machine**

Powerup

(PDUR\_ONLINE). ⌋ (SRS\_BSW\_00406, SRS\_PduR\_06001)

PduR\_Init function. ⌋ (SRS\_BSW\_00406)

<span id="page-52-0"></span>**7.6 Routing path groups**

(SRS\_PduR\_06120)

routing path can multicast an I-PDU to several busses.

(SRS\_PduR\_06120, SRS\_PduR\_06029, SRS\_PduR\_06030)

immediate

**Figure 4: PDU Router states**

**[SWS\_PduR\_00330]** ⌈The PDU Router module shall perform no routing when it is in

<span id="page-52-1"></span>**[SWS\_PduR\_00328]** ⌈The PDU Router module shall perform routing of PDUs according to the PDU Router routing tables only when it is in the online state

the uninitialized state (PDUR\_UNINIT). ⌋ (SRS\_BSW\_00406, SRS\_PduR\_06001)

value to the PDU transmit buffers. ⌋ (SRS\_BSW\_00406, SRS\_PduR\_06001)

**[SWS\_PduR\_00645]** ⌈The PDU Router module shall release all buffers in the

**[SWS\_PduR\_00308]** ⌈The function PduR\_Init shall initialize all configured default

A routing path group is a group of I-PDUs that can be disabled and enabled during runtime. The group contains the destination I-PDUs and not the routing path itself. The reason is that it is desirable to enable or disable I-PDUs for a specific bus. And a

Enabling and disabling of routing path groups is typically used by the BswM module.

**[SWS\_PduR\_00717]** ⌈If the I-PDU ID used in an API is disabled in all destination

**[SWS\_PduR\_00715]** ⌈Enabling of I-PDU routing path groups shall be immediate⌋

modules E\_NOT\_OK (if possible) shall be returned with no further action. ⌋

54 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

A CDD can require both a communication interface API or a transport protocol API, depending on the configuration parameters PduRCommunicationInterface and PduRTransportProtocol of the PduRBswModules configuration. The API functions provided by the PduR for the CDD interaction contain the CDD's service prefix as specified by the apiServicePrefix configuration parameter, see [SWS\\_PduR\\_00504.](#page-54-1)

Example: A subsequent call to PduR\_<Up>Transmit shall serve this I-PDU directly.

PduR\_DisableRouting) the PduR shall directly return for following functions for this

If the function has a Std\_ReturnType, it shall return E\_NOT\_OK. If function has a

**[SWS\_PDUR\_00810]**⌈ When a routing path associated with a single buffer

value shall be retained.⌋ ( SRS\_PduR\_06120, SRS\_PduR\_06032,

**[SWS\_PduR\_00663]** ⌈When a routing path associated with a FIFO

enabled.⌋ (SRS\_PduR\_06120, SRS\_PduR\_06032, SRS\_PduR\_06124)

(PduRQueueDepth == 1) is stopped, the according buffer shall be set to the default value if PduR\_DisableRouting is called with initialize set to true, otherwise the current

(PduRQueueDepth > 1) is stopped, the according FIFO shall be flushed, and the PduR shall report PDUR\_E\_PDU\_INSTANCES\_LOST to the DET if DET reporting is

Example: If a gateway operation is made and the PDU Router module has buffered an I-PDU and is waiting for the destination communication module to call trigger transmit, the buffer is cleared and the buffer not available is returned to the

Besides the AUTOSAR Com and Dcm modules, Complex Drivers (CDD) are also

Whether a CDD is an upper layer or a lower layer module for the PduR is configurable via the PduRUpperModule or PduRLowerModule configuration

**[SWS\_PDUR\_00805]**⌈ If a routing path group is disabled (by the call

BufReq\_ReturnType, it shall return BUFREQ\_E\_NOT\_OK.⌋ ()

Note: This does not affect PduR\_<User:LoTp>RxIndication

routing path group:

SRS\_PduR\_06124)

 PduR\_<User:Up>Transmit PduR\_<User:Lo>RxIndication PduR\_<User:Lo>TriggerTransmit PduR\_<User:LoTp>StartOfReception PduR\_<User:LoTp>CopyRxData PduR\_<User:LoTp>CopyTxData

<span id="page-53-0"></span>destination communication interface.

**7.7 Complex Driver Interaction**

possible as upper or lower layer modules for the PduR.

parameters of the PduRBswModules configuration.

55 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

The PduR provides the unique transmit function PduR\_<Cdd>Transmit for each upper layer CDD. When a callout function of the PduR is invoked from a lower layer module for a Pdu that is transmitted or received by an upper layer CDD, the PduR

For a lower layer CDD that requires a communication interface API, the PduR

PduR\_<Cdd>RxIndication and – if configured – PduR\_<Cdd>TxConfirmation and

For a lower layer CDD that requires a transport protocol API, the PduR provides a

PduR\_<Cdd>StartOfReception and PduR\_<Cdd>TxConfirmation, see Section [8.3.4.](#page-64-0)

When an API function of the PduR is invoked from an upper layer module for a Pdu

To determine if a Pdu is transmitted or received by a CDD, the PduR has to examine

 If the source Pdu of a routing path references a Pdu in the Pdu list that is also referenced by an upper layer CDD, the Pdu is transmitted by the CDD. If the destination Pdu of a routing path references a Pdu in the Pdu list that is also referenced by an upper layer CDD, the Pdu is received by the CDD. If the source Pdu of a routing path references a Pdu in the Pdu list that is also

referenced by a lower layer CDD, the Pdu is received from the CDD. If the destination Pdu of a routing path references a Pdu in the Pdu list that is also referenced by a lower layer CDD, the Pdu is transmitted via the CDD.

<span id="page-54-1"></span>**[SWS\_PduR\_00504]** ⌈ The PduR shall use the apiServicePrefix attribute of the CDD's vendor specific module definition (EcucModuleDef element) to replace the <Lo>, <Up>, and <LoTp> tags of the GenericComServices APIs (see Section 12). The CDD's vendor specific module definition can be indirectly accessed via the

of the concrete configuration of the CDD (i.e., EcucModuleConfigurationValues

For details refer to the chapter 7.2 "Error classification" in *SWS\_BSWGeneral.*

element) which references the CDD's vendor specific module definition

<span id="page-54-0"></span>(EcucModuleDef element). ⌋ (SRS\_BSW\_00310)

Note that the PduR does not report production errors.

**7.8 Error classification**

configuration parameter PduRBswModuleRef which references the top-level element

unique set of transport protocol API functions PduR\_<Cdd>CopyRxData,

that is transmitted or received by a lower layer CDD, the PduR invokes the

invokes the corresponding target function of the CDD.

PduR\_<Cdd>TriggerTransmit, see Section [8.3.3.](#page-63-0)

corresponding target function of the CDD.

PduR\_<Cdd>CopyTxData, PduR\_<Cdd>RxIndication,

the origin of the references to the Pdu list in the EcuC module:

provides a unique set of communication interface API functions

PDUR\_E\_UNINIT 0x01

PDUR\_E\_TP\_TX\_REQ\_REJECTED 0x03

PDUR\_E\_PDU\_INSTANCES\_LOST 0x0a

PDUR\_E\_ROUTING\_PATH\_GROUP\_

ID\_INVALID

*[hex]*

0x08

*[hex]*

56 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**[SWS\_PDUR\_00824]**⌈ When the PduR detects a development, runtime, or transient error, it shall use the module Id of the calling module as instance Id when calling the

**[SWS\_PduR\_00119]** ⌈If the PDU Router module has not been initialized (state PDUR\_UNINIT), all functions except PduR\_Init and PduR\_GetVersionInfo shall

report the error PDUR\_E\_UNINIT via the DET when called, when

PduRDevErrorDetect is enabled. ⌋ (SRS\_BSW\_00406)

**[SWS\_PduR\_00100]** ⌈The following Development Errors and exceptions shall be

*Type or error Related error code Value* 

Invalid configuration pointer PDUR\_E\_INIT\_FAILED 0x00

Invalid PDU identifier PDUR\_E\_PDU\_ID\_INVALID 0x02

Null pointer has been passed as an argument PDUR\_E\_PARAM\_POINTER 0x09

*Type of error Related error code Value* 

detectable by the PDU Router module depending on its build version

<span id="page-55-0"></span>**7.8.1 Development Errors**

(development/production mode):

API service used without module initialization or PduR\_Init called in any state other than PDUR\_UNINIT

If the routing table is invalid that is given to the PduR\_EnableRouting or PduR\_DisableRouting

<span id="page-55-1"></span>⌋ (SRS\_BSW\_00337, SRS\_BSW\_00323, SRS\_BSW\_00452)

**[SWS\_PDUR\_00816]**⌈ Runtime Error Types

TP module rejects a transmit request for a valid PDU

Loss of a PDU instance (buffer overrun in gateway

functions

identifier

operation)

<span id="page-55-2"></span>⌋ ()

7.8.1 Runtime Errors

7.8.2 Transient Faults

**7.8.3** Production Errors

<span id="page-55-3"></span>There are no Transient faults.

<span id="page-55-4"></span>There are no production errors.

**7.9 Error detection** 

Default Error Tracer module.⌋ ()

57 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

The standardized module ID is found in the List of Basic Software Modules document

**[SWS\_PduR\_00221]** ⌈If development error detection is enabled, a PDU identifier is not within the specified range, and the PDU identifier is configured to be used by the

PDUR\_E\_PDU\_ID\_INVALID to the DET module, when PduRDevErrorDetect is

For details refer to the chapter 7.1.17 "Debugging support" in *SWS\_BSWGeneral.*

PDU Router module, the PDU Router module shall report the error

<span id="page-56-0"></span>[\[9\].](#page-16-8) The parameter PduRBswModuleRef identifies the module used. With this information the moduleID can be retrieved in the BswModuleDescription.moduleId

**7.10 API parameter checking** 

enabled. ⌋ (SRS\_PduR\_06103, SRS\_BSW\_00323)

<span id="page-56-1"></span>**7.11 Debugging**

Note:

58 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

Post-build selectable, where more than one configuration is located in the

Post-build loadable, where one configuration is located in the ECU. This

Basically there is no restriction to mix both selectable and loadable. Typically the post-build loadable is located in its own flash sector where it can be reprogrammed

ECU, and one is selected at init of the PDU Router module

configuration may be reprogrammed after compile-time

<span id="page-57-0"></span>**8 API specification**

<span id="page-57-1"></span>**8.1 Imported types**

*Module Imported Type* ComStack\_Types BufReq\_ReturnType

Std\_Types Std\_ReturnType

**8.2 Type definitions**

<span id="page-57-3"></span>**8.2.1 PduR\_PBConfigType**

**[SWS\_PduR\_00743]** ⌈

*Type:* Structure

PduIdType PduInfoType PduLengthType RetryInfoType TPParameterType

Std\_VersionInfoType

**[SWS\_PduR\_00333]** ⌈

<span id="page-57-2"></span>⌋ (SRS\_BSW\_00301)

PduR\_Types.h:

The following paragraphs specify the API of the PDU Router module.

In this chapter all types included from the following files are listed:

The following PDU Router types are specified and shall be defined in

The post-build-time configuration fulfills two functionalities:

*Range:* -- implementation specific

without affecting other modules/applications.

*Name:* PduR\_PBConfigType

59 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

PDUR\_ONLINE -- PDU Router initialized successfully

*Description:* Data structure containing post-build-time configuration data of the PDU Router. ⌋ (SRS\_BSW\_00400, SRS\_BSW\_00438, SRS\_BSW\_00404, SRS\_BSW\_00305) **[SWS\_PduR\_00241]** ⌈The type PduR\_PBConfigType is an external data structure containing post-build-time configuration data of the PDU Router module which shall be implemented in PduR\_PBcfg.c (see chapter [5.1.1](#page-19-2) and [10.2\)](#page-92-0). ⌋ (SRS\_BSW\_00438,

*Description:* Identification of the post-build configuration currently used for routing I-PDUs. An

ECU may contain several configurations (post-build selectable), each have unique

SRS\_BSW\_00404)

<span id="page-58-0"></span>**8.2.2 PduR\_PBConfigIdType**

*Name:* PduR\_PBConfigIdType

Id.

**8.2.3 PduR\_RoutingPathGroupIdType**

*Name:* PduR\_RoutingPathGroupIdType

*Range:* PDUR\_UNINIT -- PDU Router not initialised

⌋ (SRS\_BSW\_00305, SRS\_BSW\_00335, SRS\_BSW\_00406)

*Description:* Identification of a Routing Table ⌋ (SRS\_BSW\_00305, SRS\_PduR\_06120)

**[SWS\_PduR\_00771]** ⌈

**[SWS\_PduR\_00654]** ⌈

*Type:* uint16

<span id="page-58-2"></span>**8.2.4 PduR\_StateType**

**[SWS\_PduR\_00742]** ⌈

*Name:* PduR\_StateType *Type:* Enumeration

*Description:* States of the PDU Router

bus.

*Type:* uint16

This type is returned by the [PduR\\_GetConfigurationId](#page-59-2) API.

<span id="page-58-1"></span>⌋ (SRS\_BSW\_00405, SRS\_BSW\_00305, SRS\_PduR\_06097)

The routing path group ID is used for identifying a specific group of routing

Therefore a routing path group separates 1:n routing paths into 1:1 paths.

path destinations. The reason is that the destinations of a 1:n routing path typically belong to more than one bus, and it shall be possible to enable/disable routing per

60 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Parameters (out):* versionInfo Pointer to where to store the version information of this module.

<span id="page-59-0"></span>**8.3 Function definitions**

*Syntax:* void PduR\_Init(

)

None

*Description:* Initializes the PDU Router

**8.3.1.2 PduR\_GetVersionInfo**

*Service name:* PduR\_GetVersionInfo

)

None

<span id="page-59-2"></span>**8.3.1.3 PduR\_GetConfigurationId**

*Description:* Returns the version information of this module. ⌋ (SRS\_BSW\_00407, SRS\_BSW\_00411, SRS\_BSW\_00310)

*Syntax:* void PduR\_GetVersionInfo(

**[SWS\_PduR\_00338]** ⌈

*Service ID[hex]:* 0xf1

*Return value:* None

**[SWS\_PduR\_00341]** ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.1.1 PduR\_Init [SWS\_PduR\_00334]** ⌈ *Service name:* PduR\_Init

*Service ID[hex]:* 0xf0

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-59-1"></span>**8.3.1 General functions provided by the PDU Router**

*Parameters (in):* ConfigPtr Pointer to post build configuration

const PduR\_PBConfigType\* ConfigPtr

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00310) Integration note: To avoid problems calling the PDU Router module uninitialized it is

**[SWS\_PduR\_00709]** ⌈After initialization all I-PDU routing groups shall be enabled

important that the PDU Router module is initialized before interfaced modules.

Note: NULL pointer checking is specified within document SWS\_BSWGeneral.

Std\_VersionInfoType\* versionInfo

according enable at start configuration parameter. ⌋ (SRS\_PduR\_06120)

61 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Service name:* PduR\_GetConfigurationId

None

)

*Service ID[hex]:* 0xf2

*Parameters (out):* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.1.4 PduR\_EnableRouting**

*Service name:* PduR\_EnableRouting

)

None

*Description:* Enables a routing path group.

(SRS\_PduR\_06120, SRS\_BSW\_00323)

**8.3.1.5 PduR\_DisableRouting**

*Service name:* PduR\_DisableRouting

)

*Syntax:* void PduR\_DisableRouting(

**[SWS\_PduR\_00617]** ⌈

*Syntax:* void PduR\_EnableRouting(

**[SWS\_PduR\_00615]** ⌈

*Service ID[hex]:* 0xf3

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

SRS\_BSW\_00323)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

void

*Syntax:* PduR\_PBConfigIdType PduR\_GetConfigurationId(

*Return value:* PduR\_PBConfigIdType Identifier of the post-build time configuration

⌋ (SRS\_PduR\_06097, SRS\_BSW\_00310) **[SWS\_PduR\_00280]** ⌈The function PduR\_GetConfigurationId shall return the unique identifier of the post-build time

PduR\_RoutingPathGroupIdType id

*Parameters (in):* id Identification of the routing path group. Routing path groups are defined in the

⌋ (SRS\_PduR\_06120, SRS\_BSW\_00310) **[SWS\_PduR\_00647]** ⌈If the routing path group id does not exist, then the PDU Router module shall return with no action. ⌋

**[SWS\_PduR\_00648]** ⌈If the routing path group id does not exist and the PduRDevErrorDetect is enabled, the PDU Router module shall report PDUR\_E\_ROUTING\_PATH\_GROUP\_ID\_INVALID. ⌋ (SRS\_PduR\_06120,

PduR\_RoutingPathGroupIdType id,

boolean initialize

configuration of the PDU Router module. ⌋ (SRS\_PduR\_06097)

PDU router configuration.

*Description:* Returns the unique identifier of the post-build time configuration of the PDU Router

id Identification of the routing path group. Routing path groups are defined in

the PDU router configuration.

**[SWS\_PduR\_00649]** ⌈If the routing path table id does not exist and the PduRDevErrorDetect is enabled, the PDU Router module shall report PDUR\_E\_ROUTING\_PATH\_GROUP\_ID\_INVALID. ⌋ (SRS\_PduR\_06120,

**8.3.2 Configurable interfaces definitions for interaction with upper layer** 

Since the API description now has a generic approach, the service ids of the upper layer API functions are generic as well. To differ between several upper layers, the PduR uses the module ids of the upper layer modules as the instance id argument in

initialize true: initialize single buffers to the default value false: retain current value of single buffers

⌋ (SRS\_PduR\_06120, SRS\_BSW\_00310) **[SWS\_PduR\_00716]** ⌈If the routing path group id does not exist, then the PDU Router module shall return with no action. ⌋

62 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

*Service ID[hex]:* 0xf4

*Parameters (out):* None *Return value:* None

*Parameters (in):*

<span id="page-61-0"></span>SRS\_BSW\_00323)

the Det call

*Parameters (inout):*

**module**

**[SWS\_PduR\_00406]** ⌈

*Service ID[hex]:* 0x49

*Parameters (out):* None

*Sync/Async:* Synchronous

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

*Description:* Disables a routing path group.

(SRS\_PduR\_06120, SRS\_BSW\_00323)

**8.3.2.1 PduR\_<User:Up>Transmit**

)

None

*Description:* Requests transmission of a PDU.

*Service name:* PduR\_<User:Up>Transmit

*Syntax:* Std\_ReturnType PduR\_<User:Up>Transmit( PduIdType TxPduId,

const PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

*Return value:* Std\_ReturnType E\_OK: Transmit request has been accepted.

*Parameters (in):* TxPduId Identifier of the PDU to be transmitted

63 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

⌋ (SRS\_PduR\_06012, SRS\_PduR\_06026, SRS\_PduR\_06114, SRS\_PduR\_06115,

*Syntax:* Std\_ReturnType PduR\_<User:Up>CancelTransmit(

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in):* TxPduId Identification of the PDU to be cancelled.

module.

TPParameterType parameter,

Std\_ReturnType E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

id Identification of the PDU which the parameter change shall affect.

E\_NOT\_OK: The parameter change was rejected.

destination module.

*Description:* Requests cancellation of an ongoing transmission of a PDU in a lower layer

⌋ (SRS\_PduR\_06122, SRS\_PduR\_06114, SRS\_PduR\_06115, SRS\_PduR\_06116,

*Syntax:* Std\_ReturnType PduR\_<User:Up>ChangeParameter(obsolete)(

parameter ID of the parameter that shall be changed.

value The new value of the parameter.

*Return value:* Std\_ReturnType E\_OK: The parameter was changed successfully.

*Syntax:* Std\_ReturnType PduR\_<User:Up>CancelReceive(

PduIdType RxPduId

*Description:* Request to change a specific transport protocol parameter (e.g. block size).

⌋ (SRS\_PduR\_06026, SRS\_PduR\_06114, SRS\_PduR\_06115, SRS\_PduR\_06116,

PduIdType TxPduId

communication module.

**8.3.2.3 PduR\_<User:Up>ChangeParameter (obsolete)**

*Service name:* PduR\_<User:Up>ChangeParameter(obsolete)

PduIdType id,

uint16 value

)

None

**Tags:**

**8.3.2.4 PduR\_<User:Up>CancelReceive**

)

*Service name:* PduR\_<User:Up>CancelReceive

atp.Status=obsolete

SRS\_PduR\_06116, SRS\_BSW\_00310)

)

None

**[SWS\_PduR\_00769]** ⌈

*Service ID[hex]:* 0x4a

*Parameters (out):* None

SRS\_BSW\_00310)

**[SWS\_PduR\_00482]** ⌈

*Service ID[hex]:* 0x4b

*Parameters (out):* None

SRS\_BSW\_00310)

**[SWS\_PduR\_00767]** ⌈

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous

**8.3.2.2 PduR\_<User:Up>CancelTransmit**

*Service name:* PduR\_<User:Up>CancelTransmit

64 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Description:* Indication of a received PDU from a lower layer communication interface module. ⌋ (SRS\_PduR\_06012, SRS\_PduR\_06116, SRS\_PduR\_06117, SRS\_PduR\_06123,

*Service ID[hex]:* 0x4c

*Parameters (out):* None

<span id="page-63-0"></span>SRS\_BSW\_00310)

*Parameters (inout):*

*Return value:*

the Det call.

**[SWS\_PduR\_00362]** ⌈

*Service ID[hex]:* 0x42

*Parameters (out):* None *Return value:* None

SRS\_BSW\_00310)

**[SWS\_PduR\_00365]** ⌈

*Service ID[hex]:* 0x40

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

protocol module.

**interface module interaction**

**8.3.3.1 PduR\_<User:Lo>RxIndication**

)

None

**8.3.3.2 PduR\_<User:Lo>TxConfirmation**

)

*Service name:* PduR\_<User:Lo>TxConfirmation

*Syntax:* void PduR\_<User:Lo>TxConfirmation( PduIdType TxPduId, Std\_ReturnType result

*Service name:* PduR\_<User:Lo>RxIndication

*Syntax:* void PduR\_<User:Lo>RxIndication( PduIdType RxPduId,

*Parameters (in):* RxPduId Identification of the PDU to be cancelled.

module.

Std\_ReturnType E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

destination module.

*Description:* Requests cancellation of an ongoing reception of a PDU in a lower layer transport

⌋ (SRS\_PduR\_06026, SRS\_PduR\_06114, SRS\_PduR\_06115, SRS\_PduR\_06116,

Since the API description now has a generic approach, the service ids of the lower layer API functions are generic as well. To differ between several lower layers, the PduR uses the module ids of the lower layer modules as the instance id argument in

**8.3.3 Configurable interfaces definitions for lower layer communication** 

const PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer to a

buffer (SduDataPtr) containing the PDU, and the MetaData related to

RxPduId ID of the received PDU.

this PDU.

65 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Sync/Async:* Synchronous

None

**8.3.3.3 PduR\_<User:Lo>TriggerTransmit**

)

<span id="page-64-0"></span>SRS\_PduR\_06123, SRS\_BSW\_00310)

**module interaction**

instance id argument in the Det call.

**[SWS\_PduR\_00512]** ⌈

**8.3.4.1 PduR\_<User:LoTp>CopyRxData**

*Service name:* PduR\_<User:Lo>TriggerTransmit

*Parameters (in):*

*Parameters (out):* None *Return value:* None

SRS\_BSW\_00310)

**[SWS\_PduR\_00369]** ⌈

*Service ID[hex]:* 0x41

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous

*Parameters (inout):*

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU, or the failure to transmit a PDU.

*Syntax:* Std\_ReturnType PduR\_<User:Lo>TriggerTransmit(

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in):* TxPduId ID of the SDU that is requested to be transmitted.

data.

data in SduLength.

number of copied bytes.

*Description:* Within this API, the upper layer module (called module) shall check whether the

If not, it returns E\_NOT\_OK without changing PduInfoPtr. ⌋ (SRS\_PduR\_06012, SRS\_PduR\_06032, SRS\_PduR\_06116, SRS\_PduR\_06117,

**8.3.4 Configurable interfaces definitions for lower layer transport protocol** 

Since the API description now has a generic approach, the service ids of the lower layer transport protocol API functions are generic as well. To differ between several

lower layers, the PduR uses the module ids of the lower layer modules as the

 PduIdType TxPduId, PduInfoType\* PduInfoPtr

result E\_OK: The PDU was transmitted.

TxPduId ID of the PDU that has been transmitted.

*Description:* The lower layer communication interface module confirms the transmission of a

⌋ (SRS\_PduR\_06012, SRS\_PduR\_06116, SRS\_PduR\_06117, SRS\_PduR\_06123,

E\_NOT\_OK: Transmission of the PDU failed.

PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

66 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Description:* Called after an I-PDU has been received via the TP API, the result indicates

whether the transmission was successful or not.

*Syntax:* BufReq\_ReturnType PduR\_<User:LoTp>StartOfReception(

 const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

*Service name:* PduR\_<User:LoTp>CopyRxData

)

None

to the upper layer.

⌋ (SRS\_PduR\_06026, SRS\_PduR\_06121, SRS\_BSW\_00310)

Std\_ReturnType result

*Syntax:* void PduR\_<User:LoTp>RxIndication( PduIdType id,

*Parameters (in):* id Identification of the received I-PDU.

result Result of the reception.

⌋ (SRS\_PduR\_06026, SRS\_PduR\_06121, SRS\_BSW\_00310)

bufferSizePtr.

**8.3.4.2 PduR\_<User:LoTp>RxIndication**

)

None

)

**8.3.4.3 PduR\_<User:LoTp>StartOfReception**

*Service name:* PduR\_<User:LoTp>StartOfReception

PduIdType id,

*Service name:* PduR\_<User:LoTp>RxIndication

*Service ID[hex]:* 0x44

*Parameters (in):*

*Parameters (inout):*

*Return value:*

**[SWS\_PduR\_00375]** ⌈

*Service ID[hex]:* 0x45

*Parameters (out):* None *Return value:* None

**[SWS\_PduR\_00507]** ⌈

*Service ID[hex]:* 0x46

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

PduIdType id,

*Syntax:* BufReq\_ReturnType PduR\_<User:LoTp>CopyRxData(

 const PduInfoType\* info, PduLengthType\* bufferSizePtr

id Identification of the received I-PDU.

*Parameters (out):* bufferSizePtr Available receive buffer after data has been copied.

BufReq\_ReturnTypeBUFREQ\_OK: Data copied successfully

Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by

error occurred. *Description:* This function is called to provide the received data of an I-PDU segment (N-PDU)

info Provides the source buffer (SduDataPtr) and the number of bytes to be copied (SduLength).

SduDataPtr may be a NULL\_PTR.

An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the

BUFREQ\_E\_NOT\_OK: Data was not copied because an

67 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

id Identification of the transmitted I-PDU.

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

**8.3.4.4 PduR\_<User:LoTp>CopyTxData**

)

*Service name:* PduR\_<User:LoTp>CopyTxData

PduIdType id,

id Identification of the I-PDU.

info Pointer to a PduInfoType structure containing the payload

parameter is set to NULL\_PTR.

bufferSizePtr Available receive buffer in the receiving module. This

BufReq\_ReturnTypeBUFREQ\_OK: Connection has been accepted. bufferSizePtr

fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available

info Provides the destination buffer (SduDataPtr) and the number of bytes to be copied (SduLength).

The lower layer module may retry the call.

to retransmit data after transmission problems.

SduDataPtr may be a NULL\_PTR. retry This parameter is used to acknowledge transmitted data or

If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned.

An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter

maximum buffer size when invoked with TpSduLength equal to 0.

size of 0 shall be indicated by bufferSizePtr.

transport protocol module.

TpSduLength Total length of the N-SDU to be received.

unchanged. *Description:* This function is called at the start of receiving an N-SDU. The N-SDU might be

⌋ (SRS\_PduR\_06026, SRS\_PduR\_06121, SRS\_BSW\_00310)

*Syntax:* BufReq\_ReturnType PduR\_<User:LoTp>CopyTxData(

 const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

data (without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this

parameter will be used to compute the Block Size (BS) in the

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is aborted. bufferSizePtr remains unchanged. BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

*Return value:*

**[SWS\_PduR\_00518]** ⌈

*Service ID[hex]:* 0x43

*Parameters (in):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

must point to a valid RetryInfoType element.

error recovery.

be confirmed later.

*Parameters (inout):*

*Parameters (out):*

*Return value:*

**[SWS\_PduR\_00381]** ⌈

*Service ID[hex]:* 0x48

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

by availableDataPtr.

**8.3.4.5 PduR\_<User:LoTp>TxConfirmation**

)

None

*Service name:* PduR\_<User:LoTp>TxConfirmation

⌋ (SRS\_PduR\_06026, SRS\_PduR\_06121, SRS\_BSW\_00310)

*Syntax:* void PduR\_<User:LoTp>TxConfirmation( PduIdType id,

*Parameters (in):* id Identification of the transmitted I-PDU.

Std\_ReturnType result

current data copy position.

completely as requested.

copied.

failed.

*Description:* This function is called to acquire the transmit data of an I-PDU segment (N-PDU).

availableDataPtr Indicates the remaining number of bytes that are available in

BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

Each call to this function provides the next part of the I-PDU data unless retry- >TpDataState is TP\_DATARETRY. In this case the function restarts to copy the

>TxTpDataCnt. The size of the remaining data is written to the position indicated

data beginning at the offset from the current position indicated by retry-

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for

TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will

TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

the upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp) to determine the size of the following CFs.

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request

68 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Description:* This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful or not.

result Result of the transmission of the I-PDU.

69 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<Provider:Lo>\_CancelTransmit Requests cancellation of an ongoing transmission of a

parameter (e.g. block size).

PDU in a lower layer communication module.

(obsolete)<Provider:LoTp>\_ChangeParameter Request to change a specific transport protocol

<Provider:Lo>\_Transmit Requests transmission of a PDU.

⌋ (SRS\_PduR\_06026, SRS\_PduR\_06121, SRS\_BSW\_00310)

In this chapter all interfaces required from other modules are listed.

The PDU router module is modeled as a generic module that can interface to different upper and lower modules. The approach taken to model this generic

contains a set of APIs that the PDU router will call in upper layer or lower layer

configuration in the PduRBSWModules container using the PduRBswModuleRef

The Pdu Router does not require mandatory interfaces. The required API functions

Det\_ReportRuntimeError Service to report runtime errors. If a callout has been configured then

This chapter defines all interfaces which are required to fulfill an optional functionality

this callout shall be called.

<LoTp> that is replaced with the interfaced module. The tag is set by the

approach is to have a virtual module called GenericComServices. This virtual module

modules. These APIs are generic in the way that they contain a tag <Lo>, <Up> and

As any PDU Router operation is triggered by an adjacent communication module the

<span id="page-68-0"></span>**8.4 Scheduled functions**

<span id="page-68-1"></span>**8.5 Expected Interfaces**

<span id="page-68-2"></span>reference parameter.

**8.5.1 Mandatory Interfaces**

depend on the configuration.

*API function Description*

*API function Description*

**[SWS\_PduR\_91001]** ⌈

<span id="page-68-3"></span>⌋ (SRS\_BSW\_00384)

**[SWS\_PduR\_00424]** ⌈

of the module.

**8.5.2 Optional Interfaces**

PDU Router does not require scheduled functions.

70 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<Provider:LoTp>\_CancelReceive Requests cancellation of an ongoing reception of a PDU

<Provider:LoTp>\_CancelTransmit Requests cancellation of an ongoing transmission of a

<Provider:Up>\_TriggerTransmit Within this API, the upper layer module (called module)

PduInfoPtr.

PDU data.

<Provider:UpTp>\_CopyTxData This function is called to acquire the transmit data of an

transmit a PDU. <Provider:UpTp>\_CopyRxData This function is called to provide the received data of an

indicated by bufferSizePtr.

I-PDU segment (N-PDU).

availableDataPtr.

<Provider:UpTp>\_StartOfReception This function is called at the start of receiving an N-

<Provider:UpTp>\_TpRxIndication Called after an I-PDU has been received via the TP API,

<Provider:UpTp>\_TpTxConfirmation This function is called after the I-PDU has been

Det\_ReportError Service to report development errors.

⌋ (SRS\_BSW\_00384)

successful or not.

<Provider:Up>\_TxConfirmation The lower layer communication interface module

<Provider:Up>\_RxIndication Indication of a received PDU from a lower layer

<Provider:LoTp>\_Transmit Requests transmission of a PDU.

in a lower layer transport protocol module.

size reported by PduInfoPtr->SduLength.

actual copied data in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing

I-PDU segment (N-PDU) to the upper layer.

PDU data unless retry->TpDataState is

communication interface module.

PDU in a lower layer communication module.

shall check whether the available data fits into the buffer

If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the

confirms the transmission of a PDU, or the failure to

Each call to this function provides the next part of the I-

The size of the remaining buffer is written to the position

Each call to this function provides the next part of the I-

TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by

SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size

when invoked with TpSduLength equal to 0.

the transmission was successful or not.

the result indicates whether the transmission was

transmitted on its network, the result indicates whether

71 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

The goal of this chapter is to make the understanding of the PDU Router easier. For this purpose sequence diagrams which show different communication scenarios are used. Please consider that the sequence diagrams are not exhaustive and are only

used to support the functional specification (chapter [7\)](#page-29-0) and API specification

Focus of the sequence diagrams is the PDU Router and therefore interactions between other modules (e.g. between an interface and its driver) are not shown.

Note: The sequence diagrams of the I-PDU Multiplexer are shown in [\[7\].](#page-16-5) Depending on the interaction scenario the IpduM has to be considered as an upper layer or a

Note: The diagrams in this chapter are to show specific use-cases. They are not

requirements for an implementation of the PDU Router module.

<span id="page-70-0"></span>**9 Sequence diagrams**

lower layer module of the PDU Router.

(chapter [8\)](#page-57-0).

> «module» CanIf

PduR\_<User:Lo>RxIndication(PduIdType,

const PduInfoType\*)

72 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

The reception of an I-PDU received from a communication interface module or from

Note that the PDU Router is not the only customer for the communication interface modules and I-PDUs. Other modules such as NM and TP modules receive PDUs

Following [Figure 5](#page-71-2) shows reception of I-PDU from the CanIf module to the COM

«module» PduR

Reception of IPDU going directly to

**Figure 5: - CanIf I-PDU reception**

No buffering in PduR is needed

COM.

transport protocol module and forwarded to the COM module.

<span id="page-71-1"></span>directly from the communication interface modules.

**9.1.1 CanIf module I-PDU reception**

Com\_RxIndication(PduIdType, const PduInfoType\*)

<span id="page-71-2"></span>copy buffer()

module.

«module» Com

<span id="page-71-0"></span>**9.1 I-PDU Reception**

PduR\_<User:Lo>RxIndication(PduIdType,

const PduInfoType\*)

«module» FrIf

73 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<span id="page-72-0"></span>**9.1.2 FrIf module I-PDU reception**

Com\_RxIndication(PduIdType, const PduInfoType\*)

<span id="page-72-1"></span>copy buffer()

module.

«module» Com

Following [Figure 6](#page-72-1) shows reception of I-PDU from the FrIf module to the COM

«module» PduR

Reception of IPDU going directly to

**Figure 6: - FrIf I-PDU reception**

No buffering in PduR is needed

COM.

> «module» LinIf

PduR\_<User:Lo>RxIndication(PduIdType,

const PduInfoType\*)

74 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<span id="page-73-0"></span>**9.1.3 LinIf module reception of I-PDU**

Com\_RxIndication(PduIdType, const PduInfoType\*)

<span id="page-73-1"></span>copy buffer()

module.

«module» Com

Following [Figure 7](#page-73-1) shows reception of I-PDU from the LinIf module to the COM

«module» PduR

Reception of IPDU going directly to

**Figure 7: - LinIf I-PDU reception**

No buffering in PduR is needed

COM.

> «module» CanTp

<span id="page-74-1"></span>75 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**Figure 8: - CanTp I-PDU reception**

<span id="page-74-0"></span>**9.1.4 CanTp module reception of I-PDU**

Dcm\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

Dcm\_TpRxIndication(PduIdType, Std\_ReturnType)

copy data()

copy data()

copy data()

«module» Dcm

Following [Figure 8](#page-74-1) shows reception of I-PDU from the CanTp module to the DCM

«module» PduR

> PduR\_CanTpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType,

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_CanTpRxIndication(PduIdType, Std\_ReturnType)

PduLengthType\*)

module. The reception is made using the transport protocol APIs.

> «module» CanIf

> > copy data()

76 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**Figure 9: - CanIf I-PDU transmission**

The transmission of an I-PDU transmitted from the COM module to a communication

Following [Figure 9](#page-75-2) shows transmission of I-PDU from the COM module to the CanIf

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_<User:lo>TxConfirmation(PduIdType, Std\_ReturnType)

«module» PduR

Transmit IPDU on CAN PduR will not buffer IPDU

<span id="page-75-0"></span>**9.2 I-PDU transmission**

interface module or a transport protocol module.

<span id="page-75-1"></span>**9.2.1 CanIf module transmission of I-PDU**

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

<span id="page-75-2"></span>Com\_TxConfirmation(PduIdType, Std\_ReturnType)

module.

«module» Com

> «module» FrIf

> > Will not copy PDU buffer

set flag()

77 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

Transmit of an IPDU on FlexRay using FrIf\_Transmit.

**Figure 10: - FrIf I-PDU transmission**

No buffeering is made in PduR

<span id="page-76-0"></span>**9.2.2 FrIf module transmission of I-PDU**

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Com\_TriggerTransmit(Std\_ReturnType, PduIdType,

<span id="page-76-1"></span>Com\_TxConfirmation(PduIdType, Std\_ReturnType)

module using trigger transmit.

PduInfoType\*)

copy buffer()

«module» Com

Following [Figure 10](#page-76-1) shows transmission of I-PDU from the COM module to the FrIf

«module» PduR

> FrIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType \*)

PduR\_<User:Lo>Triggertransmit(PduIdType, PduInfoType\*)

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

> «module» LinIf

> > Will not copy PDU buffer

set flag()

78 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<span id="page-77-1"></span>**Figure 11: - LinIf I-PDU transmission (LIN sporadic frame)**

<span id="page-77-0"></span>**9.2.3 LinIf module transmission of I-PDU**

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Com\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

copy buffer()

LIN sporadic frame.

«module» Com

Following [Figure 11](#page-77-1) shows transmission of I-PDU from the COM module to the LinIf module using transmit and later trigger transmit functions. In this case the I-PDU is a

> LinIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_<User:Lo>TriggerTransmit(Std\_ReturnType,

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

PduIdType, PduInfoType\*)

«module» PduR

Transmit of an IPDU on LIN using LinIf\_Transmit. Note that this is only applicable for LIN sporadic frames

No buffeering is made in PduR

> «module» LinIf

PduR\_<User:Lo>TriggerTransmit(PduIdType,

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

PduInfoType\*)

The TriggerTransmit will be called based on the LIN schedule

table

79 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

Following [Figure 12](#page-78-0) shows transmission of I-PDU from the COM module to the LinIf module using trigger transmit. In this case the I-PDU is all other types except LIN

> «module» PduR

Transmit of an IPDU on LIN using

all LIN frames except Sporadic frames No buffeering is made in PduR

LinIf\_TriggerTransmit. Note that this is applicable for

<span id="page-78-0"></span>**Figure 12: - LinIf I-PDU transmission (non LIN sporadic frame)**

sporadic frame.

«module» Com

> Com\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

copy buffer()

> «module» CanTp

80 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**Figure 13: – CanTp I-PDU transmission**

<span id="page-79-0"></span>**9.2.4 CanTp module transmission of I-PDU**

CanTp module using the transport protocol API.

PduR\_<User:Up>Transmit(Std\_ReturnType,

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

<span id="page-79-1"></span>Dcm\_TpTxConfirmation(PduIdType, Std\_ReturnType)

copy data()

copy data()

«module» Dcm

Following [Figure 13](#page-79-1) shows transmission of I-PDU from the DCM module to the

«module» PduR

PduIdType, const PduInfoType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduIdType, const PduInfoType\*) CanTp\_Transmit(Std\_ReturnType,

> «module» LinIf

> > When the PDU Router module receives the last TxConfirmation, it will call the TxConfirmation of the DCM module. The result reported to the DCM will be E\_OK if at least one TxConfirmation reported E\_OK.

81 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<span id="page-80-1"></span>**Figure 14: – I-PDU transmission on transport protocol on CAN, FlexRay and LIN**

<span id="page-80-0"></span>**9.2.5 Multicast transmission of I-PDU on transport protocol modules**

the transport protocol API.

PduR\_<User:Up>Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

Dcm\_TpTxConfirmation(PduIdType,

Std\_ReturnType)

«module» Dcm

«module» PduR

Following [Figure 14](#page-80-1) shows transmission of I-PDU from the DCM module to the CanTp, FrTp and LinTp (LinIf includes the transport protocol module) module using

> «module» CanTp

FrTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

LinTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

CanTp\_Transmit(Std\_ReturnType, PduIdType,

const PduInfoType\*)

«module» FrTp :FrTp

82 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<span id="page-81-2"></span>**Figure 15: – Gateway of I-PDU from CAN1 to CAN2**

Gateway of IPDU from CAN bus 1 to CAN bus 2 without

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:Lo>RxIndication(PduIdType,

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

const PduInfoType\*)

Calling CanIf\_Transmit without buffering the IPDU is possible since CanIf will always copy the frame

buffering

<span id="page-81-0"></span>**9.3 Gateway of I-PDU**

<span id="page-81-1"></span>**9.3.1 Gateway between two CanIfs**

(CAN1 and CAN2) using CanIf.

«module» PduR

Following use-cases shows how the PDU Router modules will gateway I-PDUs.

Following [Figure 15](#page-81-2) shows how an I-PDU is gatewayed between two CAN networks

«module» CanIf

> Received IPDU on CAN bus 1

> > copy data()

Confirmation of transmission on CAN bus 2

Transmition of IPDU on CAN bus 2

> «module» CanIf

83 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<span id="page-82-1"></span>**Figure 16: – Gateway of I-PDU from CAN to FlexRay**

Gateway from CAN to FlexRay in two flavors. In ImmediateBufferAccess the PduR will not have to buffer the IPDU, in case not ImmediateBufferAccess then the PduR will have to buffer since triggerTransmit will be

copy buffer()

used.

<span id="page-82-0"></span>**9.3.2 Gateway from CAN to FlexRay**

«module» PduR

alt

alt

[NOT ImmediateBufferAccess]

[NOT ImmediateBufferAccess]

[ImmediateBufferAccess]

using trigger transmit (with buffering and without buffering).

copy buffer()

copy buffer()

FrIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType \*)

PduR\_<User:Lo>Triggertransmit(PduIdType, PduInfoType \*)

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

Following [Figure 16](#page-82-1) shows how an I-PDU is gatewayed between CAN and FlexRay,

PduR\_<User:Lo>RxIndication(PduIdType, const PduInfoType\*)

«module» FrIf

flag frame for transmission()

«module» LinIf

84 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

Gatewaying of IPDU to an Interface that does not copy IPDU in the Transmit function. The use-case is shown on LIN and it is also valid for

<span id="page-83-1"></span>**Figure 17: – Gateway of I-PDU from CAN to LIN**

FlexRay

<span id="page-83-0"></span>**9.3.3 Gateway from CAN to LIN**

«module» PduR

The PduR may buffer more than one IPDU to be gatewayed (i.e. a FIFO)

[if LIN sporadic frame]

alt

[otherwise]

Get the oldest IPDU

Following [Figure 17](#page-83-1) shows how an I-PDU is gatewayed from CAN to LIN, using

LinIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_<User:Lo>Triggertransmit(PduIdType, PduInfoType \*)

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

«module» CanIf

trigger transmit (LIN sporadic frame and all other LIN frame types).

PduR\_<User:Lo>RxIndication(PduIdType,

const PduInfoType\*)

buffer IPDU()

copy data()

> Received on CAN1

> > Transmission is confirmed on CAN2

copy data()

Transmisison request on CAN2

«module» CanIf

85 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<span id="page-84-0"></span>**9.3.4 Gateway from CAN to CAN and received by the COM module**

«module» PduR

also received locally by the COM module.

Com\_RxIndication(PduIdType, const PduInfoType\*)

«module» Com

The PDU Router module routes to COM first because of the lower routing path ID

Following [Figure 18](#page-84-1) shows how an I-PDU is gatewayed from CAN1 to CAN2 and

PduR\_<User:Lo>RxIndication(PduIdType, const PduInfoType\*)

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

<span id="page-84-1"></span>**Figure 18: – Gateway of I-PDU from CAN to CAN and Com**

> «module» CanTp

86 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**Figure 19: – Gateway of I-PDU (multi N-PDU) between two CAN networks**

<span id="page-85-0"></span>**9.3.5 Singlecast-Gateway I-PDU using transport protocol modules**

CAN networks, using transport protocol module.

copy data()

copy data()

«module» PduR

The data received from CAN1 has reached the threshold for gateway Start transmission on CAN2

Data is requested for transmission on CAN2

Data is received from CAN1

complete data is received from CAN1 And reception is confirmed

Last data is requested for transmission on CAN2

<span id="page-85-1"></span>Transmission is confirmed on CAN2

Following [Figure 19](#page-85-1) shows how an (multi N-PDU) I-PDU is gatewayed between two

PduR\_<User:LoTp>StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

PduR\_<User:LoTp>CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>RxIndication(PduIdType, Std\_ReturnType)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

> «module» CanTp

«module» J1939Tp

<span id="page-86-1"></span>87 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**Figure 20: – Gateway of I-PDU (multi N-PDU) between J1939Tp and two CanTp**

<span id="page-86-0"></span>**9.3.6 Multicast-Gateway I-PDU using transport protocol modules**

J1939Tp to two CAN-Networks, using transport protocol module.

«module» PduR

copy data()

copy data()

The data received from J1939Tp has reached the threshold for gateway Start transmission on CAN1 and CAN2

Data is received from J1939Tp

complete data is received from J1939Tp And reception is confirmed

Data is requested for transmission on CAN1

Data is requested for transmission on CAN2

Last data is requested for transmission on CAN1 and CAN2

Transmission is confirmed on CAN1 and CAN2

The following [Figure 20](#page-86-1) shows how an (multi N-PDU) I-PDU is gatewayed from

PduR\_<User:LoTp>StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyRxData(BufReq\_ReturnType, PduIdType,

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:LoTp>RxIndication(PduIdType, Std\_ReturnType)

const PduInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

> «module» CanTp

> > Transmit on CAN2

Complete data received from CAN1

Data is requested on CAN2

88 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

The following [Figure 22](#page-89-0) shows how routing of a broadcast TP protocol (e.g. BAM of

**Figure 21: – Gateway of I-PDU to DCM and CAN**

<span id="page-87-2"></span><span id="page-87-1"></span>**9.3.8 Gateway Multi-Frame I-PDU from J1939Tp to DCM, CAN and LIN**

<span id="page-87-0"></span>**9.3.7 Gateway Single-Frame I-PDU from CAN1 to DCM and CAN2**

CAN2 transport protocol.

«module» Dcm

The following use-case, [Figure 21,](#page-87-2) shows an I-PDU (contained in a SF) received from CAN1 transport protocol and gatewayed to DCM (internal) and gatewayed to

The I-PDU must be buffered in the PDU Router since the DCM module is not aware

PduR\_CanTpStartOfReception(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanTpRxIndication(PduIdType, Std\_ReturnType)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

PduInfoType\*, PduLengthType, PduLengthType\*)

PduInfoType\*, PduLengthType\*)

copy data()

copy data()

of that it will be gatewayed to CAN2. Such gatewaying is controlled by the

«module» PduR

configuration and cannot be processed by the DCM.

Dcm\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

Dcm\_TpRxIndication(PduIdType, Std\_ReturnType)

copy data()

J1939Tp) is performed.

> «module» LinTp

> > Transmit on LIN

89 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

«module» Dcm

«module» PduR

PduR\_<User:LoTp>StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

PduR\_<User:LoTp>CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

copy data()

PduR\_<User:LoTp>RxIndication(PduIdType,

Std\_ReturnType)

Dcm\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*) copy data()

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*) copy data()

Dcm\_TpRxIndication(PduIdType, Std\_ReturnType)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

LinTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

copy data()

copy data()

copy data()

copy data()

«module» J1939Tp

«module» CanTp

> Transmit on CAN

Data is requested on CAN

> Data is requested on LIN

Complete data received from J1939Tp

90 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<span id="page-89-0"></span>**Figure 22: – Routing of Broadcast Tp protocol**

91 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

restricted. Most likely a reflashing of the memory segment that holds the table will be done by the bootloader - a separate program which may be loaded after a reboot to

<span id="page-90-0"></span>**10 Configuration specification** 

<span id="page-90-1"></span>**10.1 How to read this chapter**

comprehension.

*SWS\_BSWGeneral.*

<span id="page-90-2"></span>**10.1.1 Variants**

.

PDU Router.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave chapter [10.1](#page-90-1) in the specification to guarantee

Chapter [10.2](#page-92-0) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

**[SWS\_PduR\_00295]** ⌈The PDU Router module shall support the update of the routing configuration (i.e. the PDU Router routing tables) at post build-time if this

Support of post-build update of the routing table is not always desired. Therefore post-build update of the routing table is only supported in the variant post-build of the

The post-build comes in two flavors: Selectable and Loadable, there is no restriction on using any of them in the PDU Router module or even a combination of them.

**[SWS\_PduR\_00296]** ⌈If the variant post-build is supported, the update of the routing

tables shall only be possible when the PDU Router module is uninitialized. ⌋

Remark: The process how the update of the routing tables is performed is not

variant is supported. ⌋ (SRS\_PduR\_06002, SRS\_BSW\_00404)

PDU Router module, see further section [10.1.1.](#page-90-2)

(SRS\_PduR\_06001, SRS\_BSW\_00404)

update the ECU.

containers. In order to support the specification Chapter [10.1](#page-90-1) describes

Chapter [10.3](#page-113-0) specifies published information of the module PDU Router.

92 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**[SWS\_PduR\_00281]** ⌈The post-build time configuration of the PDU Router module shall be identifiable by the unique configuration identifier: PduRConfigurationId. ⌋

Remark: The unique configuration identifier is not used to select one of multiple postbuild configuration sets of the PDU Router module, but for unique identification of the

current PDU Router module post-build configuration, e.g. for Diagnostics or for checking at runtime that the post-build configurations of related communication

modules match. The configuration identifier can be read via the API

(SRS\_PduR\_06097, SRS\_BSW\_00404)

PduR\_GetConfigurationId, see section [8.3.1.3.](#page-59-2)

93 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<span id="page-92-0"></span>**10.2 Containers and configuration parameters**

PduRGeneral : EcucParamConfContainerDef

PduRBswModules : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PduRRoutingPaths : EcucParamConfContainerDef

PduR :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+container

+container

+container

<span id="page-92-2"></span><span id="page-92-1"></span>**10.2.1 PduR**

*SWS Item* **ECUC\_PduR\_00293 :** 

The following chapters summarize all configuration parameters. The detailed

meanings of the parameters are described in chapter [7](#page-29-0) and chapter [8.](#page-57-0) An overview of the top-level PDU Router configuration container PduR is shown in [Figure 23.](#page-92-2)

> PduRRoutingPath : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer +reference

PduRRoutingPathGroup : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* PduRTxBuffer : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> PduRConfigurationId : EcucIntegerParamDef

PduRMaxRoutingPathGroupCnt : EcucIntegerParamDef

min = 0 max = 65535

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 PduRMaxRoutingPathCnt : EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 23: PDU Router Configuration Overview - PduR**

+parameter

+parameter

+parameter

+subContainer

+subContainer

PduRPduMaxLength : EcucIntegerParamDef

+subContainer

+reference

PduRDestPdu : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

PduRDestPduRRef : EcucReferenceDef

PduRSrcPduRRef : EcucReferenceDef

PduRSrcPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

min = 1 max = 4294967295

+parameter

+subContainer

Each container describes a specific BSW module

(future configurations may include these modules).

Represents one table of routing paths.

general configuration parameters of the PDU Router.

This routing table allows multiple configurations that can be used to create several routing tables in the same configuration. This is mainly used for post-build (e.g. post-build selectable) but can be used by pre-compile and link-time for variant

(upper/CDD/lower/IpduM) that the PDU Router shall interface

The reason to have it as own configuration container instead of implication of the routing path is to be able to configure CDDs properly and to force module's to be used in a post-build situation even though no routing is made to/from this module

94 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Module Name PduR*

*Post-Build Variant Support* true

PduRBswModules 0..\*

PduRRoutingPaths 1

*Included Containers* 

*Module Description* Configuration of the PduR (PDU Router) module.

*Container Name Multiplicity Scope / Dependency* 

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

to.

PduRGeneral 1 This container is a subcontainer of PduR and specifies the

handling.

Ecu Configuration Description Template

ECUCDescriptionTemplate:: EcucModuleConfigurationValues

*ARElement*

95 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Multiplicity Configuration Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

PduRTxConfirmation :EcucBooleanParamDef

PduRRetransmission :EcucBooleanParamDef

PduRUseTag :EcucBooleanParamDef

PduRCancelTransmit :EcucBooleanParamDef

PduRCommunicationInterface :EcucBooleanParamDef

PduRTransportProtocol :EcucBooleanParamDef

PduRTriggertransmit :EcucBooleanParamDef

PduRUpperModule :EcucBooleanParamDef

PduRLowerModule :EcucBooleanParamDef

PduRChangeParameterApi :EcucBooleanParamDef

PduRCancelReceive :EcucBooleanParamDef

**Figure 24 - PduRBswModules**

Each container describes a specific BSW module

(upper/CDD/lower/IpduM) that the PDU Router shall interface to.

The reason to have it as own configuration container instead of implication of the routing path is to be able to configure CDDs properly and to force module's to be used in a post-build situation even though no routing is made to/from this module (future configurations may include these

PduRBswModuleRef :EcucForeignReferenceDef destinationType = ECUC-MODULE-CONFIGURATION-VALUES

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

*SWS Item* **ECUC\_PduR\_00295 :**  *Container Name* PduRBswModules

modules).

<span id="page-94-0"></span>**10.2.2 PduRBswModules**

*Description* 

*Post-Build Variant* 

*Multiplicity* false

PduR :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PduRBswModules : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

96 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

Protocol APIs (e.g. the COM module).

*Description* Specifies if the BSW module supports the Communication Interface APIs or not. Value true the APIs are supported.

A module can have both Communication Interface APIs and Transport

*Class* POST-BUILD

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

Api for this Module.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_PduR\_00326 : (Obsolete)** 

**Tags:**

*Name* PduRChangeParameterApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_PduR\_00298 :** 

*Parent Container* PduRBswModules

*Name* PduRCommunicationInterface

*Parent Container* PduRBswModules

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_PduR\_00340 :**  *Name* PduRCancelReceive *Parent Container* PduRBswModules

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_PduR\_00297 :**  *Name* PduRCancelTransmit *Parent Container* PduRBswModules

*Type* EcucBooleanParamDef

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

Value true the API is supported.

*Link time* -- *Post-build time* --

*Description* Specifies if the BSW module supports the CancelTransmit API or not.

*Description* This parameter, if set to true, enables the PduR\_<Up>ChangeParameter

*Description* Specifies if the Transport protocol module supports the CancelReceive API or not. Value true the API is supported.

97 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Description* The PDU Router module shall use the API parameters specified for

transport protocol interface.

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* --

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_PduR\_00307 :**  *Name* PduRLowerModule *Parent Container* PduRBswModules

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_PduR\_00332 :**  *Name* PduRRetransmission *Parent Container* PduRBswModules

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_PduR\_00312 :**  *Name* PduRTransportProtocol *Parent Container* PduRBswModules

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

implement the APIs.

*Value Configuration Class Pre-compile time* X All Variants

protocol is supporting it.

handle the retransmission.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* If set to true this means that the destination transport protocol module will

covered.

*Link time* -- *Post-build time* --

*Description* The PduRLowerModule will decide who will call the APIs and who will

For example, if the CanIf module is referenced then the PDU Router module will implement the PduR\_CanIfRxIndication API. And the PDUR module will call the CanIf\_Transmit API. Other APIs are of course also

An upper module can also be an lower module (e.g. the IpduM module).

use the retransmission feature. This parameter might be set to false if the retransmission feature is not used, even though the destination transport

This parameter is only valid for transport protocol modules and gateway operations. If transmission from a local upper layer module this module will

98 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_PduR\_00313 :**  *Name* PduRTriggertransmit *Parent Container* PduRBswModules

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_PduR\_00314 :**  *Name* PduRTxConfirmation *Parent Container* PduRBswModules

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_PduR\_00338 :**  *Name* PduRUpperModule *Parent Container* PduRBswModules

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

implement the APIs.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Specifies if the BSW module supports the TxConfirmation API or not.

Value true the API is supported.

*Link time* -- *Post-build time* --

*Description* The PduRUpperModule will decide who will call the APIs and who will

For example, if the COM module is referenced then the PDU Router module will implement the PduR\_Transmit API. And the PDUR module will call the Com\_RxIndication API. Other APIs are of course also covered.

An upper module can also be an lower module (e.g. the IpduM module).

*Link time* -- *Post-build time* --

*Description* Specifies if the BSW module supports the TriggerTransmit API or not.

Value true means that the BSW module supports the TriggerTransmit interface which a lower layer module can call and also that it can call the TriggerTransmit interface of an upper layer module. Value false means that the BSW module does not support the TriggerTransmit interface which

a lower layer module can call and also that it shall not call the

TriggerTransmit interface of an upper layer module.

99 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Scope / Dependency* scope: local

*Name* PduRUseTag *Parent Container* PduRBswModules

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_PduR\_00319 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_PduR\_00294 :**  *Name* PduRBswModuleRef *Parent Container* PduRBswModules

*Description* This parameter, if set to true, enables the usage of the tag (<up>) in the

 PduR\_<Up>CancelReceive PduR\_<Up>CancelTransmit

PduR\_ComCancelTransmit is used.

COM is using the tag, DCM is not).

*Link time* -- *Post-build time* --

parameter definition template).

*Link time* -- *Post-build time* --

selects one of them.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This is a reference to one BSW module's configuration (i.e. not the ECUC

*Type* Foreign reference to [ ECUC-MODULE-CONFIGURATION-VALUES ]

Example: If used by COM and the parameter is enabled the

The background is that upper layer modules differ in usage of this tag (e.g.

Example, there could be several configurations of LinIf and this reference

following API calls:

*Value Configuration Class Pre-compile time* X All Variants

PduRDevErrorDetect : EcucBooleanParamDef

PduRVersionInfoApi : EcucBooleanParamDef

PduRZeroCostOperation : EcucBooleanParamDef

PduRMetaDataSupport : EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

defaultValue = false

defaultValue = false

100 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

true: detection and notification is enabled.

+parameter

**Figure 25 - PduRGeneral**

*Description* This container is a subcontainer of PduR and specifies the general configuration parameters of the PDU Router.

*Description* Switches the development error detection and notification on or off.

+parameter

+parameter

+parameter

PduR :EcucModuleDef

PduRGeneral : EcucParamConfContainerDef

+container

<span id="page-99-0"></span>**10.2.3 PduRGeneral**

*Configuration Parameters* 

*SWS Item* **ECUC\_PduR\_00305 :** 

*SWS Item* **ECUC\_PduR\_00302 :**  *Name* PduRDevErrorDetect

*Container Name* PduRGeneral

*Parent Container* PduRGeneral

upperMultiplicity = 1 lowerMultiplicity = 0

false: detection and notification is disabled.

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* PduRGeneral

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_PduR\_00316 :**  *Name* PduRVersionInfoApi *Parent Container* PduRGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_PduR\_00317 :**  *Name* PduRZeroCostOperation

*Type* EcucBooleanParamDef

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* PduRGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_PduR\_00347 :**  *Name* PduRMetaDataSupport

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enable support for MetaData handling. The MetaData is defined by the

where the MetaData contains the CAN ID.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

operation cannot be fulfilled.

*Value Configuration Class Pre-compile time* X All Variants

*Description* If true the PduR\_GetVersionInfo API is available.

*Value Configuration Class Pre-compile time* X All Variants

generator.

referenced MetaDataType of the global PDU definitions. This feature may be used for efficient address based routing and generic CAN-CAN-routing,

101 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Description* If set the PduR configuration generator will report an error if zero-cost-

This parameter shall be seen as an input requirement to the configuration

> PduRRoutingPathGroupId : EcucIntegerParamDef

PduRRoutingPathGroupRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

symbolicNameValue = true lowerMultiplicity = 1 upperMultiplicity = 1

PduRIsEnabledAtInit : EcucBooleanParamDef

min = 0 max = 65535

+destination

+parameter

This container groups routing path destinations. Destinations are used instead of routing paths since a routing path can be 1:n. It is desirable to be able to enable/disable a specific bus (i.e. a destination) rather than a routing path. Of course it is possible to create groups that covers specific

Enabling and disabling of routing path groups are made using the PduR

*Pre-compile time* X VARIANT-PRE-COMPILE

+parameter

+reference

102 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Link time* --

routing paths as well.

*Value Configuration Class Pre-compile time* X All Variants

+subContainer

+subContainer

*Scope / Dependency* scope: local

*No Included Containers* 

PduRRoutingPaths : EcucParamConfContainerDef

<span id="page-101-0"></span>**10.2.4 PduRRoutingPathGroup**

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* true

*Multiplicity Configuration* 

*SWS Item* **ECUC\_PduR\_00308 :**  *Container Name* PduRRoutingPathGroup

API

*Link time* -- *Post-build time* --

> PduRRoutingPath : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

> PduRRoutingPathGroup : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 26 - PduRRoutingPathGroup**

*Post-build time* X VARIANT-POST-BUILD

PDU Router module (i.e. enabled in the PduR\_Init function).

*Post-build time* X VARIANT-POST-BUILD

The identification will be used by the disable/enable API in the PDU Router

*Description* If set to true this routing path group will be enabled after initializing the

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_PduR\_00329 :**  *Name* PduRIsEnabledAtInit *Parent Container* PduRRoutingPathGroup

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_PduR\_00309 :**  *Name* PduRRoutingPathGroupId *Parent Container* PduRRoutingPathGroup

*Description* Identification of the routing group.

module API.

*Value Configuration Class Pre-compile time* X All Variants

103 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

> PduRDefaultValueElement : EcucIntegerParamDef

PduRDefaultValueElementBytePosition : EcucIntegerParamDef

> PduRTxBuffer : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

PDUR\_DIRECT : EcucEnumerationLiteralDef PDUR\_TRIGGERTRANSMIT : EcucEnumerationLiteralDef

PduRTransmissionConfirmation : EcucBooleanParamDef

Pdu : EcucParamConfContainerDef

max = 255 min = 0

+literal

+literal

+destination

+parameter

+destination

+parameter

+parameter

min = 0

+destination

104 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**Figure 27 - PduRRoutingPath**

PduRRoutingPath : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+reference

PduRSrcPduRRef : EcucReferenceDef

> PduRDestPduRRef : EcucReferenceDef

+reference

<span id="page-103-0"></span>**10.2.5 PduRRoutingPaths**

+parameter

+reference

+reference

*SWS Item* **ECUC\_PduR\_00310 :**  *Container Name* PduRRoutingPaths

+subContainer

+subContainer

+destination

+subContainer

+destination

PduRRoutingPaths : EcucParamConfContainerDef

> PduRSrcPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> PduRDestPdu : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

PduRSrcPduRef : EcucReferenceDef

PduRSrcPduUpTxConf : EcucBooleanParamDef defaultValue = true

PduRSourcePduBlockSize : EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 max = 4294967295 min = 1

PduRSourcePduHandleId : EcucIntegerParamDef

min = 0 max = 65535 symbolicNameValue = true

+parameter

+reference

+parameter

+parameter

+reference

+parameter

+parameter

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

PduRQueueDepth : EcucIntegerParamDef min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+destination

PduRDestPduDataProvision : EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

PduRDestPduHandleId : EcucIntegerParamDef

PduRDestPduRef : EcucReferenceDef

PduRDefaultValueElement : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

max = 4294967294 PduRDestTxBufferRef :

PduRRoutingPathGroup : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

PduRDefaultValue : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

PduRTpThreshold : EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

PduRRoutingPathGroupRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

105 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Description* Maximum number of RoutingPathGroups. This parameter is needed only

in case of post-build loadable implementation using static memory

Represents one table of routing paths.

link-time for variant handling.

*Description* Identification of the configuration of the PduR configuration. This

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

memory allocation.

*Value Configuration Class Pre-compile time* X All Variants

identification can be read using the PduR API.

*Description* Maximum number of RoutingPaths in all RoutingTables. This parameter is

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Post-build time* X VARIANT-POST-BUILD

needed only in case of post-build loadable implementation using static

This routing table allows multiple configurations that can be used to create several routing tables in the same configuration. This is mainly used for post-build (e.g. post-build selectable) but can be used by pre-compile and

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity* false

*Post-Build Variant* 

*Range* 0 .. 65535

*SWS Item* **ECUC\_PduR\_00348 :** 

*Parent Container* PduRRoutingPaths

*Type* EcucIntegerParamDef

*Name* PduRMaxRoutingPathGroupCnt

allocation.

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_PduR\_00327 :**  *Name* PduRConfigurationId *Parent Container* PduRRoutingPaths

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_PduR\_00350 :**  *Name* PduRMaxRoutingPathCnt *Parent Container* PduRRoutingPaths

*Type* EcucIntegerParamDef

106 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

PduRDestPdu 0..\* This container is a subcontainer of PduRRoutingPath and

PduRRoutingPath 0..\* This container is a subcontainer of PduRRoutingTable and

well.

the PduR API PduRSrcPdu 0..\* This container is a subcontainer of PduRRoutingPath and

PduRTxBuffer 0..\* Specifies a buffer used for gatewaying via communication

*Description* This container is a subcontainer of PduRRoutingTable and specifies the

routing path of a PDU.

*Link time* --

*Description* This parameter defines the queue depth for this routing path.

specifies one destination for the PDU to be routed.

specifies the source of the PDU to be routed.

interfaces or transport protocols.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

This container groups routing path destinations. Destinations are used instead of routing paths since a routing path can be 1:n. It is desirable to be able to enable/disable a specific bus (i.e. a destination) rather than a routing path. Of course it is possible to create groups that covers specific routing paths as

Enabling and disabling of routing path groups are made using

specifies the routing path of a PDU.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

PduRRoutingPathGroup 0..\*

<span id="page-105-0"></span>**10.2.6 PduRRoutingPath**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 1 .. 255 *Default value* --

*Multiplicity* true *Post-Build Variant Value* true

*Post-Build Variant* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_PduR\_00248 :**  *Container Name* PduRRoutingPath

*SWS Item* **ECUC\_PduR\_00356 :**  *Name* PduRQueueDepth *Parent Container* PduRRoutingPath

*Type* EcucIntegerParamDef

*Multiplicity Configuration* 

*Included Containers* 

*Class* 

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

When configured, it enables on-the-fly routing and defines the number of

The PduRouter shall ensure that a buffer is allocated for this routing path

bytes which must have been received before transmission on the

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

communication interface gatewaying, and for transport protocol

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter is only relevant for TP routings.

destination bus may start.

When omitted, direct TP routing is enforced.

which is at least as large as the threshold.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Reference to a buffer in the PduR. This buffer is required for

gatewaying.

*Type* Reference to [ PduRTxBuffer ]

107 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Description* -- *Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..\*

*Multiplicity* true

*Scope / Dependency* 

*Post-Build Variant* 

*SWS Item* **ECUC\_PduR\_00354 :**  *Name* PduRDestPduRRef *Parent Container* PduRRoutingPath

*SWS Item* **ECUC\_PduR\_00304 :**  *Name* PduRDestTxBufferRef *Parent Container* PduRRoutingPath

*Type* Reference to [ PduRDestPdu ]

*SWS Item* **ECUC\_PduR\_00320 :**  *Name* PduRTpThreshold *Parent Container* PduRRoutingPath

*Type* EcucIntegerParamDef

*Class* 

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

Specifies the default value of the I-PDU. Only required for gateway operation and if at least one PDU specified by PduRDestPdu uses TriggerTransmit Data provision. Represented as an array of IntegerParamDef.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

108 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This container is a subcontainer of PduRRoutingPath and specifies one destination for the PDU to be routed.

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true

*Description* -- *Multiplicity* 1

*Post-Build Variant Value* true

PduRDefaultValue 0..1

*Scope / Dependency* 

*Included Containers* 

<span id="page-107-0"></span>**10.2.7 PduRDestPdu**

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_PduR\_00353 :**  *Name* PduRSrcPduRRef *Parent Container* PduRRoutingPath

*Type* Reference to [ PduRSrcPdu ]

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_PduR\_00249 :** 

*Container Name* PduRDestPdu

*Post-Build Variant* 

*SWS Item* **ECUC\_PduR\_00352 :**  *Name* PduRRoutingPathGroupRef

*Description* Reference to routing path destinations.

*Type* Reference to [ PduRRoutingPathGroup ]

*Parent Container* PduRRoutingPath

*Class* 

the transmit function in the

the transmit function in the

PDU is shall be buffered.

I-PDU

destination module and not buffer the

destination module. The destination module will request the I-PDU using the triggerTransmit function. The I-

*Post-build time* X VARIANT-POST-BUILD

the TriggerTransmit callback function. Only required for non-TP gatewayed

PDUR\_TRIGGERTRANSMIT The PDU Router module shall call

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

dependency: In case of PDUR\_TRIGGERTRANSMIT the parameter

*Description* PDU identifier assigned by PDU Router. Used by communication interface and transport protocol modules for confirmation (PduR\_<Lo>TxConfirmation) and for TriggerTransmit

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies how data are provided: direct (as part of the Transmit call) or via

*Link time* --

*Link time* --

(PduR\_<Lo>TriggerTransmit).

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

PduRDestTxBufferRef is required.

*Range* PDUR\_DIRECT The PDU Router module shall call

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Parent Container* PduRDestPdu

*SWS Item* **ECUC\_PduR\_00289 :**  *Name* PduRDestPduDataProvision

I-PDUs.

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_PduR\_00322 :**  *Name* PduRDestPduHandleId

*Parent Container* PduRDestPdu

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

109 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Pre-compile time* X All Variants

110 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Description* This container is a subcontainer of PduRRoutingPath and specifies the

source of the PDU to be routed.

*SWS Item* **ECUC\_PduR\_00339 :** 

*Type* EcucBooleanParamDef

*Parent Container* PduRDestPdu

*Multiplicity* 1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*No Included Containers* 

<span id="page-109-0"></span>**10.2.8 PduRSrcPdu**

*Configuration Parameters* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_PduR\_00291 :**  *Name* PduRDestPduRef *Parent Container* PduRDestPdu

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_PduR\_00288 :** 

*SWS Item* **ECUC\_PduR\_00355 :**  *Name* PduRSourcePduBlockSize

*Container Name* PduRSrcPdu

*Parent Container* PduRSrcPdu

*Post-Build Variant* 

*Class* 

*Name* PduRTransmissionConfirmation

*Description* This parameter is only for communication interfaces. Transport protocol

modules have confirmed a multicast operation.

*Pre-compile time* X All Variants

*Description* Destination PDU reference; reference to unique PDU identifier which shall

related function of the destination module.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

modules will always call the TxConfirmation function.

If set the destination communication interface module will call the TxConfirmation. However the TxConfirmation may be not called due to error. So the PduR shall not block until the TxConfirmation is called.

One background for this parameter is for the PduR to know when all

be used by the PDU Router instead of the source PDU ID when calling the

*Post-build time* X VARIANT-POST-BUILD

111 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Description* Source PDU reference; reference to unique PDU identifier which shall be used for the requested PDU Router operation.

*Description* Minimum amount of buffer space required by receiving transport protocol

layer to continue reception.

*Pre-compile time* -- *Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

forwarded to the upper layer. Prerequisites: Lower layer and upper layer

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Link time* -- *Post-build time* --

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* PduRSrcPdu

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Parent Container* PduRSrcPdu

*SWS Item* **ECUC\_PduR\_00351 :**  *Name* PduRSrcPduUpTxConf

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant* 

*Class* 

*Default value* true

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_PduR\_00318 :**  *Name* PduRSrcPduRef *Parent Container* PduRSrcPdu

*SWS Item* **ECUC\_PduR\_00311 :**  *Name* PduRSourcePduHandleId

*Post-Build Variant* 

*Class* 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Value Configuration Class Pre-compile time* --

*Description* PDU identifier assigned by PDU Router.

*Value Configuration Class Pre-compile time* X All Variants

*Description* When enabled, the TxConfirmation will be

support TxConfirmation.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

112 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

PduRElementBytePosition parameter.

*Description* The default value consists of a number of elements. Each element is one

*Multiplicity* 1

*No Included Containers* 

<span id="page-111-0"></span>**10.2.9 PduRDefaultValue**

*Configuration Parameters* 

*Included Containers* 

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Description* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_PduR\_00299 :**  *Container Name* PduRDefaultValue

<span id="page-111-1"></span>**10.2.10 PduRDefaultValueElement**

*SWS Item* **ECUC\_PduR\_00300 :**  *Container Name* PduRDefaultValueElement

*SWS Item* **ECUC\_PduR\_00290 :**  *Name* PduRDefaultValueElement *Parent Container* PduRDefaultValueElement

*Type* EcucIntegerParamDef

*Container Name Multiplicity Scope / Dependency* 

array.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

TriggerTransmit Data provision.

Represented as an array of IntegerParamDef.

PduRDefaultValueElement 0..\* Each value element is represented by the element and the position in an array.

*Description* Each value element is represented by the element and the position in an

*Link time* --

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

position of this parameter in the container is specified by the

byte long and the number of elements is specified by SduLength. The

*Post-build time* X VARIANT-POST-BUILD

Specifies the default value of the I-PDU. Only required for gateway operation and if at least one PDU specified by PduRDestPdu uses

113 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* Length of the Tx buffer in bytes. This parameter limits the size of buffered

*Description* Specifies a buffer used for gatewaying via communication interfaces or

*Link time* -- *Post-build time* --

transport protocols.

routed PDUs.

*Value Configuration Class Pre-compile time* X All Variants

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*No Included Containers* 

*Post-Build Variant* 

*Class* 

<span id="page-112-0"></span>**10.2.11 PduRTxBuffer**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_PduR\_00292 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967294

*SWS Item* **ECUC\_PduR\_00336 :** 

*SWS Item* **ECUC\_PduR\_00324 :**  *Name* PduRPduMaxLength *Parent Container* PduRTxBuffer

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Container Name* PduRTxBuffer

*Parent Container* PduRDefaultValueElement

*Name* PduRDefaultValueElementBytePosition

value

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

POST-BUILD

*Description* This parameter specifies the byte position of the element within the default

dependency: When this buffer is used for TP routing path the PduRPduMaxLength has to be large enough to contain the largest

possible single frame of the source network.

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

114 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

*Scope / Dependency* scope: local

<span id="page-113-0"></span>**10.3 Published Information**

*No Included Containers* 

115 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<span id="page-114-0"></span>**11 PDU Router module design notes**

for the PDU Router module.

efficient usage of buffers.

<span id="page-114-2"></span>**11.2 Generic interfaces concept**

**11.1 Configuration parameter considerations**

<span id="page-114-1"></span>This chapter collects a set of notes that describes features of this document.

The configuration parameters listed in chapter [10](#page-90-0) contain restrictions for the parameters themselves. But no restrictions are set that affects more than one

parameter. The intention of this section is to list some of these to better understand the configuration parameters and also to allow a simpler configuration generator tool

The buffers needed for gatewaying (communication interface and transport protocol) are specified per destination in the configuration. Since no specific traffic shaping can be specified it is assumed that worst case where all I-PDUs are gatewayed at the same time. It is possible to extend the configuration with parameters that allow more

The provided and used APIs of the PDU Router module are not connected to specific busses. The API names in chapter [8.3](#page-59-0) have a generic part (<Up>, <Lo>, etc) that will

be exchanged with the name of the module using or implementing the API.

The way to identify the name is using the reference to an ECUC description, see [Figure 28.](#page-115-1) The short-name will be used in the referenced ECUC description.

Ecu Configuration Description Template

ECUCDescriptionTemplate:: EcucModuleConfigurationValues

*ARElement*

116 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

PduRTxConfirmation :EcucBooleanParamDef

PduRRetransmission :EcucBooleanParamDef

PduRUseTag :EcucBooleanParamDef

PduRCancelTransmit :EcucBooleanParamDef

PduRCommunicationInterface :EcucBooleanParamDef

PduRTransportProtocol :EcucBooleanParamDef

PduRTriggertransmit :EcucBooleanParamDef

PduRUpperModule :EcucBooleanParamDef

PduRLowerModule :EcucBooleanParamDef

PduRChangeParameterApi :EcucBooleanParamDef

PduRCancelReceive :EcucBooleanParamDef

**Figure 28 - Generic interface configuration**

<span id="page-115-1"></span>The PduRBswModules container contain parameters that describe the supported functionality (if it is communication interface, transport layer, upper layer, lower layer,

**[SWS\_PduR\_00800]** ⌈In case the lower layer module supports both TP and IF, the infixes Tp and If shall be added to the function names directly in front of the function,

The connection between the generic interface configuration of a BSW module and the I-PDUs are made using the routing paths and the I-PDU configuration in the

e.g. <Lo>\_[Tp]Transmit, PduR\_<Lo>[If]TxConfirmation. ⌋ (SRS\_PduR\_06117,

<span id="page-115-0"></span>**11.3 Example structure of Routing tables**

PduRBswModuleRef :EcucForeignReferenceDef destinationType = ECUC-MODULE-CONFIGURATION-VALUES

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

etc.) of the BSW module.

ECUC module.

SRS\_PduR\_06121, SRS\_BSW\_00310)

PduR :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PduRBswModules : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* postBuildChangeable = false

+container

Multicast using CanIf on two CAN busses

Multicast using CanIf and LinIf. Note that for LinIf this is a sporadic frame (will later be a TriggerTransmit call).

117 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

This chapter shows example structures of routing tables that contain the properties of each I-PDU. It does not specify the internals of the PDU Router but shall rather serve

Note: This chapter is by no means the recommended implementation way. The chapter focuses more on understandability than optimizing implementation.

<span id="page-116-0"></span>**11.3.1 Transmission and multicast via communication interface modules**

**PduR\_ComTransmit (PduIdType id,const PduInfoType\* info)**

The first three entries represent normal PDU transmit operations from Com via CanIf or FrIf respectively, the remaining two entries are related to multicast PDU transmit operations from COM module to two different CAN busses and COM module to LinIf and CanIf. For the latter an internal PDU Router function (MultiIf\_Transmit) and an

Routing table used by PduR\_ComTransmit for I-PDUs transmitted by COM:

*id TargetFctPtr TargetPduId Description* CanIf\_Tansmit 0 Transmission on CanIf FrIf\_Transmit 0 Transmission on FrIf CanIf\_Tansmit 1 Transmission on CanIf

> 0 2

> 2 3

The destination module will confirm the transmission of the I-PDU using the configured I-PDU id, and it might not be the same as in the transmit call.

as example for better understanding of APIs and I-PDUs.

The IpduM is not considered by these examples.

3 CanIf\_Transmit

4 LinIf\_Transmit

CanIf\_Transmit

CanIf\_Transmit

additional routing table is used.

Routed to COM and gatewayed to CanIf

Gatewayed to CanIf and to LinIf. In the LinIf case the LinIf will later call TriggerTransmit. The PDU Router ill not call LinIf\_Transmit

118 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<span id="page-117-0"></span>**11.3.2 Reception and gateway via communication interface modules**

the lower layer communication interfaces:

CanIf\_Transmit

LIN

<span id="page-117-1"></span>**11.4 Configuration generator**

produce .c and .h files containing the configuration.

1 Com\_RxIndication

2 CanIf\_Transmit

efficient as possible:

Gateway

Transport protocol

FIFO queue handling

Communication interfaces

considered:

Routing table used by PduR\_<Lo>RxIndication for receiving I-PDUs received from

**PduR\_<Lo>RxIndication (PduIdType id, const PduInfoType\* info)**

0 1

1 2

The PDU Router configuration generator will take the ECU configuration description XML file containing the PDU Router configuration as input. And the generator will

One aim of the configuration generator is to allow the generator to produced an efficient PDU Router module implementation. Since the PDU Router module is a central module it is important that the final executable including configuration is

**[SWS\_PduR\_00764]** ⌈The PDU Router module generator shall be able to optimize away features based on if they are used or not. At least following features shall be

One part of the job made by the generator is to lookup all routing paths and produces the correct look-up tables and the correct APIs to be used. Here are some examples

how the generator may handle the routing paths. ⌋ (SRS\_PduR\_06020)

*id TargetFctPtr1 TargetPduId Description* 0 Com\_RxIndication 0 Routed to COM module

> Pdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PduRSrcPduRef : EcucReferenceDef

+reference

+parameter

+parameter

+reference

+parameter

+reference

+destination

+destination

PduRSourcePduHandleId : EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

PduRRoutingPathGroupRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> CanIfRxPduId : EcucIntegerParamDef symbolicNameValue = true upperMultiplicity = 1 lowerMultiplicity = 1 min = 0 max = 4294967295 CanIfRxPduRef : EcucReferenceDef

ComPduIdRef : EcucReferenceDef

+reference +destination

ComIPduHandleId : EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 symbolicNameValue = true min = 0 max = 65535

119 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

**PduR\_<user>IfRxIndication (PduIdType id, const PduInfoType\* info)**

<span id="page-118-0"></span>**11.4.1 CanIf and COM routing path example**

PduRDestPdu : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

CanIfInitCfg : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

PduRSrcPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+container

+subContainer

+subContainer

PduRRoutingPath : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

ComConfig :EcucParamConfContainerDef

forwarded by the COM module is handled.

Com :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PduRRoutingPaths : EcucParamConfContainerDef

<span id="page-118-1"></span>CanIf :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

APIs to be used:

PduR\_COM.h

+container

This is an example that shows how an I-PDU received by the CanIf module and

In [Figure 29](#page-118-1) the configuration of CanId, COM and PDU Router is shown. The PDU Router has a routing path with a source I-PDU (SrcPduRef) and destination I-PDU (DestPduRef). When following the I-PDU SrcPduRef it is found that the CanIf PduIdRef is pointing at the same I-PDU in the ECUC. The DestPduRef is followed and it is found that COM PduIdRef is pointing at the same I-PDU in the ECUC.

> ComIPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

The CanIfCanRxPduId reveals the I-PDU ID for the source I-PDU and the

The shortname of the CanIf module and the COM module (and that the I-PDU is transported on a communication interface module) will generate the routing table and

*id Source TargetPduId Destination* 12 CanIf\_RxIndication 13 Com\_RxIndication

ComIPduHandleId reveals the I-PDU ID for the destination I-PDU.

void PduR\_ComRxIndication(PduIdType id, PduInfoType\* info);

+destination

+destination

+reference

+reference

PduRSrcPduRRef : EcucReferenceDef

PduRDestPduRRef : EcucReferenceDef

CanIfRxPduCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 29: PDU Router, CanIf and COM configuration example**

120 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

PduR\_CanIf.h

considered.

crossed.

optimization (if source code is used):

<span id="page-119-0"></span>**11.5 Post-build considerations**

specific memory constraints if needed.

void PduR\_CanIfRxIndication(PduIdType id, const PduInfoType\* info);

#define PduR\_CanIfRxIndication PduR\_ComRxIndication

If the zero-cost-operation is enabled and the CanId module is only forwarding

(through PDU Router module) to the COM module, the generator may generate the

This section describes some important behavior when using the post-build variant of the PDU Router. It contains no requirements, just important issues that need to be

NVRAM and RAM memory size can potentially grow if a new post-build configuration is downloaded into the ECU. Estimation at design time must be done to allow such grow so other areas are not overwritten (in case of RAM) or memory borders are not

It is not possible to configure restrictions/locations/etc of memory in the PDUR module configuration since this is implementation specific and relitevly difficult to implement (pre-compile and link-time does not really need this). It is recommended for implementations of PDUR module generators to extend the configuration with

121 of 121 Document ID 035: AUTOSAR\_SWS\_PDURouter - AUTOSAR confidential -

<span id="page-120-0"></span>**12 Not applicable requirements**

**[SWS\_PduR\_00777]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00425, SRS\_BSW\_00432, SRS\_BSW\_00336, SRS\_BSW\_00417, SRS\_BSW\_00386, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00343, SRS\_BSW\_00160, SRS\_BSW\_00413, SRS\_BSW\_00335, SRS\_BSW\_00447, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00439, SRS\_BSW\_00449, SRS\_BSW\_00357, SRS\_BSW\_00172, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_PduR\_06055, SRS\_PduR\_06056, SRS\_PduR\_06061, SRS\_PduR\_06098, SRS\_PduR\_06099, SRS\_PduR\_06077, SRS\_PduR\_06064, SRS\_PduR\_06089)