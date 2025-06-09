Manager for SAE J1939

 Cleaned up EcuC diagrams Improved service port tables

Final to published

Improved name of

Clarified availability of

Request2 support

timeout

users

ACKM

General

service ports

Changed Document Status from

J1939Rm\_ComRxIpduCallout Harmonized J1939RM\_E\_UNINIT Routing of RQST/RQST2/ACKM

J1939Rm\_ComRxIpduCallout Added internal feedback of ACKM Clarification of extIdInfo parameter

and underlying standard Improved parameter checks

 Improved handling of meta data Reliable TxConfirmation replaces

Separate configuration of different

Fixed names and signatures of

Support for explicit broadcast of

 Improved interaction with COM Harmonized with SWS BSW

Introduction of further error classes

Changed header file structure

1 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of a Request

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Identification No** 611

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

Fixed UserType Enum

and transmitted PGNs

state handling

Initial Release

names

 Clarified availability of callbacks Standardized callback header

 Additional development error for function parameter checks

Clarification of Request timeout and

Separate configuration of received

Removed change documentation

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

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

3 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

10.1.16 [J1939RmRteUser..............................................................................](#page-81-0) 82 10.1.17 J1939RmComUser [............................................................................](#page-84-0) 85 10.1.18 J1939RmComIPdu [............................................................................](#page-84-1) 85 10.2 [Published Information...............................................................................](#page-86-0) 87

6 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Introduction and functional overview**

group.

used.

200ms.

 1

nature.

the following extensions:

same PG from multiple ECUs.

<span id="page-6-2"></span>**1.2 J1939 Request Manager BSW Module**

multiplexed message.

<span id="page-6-3"></span>resulting PG or acknowledgement.

**1.3 J1939 Terminology**

<span id="page-6-1"></span>AUTOSAR Basic Software module J1939 Request Manager.

**1.1 Request Management according to SAE J1939**

with PDU1 format, the destination address is set accordingly<sup>1</sup>

This specification specifies the functionality, API and the configuration of the

J1939 defines a special parameter group (PG) called Request (RQST, PGN = 0x0EA00), which may be used to request transmission of any other parameter group. The Request parameter group just contains the PGN of the requested parameter

Depending on the destination address used by the Request PG, the response must be sent directly to the requesting ECU, or to all ECU. For short parameter groups

groups the suitable transport protocol mode (BAM or CMDT, see [\[9\]](#page-9-2) and [\[18\]\)](#page-10-2) is

Depending on the requested parameter group and the destination address of the Request PG, ECUs answer either with the requested parameter group, with the special Acknowledgement parameter group (ACKM, PGN = 0x0E800), or not at all. Finally, J1939 defines that the response to a Request will be expected within 1.25s after the Request was sent. The responding node is required to answer within

Besides the Request PG, J1939 also defines a Request2 PG (RQST2, PGN=0xC900). The behavior of this PG is identical to that of the Request PG, with

A transmission with the transfer function can be requested to provide the

Extended identifier bytes can be specified to request a defined layout of a

The J1939 Request Manager (J1939Rm) handles received and transmitted Request, Request2, and Acknowledgement PGs. It natively supports handling of incoming requests for address claim and is configurable to support incoming requests for diagnostic and other J1939 PGNs. Unknown incoming requests are answered with a

The J1939Rm also supports transmission of requests and timeout supervision for the

The terminology of J1939 differs noticeably from the usual AUTOSAR terminology. For consistency reasons, this introduction used the terms of the J1939 specification,

negative Acknowledgement PG if they address a specific destination address.

7 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

Short parameter groups with PDU2 format have no destination address, they are broadcast PGs by

AUTOSAR CP R19-11

, for large parameter

while the remainder of this specification will use terms that are more common within

AUTOSAR:

- 'I-PDU' replaces 'parameter group'

8 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

BSW Basic Software (module)

PG Parameter Group

*Description:*

AC J1939 AddressClaimed PG (PGN = 0x0EE00)

ACKM J1939 Acknowledgement PG (PGN = 0x0E800)

PDUF PDU Format, the middle byte of the 18 bit PGN PDUS PDU Specific, the lower byte of the 18 bit PGN

SW-C AUTOSAR Software Component (of the Application)

RQST J1939 Request PG (PGN = 0x0EA00) RQST2 J1939 Request2 PG (PGN = 0x0C900) RTE AUTOSAR Runtime Environment

XFER J1939 Transfer PG (PGN = 0x0CA00)

ACK J1939 Acknowledgement PG (ACKM) with control byte set to 0

DET Default Error Tracer, supports development and runtime error reporting

EDP Extended Data Page, the second bit (after MSB) of the 18 bit PGN NACK J1939 Acknowledgement PG (ACKM) with control byte set to 1

PGN Parameter Group Number (18 bits, contains EDP, DP, PDUF, PDUS)

CA Controller Application, role of an ECU tied to one address

DP Data Page, the most significant bit (MSB) of the 18 bit PGN

*Abbreviation / Acronym:*

9 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

<span id="page-9-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_TPS\_SystemTemplate.pdf

[8] Specification of CAN Interface AUTOSAR\_SWS\_CANInterface.pdf

[10] Specification of PDU Router AUTOSAR\_SWS\_PDURouter.pdf

AUTOSAR\_SWS\_COM.pdf

[11] Specification of Communication

[14] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[15] Specification of BSW Scheduler AUTOSAR\_SWS\_BSWScheduler.pdf

AUTOSAR\_SRS\_J1939.pdf

[7] System Template

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

<span id="page-9-3"></span>[4] General Specification of Basic Software Modules

[5] Requirements on BSW Modules for SAE J1939

[6] Specification of Communication Stack Types AUTOSAR\_SWS\_CommunicationStackTypes.pdf

<span id="page-9-2"></span>[9] Specification of a Transport Layer for SAE J1939 AUTOSAR\_SWS\_SAEJ1939TransportLayer.pdf

<span id="page-9-4"></span>[12] Specification of Network Management for SAE J1939 AUTOSAR\_SWS\_SAEJ1939NetworkManagement.pdf

<span id="page-9-1"></span>**3.1 Input documents**

10 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

[13] Specification of a Diagnostic Communication Manager for SAE J1939

AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager.pdf

[16] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[17] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

<span id="page-10-0"></span>**3.2 Related standards and norms**

<span id="page-10-2"></span><span id="page-10-1"></span>[18] J1939-21 MAR2016, Data Link Layer

required specification for SAE J1939 Transport Layer.

**3.3 Related specification**

11 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[4\]](#page-9-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for the SAE J1939 Request Manager.

The J1939 Request Manager only implements Request, Request2, and

J1939 is developed by the SAE as a standard for heavy-duty on-highway, farming,

and construction vehicles. It is not applicable to passenger cars or light trucks.

<span id="page-11-2"></span>Acknowledgement PGs. It does not provide support for the Transfer PG.

<span id="page-11-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

<span id="page-11-1"></span>**4.1 Limitations**

12 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

The J1939 Request Manager (J1939Rm) has interfaces towards COM, the PDU Router (PduR), the J1939 Network Management module (J1939Nm), the J1939 Diagnostic Communication Management module (J1939Dcm), the Default Error Tracer (DET), and application software components (SW-Cs) via the AUTOSAR

The J1939 Request Manager includes header files of COM, J1939Nm, J1939Dcm,

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

Besides the files defined in section 5.1.7 "Header file structure" of the SWS BSW General [\[4\],](#page-9-3) the J1939 Request Manager needs to include the files defined below.

[SWS\_J1939Rm\_00114] ⌈J1939Rm shall include the header file Com.h if at least one

[SWS\_J1939Rm\_00111] ⌈J1939Rm shall include the header file J1939Nm.h if at

[SWS\_J1939Rm\_00112] ⌈J1939Rm shall include the header file J1939Dcm.h if at

[SWS\_J1939Rm\_00113] ⌈J1939Rm shall include a header file named

Please note: Complex driver (CDD) APIs use the module prefix configured by the

<apiServicePrefix>\_Cbk.h for every configured J1939RmCddUser.⌋ ()

Runtime Environment (RTE). It also supports Complex Drivers (CDD).

<span id="page-12-0"></span>**5 Dependencies to other modules**

<span id="page-12-1"></span>PduR, DET, CDDs, and the RTE.

**5.1 File structure**

<span id="page-12-3"></span>[\[4\].](#page-9-3)

<span id="page-12-2"></span>**5.1.1 Code file structure**

**5.1.2 Header file structure**

J1939RmComUser is configured.⌋ ()

least one J1939RmNmUser is configured.⌋ ()

least one J1939RmDcmUser is configured.⌋ ()

apiServicePrefix of the CDD's module description file.

13 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

SWS\_J1939Rm\_00012, SWS\_J1939Rm\_00037,

SWS\_J1939Rm\_00013, SWS\_J1939Rm\_00038

SWS\_J1939Rm\_00002, SWS\_J1939Rm\_00003, SWS\_J1939Rm\_00007, SWS\_J1939Rm\_00008, SWS\_J1939Rm\_00063, SWS\_J1939Rm\_00100, SWS\_J1939Rm\_00107, SWS\_J1939Rm\_00115,

SWS\_J1939Rm\_00026, SWS\_J1939Rm\_00027, SWS\_J1939Rm\_00028, SWS\_J1939Rm\_00064, SWS\_J1939Rm\_00066, SWS\_J1939Rm\_00101, SWS\_J1939Rm\_00106, SWS\_J1939Rm\_00126

SWS\_J1939Rm\_00016, SWS\_J1939Rm\_00021, SWS\_J1939Rm\_00022, SWS\_J1939Rm\_00023, SWS\_J1939Rm\_00025, SWS\_J1939Rm\_00054, SWS\_J1939Rm\_00097, SWS\_J1939Rm\_00104,

SWS\_J1939Rm\_00008, SWS\_J1939Rm\_00009, SWS\_J1939Rm\_00018, SWS\_J1939Rm\_00019, SWS\_J1939Rm\_00020, SWS\_J1939Rm\_00056, SWS\_J1939Rm\_00098, SWS\_J1939Rm\_00103

SWS\_J1939Rm\_00017, SWS\_J1939Rm\_00024, SWS\_J1939Rm\_00029, SWS\_J1939Rm\_00030, SWS\_J1939Rm\_00055, SWS\_J1939Rm\_00065, SWS\_J1939Rm\_00099, SWS\_J1939Rm\_00102, SWS\_J1939Rm\_00105, SWS\_J1939Rm\_00108

SWS\_J1939Rm\_00127, SWS\_J1939Rm\_00128,

SWS\_J1939Rm\_00039

SWS\_J1939Rm\_00073

SWS\_J1939Rm\_00116

SWS\_J1939Rm\_00118

SWS\_J1939Rm\_00129

<span id="page-13-0"></span>**6 Requirements traceability**

SRS\_BSW\_00407 Each BSW module shall

SRS\_J1939\_00012 The J1939 Request Manager

SRS\_J1939\_00013 The J1939 Request Manager

SRS\_J1939\_00014 The J1939 Request Manager

destinations

SRS\_J1939\_00015 The J1939 Request Manager

SRS\_J1939\_00016 The J1939 Request Manager

messages

SRS\_J1939\_00017 The J1939 Request Manager

SRS\_J1939\_00026 The J1939 Request Manager

requests

SRS\_J1939\_00050 The J1939 Request Manager

transmission of

shall support timeout supervision for outgoing

**Requirement Description Satisfied by**

provide a function to read out the version information of a

shall provide an interface for

shall provide an interface for

dedicated module implementation

module initialization

module shutdown

shall forward incoming requests to configured

shall forward incoming acknowledgements to configured destinations

shall provide an interface for transmission of request

shall provide an interface for

acknowledgement messages

shall route incoming requests and acknowledgements to connected channels

14 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

This chapter defines the behavior of the J1939 Request Manager. The API of the

On one side, the J1939 Request Manager is responsible for routing incoming RQST and RQST2 PGs to the correct destination, and to provide an infrastructure for

On the other side, the J1939 Request Manager also provides an infrastructure to send RQST and RQST2 PGs, and to supervise timeout of the response(s), including

The J1939 Request Manager uses meta data items of type CAN\_ID\_32 of the received and transmitted ACKM and RQST PGs to access the source address, the

[SWS\_J1939Rm\_00119] ⌈Meta data items of type CAN\_ID\_32 contain the source

[SWS\_J1939Rm\_00120] ⌈Meta data items of type CAN\_ID\_32 contain the

[SWS\_J1939Rm\_00121] ⌈Meta data items of type CAN\_ID\_32 contain the priority in the bits 2-4 of the first (most significant) byte, where bit 0 is the least significant bit of

This section contains description of auxiliary functionality of the J1939 Request

The J1939 Request Manager is initialized via J1939Rm\_Init, and de-initialized via J1939Rm\_DeInit. Except for J1939Rm\_GetVersionInfo and J1939Rm\_Init, the API functions of the J1939 Request Manager may only be called after the module has

[SWS\_J1939Rm\_00012] ⌈A call to J1939Rm\_Init initializes all internal variables and

[SWS\_J1939Rm\_00013] ⌈A call to J1939Rm\_DeInit sets the J1939 Request

sets the J1939 Request Manager to the initialized state.⌋ (SRS\_J1939\_00012)

Manager back to the uninitialized state.⌋ (SRS\_J1939\_00013)

destination address, and the priority which are encoded in the CAN ID.

<span id="page-14-1"></span>module is defined in chapter [8,](#page-24-0) while the configuration is defined in chapter [10.](#page-58-0)

<span id="page-14-0"></span>**7 Functional specification**

sending responding ACKM PGs.

but not limited to ACKM PGs.

address in the fourth (least significant) byte.⌋ ()

destination address in the third byte.⌋ ()

**7.2 Module Handling**

**7.2.1 Initialization**

been properly initialized.

**7.1 Overview**

<span id="page-14-2"></span>a byte.⌋ ()

<span id="page-14-3"></span>Manager.

15 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

[SWS\_J1939Rm\_00011] ⌈When J1939Rm\_Init is called in initialized state, the J1939 Request Manager shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code J1939RM\_E\_REINIT if DET reporting is enabled

To be able to measure times, the J1939 Request Manager is triggered cyclically via

[SWS\_J1939Rm\_00072] ⌈The J1939 Request Manager shall use the

In general, request handling is only active when the ECU is online (see [\[12\]](#page-9-4) for details). The exceptions to this rule are received and transmitted requests for the AddressClaimed PG, which must be possible in all cases. The J1939 Request Manager provides an API that is used by the BSW Mode Manager (BswM) to notify

[SWS\_J1939Rm\_00073] ⌈During initialization via J1939Rm\_Init, the J1939 Request Manager assumes the offline state for all nodes on all channels.⌋

[SWS\_J1939Rm\_00014] ⌈A call to J1939Rm\_SetState sets the state of a node's

[SWS\_J1939Rm\_00015] ⌈In the offline state, the J1939 Request Manager only processes requests for the AddressClaimed PG, while timeout supervision and

The J1939 Request Manager receives request PGs (RQST and RQST2) via J1939Rm\_RxIndication from the CAN Interface. The J1939 Request Manager shall use the meta data item type CAN\_ID\_32 to be able to identify the sender, the

[SWS\_J1939Rm\_00122] ⌈The J1939 Request Manager shall use a meta data item of type CAN\_ID\_32 to determine the source address, destination address, and priority

[SWS\_J1939Rm\_00007] ⌈The J1939 Request Manager shall only accept requests addressed to the whole network (global DA), or to one of the configured addresses of

<span id="page-15-0"></span>(see J1939RmDevErrorDetect).⌋ ()

the J1939Rm\_MainFunction.

the J1939 communication state.

channel to online or offline.⌋ ()

**7.4 Reception of Requests**

of received Request PGs.⌋ ()

(SRS\_J1939\_00012)

**7.2.2 Timing Related Functionality**

<span id="page-15-1"></span>J1939Rm\_MainFunction for timing related purposes.⌋ ()

<span id="page-15-2"></span>acknowledgement handling are completely disabled.⌋ ()

destination address, and the priority of the request.

the ECU (see J1939RmNmNodeRef).⌋ (SRS\_J1939\_00014)

**7.3 Communication State Handling**

16 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

Requests for the AddressClaimed PG (AC, PGN = 0x0EE00) always go to the J1939 Network Management module. Requests for the DMx PGs (DM01 to DM57) always

go to the J1939 Diagnostic Communication Manager, the destination of these and

Besides forwarding to the J1939 Network Management module, the J1939 Diagnostic Communication Manager, and CDDs, the J1939 Request Manager can

Forwarding to other BSW modules is done via the generic callout function <User>\_RequestIndication (see section [8.6.3.1\)](#page-36-1). Forwarding to SW-C uses a dedicated service port function with the same signature as the

[SWS\_J1939Rm\_00002] ⌈When J1939Rm\_RxIndication is called by the PDU Router to indicate reception of a request, and the requested PGN is configured via J1939RmUserRequestPGN to trigger either the J1939 Diagnostic Communication Manager or a CDD, the J1939 Request Manager shall call the corresponding

[SWS\_J1939Rm\_00116] ⌈When J1939Rm\_RxIndication is called by the PDU Router to indicate reception of a request, and the requested PGN is AddressClaimed (AC, 0xEE00), the J1939 Request Manager shall call J1939Nm\_RequestIndication.⌋

[SWS\_J1939Rm\_00003] ⌈When J1939Rm\_RxIndication is called by the PDU Router to indicate reception of a request, and the requested PGN is configured via J1939RmUserRequestPGN to be forwarded to the RTE, the J1939 Request Manager

If COM is configured as destination for the request of a certain PGN, the J1939 Request Manager will prepare the MetaData, and request COM to send the PDU with the MetaData provided via Com\_TriggerIPDUSendWithMetaData. This sequence is

[SWS\_J1939Rm\_00115] ⌈When J1939Rm\_RxIndication is called by the PDU Router to indicate reception of a request, and the requested PGN is configured via J1939RmComIPduPGN to be handled via COM, and when the extended identifier bytes of an RQST2 match the multiplexor values of a multiplexed message, the J1939 Request Manager shall prepare the MetaData from the given information and provide it to COM via Com\_TriggerIPDUSendWithMetaData together with the PduId of the transmitted COM I-PDU referenced by J1939RmComIPduRef.⌋

<span id="page-16-1"></span>shall call the corresponding service port function.⌋ (SRS\_J1939\_00014)

<span id="page-16-0"></span>also forward requests to SW-Cs, and trigger COM to send requested PGs.

other PGNs is configured via J1939RmUserRequestPGN.

<User>\_RequestIndication.⌋ (SRS\_J1939\_00014)

**7.4.1 Request Forwarding**

<User>\_RequestIndication.

(SRS\_J1939\_00014)

shown in [Figure 3.](#page-54-1)

(SRS\_J1939\_00014)

**7.4.2 Request Handling via COM**

17 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

The J1939 Request Manager shall respond to requests for unknown PGNs with a

[SWS\_J1939Rm\_00008] ⌈When J1939Rm\_RxIndication is called by the PDU Router to indicate reception of a request, and the requested PGN or the requested extended identifier bytes are not configured, and the destination address is not the broadcast address, the J1939 Request Manager shall call PduR\_J1939RmTransmit to send a

For unknown PGNs, the J1939 Request Manager transmits a negative acknowledgement by itself (see section [7.4.3](#page-17-0) above). Modules that receive requests from the J1939 Request Manager may use the API J1939Rm\_SendAck to transmit the acknowledgement variants defined by the J1939 standard (see section 5.4.4 in

The Acknowledgement PG is supposed to have a fixed destination address (FF16), configured via CanIfTxPduCanId in the CAN Interface. The J1939 Request Manager shall use the meta data item type CAN\_ID\_32 so that it can modify the priority and

[SWS\_J1939Rm\_00009] ⌈When a BSW module, a CDD, or an SW-C (via service port and RTE) calls J1939Rm\_SendAck, the J1939 Request Manager shall call PduR\_J1939RmTransmit to send the required acknowledgement.⌋

[SWS\_J1939Rm\_00123] ⌈The J1939 Request Manager shall use a meta data item of type CAN\_ID\_32 to provide the source address and priority of transmitted

There is only one I-PDU available to send Acknowledgement PGs. Still, it must be ensured, that no Acknowledgement PG is lost, even when a new transmission is initiated while this I-PDU is already occupied by another transmission. To achieve

[SWS\_J1939Rm\_00018] ⌈Transmission requests for the Acknowledgement PG shall be queued when a previous transmission of this PG is still pending. The size of this

[SWS\_J1939Rm\_00019] ⌈The J1939 Request Manager shall use the J1939Rm\_TxConfirmation with result E\_OK of the associated I-PDU to trigger

this, the J1939 Request Manager needs to queue Acknowledgement PGs.

queue is determined by J1939RmAckQueueSize.⌋ (SRS\_J1939\_00017)

transmission of pending Acknowledgement PGs.⌋ (SRS\_J1939\_00017)

NACK, but only when the request was sent to a specific destination address.

<span id="page-17-1"></span>negative acknowledgement (NACK).⌋ (SRS\_J1939\_00014, SRS\_J1939\_00017)

[\[18\]](#page-10-2) and description of the API J1939Rm\_SendAck in section [8.3.7\)](#page-30-0).

<span id="page-17-0"></span>**7.4.3 Request of Unknown PGNs**

source address.

(SRS\_J1939\_00017)

Acknowledgement PGs.⌋ ()

queue.⌋ (SRS\_J1939\_00017)

**7.5 Transmission of Acknowledgements**

18 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

[SWS\_J1939Rm\_00020] ⌈If the J1939Rm\_TxConfirmation is called with result E\_NOT\_OK, the J1939 Request Manager shall flush the Acknowledgement PG

The acknowledgement type (Control byte), the extended identifier bytes, and the Address parameter of the Acknowledgement PG are set according to the arguments of the J1939Rm\_SendAck function, as described in section [8.3.7.](#page-30-0) The destination

[SWS\_J1939Rm\_00126] ⌈When an acknowledgement is sent, it shall also be handled internally as if it was received via J1939Rm\_RxIndication.⌋

As stated in section [7.1,](#page-14-1) the J1939 Request Manager also supports transmission of requests, reception of responding acknowledgements, and timeout supervision for

To trigger the transmission of a request, the J1939 Request Manager provides the

The J1939 Request Manager shall use the meta data item type CAN\_ID\_32 to be able to set the priority and the source and destination address freely. The CAN Interface must be configured such that the PDUF and data page bits are fixed, while

[SWS\_J1939Rm\_00016] ⌈When a BSW module, a CDD, or an SW-C (via service port and RTE) calls J1939Rm\_SendRequest, the J1939 Request Manager shall call

[SWS\_J1939Rm\_00117] ⌈When no extended identifier bytes are provided with J1939Rm\_SendRequest, J1939Rm shall send an RQST PG. When one or more

[SWS\_J1939Rm\_00124] ⌈The J1939 Request Manager shall use a meta data item of type CAN\_ID\_32 to provide the source address, destination address, and priority of

There is only one I-PDU available to send Request PGs, and one for Request2 PGs. Still, it must be ensured that no request PG is lost, even when a new transmission is initiated while this I-PDU is already occupied by another transmission. To achieve

[SWS\_J1939Rm\_00021] ⌈Transmission requests for the Request PG shall be queued when a previous transmission of this PG is still pending. The size of this

[SWS\_J1939Rm\_00118] ⌈Transmission requests for the Request2 PG shall be queued when a previous transmission of this PG is still pending. The size of this

queue is determined by J1939RmRequestQueueSize.⌋ (SRS\_J1939\_00016)

queue is determined by J1939RmRequest2QueueSize.⌋ (SRS\_J1939\_00016)

PduR\_J1939RmTransmit to send the request.⌋ (SRS\_J1939\_00016)

extended identifier bytes are provided, an RQST2 PG shall be sent.⌋ ()

this, the J1939 Request Manager needs to queue request PGs.

address is always the global address, as defined in [\[18\].](#page-10-2)

<span id="page-18-0"></span>(SRS\_J1939\_00015)

the responses.

**7.6 Transmission of Requests**

the remaining bits of the CAN ID are variable.

API J1939Rm\_SendRequest.

transmitted Request PGs.⌋ ()

19 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

[SWS\_J1939Rm\_00022] ⌈The J1939 Request Manager shall use the J1939Rm\_TxConfirmation with result E\_OK of the associated I-PDU to trigger

[SWS\_J1939Rm\_00023] ⌈If the J1939Rm\_TxConfirmation is called with result E\_NOT\_OK, the J1939 Request Manager shall flush the corresponding request PG

To be able to do timeout supervision, the J1939 Request Manager needs to remember the initiator, the destination address, extended identifier bytes, and the

[SWS\_J1939Rm\_00024] ⌈When J1939Rm\_SendRequest is called with the parameter checkTimeout set to TRUE and a destination address that is not the broadcast address (0xff), and timeout handling is enabled for the caller via J1939RmUserTimeoutSupervision: The J1939 Request Manager shall store (separately for each node) the calling module's user ID, the PGN, extended identifier bytes, the source address, and the destination address of the request.⌋

Finally, requests to the global address must also be handled internally as described

[SWS\_J1939Rm\_00025] ⌈When a request is sent with the global destination address, it shall also be handled internally as if it was received via J1939Rm\_RxIndication.⌋

The J1939 Request Manager receives Acknowledgement PGs (ACKM) via J1939Rm\_RxIndication from the CAN Interface. The J1939 Request Manager shall use the meta data item type CAN\_ID\_32 to be able to identify the priority and the

[SWS\_J1939Rm\_00125] ⌈The J1939 Request Manager shall use a meta data item of type CAN\_ID\_32 to determine the source address and priority of received

[SWS\_J1939Rm\_00026] ⌈The J1939 Request Manager shall only accept acknowledgements where the AddressAcknowledged is set to one of the configured

The scheduling of received Acknowledgement PGs is configured similarly to the Request PG, see section [7.4.1,](#page-16-0) but the destinations are restricted to CDD and Application, because the J1939Nm and the J1939Dcm currently do not need to

addresses of the ECU (see J1939RmNmNodeRef).⌋ (SRS\_J1939\_00015)

transmission of pending Request and Request2 PGs.⌋ (SRS\_J1939\_00016)

queue.⌋ (SRS\_J1939\_00016)

PGN of the request.

(SRS\_J1939\_00026)

<span id="page-19-0"></span>(SRS\_J1939\_00016)

**7.7 Reception of Acknowledgements**

sender of the acknowledgement.

request any information from other ECUs.

Acknowledgement PGs.⌋ ()

in section [7.4.](#page-15-2)

20 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

[SWS\_J1939Rm\_00066] ⌈When J1939Rm\_RxIndication is called by the PDU Router to indicate reception of an acknowledgement which matches a pending request

(acknowledged PGN, source address, acknowledged address), the J1939 Request Manager shall call the <User>\_AckIndication or the service port function

[SWS\_J1939Rm\_00027] ⌈When J1939Rm\_RxIndication is called by the PDU Router to indicate reception of an acknowledgement which does not match a pending request, and the acknowledged PGN is configured via J1939RmUserAckPGN to trigger a CDD, the J1939 Request Manager shall call the corresponding

[SWS\_J1939Rm\_00028] ⌈When J1939Rm\_RxIndication is called by the PDU Router to indicate reception of an acknowledgement which does not match a pending request, and the acknowledged PGN is configured via J1939RmUserAckPGN to be forwarded to the RTE, the J1939 Request Manager shall call the corresponding

The SAE J1939 specification [\[18\]](#page-10-2) defines a maximum delay of 200ms for the answer to a request. This delay is not supervised by the J1939 Request Manager. On the other hand, the timeout of 1.25s for the reception of the answer to a request will be supervised by the J1939 Request Manager, if configured accordingly via J1939RmUserTimeoutSupervision. In that case, when the request is transmitted, the timer is started and the request data is stored as described in

[SWS\_J1939Rm\_00017] ⌈If timeout supervision is enabled for the caller of J1939Rm\_SendRequest via J1939RmUserTimeoutSupervision, and the parameter checkTimeout is TRUE, and the destination address is not the broadcast address (0xff): The J1939 Request Manager shall start timeout supervision.⌋

[SWS\_J1939Rm\_00029] ⌈When an acknowledgement matching the request is received, when a configured COM RxIPduCallout is triggered which matches the request, or when a CDD or an application SW-C calls J1939Rm\_CancelRequestTimeout, the timeout supervision of the request is

[SWS\_J1939Rm\_00030] ⌈If the timeout supervision for a request reaches 1.25s, the J1939 Request Manager shall call the <User>\_RequestTimeoutIndication corresponding to the userId parameter of the initial J1939Rm\_SendRequest.⌋

corresponding to the stored user ID.⌋ (SRS\_J1939\_00015)

<User>\_AckIndication.⌋ (SRS\_J1939\_00015)

<span id="page-20-0"></span>service port function.⌋ (SRS\_J1939\_00015)

**7.8 Timeout Supervision**

[SWS\_J1939Rm\_00024].

(SRS\_J1939\_00026)

<span id="page-20-1"></span>(SRS\_J1939\_00026)

stopped.⌋ (SRS\_J1939\_00026)

21 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

Depending on the configuration of J1939NmSharedAddressSpace and J1939NmExternalNodeGatewayedChannelRef referring to J1939NmChannels that reference the same ComMChannels as the J1939RmChannels, the Request,

**7.9 Routing of Requests and Acknowledgements**

Request2, and Acknowledgement messages need to be routed from one

[SWS\_J1939Rm\_00127] ⌈If J1939RmGatewaySupport is enabled, and a J1939RmChannel is linked to another J1939RmChannel via a J1939NmSharedAddressSpace: All Request, Request2, and Acknowledgement messages that are received on the first J1939RmChannel shall be forwarded to the

Note: The complete path between two J1939RmChannels linked via a

J1939RmChannel -> J1939RmComMNetworkHandleRef -> ComMChannel <- J1939NmComMNetworkHandleRef <- J1939NmChannel <- J1939NmSharedChannelRef <- J1939NmSharedAddressSpace -> J1939NmSharedChannelRef -> J1939NmChannel -> J1939NmComMNetworkHandleRef -> ComMChannel <-

[SWS\_J1939Rm\_00128] ⌈If J1939RmGatewaySupport is enabled, and a J1939RmChannel is referenced by another J1939RmChannel via a J1939NmExternalNodeGatewayedChannelRef: All Request, Request2, and Acknowledgement messages that are received on the first J1939Rm shall be

Note: The complete path between two J1939RmChannels linked via a

J1939RmChannel -> J1939RmComMNetworkHandleRef -> ComMChannel <- J1939NmComMNetworkHandleRef <- J1939NmChannel <- J1939NmExternalNodeGatewayedChannelRef <- J1939NmExternalNode -> J1939NmExternalNodeChannelRef -> J1939NmChannel -> J1939NmComMNetworkHandleRef -> ComMChannel <-

[SWS\_J1939Rm\_00129] ⌈Request and Request2 messages shall only be forwarded if the destination address of the message is the global address (0xFF) or a destination address that does not correspond to any J1939NmNodePreferredAddress referenced by a J1939RmNode that references the

<span id="page-21-0"></span>J1939RmChannel on which the message was received.⌋ (SRS\_J1939\_00050)

The supported development errors are defined in the following table.

Table of development errors used by the J1939 Request Manager:

J1939RmChannel to another.

J1939NmSharedAddressSpace is:

second J1939RmChannel.⌋ (SRS\_J1939\_00050)

J1939RmComMNetworkHandleRef <- J1939RmChannel

J1939NmExternalNodeGatewayedChannelRef is:

**7.10Error classification**

**7.10.1 Development Errors**

[SWS\_J1939Rm\_00031] ⌈

J1939RmComMNetworkHandleRef <- J1939RmChannel

forwarded to the second J1939RmChannel.⌋ (SRS\_J1939\_00050)

22 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

<span id="page-21-1"></span>The J1939 Request Manager supports reporting of development and runtime errors.

J1939RM\_E\_UNINIT 0x01

J1939RM\_E\_INIT\_FAILED 0x03

J1939RM\_E\_PARAM\_POINTER 0x10

J1939RM\_E\_INVALID\_PDU\_SDU\_ID 0x11

J1939RM\_E\_INVALID\_NETWORK\_ID 0x12

J1939RM\_E\_INVALID\_STATE 0x13

J1939RM\_E\_INVALID\_USER 0x14

J1939RM\_E\_INVALID\_PGN 0x15

J1939RM\_E\_INVALID\_PRIO 0x16

J1939RM\_E\_INVALID\_ADDRESS 0x17

J1939RM\_E\_INVALID\_OPTION 0x18

J1939RM\_E\_INVALID\_ACK\_CODE 0x19

J1939RM\_E\_INVALID\_NODE\_ID 0x1a

J1939RM\_E\_INVALID\_EXTID\_INFO 0x1b

*Type or error Related error code Value [hex]*

The Init API was called twice J1939RM\_E\_REINIT 0x02

An API was called while the module

J1939Rm\_Init was called with an

An API service was called with a

An API service was called with a

The API J1939Rm\_SetState was

called with a wrong state

An API service was called with wrong

An API was called with an illegal user

An API was called with an unknown

An API was called with an illegal node

An API was called with an illegal node

Development error values are of type uint8.

<span id="page-22-1"></span>Runtime errors have not yet been classified.

An API was called with an illegal

An API was called with an illegal

An API was called with an illegal

An API was called with invalid

extended identifier bytes

**7.10.2 Runtime Errors**

**7.10.3 Transient Faults**

<span id="page-22-2"></span>There are no transient faults.

**7.10.4 Production Errors**

There are no production errors.

invalid configuration pointer

was uninitialized

NULL pointer

network handle

or illegal PGN

Boolean option

wrong ID

ID

priority

address

AckCode

ID

<span id="page-22-0"></span>⌋ ()

23 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

The J1939 Request Manager performs parameter checks for all called APIs. It reports the development error J1939RM\_E\_PARAM\_POINTER when a call provides a NULL pointer, J1939RM\_E\_INVALID\_PDU\_SDU\_ID when a check of a PDU/SDU ID fails, J1939RM\_E\_INVALID\_NETWORK\_ID when a check of a network handle fails, and J1939RM\_E\_INVALID\_NODE\_ID when a check of a node handle fails.

J1939RM\_E\_PARAM\_POINTER shall be reported as specified in [\[4\]](#page-9-3) by

[SWS\_J1939Rm\_00033] ⌈If DET reporting is enabled via J1939RmDevErrorDetect, the J1939 Request Manager shall check PduIdType parameters (SDU/PDU IDs) of its API functions against the configured IDs, and shall report the development error J1939RM\_E\_INVALID\_PDU\_SDU\_ID when an unknown ID is provided by the call.⌋

[SWS\_J1939Rm\_00041] ⌈If DET reporting is enabled via J1939RmDevErrorDetect, the J1939 Request Manager shall check NetworkHandleType parameters (network handles) of its API functions against the referenced network handles of ComM, and shall report the development error J1939RM\_E\_INVALID\_NETWORK\_ID when an

[SWS\_J1939Rm\_00096] ⌈If DET reporting is enabled via J1939RmDevErrorDetect, the J1939 Request Manager shall check node handle parameters of its API functions against the node handles of J1939Nm referenced via J1939RmNmNodeRef, and shall report the development error J1939RM\_E\_INVALID\_NODE\_ID when an

<span id="page-23-0"></span>**7.10.5 Extended Production Errors**

**7.11API Parameter Checking**

SWS\_BSW\_00212.

()

<span id="page-23-1"></span>There are no extended production errors.

unknown handle is provided by the call.⌋ ()

unknown handle is provided by the call.⌋ ()

24 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

In this section, all types used by the J1939 Request Manager are listed together with

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

<span id="page-24-0"></span>**8 API specification**

<span id="page-24-1"></span>**8.1 Imported types**

**[SWS\_J1939Rm\_00035]**⌈

**8.2 Type definitions**

**[SWS\_J1939Rm\_00036]**⌈

*Kind* Structure

*via* J1939Rm.h

*Elements*

*Description*

*Available* 

⌋()

<span id="page-24-3"></span>**8.2.1 J1939Rm\_ConfigType**

*Name* J1939Rm\_ConfigType

implementation specific

Request Manager.

the defining module:

ComStack\_Types

Std

<span id="page-24-2"></span>⌋()

25 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Type* --

*Comment* --

This is the base type for the configuration of the J1939 Request Manager.

A pointer to an instance of this structure will be used in the initialization of the J1939

The content of this structure is defined in chapter 10 Configuration specification.

J1939RM\_STATE\_OFFLINE 0x00 Only Request for AC

*Description* This type represents the communication state of the J1939 Request Manager.

J1939RM\_STATE\_ONLINE 0x01 Normal communication

const J1939Rm\_ConfigType\* configPtr

<span id="page-25-0"></span>**8.2.2 J1939Rm\_StateType**

*Name* J1939Rm\_StateType

**[SWS\_J1939Rm\_00049]**⌈

*Kind* Enumeration

*Available via* J1939Rm.h

**8.3 Function definitions**

**8.3.1 J1939Rm\_Init**

**[SWS\_J1939Rm\_00037]**⌈

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

⌋(SRS\_J1939\_00012)

See section [7.2.1](#page-14-3) for details.

*Available via* J1939Rm.h

See section [7.11](#page-23-1) for parameter checks.

*Service Name* J1939Rm\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<span id="page-25-2"></span>This is a list of functions provided for upper layer modules.

)

void J1939Rm\_Init (

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the J1939 Request Manager.

*Range*

<span id="page-25-1"></span>⌋()

*Syntax*

26 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

J1939RM\_E\_INIT\_FAILED shall be reported as specified in [\[4\]](#page-9-3) by

*Description* This function resets the J1939 Request Manager to the uninitialized state.

void J1939Rm\_GetVersionInfo (

Std\_VersionInfoType\* versionInfo

void J1939Rm\_DeInit (

void

)

<span id="page-26-0"></span>SWS\_BSW\_00050.

*Syntax*

**8.3.2 J1939Rm\_DeInit**

**[SWS\_J1939Rm\_00038]**⌈

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

⌋(SRS\_J1939\_00013)

*Available via* J1939Rm.h

<span id="page-26-1"></span>See section [7.2.1](#page-14-3) for details.

**[SWS\_J1939Rm\_00039]**⌈

*Service ID [hex]* 0x03

*Parameters (in)* None

*Parameters (inout)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

**8.3.3 J1939Rm\_GetVersionInfo**

*Service Name* J1939Rm\_GetVersionInfo

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* J1939Rm\_DeInit

27 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

*Return value* None

⌋(SRS\_BSW\_00407)

*Available via* J1939Rm.h

**8.3.4 J1939Rm\_SetState**

**[SWS\_J1939Rm\_00048]**⌈

*Syntax*

*Service ID [hex]* 0x05

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* J1939Rm.h

ReturnType

supported) or online.

*(in)*

⌋()

*Service Name* J1939Rm\_SetState

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

<span id="page-27-0"></span>See section [7.11](#page-23-1) for parameter checks.

uint8 node,

*Description* Returns the version information of this module.

See section 8.3.4 "Get Version Information" of [\[4\]](#page-9-3) for details.

Std\_ReturnType J1939Rm\_SetState ( NetworkHandleType channel,

channel Channel for which the state shall be changed.

newState New state the J1939Rm shall enter, see definition of J1939Rm\_

E\_OK: New communication state was set E\_NOT\_OK: Communication state was not changed due to wrong

value in NewState or wrong initialization state of the module.

node Node for which the state shall be changed.

StateType for available states.

J1939Rm\_StateType newState

28 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

[SWS\_J1939Rm\_00040] ⌈The J1939 Request Manager shall reject the state change by returning E\_NOT\_OK when the 'newState' is not in the valid range. If DET is

*Description* Changes the communication state of J1939Rm to offline (only Request for AC

enabled via J1939RmDevErrorDetect, the development error

J1939RM\_E\_INVALID\_STATE (see section [7.10\)](#page-21-0) shall be reported.⌋ ()

**8.3.5 J1939Rm\_SendRequest**

*Service Name* J1939Rm\_SendRequest

)

*Service ID [hex]* 0x07

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* J1939Rm.h

⌋(SRS\_J1939\_00016)

Type

*Sync/Async* Synchronous

*Reentrancy* Reentrant

uint8 userId,

**[SWS\_J1939Rm\_00054]**⌈

*Syntax*

<span id="page-28-0"></span>See section [7.2.1](#page-14-3) for error handling and section [7.11](#page-23-1) for parameter checks.

Std\_ReturnType J1939Rm\_SendRequest (

userId Identification of the calling module.

requestedPgn PGN of the requested PG.

priority Priority of the Request PG.

*Description* Requests transmission of a Request or Request2 PG.

channel Channel on which the request shall be sent.

a NULL pointer is provided.

destAddress Address of the destination node or 0xFF for broadcast.

timeout supervision will be started

extIdInfo Extended identifier bytes. J1939RM\_EXTID\_NONE is assumed if

checkTimeout TRUE: Timeout supervision will be performed FALSE: No

E\_NOT\_OK: Transmission request is not accepted

E\_OK: Transmission request is accepted

const J1939Rm\_ExtIdInfoType\* extIdInfo,

NetworkHandleType channel,

uint32 requestedPgn,

uint8 destAddress, uint8 priority, boolean checkTimeout

29 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

[SWS\_J1939Rm\_00074] ⌈The J1939Rm\_SendRequest API function shall only be

[SWS\_J1939Rm\_00067] ⌈The J1939 Request Manager shall reject transmission of a request by returning E\_NOT\_OK when the 'requestedPGN', the 'extIdType' element within the 'extIdInfo', the 'destAddress', or the 'priority' are not in the valid range, or when the 'userId' is not one of the configured user IDs (see J1939RmUserId), or when 'checkTimeout' is true but timeout handling is disabled for the calling module (see J1939RmUserTimeoutSupervision). If DET is enabled via J1939RmDevErrorDetect, the corresponding development error (see section [7.10\)](#page-21-0) shall be reported: J1939RM\_E\_INVALID\_USER for 'userId', J1939RM\_E\_INVALID\_EXTID\_INFO for 'extIdInfo', J1939RM\_E\_INVALID\_PGN for 'requestedPGN', J1939RM\_E\_INVALID\_PRIO for 'priority', J1939RM\_E\_INVALID\_ADDRESS for 'destAddress', and

[SWS\_J1939Rm\_00068] ⌈The J1939 Request Manager shall reject transmission of a request by returning E\_NOT\_OK when another request is pending and the request

See section [7.2.1](#page-14-3) for further error handling and section [7.11](#page-23-1) for further parameter

Std\_ReturnType J1939Rm\_CancelRequestTimeout (

const J1939Rm\_ExtIdInfoType\* extIdInfo,

userId Identification of the calling module.

requestedPgn PGN of the requested PG.

channel Channel on which the request was sent.

available if J1939RmUserSendRequest is set for at least one user.⌋ ()

J1939RM\_E\_INVALID\_OPTION for 'checkTimeout'.⌋ ()

**8.3.6 J1939Rm\_CancelRequestTimeout**

*Service Name* J1939Rm\_CancelRequestTimeout

uint8 userId,

NetworkHandleType channel,

uint32 requestedPgn,

uint8 destAddress

See section [7.6](#page-18-0) for details.

queue is full.⌋ ()

**[SWS\_J1939Rm\_00055]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

<span id="page-29-0"></span>checks.

*Syntax*

*Service ID [hex]* 0x08

*Parameters (in)*

30 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

if a NULL pointer is provided.

extIdInfo Extended identifier bytes. J1939RM\_EXTID\_NONE is assumed

E\_OK: Cancellation of request timeout was successful E\_NOT\_OK: Cancellation of request timeout was not successful

destAddress Address of the destination node or 0xFF for broadcast.

*Description* Cancels timeout monitoring of a request. If the request is not active, or timeout

[SWS\_J1939Rm\_00075] ⌈The J1939Rm\_CancelRequestTimeout API function shall only be available if J1939RmUserTimeoutSupervision is set for at least one user.⌋ ()

[SWS\_J1939Rm\_00069] ⌈The J1939 Request Manager shall ignore the timeout cancellation request when the 'requestedPGN', the 'extIdType' element within the 'extIdInfo', or the 'destAddress' are not in the valid range, or when the 'userId' is not one of the configured user IDs (see J1939RmUserId), or if no suitable entry can be found in the list of pending requests. If DET is enabled via J1939RmDevErrorDetect, the corresponding development error (see section [7.10\)](#page-21-0) shall be reported: J1939RM\_E\_INVALID\_USER for 'userId', J1939RM\_E\_INVALID\_PGN for 'requestedPGN', J1939RM\_E\_INVALID\_EXTID\_INFO for 'extIdInfo', and

See section [7.2.1](#page-14-3) for further error handling and section [7.11](#page-23-1) for further parameter

Std\_ReturnType J1939Rm\_SendAck (

NetworkHandleType channel,

J1939Rm\_AckCode ackCode,

J1939RM\_E\_INVALID\_ADDRESS for 'destAddress'.⌋ ()

uint8 userId,

uint32 ackPgn,

uint8 ackAddress, uint8 priority, boolean broadcast

monitoring was not requested, this call has no effect.

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* J1939Rm.h

See section [7.8](#page-20-0) for details.

**8.3.7 J1939Rm\_SendAck**

**[SWS\_J1939Rm\_00056]**⌈

*Service Name* J1939Rm\_SendAck

)

*Service ID [hex]* 0x09

<span id="page-30-0"></span>checks.

*Syntax*

⌋(SRS\_J1939\_00026)

Type

31 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

const J1939Rm\_ExtIdInfoType\* extIdInfo,

userId Identification of the calling module.

ackPgn Acknowledged PGN.

channel Channel on which the acknowledgement shall be sent.

a NULL pointer is provided.

ackAddress Address of the node that sent the request.

for available codes.

priority Priority of the Acknowledgement PG.

request.

*Description* Requests transmission of an Acknowledgement PG.

available if J1939RmUserSendAck is set for at least one user.⌋ ()

extIdInfo Extended identifier bytes. J1939RM\_EXTID\_NONE is assumed if

ackCode Type of acknowledgement, see definition of J1939Rm\_AckCode

broadcast Indicates whether the ACKM is a response to a broadcast

E\_NOT\_OK: Transmission request is not accepted

E\_OK: Transmission request is accepted

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* J1939Rm.h

See section [7.5](#page-17-1) for details.

⌋(SRS\_J1939\_00017)

Type

J1939RM\_E\_INVALID\_PRIO for 'priority'.⌋ ()

32 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

[SWS\_J1939Rm\_00076] ⌈The J1939Rm\_SendAck API function shall only be

[SWS\_J1939Rm\_00070] ⌈The J1939 Request Manager shall reject transmission of an acknowledgement by returning E\_NOT\_OK when the 'ackPgn', the 'extIdType' element within the 'extIdInfo', the 'ackAddress', or the 'priority' are not in the valid range, or when the 'userId' is not one of the configured user IDs (see J1939RmUserId). If DET is enabled via J1939RmDevErrorDetect, the corresponding development error (see section [7.10\)](#page-21-0) shall be reported: J1939RM\_E\_INVALID\_USER for 'userId', J1939RM\_E\_INVALID\_EXTID\_INFO for 'extIdInfo', J1939RM\_E\_INVALID\_PGN for 'ackPgn', J1939RM\_E\_INVALID\_ACK\_CODE for 'ackCode', J1939RM\_E\_INVALID\_ADDRESS for 'ackAddress', and

[SWS\_J1939Rm\_00071] ⌈The J1939 Request Manager shall reject transmission of an acknowledgement by returning E\_NOT\_OK when another acknowledgement is

See section [7.2.1](#page-14-3) for further error handling and section [7.11](#page-23-1) for further parameter

pending and the acknowledgement queue is full.⌋ ()

<span id="page-32-1"></span>This is a list of functions provided for other modules.

void J1939Rm\_RxIndication ( PduIdType RxPduId,

Id ID of the received PDU.

PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

**8.4 Call-back notifications**

**8.4.1 J1939Rm\_RxIndication**

*Service Name* J1939Rm\_RxIndication

)

RxPdu

Pdu InfoPtr

*Sync/Async* Synchronous

**[SWS\_J1939Rm\_00058]**⌈

<span id="page-32-0"></span>checks.

*Syntax*

*Service ID [hex]* 0x42

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

at least one user.⌋ ()

See sections [7.4](#page-15-2) and [7.7](#page-19-0) for details.

*Available via* J1939Rm.h

*(in)*

⌋()

33 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

[SWS\_J1939Rm\_00080] ⌈The J1939Rm\_RxIndication call back function shall only be available if J1939RmUserAckIndication or J1939RmUserRequestIndication is set for

*Description* Indication of a received PDU from a lower layer communication interface module.

<span id="page-33-0"></span>See section [7.2.1](#page-14-3) for error handling and section [7.11](#page-23-1) for parameter checks.

void J1939Rm\_TxConfirmation (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

TxPduId ID of the PDU that has been transmitted.

*Description* The lower layer communication interface module confirms the transmission of a

[SWS\_J1939Rm\_00081] ⌈The J1939Rm\_TxConfirmation call back function shall only be available if J1939RmUserSendAck or J1939RmUserSendRequest is set for at

<span id="page-33-1"></span>See section [7.2.1](#page-14-3) for error handling and section [7.11](#page-23-1) for parameter checks.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

PduIdType TxPduId, Std\_ReturnType result

**8.4.2 J1939Rm\_TxConfirmation**

)

*Service Name* J1939Rm\_TxConfirmation

**[SWS\_J1939Rm\_00059]**⌈

*Service ID [hex]* 0x40

*(inout)* None

*(out)* None

*Return value* None

least one user.⌋ ()

*Available via* J1939Rm.h

**[SWS\_J1939Rm\_00062]**⌈

See sections [7.5](#page-17-1) and [7.6](#page-18-0) for details.

**8.4.3 J1939Rm\_CheckReceivedComIPdu**

*Service Name* J1939Rm\_CheckReceivedComIPdu

*Syntax* boolean J1939Rm\_CheckReceivedComIPdu ( PduIdType PduId,

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Syntax*

34 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

PduInfoPtr Length (SduLength) of the received ComIPdu and a pointer to the

Reports a received ComIPdu. If this ComIPdu was requested via J1939Rm\_Send Request or the SendRequest service operation, a request timeout for this request is

data of the ComIPdu (SduDataPtr).

[SWS\_J1939Rm\_00079] ⌈The J1939Rm\_CheckReceivedComIPdu call back function shall only be available if J1939RmUserTimeoutSupervision is set for at least one

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Return value* boolean Shall be always true to ensure the ComIPdu is received.

<span id="page-34-0"></span>See section [7.2.1](#page-14-3) for error handling and section [7.11](#page-23-1) for parameter checks.

<span id="page-34-1"></span>This function is directly called by Basic Software Scheduler (SchM).

void J1939Rm\_MainFunction (

PduId ID of the received ComIPdu.

)

*Sync/Async* Synchronous

*Service ID [hex]* 0x28

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

user.⌋ ()

*Syntax*

*Service ID [hex]* 0x04

*(inout)* None

*(out)* None

stopped.

*Available via* J1939Rm\_Com.h

See section [7.8](#page-20-0) for details.

**8.5 Scheduled functions**

**8.5.1 J1939Rm\_MainFunction**

)

*Service Name* J1939Rm\_MainFunction

void

**[SWS\_J1939Rm\_00042]**⌈

*(in)*

35 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Description* Main function of the J1939 Request Manager. Used for scheduling purposes and

[SWS\_J1939Rm\_00043] ⌈The frequency of invocations of J1939Rm\_MainFunction is

This section defines all interfaces that are required to fulfill the core functionality of

This section defines all interfaces that are required to fulfill an optional functionality of

By a call to Com\_TriggerIPDUSendWithMetaData the AUTOSAR COM module updates its internal metadata for the I-PDU with the given ID by copying the metadata from the given position and with respect to length of the globally configured MetaDataType of this I-

PDU. Then the I-PDU is triggered for transmission.

PduR\_J1939RmTransmit PduR\_J1939Rm.h Requests transmission of a PDU.

<span id="page-35-0"></span>determined by the configuration parameter J1939RmMainFunctionPeriod.⌋ ()

<span id="page-35-1"></span>In this section, all interfaces required from other modules are listed.

*API Function Header File Description*

Error Det.h Service to report development errors.

timeout supervision.

*Available via* SchM\_J1939Rm.h

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

**[SWS\_J1939Rm\_00044]**⌈

**8.6.2 Optional Interfaces**

**[SWS\_J1939Rm\_00045]**⌈

*API Function Header File Description*

Com.h

the module.

the module.

Com\_TriggerI-PDUSend-WithMetaData

Det\_Report-

J1939Dcm\_- Request-Indication

J1939Nm\_- Request-Indication

<span id="page-35-2"></span>⌋()

⌋()

36 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

J1939Dcm.h Indicates reception of a Request or Request2 PG.

J1939Nm.h Indicates reception of a Request or Request2 PG.

[SWS\_J1939Rm\_00082] ⌈The Com\_TriggerIPDUSendWithMetaData function is only

[SWS\_J1939Rm\_00083] ⌈The J1939Dcm\_RequestIndication function is only

[SWS\_J1939Rm\_00084] ⌈The J1939Nm\_RequestIndication function is only required

In this section, all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The name of this kind of interfaces

void < User >\_RequestIndication (

const J1939Rm\_ExtIdInfoType\* extIdInfo,

node Node by which the request was received.

channel Channel on which the request was received.

sourceAddress Address of the node that sent the Request PG.

destAddress Address of this node or 0xFF for broadcast.

NetworkHandleType channel,

uint32 requestedPgn,

uint8 sourceAddress, uint8 destAddress, uint8 priority

required if at least one J1939RmComUser is configured.⌋ ()

required if at least one J1939RmDcmUser is configured.⌋ ()

<span id="page-36-0"></span>if at least one J1939RmNmUser is configured.⌋ ()

is not fixed because they are configurable.

*Service Name* < User >\_RequestIndication

)

uint8 node,

<span id="page-36-1"></span>**8.6.3.1 <User>\_RequestIndication**

**[SWS\_J1939Rm\_00063]**⌈

*Service ID [hex]* 0x47

*Parameters (inout)* None

*Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

**8.6.3 Configurable interfaces**

⌋()

37 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

requestedPgn PGN of the requested PG.

extIdInfo Extended identifier bytes.

priority Priority of the Request PG.

*Return value* None

⌋(SRS\_J1939\_00014)

See section [7.4](#page-15-2) for details.

**[SWS\_J1939Rm\_00064]**⌈

*Syntax*

**8.6.3.2 <User>\_AckIndication**

*Service Name* < User >\_AckIndication

)

source

*Service ID [hex]* 0x4d

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters* None

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Available via* configurable

*Description* Indicates reception of a Request or Request2 PG.

void < User >\_AckIndication (

NetworkHandleType channel,

J1939Rm\_AckCode ackCode,

ackPgn Acknowledged PGN.

ackAddress Address of this node.

extIdInfo Extended identifier bytes.

for available codes.

priority Priority of the Acknowledgement PG.

uint8 node,

uint32 ackPgn,

uint8 priority

uint8 ackAddress, uint8 sourceAddress,

[SWS\_J1939Rm\_00085] ⌈The configured <User>\_RequestIndication function shall

be available for each user that has J1939RmUserRequestIndication enabled.⌋ ()

const J1939Rm\_ExtIdInfoType\* extIdInfo,

node Node by which the acknowledgement was received.

channel Channel on which the acknowledgement was received.

Address Address of the node that sent the Acknowledgement PG.

ackCode Type of acknowledgement, see definition of J1939Rm\_AckCode

38 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*(out)*

*Return value* None

⌋(SRS\_J1939\_00015)

*Available via* configurable

See section [7.7](#page-19-0) for details.

**[SWS\_J1939Rm\_00065]**⌈

*Service ID [hex]* 0x4e

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

⌋(SRS\_J1939\_00026)

*Available via* configurable

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

**8.6.3.3 <User>\_RequestTimeoutIndication**

)

*Service Name* < User >\_RequestTimeoutIndication

uint8 node,

*Description* Indicates reception of an Acknowledgement PG.

[SWS\_J1939Rm\_00086] ⌈The configured <User>\_AckIndication function shall be

void < User >\_RequestTimeoutIndication (

const J1939Rm\_ExtIdInfoType\* extIdInfo,

node Node by which the request was sent.

requestedPgn PGN of the requested PG.

extIdInfo Extended identifier bytes.

*Description* Indicates timeout of a request triggered with the same parameters.

channel Channel on which the request was sent.

destAddress Address of the destination node or 0xFF for broadcast.

NetworkHandleType channel,

uint32 requestedPgn,

uint8 destAddress

available for each user that has J1939RmUserAckIndication enabled.⌋ ()

39 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

[SWS\_J1939Rm\_00087] ⌈The configured <User>\_RequestTimeoutIndication function shall be available for each user that has J1939RmUserTimeoutSupervision

This section defines the client server interfaces and the derived service ports used by

These service ports provide API functions of the J1939Rm to the application SWCs.

Please note: All three ports use a port defined argument value to provide the userId

Port *Interface* AppSendAck

*Value* {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939Rm User/J1939RmRteUser/J1939RmUserId.value)}

{ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportAckTransmission)} ==

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939Rm

<span id="page-39-1"></span>J1939Rm to communicate with application software components (SWCs).

enabled.⌋ ()

<span id="page-39-0"></span>See section [7.8](#page-20-0) for details.

**8.7 Service Port Descriptions**

argument of the corresponding BSW interfaces.

*Name* J1939Rm\_SendAck\_{user}

true

*Name* J1939Rm\_SendRequest\_{user}

*Type* uint8

User.SHORT-NAME)}

**8.7.1 Provided Service Ports**

**8.7.1.1 J1939Rm\_SendAck**

*Kind* Provided

**[SWS\_J1939Rm\_00098]**⌈

*Description* --

*Port Defined Argument Value(s)*

⌋(SRS\_J1939\_00017)

**[SWS\_J1939Rm\_00097]**⌈

*Description* --

*Kind* Provided

*Port Defined Type* uint8

**8.7.1.2 J1939Rm\_SendRequest**

*Variation*

40 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

Port *Interface* AppSendRequest

User/J1939RmRteUser/J1939RmUserId.value)}

{ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportRequestTransmission)} == true user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939Rm

*Argument Value(s) Value* {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939Rm

Port *Interface* AppCancelRequestTimeout

*Value* {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939Rm User/J1939RmRteUser/J1939RmUserId.value)}

{ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportTimeoutSupervision)} == true user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939Rm

User.SHORT-NAME)}

*Name* J1939Rm\_CancelRequestTimeout\_{user}

*Type* uint8

User.SHORT-NAME)}

**8.7.1.3 J1939Rm\_CancelRequestTimeout**

*Variation*

⌋(SRS\_J1939\_00016)

**[SWS\_J1939Rm\_00099]**⌈

*Description* --

*Port Defined Argument Value(s)*

<span id="page-40-0"></span>⌋(SRS\_J1939\_00026)

**8.7.2 Required Service Ports**

**8.7.2.1 J1939Rm\_AckIndication**

NAME)}

**8.7.2.2 J1939Rm\_RequestIndication**

*Name* J1939Rm\_AckIndication\_{user}

**[SWS\_J1939Rm\_00101]**⌈

*Description* --

⌋(SRS\_J1939\_00015)

*Variation*

*Variation*

SWCs.

*Kind* Provided

41 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

{ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportAckIndication)} == true user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-

These service ports provide call back functions of the J1939Rm to the application

*Kind* RequiredPort *Interface* AppAckIndication

**[SWS\_J1939Rm\_00100]**⌈

NAME)}

*Description* --

*Description* --

<span id="page-41-0"></span>⌋(SRS\_J1939\_00026)

**8.7.3.1 AppSendAck**

*Comment* --

*Possible Errors*

*IsService* true

**[SWS\_J1939Rm\_00103]**⌈ *Name* AppSendAck

*Variation*

⌋(SRS\_J1939\_00014)

**[SWS\_J1939Rm\_00102]**⌈

NAME)}

**8.7.3 Client-Server Interfaces**

by the J1939 Request Manager.

*Variation*

*Name* J1939Rm\_RequestIndication\_{user}

**8.7.2.3 J1939Rm\_RequestTimeoutIndication**

*Name* J1939Rm\_RequestTimeoutIndication\_{user}

configuration are listed as "Variation" of the operations.

*Kind* RequiredPort *Interface* AppRequestIndication

*Kind* RequiredPort *Interface* AppRequestTimeoutIndication

{ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportRequestIndication)} == true user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-

{ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportTimeoutSupervision)} == true user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-

This section lists the client-server interfaces used by the ports provided and required

Please note: The availability of these interfaces depends on the configuration of the J1939 Request Manager. The relevant parameters of the J1939 Request Manager

42 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportAckTransmission)} == true

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Operation* SendAck

channel

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Variation* --

*Type* uint8

*Direction* IN

*Variation* --

*Type* uint8

priority

ackAddress

ackCode

extIdInfo

ackPgn

*Variation* --

*Parameters*

*Comment* Requests transmission of an Acknowledgement PG.

*Type* NetworkHandleType

*Comment* Acknowledged PGN.

*Type* J1939Rm\_ExtIdInfoType

*Type* J1939Rm\_AckCode

available codes.

*Comment* Channel on which the acknowledgement shall be sent.

43 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Comment* Address of the node that sent the request.

*Comment* Type of acknowledgement, see definition of J1939Rm\_AckCode for

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

E\_OK E\_NOT\_OK

*Possible Errors*

⌋(SRS\_J1939\_00017)

*Comment* --

*Possible Errors*

*Parameters*

*IsService* true

*Variation* --

**8.7.3.2 AppSendRequest**

**[SWS\_J1939Rm\_00104]**⌈

*Name* AppSendRequest

true

*Operation* SendRequest

channel

*Direction* IN

*Variation* --

*Type* uint32

requestedPgn

*Type* boolean

broadcast

*Comment* Priority of the Acknowledgement PG.

*Comment* Indicates whether the ACKM is a response to a broadcast request.

44 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Comment* Channel on which the request shall be sent.

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportRequestTransmission)} ==

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Comment* Requests transmission of a Request or Request2 PG.

*Type* NetworkHandleType

*Direction* IN

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Type* uint8

*Direction* IN

*Variation* --

*Type* uint8

*Comment* Priority of the Request PG.

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

E\_NOT\_OK

**8.7.3.3 AppCancelRequestTimeout**

*Name* AppCancelRequestTimeout

*Possible Errors* E\_OK

⌋(SRS\_J1939\_00016)

*Comment* --

*IsService* true

**[SWS\_J1939Rm\_00105]**⌈

*Type* boolean

checkTimeout

priority

destAddress

extIdInfo

*Comment* PGN of the requested PG.

*Type* J1939Rm\_ExtIdInfoType

*Comment* Address of the destination node or 0xFF for broadcast.

*Comment* TRUE: Timeout supervision will be performed FALSE: No timeout supervision will be started

45 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportTimeoutSupervision)} == true

*Comment* Cancels timeout monitoring of a request. If the request is not active, or timeout

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

monitoring was not requested, this call has no effect.

*Comment* Channel on which the request was sent.

*Type* NetworkHandleType

*Comment* PGN of the requested PG.

*Type* J1939Rm\_ExtIdInfoType

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

⌋(SRS\_J1939\_00026)

*Operation* CancelRequestTimeout

channel

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Type* uint8

*Direction* IN

*Variation* --

destAddress

E\_OK E\_NOT\_OK

extIdInfo

requestedPgn

46 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Comment* Address of the destination node or 0xFF for broadcast.

**8.7.3.4 AppAckIndication**

**[SWS\_J1939Rm\_00106]**⌈

*Comment* --

*Possible Errors*

*Variation* --

*Parameters*

*IsService* true

*Operation* AckIndication

node

*Type* uint8

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

extIdInfo

ackPgn

channel

*Name* AppAckIndication

47 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportAckIndication)} == true

1 E\_NOT\_OK Operation failed

*Comment* Indicates reception of an Acknowledgement PG.

*Type* NetworkHandleType

*Comment* Acknowledged PGN.

*Type* J1939Rm\_ExtIdInfoType

*Comment* Extended identifier bytes.

0 E\_OK Operation successful

*Comment* Node by which the acknowledgement was received.

*Comment* Channel on which the acknowledgement was received.

*Comment* Type of acknowledgement, see definition of J1939Rm\_AckCode for

*Comment* Address of the node that sent the Acknowledgement PG.

*Comment* Priority of the Acknowledgement PG.

*Variation* --

*Direction* IN

*Variation* --

*Type* uint8

*Direction* IN

*Variation* --

sourceAddress

*Direction* IN

*Variation* --

*Type* uint8

*Direction* IN

*Variation* --

E\_OK E\_NOT\_OK

**8.7.3.5 AppRequestIndication**

*Name* AppRequestIndication

**[SWS\_J1939Rm\_00107]**⌈

*Possible Errors*

⌋(SRS\_J1939\_00015)

*Comment* --

*IsService* true

priority

*Type* uint8

ackAddress

*Type* J1939Rm\_AckCode

*Comment* Address of this node.

available codes.

ackCode

48 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportRequestIndication)} == true

0 E\_OK Operation successful

*Comment* Node by which the request was received.

*Comment* Channel on which the request was received.

1 E\_NOT\_OK Operation failed

*Comment* Indicates reception of a Request or Request2 PG.

*Type* uint8

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Type* uint8

*Direction* IN

*Variation* --

sourceAddress

extIdInfo

requestedPgn

*Type* NetworkHandleType

*Comment* PGN of the requested PG.

*Type* J1939Rm\_ExtIdInfoType

*Comment* Extended identifier bytes.

channel

*Possible Errors*

*Parameters*

*Variation* --

*Operation* RequestIndication

node

49 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Comment* Address of the node that sent the Request PG.

destAddress

*Type* uint8

*Comment* Address of this node or 0xFF for broadcast.

*Direction* IN

*Variation* --

*Type* uint8

*Comment* Priority of the Request PG.

*Direction* IN

*Variation* --

E\_NOT\_OK

**8.7.3.6 AppRequestTimeoutIndication**

*Name* AppRequestTimeoutIndication

*Operation* RequestTimeoutIndication

node

*Type* uint8

*Direction* IN

*Variation* --

channel

priority

*Possible Errors* E\_OK

**[SWS\_J1939Rm\_00108]**⌈

⌋(SRS\_J1939\_00014)

*Comment* --

*Possible Errors*

*IsService* true

*Variation* --

*Parameters*

50 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Comment* Node by which the request was sent.

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportTimeoutSupervision)} == true

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Comment* Indicates timeout of a request triggered with the same parameters.

*Type* NetworkHandleType

*Comment* PGN of the requested PG.

*Type* J1939Rm\_ExtIdInfoType

*Comment* Extended identifier bytes.

*Comment* Address of the destination node or 0xFF for broadcast.

*Comment* Channel on which the request was sent.

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Type* uint8

*Direction* IN

*Variation* --

E\_NOT\_OK

*Possible Errors* E\_OK

<span id="page-50-0"></span>⌋(SRS\_J1939\_00026)

**8.7.4 Implementation Data Types**

the J1939 Request Manager are listed.

**8.7.4.1 J1939Rm\_AckCode**

*Name* J1939Rm\_AckCode

**[SWS\_J1939Rm\_00057]**⌈

generated header and the own types header.

destAddress

extIdInfo

requestedPgn

51 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

In this section, the implementation data types used by the client-server interfaces of

Please note: It is essential that the implementation of the J1939 Request Manager does not define these data types twice, by including them both from the RTE

J1939RM\_ACK\_POSITIVE 0x00 Positive Acknowledgement

J1939RM\_ACK\_NEGATIVE 0x01 Negative Acknowledgement

J1939RM\_ACK\_ACCESS\_DENIED 0x02 Access Denied

J1939RM\_ACK\_CANNOT\_RESPOND 0x03 Cannot Respond

J1939RM\_EXTID\_NONE 0x00 No extended identifier bytes (0)

J1939RM\_EXTID\_ONE 0x01 One extended identifier byte (1)

J1939RM\_EXTID\_TWO 0x02 Two extended identifier bytes (2)

J1939RM\_EXTID\_THREE 0x03 Three extended identifier bytes (3)

*Description* This type represents the available kinds of extended identifier usage.

J1939RM\_EXTID\_GF 0x04 Group function value, only for ACKM (4)

*Description* This type represents the available kinds of acknowledgements.

*Kind* Enumeration

*Range*

⌋()

*Range*

⌋()

*Elements*

*Variation* --

*Variation* --

*Available via* Rte\_J1939Rm\_Type.h

*Name* J1939Rm\_ExtIdType

*Available via* Rte\_J1939Rm\_Type.h

*Name* J1939Rm\_ExtIdInfoType

extIdType

extId1

extId2

*Type* uint8

*Type* J1939Rm\_ExtIdType

**[SWS\_J1939Rm\_91001]**⌈

*Kind* Structure

**[SWS\_J1939Rm\_91000]**⌈

*Kind* Enumeration

52 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Comment* First extended identifier byte or group function for ACKM.

*Comment* Denotes the number of extended identifier bytes.

*Type* uint8

*Type* uint8

*Description* This type represents a set of extended identifiers.

extId3

*Available via* Rte\_J1939Rm\_Type.h

*Variation* --

⌋()

*Comment* Second extended identifier byte.

*Comment* Third extended identifier byte.

53 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

The following sequence diagrams shall give an impression of the way the J1939 Request Manager shall behave and interoperate with other BSW modules. They are

The following diagram shows the interaction with PduR and a J1939Rm User when a

J1939Rm User «module»

J1939Rm\_RxIndication()

J1939Rm\_RxIndication()

**Figure 1: Reception of Request PG**

The following diagram shows the interaction with a J1939Rm User and PduR when

«module» PduR

<span id="page-53-0"></span>**9 Sequence diagrams**

**9.1 Reception of Request PG**

<User>\_RequestIndication()

Request PG is received.

alt Requested PGN is configured

[YES]

[NO]

<span id="page-53-1"></span>not complete and not binding for the implementation.

«module» J1939Rm

ref

<span id="page-53-2"></span>**9.2 Transmission of Acknowledgement PG**

an Acknowledgement PG is transmitted.

54 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

AUTOSAR CP R19-11

CanIf

J1939Rm Ack Transmission NACK

PduR\_CanIfRxIndication()

PduR\_CanIfRxIndication()

PduR\_CanIfTxConfirmation()

«module» J1939Tp

PduR\_CanIfRxIndication()

CanIf\_Transmit()

PDU with MetaData

J1939Tp\_Transmit()

CanIf\_Transmit()

PduR\_CanIfTxConfirmation()

CanIf\_Transmit()

«module» PduR

J1939Rm User «module»

PduR\_J1939RmTransmit()

PduR\_J1939RmTransmit()

J1939Rm\_TxConfirmation()

**Figure 2: Transmission of Acknowledgement PG**

The following diagram shows the interaction with PduR and COM when the J1939 Request Manager receives a Request for a PG of PDU1 format that is transmitted as

> «module» PduR

J1939Rm\_TxConfirmation()

«module» J1939Rm

J1939Rm\_SendAck()

J1939Rm\_SendAck()

<span id="page-54-0"></span>**9.3 Handling of Request for a COM Pdu**

«module» J1939Rm

J1939Rm\_RxIndication()

PduR\_ComTransmit()

Com\_TriggerIPDUSendWithMetaData()

PduR\_ComTransmit()

opt Ack Queue is full

opt Ack Queue is empty

[NO]

[NO]

COM Pdu.

«module» Com

opt COM IPdu requested

alt TP API used

[YES]

[NO]

[YES]

<span id="page-54-1"></span>55 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

**Figure 3: Handling of Request for a COM Pdu with PDU1 format**

AUTOSAR CP R19-11

CanIf

«module» CanIf

«module» PduR

CanIf\_Transmit()

CanIf\_Transmit()

<span id="page-55-0"></span>**9.4 Handling of Request for a Diagnostic Pdu**

«module» J1939Rm

PduR\_J1939DcmTransmit()

Request for a diagnostic PG is received.

J1939Rm\_SendAck()

<span id="page-55-1"></span>**9.5 Transmission of Request PG**

Request PG is transmitted.

«module» J1939Dcm

ref

alt Request answered by [Requested PG]

[Acknowledgement]

The following diagram shows the interaction with PduR and J1939Dcm when a

J1939Rm Request Reception

PduR\_J1939RmTransmit()

**Figure 4: Handling of Request for a Diagnostic Pdu**

The following diagram shows the interaction with a J1939Rm User and PduR when a

56 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

AUTOSAR CP R19-11

«module» CanIf

CanIf\_Transmit()

CanIf\_Transmit()

PduR\_CanIfTxConfirmation()

PduR\_CanIfRxIndication()

PduR\_CanIfRxIndication()

PduR\_CanIfTxConfirmation()

«module» PduR

J1939Rm User «module»

PduR\_J1939RmTransmit()

J1939Rm\_TxConfirmation()

**Figure 5: Transmission of Request PG**

The following diagram shows the interaction with PduR and a J1939Rm User when

J1939Rm User «module»

J1939Rm\_RxIndication()

«module» PduR

J1939Rm\_TxConfirmation()

PduR\_J1939RmTransmit()

«module» J1939Rm

opt Request Queue is full

()

()

J1939Rm\_SendRequest

J1939Rm\_SendRequest

<span id="page-56-0"></span>**9.6 Reception of Acknowledgement PG**

«module» J1939Rm

an Acknowledgement PG is received.

<User>\_AckIndication()

opt Acknowledged PGN is configured

[YES]

opt Request Queue is empty

[NO]

[NO]

57 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

**Figure 6: Reception of Acknowledgement PG**

J1939Rm\_RxIndication()

AUTOSAR CP R19-11

CanIf

CanIf

The following diagram shows the interaction with a J1939Rm User and PduR when

J1939Rm User «module»

J1939Rm Request Transmission

J1939Rm Ack Reception

**Figure 7: Monitoring of Request Timeout**

«module» PduR

<span id="page-57-0"></span>**9.7 Monitoring of Request Timeout**

ref

ref

break Timer canceled

opt Timeout occurred

break PGN received via COM

()

loop until Timeout

break Ack for requested PGN received

J1939Rm\_CheckReceivedComIPdu

J1939Rm\_CancelRequestTimeout()

<User>\_RequestTimeoutIndication()

the J1939Rm monitors timeout of a transmitted Request PG.

«module» J1939Rm

58 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

AUTOSAR CP R19-11

CanIf

Start Timer

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the chapter 10.1 "Introduction to configuration specification" in

Section [10.1](#page-58-1) specifies the structure (containers) and the parameters of the J1939

The following sections summarize all configuration parameters of the J1939 Request Manager. The detailed meaning of the parameters is described in chapters [7](#page-14-0) and [8.](#page-24-0)

The following pictures show an overview of the configuration parameters available for

J1939RmConfigSet: EcucParamConfContainerDef

J1939RmGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

> lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-58-1"></span>Section [10.2](#page-86-0) specifies published information of the J1939 Request Manager.

**10.1Containers and configuration parameters**

+container

+container

<span id="page-58-0"></span>**10 Configuration specification**

the SWS BSW General [\[4\].](#page-9-3)

Request Manager.

J1939Rm:

J1939Rm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

59 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

**Figure 8: Configuration container J1939Rm with subcontainer J1939RmConfigSet**

AUTOSAR CP R19-11

J1939RmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939RmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

J1939RmVersionInfoApi: EcucBooleanParamDef defaultValue = false

> EcucFloatParamDef max = INF min = 0

+parameter

+parameter

+parameter

+parameter

**Figure 9: Configuration container J1939RmGeneral**

+parameter

+parameter

J1939RmSupportAckIndication: EcucBooleanParamDef

J1939RmSupportRequestIndication: EcucBooleanParamDef

J1939RmSupportTimeoutSupervision: EcucBooleanParamDef

+parameter

+parameter

+parameter

J1939RmGatewaySupport: EcucBooleanParamDef

J1939Rm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

60 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

AUTOSAR CP R19-11

defaultValue = false J1939RmMainFunctionPeriod:

+parameter

J1939RmDevErrorDetect: EcucBooleanParamDef

J1939RmSupportAckTransmission: EcucBooleanParamDef

J1939RmSupportRequestTransmission: EcucBooleanParamDef

> J1939RmSupportRequest2: EcucBooleanParamDef

+destination

J1939RmAckmRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+subContainer

+reference

+subContainer

+subContainer

+subContainer

+subContainer

+parameter

+parameter

+parameter

+parameter

J1939RmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

J1939RmAckmTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmRqstTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmAckQueueSize: EcucIntegerParamDef

J1939RmRqst2TxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmRqst2RxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmRequestQueueSize: EcucIntegerParamDef

J1939RmRequestTimeoutMonitors: EcucIntegerParamDef

J1939RmRequestQueue2Size: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmRqstRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

61 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

**Figure 10: Configuration container J1939RmChannel**

AUTOSAR CP R19-11

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

ComMChannelId: EcucIntegerParamDef symbolicNameValue = true

max = 255 min = 0

+parameter

J1939RmRqst2RxPduRef: EcucReferenceDef

+reference +destination

J1939RmRqst2RxPduId: EcucIntegerParamDef

J1939RmRqst2TxPduRef: EcucReferenceDef

J1939RmRqst2TxPduId: EcucIntegerParamDef

J1939RmAckmRxPduId: EcucIntegerParamDef

J1939RmAckmRxPduRef: EcucReferenceDef

+destination

+destination

+destination

+destination

+destination

J1939RmAckmTxPduRef: EcucReferenceDef

J1939RmAckmTxPduId: EcucIntegerParamDef

J1939RmRqstRxPduId: EcucIntegerParamDef

J1939RmRqstTxPduId: EcucIntegerParamDef

J1939RmRqstTxPduRef: EcucReferenceDef

J1939RmRqstRxPduRef: EcucReferenceDef

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+reference

+parameter

+parameter

+parameter

+reference

+reference

+reference

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

min = 0 max = 65535 symbolicNameValue = true

min = 0 max = 65535 symbolicNameValue = true

min = 0 max = 65535 symbolicNameValue = true

+parameter

+parameter

+parameter

+reference

min = 0 max = 65535 symbolicNameValue = true

J1939RmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939RmRqst2RxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmRqst2TxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

J1939RmAckmRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmAckmTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmRqstTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+subContainer

+subContainer

+subContainer

J1939RmRqstRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

62 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

**Figure 11: Configuration container J1939RmChannel with PDUs**

AUTOSAR CP R19-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from EcucPdu)*

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination +parameter

J1939RmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

**Figure 12: Configuration container J1939RmNode**

J1939RmCddUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1 J1939RmComUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmDcmUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmNmUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmRteUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 13: Configuration container J1939RmUser**

J1939RmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> J1939RmUser: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939RmNmNodeRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939RmNodeChannelRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

> J1939RmUser: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> > +choice

+choice

+choice

+choice

+choice

+subContainer

+reference

+reference

63 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

AUTOSAR CP R19-11

J1939RmComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

J1939NmNodeId: EcucIntegerParamDef min = 0 max = 255 symbolicNameValue = true

J1939RmUserId: EcucIntegerParamDef

J1939RmUserRequestIndication: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserSendRequest: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserAckPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+parameter

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

+parameter

+parameter

+parameter

J1939RmCddUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

64 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

**Figure 14: Configuration container J1939RmCddUser**

Ecu Configuration Description Template

+destination

J1939RmUserCddRef: EcucForeignReferenceDef

+parameter

+parameter

destinationType = ECUC-MODULE-CONFIGURATION-VALUES

EcucModuleConfigurationValues

*ARElement*

AUTOSAR CP R19-11

J1939RmUserAckIndication: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserRequestPGN: EcucIntegerParamDef

> min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+parameter

J1939RmUserSendAck: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserTimeoutSupervision: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserRequestPGN: EcucIntegerParamDef

J1939RmUserId: EcucIntegerParamDef

min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 15: Configuration container J1939RmDcmUser**

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

J1939RmUserId: EcucIntegerParamDef

J1939RmUserAckIndication: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserSendRequest: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

J1939RmUserAckPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

J1939RmDcmUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmRteUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

65 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

**Figure 16: Configuration container J1939RmRteUser**

AUTOSAR CP R19-11

J1939RmUserRequestIndication: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserRequestPGN: EcucIntegerParamDef

> min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

J1939RmUserSendAck: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserTimeoutSupervision: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+destination

J1939RmComIPduPGN: EcucIntegerParamDef

J1939RmComIPduRef: EcucReferenceDef

J1939RmComIPduExtId1: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 J1939RmComIPduExtId2: EcucIntegerParamDef

+reference

+parameter

+parameter

+parameter

*Module Description* Configuration of the J1939 Request Manager.

*SWS Item* **ECUC\_J1939Rm\_00043 :** 

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_J1939Rm\_00001 :** 

*Container Name* J1939RmGeneral

*Parent Container* J1939Rm

*Module Name J1939Rm*

*Post-Build Variant Support* true

+parameter

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 J1939RmComIPduExtId3: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 17: Configuration container J1939RmComIPdu**

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

J1939RmConfigSet 1 This container contains the configuration parameters and sub

J1939RmGeneral 1 Contains the general configuration parameters of the module.

containers of the AUTOSAR J1939Rm module.

min = 0 max = 262143 lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-65-0"></span>**10.1.1 J1939Rm**

*Included Containers* 

<span id="page-65-1"></span>**10.1.2 J1939RmGeneral**

*Configuration Parameters* 

66 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Description* Contains the general configuration parameters of the module.

AUTOSAR CP R19-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*SWS Item* **ECUC\_J1939Rm\_00003 :**  *Name* J1939RmDevErrorDetect

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Parent Container* J1939RmGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Rm\_00084 :**  *Name* J1939RmGatewaySupport

*Value Configuration Class Pre-compile time* X All Variants

messages.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enables/disables support for routing Request and Acknowledgement

*Link time* -- *Post-build time* --

*Description* Execution cycle of J1939Rm\_MainFunction in seconds.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* ]0 .. INF[

*Scope / Dependency* scope: ECU

*Parent Container* J1939RmGeneral

*Type* EcucBooleanParamDef

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* J1939RmGeneral

*Type* EcucFloatParamDef

*Parent Container* J1939RmGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Rm\_00004 :**  *Name* J1939RmMainFunctionPeriod

*SWS Item* **ECUC\_J1939Rm\_00054 :**  *Name* J1939RmSupportAckIndication

67 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Description* Pre-processor switch for enabling support of acknowledgement indications.

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* J1939RmGeneral

*Type* EcucBooleanParamDef

*Parent Container* J1939RmGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Rm\_00057 :** 

*Name* J1939RmSupportRequestTransmission

*Parent Container* J1939RmGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Rm\_00056 :** 

*Name* J1939RmSupportRequestIndication

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Parent Container* J1939RmGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Rm\_00073 :**  *Name* J1939RmSupportRequest2

*SWS Item* **ECUC\_J1939Rm\_00055 :** 

*Name* J1939RmSupportAckTransmission

transmission.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling support of acknowledgement

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling support of the Request2 PG. Please note: Transfer is not supported.

> *Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling support of request indications.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling support of request transmission.

*Link time* --

68 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling version info API support.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling support of request timeout supervision.

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

<span id="page-68-0"></span>**10.1.3 J1939RmConfigSet**

*Configuration Parameters* 

<span id="page-68-1"></span>**10.1.4 J1939RmChannel**

*Included Containers* 

*Parent Container* J1939Rm

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* J1939RmGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Rm\_00002 :**  *Name* J1939RmVersionInfoApi *Parent Container* J1939RmGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Rm\_00017 :**  *Container Name* J1939RmConfigSet

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_J1939Rm\_00009 :** 

*SWS Item* **ECUC\_J1939Rm\_00058 :** 

*Name* J1939RmSupportTimeoutSupervision

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

69 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Description* This container contains the configuration parameters and sub containers of

J1939RmChannel 1..\* Contains the parameters for a CAN channel supported by the J1939 Request Manager.

node (identified by an ECU address).

J1939RmNode 1..\* Contains the parameters for the support of a logical J1939

the AUTOSAR J1939Rm module.

*Description* Contains the parameters for a CAN channel supported by the J1939

*Description* Number of transmitted Acknowledgement messages that can be stored.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Number of transmitted Request2 messages that can be stored.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Number of transmitted Request messages that can be stored.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Request Manager.

*Container Name* J1939RmChannel *Parent Container* J1939RmConfigSet

*SWS Item* **ECUC\_J1939Rm\_00007 :**  *Name* J1939RmAckQueueSize *Parent Container* J1939RmChannel

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Rm\_00074 :**  *Name* J1939RmRequestQueue2Size

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* J1939RmChannel

*Type* EcucIntegerParamDef

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* J1939RmChannel

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Rm\_00006 :**  *Name* J1939RmRequestQueueSize

70 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

> Contains the configuration of the I-PDU used to receive the Acknowledgement PG. This PDU consumes a meta data item

Contains the configuration of the I-PDU used to transmit the Acknowledgement PG. This PDU produces a meta data item

Contains the configuration of the I-PDU used to receive the Request2 PG. This PDU consumes a meta data item of type

Contains the configuration of the I-PDU used to transmit the Request2 PG. This PDU produces a meta data item of type

Contains the configuration of the I-PDU used to receive the Request PG. This PDU consumes a meta data item of type

Contains the configuration of the I-PDU used to transmit the Request PG. This PDU produces a meta data item of type

*SWS Item* **ECUC\_J1939Rm\_00008 :** 

*Parent Container* J1939RmChannel

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Rm\_00051 :** 

*Name* J1939RmComMNetworkHandleRef

*Container Name Multiplicity Scope / Dependency* 

*Type* Symbolic name reference to [ ComMChannel ]

*Multiplicity* 1

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

J1939RmAckmRxPdu 0..1

J1939RmAckmTxPdu 0..1

J1939RmRqst2RxPdu 0..1

J1939RmRqst2TxPdu 0..1

J1939RmRqstRxPdu 0..1

J1939RmRqstTxPdu 0..1

<span id="page-70-0"></span>**10.1.5 J1939RmAckmRxPdu**

*SWS Item* **ECUC\_J1939Rm\_00011 :**  *Container Name* J1939RmAckmRxPdu

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* J1939RmChannel

*Name* J1939RmRequestTimeoutMonitors

*Description* Number of transmitted requests that can be monitored for timeout.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Reference to the channel defined by the ComMChannel providing access to the unique channel index ComMChannelId.

of type CAN\_ID\_32.

of type CAN\_ID\_32.

CAN\_ID\_32.

CAN\_ID\_32.

CAN\_ID\_32.

CAN\_ID\_32.

71 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

Contains the configuration of the I-PDU used to receive the

Acknowledgement PG. This PDU consumes a meta data item of type

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Contains the configuration of the I-PDU used to transmit the

Acknowledgement PG. This PDU produces a meta data item of type

*Parent Container* J1939RmChannel

*SWS Item* **ECUC\_J1939Rm\_00015 :**  *Name* J1939RmAckmRxPduId *Parent Container* J1939RmAckmRxPdu

*SWS Item* **ECUC\_J1939Rm\_00016 :**  *Name* J1939RmAckmRxPduRef *Parent Container* J1939RmAckmRxPdu

*SWS Item* **ECUC\_J1939Rm\_00012 :**  *Container Name* J1939RmAckmTxPdu *Parent Container* J1939RmChannel

*SWS Item* **ECUC\_J1939Rm\_00018 :**  *Name* J1939RmAckmTxPduId *Parent Container* J1939RmAckmTxPdu

CAN\_ID\_32.

*Description* The I-PDU identifier used for TxConfirmation from PduR.

*Type* Reference to [ Pdu ]

CAN\_ID\_32.

*Description* The I-PDU identifier used for RxIndication from PduR.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the Pdu object representing the I-PDU.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Post-Build Variant Value* false

<span id="page-71-0"></span>**10.1.6 J1939RmAckmTxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

72 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

<span id="page-72-0"></span>**10.1.7 J1939RmRqstRxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_J1939Rm\_00019 :**  *Name* J1939RmAckmTxPduRef *Parent Container* J1939RmAckmTxPdu

*SWS Item* **ECUC\_J1939Rm\_00013 :**  *Container Name* J1939RmRqstRxPdu *Parent Container* J1939RmChannel

*SWS Item* **ECUC\_J1939Rm\_00020 :**  *Name* J1939RmRqstRxPduId *Parent Container* J1939RmRqstRxPdu

*SWS Item* **ECUC\_J1939Rm\_00021 :**  *Name* J1939RmRqstRxPduRef *Parent Container* J1939RmRqstRxPdu

*Type* Reference to [ Pdu ]

*Type* Reference to [ Pdu ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the Pdu object representing the I-PDU.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Contains the configuration of the I-PDU used to receive the Request PG.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The I-PDU identifier used for RxIndication from PduR.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the Pdu object representing the I-PDU.

This PDU consumes a meta data item of type CAN\_ID\_32.

73 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-

BUILD

*Post-build time* --

*Description* Contains the configuration of the I-PDU used to transmit the Request PG.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Description* The I-PDU identifier used for TxConfirmation from PduR.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the Pdu object representing the I-PDU.

This PDU produces a meta data item of type CAN\_ID\_32.

*Scope / Dependency* scope: local

*No Included Containers* 

<span id="page-73-0"></span>**10.1.8 J1939RmRqstTxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-73-1"></span>**10.1.9 J1939RmRqst2RxPdu**

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_J1939Rm\_00014 :**  *Container Name* J1939RmRqstTxPdu *Parent Container* J1939RmChannel

*SWS Item* **ECUC\_J1939Rm\_00022 :**  *Name* J1939RmRqstTxPduId *Parent Container* J1939RmRqstTxPdu

*SWS Item* **ECUC\_J1939Rm\_00023 :**  *Name* J1939RmRqstTxPduRef *Parent Container* J1939RmRqstTxPdu

*SWS Item* **ECUC\_J1939Rm\_00075 :**  *Container Name* J1939RmRqst2RxPdu *Parent Container* J1939RmChannel

*Type* Reference to [ Pdu ]

74 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Description* Contains the configuration of the I-PDU used to receive the Request2 PG.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This PDU consumes a meta data item of type CAN\_ID\_32.

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-74-0"></span>**10.1.10 J1939RmRqst2TxPdu**

*SWS Item* **ECUC\_J1939Rm\_00076 :**  *Container Name* J1939RmRqst2TxPdu *Parent Container* J1939RmChannel

*SWS Item* **ECUC\_J1939Rm\_00080 :**  *Name* J1939RmRqst2TxPduId *Parent Container* J1939RmRqst2TxPdu

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_J1939Rm\_00078 :**  *Name* J1939RmRqst2RxPduId *Parent Container* J1939RmRqst2RxPdu

*SWS Item* **ECUC\_J1939Rm\_00077 :**  *Name* J1939RmRqst2RxPduRef *Parent Container* J1939RmRqst2RxPdu

*Type* Reference to [ Pdu ]

*Description* The I-PDU identifier used for RxIndication from PduR.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the Pdu object representing the I-PDU.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

75 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Contains the configuration of the I-PDU used to transmit the Request2 PG.

*Description* The I-PDU identifier used for TxConfirmation from PduR.

*Value Configuration Class Pre-compile time* X All Variants

This PDU produces a meta data item of type CAN\_ID\_32.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant Value* false

<span id="page-75-0"></span>**10.1.11 J1939RmNode**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* J1939RmNode

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_J1939Rm\_00079 :**  *Name* J1939RmRqst2TxPduRef *Parent Container* J1939RmRqst2TxPdu

*SWS Item* **ECUC\_J1939Rm\_00049 :** 

*SWS Item* **ECUC\_J1939Rm\_00005 :**  *Name* J1939RmNmNodeRef *Parent Container* J1939RmNode

*SWS Item* **ECUC\_J1939Rm\_00052 :**  *Name* J1939RmNodeChannelRef

*Type* Reference to [ J1939RmChannel ]

*Container Name* J1939RmNode *Parent Container* J1939RmConfigSet

*Type* Reference to [ Pdu ]

*Description* Reference to the Pdu object representing the I-PDU.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Contains the parameters for the support of a logical J1939 node (identified

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

by an ECU address).

*Description* Reference to the corresponding J1939Nm node.

*Type* Symbolic name reference to [ J1939NmNode ]

*Description* Reference to the channels this node has access to.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

76 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

and acknowledgement interfaces of J1939Rm.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

may use all services provided by J1939Rm.

indication and transmission of acknowledgement.

J1939Rm User representing an application software

component (SW-C). SW-Cs may use all services provided by

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

J1939RmUser 1..\* Contains the configuration of a module that uses the request

*Description* Contains the configuration of a module that uses the request and acknowledgement interfaces of J1939Rm.

J1939RmCddUser 0..1 J1939Rm User representing a complex driver (CDD). CDDs

J1939RmNmUser 0..1 J1939Rm User representing the J1939Nm. Requires request

requests for COM I-PDUs. J1939RmDcmUser 0..1 J1939Rm User representing the J1939Dcm. Requires request

the J1939Rm via service ports.

J1939RmComUser 0..1 J1939Rm User representing AUTOSAR COM. Supports

indication.

*Multiplicity Configuration* 

*Included Containers* 

*Post-Build Variant* 

*Container Choices* 

*Class* 

*Scope / Dependency* scope: local

<span id="page-76-0"></span>**10.1.12 J1939RmUser**

*Multiplicity* true

J1939RmRteUser 0..1

<span id="page-76-1"></span>**10.1.13 J1939RmNmUser**

*Multiplicity* true

*Post-Build Variant* 

*SWS Item* **ECUC\_J1939Rm\_00071 :** 

*Container Name* J1939RmNmUser *Parent Container* J1939RmUser

*Multiplicity Configuration* 

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_J1939Rm\_00010 :** 

*Container Name Multiplicity Scope / Dependency* 

*Choice container Name* J1939RmUser *Parent Container* J1939RmNode

*Class* 

77 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Description* J1939Rm User representing the J1939Nm. Requires request indication.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* J1939Rm User representing the J1939Dcm. Requires request indication and transmission of acknowledgement.

*Description* Identifier used by J1939Dcm when calling J1939Rm\_SendAck.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* PGN of DMx PG supported by J1939Dcm.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Multiplicity Configuration* 

*Configuration Parameters* 

<span id="page-77-0"></span>**10.1.14 J1939RmDcmUser**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..\*

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Range* 0 .. 262143

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_J1939Rm\_00068 :** 

*SWS Item* **ECUC\_J1939Rm\_00072 :** 

*SWS Item* **ECUC\_J1939Rm\_00070 :**  *Name* J1939RmUserRequestPGN

*Parent Container* J1939RmDcmUser

*Type* EcucIntegerParamDef

*Name* J1939RmUserId *Parent Container* J1939RmDcmUser

*Container Name* J1939RmDcmUser *Parent Container* J1939RmUser

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Class* 

78 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*No Included Containers* 

*Post-Build Variant* 

*Class* 

<span id="page-78-0"></span>**10.1.15 J1939RmCddUser**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..\*

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 0 .. 262143

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_J1939Rm\_00025 :** 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_J1939Rm\_00066 :** 

*SWS Item* **ECUC\_J1939Rm\_00028 :**  *Name* J1939RmUserAckIndication

*Parent Container* J1939RmCddUser

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Rm\_00061 :**  *Name* J1939RmUserAckPGN *Parent Container* J1939RmCddUser

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Description* J1939Rm User representing a complex driver (CDD). CDDs may use all

*Pre-compile time* X All Variants

<apiServicePrefix>\_AckIndication. In case of RTE, the operation

AckIndication of the required port J1939Rm\_AckIndication\_{user} is called.

services provided by J1939Rm.

*Link time* -- *Post-build time* --

*Description* Enable AckIndication for this module. In case of CDD, the name is

*Link time* -- *Post-build time* --

*Description* PGN supported to be acknowledged to this module. The PGNs supported by different modules should usually be disjunctive.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* J1939RmCddUser *Parent Container* J1939RmUser

79 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Description* Identifier used by a module using J1939Rm. This parameter is only

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enable RequestIndication for this module. In case of J1939Nm or

J1939Rm\_RequestIndication\_{user}.

*Link time* -- *Post-build time* --

*Description* PGN supported to be requested from this module. The PGNs supported by different modules should usually be disjunctive.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

acknowledgements.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

required when the module uses transmission of requests or

J1939Dcm, the name is fixed. In case of CDD, the name is

the operation RequestIndication of the required port

<apiServicePrefix>\_RequestIndication. In case of RTE, J1939Rm will call

*Name* J1939RmUserId *Parent Container* J1939RmCddUser

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..\*

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 0 .. 262143

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_J1939Rm\_00027 :**  *Name* J1939RmUserRequestIndication

*Parent Container* J1939RmCddUser

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Rm\_00026 :**  *Name* J1939RmUserRequestPGN

*Parent Container* J1939RmCddUser

*Type* EcucIntegerParamDef

80 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*SWS Item* **ECUC\_J1939Rm\_00030 :**  *Name* J1939RmUserSendAck *Parent Container* J1939RmCddUser

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Rm\_00029 :**  *Name* J1939RmUserSendRequest

*Parent Container* J1939RmCddUser

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Rm\_00031 :** 

*Parent Container* J1939RmCddUser

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Rm\_00042 :**  *Name* J1939RmUserCddRef *Parent Container* J1939RmCddUser

*Name* J1939RmUserTimeoutSupervision

module.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the CDD module description.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enable the SendRequest API for this module. In case of RTE, the

*Link time* -- *Post-build time* --

*Description* Enable RequestTimeoutIndication and CancelRequestTimeout for this

RequestTimeoutIndication: In case of CDD, the name is

operation RequestTimeoutIndication of the required port J1939Rm\_RequestTimeoutIndication\_{user} is called.

CancelRequestTimeout: In case of RTE, the operation

CancelRequestTimeout of the provided port J1939Rm\_CancelRequestTimeout\_{user} is called.

<apiServicePrefix>\_RequestTimeoutIndication. In case of RTE, the

operation SendRequest of the provided port J1939Rm\_SendRequest\_{user} is called.

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Description* Enable the SendAck API for this module. In case of RTE, the operation

SendAck of the provided port J1939Rm\_SendAck\_{user} is called.

81 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Type* Foreign reference to [ ECUC-MODULE-CONFIGURATION-VALUES ]

*Description* J1939Rm User representing an application software component (SW-C).

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enable AckIndication for this module. In case of CDD, the name is

*Link time* -- *Post-build time* --

SW-Cs may use all services provided by the J1939Rm via service ports.

<apiServicePrefix>\_AckIndication. In case of RTE, the operation

AckIndication of the required port J1939Rm\_AckIndication\_{user} is called.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-81-0"></span>**10.1.16 J1939RmRteUser**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..\*

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 0 .. 262143

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_J1939Rm\_00069 :** 

*SWS Item* **ECUC\_J1939Rm\_00028 :**  *Name* J1939RmUserAckIndication

*Parent Container* J1939RmRteUser

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Rm\_00061 :**  *Name* J1939RmUserAckPGN *Parent Container* J1939RmRteUser

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* J1939RmRteUser *Parent Container* J1939RmUser

82 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

*Description* PGN supported to be acknowledged to this module. The PGNs supported by different modules should usually be disjunctive.

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* Identifier used by a module using J1939Rm. This parameter is only

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enable RequestIndication for this module. In case of J1939Nm or

J1939Rm\_RequestIndication\_{user}.

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

required when the module uses transmission of requests or

J1939Dcm, the name is fixed. In case of CDD, the name is

the operation RequestIndication of the required port

<apiServicePrefix>\_RequestIndication. In case of RTE, J1939Rm will call

*Value Configuration Class Pre-compile time* X All Variants

acknowledgements.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..\*

*Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Range* 0 .. 262143

*Scope / Dependency* scope: local

*Parent Container* J1939RmRteUser

*Type* EcucIntegerParamDef

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Parent Container* J1939RmRteUser

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Rm\_00026 :**  *Name* J1939RmUserRequestPGN

*SWS Item* **ECUC\_J1939Rm\_00027 :**  *Name* J1939RmUserRequestIndication

*Name* J1939RmUserId *Parent Container* J1939RmRteUser

*SWS Item* **ECUC\_J1939Rm\_00025 :** 

83 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Description* PGN supported to be requested from this module. The PGNs supported by different modules should usually be disjunctive.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enable the SendRequest API for this module. In case of RTE, the

*Link time* -- *Post-build time* --

*Description* Enable RequestTimeoutIndication and CancelRequestTimeout for this

RequestTimeoutIndication: In case of CDD, the name is

operation RequestTimeoutIndication of the required port J1939Rm\_RequestTimeoutIndication\_{user} is called.

CancelRequestTimeout: In case of RTE, the operation

<apiServicePrefix>\_RequestTimeoutIndication. In case of RTE, the

operation SendRequest of the provided port J1939Rm\_SendRequest\_{user} is called.

*Description* Enable the SendAck API for this module. In case of RTE, the operation

SendAck of the provided port J1939Rm\_SendAck\_{user} is called.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* J1939RmRteUser

*Type* EcucBooleanParamDef

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* J1939RmRteUser

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Rm\_00031 :** 

*Name* J1939RmUserTimeoutSupervision

module.

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_J1939Rm\_00030 :**  *Name* J1939RmUserSendAck *Parent Container* J1939RmRteUser

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Rm\_00029 :**  *Name* J1939RmUserSendRequest

*Class* 

84 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Link time* --

CancelRequestTimeout of the provided port J1939Rm\_CancelRequestTimeout\_{user} is called.

*Post-build time* --

*Description* J1939Rm User representing AUTOSAR COM. Supports requests for COM

J1939RmComIPdu 0..\* Contains the configuration of an I-PDU that is to be transmitted on request by COM.

*Description* Contains the configuration of an I-PDU that is to be transmitted on request

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Scope / Dependency* scope: local

<span id="page-84-0"></span>**10.1.17 J1939RmComUser**

*Multiplicity* true

<span id="page-84-1"></span>**10.1.18 J1939RmComIPdu**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true

*Range* 0 .. 255 *Default value* --

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*Post-Build Variant* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_J1939Rm\_00067 :** 

I-PDUs.

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_J1939Rm\_00032 :** 

*SWS Item* **ECUC\_J1939Rm\_00081 :**  *Name* J1939RmComIPduExtId1 *Parent Container* J1939RmComIPdu

*Type* EcucIntegerParamDef

by COM.

*Description* First extended identifier byte of the COM I-PDU.

*Container Name* J1939RmComIPdu *Parent Container* J1939RmComUser

*Container Name* J1939RmComUser *Parent Container* J1939RmUser

*No Included Containers* 

*Post-Build Variant* 

*Class* 

85 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Multiplicity Configuration Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Class Link time* X VARIANT-LINK-TIME

*Description* Second extended identifier byte of the COM I-PDU.

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Range* 0 .. 262143

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_J1939Rm\_00033 :**  *Name* J1939RmComIPduPGN *Parent Container* J1939RmComIPdu *Description* PGN of the COM I-PDU.

*Type* EcucIntegerParamDef

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* --

*SWS Item* **ECUC\_J1939Rm\_00083 :**  *Name* J1939RmComIPduExtId3 *Parent Container* J1939RmComIPdu

*Type* EcucIntegerParamDef

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* --

*SWS Item* **ECUC\_J1939Rm\_00082 :**  *Name* J1939RmComIPduExtId2 *Parent Container* J1939RmComIPdu

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Third extended identifier byte of the COM I-PDU.

86 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

General [\[4\].](#page-9-3)

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-86-0"></span>**10.2Published Information**

*SWS Item* **ECUC\_J1939Rm\_00065 :**  *Name* J1939RmComIPduRef *Parent Container* J1939RmComIPdu

*Type* Reference to [ Pdu ]

*Description* Reference to the Pdu object representing the I-PDU.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

For details, refer to the chapter 10.3 "Published Information" in the SWS BSW

87 of 87 Document ID 611:AUTOSAR\_SWS\_SAEJ1939RequestManager - AUTOSAR confidential -