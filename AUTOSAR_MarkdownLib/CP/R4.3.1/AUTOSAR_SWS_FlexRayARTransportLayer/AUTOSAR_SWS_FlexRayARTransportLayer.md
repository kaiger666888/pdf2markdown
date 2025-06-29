AUTOSAR Transport Layer

Editorial changes

established

introduced

added.

handling

FC(OVFLW)

correctness

Changed attribute

FrArTpSduTxId

 Chapters Runtime Errors, and Transient Faults have been

Meta Data handling has been

Requirements about handling

for FrArTpSduRxId and

 Removed obsolete ECU configuration elements

Clarified meaning of FrArTpTc

Revised routing path const

Clarified requirements for sending

Harmonization of API descriptions

 Development Error Tracer has been replaced by Default Error Tracer

negative TxConfirmations has been

Ecuc.postBuildVariantValue to false

Clarification regarding NULL pointer

1 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of FlexRay

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 601

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

returns E\_NOT\_OK

parameters

Functions Editorial changes

documentation

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

 Retry of FrIf\_Transmit mechanism has been removed in case this API

 Removed FRARTP prefix for fields of FrTp frames and used camel case notation consistently for EcuC

Removed NotifResultType from

Std\_ReturnType in the APIs Removed the 'Timing' row from the API table(s) of chapter 'Scheduled

Removed chapter(s) on change

to connections at runtime Reserved Tx N-PDUs for high

 TP API improvements and fixes Adapted to new BSW General

FrTp\_ParameterValueType, FrTp\_ChangeResultType, FrTp\_CancelResultType,

Added parameter configPtr to

Com Stack API functions

Adapted service IDs of standardized

priority connections

 Adapted to the 4.x TP API Removed private types

FrTp\_PduInfoType

FrArTp\_Init

 Organization of PDUs in PDU pools Dynamic assignment of Tx N-PDUs

ComStackTypes and replaced by

Reentrancy for

**Document Change History**

3

APIs

cancelation

API syntax

functions

Router.

extended

mation() and

Modified FRTP195

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2011-04-15 4.0.2 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

3 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Added new TP layer status to Table

 Corrected inconsistencies of the attributes Synchronicity and

FrTp\_CancelTransmitRequest, FrTp\_CancelReceiveRequest and FrTp\_ChangeParameterRequest

Added information about selection of

FlexRay TP Protocol Engine Added support for TP receive

Updated FrTp\_ChangeParameter

Added FRTP222, FRTP223

callback RxIndication Legal disclaimer revised

Legal disclaimer revised

Use parameter PduInfoType in

Clarified the role and purpose of the

PduR\_FrTpChangeParameterConfir

PduR\_FrTpCancelTransmitConfirm ation() with respect to the PDU

Document meta information

 "Advice for users" revised "Revision Information" added

Small layout adaptations made

Chapter 10

decision

Template.

Initial Release

 Correction in Interaction Diagram Various descriptions adapted in

Added BSW00435 due to WP112

Adaptation of chapter 5.4.2 to new

 Document structure adapted to common Release 2.0 SWS

 Changing API FrTp\_Transmit Several wording corrections

SRS Requirement Legal disclaimer revised

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

4 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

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

5 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

7.3.6 [Acknowledgement Frame \(AF\)..........................................................](#page-38-0) 39 7.3.7 Error Handling of the FT Field [...........................................................](#page-40-0) 41 7.3.8 [Addressing Errors..............................................................................](#page-42-0) 43 7.4 Further Principles of Working [.....................................................................](#page-42-1) 43 7.4.1 [Decision of Segmentation..................................................................](#page-42-2) 43 7.4.2 [Scheduling of PDUs during Transmission](#page-42-3) ......................................... 43 7.4.3 [Detection of Receiving Connection....................................................](#page-43-0) 44 7.4.4 [Single Frame Handling during Reception](#page-43-1) .......................................... 44 7.4.5 [Addressing with Meta Data................................................................](#page-43-2) 44 7.4.6 [Sending and Receiving within the same connection..........................](#page-44-0) 45 7.4.7 Behavior on Timeouts and Errors [......................................................](#page-44-1) 45 7.4.7.1 [Handling of negative TxConfirmations............................................](#page-45-0) 46 7.4.7.2 [No Acknowledgement configured for the Channel](#page-45-1) ......................... 46 7.4.7.3 [Acknowledgement without Retry configured for the Channel](#page-45-2) ......... 46 7.4.7.4 [Acknowledgement with Retry configured for the Channel](#page-46-0) .............. 47 7.4.8 [Transmit Cancellation........................................................................](#page-46-1) 47 7.4.9 [Receive Cancellation.........................................................................](#page-47-0) 48 7.4.10 [Parameter Changing..........................................................................](#page-47-1) 48 7.4.11 [Data Handling, Block Size and WAIT-Frames](#page-47-2) ................................... 48 7.4.11.1 [Unsegmented Transfer..................................................................](#page-48-0) 49 7.4.11.2 [Segmented Transfer......................................................................](#page-49-0) 50 7.4.11.3 [Buffer Locking................................................................................](#page-50-0) 51 7.4.11.4 Data Bytes in First Frames [............................................................](#page-51-0) 52 7.4.12 Ignored Frames [.................................................................................](#page-51-1) 52 7.5 [Buffer Access Modes in the FlexRay Interface...........................................](#page-51-2) 52 7.6 Error classification [......................................................................................](#page-51-3) 52 7.6.1 [Development Errors...........................................................................](#page-51-4) 52 7.6.2 Runtime Errors [..................................................................................](#page-52-0) 53 7.6.3 [Transient Faults.................................................................................](#page-52-1) 53 7.7 [Error detection............................................................................................](#page-52-2) 53 7.8 Error notification [.........................................................................................](#page-52-3) 53

7 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

8 [API specification.........................................................................................](#page-53-0) 54

8.1 [Imported types............................................................................................](#page-53-1) 54 8.2 Type definitions [..........................................................................................](#page-53-2) 54 8.3 [Function definitions.....................................................................................](#page-53-3) 54 8.3.1 [Standard functions.............................................................................](#page-54-0) 55 8.3.1.1 FrArTp\_GetVersionInfo [..................................................................](#page-54-1) 55 8.3.2 Initialization and Shutdown [................................................................](#page-54-2) 55 8.3.2.1 FrArTp\_Init [.....................................................................................](#page-54-3) 55 8.3.2.2 FrArTp\_Shutdown [..........................................................................](#page-54-4) 55 8.3.3 Normal Operation [..............................................................................](#page-55-0) 56 8.3.3.1 FrArTp\_Transmit [............................................................................](#page-55-1) 56 8.3.3.2 FrArTp\_CancelTransmit [.................................................................](#page-55-2) 56 8.3.3.3 FrArTp\_CancelReceive [..................................................................](#page-56-0) 57 8.3.3.4 [FrArTp\\_ChangeParameter.............................................................](#page-56-1) 57 8.4 [Call-back notifications.................................................................................](#page-57-0) 58 8.4.1 FrArTp\_TriggerTransmit [....................................................................](#page-57-1) 58 8.4.2 [FrArTp\\_RxIndication..........................................................................](#page-57-2) 58 8.4.3 FrArTp\_TxConfirmation [.....................................................................](#page-58-0) 59

8.5 Scheduled functions [...................................................................................](#page-58-1) 59 8.5.1 [FrArTp\\_MainFunction........................................................................](#page-58-2) 59 8.6 [Expected Interfaces....................................................................................](#page-58-3) 59 8.6.1 [Mandatory Interfaces.........................................................................](#page-58-4) 59 8.6.2 [Optional Interfaces.............................................................................](#page-59-0) 60

9 [Sequence diagrams....................................................................................](#page-60-0) 61

10 Configuration specification [.........................................................................](#page-73-0) 74

10.1 [How to read this chapter.............................................................................](#page-73-1) 74 10.2 [Containers and configuration parameters...................................................](#page-73-2) 74 10.2.1 FrArTp [...............................................................................................](#page-76-0) 77 10.2.2 [FrArTpGeneral...................................................................................](#page-76-1) 77 10.2.3 FrArTpChannel [..................................................................................](#page-78-0) 79 10.2.4 FrArTpPdu [.........................................................................................](#page-85-0) 86 10.2.5 FrArTpConnection [.............................................................................](#page-87-0) 88 10.2.6 FrArTpTxSdu [.....................................................................................](#page-89-0) 90 10.2.7 [FrArTpRxSdu.....................................................................................](#page-89-1) 90 10.2.8 [FrArTpMultipleConfig.........................................................................](#page-90-0) 91 10.3 [Published Information.................................................................................](#page-91-0) 92 10.4 [Important Issues on Configuration..............................................................](#page-91-1) 92 10.4.1 [Start and Stop of the Timing Parameters...........................................](#page-91-2) 92 10.4.2 How to get an ISO 15765-2 [compliant Channel / Connection............](#page-91-3) 92 10.4.3 [Dependencies among the Parameters](#page-92-0) .............................................. 93 10.4.4 [Timing Constraints.............................................................................](#page-92-1) 93 10.4.5 [Configuration Requirements on the FlexRay AUTOSAR Transport](#page-92-2) 

9.1 [N-SDU Transmission..................................................................................](#page-60-1) 61 9.1.1 [Unsegmented N-SDU Transmission..................................................](#page-60-2) 61 9.1.2 [Segmented N-SDU Transmission without Retry................................](#page-61-0) 62 9.1.3 [Segmented N-SDU Transmission with Retry.....................................](#page-61-1) 62 9.1.3.1 [N-PDU Transmission during N-SDU Transmission](#page-63-0) ........................ 64 9.1.4 [N-PDU Data Copying during N-SDU Transmission](#page-64-0) ........................... 65 9.1.4.1 [Transmit Cancellation.....................................................................](#page-65-0) 66 9.2 [N-SDU Reception.......................................................................................](#page-66-0) 67 9.2.1 [Unsegmented N-SDU Reception.......................................................](#page-66-1) 67 9.2.2 [N-PDU Data Copying during Unsegmented N-SDU Reception](#page-66-2) ......... 67 9.2.3 [Segmented N-SDU Reception...........................................................](#page-68-0) 69 9.2.4 [Wait for Buffer during Segmented N-SDU Reception](#page-70-0) ........................ 71 9.2.5 [N-PDU Data Copying during Segmented N-SDU Reception.............](#page-71-0) 72 9.2.6 [N-PDU Transmission during N-SDU Reception.................................](#page-71-1) 72 9.2.7 [Receive Cancellation.........................................................................](#page-72-0) 73

8 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

Layer [.................................................................................................](#page-92-2) 93

10.4.6 [Configuration Requirements on the FlexRay Interface](#page-93-0) ...................... 94

11 [Not applicable requirements.......................................................................](#page-94-0) 95

<span id="page-8-0"></span>**1 Introduction and functional overview**

messages that do not fit in a single FlexRay L-SDU.

determining whether a transport protocol has to be used or not.

basic software module FlexRay AUTOSAR Transport Layer (FrArTp).

This specification describes the functionality, API, and configuration of the AUTOSAR

The FlexRay AUTOSAR Transport Layer module resides between the PDU Router [\[6\]](#page-11-3) and the FlexRay Interface [\[5\]](#page-11-4) (see [Figure 1,](#page-8-1) according to [\[2\]\)](#page-11-5). The main purpose of FlexRay AUTOSAR Transport Layer module is segmentation and reassembly of

The PDU Router deploys I-PDUs of AUTOSAR COM or DCM to different communication protocols. The routing through a network system type (e.g. CAN, LIN and FlexRay) depends on the I-PDU identifier. The PDU-Router is also in charge of

The FlexRay Interface (FrIf) provides mechanisms to access a FlexRay bus channel regardless of its location (µC internal/external). It abstracts from the location of FlexRay controllers (on chip / onboard), the ECU hardware layout and the number of FlexRay drivers. The FrIf is in charge to route received PDUs to the FlexRay AUTOSAR Transport Layer module, the PDU Router, the FlexRay NM and the XCP.

<span id="page-8-1"></span>9 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

**Figure 1: AUTOSAR FlexRay Layered Architecture**

Among others, the FlexRay AUTOSAR Transport Layer includes the following

- Configurable to be compliant to ISO 15765-2 regarding frame layout and

This specification supports only the AUTOSAR FlexRay transport protocol derived from ISO 15765-2, which was used as standard in AUTOSAR release 3.x and below. Since AUTOSAR release 4.0, the standard FlexRay transport layer [\[11\]](#page-11-6) is compatible to ISO 10681-2. For AUTOSAR release 3.2, a back port of the ISO 10681-2 compliant FlexRay transport layer has been created as a separate document named FlexRay ISO Transport Layer. Thus, both in AUTOSAR release 3.2 and 4.0, users must be cautious in choosing which specification to use for FlexRay Transport Layer.

It is an AUTOSAR decision to base the specification of Basic Software modules on existing standards. The FlexRay AUTOSAR Transport Layer specification is based on the international standard ISO 15765-2 (Diagnostics on CAN), which is the most

The basic idea is to have an ISO 15765-2 compliant Transport Layer, which allows by the means of static configuration to add one or more optional features (like acknowledgement) per channel independently of each other. Of course, by adding such a feature the compliance to ISO 15765-2 gets lost for this particular channel. Additionally, the features are deactivatable at compile time. Even if they are compiled

The rationale behind some of the provided features is the usage of this transport

Since addressing within ISO 15765-2 is specific for the CAN bus system (CAN identifier), it is obvious that another approach is taken within FlexRay AUTOSAR

Although FlexRay transport protocol is at first set to vehicle diagnostic systems, it has been developed to also deal with requirements from other FlexRay based systems

layer not only for diagnostic purposes but also for Inter-ECU communication.

-1 Bytes payload

- Segmentation of data in send direction - Collection of data in receive direction

- Acknowledgement (and Retry)

- 2 or 4 Bytes address information

- 1:1 and 1:n connections

- Transfer of up to 2<sup>32</sup>

common in automotive area.

Transport Layer.

needing a transport layer protocol.

in, they are still deactivatable by static configuration.

sequences

- Control of data flow - Detection of errors

features:

10 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

Following acronyms and abbreviations have a local scope only and therefore are not

Channel A channel hosts a group of connections sharing the properties configurable by the

Connection Communication path between two nodes (1:1) or one node and the network (1:n),

I-PDU PDU of the AUTOSAR COM module; corresponds to an N-SDU of the FlexRay

L-SDU This is the SDU of the FlexRay Interface. It represents the same entity as the N-

N-PDU This is a PDU of the FlexRay AUTOSAR Transport Layer, which is given to the

N-SDU This is the SDU of the FlexRay AUTOSAR Transport Layer. In the AUTOSAR architecture, it is a set of data exchanged with the PDU Router. N-SDU ID Unique identifier of an SDU; used by upper layers such as the PDU Router to

PDU pool Set of FlexRay N-PDUs that share the same size and same addressing type.

AUTOSAR Transport Layer module to interact with the FlexRay Interface.

FlexRay Interface for Sending. It consists of address information, protocol control

characterized by the parameters in section [10.2.](#page-73-2)

PDU, but from the FlexRay Interface's point of view. L-SDU ID Unique identifier of an L-SDU; used by upper layers such as the FlexRay

information and the payload (N-SDU).

interact with the FlexRay Transport Layer.

FrArTp FlexRay AUTOSAR Transport Layer (derived from ISO 15765-2)

<span id="page-10-0"></span>**2 Acronyms and abbreviations**

parameters in section [10.2.](#page-73-2)

Frame Synonymous for N-PDU or L-SDU.

Transport Layer.

Message Synonymous for N-SDU or I-PDU.

contained in the AUTOSAR glossary.

*Acronym: Description:*

*Abbreviation: Description:*

FC Flow Control FF First Frame Fr FlexRay

FrIf FlexRay Interface

AF Acknowledgement Frame CF Consecutive Frame COM AUTOSAR COM module

PCI Protocol Control Information

FrTp FlexRay Transport Layer NM Network Management PDU Protocol Data Unit PduR PDU Router SDU Service Data Unit SF Single Frame

XCP Universal Calibration Protocol

FrIsoTp FlexRay ISO Transport Layer (ISO 10681-2)

11 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

<span id="page-11-0"></span>**3 Related documentation**

[1] List of Basic Software Modules

[2] Layered Software Architecture

[4] Requirements on FlexRay

[6] Specification of PDU Router

[8] Specification of Standard Types

[9] Specification of Platform Types

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-11-4"></span>AUTOSAR\_SWS\_FlexRayInterface.pdf

<span id="page-11-3"></span>AUTOSAR\_SWS\_PDURouter.pdf

[7] Specification of Communication Stack Types

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_PlatformTypes.pdf

<span id="page-11-6"></span>[11] Specification of FlexRay ISO Transport Layer

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-11-2"></span>**3.2 Related standards and norms**

Communication Layer Services

<span id="page-11-7"></span>[12] General Specification of Basic Software Modules

AUTOSAR\_SWS\_CommunicationStackTypes.pdf

[10] AUTOSAR Basic Software Module Description Template, AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_SWS\_FlexRayISOTransportLayer.pdf

Networks (CAN) — Part2: Network layer services

AUTOSAR\_SRS\_FlexRay.pdf

[5] Specification of FlexRay Interface

<span id="page-11-5"></span>AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements of Basic Software Modules

<span id="page-11-1"></span>**3.1 Input documents** 

12 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

<span id="page-11-8"></span>[13] ISO 15765-2(2003-11-11), Road vehicles — Diagnostics on Controller Area

[14] ISO 10681-2, Road vehicles — Communication on FlexRay — Part2:

<span id="page-12-1"></span>[15] FlexRay Communications System Protocol Specification Version 2.1

BSW General), which is also valid for FlexRay AUTOSAR Transport Layer.

required specification for FlexRay AUTOSAR Transport Layer.

AUTOSAR provides a General Specification on Basic Software modules [\[12\]](#page-11-7) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-12-0"></span>**3.3 Related specification**

13 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR architecture defines protocol specific transport layer (CanTp, LinTp, Fr[Ar]Tp, etc.). The FlexRay AUTOSAR Transport Layer covers only FlexRay

The FlexRay AUTOSAR Transport Layer has an interface to a single underlying

The FlexRay AUTOSAR Transport Layer can always be used for applications if the

<span id="page-13-0"></span>**4 Constraints and assumptions**

<span id="page-13-2"></span>**4.2 Applicability to car domains**

FlexRay Interface Layer and a single upper PDU Router.

<span id="page-13-1"></span>**4.1 Limitations**

transport protocol specifics.

FlexRay protocol was used.

14 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

<span id="page-14-0"></span>**5 Dependencies to other modules**

brief overview of the interactions.

<span id="page-14-1"></span>**5.1 PDU Router**

Transport Layer module:

received.

*PduR\_FrArTpStartOfReception*

*PduR\_FrArTpCopyRxData*

This section sets out relations between the FlexRay AUTOSAR Transport Layer module (FrArTp) and other AUTOSAR Basic Software modules. It contains brief descriptions of the services of the FrArTp that are called by other modules and of the services of other modules that are called by the FrArTp. The following picture gives a

15 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

**Figure 2: FrArTp interactions**

The following services of the PDU Router are called by the FlexRay AUTOSAR

By this API service, the FlexRay AUTOSAR Transport Layer module informs the upper layer (e.g. DCM via PDU Router) that a new message is being

By this API service, the FlexRay AUTOSAR Transport Layer module provides the data of one received segmented message part (N-PDU) to the upper layer.

By this API service, the FlexRay AUTOSAR Transport Layer module indicates

By this API service, the FlexRay AUTOSAR Transport Layer module asks the upper layer (e.g. DCM via PDU Router) of the message to provide data for the

By this API service, the FlexRay AUTOSAR Transport Layer module confirms the (un)successful sending of the complete message (N-SDU) to the actual

By this API service, the sending of a message (N-SDU) is cancelled. This

By this API service, the receiving of a message (N-SDU) is cancelled. This

By this API service, the STmin and BS values of a connection can be

By this API service, the sending of a frame (N-PDU) is triggered. Depending on configuration on the FlexRay Interface, the N-PDU is sent immediately or

By this API service, the FlexRay Interface indicates the reception of an FrArTp frame (N-PDU, please do not mistake this with a FlexRay frame) to the

By this API service, the FlexRay Interface confirms the (un)successful sending

The following services of the FlexRay Interface are called by the FlexRay AUTOSAR

The following services of the FlexRay AUTOSAR Transport Layer module are called

The following services of the FlexRay AUTOSAR Transport Layer module are called

By this API service, the sending of a message (N-SDU) is triggered.

the completed (un)successful reception of a message (N-SDU).

*PduR\_FrArTpRxIndication*

*PduR\_FrArTpCopyTxData*

*PduR\_FrArTpTxConfirmation*

sender (e.g. DCM).

*FrArTp\_CancelTransmit*

*FrArTp\_CancelReceive*

*FrArTp\_ChangeParameter*

changed.

<span id="page-15-0"></span>**5.2 FlexRay Interface**

Transport Layer module:

*FrIf\_Transmit*

by the FlexRay Interface:

*FrArTp\_RxIndication*

*FrArTp\_TxConfirmation*

service is optional (per channel).

service is optional (per channel).

after the call of FrArTp\_TriggerTransmit*.*

FrArTp. The FrArTp then processes this frame.

by the PDU Router:

*FrArTp\_Transmit*

next segmented message part (N-PDU).

16 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

of the frame containing the N-PDU over the FlexRay network.

By this API service, the FlexRay Interface makes the FrArTp to copy the N-PDU into the buffer provided by the FlexRay Interface. The FlexRay interface

By this API service, all global variables are initialized and each connection is

By this API service, all pending transport connections are closed, resources

then can start sending the FlexRay frame containing the N-PDU.

The following services of the FrArTp are called by the ECU State Manager:

For details, refer to the section 5.1.6 "Code file structure" in *SWS\_BSWGeneral.*

- FrArTp\_Cfg.h - pre-compile time configuration parameters

- SchM\_FrArTp.h – header file of TP related SchM declarations

SRS\_BSW\_00381, SRS\_BSW\_00383, SRS\_BSW\_00404)

**[SWS\_FrArTp\_00222]** ⌈ The FrArTp.h file shall include FrArTp\_Types.h.⌋ ()

- FrArTp\_MemMap.h – header file for Memory Mapping

- ComStack\_Types.h – header file for ComStack types

- Det.h – header file of the Default Error Tracer - PduR\_FrArTp.h – header file of PDU Router

- Std\_Types.h – header file for standard types

**[SWS\_FrArTp\_00195]** ⌈ The Header file structure shall include the following files

- FrArTp\_Types.h – header file for FrArTp specific types⌋ (SRS\_BSW\_00346,

*FrArTp\_TriggerTransmit*

<span id="page-16-0"></span>**5.3 ECU State Manager**

set into the idle state.

are freed and the module is stopped.

*FrArTp\_Shutdown*

*FrArTp\_Init*

<span id="page-16-1"></span>**5.4 File structure**

<span id="page-16-2"></span>**5.4.1 Code file structure**

<span id="page-16-3"></span>**5.4.2 Header file structure**

- FrArTp.h - general header file

- FrIf.h – header file of FrIf

named:

17 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

18 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

**Figure 3: FrArTp include hierarchy**

**[SWS\_FrArTp\_00213]** ⌈ The source code of the FrArTp shall not be processor and

<span id="page-17-0"></span>**5.4.3 Design Rules**

compiler dependent.⌋ (SRS\_BSW\_00006)

**Requirement Description Satisfied by**

check of the versions of all imported include files

Abstraction Layer (MCAL) shall not be processor and

variables and hardware in a separate initialization

SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_FrArTp\_00148 SRS\_BSW\_00337 Classification of development errors SWS\_FrArTp\_00179

return specific development error codes via the API

specify which other configuration files from other modules they use at least in the description

out the version information of a dedicated module

naming rule for enabling/disabling the existence of

connection the ISO 10681-2 / ISO 15765-2 service

be independent of the network configuration

operational before initializing the module.

SRS\_BSW\_00404 BSW Modules shall support post-build configuration SWS\_FrArTp\_00195

SRS\_BSW\_00004 All Basic SW Modules shall perform a pre-processor

SRS\_BSW\_00006 The source code of software modules above the µC

SRS\_BSW\_00101 The Basic Software Module shall be able to initialize

SRS\_BSW\_00159 All modules of the AUTOSAR Basic Software shall support a tool based configuration

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules shall check passed API parameters for validity

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules shall provide at least a basic set of module files

SRS\_BSW\_00381 The pre-compile time parameters shall be placed into a separate configuration header file

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules shall not

SRS\_BSW\_00383 The Basic Software Module specifications shall

SRS\_BSW\_00407 Each BSW module shall provide a function to read

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules shall apply a

SRS\_Fr\_05075 The FlexRay Transport Layer implementation shall

SRS\_Fr\_05089 The FlexRay Transport Layer services shall not be

SRS\_Fr\_05090 The FlexRay Transport Layer shall support per

SRS\_Fr\_05093 A cancellation service of transmission shal be provided at any time

N\_ChangeParameter

SRS\_Fr\_05088 FlexRay Transport Layer's variables shall be

implementation

the API

initialized

compiler dependent.

<span id="page-18-0"></span>**6 Requirements traceability**

function

19 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

SWS\_FrArTp\_00201

SWS\_FrArTp\_00213

SWS\_FrArTp\_00147

SWS\_FrArTp\_00180, SWS\_FrArTp\_00181

SWS\_FrArTp\_00291

SWS\_FrArTp\_00195

SWS\_FrArTp\_00149, SWS\_FrArTp\_00154

SWS\_FrArTp\_00195

SWS\_FrArTp\_00195

SWS\_FrArTp\_00292

SWS\_FrArTp\_00215

SWS\_FrArTp\_00149

SWS\_FrArTp\_00147

SWS\_FrArTp\_00179

SWS\_FrArTp\_00104

SWS\_FrArTp\_00099

The FlexRay AUTOSAR Transport Layer module (FrArTp) offers services for segmentation, transmission with flow control, and reassembly of messages (N-SDUs). Its main purpose is to transfer messages that may or may not fit in a single

**[SWS\_FrArTp\_00192]** ⌈ The FlexRay AUTOSAR Transport Layer provides full

**[SWS\_FrArTp\_00201]**⌈ The FrArTp shall perform a preprocessor-check if its source

**[SWS\_FrArTp\_00009]** ⌈ Beside the features according to ISO 15765-2 (7 byte data per frame, 4 kByte message length, unsegmented 1:n connections, multiple logical channels concurrently, flow control, service request confirmation) it allows to configure independently of each other the following features for a specific channel at

For the rest of this document, sections or features that are not compliant to ISO

Connections are used to transfer data from one sender to one (1:1) or more (1:n) receivers. Connections with one sender and one receiver are bi-directional; data can be transferred in both directions. To transport parts of a possibly much larger message, connections use FlexRay PDUs that are grouped into PDU pools. Connections may specify a number of prioritized PDUs that must be reserved for

<span id="page-19-0"></span>**7 Functional specification**

duplex capabilities for PDU pools and connections.⌋ ()

and header files belong to the same version.⌋ (SRS\_BSW\_00004)

Acknowledgement (with or without Retry) for 1:1 connections

Segmented 1:n connections (without flow control)

-1 Byte message length⌋ ()

15765-2 will be marked as "**Not compliant to ISO 15765-2**".

exclusive use as long as the connection is active.

FlexRay frame.

<span id="page-19-1"></span>**7.1 Overview**

Up to 2<sup>32</sup>

<span id="page-19-3"></span>**7.1.2 Connections**

<span id="page-19-4"></span>**7.1.3 Channels**

<span id="page-19-2"></span>**7.1.1 Extensions of ISO 15765-2**

both pre- and post-compile time:

Transmission cancellation

20 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

A Channel is used to group several connections with similar properties and to manage access to the transport PDUs. Consequently, the channel itself carries all

relevant properties, like addressing type, timing and handshake parameters, and acknowledgement and retry capability, and the transport PDUs of at most one

A PDU pool is a conceptional element, which groups the transport PDUs of several channels. The PDUs in a PDU pool need to have identical PDU sizes and addressing type. For a specific ECU, a PDU pool is either received or transmitted. The PDUs in a PDU pool may be used by one or more channels. To ensure the pool semantics in a configuration, channels must reference either all PDUs of a Pool, or none. It must also be ensured that no two connections assigned to the same PDU pool have identical addresses. The PDUs of a PDU pool are evenly distributed to all open connections at runtime, but only after all PDU required by open connections with

The maximum number of concurrently active connections is configurable separately for each channel via FrArTpConcurrentConnections. This number can range from one connection at a time to all connections of the channel. For each active connection, two separate state machines are required, because connections can be bi-directional. These state machines belong to the channel, and are therefore

State machines are assigned to connections at runtime when a new datatransmission is requested, or when frames of an incoming connection are received. When the maximum number of state machines is reached, further transmission

For each state machine, a RAM buffer will be needed to store the content of the next to-be-transmitted frame(s) until enough data is available, and until the frame has

There are, as will be shown later on, different types of First Frames and Single Frames, but in the sequence diagrams, always FF or SF will be used, regardless of

requests or new incoming connections must be rejected or ignored, respectively.

received and one transmitted PDU pool.

prioritized PDUs have been assigned.

associated with the PDU pool used by this channel.

been transferred to FrIf via *FrArTp\_TriggerTransmit*.

<span id="page-20-1"></span>**7.1.5 Active Connections**

<span id="page-20-2"></span>**7.2 Protocol Processes**

the concrete sub type.

<span id="page-20-3"></span>**7.2.1 1:1 Connections**

<span id="page-20-0"></span>**7.1.4 PDU Pools**

21 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

This type of connections exists between two nodes and is bidirectional. Within the

FlexRay AUTOSAR Transport Layer, the following subtypes are possible.

<span id="page-20-4"></span>**7.2.1.1 1:1 Connection in a channel without Acknowledgement**

When a message does not exceed the possible amount of payload for a SF (which can be derived from the N-PDU length, FrArTpAdrType and FrArTpLm), there is no

**Figure 4: Unsegmented 1:1 transfer without acknowledgement**

<span id="page-21-0"></span>The sending Transport Layer packs the payload (N-SDU) into an N-PDU and sends it

In case a message does not fit into an SF, it needs to be split up into several parts and flow control is applied to control the data flow taking into account the needs of

to the receiving Transport Layer. This is done via a Single Frame (SF).

In this case, the transfer takes place as shown in [Figure 5:](#page-22-0)

**Unsegmented Transfer**

**Segmented Transfer**

the receiver.

need to segment this message.

The transfer takes place as illustrated in [Figure 4:](#page-21-0)

22 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

23 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

There shall be a statically defined upper limit (FrArTpMaxWft) for the number of allowed WT's. If this number has been reached, the transmission shall be aborted and within *PduR\_FrArTpTxConfirmation*, the result E\_NOT\_OK shall be returned.

**Figure 5: Segmented 1:1 transfer without acknowledgement**

<span id="page-22-0"></span>The transfer starts with sending a First Frame (FF) from the sender to the receiver. This frame contains the length of the whole message (e.g. 1000 Byte) and even the

The receiving peer reacts to the reception of a FF with sending of a Flow Control frame (FC) back to the sender. This FC frame contains the value of three

The sender can continue transmitting the message

enough buffer space for the whole message available.

The sender shall abort the transfer, because the receiver has not

The sender shall wait for another FC frame.

first data bytes.

parameters: FS,BS and STmin.

WT: Wait

OVFLW: Overflow

CTS: Clear To Send

FS states the flow status. The possible values are:

BS specifies the block size. This is the number of Consecutive Frames (CF) the sender is allowed to send between two FC Frames. The possible range is from 0x00 to 0xFF, whereas 0x00 states that no more FC Frames will be transmitted by the

STmin defines the minimum gap between two CFs in milliseconds or microseconds. The valid values range from 0x00 to 0x7F and from 0xF1 to 0xF9. The range from 0x00 to 0x7F specifies the minimum gap in milliseconds (0ms .. 127ms), the one from 0xF1 to 0xF9 defines the gap in microseconds (100 µs, 200 µs, .. 900 µs). The supported values of STmin are restricted by the placement of N-PDUs in FlexRay cycles, and are subject to the jitter created by the placement of N-PDUs in the slots

The alternating transmission of CF blocks and a FC frame lasts, until the whole

The STmin parameter can be changed during runtime by using the respective API

This section is **Not compliant to ISO 15765-2** and describes how a simple

This is mostly done like in section Unsegmented Transfer of section [7.2.1.1,](#page-20-4) except that there is an additional Acknowledge Frame (AF) which is sent from the receiver to

<span id="page-23-0"></span>**7.2.1.2 1:1 Connection in a channel with Acknowledgement without Retry**

receiver, i.e. the whole message shall be sent in one big block.

of a cycle.

call.

message is sent.

acknowledgement mechanism looks like.

the sender. This is illustrated in [Figure 6:](#page-23-1)

WT, another AF, up to FrArTpMaxRn, will arrive.

**Unsegmented Transfer**

24 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

**Figure 6: Unsegmented 1:1 transfer with Acknowledgement without Retry**

<span id="page-23-1"></span>The AF contains among others the field ACK, which has two possible values, Positive Acknowledgement (POS\_ACK) or Negative Acknowledgement (NEG\_ACK). Thus, the sender is informed about the (un)successful reception of a message by the receiving peer. If the FS field of an AF frame (see section [7.3.6\)](#page-38-0) contains the value

This is done very similar to section Segmented Transfer of section [7.2.1.1.](#page-20-4) There are

The first difference is the transmission of an AF after the last block, because this one has to be acknowledged as well. This frame is similar to an ordinary Flow Control frame but contains additionally the ACK parameter (for positive or negative acknowledgement) and the sequence number of the first faulty frame of the

The second difference is the transmission of an AF with a negative acknowledgement after a block in which an error occurred. This AF also contains the

The third difference is, that the block size shall be in the range from 1 to 16 (due to

sequence number of the first faulty or missing frame.

the 4 bit sequence number, see section [7.3.4\)](#page-35-0)

**Segmented Transfer**

only three differences:

transmitted block.

25 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

The procedure can be seen in [Figure 7:](#page-25-1)

current block size.

**Unsegmented Transfer**

layer (*PduR\_FrArTpTxConfirmation*).

This section is **Not compliant to ISO 15765-2**

This behavior is depicted in [Figure 8](#page-26-0) and [Figure 9:](#page-26-1)

26 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

This section is quite similar to the corresponding one in section [7.2.1.2.](#page-23-0) The only difference is that in case of a negative acknowledgement the frame is retransmitted.

**Figure 7: Segmented 1:1 transfer with Acknowledgement without Retry**

<span id="page-25-1"></span>Obviously, the acknowledgement is done on a "per block" basis, depending on the

In case of a negative acknowledgement after a block (in that case instead of an FC frame an AF with a negative acknowledgement is sent to the sender and the receiver aborts the reception and indicates an appropriate result to its upper layer (*PduR\_FrArTpRxIndication*) the sender aborts the transmission and informs its upper

<span id="page-25-0"></span>**7.2.1.3 1:1 Connection in a channel with Acknowledgement with Retry**

27 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

<span id="page-26-0"></span>**Figure 8: Unsegmented 1:1 transfer, Acknowledgement with Retry configured, Positive Acknowledgement**

<span id="page-26-1"></span>**Figure 9: Unsegmented 1:1 transfer, Acknowledgement with Retry configured, Negative Acknowledgement**

If in [Figure 9](#page-26-1) the second try of sending the message also failed, there would be a

In order to prevent infinite retransmissions in the case of a permanent failure, an upper limit (FrArTpMaxRn) has to be defined. If the number of retries has reached this value, the transmission of the corresponding message shall be stopped and within *PduR\_FrArTpTxConfirmation* and *PduR\_FrArTpRxIndication*, an adequate

Compared to the segmented transfer in section [7.2.1.2,](#page-23-0) the difference is the Retry

In the case a negative acknowledge arrives at the sender, this also contains the sequence number of the first faulty frame in the currently transmitted block. Now the sender transmits, starting with the stated sequence number, all remaining frames of

mechanism and, coming with it, the alternating block mechanism.

third one and so on.

**Segmented Transfer**

result (see section 8.2.1) shall be returned.

The Retry mechanism works as follows:

the just transmitted block again.

In order to prevent infinite retransmissions in case of a permanent failure, the

The Retry mechanism is shown in [Figure 10](#page-27-0) for the case of a block size of 4:

parameter FrArTpMaxRn limits the retry attempts.

28 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

**Figure 10: Segmented 1:1 transfer with Acknowledgement with Retry**

<span id="page-27-0"></span>If the retry starts with a lower sequence number than requested, this shall be tolerated, i.e. all frames until the requested shall be ignored and errors within the ignored frames shall be ignored, too. If it starts with a higher number than requested,

When using the Retry mechanism, the FlexRay AUTOSAR Transport Layer module

The first block is transferred using normal CF frames. The second block is transferred using CF2 frames, the third one with CF frames and so on. When a retry occurs, a CF block is again transferred with CF frames and, of course, a CF2 block is

transfers blocks using the Alternating Block Mechanism. This works as follows:

this shall lead to another negative acknowledgement after the block end.

**Alternating Block Mechanism**

retried with CF2 frames.

This mechanism ensures correct behavior in case at the block end an FC frame is lost, especially if it is an FC with flow status CTS, by allowing the detection of the

In the case of 1:n connections (1 sender, multiple receivers) there is no further distinction in subtypes (with or without acknowledgement). The reason for this is that the size of the receiving group is often not known a priori, so it is not possible to

Therefore, the only distinction made is between unsegmented and segmented

This is exactly the same like in the section Unsegmented Transfer of section [7.2.1.1.](#page-20-4) The only difference is the multiple receivers instead of one. Thus, the procedure

**Figure 11: Unsegmented 1:n transfer**

Since no flow control or acknowledgement is possible in this case, a segmented 1:n

apply flow control or acknowledgement mechanisms to 1:n connections.

unnecessary retries.

transfer.

<span id="page-28-0"></span>**7.2.2 1:n Connections**

**Unsegmented Transfer**

looks like the following:

1:n connections are unidirectional by nature.

One sender sends its message to a group of receivers.

**Segmented Transfer Not compliant to ISO 15765-2**

transfer only consists of a FF and the number of necessary CFs.

29 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

30 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

**Figure 13: Structure of a FlexRay AUTOSAR transport protocol frame**

<span id="page-29-2"></span>It is common to all frames that they are headed by address information. Depending on static configuration (per channel), in a way whether 1 Byte or 2 Byte addressing is used, this address information consists of 1 Byte for Target Address and 1 Byte for Source Address or 2 Bytes for Target address and 2 Bytes for Source Address. Since it depends on the interpretation of the address information, it is not further

**Figure 12: Segmented 1:n transfer**

When an error occurs, the reception will be terminated, and the appropriate result will

The distance of consecutive CFs is defined by the configuration parameter

As seen in section [7.2](#page-20-2) there are different types of frames. A detailed explanation of

FrArTpStMinGrpSeg, similar to FrArTpStMin for segmented 1:1 connections.

be given within *PduR\_FrArTpRxIndication()*.

The general structure of a frame is shown in [Figure 13:](#page-29-2)

<span id="page-29-0"></span>**7.3 Frame Layout**

<span id="page-29-1"></span>**7.3.1 General**

all the types follows below.

specified whether this address information is utilized for the in automotive area so

**[SWS\_FrArTp\_00255]** ⌈ When the FrArTp frame does not require the whole length of its N-PDU (in a SingleFrame, a FirstFrame, or the last ConsecutiveFrame in a

**Figure 14: Address header for 1 Byte addressing**

For both target and source address 1 Byte is provided, so up to 256 receivers are

**Figure 15: Address header for 2 Byte addressing**

As seen in [Figure 13,](#page-29-2) frames generally consist of the address information, protocol control information and the data. The length and content of the protocol control

Before explaining the details of each frame, a short overview is given by the following

Looking at this scheme it is possible to address up to 65536 different receivers.

transfer), the remaining space (bits) in the N-PDU shall be set to 0.⌋ ()

called "Physical" or for "Functional" addressing.

**1 Byte Addressing Not compliant to ISO 15765-2**

**2 Byte Addressing Not compliant to ISO 15765-2**

information (PCI) varies from frame type to frame type.

table (the mentioned bytes and nibbles regard to the PCI):

addressable.

31 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*4th Byte*

/ SN (4 Bit) --

**[SWS\_FrArTp\_00021]** ⌈

*1st Nibble* *2nd Nibble*

NO CF2 0x6 SN data

**Note:** Unused bytes in this table shall be set to 0x00.

NO FC 0x3 FS BS STmin -- --

NO AF 0x7 FS BS STmin ACK (4 Bit)

shall be Most Significant Byte first, Least Significant Byte last.

channels (i.e. FrArTpLm = FRARTP\_L4G) only SF-E is allowed.⌋ ()

*2nd* 

*Byte*

YES SF-I 0x0 DL data ISO 15765-2 Single

NO SF-E 0x4 Res (0x0) DL data Extended Single

YES FF-I 0x1 DL data ISO 15765-2 First

NO FF-E 0x5 Res (0x0) DL Extended First

YES CF 0x2 SN data ISO 15765-2

**Table 1: Overview of the different frames format**⌋ ()

In case a protocol value transmitted over the bus consists of more than 1 Byte (e.g. Source Address and Target Address when using 2-Byte addressing), the endianness

**[SWS\_FrArTp\_00022]** ⌈ A SF is sent when a message does not exceed the available amount of payload of this frame type or if ISO 15765-2 compliance is required. To be compliant with ISO 15765-2 on the one hand and to allow using the possibilities of FlexRay on the other hand, there are two types of Single Frames. In ISO 15765-2 compliant channels only SF-I is allowed, in non ISO 15765-2 compliant

*3rd Byte*

*ISO 15765-2*

YES /

**Endianness**

depicted):

<span id="page-31-0"></span>**7.3.2 Single Frames (SF-x)**

<span id="page-31-1"></span>**7.3.2.1 ISO 15765-2 Single Frame (SF-I)**

 *Name*

32 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

**[SWS\_FrArTp\_00023]** ⌈ A SF-I looks as follows (address information header is not

AUTOSAR CP Release 4.3.1

*Description*

Frame

Frame

Frame

Frame

Consecutive Frame

Consecutive Frame used in Retry Channels

(ISO 15765-2) Flow Control Frame

Acknowledgement Frame

*5th Byte*

**Figure 16: Single Frame ISO 15765-2**⌋ ()

In a SF-I the PCI consists of only one byte. This byte is divided in two parts, called

The FT field is common to every frame type because it identifies the respective type.

**[SWS\_FrArTp\_00024]** ⌈ For ISO 15765-2 Single Frames the FT field shall be set to

**[SWS\_FrArTp\_00025]** ⌈ The DL field states the amount of the actual data bytes, according to ISO 15765-2 the values 0x1 – 0x7 (0x6 in FRARTP\_ISO6 mode) are valid, so in an ISO 15765-2 compliant connection the size of the associated N-PDU has to be, depending on the addressing mode, 10 (9) or 12 (11) Bytes long, since the

Including address information, the length of an SF-I reaches from 4 Byte (1 Byte payload, 1 Byte addressing) to 12 Bytes. The actual frame length can be derived considering the addressing mode and looking in the length statement of the

⌈ Incoming SF-I frames with an invalid DL value of 0x0 or higher than 0x7 (0x6 in FRARTP\_ISO6 mode) shall be ignored. This shall also be done if a value arrives which is higher than the amount of payload that can be derived from the length statement of the corresponding PduInfoType struct in the configuration and the

If acknowledgement is configured, additionally an AF with a negative

**[SWS\_FrArTp\_00029]** ⌈ An SF-E allows using the whole possible FlexRay payload

of 254 Bytes for an unsegmented transfer. It looks as depicted in [Figure 17:](#page-32-1)

acknowledgement shall be sent back to the sender in the cases above.

FT (Frame Type) and DL (Data Length). Both parts are 4 Bit long.

corresponding PduInfoType struct in the configuration.

0x0.⌋ ()

SF has this length.⌋ ()

**Error Handling**

addressing mode.⌋ ()

**[SWS\_FrArTp\_00028] DL field**

<span id="page-32-0"></span>**7.3.2.2 Extended Single Frame (SF-E)**

This section is **Not compliant to ISO 15765-2**.

<span id="page-32-1"></span>33 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

**Figure 17: Single Frame Extended**⌋ ()

**[SWS\_FrArTp\_00030]** ⌈ The PCI of an SF-E consists of two bytes. The FT field is 4 Bit long; for an SF-E, it shall be set to 0x4. The following nibble is reserved; it shall be

**[SWS\_FrArTp\_00031]** ⌈ The next byte is the DL field and states the amount of payload contained in the SF-E. Depending on the configuration of the addressing mode (1 Byte or 2 Byte) and the length of the associated N-PDU, all values except 0x00 and above 0xFA (1 Byte addressing) or above 0xF8 (2 Byte addressing) are

The minimum length of such a frame is 5 Byte (1 Byte addressing, 1 Byte payload), the maximum is 254 Byte (FlexRay limit according to [\[15\]\)](#page-12-1). The actual frame length can be derived considering the addressing mode and looking in the length statement

⌈ If this field contains the value 0x00 or, depending on the addressing mode, a value

If acknowledgement is configured, additionally an AF with a negative

⌈ If messages longer than allowed by ISO 15765-2 are not configured (FrArTpLm) for the corresponding channel, this frame shall be ignored. This shall also be done if a value arrives which is higher than the amount of payload that can be derived from the length statement of the corresponding PduInfoType struct and the addressing mode

If acknowledgement is configured, additionally an AF with a negative

**[SWS\_FrArTp\_00034]** ⌈ The FrArTp takes the decision whether a message has to be segmented based on the message length, the possibility (depending on per channel configuration) to use SF-E frames and the size of the assigned N-PDU (see also section [7.4.1\)](#page-42-2). Therefore, to start the transfer of such a long message, a First

**[SWS\_FrArTp\_00035]** ⌈ To enable compliance with ISO 15765-2 on the one hand

-1 Byte on the other hand, there are several

acknowledgement shall be sent back to the sender in the cases above.⌋ ()

higher than 0xFA or higher than 0xF8, the SF-E shall be ignored.

acknowledgement shall be sent back to the sender.⌋ ()

or if a value different from 0x0 arrives in the reserved nibble.

If a message does not fit into a SF, it has to be segmented.

**[SWS\_FrArTp\_00036] Not compliant to ISO 15765-2**

set to 0x0.⌋ ()

valid here.⌋ ()

**Error Handling**

of the corresponding PduInfoType struct.

**[SWS\_FrArTp\_00286] DL field**

**[SWS\_FrArTp\_00287] General**

<span id="page-33-0"></span>**7.3.3 First Frames (FF-x)**

and to allow messages longer than 2<sup>12</sup>

Frame is used.⌋ ()

types of First Frames.⌋ ()

34 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

⌈ It can be statically per channel configured, whether a First Frame can also start a

**Figure 18: First Frame ISO 15765-2**⌋ ()

In an FF-I the PCI consists of 2 Bytes. As in an SF, the FT field is 4 Bit long, the DL

**[SWS\_FrArTp\_00299]** ⌈ The DL field contains the length of the whole message. Due

The overall length of a First Frame including address information lasts (depending on

This maximum on its part depends on the use case (e.g. for communication with CAN for which full ISO 15765-2 compliance is necessary, it will be 10 or 12 (9 or 11 in FRARTP\_ISO6 mode)) as well as on the size of the associated N-PDU. The actual amount of payload of an FF-I can be derived by considering the addressing type (1 or 2 Byte) and e.g. looking in the length designation of the corresponding PduInfoType

⌈ Incoming FF-I frames with DL = 0x000 shall be ignored. Moreover, if the DL value is lower than the possible (from the PDU size, the addressing type and the channel specific Long Messages switch derivable) payload of a SF, the frame shall also be

If acknowledgment is configured, in all the cases above additionally an AF with a

negative acknowledgement shall be sent back to the sender.⌋ ()

**[SWS\_FrArTp\_00238]** ⌈ The layout of FF-E is shown below:

the per channel configuration) from 4 Byte to a connection specific maximum.

**[SWS\_FrArTp\_00237]** ⌈ The figure below shows the layout of a FF-I:

**[SWS\_FrArTp\_00037]** ⌈ For a FF-I, the FT field shall be set to 0x1.⌋ ()

to the 12 bit length of this field, messages up to 2<sup>12</sup>

segmented message in a 1:n connection. ⌋ ()

<span id="page-34-0"></span>**7.3.3.1 First Frame ISO 15765-2 (FF-I)**

field 12 Bit.

struct.

ignored.

**Error Handling**

**[SWS\_FrArTp\_00039] DL field**

<span id="page-34-1"></span>**7.3.3.2 First Frame Extended (FF-E)**

This section is **Not compliant to ISO 15765-2**.

35 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

-1 Bytes can be transferred. ⌋ ()

PCI (5 Byte Length depending on configuration

36 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

**Figure 19: First Frame Extended**⌋ ()

**[SWS\_FrArTp\_00054]** ⌈ The DL field is 4 Byte long, so it allows transporting up to

The overall length of an FF-E reaches from 7 Byte to a connection specific maximum,

⌈ If the FR\_DL value is lower than the possible (from the PDU size and the

If acknowledgement is configured for the corresponding channel, an AF with a

**[SWS\_FrArTp\_00058]** ⌈ If no error occurred, an FF-x is followed by Consecutive

⌈ If configured for the specific channel, a Consecutive Frame can also appear in a 1:n

**[SWS\_FrArTp\_00239]** ⌈ As shown below, Consecutive Frames consist of one byte

addressing type derivable) payload of an SF, the frame shall be ignored.

negative acknowledgement shall be sent back to the sender.⌋ ()

Frames until the whole message is transmitted.⌋ ()

**[SWS\_FrArTp\_00059] Not compliant to ISO 15765-2**

In an FF-E, the PCI consists of 5 Bytes. The FT field is 4 Bit long, 4 Bits are

FT (4 Bit) Res (4 Bit) DL (32 Bit) Data

**[SWS\_FrArTp\_00055]** ⌈ The FT field is set to 0x5.⌋ ()

which depends on the size of the associated N-PDU.

**[SWS\_FrArTp\_00056]** ⌈ The Res field (reserved) is set to 0x0.⌋ ()

reserved, the DL field 32 Bit.

-1 bytes.⌋ ()

**Error Handling**

connection.⌋ ()

PCI and the payload.

**[SWS\_FrArTp\_00057] DL field**

<span id="page-35-0"></span>**7.3.4 Consecutive Frames**

2 32

**Figure 20: Consecutive Frame**⌋ ()

The PCI of a Consecutive Frame consists of one byte, which is divided in two 4-bit

**[SWS\_FrArTp\_00060]** ⌈ The FT field again states the frame type, for a CF it shall be set to 0x2, for a CF2 it shall be 0x6 (CF2 frames are Not compliant to ISO 15765-

**[SWS\_FrArTp\_00061]** ⌈ The SN (Sequence Number) field gives the current sequence number of the Consecutive Frame. **Please note that the SN of the CF that immediately follows the FF-x is set to 1** and then incremented with each

The overall length of a Consecutive Frame including address information ranges (depending on the per connection configuration) from 4 Byte to a connection specific maximum. This maximum depends on the use case (e.g. for communication with CAN for which full ISO 15765-2 compliance is necessary it will be 10 or 12 (9 or 11 in

The receiving peer can derive the actual data length by looking in the associated

⌈ If no acknowledgement is configured, then in case of a wrong SN, i.e. after SN x does not follow SN x+1, the transfer shall be aborted and within *PduR\_FrArTpRxIndication* the result E\_NOT\_OK shall be returned.If acknowledgment is configured, after the block end, a negative acknowledgement shall take place and then the transfer shall be aborted as described above.If Retry is configured too, then the transfer shall not be aborted but the Retry shall take place

FRARTP\_ISO6 mode) as well as on the size of the associated PDU.

PduInfoType struct und considering the addressing mode.

after the last CF of a block if no error occurred. ⌋ ()

**[SWS\_FrArTp\_00240]** ⌈ The layout of FC is shown below:

frame until it wraps around to 0 and so on.⌋ ()

parts.

2).⌋ ()

**Error Handling**

**[SWS\_FrArTp\_00063] SN field**

(up to FrArTpMaxRn times).⌋ ()

<span id="page-36-0"></span>**7.3.5 Flow Control (FC)**

37 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

**[SWS\_FrArTp\_00064]** ⌈ A Flow Control frame is used in segmented 1:1 connections (see section [7.2.1.1\)](#page-20-4). Thus, it cannot appear in a 1:n connection. It allows the receiver to send information to the sender. It is sent after reception of an FF-x and

The sender can continue transmitting the message.

The sender shall wait for another FC frame (and therefore restart its timer FrArTpTimeoutBs). If the number of consecutive Flow Control frames with

The transfer shall be aborted, because the receiver

available (according to the value of the DL field of

has not enough buffer for the whole message

FS = WT reaches a per channel defined maximum, the transfer shall be aborted.

**Figure 21: Flow Control frame**⌋ ()

**[SWS\_FrArTp\_00065]**⌈ A Flow Control frame only consists of Protocol Control

**[SWS\_FrArTp\_00066]**⌈ As usual, the FT field states the frame type, thus for Flow

**[SWS\_FrArTp\_00067]**⌈ The FS field may contains the following three flow status

the FF-x)⌋ ()

**[SWS\_FrArTp\_00068]** ⌈ BS states the block size (the number of CFs between the Flow Control frames). If no acknowledgement is configured, all values from 0x00 to 0xFF are valid whereas 0x00 indicates that no more flow control shall take place and the rest of the pending message will be transmitted within one big block. Otherwise,

**[SWS\_FrArTp\_00069]** ⌈ The last byte contains STmin, which defines the minimum gap between two CFs. The valid values range from 0x00 to 0x7F and from 0xF1 to 0xF9. The range from 0x00 to 0x7F specifies the minimum gap in milliseconds (0ms .. 127ms), the one from 0xF1 to 0xF9 defines the gap in microseconds (100 µs, 200 µs, .. 900µs). The supported values of STmin are restricted by the placement of N-PDUs in FlexRay cycles, and are subject to the jitter created by the placement of N-

Information.⌋ ()

control frames, it shall be set to 0x3.⌋ ()

WT (value 0x1): Wait

OVFLW (value 0x2): Overflow

only the values 0x01 – 0x10 are valid.⌋ ()

PDUs in the slots of a cycle.⌋ ()

CTS (value 0x0): Clear To Send

values (see also section 7.2.1.1):

38 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

Depending on addressing configuration, a Flow Control frame is 5 or 7 byte long.

⌈ If acknowledgment with Retry is configured, instead of abortion of the transfer, the

⌈ All values are valid if no acknowledgement is configured. Otherwise, only the values from 0x1 to 0x10 are valid. If no Retry is configured in the latter case, the transfer shall be aborted and *PduR\_FrArTpTxConfirmation* shall be called with

⌈ The invalid values of this parameter range from 0x80 to 0xF0 and from 0xFA to

**[SWS\_FrArTp\_00072]** ⌈ If acknowledgement is configured, every block of CFs is in the case of a positive acknowledgement acknowledged by an FC frame (as it is in unacknowledged connections). Additionally an SF-x, the last block of CFs is acknowledged by an AF in 1:1 connections, and, in the case of a negative acknowledgement, also other blocks. This frame type cannot appear in a 1:n

This type of frame looks similar to an FC frame (section [7.3.5\)](#page-36-0) but it has an additional

**Figure 22: Acknowledgement Frame**⌋ ()

**[SWS\_FrArTp\_00073]** ⌈ This frame is identified by the value 0x7 of the FT field.⌋ ()

**[SWS\_FrArTp\_00074]** ⌈ FS field is the same as in an FC frame.⌋ ()

the 4 Bit Sequence Number counter in a CF (section [7.3.4\)](#page-35-0).⌋ ()

**[SWS\_FrArTp\_00076]** ⌈ STmin is the same as in FC frames.⌋ ()

0xFF. If such a value is received, the value 0x7F shall be taken instead. ⌋ ()

**Error Handling**

connection.

byte.⌋ ()

**[SWS\_FrArTp\_00285] FS field**

**[SWS\_FrArTp\_00244] BS field**

**[SWS\_FrArTp\_00245] STmin field**

<span id="page-38-0"></span>**7.3.6 Acknowledgement Frame (AF)**

This section is **Not compliant to ISO 15765-2**.

**[SWS\_FrArTp\_00241]** ⌈ The layout of FC is shown below:

E\_NOT\_OK, otherwise the frame shall be ignored. ⌋ ()

frame shall be ignored.⌋ ()

39 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

**[SWS\_FrArTp\_00075]** ⌈ BS field can only be set to the values 0x01 to 0x10 due to

**[SWS\_FrArTp\_00077]** ACK field gives the type of the acknowledgement, Positive

**[SWS\_FrArTp\_00078]** ⌈ SN field contains the number of the first faulty CF within the

The following only holds if an AF arrives when it is expected. Otherwise, see section

⌈ In a segmented transfer, all values higher than 0x2 shall lead to the abortion of the transfer and *PduR\_FrArTpTxConfirmation* shall be called with the result E\_NOT\_OK. If additionally Retry is configured, such values shall not lead to the abortion of the

⌈ In case an AF with negative acknowledgement and FS = OVFLW arrives in an unsegmented acknowledged transfer or at the end of an segmented acknowledged transfer at the sender, regardless of Retry being configured or not, the transfer shall be aborted and *PduR\_FrArTpTxConfirmation* shall be called with the result

⌈ The value 0x00 and all values higher than 0x10 shall cause the abortion of the transfer and *PduR\_FrArTpTxConfirmation* shall be called with the result E\_NOT\_OK. If additionally Retry is configured, such values shall not lead to the abortion of the

⌈ The invalid values of this parameter range from 0x80 to 0xF0 and from 0xFA to

⌈ Values higher than 0x1 are invalid and shall cause the abortion of the transfer and

If additionally Retry is configured, such values shall not lead to the abortion of the

⌈ If a frame arrives that contains an SN of a CF that has not been transmitted within the block, e.g. block size is 10 and this field has value 12, the transfer shall be aborted and *PduR\_FrArTpTxConfirmation* shall be called with the result E\_NOT\_OK. If additionally Retry is configured, the transfer shall not be aborted. Instead, the frame

0xFF. If such a value is received, the value 0x7F shall be taken instead.⌋ ()

*PduR\_FrArTpTxConfirmation* shall be called with the result E\_NOT\_OK.

(0x0) or Negative (0x1). All other values are reserved.⌋ ()

Depending on addressing type, this frame is 6 or 8 Byte long.

last block. All values are valid.⌋ ()

**[SWS\_FrArTp\_00284] FS field**

**[SWS\_FrArTp\_00246] BS field**

**[SWS\_FrArTp\_00247] STmin field**

**[SWS\_FrArTp\_00248] ACK field**

**[SWS\_FrArTp\_00249] SN field**

**[SWS\_FrArTp\_00250] General**

shall be ignored.⌋ ()

transfer. Instead, the frame shall be ignored.⌋ ()

transfer. Instead, the frame shall be ignored.⌋ ()

transfer. Instead, the frame shall be ignored.⌋ ()

**[SWS\_FrArTp\_00251] FS field with Acknowledgement**

**Error Handling**

E\_NOT\_OK.⌋ ()

[7.3.7.](#page-40-0)

40 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

**ACK = 0x1 Meaning /** 

**Appearance**

Negative Acknowledge after SF or after block end in Segmented Transfer

Negative Acknowledge after SF (if currently no Receive buffer is available)

Negative Acknowledge after SF (if no Receive buffer is available)

**Leads to Retry (if configured)**

YES

NO

NO

⌈ If for the channel no acknowledgement is configured, this frame type shall be

In an unsegmented acknowledged transfer, the expected value for the fields BS,

For a better understanding, the following table depicts the possible combinations

**Leads to Retry (if configured**)

NO X

(and their meaning) of the FS and ACK field in an Acknowledgment Frame:

**Appearance**

Positive Acknowledge after SF or after end of Segmented Transfer

STmin, and SN is 0x0. Other values shall be tolerated.⌋ ()

**ACK = 0x0 Meaning /** 

**FS = WT** -- -- NO X

**FS = OVFLW** -- -- NO X

channel/connection. Thus, a detailed description is given below.

ISO 15765-2 compliant, then the following table holds:⌋ ()

ignored.

**Possible** 

**Frames**

ignored.⌋ ()

*TP Layer* 

**in** 

**combinations of FS and ACK field** 

**Acknowledgement** 

**FS = CTS** X

<span id="page-40-0"></span>**7.3.7 Error Handling of the FT Field**

41 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Status SF-I FF-I (1:1) CF (1:1) FC Other*

**Table 2: Possible combinations of FS and ACK field**

Not every frame type is accepted at any point in time and in any configuration of a

**[SWS\_FrArTp\_00082]** ⌈ A value of the FR\_FT field higher than 0x7 shall always be

**[SWS\_FrArTp\_00083]** ⌈ If the corresponding channel and connection is set to be

If reception is in progress within the connection, see corresponding cell below. Otherwise, ignore it.

If awaited then process, otherwise ignore

*Segmented Transmit within this connection in progress*

*Segmented Receive within this connection in progress*

<span id="page-41-0"></span>*Idle*

shall be ignored.⌋ ()

**[SWS\_FrArTp\_00252] AF frame**

If reception is in progress within the connection, see corresponding cell below. Otherwise, process the SF-I as start of a new reception.

Terminate the current reception, report a *PduR\_FrArTpRxI ndication* with the result E\_NOT\_OK and process the SF-I as the start of a new reception.

Process the SF-I as the start of a new reception

Otherwise, the behavior is explained below:

configured (otherwise CF2 frames are ignored):

**[SWS\_FrArTp\_00283] SF-x, FF-x, CF/CF2 and FC frames**

⌈ The behavior shall be as depicted in [Table 3](#page-41-0) (also for 1:n connections).

The ignoring of an FF-E shall be according to the value of FrArTpLm.

receiver side or in idle state, these frames shall be ignored, too.⌋ ()

arrives during a block, it shall be ignored.⌋ ()

If reception is in progress within the connection, see corresponding cell below. Otherwise, process the FF-I as start of a new reception.

Terminate the current reception, report a *PduR\_FrArTpRxI ndication* with the result E\_NOT\_OK and process the FF-I as the start of a new reception.

Process the FF-I as the start of a new reception

**Table 3: FT Error Handling in ISO 15765-2 compliant channels/connections**

Regarding CF and CF2 frames there is a special error handling in case Retry is

If the sender starts a block with another frame than expected, i.e. CF instead of CF2 or CF2 instead of CF, then the sender is doing a Retry that has not been requested by the receiver (maybe because of losing the FC-CTS frame on the bus). Therefore, the receiver always has to remember the old block size and send another FC-CTS at the end of this retransmitted block. Errors in the unnecessarily retransmitted block

⌈ If no acknowledgement is activated, this frame shall be ignored. Otherwise, on the

 **[SWS\_FrArTp\_00269]** ⌈ If an AF arrives when it is expected, the action is as described in section [7.2.1.3](#page-25-0) and in section error handling of section [7.3.6.](#page-38-0)⌋ ()

**[SWS\_FrArTp\_00270]** ⌈ If a non-faulty AF with positive acknowledgement

On the sender side, the behavior in case of an incoming AF shall be the following:

42 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

If awaited then process, otherwise ignore it.

If transmission is in progress within the connection, see corresponding cell above. Otherwise ignore it

Ignore Ignore Ignore

Ignore

Ignore

 **[SWS\_FrArTp\_00271]** ⌈ If a non-faulty AF with negative acknowledgement arrives during a block, it shall be processed depending on the activation of the Retry mechanism. If no Retry is configured the transfer shall be aborted. Otherwise, the AF shall be processed, i.e. starting with the stated sequence

**[SWS\_FrArTp\_00272]** ⌈ If a faulty AF arrives during a block, it shall be

⌈ If not explicitly configured by the parameter FrArTpGrpSeg for the particular

⌈ These frame types are not allowed to appear in 1:n connections; thus, they shall be

As mentioned earlier in this specification, there are several factors influencing the decision of the FlexRay AUTOSAR Transport Layer module to segment a message

N-PDU length, FrArTpLm, FrArTpAdrType, FrArTpMultRec, FrArTpGrpSeg, and the

**[SWS\_FrArTp\_00091]** ⌈ The amount of bytes of an N-PDU that is usable for payload, i.e. for the N-SDU, depends on the length of the PCI of the used frames, i.e. if two or four bytes (FrArTpAdrType) are needed to state to address information. The frames that are allowed to be utilized, and the payload they can carry depend on the value of FrArTpLm (e.g. SF-E is allowed or not, SF-I can carry 7 or 6 bytes etc.). In case the connection is a 1:n connection (FrArTpMultRec), the parameter

With all this information and the length of the to-be-transmitted N-SDU, the FrArTp

number the Retry shall take place.⌋ ()

**[SWS\_FrArTp\_00086] FF-x and CF frames**

**[SWS\_FrArTp\_00087] FC and AF frames**

<span id="page-42-1"></span>**7.4 Further Principles of Working**

<span id="page-42-2"></span>**7.4.1 Decision of Segmentation**

channel, a FF-x or CF in a 1:n connection shall be ignored.⌋ ()

The values of the following parameters play a role hereby:

FrArTpGrpSeg states whether segmentation is allowed or not.

can decide whether it has to segment the N-SDU or not.⌋ ()

<span id="page-42-3"></span>**7.4.2 Scheduling of PDUs during Transmission**

length of the to-be-transmitted message (N-SDU).

ignored.⌋ ()

<span id="page-42-0"></span>**7.3.8 Addressing Errors**

ignored in that case. ⌋ ()

(N-SDU) or not.

**SF-x frame** No restrictions.

43 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

connection freezes, while connections with prioritized PDUs are served first.

PDUs of a PDU pool must be assigned to all active connections in a way that no

**[SWS\_FrArTp\_00256]** ⌈ To achieve an even distribution of PDUs to all currently transmitting and/or receiving connections associated with a PDU pool, the PDUs of this pool shall be assigned to active connections using round robin scheduling. A connection that is currently receiving and transmitting may claim two PDUs in one

**[SWS\_FrArTp\_00257]** ⌈ The scheduling shall be executed in the context of the main function, and shall start with the connection where the scheduling stopped in the

**[SWS\_FrArTp\_00258]** ⌈ Each PDU assignment cycle shall start with the prioritized PDUs. In this phase, PDUs are only assigned to active connections with prioritized PDUs, until their needs are satisfied. Afterwards, PDU assignment continues for all

**[SWS\_FrArTp\_00259]** ⌈ It must be ensured that the last PDU of a PDU pool within a

**[SWS\_FrArTp\_00260]** ⌈ If not all PDUs of the pool are used, the positions of the

When an SF-x or FF-x frame is received, the N-PDU-ID is used to identify the relevant pool. Because a PDU pool may only be used by channels with identical addressing type, the address information can be extracted from the N-PDU, by which the receiving connection can be identified, because no two connections using the

**[SWS\_FrArTp\_00261]** ⌈ If the receiving connection is not active, and all state machines of the associated channel are in use, the incoming message shall be

**[SWS\_FrArTp\_00262]** ⌈ No state machine shall be used for the reception of an SFx. When the corresponding connection is free, the single frame shall be forwarded immediately by calling *PduR\_FrArTpStartOfReception* and, upon successful return of

The behavior in case of unsuccessful reception is described in

this function, *PduRFrArTpCopyRxData* and *PduR\_FrArTpRxIndication*.⌋ ()

round of the assignment: one for the FC, and one for an SF/FF/CF.⌋ ()

FlexRay cycle is always used by the scheduling.⌋ ()

<span id="page-43-0"></span>**7.4.3 Detection of Receiving Connection**

same PDU pool have identical addresses.

<span id="page-43-1"></span>**7.4.4 Single Frame Handling during Reception**

**[\[SWS\\_FrArTp\\_00298\]](#page-48-1)** and **[\[SWS\\_FrArTp\\_00289\]](#page-49-1)**.

<span id="page-43-2"></span>**7.4.5 Addressing with Meta Data**

unused PDUs are not relevant; gaps are allowed in any place.⌋ ()

previous cycle.⌋ ()

active connections.⌋ ()

ignored.⌋ ()

44 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

**[SWS\_FrArTp\_00401]** ⌈ During transmission, the FrArTp shall use addressing information provided by the upper layer via the meta data items SOURCE\_ADDRESS\_16 and TARGET\_ADDRESS\_16 as local address and remote address of the transmitted N-PDUs and to identify received flow control N-PDUs.⌋ ()

**[SWS\_FrArTp\_00402]** ⌈ During reception, the FrArTp shall forward addressing information received as remote address and local address in the N-PDU to the upper layer via the meta data items SOURCE\_ADDRESS\_16 and TARGET\_ADDRESS\_16, and shall use the same address information when

**[SWS\_FrArTp\_00403]** ⌈ If FrArTpLa and/or FrArTpRa are configured for a transmitted N-SDU, they are used even when the addressing information is provided by the upper layer. If not, the address information in the N-PDU shall be set

**[SWS\_FrArTp\_00404]** ⌈ If FrArTpLa and/or FrArTpRa are not configured for a received N-SDU, any received addressing information can be assigned to this N-SDU. N-SDUs with configured FrArTpLa and/or FrArTpRa shall be preferred during

**[SWS\_FrArTp\_00094]** ⌈ The FrArTp shall be implemented to support both sending and receiving within one connection. So the same connection can be utilized for

To explain it more in detail, imagine a connection being in idle state. If now the call *FrArTp\_Transmit()* occurs, the local peer becomes the sender in this connection (Source Address of TP frame = FrArTpLa, Target Address of TP frame = FrArTpRa). Otherwise, if an *FrArTp\_RxIndication()* occurred for an N-PDU which is mapped on the N-SDU of this connection, it would become the receiver (Source Address of TP

This feature is intended for connections in which sometimes one peer has to send

**[SWS\_FrArTp\_00095]** ⌈ The behavior in case a timeout occurs depends on the value of FrArTpAckType, i.e. what kind of acknowledgement is configured for the

data and sometimes the other in order not to need two connections in this case.

transmitting flow control N-PDUs.⌋ ()

sending and receiving.⌋ ()

corresponding channel.⌋ ()

returns E\_NOT\_OK⌋ ()

according to the provided address information.⌋ ()

reception over those without these configuration parameters.⌋ ()

<span id="page-44-0"></span>**7.4.6 Sending and Receiving within the same connection**

frame = FrArTpRa, Target Address of TP frame = FrArTpLa).

<span id="page-44-1"></span>**7.4.7 Behavior on Timeouts and Errors**

45 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

[**SWS\_FrArTp\_00302**] ⌈ The FrArTp shall abort the connection when FrIf\_Transmit

[**SWS\_FrArTp\_00410**] ⌈ If the API *FrArTp\_TxConfirmation* called with result E\_NOT\_OK for an ongoing reception process, the reception of the SDU shall be terminated immediately and within *PduR\_FrArTpRxIndication* the result E\_NOT\_OK

[**SWS\_FrArTp\_00411**] ⌈ If the API *FrArTp\_TxConfirmation* called with result E\_NOT\_OK for an ongoing transmission process, the transmission of the SDU shall be terminated immediately and within *PduR\_FrArTpTxConfirmation* the result

 **[SWS\_FrArTp\_00282]** ⌈ If the AS timer (FrArTpTimeoutAs) expires, depending on the value of FrArTpMaxAs, sending shall be retried (because of still remaining attempts) or the transmission shall be aborted, and within

*PduR\_FrArTpTxConfirmation* the result E\_NOT\_OK shall be returned.⌋ ()

*PduR\_FrArTpRxIndication* the result E\_NOT\_OK shall be returned.⌋ ()

<span id="page-45-2"></span>**7.4.7.3 Acknowledgement without Retry configured for the Channel**

behavior shall be as mentioned in section [7.4.7.2.](#page-45-1)⌋ ()

 **[SWS\_FrArTp\_00263]** ⌈ If the AR timer (FrArTpTimeoutAr) expires, depending on the value of FrArTpMaxAr, sending shall be retried (because of still remaining attempts) or the transmission shall be aborted, and within

 **[SWS\_FrArTp\_00264]** ⌈ If the BS timer (FrArTpTimeoutBs) expires, the transmission shall be aborted, and within *PduR\_FrArTpTxConfirmation* the

 **[SWS\_FrArTp\_00265]** ⌈ If the CR timer (FrArTpTimeoutCr) expires, the transmission shall be aborted, and within *PduR\_FrArTpRxIndication,* the result E\_NOT\_OK shall be returned. If previously in the current block a sequence error occurred, this error shall be reported at the block end in

<span id="page-45-0"></span>**7.4.7.1 Handling of negative TxConfirmations**

<span id="page-45-1"></span>**7.4.7.2 No Acknowledgement configured for the Channel**

In this case, the behavior shall be as described in [\[13\],](#page-11-8) i.e.:

result E\_NOT\_OK shall be returned.⌋ ()

*PduR\_FrArTpRxIndication*.⌋ ()

This section is **Not compliant to ISO 15765-2**.

In this case, the behavior is the following:

shall be returned.⌋ ()

E\_NOT\_OK shall be returned.⌋ ()

46 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

error shall be reported at the block end in *PduR\_FrArTpRxIndication*.⌋ ()

**[SWS\_FrArTp\_00281]** ⌈ In case of a timeout of timer AS, AR or BS, the

 **[SWS\_FrArTp\_00266]** ⌈ If the CR timer (FrArTpTimeoutCr) expires, an AF with negative acknowledgement shall be sent, the transmission shall be aborted, and within *PduR\_FrArTpRxIndication,* the result E\_NOT\_OK shall be returned. If previously in the current block a sequence error occurred, this

<span id="page-46-0"></span>**7.4.7.4 Acknowledgement with Retry configured for the Channel**

**[SWS\_FrArTp\_00280]** ⌈ In case of a timeout of timer AS or AR, the behavior

 **[SWS\_FrArTp\_00267]** ⌈ If the BS timer (FrArTpTimeoutBs) expires, the sender shall retransmit the whole block up to FrArTpMaxRn times. After that, the transmission shall be aborted, and within *PduR\_FrArTpTxConfirmation* the

 **[SWS\_FrArTp\_00268]** ⌈ If the CR timer (FrArTpTimeoutCr) expires, the receiver shall send an AF with negative acknowledgement and the sequence number of the missed CF. This shall be done up to FrArTpMaxRn times. After that, the transmission shall be aborted, and within *PduR\_FrArTpRxIndication,* the result E\_NOT\_OK shall be returned. If previously in the current block a sequence error occurred, this error shall be reported at the block end in

**[SWS\_FrArTp\_00099]** ⌈ This feature can be (de)activated by static configuration (parameter FrArTpTc). Transmit Cancellation is triggered by the call of

**[SWS\_FrArTp\_00236]** ⌈ When a transmission is still in progress, FrArTp\_CancelTransmit shall return E\_OK, and the transmission shall be stopped. When a connection is not active, or when the last N-PDU of a transmission without acknowledgement has already been forwarded to the FrIf, FrArTp\_CancelTransmit

**[SWS\_FrArTp\_00279]** ⌈ If no transmit request is pending for the

 **[SWS\_FrArTp\_00273]** ⌈ If a request is pending but the transmission has not been started, the FrArTp shall immediately call PduR\_FrArTpTxConfirmation

The service works at the sender side of a connection as follows:

corresponding connection, there is nothing to do.⌋ ()

This section is **Not compliant to ISO 15765-2**.

In this case, the behavior shall be the following:

shall be as mentioned in section [7.4.7.2.](#page-45-1)⌋ ()

result E\_NOT\_OK shall be returned.⌋ ()

*PduR\_FrArTpRxIndication*.⌋ ()

*FrArTp\_CancelTransmit*.⌋ (SRS\_Fr\_05093)

and free the connection.⌋ ()

<span id="page-46-1"></span>**7.4.8 Transmit Cancellation**

shall return E\_NOT\_OK.⌋ ()

47 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

 **[SWS\_FrArTp\_00274]** ⌈ If the transmission already has been started, the FrArTp shall immediately call PduR\_FrArTpTxConfirmation, and remember that the N-PDUs that have already been allocated for this connection cannot be used again before they have been confirmed. When requested via TriggerTransmit, the pending N-PDUs shall either be transferred to the FrIf as

if they had not been canceled, or E\_NOT\_OK shall be returned.⌋ ()

E\_NOT\_OK.⌋ ()

<span id="page-47-0"></span>**7.4.9 Receive Cancellation**

by returning E\_NOT\_OK when

connection.⌋ ()

<span id="page-47-1"></span>**7.4.10 Parameter Changing**

connection, or when

**[SWS\_FrArTp\_00103]** ⌈ If a transfer was cancelled by the call of *FrArTp\_CancelTransmit*, *PduR\_FrArTpTxConfirmation* shall be called with

**[SWS\_FrArTp\_00224]** ⌈ If development error detection is enabled the function

**[SWS\_FrArTp\_00226]** ⌈ The FrArTp shall abort the reception of the current N-SDU if

**[SWS\_FrArTp\_00227]** ⌈ The FrArTp shall reject the request for receive cancellation

b) the FrArTp has already received the last frame of an unacknowledged

**[SWS\_FrArTp\_00228]** ⌈ If the FrArTp\_CancelReceive service has been successfully executed, the FrArTp shall call the PduR\_FrArTpRxIndication with E\_NOT\_OK.⌋ ()

**[SWS\_FrArTp\_00104]** ⌈ The FrArTp also supports the optional service for changing the parameters FrArTpMaxBs and FrArTpStMin / FrArTpStMinGrpSeg mentioned in [\[13\]](#page-11-8) via the API call *FrArTp\_ChangeParameter*. A change is not possible during an ongoing reception and shall lead to the return value E\_NOT\_OK. ⌋ (SRS\_Fr\_05090)

c) the FrArTp has already provided the final AF of an acknowledged

FrArTp\_CancelReceive shall check the validity of FrArTpRxSduId parameter.⌋ ()

the service FrArTp\_CancelReceive provides a valid FrArTpRxSduId.⌋ ()

a) the cancelled connection is not active, or when

<span id="page-47-2"></span>**7.4.11 Data Handling, Block Size and WAIT-Frames**

transmitted data chunk wise from/to the upper layer.

48 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

**[SWS\_FrArTp\_00221]** ⌈ When a new reception is initiated by the reception of a FF or SF, the TP checks for the availability of the associated channel and then calls

The FlexRay AUTOSAR Transport Layer does not provide message buffers, neither for sending nor for receiving. Instead, it provides received data and requests

*PduR\_FrArTpStartOfReception* to inform the upper layer of the expected message size, and to retrieve information about the currently available buffer. With this call, the FrArTp provides the total size of the received data (SDU), and the data and size of the FF or SF to the upper layer. When this call succeeds, the connection is set to established, and *PduR\_FrArTpCopyRxData* is called to provide the payload of the

**[SWS\_FrArTp\_00230]** ⌈ When a new transmission is initiated by the call of *FrArTp\_Transmit*, the TP checks for the availability of the associated channel, and sets the connection to established. Then the TP calls *PduR\_FrArTpCopyTxData* to

**[SWS\_FrArTp\_00105]** ⌈ Depending on the message length and configuration of the

**[SWS\_FrArTp\_00232]** ⌈ The API function *PduR\_FrArTpCopyTxData* has a parameter named retry, which is a pointer to a structure of type RetryInfoType. When Retry is disabled, retry shall always be set to NULL. Otherwise, the different

2. The FrArTp shall call *PduR\_FrArTpCopyTxData* in order to get all the data bytes of the SF-x. retry.TpDataState shall be set to TP\_CONFPENDING

**[SWS\_FrArTp\_00107]** ⌈ If *PduR\_FrArTpCopyTxData* for the SF-x returns BUFREQ\_E\_BUSY, the call shall be repeated until FrArTpTimeCs expires. When the return value is BUFREQ\_E\_NOT\_OK or after FrArTpTimeCs expired, the transfer shall

**[SWS\_FrArTp\_00233]** ⌈ If Retry is enabled, the SF-x shall be sent again after reception of a negative AF. The FrArTp shall finish the transfer after reception of a

2. The FrArTp shall call *PduR\_FrArTpStartOfReception* to prepare reception.

3. The FrArTp shall call *PduR\_FrArTpCopyRxData* to forward SF data.⌋ ()

frame to the upper layer. ⌋ ()

<span id="page-48-0"></span>**7.4.11.1 Unsegmented Transfer**

when Retry is enabled.⌋ ()

acquire the data for the SF or FF and following CFs.⌋ ()

FrArTp, a segmented or an unsegmented transfer will take place.⌋ ()

values of retry.TpDataState shall be used to handle retries.⌋ ()

1. The PDU Router calls the service *FrArTp\_Transmit*.

**[SWS\_FrArTp\_00106]** ⌈ At the sender side, this principle works as follows:

be aborted by calling *PduR\_FrArTpTxConfirmation* with E\_NOT\_OK.⌋ ()

positive AF by the call to *PduR\_FrArTpTxConfirmation* with E\_OK.⌋ ()

1. FrIf calls the service *FrArTp\_RxIndication*.

without calling *PduR\_FrArTpRxIndication*. ⌋ ()

**[SWS\_FrArTp\_00108]** ⌈ At the receiver side, the principle works as follows:

49 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

<span id="page-48-1"></span>**[SWS\_FrArTp\_00298]** ⌈ If *PduR\_FrArTpStartOfReception* for the SF-x returns BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_OVFL, the transfer shall be aborted immediately

<span id="page-49-1"></span>**[SWS\_FrArTp\_00289]** ⌈ If the available buffer reported by *PduR\_FrArTpStartOfReception* is too small for the SF-x, or if *PduR\_FrArTpCopyRxData* for the SF-x returns BUFREQ\_E\_NOT\_OK, the FrArTp shall

**[SWS\_FrArTp\_00253]** ⌈ If acknowledgement is configured: In case of failing to copy the received data (either BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_OVFL was returned, or the available buffer is too small), an AF with a negative acknowledgement and FS =

2. The FrArTp shall call *PduR\_FrArTpCopyTxData* in order to get the data bytes

**[SWS\_FrArTp\_00111]** ⌈ When Retry is enabled, the TP sends the FF-x without data. After reception of an FC, the data for the first CF is acquired with retry.TpDataState set to TP\_DATACONF. For the following CFs,

**[SWS\_FrArTp\_00234]** ⌈ When Retry is enabled, after reception of a negative AF, the last block must be retransmitted. To achieve this, the data for the first CF of the block is acquired with retry.TpDataState set to TP\_DATARETRY while retry.TxTpDataCnt contains the size of the previously sent block in bytes. The buffer of the last block in the upper layer is only freed after reception of a positive AF

**[SWS\_FrArTp\_00296]** ⌈ If *PduR\_FrArTpCopyTxData* for the FF-x (Retry not configured) or any of the CFs returns BUFREQ\_E\_BUSY, the call shall be repeated

**[SWS\_FrArTp\_00293]** ⌈ If *PduR\_FrArTpCopyTxData* returns BUFREQ\_E\_NOT\_OK or when FrArTpTimeCs expired, the transfer shall be aborted by calling

**[SWS\_FrArTp\_00114]** ⌈ At the receiver side, this principle works as follows:

abort the transfer and call *PduR\_FrArTpRxIndication* with E\_NOT\_OK. ⌋ ()

**[SWS\_FrArTp\_00110]** ⌈ At the sender side, this principle works as follows:

1. The PDU Router calls the service *FrArTp\_Transmit*.

retry.TpDataState shall be set to TP\_CONFPENDING.⌋ ()

by the call to *PduR\_FrArTpTxConfirmation* with E\_OK .⌋ ()

*PduR\_FrArTpTxConfirmation* with E\_NOT\_OK.⌋ ()

1. FrIf calls the service *FrArTp\_RxIndication*.

OVFLW is sent back to the sender.⌋ ()

<span id="page-49-0"></span>**7.4.11.2 Segmented Transfer**

until FrArTpTimeCs expires.⌋ ()

data.⌋ ()

of the FF and following CFs.⌋ ()

50 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

2. The FrArTp shall call *PduR\_FrArTpStartOfReception* to prepare reception.

3. The FrArTp shall call *PduR\_FrArTpCopyRxData* to forward FF and CF

**[SWS\_FrArTp\_00115]** ⌈ The block size used during reception is constant. The value is configured via FrArTpMaxBs, and can be changed via the API

**[SWS\_FrArTp\_00294]** ⌈ If Retry is not enabled, and *PduR\_FrArTpStartOfReception* returns an available buffer size that is too small for the FF-x, FrArTp shall abort the

**[SWS\_FrArTp\_00300]** ⌈ If Retry is enabled, and *PduR\_FrArTpStartOfReception* returns an available buffer size that is too small for the first block, FrArTp shall call *PduR\_FrArTpCopyRxData* with info.SduLength equal to 0 until the available buffer is large enough for the first block. The calls shall be repeated until

**[SWS\_FrArTp\_00297]** ⌈ If *PduR\_FrArTpCopyRxData* for the FF-x (Retry not enabled) or for the last CF of a block (independent of Retry configuration) returns an available buffer size that is not large enough for the next block, *PduR\_FrArTpCopyRxData* shall be called repeatedly with info.SduLength equal to 0 until the available buffer is large enough. The calls shall be repeated until

**[SWS\_FrArTp\_00301]** ⌈ When FrArTpTimeBr expires during calls to *PduR\_FrArTpCopyRxData* with info.SduLength equal to 0, a WAIT frame (FC frame with FS = WT) shall be sent, and the retry phase shall start again, but at most

**[SWS\_FrArTp\_00295]** ⌈ If *PduR\_FrArTpCopyRxData* returns BUFREQ\_E\_NOT\_OK, or when FrArTpMaxWft expired, the transfer shall be aborted and

**[SWS\_FrArTp\_00117]** ⌈ In case of failing to copy the received data, the remaining CFs of the current block shall be discarded. When the failure occured in the last block, and acknowledgement is enabled, an AF with a negative acknowledgement and FS = OVFLW shall be sent back to the sender. Otherwise, an FC with FS = OVFLW shall be sent back, but only if the initial call to PduR\_FrTpStartOfReception

At the sender side, the originator of the transmission (e.g. DCM or COM) shall not change the buffer after a successful Transmit call until the connection is closed by a call to TxConfirmation. When a cyclic buffer is used, the data in this buffer must be kept until it is explicitly freed by *PduR\_FrArTpCopyTxData* with

transfer and call *PduR\_FrArTpRxIndication* with E\_NOT\_OK.⌋ ()

*PduR\_FrArTpRxIndication* shall be called with E\_NOT\_OK.⌋ ()

*FrArTp\_ChangeParameter*.⌋ ()

FrArTpTimeBr expires.⌋ ()

FrArTpTimeBr expires.⌋ ()

FrArTpMaxWft times.⌋ ()

returned BUFREQ\_E\_OVFL.⌋ ()

<span id="page-50-0"></span>**7.4.11.3 Buffer Locking**

retry.TpDataState set to TP\_DATACONF.

51 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

At the receiver side, the module that provides the receive buffer (e.g. DCM or COM) shall not change this buffer after a successful call to StartOfReception until the connection is closed by a call to *PduR\_FrArTpRxIndication*. When a cyclic buffer is

used, it may assume that all data provided via *PduR\_FrArTpCopyRxData* is valid and

⌈ As stated in [7.4.11.2,](#page-49-0) if acknowledgement with Retry is configured for the corresponding channel, no payload is sent within an FF-x if a segmented transfer

This is necessary to retain backwards compatibility to the AUTOSAR release 3 FrTp

**[SWS\_FrArTp\_00121]** ⌈ If acknowledgment without Retry (or no acknowledgement)

**[SWS\_FrArTp\_00139]** ⌈ Throughout this specification, many times the ignoring of frames is mentioned. Please note that an ignored frame does never affect a timer,

**[SWS\_FrArTp\_00140]** ⌈ The only exception is at the receiver side when retry is configured and due to an erroneous frame an AF with negative acknowledgement is sent and therefore it is waited for the retry frame(s). In this case, the timer CR will be

**[SWS\_FrArTp\_00187]** ⌈ The FrArTp shall be implemented being able to work both with N-PDUs configured (in the FlexRay Interface) for Immediate Buffer Access and for Decoupled Buffer Access, i.e. it shall reuse its channel specific temporary buffers, in case the local peer is the sender, not before the TxConfirmation for the respective

In the receiving case, from FrArTp's point of view, there is no difference between an N-PDU being configured for Decoupled Buffer Access or Immediate Buffer

may be discarded immediately.

takes place.⌋ ()

on bus level.

<span id="page-51-1"></span>**7.4.12 Ignored Frames**

<span id="page-51-0"></span>**7.4.11.4 Data Bytes in First Frames**

**[SWS\_FrArTp\_00120] Not compliant to ISO 15765-2**

is configured, there are data bytes within an FF-x.⌋ ()

<span id="page-51-2"></span>**7.5 Buffer Access Modes in the FlexRay Interface**

i.e. never causes the restarting of a timer.⌋ ()

reset by the erroneous frame.⌋ ()

PDU pool has arrived.

<span id="page-51-3"></span>**7.6 Error classification**

<span id="page-51-4"></span>**7.6.1 Development Errors**

**[SWS\_FrArTp\_00179]** ⌈ Development Error Types

Access.⌋ ()

52 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Type or error Related error code Value*

This section lists and classifies all the errors that can be detected within this module.

FRARTP\_E\_UNINIT 0x1

FRARTP\_E\_INVALID\_PDU\_SDU\_ID 0x3

API service called with invalid pointer FRARTP\_E\_PARAM\_POINTER 0x2

Invalid configuration set selection FRARTP\_E\_INIT\_FAILED 0x4

Currently there are no Runtime Errors can be reported by the module.

Currently there are no Transient Faults can be reported by the module.

**Table 4: Development Error Types**

**[SWS\_FrArTp\_00291]** ⌈ If development error detection is enabled, all APIs with a parameter containing an SDU or a PDU identifier shall check the identifier and raise the development error FRARTP\_E\_INVALID\_PDU\_SDU\_ID when the identifier has

**[SWS\_FrArTp\_00292]** ⌈ If development error detection is enabled, the FrArTp shall raise the development error FRARTP\_E\_UNINIT when any API (other than FrArTp\_GetVersionInfo) is called before initialization via

For details, refer to the sections 7.3 "Error Detection" and 7.4 "Error notification" in

API service called while module is

API service called with invalid SDU

⌋ (SRS\_BSW\_00337, SRS\_Fr\_05089)

<span id="page-52-0"></span>**7.6.2 Runtime Errors**

<span id="page-52-1"></span>**7.6.3 Transient Faults**

<span id="page-52-2"></span>**7.7 Error detection**

not been configured.⌋ (SRS\_BSW\_00323)

FrArTp\_Init.⌋ (SRS\_BSW\_00407)

<span id="page-52-3"></span>**7.8 Error notification**

*SWS\_BSWGeneral.*

not initialized

or PDU ID

53 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

*[hex]*

<span id="page-53-0"></span>**8 API specification**

The following types are defined within AUTOSAR and used for the FrArTp:

--

FlexRay Transport Protocol.

This is a list of functions provided for upper layer modules.

*Description:* This is the base type for the configuration of the FlexRay Transport Protocol.

A pointer to an instance of this structure will be used in the initialization of the

The outline of the structure is defined in chapter 10 Configuration Specification.

<span id="page-53-1"></span>**8.1 Imported types** 

**[SWS\_FrArTp\_00141]** ⌈

*Module Imported Type* ComStack\_Types BufReq\_ReturnType

Std\_Types Std\_ReturnType

<span id="page-53-2"></span>**8.2 Type definitions**

**[SWS\_FrArTp\_00288]** ⌈

*Type:* Structure

<span id="page-53-3"></span>**8.3 Function definitions**

*Name:* FrArTp\_ConfigType

specific

*Range:* implementation

⌋ ()

⌋ ()

PduIdType PduInfoType PduLengthType RetryInfoType TPParameterType

Std\_VersionInfoType

54 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

<span id="page-54-0"></span>**8.3.1 Standard functions**

**[SWS\_FrArTp\_00215]** ⌈

*Service ID[hex]:* 0x27

*Return value:* None

⌋ (SRS\_BSW\_00411)

<span id="page-54-3"></span>**8.3.2.1 FrArTp\_Init**

**[SWS\_FrArTp\_00147]** ⌈ *Service name:* FrArTp\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

<span id="page-54-4"></span>**8.3.2.2 FrArTp\_Shutdown**

*Service name:* FrArTp\_Shutdown

)

*Syntax:* void FrArTp\_Shutdown(

void

**[SWS\_FrArTp\_00148]** ⌈

*Service ID[hex]:* 0x01

*Parameters (inout):*

processing.

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

<span id="page-54-1"></span>**8.3.1.1 FrArTp\_GetVersionInfo**

*Service name:* FrArTp\_GetVersionInfo

)

None

<span id="page-54-2"></span>**8.3.2 Initialization and Shutdown**

*Syntax:* void FrArTp\_Init(

)

None

⌋ (SRS\_BSW\_00101, SRS\_Fr\_05088)

*Description:* Returns the version information.

*Syntax:* void FrArTp\_GetVersionInfo(

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

const FrArTp\_ConfigType\* configPtr

*Description:* This service initializes all global variables of the FlexRay AUTOSAR Transport

Please note: The call of this service is mandatory before using the FrArTp for further

*Parameters (in):* configPtr Pointer to FlexRay Transport Protocol configuration.

Layer and sets all states to idle.

55 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Description:* This service closes all pending transport protocol connections by simply stopping operation, frees all resources and stops the FrArTp Module

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (SRS\_BSW\_00336)

<span id="page-55-0"></span>**8.3.3 Normal Operation**

<span id="page-55-1"></span>**8.3.3.1 FrArTp\_Transmit**

**[SWS\_FrArTp\_00149]** ⌈

*Service ID[hex]:* 0x49

*Parameters (out):* None

*Parameters (inout):*

⌋

*Sync/Async:* Synchronous

*Service name:* FrArTp\_Transmit

)

None

*(SRS\_BSW\_00369, SRS\_Fr\_05075)* 

<span id="page-55-2"></span>**8.3.3.2 FrArTp\_CancelTransmit**

*Service name:* FrArTp\_CancelTransmit

)

None

**[SWS\_FrArTp\_00150]** ⌈

*Service ID[hex]:* 0x4a

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous

*Description:* Requests transmission of a PDU.

*Syntax:* Std\_ReturnType FrArTp\_Transmit(

PduIdType TxPduId,

*Parameters (in):* TxPduId Identifier of the PDU to be transmitted

*Syntax:* Std\_ReturnType FrArTp\_CancelTransmit( PduIdType TxPduId

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in):* TxPduId Identification of the PDU to be cancelled.

const PduInfoType\* PduInfoPtr

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

*Return value:* Std\_ReturnType E\_OK: Transmit request has been accepted.

*Parameters (inout):*

56 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

destination module.

Std\_ReturnType E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

module.

communication module.

<span id="page-56-0"></span>**8.3.3.3 FrArTp\_CancelReceive**

*Service name:* FrArTp\_CancelReceive

)

None

<span id="page-56-1"></span>**8.3.3.4 FrArTp\_ChangeParameter**

*Service name:* FrArTp\_ChangeParameter

)

None

protocol module.

*Syntax:* Std\_ReturnType FrArTp\_ChangeParameter( PduIdType id,

uint16 value

**[SWS\_FrArTp\_00229]** ⌈

*Service ID[hex]:* 0x4c

*Parameters (out):* None

**[SWS\_FrArTp\_00151]** ⌈

*Service ID[hex]:* 0x4b

*Parameters (out):* None

during an ongoing reception.

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

PduR\_FrArTpTxConfirmation will be called with E\_NOT\_OK.

*Syntax:* Std\_ReturnType FrArTp\_CancelReceive( PduIdType RxPduId

*Parameters (in):* RxPduId Identification of the PDU to be cancelled.

⌋ ()

*Description:* Requests cancellation of an ongoing transmission of a PDU in a lower layer

Please note: When a transfer is successfully cancelled, the function

Std\_ReturnType E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

id Identification of the PDU which the parameter change shall affect.

E\_NOT\_OK: The parameter change was rejected.

destination module.

*Description:* Requests cancellation of an ongoing reception of a PDU in a lower layer transport

module.

TPParameterType parameter,

57 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Description:* Request to change a specific transport protocol parameter (e.g. block size).

Caveats: According to ISO 15765-2, it is not possible to change a parameter value

parameter ID of the parameter that shall be changed.

value The new value of the parameter.

*Return value:* Std\_ReturnType E\_OK: The parameter was changed successfully.

<span id="page-57-0"></span>**8.4 Call-back notifications**

<span id="page-57-1"></span>**8.4.1 FrArTp\_TriggerTransmit**

*Service name:* FrArTp\_TriggerTransmit

)

*Syntax:* Std\_ReturnType FrArTp\_TriggerTransmit( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in):* TxPduId ID of the SDU that is requested to be transmitted.

data.

Please note: This function might be called in interrupt context

PduIdType RxPduId,

RxPduId ID of the received PDU.

this PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

data in SduLength.

number of copied bytes.

*Description:* Within this API, the upper layer module (called module) shall check whether the

If not, it returns E\_NOT\_OK without changing PduInfoPtr.

PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

**[SWS\_FrArTp\_00154]** ⌈

*Service ID[hex]:* 0x41

*Parameters (out):* None

⌋ (SRS\_BSW\_00369)

<span id="page-57-2"></span>**8.4.2 FrArTp\_RxIndication**

*Service name:* FrArTp\_RxIndication

)

None

*Syntax:* void FrArTp\_RxIndication(

**[SWS\_FrArTp\_00152]** ⌈

*Service ID[hex]:* 0x42

*Parameters (out):* None *Return value:* None

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous

58 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer to a

buffer (SduDataPtr) containing the PDU, and the MetaData related to

*Description:* Indication of a received PDU from a lower layer communication interface module.

⌋ ()

<span id="page-58-0"></span>**8.4.3 FrArTp\_TxConfirmation**

*Service name:* FrArTp\_TxConfirmation

)

None

*Syntax:* void FrArTp\_TxConfirmation(

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU, or the failure to transmit a PDU.

*Description:* Schedules the FlexRay TP. (Entry point for scheduling)

This section lists all interfaces required from other modules.

result E\_OK: The PDU was transmitted.

TxPduId ID of the PDU that has been transmitted.

*Description:* The lower layer communication interface module confirms the transmission of a

Please note: This function is called directly by the Basic Software Scheduler (SchM).

E\_NOT\_OK: Transmission of the PDU failed.

**[SWS\_FrArTp\_00153]** ⌈

*Service ID[hex]:* 0x40

*Parameters (out):* None *Return value:* None

<span id="page-58-1"></span>**8.5 Scheduled functions**

<span id="page-58-2"></span>**8.5.1 FrArTp\_MainFunction**

<span id="page-58-3"></span>**8.6 Expected Interfaces**

<span id="page-58-4"></span>**8.6.1 Mandatory Interfaces**

**[SWS\_FrArTp\_00219]** ⌈

*API function Description*

the module.

*Service name:* FrArTp\_MainFunction

)

*Syntax:* void FrArTp\_MainFunction( void

**[SWS\_FrArTp\_00162]** ⌈

*Service ID[hex]:* 0x10

*Parameters (in):*

*Parameters (inout):*

⌋ ()

⌋ ()

*Sync/Async:* Synchronous

59 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

This section defines all interfaces that are required to fulfill the core functionality of

Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by

Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by availableDataPtr.

indicates whether the transmission was successful or not.

might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked

network, the result indicates whether the transmission was successful

FrIf\_Transmit Requests transmission of a PDU.

bufferSizePtr.

(N-PDU).

or not.

Det\_ReportError Service to report development errors.

⌋ ()

⌋ ()

the module.

<span id="page-59-0"></span>**8.6.2 Optional Interfaces**

**[SWS\_FrArTp\_00220]** ⌈

*API function Description*

PduR\_FrArTpCopyRxData This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper layer.

PduR\_FrArTpCopyTxData This function is called to acquire the transmit data of an I-PDU segment

PduR\_FrArTpRxIndication Called after an I-PDU has been received via the TP API, the result

with TpSduLength equal to 0. PduR\_FrArTpTxConfirmation This function is called after the I-PDU has been transmitted on its

PduR\_FrArTpStartOfReception This function is called at the start of receiving an N-SDU. The N-SDU

This section defines all interfaces that are required to fulfill an optional functionality of

60 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

Although the following sequence diagrams are quite detailed, they do not depict

«module» FrArTp

Frame Transmit Sender

return: E\_OK

FrArTp\_RxIndication()

Transmit SF again: Mark 1

Mark 2

Wait for another AF: Mark 2

PduR\_FrArTpTxConfirmation()

PduR\_FrArTpTxConfirmation()

every detail. Thus, they should be seen as an addendum to this specification.

<span id="page-60-0"></span>**9 Sequence diagrams**

<span id="page-60-1"></span>**9.1 N-SDU Transmission**

«module» PduR

opt Acknowledgement enabled

alt Value of FS and ACK fields

Mark 1

opt Retry enabled

[YES]

[YES]

[NACK]

[WT]

[OVFLW]

<span id="page-60-2"></span>**9.1.1 Unsegmented N-SDU Transmission**

ref

FrArTp\_Transmit()

61 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

Result: E\_OK

Result: E\_NOT\_OK

AUTOSAR CP Release 4.3.1

«module» FrIf

A F

S F

<span id="page-61-0"></span>**9.1.2 Segmented N-SDU Transmission without Retry**

FrArTp\_Transmit()

ref

PduR\_FrArTpTxConfirmation()

PduR\_FrArTpTxConfirmation()

<span id="page-61-1"></span>**9.1.3 Segmented N-SDU Transmission with Retry**

Wait for another CF: Mark 1

Mark 1

ref

«module» FrArTp

Frame Transmit Sender

return: E\_OK

Frame Transmit Sender CF

Result: E\_OK

FrArTp\_RxIndication()

Result: E\_NOT\_OK

FrArTp\_RxIndication()

«module» PduR

alt Value of FS field

loop until All blocks of the message are sent

opt Acknowledgement enabled

loop for each CF of block

[YES]

[FC(WT)]

[FC(OVFLW)]

62 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» FrIf

FC

AF(ACK)

FF

«module» FrArTp

Frame Transmit Sender

Wait for another CF or AF: Mark 1

Retransmit previous block, skip buffer request: Mark 2

Mark 1

return: E\_OK

FrIf\_Transmit Sender CF(2)

FrArTp\_RxIndication()

Result: E\_OK

Result: E\_NOT\_OK

FrArTp\_RxIndication()

«module» PduR

alt Value of FS and ACK fields

loop until All blocks of the message are sent

ref

PduR\_FrArTpTxConfirmation()

PduR\_FrArTpTxConfirmation()

ref

FrArTp\_Transmit()

Mark 2

[FC(WT)]

[FC(OVFLW)]

[AF(NACK)]

[YES]

opt Acknowledgement enabled

loop for each CF of block

63 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» FrIf

FC or AF

AF(ACK)

FF

<span id="page-63-0"></span>**9.1.3.1 N-PDU Transmission during N-SDU Transmission**

**ref**

PduR\_FrArTpTxConfirmation()

«module» FrArTp

*(from FrArTp)*

**Data Copy Sender**

Result: E\_NOT\_OK

FrArTp\_TxConfirmation()

FrArTp\_TriggerTransmit()

FrIf\_Transmit()

**sd FrArTp Frame Transmit Sender**

«module» PduR

*(from PduR)*

**opt First Frame with Retry**

**opt FrIf\_Transmit returned E\_NOT\_OK**

**opt FrIf configured for Direct Transmit**

Result E\_OK

[YES]

[NO]

[NO]

64 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» FrIf

*(from FrIf)*

«module» FrArTp

PduR\_FrArTpCopyTxData() FrArTp\_MainFunction()

<span id="page-64-0"></span>**9.1.4 N-PDU Data Copying during N-SDU Transmission**

loop until ((Data copied) or (FRTP\_TIME\_CS elapsed))

alt Return value of PduR\_FrArTpCopyTxData

PduR\_FrArTpTxConfirmation()

PduR\_FrArTpTxConfirmation()

[BUFREQ\_OK or BUFREQ\_E\_BUSY]

«module» PduR

[BUFREQ\_E\_NOT\_OK]

opt Data copied

[NO]

65 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Result: E\_NOT\_OK

Result: E\_NOT\_OK

«module» FrArTp

FrArTp\_Transmit()

FrArTp\_CancelTransmit()

PduR\_FrArTpTxConfirmation()

FrArTp\_CancelTransmit()

PduR\_FrArTpTxConfirmation()

FrArTp\_CancelTransmit()

<span id="page-65-0"></span>**9.1.4.1 Transmit Cancellation**

«module» PduR

alt Last N-PDU transmitted

[YES]

[NO]

66 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

return: E\_OK

Result: E\_OK

return: E\_NOT\_OK

return: E\_OK

Result: E\_NOT\_OK

<span id="page-66-0"></span>**9.2 N-SDU Reception**

«module» PduR

opt Acknowledgement enabled

opt Acknowledgement enabled

[YES]

[BUFREQ\_OK]

[YES]

<span id="page-66-1"></span>**9.2.1 Unsegmented N-SDU Reception**

alt Return value of PduR\_FrArTpStartOfReception [BUFREQ\_E\_OVFL or BUFREQ\_E\_NOT\_OK]

ref

ref

ref

PduR\_FrArTpRxIndication()

<span id="page-66-2"></span>**9.2.2 N-PDU Data Copying during Unsegmented N-SDU Reception**

67 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

«module» FrArTp

FrArTp\_RxIndication() PduR\_FrArTpStartOfReception()

Frame Transmit Receiver

Data Copy Receiver Unsegmented S F

Frame Transmit Receiver AF(ACK)

Result: E\_OK

AUTOSAR CP Release 4.3.1

«module» FrIf

Transmit AF(OVFLW) S F

«module» FrIf

Transmit AF(OVFLW)

Transmit AF(OVFLW)

Transmit AF(WT)

Transmit AF(OVFLW)

«module» PduR

loop while Reported buffer size too small

opt Acknowledgement enabled

opt FRTP\_TIME\_BR elapsed

alt Acknowledgement enabled

alt FRTP\_MAX\_RN exhausted

opt Return value of PduR\_FrArTpCopyRxData

opt Acknowledgement enabled

[YES]

[BUFREQ\_E\_OVFL or BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_BUSY]

ref

PduR\_FrArTpRxIndication()

alt Return value of PduR\_FrArTpCopyRxData

[BUFREQ\_E\_OVFL or BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_BUSY]

PduR\_FrArTpCopyRxData()

PduR\_FrArTpRxIndication()

ref

ref

PduR\_FrArTpRxIndication()

PduR\_FrArTpRxIndication()

PduR\_FrArTpCopyRxData()

ref

[YES]

[BUFREQ\_OK]

[YES]

[YES]

[YES]

[NO]

[NO]

«module» FrArTp

Frame Transmit Receiver

Frame Transmit Receiver

Frame Transmit Receiver

Result: E\_NOT\_OK

Decrease FRTP\_MAX\_RN()

SduSize: 0

FrArTp\_MainFunction()

Result: E\_NOT\_OK

Result: E\_NOT\_OK

S F

Frame Transmit Receiver

68 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

Result: E\_NOT\_OK

<span id="page-68-0"></span>**9.2.3 Segmented N-SDU Reception**

69 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

«module» FrArTp

FrArTp\_RxIndication() PduR\_FrArTpStartOfReception()

«module» FrIf

AF(OVFLW)

FF

CF(2)

«module» PduR

opt Acknowledgement enabled [YES] ref

loop until All blocks received

[NO] ref

alt Return value of PduR\_FrArTpStartOfReception [BUFREQ\_E\_OVFL or BUFREQ\_E\_NOT\_OK]

opt Retry enabled

[BUFREQ\_OK]

Mark 1

loop for each CF of block

[YES]

opt (Sequence Error) or (FRTP\_TIMEOUT\_CR elapsed)

ref

ref

ref

PduR\_FrArTpRxIndication()

PduR\_FrArTpRxIndication()

opt Acknowledgement enabled [YES] ref

opt Retry enabled

alt Acknowledgement enabled

[YES]

[YES]

70 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

Frame Transmit Receiver

Result: E\_OK

Result: E\_NOT\_OK

AF(Ack)

Repeat reception of block: Mark 1

Frame Transmit Receiver AF(NACK)

DataCopy Receiver Segmented CF(2)

FrArTp\_RxIndication()

DataCopy Receiver Segmented FF

Wait For Buffer Receiver Segmented

Frame Transmit Receiver Transmit

<span id="page-70-0"></span>**9.2.4 Wait for Buffer during Segmented N-SDU Reception**

loop until ((Buffer for one block available) or (FRTP\_MAX\_WFT exhausted))

PduR\_FrArTpCopyRxData()

PduR\_FrArTpRxIndication()

[BUFREQ\_E\_OVFL or BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_BUSY]

ref

ref

ref

ref

PduR\_FrArTpRxIndication()

«module» FrArTp

Frame Transmit Receiver

Frame Transmit Receiver

Frame Transmit Receiver

Frame Transmit Receiver

«module» PduR

alt Return value of PduR\_FrArTpCopyRxData

[BUFREQ\_OK]

[YES]

[YES]

[NO]

opt FRTP\_TIME\_BR elapsed

alt Buffer for one block available

71 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» FrIf

Transmit FC(OVFLW)

Transmit FC(WT)

Transmit FC(CTS)

Transmit FC(OVFLW)

Result: E\_NOT\_OK

Decrease FRTP\_MAX\_WFT ()

SduSize: 0

FrArTp\_MainFunction()

Result: E\_NOT\_OK

Result: E\_NOT\_OK

Result: E\_NOT\_OK

FrArTp\_TxConfirmation()

FrArTp\_TriggerTransmit()

FrIf\_Transmit()

<span id="page-71-0"></span>**9.2.5 N-PDU Data Copying during Segmented N-SDU Reception**

«module» FrArTp

FrArTp\_MainFunction() PduR\_FrArTpCopyRxData()

Frame Transmit Receiver

«module» FrArTp

*(from FrArTp)*

«module» PduR

alt Return value of PduR\_FrArTpCopyRxData

[BUFREQ\_OK]

[YES]

[NO]

**sd FrArTp Frame Transmit Receiv er**

«module» PduR

*(from PduR)*

**opt FrIf\_Transmit returned E\_NOT\_OK**

**opt FrIf configured for Direct Transmit**

Result E\_OK

[BUFREQ\_E\_OVFL or BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_BUSY]

ref

PduR\_FrArTpRxIndication()

<span id="page-71-1"></span>**9.2.6 N-PDU Transmission during N-SDU Reception**

PduR\_FrArTpRxIndication()

72 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» FrIf

Transmit FC(OVFLW)

> «module» FrIf

*(from FrIf)*

«module» FrArTp

PduR\_FrArTpStartOfReception()

FrArTp\_CancelReceive()

PduR\_FrArTpRxIndication()

FrArTp\_CancelReceive()

FrArTp\_CancelReceive()

PduR\_FrArTpRxIndication()

<span id="page-72-0"></span>**9.2.7 Receive Cancellation**

alt Last N-PDU received

[YES]

[NO]

«module» PduR

73 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

return: E\_NOT\_OK

Result: E\_OK

return: E\_OK

Result: E\_NOT\_OK

return: BUFREQ\_OK

In general, this chapter defines configuration parameters and their clustering into

Sections [10.1](#page-73-1) and [10.3](#page-91-0) refer to the corresponding sections in the SWS BSW

Section [10.2](#page-73-2) specifies the structure (containers) and the parameters of the FlexRay

Section [10.4](#page-91-1) specifies restrictions on some of the parameters of the FlexRay

For details, refer to the section 10.1 "Introduction to configuration specification" in

The following sections summarize all configuration parameters. The detailed

<span id="page-73-0"></span>**10 Configuration specification**

AUTOSAR Transport Layer module.

AUTOSAR Transport Layer module.

<span id="page-73-1"></span>**10.1 How to read this chapter**

<span id="page-73-2"></span>**10.2 Containers and configuration parameters**

meaning of these parameters is described in chapters [7](#page-19-0) and [8.](#page-53-0)

The following pictures give an overview of the configuration:

*SWS\_BSWGeneral*.

containers.

General.

74 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

FrArTpGeneral : EcucParamConfContainerDef

+container

+container

FrArTpMultipleConfig : EcucParamConfContainerDef

**Figure 23: FrArTp main configuration**

FrArTp :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

75 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

FrArTpDevErrorDetect : EcucBooleanParamDef defaultValue = false FrArTpHaveAckRt : EcucBooleanParamDef

FrArTpHaveGrpSeg : EcucBooleanParamDef

FrArTpHaveTc : EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

+parameter

+parameter

FrArTpHaveLm : EcucBooleanParamDef

FrArTpVersionInfoApi : EcucBooleanParamDef defaultValue = false FrArTpMainFuncCycle : EcucFloatParamDef

> min = 0 max = INF

FrArTpChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FrArTpTimeoutAs : EcucFloatParamDef min = 0 max = 65.535

FrArTpTimeoutBs : EcucFloatParamDef min = 0 max = 65.535

FrArTpGrpSeg : EcucBooleanParamDef

FrArTpAckType :

FrArTpConcurrentConnections : EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0

+parameter

+parameter

+subContainer

+parameter

+parameter

+parameter

FrArTpPdu : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EcucEnumerationParamDef FRARTP\_NO :

+literal

+parameter

+parameter

+parameter

+literal +literal

+parameter

+subContainer

FrArTpChannel :EcucParamConfContainerDef

FrArTpTimeCs : max = 65.535

max = 65.535 FrArTpTc :

**Figure 24: FrArTpChannel configuration**

lowerMultiplicity = 1 upperMultiplicity = \*

FrArTpStMin : EcucFloatParamDef min = 0

FrArTpMaxWft : EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

FrArTpMaxAs : EcucIntegerParamDef min = 0 max = 255

FrArTpLm : EcucEnumerationParamDef

FrArTpAdrType : EcucEnumerationParamDef

FrArTpTimeBr : EcucFloatParamDef min = 0 max = 65.535

+parameter

+parameter

+parameter

max = 0.127 FrArTpMaxRn :

+parameter

+parameter

+parameter

FrArTpMaxBs : EcucIntegerParamDef min = 0 max = 255

EcucIntegerParamDef min = 0 max = 255

EcucFloatParamDef min = 0

FrArTpMaxAr : EcucIntegerParamDef min = 0 max = 255

FRARTP\_ISO : EcucEnumerationLiteralDef FRARTP\_ISO6 : EcucEnumerationLiteralDef FRARTP\_L4G : EcucEnumerationLiteralDef

FRARTP\_OB : EcucEnumerationLiteralDef FRARTP\_TB : EcucEnumerationLiteralDef +literal

+literal

+literal

+literal

+parameter

+literal

76 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

FrArTpTimeoutAr : EcucFloatParamDef min = 0 max = 65.535

FrArTpTimeoutCr : EcucFloatParamDef min = 0

EcucBooleanParamDef defaultValue = false

EcucEnumerationLiteralDef FRARTP\_ACK\_WITHOUT\_RT : EcucEnumerationLiteralDef FRARTP\_ACK\_WITH\_RT : EcucEnumerationLiteralDef

FrArTpConnection : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FrArTpStMinGrpSeg : EcucFloatParamDef min = 0 max = 0.127 lowerMultiplicity = 0 upperMultiplicity = 1

FrArTpSduTxId : EcucIntegerParamDef

FrArTpRxSduRef : EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

FrArTpSduRxId : EcucIntegerParamDef

min = 0 max = 65535 symbolicNameValue = true

min = 0 max = 65535 symbolicNameValue = true FrArTpTxSduRef : EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+reference

+reference

+parameter

**Figure 25: FrArTpConnection configuration**

FrArTpGeneral 1 This container contains the general configuration (parameters) of the FlexRay TP. FrArTpMultipleConfig 1 This container contains the configuration parameters and sub

containers of the AUTOSAR FrArTp module.

*Module Description* Configuration of the FrArTp (FlexRay Transport Protocol) module.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

FrArTpConnection : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-76-0"></span>**10.2.1 FrArTp**

*Included Containers* 

<span id="page-76-1"></span>**10.2.2 FrArTpGeneral**

*Configuration Parameters* 

FrArTpTxSdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FrArTpRxSdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> FrArTpLa : EcucIntegerParamDef

FrArTpConPrioPdus : EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 FrArTpRa : EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 FrArTpMultRec : EcucBooleanParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0

+parameter

*SWS Item* **ECUC\_FrArTp\_00001 :** 

*SWS Item* **ECUC\_FrArTp\_00012 :** 

*Container Name* FrArTpGeneral

*Container Name Multiplicity Scope / Dependency* 

FlexRay TP.

*Module Name FrArTp*

*Post-Build Variant Support* true

+parameter

+parameter

+parameter

+subContainer

+subContainer

77 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Description* This container contains the general configuration (parameters) of the

AUTOSAR CP Release 4.3.1

+destination

+destination

Pdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* *(from EcucPdu)*

*SWS Item* **ECUC\_FrArTp\_00011 :**  *Name* FrArTpDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrArTp\_00014 :**  *Name* FrArTpHaveAckRt *Parent Container* FrArTpGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrArTp\_00015 :**  *Name* FrArTpHaveGrpSeg *Parent Container* FrArTpGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrArTp\_00016 :** 

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

mechanisms.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

allowed by.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Description* Preprocessor switch for enabling the Acknowledgement and retry

*Link time* -- *Post-build time* --

*Description* Preprocessor switch for enabling segmentation of 1:n messages.

*Link time* -- *Post-build time* --

true: detection and notification is enabled.

false: detection and notification is disabled.

*Parent Container* FrArTpGeneral

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Name* FrArTpHaveLm *Parent Container* FrArTpGeneral

78 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Link time* --

*Description* Preprocessor switch for enabling the mechanism for message longer than

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter contains the calling period of the TPs Main Function. The

*Post-build time* X VARIANT-POST-BUILD

parameter is specified in seconds.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Preprocessor switch for enabling the Version info API.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Preprocessor switch for enabling Transmit Cancellation and Receive

*Scope / Dependency* scope: local

*Name* FrArTpHaveTc *Parent Container* FrArTpGeneral

*Scope / Dependency* scope: local

*Parent Container* FrArTpGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrArTp\_00054 :**  *Name* FrArTpVersionInfoApi *Parent Container* FrArTpGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrArTp\_00005 :** 

*Container Name* FrArTpChannel

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

<span id="page-78-0"></span>**10.2.3 FrArTpChannel**

the whole module.

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* ]0 .. INF[

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_FrArTp\_00017 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrArTp\_00020 :**  *Name* FrArTpMainFuncCycle

Cancellation.

*Value Configuration Class Pre-compile time* X All Variants

79 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Description* This container contains the configuration (parameters) of one FlexRay TP

All parameters within section 10.2.3 are global and, of course, only present once for

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

FRARTP\_ACK\_WITH\_RT Acknowledgement with retry FRARTP\_NO No acknowledgement

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

same time. If set to 0, all configured connections can be active at the same

channel.

*Link time* --

*Description* This parameter defines the type of acknowledgement which is used for the specific

*Range* FRARTP\_ACK\_WITHOUT\_RT Acknowledgement without retry

*Description* This parameter states the addressing type this connection has. The meanings of

FRARTP\_TB Two Bytes

*Link time* --

*Link time* --

the values are one byte and two byte.

*Range* FRARTP\_OB One Byte

*Post-Build Variant* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

*Multiplicity* true

*Name* FrArTpAckType *Parent Container* FrArTpChannel

*SWS Item* **ECUC\_FrArTp\_00002 :** 

channel.

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_FrArTp\_00008 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_FrArTp\_00057 :**  *Name* FrArTpConcurrentConnections

*Type* EcucIntegerParamDef

time.

*Parent Container* FrArTpChannel

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true

*Post-Build Variant* 

*Range* 0 .. 255 *Default value* 0

*Name* FrArTpAdrType *Parent Container* FrArTpChannel

*Multiplicity Configuration* 

*Configuration Parameters* 

80 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Description* This parameter defines the number of connections that can be active at the

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This specifies the maximum message length for the particular channel.

*Link time* --

*Range* FRARTP\_ISO Up to (2\*\*12)-1 Byte message length (No

*Description* Here can be specified, whether segmentation within a 1:n connection is

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Name* FrArTpLm *Parent Container* FrArTpChannel

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*Name* FrArTpGrpSeg *Parent Container* FrArTpChannel

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrArTp\_00019 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_FrArTp\_00021 :** 

*Type* EcucIntegerParamDef

*Name* FrArTpMaxAr *Parent Container* FrArTpChannel

*Multiplicity* 1

*Range* 0 .. 255

*SWS Item* **ECUC\_FrArTp\_00013 :** 

*Type* EcucBooleanParamDef

allowed or not.

*Class* 

81 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Description* This parameter defines the maximum number of trying to send a frame

when a TIMEOUT AR occurs.

AUTOSAR CP Release 4.3.1

FF-Ex or SF-E or AF shall be used and

is limited to 6 byte (SF-I, FF-I, CF). This is necessary to route TP on CAN when using Extended Addressing or Mixed Addressing

depending on FrArTpPduLength), up to (2\*\*32)-1 byte message length (all FF-x

recognized)

on CAN.

allowed).

FRARTP\_ISO6 As ISO, but the maximum payload length

FRARTP\_L4G SF-E allowed (SF of arbitrary length

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

when a TIMEOUT AS occurs.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter defines the maximum number of retries (if retry is configured for the particular channel).

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter defines the maximum number of trying to send a frame

*Description* This parameter defines the number of consecutive CFs between two FCs

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

(block size). Valid values are 1 .. 16 when retry is activated, and 0 .. 255

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* FrArTpMaxWft *Parent Container* FrArTpChannel

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* FrArTpMaxRn *Parent Container* FrArTpChannel

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* FrArTpMaxBs *Parent Container* FrArTpChannel

*Scope / Dependency* scope: local

*Name* FrArTpMaxAs *Parent Container* FrArTpChannel

*SWS Item* **ECUC\_FrArTp\_00022 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrArTp\_00023 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrArTp\_00026 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrArTp\_00059 :** 

otherwise.

82 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Description* This parameter defines the maximal number of wait frames to be sent for a

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

succeeding CFs of a 1:1 segmented transmission in seconds. Valid values are 0, 100µs, 200µs .. 900µs, 1ms, 2ms .. 127ms. The value can be changed at runtime using the FrArTp\_ChangeParameter interface.

FrArTpStMin must be an integer multiple of the cycle length multiplied with the multiplexing factor, i.e. FrArTpStMin = n \* FrIfGdCycle \* m, where n is an integer ≥ 0 and m is the cycle multiplexor of those cycles where PDUs

Please note: Due to the scheduling strategies of FrArTp, FrArTpStMin can only be kept to a degree defined by the maximum temporal distance of the

succeeding CFs of a 1:n segmented transmission in seconds. Valid values are 0, 100µs, 200µs ... 900µs, 1ms, 2ms .. 127ms. The value can be changed at runtime using the FrArTp\_ChangeParameter interface. FrArTpStMinGrpSeg must be an integer multiple of the cycle length multiplied with the multiplexing factor, i.e. FrArTpStMinGrpSeg = n \* FrIfGdCycle \* m, where n is an integer ≥ 0 and m is the cycle multiplexor of

FrArTpStMinGrpSeg can only be kept to a degree defined by the maximum temporal distance of the PDUs of a PDU pool within one FlexRay cycle.

pending connection.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter defines the minimum amount of time between two

of the PDU pool are scheduled.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter defines the minimum amount of time between two

PDUs of a PDU pool within one FlexRay cycle.

*Post-build time* X VARIANT-POST-BUILD

those cycles where PDUs of the PDU pool are scheduled.

Please note: Due to the scheduling strategies of FrArTp,

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* FrArTpStMin *Parent Container* FrArTpChannel

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrArTp\_00060 :**  *Name* FrArTpStMinGrpSeg *Parent Container* FrArTpChannel

*Range* [0 .. 0.127]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrArTp\_00042 :** 

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* --

*Type* EcucIntegerParamDef

83 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

of a block or an FF-x (or SF-x) and sending out an FC or AF. It is obvious that FRARTP\_TIME\_BR + (FRARTP\_TIMEOUT\_AR \* FRARTP\_MAX\_AR) < FRARTP\_TIMEOUT\_BS must hold (because the

transmission duration on the bus has also to be considered).

*Post-build time* X VARIANT-POST-BUILD

consecutive CFs or between reception of an FC or AF and sending of the

This parameter is defined in ISO 15765-2. It is contained in the

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

turned on or off for this channel.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* With this switch Transmit Cancellation and Receive Cancellation can be

*Description* This parameter defines the time in seconds between receiving the last CF

configuration as a performance requirement.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* [0 .. 0.127]

*Scope / Dependency* scope: local

*Name* FrArTpTc *Parent Container* FrArTpChannel

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* FrArTpTimeBr *Parent Container* FrArTpChannel

*SWS Item* **ECUC\_FrArTp\_00043 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrArTp\_00044 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrArTp\_00046 :** 

next CF .

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

*Name* FrArTpTimeCs *Parent Container* FrArTpChannel

*Type* EcucFloatParamDef

84 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Description* This parameter defines the time in seconds between the sending of two

It is obvious that FRARTP\_TIME\_CS + (FRARTP\_TIMEOUT\_AS \* FRARTP\_MAX\_AS) < FRARTP\_TIMEOUT\_CR must hold (because the

transmission duration on the bus has also to be considered).

*Post-build time* X VARIANT-POST-BUILD

request of the Transport Layer to the FlexRay Interface and the

*Post-build time* X VARIANT-POST-BUILD

corresponding confirmation of the FlexRay Interface on the receiver side

request for the first PDU of the group used in the current connection of the

confirmation of the FlexRay Interface (when having sent the last PDU of

Transport Layer to the FlexRay Interface and the corresponding

group used in this connection) on the sender side (SF-x, FF-x, CF).

*Post-build time* X VARIANT-POST-BUILD

configuration as a performance requirement.

*Description* This parameter states the timeout in seconds between the PDU transmit

*Description* This parameter states the timeout in seconds between the PDU transmit

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrArTp\_00048 :** 

(for FC or AF).

*Name* FrArTpTimeoutAr *Parent Container* FrArTpChannel

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrArTp\_00049 :**  *Name* FrArTpTimeoutAs *Parent Container* FrArTpChannel

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrArTp\_00050 :**  *Name* FrArTpTimeoutBs *Parent Container* FrArTpChannel

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

the

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

This parameter is defined in ISO 15765-2. It is contained in the

85 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Description* This parameter defines the timeout in seconds for waiting for an FC or AF

on the sender side in a 1:1 connection.

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

ImplementationType: PduInfoType

A connection can only belong to one channel.

FlexRay TP connection.

All parameters within this section are present for each channel and read-only. They shall be placed outside the source code of the module in order to be modifiable by a

**configuration parameters**, they are contained in [\[13\]](#page-11-8) as performance requirements.

The two parameters, FrArTpTimeBr and FrArTpTimeCs, are **not software** 

FF-x (in case of retry) after receiving the last CF or after sending an FC or

This container contains the configuration (parameters) of one

*Description* This parameter defines the timeout value in seconds for waiting for a CF or

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

AF on the receiver side.

FrArTpPdu 1..\* Container to hold the PDU parameters.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Included Containers* 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrArTp\_00051 :** 

*Name* FrArTpTimeoutCr *Parent Container* FrArTpChannel

*Type* EcucFloatParamDef

*Container Name Multiplicity Scope / Dependency* 

flashing process without re-flashing the code itself.

**Performance Requirements according to [\[13\]](#page-11-8)**

*SWS Item* **ECUC\_FrArTp\_00029 :** 

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

FrArTpConnection 1..\*

They are just for information.

*Multiplicity* true

*Multiplicity Configuration* 

*Container Name* FrArTpPdu

<span id="page-85-0"></span>**10.2.4 FrArTpPdu**

*Post-Build Variant* 

*Description* 

*Class* 

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

86 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Pre-compile time* X VARIANT-PRE-COMPILE

Container to hold the PDU parameters.

ImplementationType: PduInfoType

*Link time* --

*Post-build time* X VARIANT-POST-BUILD

*Configuration Parameters* 

*Parent Container* FrArTpPdu

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_FrArTp\_00030 :**  *Name* FrArTpPduDirection

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_FrArTp\_00035 :** 

*Name* FrArTpPduId *Parent Container* FrArTpPdu

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* -- *Multiplicity* 1

*Post-Build Variant Value* true

*No Included Containers* 

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Name* FrArTpPduRef *Parent Container* FrArTpPdu

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_FrArTp\_00036 :** 

*Description* This parameter defines the direction of the PDU.

*Range* FRARTP\_RX Received PDU

*Link time* --

FRARTP\_TX Transmitted PDU

*Description* This is the identifier of the FlexRay Interface PDUs (Fr N-PDU, Fr L-SDU)

ImplementationType: PduIdType

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

FrArTp\_TxConfirmation or FrArTp\_TriggerTransmit.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

in which the Transport Layer Frames of this channel should be transmitted. For FrArTpPduDirection == FRARTP\_RX, this parameter specifies the ID

FrArTpPduDirection == FRARTP\_TX this ID is used by FrIf when calling

that is used by FrIf when calling FrArTp\_RxIndication, while for

87 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Post-build time* X VARIANT-POST-BUILD

This container contains the configuration (parameters) of one FlexRay TP

has prioritized access. It must be ensured that the number of prioritized PDUs of all connections is smaller than the total number of TxNPdus in the

A connection can only belong to one channel.

*Description* This parameter defines the number of TxNPdus to which this connection

*Link time* --

associated PDU pool.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter defines the Local Address for the respective connection.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

When the local instance is the sender, this is the Source Address within

When the local instance is the receiver, this is the Target Address within

Note that in case of 1 byte addressing only the values from 0x0000 -

If this parameter is not configured, all related Rx N-SDUs must be configured to use the meta data item TARGET\_ADDRESS\_16, and all related Tx-N-SDUs must be configured to use the meta data item

<span id="page-87-0"></span>**10.2.5 FrArTpConnection**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* FrArTpLa

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 65535

*SWS Item* **ECUC\_FrArTp\_00018 :** 

the TP frame.

the TP frame.

0x00FF are valid.

SOURCE\_ADDRESS\_16.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Parent Container* FrArTpConnection

*Type* EcucIntegerParamDef

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* 0

*Description* 

*Class* 

*Post-Build Variant* 

*SWS Item* **ECUC\_FrArTp\_00010 :**  *Container Name* FrArTpConnection

*SWS Item* **ECUC\_FrArTp\_00058 :**  *Name* FrArTpConPrioPdus *Parent Container* FrArTpConnection

*Type* EcucIntegerParamDef

connection.

88 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

Of course, if the channel to which the connection is configured has retry or acknowledgement enabled, no retry or acknowledgement will occur in case

When the local instance is the sender, this is the Target Address within the

When the local instance is the receiver, this is the Source Address within

Note that in case of 1 byte addressing only the values from 0x0000 -

If this parameter is not configured, all related Rx N-SDUs must be configured to use the meta data item SOURCE\_ADDRESS\_16, and all related Tx-N-SDUs must be configured to use the meta data item

*Post-build time* X VARIANT-POST-BUILD

items of type SOURCE\_ADDRESS\_16 and

items of type SOURCE\_ADDRESS\_16 and

Describes the Rx N-SDU. This N-SDU can produce meta data

Describes the Tx N-SDU. This N-SDU can consume meta data

*Link time* --

('true') connection.

*Scope / Dependency* scope: local

*Name* FrArTpMultRec *Parent Container* FrArTpConnection

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* FrArTpRa

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* true

*Included Containers* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

FrArTpRxSdu 0..1

FrArTpTxSdu 0..1

*SWS Item* **ECUC\_FrArTp\_00027 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrArTp\_00037 :** 

TP frame.

the TP frame.

0x00FF are valid.

TARGET\_ADDRESS\_16.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Parent Container* FrArTpConnection

*Type* EcucIntegerParamDef

*Container Name Multiplicity Scope / Dependency* 

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Description* This parameter defines, whether this connection is an 1:1 ('false') or an 1:n

*Description* This parameter defines the Remote Address for the respective connection.

the connection is an 1:n connection.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

89 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

TARGET\_ADDRESS\_16.

TARGET\_ADDRESS\_16.

All parameters within this section are present for each connection and read-only. They shall be placed outside the source code of the module in order to be modifiable

*Description* Describes the Tx N-SDU. This N-SDU can consume meta data items of

*Description* This is a unique identifier for a received or a to be transmitted message.

*Link time* --

ImplementationType: PduIdType

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

type SOURCE\_ADDRESS\_16 and TARGET\_ADDRESS\_16.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

With this (and by means of e.g. a lookup table) the PDU Router can route the message appropriately without dealing with the particularities of the Transport Layer. This parameter can also be seen as the identifier of a

by a flashing process without re-flashing the code itself.

*SWS Item* **ECUC\_FrArTp\_00055 :** 

*SWS Item* **ECUC\_FrArTp\_00041 :** 

connection.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a PDU in the global PDU structure.

*Name* FrArTpSduTxId *Parent Container* FrArTpTxSdu

*Container Name* FrArTpTxSdu

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

<span id="page-89-1"></span>**10.2.7 FrArTpRxSdu**

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Container Name* FrArTpRxSdu

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Name* FrArTpTxSduRef *Parent Container* FrArTpTxSdu

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_FrArTp\_00038 :** 

*SWS Item* **ECUC\_FrArTp\_00052 :** 

<span id="page-89-0"></span>**10.2.6 FrArTpTxSdu**

*Post-Build Variant* 

*Class* 

90 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Description* Describes the Rx N-SDU. This N-SDU can produce meta data items of

*Post-build time* X VARIANT-POST-BUILD

type SOURCE\_ADDRESS\_16 and TARGET\_ADDRESS\_16.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Link time* --

ImplementationType: PduIdType

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

the AUTOSAR FrArTp module.

*Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a PDU in the global PDU structure.

*Description* This is a unique identifier for a received message. This Id is used in the CancelReceive and ChangeParameter API call.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*SWS Item* **ECUC\_FrArTp\_00040 :** 

*Name* FrArTpSduRxId *Parent Container* FrArTpRxSdu

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters*

*Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-90-0"></span>**10.2.8 FrArTpMultipleConfig**

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_FrArTp\_00039 :** 

*Name* FrArTpRxSduRef *Parent Container* FrArTpRxSdu

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_FrArTp\_00028 :**  *Container Name* FrArTpMultipleConfig

*Container Name Multiplicity Scope / Dependency* 

91 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Description* This container contains the configuration parameters and sub containers of

FrArTpChannel 1..\* This container contains the configuration (parameters) of one FlexRay TP channel.

For details, refer to the section 10.3 "Published Information" in *SWS\_BSWGeneral.*

**[SWS\_FrArTp\_00169]** ⌈ [Table 5](#page-91-4) gives an overview when the time of each of these parameters start to run and when it is stopped. Note that if SF-x is mentioned it is

**[SWS\_FrArTp\_00170]** ⌈ For 1:n connections only the parameters FrArTpTimeoutAs, FrArTpTimeCs (only CF) and FrArTpTimeoutCr (only CF) hold, since no flow control

> group used by the current connection)

FrArTpTimeoutAr *FrIf\_Transmit* (FC or AF) *FrArTp\_TxConfirmation* 

FF-x or last CF of a block), *FrArTp\_RxIndication* (FC or AF, both in case of FR\_FS = WAIT)

CF of a block or SF-x), *FrArTp\_TxConfirmation (FC or AF, both in case of FR\_FS = WAIT)*

*FrArTp\_TxConfirmation* (FC or AF)

*FrArTp\_RxIndication* (FC or AF (not after the last one))

**Table 5: Start and Stop of the different timeouts and times**

**[SWS\_FrArTp\_00171]** ⌈ To achieve ISO 15765-2 compliance within a channel/connection, there are restrictions for some parameters. Those marked with a

<span id="page-91-3"></span>**10.4.2 How to get an ISO 15765-2 compliant Channel / Connection**

"\*" are only relevant, if the features are compiled in (see section [10.2\)](#page-73-2).⌋ ()

*Timing Parameter Start Stop*

meant in the case acknowledgement is configured (the same for AF).⌋ ()

<span id="page-91-0"></span>**10.3 Published Information**

<span id="page-91-1"></span>**10.4 Important Issues on Configuration**

<span id="page-91-2"></span>**10.4.1 Start and Stop of the Timing Parameters**

or acknowledgement is allowed in that case.⌋ ()

FrArTpTimeoutAs *FrIf\_Transmit* (first PDU of the

FrArTpTimeoutBs *FrArTp\_TxConfirmation* (SF-x,

FrArTpTimeBr *FrArTp\_RxIndication* (FF-x, last

FrArTpTimeoutCr *FrArTp\_RxIndication* (CF),

<span id="page-91-4"></span>FrArTpTimeCs *FrArTp\_TxConfirmation* (CF),

These and those are explained in the table below:

FrArTpGrpSeg (\*) false

FrArTpAckType (\*) 'FRARTP\_NO'

92 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

*Parameter Allowed values*

AUTOSAR CP Release 4.3.1

*FrArTp\_TxConfirmation* (for the last PDU of the group used by the current connection)

(FC or AF)

*FrArTp\_RxIndication* (FC or AF)

*FrIf\_Transmit* (FC or AF)

*FrArTp\_RxIndication* (CF or SFx, FF-x (the latter two in case of retry))

*FrIf\_Transmit* (CF)

FrArTpLm == FRARTP\_ISO6], 10 [FrArTpAdrType == FRARTP\_OB,

FrArTpLm == FRARTP\_ISO],

FrArTpLm == FRARTP\_ISO]

11 [FrArTpAdrType == FRARTP\_TB, FrArTpLm == FRARTP\_ISO6], 12 [FrArTpAdrType == FRARTP\_TB,

FrArTpTc (\*) false

All not mentioned parameters can have arbitrary values.

specific and channel specific configuration parameters:⌋ ()

<span id="page-92-0"></span>**10.4.3 Dependencies among the Parameters**

channels with retry being activated.

FrArTpMaxAr) + V<sup>S</sup> < FrArTpTimeoutBs⌋ ()

FrArTpMaxAs)+ V<sup>E</sup> < FrArTpTimeoutCr⌋ ()

The following Constraints shall hold for the Timing parameters:

for 1:n connections.

<span id="page-92-1"></span>**10.4.4 Timing Constraints**

frame in the sender TP.

FrArTpLm (\*) 'FRARTP\_ISO', 'FRARTP\_ISO6' N-PDU length 9 [FrArTpAdrType == FRARTP\_OB,

**Table 6: Parameter Setting for ISO 15765-2 compliance**

**[SWS\_FrArTp\_00172]** ⌈ There are several dependencies among the connection

 If FrArTpMultRec sets the connection to be a 1:1 connection, then the value of FrArTpGrpSeg does not play a role for this connection since it is only relevant

 If FrArTpMultRec sets the connection to be a 1:n connection, then the values of FrArTpAckType, FrArTpMaxBs, and FrArTpMaxRn do not play a role for

 If FrArTpMultRec sets the connection to be a 1:n connection or FrArTpAckType does not activate retry (FRARTP\_NO, FRARTP\_ACK\_WITHOUT\_RT) then the value of FrArTpMaxBs does not play a role for this connections since it is only relevant in 1:1 connections within

**[SWS\_FrArTp\_00242]** ⌈ V<sup>E</sup> + FrArTpTimeBr + (FrArTpTimeoutAr \*

**[SWS\_FrArTp\_00243]** ⌈ V<sup>s</sup> + FrArTpTimeCs + (FrArTpTimeoutAs \*

Where V<sup>E</sup> is the time from starting the BS timer until recognition of the frame in the receiver TP and V<sup>S</sup> is the time from starting the CR timer until recognition of the

this connection, since they are only relevant for 1:1 connections.

93 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

<span id="page-92-2"></span>**10.4.5 Configuration Requirements on the FlexRay AUTOSAR Transport Layer**

**[SWS\_FrArTp\_00180]** ⌈ It has to be assured, that FrArTpStMin < FrArTpTimeoutCr since

**[SWS\_FrArTp\_00181]** ⌈ The configuration of a connection and a channel shall be, of course, the same at the sender and the receiver side. Only the values of FrArTpLa and

**[SWS\_FrArTp\_00275]** ⌈ If a channel references one PDU of a certain direction (received or transmitted) that is also referenced by another channel, both channels must reference exactly the same set of PDUs for this direction. This restriction

**[SWS\_FrArTp\_00276]** ⌈ All PDUs of a PDU pool must have the same size, and all

**[SWS\_FrArTp\_00277]** ⌈ In the set of connections that are associated with a PDU pool, no two connections have the same address information, not even with reversed

**[SWS\_FrArTp\_00278]** ⌈ The number of prioritized PDUs of all connections associated with a PDU pool must be less than the number of PDUs in the pool; otherwise, a set of active prioritized connections can lead to timeout in other

**[SWS\_FrArTp\_00174]** ⌈ If more than one N-PDU is used for one N-SDU within a connection, the FrIf shall guarantee, that the N-PDUs (L-SDUs) are scheduled (sent over the bus) in the same order the FlexRay AUTOSAR Transport Layer uses them, i.e. in ascending order regarding the N-PDU IDs used in the FlexRay AUTOSAR Transport Layer. To simplify configuration, all PDUs of a pool shall be arranged such that they are always received in the same order in which they have been transmitted,

**[SWS\_FrArTp\_00175]** ⌈ For every FrArTp L-SDU the PDU-Update/Valid Information

This is necessary to avoid Rx-Indication at the FrArTp for in the current transfer not

**[SWS\_FrArTp\_00182]** ⌈ For the last PDU (in temporal order) of each PDU pool, a

used N-PDUs or if e.g. in every 2nd FlexRay bus cycle an N-PDU is scheduled.

channels that reference these PDUs must have the same addressing type.⌋ ()

<span id="page-93-0"></span>**10.4.6 Configuration Requirements on the FlexRay Interface**

independent of the current cycle in the FlexRay communication round.⌋ ()

of the FrIf shall be activated unless this is the only PDU in a frame.⌋ ()

TxConfirmation shall be configured.⌋ ()

This is necessary to avoid CFs coming out of order in a segmented transfer.

there will always be a timeout of the latter one otherwise.⌋ (SRS\_BSW\_00159)

FrArTpRa are swapped.⌋ (SRS\_BSW\_00159)

addresses.⌋ ()

connections.⌋ ()

ensures the pool semantics of referenced PDUs.⌋ ()

94 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -

<span id="page-94-0"></span>**11 Not applicable requirements**

**[SWS\_FrArTp\_00999]** ⌈ These requirements are not applicable to this specification.⌋ (BSW00161, BSW00162, BSW00172, SRS\_BSW\_00301,

SRS\_BSW\_00302, SRS\_BSW\_00307, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00326, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00339, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00344, SRS\_BSW\_00347, SRS\_BSW\_00348, SRS\_BSW\_00375, SRS\_BSW\_00395, SRS\_BSW\_00400, SRS\_BSW\_00405, SRS\_BSW\_00409, SRS\_BSW\_00412, SRS\_BSW\_00415, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428,

SRS\_BSW\_00429, BSW00431, SRS\_BSW\_00433, BSW00434, SRS\_BSW\_00005, SRS\_BSW\_00010, SRS\_BSW\_00164, SRS\_BSW\_00168, and SRS\_BSW\_00170)

95 of 95 Document ID 601: AUTOSAR\_SWS\_FlexRayARTransportLayer - AUTOSAR confidential -