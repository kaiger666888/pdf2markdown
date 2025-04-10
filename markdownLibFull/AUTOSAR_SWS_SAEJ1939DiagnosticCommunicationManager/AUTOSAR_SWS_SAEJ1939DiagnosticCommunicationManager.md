Changed header file structure

Fixed "SPN support type" bit value

application data elements used for

Separate buffer for DM35

Fixed API towards DEM

Fixed instance reference to

Clarifications, Corrections and

DM1 max number of DTC to be set

 Support of DM53, DM54, and DM55 Extend J1939DcmBusType with

 DM01 handling on multiple networks DM19 updated negative response

J1939Dcm\_DemTriggerOnDTCStat

environmental checks Retry of failed transmissions Introduction of runtime errors

Optimization

to configurable

new enumerators

Clarifications

 Optimizations Editorial changes

Refinement of

 Smaller corrections Editorial changes

code

us

Communication Manager for

**Document Title** Specification of a Diagnostic

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 610 **Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

SAE J1939

**Document Change History**

1 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

Introduction of formal descriptions of

service interfaces

Revised DEM interface

messages

Initial Release

Editorial changes

Configuration of further DMx

**Document Change History**

**Date Release Changed by Change Description**

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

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

3 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

8.7.2 Implementation Data Types [....................................................................](#page-54-0) 55 8.7.3 Ports [.......................................................................................................](#page-55-0) 56

9 Sequence diagrams [.........................................................................................](#page-56-0) 57

10 Configuration specification [...............................................................................](#page-57-0) 58

10.1 [How to read this chapter.............................................................................](#page-57-1) 58 10.2 [Containers and configuration parameters...................................................](#page-57-2) 58 10.2.1 [J1939Dcm...............................................................................................](#page-59-0) 60 10.2.2 [J1939DcmConfigSet...............................................................................](#page-59-1) 60 10.2.3 [J1939DcmGeneral..................................................................................](#page-60-0) 61 10.2.4 J1939DcmChannel [.................................................................................](#page-64-0) 65 10.2.5 J1939DcmNode [......................................................................................](#page-66-0) 67 10.2.6 [J1939DcmDiagnosticMessageSupport...................................................](#page-70-0) 71 10.2.7 [J1939DcmRxPdu....................................................................................](#page-72-0) 73 10.2.8 J1939DcmTxPdu [....................................................................................](#page-73-0) 74 10.2.9 J1939DcmProcessingConditions [............................................................](#page-74-0) 75 10.2.10 J1939DcmModeCondition [.................................................................](#page-75-0) 76 10.2.11 [J1939DcmSwcSRDataElementValue................................................](#page-77-0) 78 10.2.12 [J1939DcmSwcSRDataElementArray.................................................](#page-77-1) 78 10.2.13 [J1939DcmSwcSRDataElementArrayElement](#page-78-0) ................................... 79 10.2.14 [J1939DcmSwcSRDataElementPrimitive](#page-78-1) ........................................... 79 10.2.15 J1939DcmModeRule [.........................................................................](#page-79-0) 80 10.2.16 [J1939DcmDspExternalSRDataElementClass](#page-81-0) ................................... 82 10.2.17 J1939DcmDataElementInstance [.......................................................](#page-81-1) 82 10.2.18 [J1939DcmSubElementInDataElementInstance.................................](#page-82-0) 83 10.2.19 [J1939DcmSubElementInImplDataElementInstance](#page-82-1) .......................... 83 10.3 [Published Information.................................................................................](#page-83-0) 84

6 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Introduction and functional overview**

**1.1 Diagnostics according to SAE J1939**

the driver status of the vehicle using different lamp status.

This specification specifies the functionality, API and the configuration of the

SAE J1939-73 defines the message structures and behavior of so-called 'Diagnostic messages' (DMs) which are used for diagnostic communication in J1939 networks.

Beside the communication when the vehicle is being repaired, it is also used during vehicle operation to report immediate diagnostic information into the vehicle like periodically broadcasting active DTCs to the instrument cluster to communicate to

<span id="page-6-1"></span>AUTOSAR Basic Software module J1939 Diagnostic Communication Manager.

7 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

DEM Diagnostic Event Manager

SPN Suspect Parameter Number

DET Default Error Tracer DM Diagnostic messages PGN Parameter Group Number

ACKM Acknowledgement Message, J1939 PGN 0E800<sup>16</sup>

SAE Society of Automotive Engineers (in charge of J1939 specification)

*Abbreviation / Acronym:*

8 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

<span id="page-8-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[5] Requirements on Diagnostic AUTOSAR\_SRS\_Diagnostic.pdf

AUTOSAR\_TPS\_SystemTemplate.pdf

[9] Specification of PDU Router AUTOSAR\_SWS\_PDURouter.pdf

[10] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[13] Specification of BSW Scheduler AUTOSAR\_SWS\_BSWScheduler.pdf

[14] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[15] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

[7] System Template

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

<span id="page-8-2"></span>[4] General Specification for Basic Software Modules

[6] Specification of Communication Stack Types AUTOSAR\_SWS\_CommunicationStackTypes.pdf

[8] Specification of Diagnostic Event Manager AUTOSAR\_SWS\_DiagnosticEventManager.pdf

[11] Specification of a Request Manager for SAE J1939

<span id="page-8-3"></span>[12] Specification of Network Management for SAE J1939 AUTOSAR\_SWS\_SAEJ1939NetworkManagement.pdf

AUTOSAR\_SWS\_SAEJ1939RequestManager.pdf

<span id="page-8-1"></span>**3.1 Input documents** 

9 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

<span id="page-9-2"></span>[16] General Specification of Basic Software Modules

<span id="page-9-1"></span>[17] J1939-73 FEB2010, Application Layer – Diagnostics

BSW General), which is also valid for SAE J1939 Transport Layer.

required specification for SAE J1939 Diagnostic Communication Manager.

AUTOSAR provides a General Specification on Basic Software modules [\[16\]](#page-9-2) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-9-0"></span>AUTOSAR\_SWS\_BSWGeneral.pdf

**3.3 Related specification**

**3.2 Related standards and norms**

10 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

<span id="page-10-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

The J1939 Diagnostic Communication Manager implements only a subset of 'Diagnostic messages' as defined in [Table 1: Supported DMx messages.](#page-16-2)

NACK is not provided for received DMx messages that are not supported or not

J1939 is developed by the SAE as a standard for heavy duty on-highway, farming, and construction vehicles. It is not applicable to passenger cars or light trucks. The J1939 Diagnostic Communication Manager will only be used in heavy duty onhighway vehicles, because other domains are currently excluded by AUTOSAR.

The DM13 does not support "Suspend Signal" "Suspend Duration".

<span id="page-10-2"></span>configured. This restriction mainly affects handling of DM07 and DM13.

<span id="page-10-1"></span>**4.1 Limitations**

11 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Dependencies to other modules**

Tracer (DET).

The J1939 Diagnostic Communication Manager (J1939Dcm) has interfaces towards the PDU Router (PduR, upper and lower), the J1939 Request Management module (J1939Rm), the Diagnostic Event Manager module (DEM) and the Default Error

12 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

Det\_ReportError

«generic\_interface» Transmit

«generic\_interface» CancelTransmit

Dem\_J1939DcmClearDTC

Dem\_J1939DcmGetNextDTCwithLampStatus

Dem\_J1939DcmFirstDTCwithLampStatus

Dem\_J1939DcmGetNextFilteredDTC

Dem\_J1939DcmGetNextFilteredRatio

Dem\_J1939DcmGetNextFreezeFrame

Dem\_J1939DcmGetNextSPNInFreezeFrame

Dem\_J1939DcmGetNumberOfFilteredDTC

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

Dem\_J1939DcmReadDiagnosticReadiness1

«generic\_interface» CancelReceive

J1939Rm\_SendAck

Dem\_J1939DcmReadDiagnosticReadiness2

Dem\_J1939DcmReadDiagnosticReadiness3

Dem\_J1939DcmSetDTCFilter

Dem\_J1939DcmSetFreezeFrameFilter

Dem\_J1939DcmSetRatioFilter

BswM\_J1939DcmBroadcastStatus

Det\_ReportRuntimeError

«module» J1939Dcm

«realize» «optional»

J1939Dcm\_Types

«generic\_interface» TpTxConfirmation

«generic\_interface» TpRxIndication

«generic\_interface» StartOfReception

J1939Dcm\_DeInit

J1939Dcm\_Init

«generic\_interface» RequestIndication

«generic\_interface» RxIndication

«generic\_interface» TxConfirmation

«generic\_interface» CopyTxData

«generic\_interface» CopyRxData

J1939Dcm\_GetVersionInfo

J1939Dcm\_MainFunction

J1939Dcm\_SetState

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

13 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

«mandatory»

**Figure 1: Module dependencies of the J1939Dcm module**

<span id="page-13-0"></span>interfaces are provided via generated header files.

<span id="page-13-1"></span>**5.1 File structure**

<span id="page-13-2"></span>[\[4\].](#page-8-2)

[\[4\].](#page-8-2)

**5.1.1 Code file structure**

**5.1.2 Header file structure**

The J1939 Diagnostic Communication Manager just includes header files of the PDU Router, the J1939 Request Manager, the DEM, the Default Error Tracer. The other

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

For details, refer to the section 5.1.7 "Header file structure" of the SWS BSW General

14 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

SWS\_J1939Dcm\_00048, SWS\_J1939Dcm\_00049, SWS\_J1939Dcm\_00177, SWS\_J1939Dcm\_00178, SWS\_J1939Dcm\_00179, SWS\_J1939Dcm\_00180, SWS\_J1939Dcm\_00181, SWS\_J1939Dcm\_00182, SWS\_J1939Dcm\_00183, SWS\_J1939Dcm\_00184

SWS\_J1939Dcm\_00197

<span id="page-14-0"></span>**6 Requirements traceability**

shall support DTCs according to SAE

SAE J1939 DMmessages

SRS\_Diag\_04112 The DEM module

SRS\_Diag\_04113 Support a set of

J1939

**Requirement Description Satisfied by**

15 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

**Description**

This chapter defines the behavior of the J1939 Diagnostic Communication Manager. The API of the module is defined in chapter [8,](#page-39-0) while the configuration is defined in

The J1939 Diagnostic Communication Manager is responsible to process the diagnostic request messages and the sending of the appropriate response ACKM

<span id="page-15-0"></span>**7 Functional specification**

<span id="page-15-2"></span>**7.1.1 Supported diagnostic messages**

The following table defines the supported DMx messages.

**Transmitted**

DM01 FECA Var. - Cyclic 1s Active Diagnostic Trouble Codes

DM06 FECF Var. - On Request Emission Related Pending DTCs

DM12 FED4 Var. - On Request Emissions Related Active DTCs

DM04 FECD Var. - On Request Freeze Frame Parameters

DM05 FECE 8 - On Request Diagnostic Readiness 1

DM13 DF00 8 **X** - Stop Start Broadcast

DM19 D300 Var. - On Request Calibration Information

DM21 C100 8 - On Request Diagnostic Readiness 2

DM25 FDB7 Var. - On Request Expanded Freeze Frame

DM24 FDB6 8 - On Request SPN Support

DM02 FECB Var. - On Request Previously Active Diagnostic Trouble Codes

DM11 FED3 - - On Request Diagnostic Data Clear/Reset for Active DTCs

DM23 FDB5 Var. - On Request Previously Active Emission Related Faults

DM03 FECC - - On Request Diagnostic Data Clear/Reset for Previously Active DTCs

<span id="page-15-1"></span>chapter [10.](#page-57-0)

PGs.

**Name** **PGN (Hexadecimal)**

**Size Received**

**7.1 Overview**

16 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

DM20 C200 Var. - On Request Monitor Performance Ratio SAE J1939-73 Revised SEP2006

DM26 FDB8 Var. - On Request Diagnostic Readiness 3

DM31 A300 Var. - On Request DTC to Lamp Association

DM53 FCD1 Var. - On Request Active Service Only DTCs

DM54 FCD2 Var. - On Request Previously Active Service Only DTCs

DM55 FCD3 Var. - On Request Diagnostic Data Clear/Reset for All Service Only DTCs

**[SWS\_J1939Dcm\_00193]**⌈ DMx message with variable size are exchanged with the J1939Tp, using the TP API (PduR\_J1939DcmTransmit, J1939Dcm\_CopyTxData, J1939Dcm\_TpTxConfirmation for transmission and J1939Dcm\_StartOfReception, J1939Dcm\_CopyRxData, J1939Dcm\_TpRxIndication for reception). DMx message

This section contains description of auxiliary functionality of the J1939 Diagnostic

The J1939 Diagnostic Communication Manager is initialized via J1939Dcm\_Init, and de-initialized via J1939Dcm\_DeInit. Except for J1939Dcm\_GetVersionInfo and J1939Dcm\_Init, the API functions of the J1939 Diagnostic Communication Manager

**[SWS\_J1939Dcm\_00002]**⌈ A call to J1939Dcm\_Init initializes all internal variables and sets the J1939 Diagnostic Communication Manager to the initialized state.⌋ ()

**[SWS\_J1939Dcm\_00003]**⌈ A call to J1939Dcm\_DeInit sets the J1939 Diagnostic

[**SWS\_J1939Dcm\_00005**]⌈When J1939Dcm\_Init is called in initialized state, the J1939 Diagnostic Communication Manager shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code J1939DCM\_E\_REINIT if DET

may only be called when the module has been properly initialized.

Communication Manager back to the uninitialized state.⌋ ()

reporting is enabled (see J1939DcmDevErrorDetect).⌋ ()

with a fixed size of 8 bytes are exchanged with the CanIf, using the IF API (PduR\_J1939DcmTransmit, J1939Dcm\_TxConfirmation for transmission and

DM35 9F00 Var. - On Request Immediate Fault Status

<span id="page-16-2"></span>**Table 1: Supported DMx messages**

**7.2 Module Handling**

<span id="page-16-1"></span>Communication Manager.

**7.2.1 Initialization**

<span id="page-16-0"></span>J1939Dcm\_RxIndication for reception).⌋ ()

DM29 9E00 8 - On Request Regulated DTC Counts (Pending, Permanent, MIL-On, PMIL-On)

DM28 FD80 Var. - On Request Permanent DTCs

17 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

<span id="page-17-0"></span>**7.3 Message processing**

<span id="page-17-1"></span>**7.3.1 Reception of Requests**

[Table 1: Supported DMx messages\)](#page-16-2).

J1939DCM\_E\_INVALID\_PGN.⌋ ()

J1939Dcm\_MainFunction.⌋ ()

**[\[SWS\\_J1939Dcm\\_00091\]](#page-17-3)**.

current request. ⌋ ()

⌋ ()

J1939RM\_USER\_J1939DCM in J1939Rm. ⌋ ()

18 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

**[SWS\_J1939Dcm\_00008]**⌈ When J1939Dcm\_RequestIndication is called and any other diagnostic message (apart from DM01 and DM35) is currently processed, the J1939 Diagnostic Communication Manager shall call J1939Rm\_SendAck with

The J1939 Diagnostic Communication Manager receives most requests for the DMx PGs (DM01 to DM52) via J1939Dcm\_RequestIndication from the J1939 Request Manager. Exceptions are the command messages (marked in "received" column in

**[SWS\_J1939Dcm\_00006]**⌈ If the configuration parameter J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled, the function J1939Dcm\_RequestIndication shall check if the requestedPgn parameter address a configured DMx message (J1939DcmDiagnsoticMessageSupport and the corresponding PGN could be found in table 1 column "PGN (Hexadecimal)"). In case of an error, the function J1939Dcm\_RequestIndication shall return without any effect and shall report the error to the Default Error Tracer with the error code

<span id="page-17-4"></span>**[SWS\_J1939Dcm\_00007]**⌈ When J1939Dcm\_RequestIndication is called and the requested diagnostic message is supported (configured via DMx specific configuration switch in container *J1939DcmDiagnsoticMessageSupport*); the J1939 Diagnostic Communication Manager shall, except for DM01 and DM35 messages (see [7.7.1](#page-25-2) for DM01 and [7.7.20](#page-35-0) for DM35 handling), lock the common buffer (of **[\[SWS\\_J1939Dcm\\_00115\]](#page-17-2)**) and start to process it with next execution of

Note: a NACK by J1939Dcm\_RequestIndication will not be called because the J1939Rm will send the NACK for not supported DMx messages due to

<span id="page-17-2"></span>**[SWS\_J1939Dcm\_00115]**⌈ The J1939Dcm shall provide a buffer in size of *J1939DcmCommonBufferSize* for the common DMx message processing including a

**[SWS\_J1939DCM\_00173]** ⌈ If the newly received Diagnostic Message is not allowed in the current mode condition (according to the configuration parameter J1939DcmDiagnosticMessageModeRuleRef), the J19393Dcm shall ignore the

semaphore to lock the buffer to prevent a multiple usage of this buffer.

<span id="page-17-3"></span>**[SWS\_J1939Dcm\_00091]**⌈ The configured DMx messages in J1939Dcm shall

match the *J1939RmUserPGN* configured for *J1939RmUserType*

parameters 'ackCode' set to J1939RM\_ACK\_CANNOT\_RESPOND to send a

J1939 diagnostic do not require positive or negative acknowledgement after request

<span id="page-18-4"></span>**[SWS\_J1939Dcm\_00113]**⌈ When J1939Dcm\_RequestIndication is called with destination address (destAddress) is set to the global address (0xff), the J1939Dcm

**[SWS\_J1939Dcm\_00197]**⌈ When PduR\_J1939DcmTransmit returns anything but E\_OK, or when J1939Dcm\_TpTxConfirmation or J1939Dcm\_TxConfirmation reports E\_NOT\_OK, the J1939Dcm shall retry the failed transmission from the next main

**[SWS\_J1939Dcm\_00009]**⌈ For messages sent via TP (Size in [Table](#page-16-2) is variable), the transmission is terminated when J1939Dcm\_TpTxConfirmation is called after transmission of a requested message which has been accepted and processed according to **[\[SWS\\_J1939Dcm\\_00007\]](#page-17-4)**, the J1939 Diagnostic Communication

Manager shall then release the buffer of **[\[SWS\\_J1939Dcm\\_00115\]](#page-17-2)**.⌋ ()

<span id="page-18-2"></span>Manager shall then release the buffer of **[\[SWS\\_J1939Dcm\\_00115\]](#page-17-2)**.⌋ ()

**[SWS\_J1939Dcm\_00164]**⌈ For messages sent via IF (Size in [Table](#page-16-2) is 8), the transmission is terminated when J1939Dcm\_TxConfirmation is called after transmission of a requested message which has been accepted and processed according to **[\[SWS\\_J1939Dcm\\_00007\]](#page-17-4)**. The J1939 Diagnostic Communication

**[SWS\_J1939Dcm\_00194]**⌈ Meta data items of type CAN\_ID\_32 contain the source

**[SWS\_J1939Dcm\_00195]** ⌈ Meta data items of type CAN\_ID\_32 contain the

**[SWS\_J1939Dcm\_00196]**⌈ Meta data items of type CAN\_ID\_32 contain the priority in the bits 2-4 of the first (most significant) byte, where bit 0 is the least significant bit

negative acknowledgement (considering **[\[SWS\\_J1939Dcm\\_00113\]](#page-18-4)**).⌋ ()

<span id="page-18-0"></span>shall not call J1939Rm\_SendAck to send an acknowledgement. ⌋ ()

to the global address

**7.3.2 Failed message transmission**

<span id="page-18-1"></span>function. ⌋ (SRS\_Diag\_04113)

**7.3.3 Termination of message**

**7.3.4 Handling of Meta Data**

<span id="page-18-3"></span>of a byte.⌋ ()

address in the fourth (least significant) byte.⌋ ()

destination address in the third byte.⌋ ()

**7.4 Communication State Handling**

19 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

In general, diagnostics is only active and available when the ECU is online (see [\[12\]](#page-8-3) for details). The J1939 Diagnostic Communication Manager provides an API that is used by the BSW Mode Manager (BswM) to notify the J1939 communication state.

[**SWS\_J1939Dcm\_00125**]⌈During initialization via J1939Dcm\_Init, the J1939

[**SWS\_J1939Dcm\_00126**]⌈A call to J1939Dcm\_SetState sets the J1939 Diagnostic

[**SWS\_J1939Dcm\_00127**]⌈In the offline state, the J1939 Diagnostic Communication

Note: The J1939Rm does not forward mode any request message to J1939Dcm

The execution of a request can be limited depending on mode condition. This

**[SWS\_J1939DCM\_00168]** ⌈ The J1939DcmModeRule shall evaluate all referenced J1939DcmModeConditions and/or nested J1939DcmModeRules either by a logical AND in case J1939DcmLogicalOperator is set to J1939DCM\_AND or by a logical OR in case the J1939DcmLogicalOperator is set to J1939DCM\_OR. In case only a single J1939DcmModeCondition or J1939DcmModeRule is referenced the

**[SWS\_J1939Dcm\_CONSTR\_6201]** ⌈J1939DcmModeCondition shall have either a J1939DcmBswModeRef or a J1939DcmSwcModeRef or a

**[SWS\_J1939DCM\_00169]**⌈The J1939DcmSwcModeRef and J1939DcmBswModeRef of J1939DcmModeConditions shall evaluate if the referenced Mode-Declaration is set in case of J1939DcmConditionType is set to J1939DCM\_EQUALS or is not set in case of J1939DcmConditionType is set to

**[SWS\_J1939DCM\_00170]** ⌈ The J1939DcmSwcSRDataElementRef of J1939DcmModeCondition shall be evaluated if the referenced data element (by

• is equal to the value represented by the J1939DcmSwcSRDataElementValue in

• is unequal to the value represented by the J1939DcmSwcSRDataElementValue in

• is greater than the value represented by the J1939DcmSwcSRDataElementValue in

• is greater than or equal to the value represented by the J1939DcmSwcSRDataElementValue in case of J1939DcmConditionType is set to

• is less than the value represented by the J1939DcmSwcSRDataElementValue in

J1939DcmLogicalOperator shall not be present and therefore not be used. ⌋()

Diagnostic Communication Manager assumes the offline state.⌋()

Communication Manager to online or offline state.⌋()

Manager shall not progress any periodic messages.⌋()

<span id="page-19-0"></span>when it assumes J1939RM\_STATE\_OFFLINE.

**7.5 Mode dependent request execution**

enables the J1939Dcm to formalize environmental checks.

J1939DcmSwcSRDataElementRef as external reference. ⌋()

case of J1939DcmConditionType is set to J1939DCM\_EQUALS

case of J1939DcmConditionType is set to J1939DCM\_EQUALS\_NOT

case of J1939DcmConditionType is set to J1939DCM\_LESS\_THAN

case of J1939DcmConditionType is set to J1939DCM\_GREATER\_THAN

J1939DCM\_EQUALS\_NOT. ⌋()

J1939DcmExternalSRDataElementClass):

J1939DCM\_GREATER\_OR\_EQUAL

20 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

• is less than or equal to the value represented by the J1939DcmSwcSRDataElementValue in case of J1939DcmConditionType is set to

**[SWS\_J1939Dcm\_CONSTR\_6202]**⌈The values J1939DCM\_GREATER\_THAN, J1939DCM\_GREATER\_OR\_EQUAL, J1939DCM\_LESS\_OR\_EQUAL and J1939DCM\_LESS\_THAN shall not be used with a Mode reference

Note: The current mode of the referenced ModeDeclarationGroupPrototypes could be read by either the API SchM\_Mode (in case of J1939DcmBswModeRef) or by the

**[SWS\_J1939DCM\_00171]** ⌈ In case multiple J1939DcmModeConditions are referenced within a J1939DcmModeRule they shall be evaluated in order of the index

**[SWS\_J1939DCM\_00172]** ⌈ The J1939Dcm shall create for commonly used ModeDeclarationGroupPrototype of each J1939DcmSwcModeRef of J1939DcmModeConditions a required mode switch port referencing this ModeDeclarationGroupPrototype. The name pattern of this port prototype shall be J1939DcmModeUser\_<ModeDeclarationGroupPrototype>" in case the ModeDeclarationGroupPrototype short name is unique. Otherwise, the name pattern is implementation specific, except the required prefix "J1939DcmModeUser\_". ⌋()

Note: ModeDeclarationGroupPrototypes are not necessarily unique, wherefore the

Many diagnostic messages report DTC information from Diagnostic Event Manger. Most of these messages are structured identically, wherefore the same API

**[SWS\_J1939Dcm\_00133]**⌈ The J1939Dcm shall ensure that access to the DEM is

Note: This is implicitly achieved by locking the global buffer (see **[\[SWS\\_J1939Dcm\\_00007\]](#page-17-4)**) for all diagnostic messages apart from DM01, DM03, DM11, and DM35. Thus, the implementation must take care that DM01, DM03, DM11, and DM35 execution does not start while the global buffer is locked, and vice

strictly serialized, i.e. that only one DEM sequence is executed in parallel.⌋ ()

**DTCStatusFilter**

<span id="page-20-0"></span>exception is required to avoid name clashes in the J1939Dcm Service-SWC.

attributes of the EcucReferenceValues for J1939DcmArgumentRef. ⌋()

J1939DCM\_LESS\_OR\_EQUAL. ⌋()

(J1939DcmBswModeRef or J1939DcmSwcModeRef). ⌋()

API Rte\_Mode (in case of J1939DcmSwcModeRef).

**7.6 J1939Dcm – DEM interaction**

sequences are used.

**7.6.1 DTC status**

**Diagnostic message**

DM01 Active Diagnostic

<span id="page-20-1"></span>versa.

21 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

**Parameter DTCKind DTCOrigin**

PRIMARY\_MEMORY

Trouble Codes DEM\_J1939DTC\_ACTIVE DEM\_DTC\_KIND\_ALL\_DTCS DEM\_DTC\_ORIGIN\_

DEM\_DTC\_KIND\_EMISSION

DEM\_DTC\_KIND\_EMISSION

LY\_ACTIVE DEM\_DTC\_KIND\_ALL\_DTCS DEM\_DTC\_ORIGIN\_

PREVIOUSLY\_ACTIVE DEM\_DTC\_KIND\_ALL\_DTCS

SLY\_ACTIVE DEM\_DTC\_KIND\_ALL\_DTCS

\_ REL\_DTCS

\_ REL\_DTCS

\_ REL\_DTCS

\_ REL\_DTCS

DM02

DM06

node.⌋ ()

⌋ ()

J1939Dcm.

Previously Active Diagnostic Trouble

Emission Related

DM12 Emissions Related Active

Emission Related Faults

DM28 Permanent DTCs DEM\_J1939DTC\_

<span id="page-21-0"></span>**Table 2: Filter criteria for diagnostic messages**

message layout according to SAE J1939-73.

DM35 Immediate Fault Status DEM\_J1939DTC\_CURRENT

DEM\_J1939DTC\_

DEM\_J1939DTC\_ PREVIOUSLY\_ACTIVE

PERMANENT

Pending DTCs DEM\_J1939DTC\_PENDING DEM\_DTC\_KIND\_EMISSION

DTCs DEM\_J1939DTC\_ACTIVE DEM\_DTC\_KIND\_EMISSION

DTCs DEM\_J1939DTC\_ACTIVE DEM\_DTC\_KIND\_ALL\_DTCS

**[SWS\_J1939Dcm\_00010]**⌈ On start of DTC status sequence, the J1939 Diagnostic Communication Manager shall call the Dem\_J1939DcmSetDTCFilter with the parameters 'DTCStatusFilter' and 'DTCKind' defined by the DMx message that triggered the sequence, as well as the assigned 'DemClient' of the requested

**[SWS\_J1939Dcm\_00011]**⌈ In case the Dem\_J1939DcmSetRatioFilter, Dem\_J1939DcmSetDTCFilter or Dem\_J1939DcmSetFreezeFrameFilter returns E\_OK, the values in parameter 'LampStatus' shall be encoded into the response

The high byte is the Byte 1 in the response message. The low byte is the Byte 2 of

Note: The bit-structure of parameter 'LampStatus' is already structured according SAE J1939-73 by DEM module, wherefore no rearrangement is required by

**[SWS\_J1939Dcm\_00012]**⌈ In case the Dem\_J1939DcmSetRatioFilter, Dem\_J1939DcmSetDTCFilter or Dem\_J1939DcmSetFreezeFrameFilter returns E\_NOT\_OK, the J1939 Diagnostic Communication Manager shall call J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_NEGATIVE to send a negative acknowledgement (NACK) (considering

The J1939 Diagnostic Communication Manager shall continue the sequence by subsequent calling the Dem\_J1939DcmGetNextFilteredDTC, till the returned value is

The calls may be distributed over several calls of J1939Dcm\_MainFunction.

DEM\_J1939DTC\_PREVIOU

Codes

DM23 Previously Active

DM53 Active Service Only

the response message.

**[\[SWS\\_J1939Dcm\\_00113\]](#page-18-4)**).⌋ ()

'DEM\_NO\_SUCH\_ELEMENT'.

DM54 Previously Active Service Only DTCs

22 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

Manager for SAE J1939 AUTOSAR CP Release 4.4.0

> DEM\_DTC\_ORIGIN\_ PRIMARY\_MEMORY

> DEM\_DTC\_ORIGIN\_ PRIMARY\_MEMORY

> DEM\_DTC\_ORIGIN\_ PRIMARY\_MEMORY

> DEM\_DTC\_ORIGIN\_ PRIMARY\_MEMORY

> DEM\_DTC\_ORIGIN\_ PRIMARY\_MEMORY

> PRIMARY\_MEMORY

Origin definition from J1939DcmServiceOnl yDTCsMemoryDestin

Origin definition from J1939DcmServiceOnl yDTCsMemoryDestin

ationRef

ationRef

**[SWS\_J1939Dcm\_00014]**⌈ If the returned value is DEM\_FILTERED\_OK, the parameter 'J1939DTC' and 'OccurenceCounter' shall be copied to the response

**[SWS\_J1939Dcm\_00015]**⌈ The J1939 Diagnostic Communication Manager shall continue the sequence by subsequent calling the Dem\_J1939DcmGetNextFilteredDTC, except the maximum sequence counter threshold per MainFunction is reached (see *J1939DcmMaxDTCsPerMainFunction*) or the returned value is 'DEM\_PENDING'. In this case, the execution is postponed to

**[SWS\_J1939Dcm\_00016]**⌈ If the returned value is 'DEM\_NO\_SUCH\_ELEMENT' the J1939 Diagnostic Communication Manager shall call PduR\_J1939DcmTransmit with the PduId of the requested message and set the destination address (via MetaData) according to the source address of the request, or to 0xFF when the destination of the request was 0xFF, or to 0xFF (broadcast) for spontaneous DM1 messages.⌋ ()

Note: In case the same DTC needs to be reported from different nodes, each node

**[SWS\_J1939Dcm\_00017]**⌈ On start of FreezeFrame sequence, the J1939 Diagnostic Communication Manager shall call the Dem\_J1939DcmSetFreezeFrameFilter with the parameters 'FreezeFrameKind' defined by the DMx message that triggered the sequence, as well as the assigned

**[SWS\_J1939Dcm\_00018]**⌈ In case the Dem\_J1939DcmSetRatioFilter, Dem\_J1939DcmSetDTCFilter or Dem\_J1939DcmSetFreezeFrameFilter returns E\_NOT\_OK, the J1939 Diagnostic Communication Manager shall call J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_NEGATIVE to send a negative acknowledgement (NACK) (considering

**7.6.2.1 'FreezeFrameKind' is set to 'DEM\_J1939DCM\_FREEZEFRAME' or** 

**'DEM\_J1939DCM\_EXPANDED\_FREEZEFRAME'**

This FreezeFrameKind is used by DM04 and DM25

message defined by the DMx message that triggered the sequence.⌋ ()

the next J1939Dcm\_MainFunction call. ⌋ ()

<span id="page-22-0"></span>would require its own EventId.

'DemClient' of the requested 'node'.⌋ ()

**[\[SWS\\_J1939Dcm\\_00113\]](#page-18-4)**).⌋ ()

'DEM\_NO\_SUCH\_ELEMENT'.

**7.6.2 FreezeFrame**

23 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

The calls may spread over several calls of J1939Dcm\_MainFunction. ⌋ ()

**[SWS\_J1939Dcm\_00201]**⌈ In case the Dem\_J1939DcmSetRatioFilter, Dem\_J1939DcmSetDTCFilter or Dem\_J1939DcmSetFreezeFrameFilter returns E\_OK and the 'FreezeFrameKind' is set to 'DEM\_J1939DCM\_FREEZEFRAME' or 'DEM\_J1939DCM\_EXPANDED\_FREEZEFRAME', the J1939 Diagnostic Communication Manager shall continue the sequence by subsequent calling the Dem\_J1939DcmGetNextFreezeFrame, till the returned value is

**[SWS\_J1939Dcm\_00020]**⌈ If the returned value is DEM\_FILTERED\_OK and the 'FreezeFrameKind' is set to 'DEM\_J1939DCM\_FREEZEFRAME' or 'DEM\_J1939DCM\_EXPANDED\_FREEZEFRAME', the parameter 'BufSize', 'DestBuffer, 'J1939DTC' and 'OccurenceCounter' shall be encoded into the response

**[SWS\_J1939Dcm\_00021]**⌈ The J1939 Diagnostic Communication Manager shall continue the sequence by subsequent calling the Dem\_J1939DcmGetNextFreezeFrame, except the maximum sequence counter threshold per MainFunction is reached (see *J1939DcmMaxFreezeFramesPerMainFunction*) or the returned value is

**[SWS\_J1939Dcm\_00022]**⌈ If the returned value is 'DEM\_NO\_SUCH\_ELEMENT' and the 'FreezeFrameKind' is set to 'DEM\_J1939DCM\_FREEZEFRAME' or 'DEM\_J1939DCM\_EXPANDED\_FREEZEFRAME' the J1939 Diagnostic Communication Manager shall trigger PduR\_J1939DcmTransmit with the PduId of the requested message and set the destination address (via MetaData) according to the source address of the request, or to 0xFF when the destination of the request

**'DEM\_J1939DCM\_SPNS\_IN\_EXPANDED\_FREEZEFRAME'**

The calls may spread over several calls of J1939Dcm\_MainFunction.⌋ ()

**[SWS\_J1939Dcm\_00202]**⌈ In case the Dem\_J1939DcmSetRatioFilter, Dem\_J1939DcmSetDTCFilter or Dem\_J1939DcmSetFreezeFrameFilter returns E\_OK and the 'FreezeFrameKind' is set to 'DEM\_J1939DCM\_SPNS\_IN\_EXPANDED\_FREEZEFRAME', the J1939 Diagnostic Communication Manager shall continue the sequence by subsequent calling the Dem\_J1939DcmGetNextSPNInFreezeFrame, till the returned value is

<span id="page-23-0"></span>**[SWS\_J1939Dcm\_00094]**⌈ If the returned value is DEM\_FILTERED\_OK and the 'FreezeFrameKind' is set to 'DEM\_J1939DCM\_SPNS\_IN\_EXPANDED\_FREEZEFRAME', the parameter 'SPNSupported' and 'SPNDataLength' shall be encoded into the response message layout according to SAE J1939-73 and the bit 1 'Supported in Expanded Freeze

**[SWS\_J1939Dcm\_00095]**⌈ In addition to **[\[SWS\\_J1939Dcm\\_00094\]](#page-23-0)** the bit 2 'Supported in Data Stream' in 'SPN support type' shall be set to 0 in case the SPN is also contained in the list of configuration parameters J1939DcmSPNsInDataStream.

message layout according to SAE J1939-73.⌋ ()

'DEM\_PENDING'.⌋ ()

was 0xFF.⌋ ()

⌋ ()

**7.6.2.2 'FreezeFrameKind' is set to** 

This FreezeFrameKind is used by DM24

Frame' in 'SPN support type' shall be set to 0.⌋ ()

'DEM\_NO\_SUCH\_ELEMENT'.

24 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

**[SWS\_J1939Dcm\_00096]**⌈ If the returned value is 'DEM\_NO\_SUCH\_ELEMENT' and the 'FreezeFrameKind' is set to

'DEM\_J1939DCM\_SPNS\_IN\_EXPANDED\_FREEZEFRAME' the J1939 Diagnostic Communication Manager shall add to the response message all SPNs which are only supported in J1939DcmSPNsInDataStream and not in the ExpandedFreezFrame

The bit 2 'Supported in Data Stream' in 'SPN support type' shall be set to 0 and the

Afterwards PduR\_J1939DcmTransmit shall be triggered with the PduId of the requested message and set the destination address (via MetaData) according to the source address of the request, or to 0xFF when the destination of the request was

**[SWS\_J1939Dcm\_00165]**⌈ If the returned value is DEM\_BUFFER\_TOO\_SMALL, the J1939Dcm shall report this error to the Default Error Tracer with the error code J1939DCM\_E\_BUFFER\_TOO\_SMALL, and shall call J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_NEGATIVE to send a negative

**[SWS\_J1939Dcm\_00023]**⌈ On start of Ratio sequence, the J1939 Diagnostic Communication Manager shall call the Dem\_J1939DcmSetRatioFilter with the

**[SWS\_J1939Dcm\_00024]**⌈ In case the Dem\_J1939DcmSetRatioFilter, Dem\_J1939DcmSetDTCFilter or Dem\_J1939DcmSetFreezeFrameFilter returns E\_OK, the values in parameter 'Ignition\_Cycle\_Counter' and 'OBD\_Monitoring\_Conditions\_Encountered' shall be encoded into the response

**[SWS\_J1939Dcm\_00025]**⌈ In case the Dem\_J1939DcmSetRatioFilter, Dem\_J1939DcmSetDTCFilter or Dem\_J1939DcmSetFreezeFrameFilter returns E\_NOT\_OK, the J1939 Diagnostic Communication Manager shall call J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_NEGATIVE to send a negative acknowledgement (NACK) (considering

**[SWS\_J1939Dcm\_00203]**⌈ The J1939 Diagnostic Communication Manager shall continue the sequence by subsequent calling the Dem\_J1939DcmGetNextFilteredRatio, till the returned value is

**[SWS\_J1939Dcm\_00027]**⌈ If the returned value is DEM\_FILTERED\_OK, the parameter 'SPN', 'Numerator' and 'Denumerator' shall be copied to the response

The calls may spread over several calls of J1939Dcm\_MainFunction.⌋ ()

message defined by the DMx message that triggered the sequence. ⌋ ()

<span id="page-24-0"></span>acknowledgement (NACK) (considering **[\[SWS\\_J1939Dcm\\_00113\]](#page-18-4)**). ⌋ ()

(returned by **[\[SWS\\_J1939Dcm\\_00094\]](#page-23-0)**).

assigned 'DemClient' of the requested 'node'.⌋ ()

message layout according to SAE J1939-73.⌋ ()

**[\[SWS\\_J1939Dcm\\_00113\]](#page-18-4)**).⌋ ()

'DEM\_NO\_SUCH\_ELEMENT'.

'SPN Data Length' shall be set to 0x00.

0xFF.⌋ ()

**7.6.3 Ratio**

25 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

**[SWS\_J1939Dcm\_00028]**⌈ The J1939 Diagnostic Communication Manager shall continue the sequence by subsequent calling the Dem\_J1939DcmGetNextFilteredRatio, except the maximum sequence counter

threshold per MainFunction is reached (see *J1939DcmMaxRatiosPerMainFunction*)

**[SWS\_J1939Dcm\_00029]**⌈ If the returned value is 'DEM\_NO\_SUCH\_ELEMENT' the J1939 Diagnostic Communication Manager shall call PduR\_J1939DcmTransmit with the PduId of the requested message and set the destination address (via MetaData) according to the source address of the request, or to 0xFF when the

J1939 has the concept of 'Service only DTCs'. These DTCs are considered to be stored in any of the user defined fault memories of the Dem (Dem\_DTCOriginType with DEM\_DTC\_ORIGIN\_USERDEFINED\_MEMORY\_<Name>). All other DTCs are considered to be stored in the primary fault memory (Dem\_DTCOriginType with

**[SWS\_J1939Dcm\_00177]**⌈ While processing DM53, DM54 or DM55, the SAEJ1939Dcm shall call the Dem APIs Dem\_J1939DcmClearDTC and J1939DcmSetDTCFilter with the Dem\_DTCOriginType corresponding to the DemUserDefinedMemory referenced by

**[SWS\_J1939Dcm\_CONSTR\_6203]**⌈ The J1939DcmServiceOnlyDTCsMemoryDestinationRef shall reference an event memory

The DM01 is used to broadcast periodically and on change the active DTCs and the

**[SWS\_J1939Dcm\_00030]**⌈ On reception of request for DM01 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall lock the dedicated DM01 buffer and use the common sequence of chapter [7.6.1](#page-20-1) ['DTC status'](#page-20-1) with the parameters 'DTCStatusFilter' and 'DTCKind' according to [Table](#page-21-0) 

<span id="page-25-1"></span>assigned to the DemEventMemorySet of the current J1939DcmDemClientRef.⌋()

J1939DcmServiceOnlyDTCsMemoryDestinationRef.⌋ (SRS\_Diag\_04112)

or the returned value is 'DEM\_PENDING'.⌋ ()

<span id="page-25-0"></span>destination of the request was 0xFF.⌋ ()

DEM\_DTC\_ORIGIN\_PRIMARY\_MEMORY).

J1939 Dcm/Dem interaction in the J1939Dcm:

**7.7.1 Diagnostic message 1 (DM01)**

summarized lamp status of this ECU.

[2.](#page-21-0)⌋ ()

<span id="page-25-2"></span>**7.7 Diagnostic messages**

**7.6.4 Service Only DTCs**

26 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

<span id="page-25-3"></span>**[SWS\_J1939Dcm\_00031]**⌈ The J1939 Diagnostic Communication Manager shall lock the dedicated DM01 buffer, collect all active DTCs and the summarized lamp

**7.7.1.1 Periodic collection and transmission of DM01 message**

status in this buffer, and transmit the DM01 message with a period of 1s as defined by **[\[SWS\\_J1939Dcm\\_00033\]](#page-26-1)**, **[\[SWS\\_J1939Dcm\\_00032\]](#page-26-2)**,

<span id="page-26-3"></span>**[SWS\_J1939Dcm\_00114]**⌈ The J1939Dcm shall provide a buffer in size of *J1939DcmDM01BufferSize* for the parallel DM01 processing to support

<span id="page-26-2"></span>**[SWS\_J1939Dcm\_00032]**⌈ When DEM calls [J1939Dcm\\_DemTriggerOnDTCStatus,](#page-51-4) the DM01 message shall be transmitted (additionally to the regular periodic transmission) for the corresponding 'node' of the reported 'DemClient' for all configured channels, except J1939Dcm\_DemTriggerOnDTCStatus for the same DTC is triggered more than once per second. The separate DM01 buffer shall be used. ⌋ ()

<span id="page-26-1"></span>**[SWS\_J1939Dcm\_00033]**⌈ The DM01 shall use for all configured DM1 messages (J1939DcmDmxSupport == J1939DCM\_DM01\_SUPPORT) on all nodes (J1939DcmNode) and on all channels

common sequence of chapter [7.6.1](#page-20-1) ['DTC status'](#page-20-1) with the parameters

Note: The periodic DM1 messages is broadcasted on all configured networks for all configured nodes. Example: Node\_A will transmit periodically DTC\_A and DTC\_B on

The requested DM1 message is only transmitted on the requested channel for the

<span id="page-26-4"></span>**[SWS\_J1939Dcm\_00034]**⌈ The return values 'J1939DTC' and 'OccurenceCounter'

To enable the ECU to use BAM for anything else than cyclic DM01 transmission, the maximum number of DTCs shall be restricted. 20 DTCs require about 2/3 of the

**[SWS\_J1939Dcm\_00116]**⌈ After transmission of configured DTCs in parameter J1939DcmDM01MaxDTCs [**[ECUC\\_J1939Dcm\\_00050](#page-61-0) :** ] the transmission shall be

channel\_1 and channel\_2, but node\_B will only transmit DTC\_C on channel\_2.

shall be encoded into the DM01 layout according to SAE J1939-73.⌋ ()

<span id="page-26-0"></span>Note: The transmit request to PduR is covered by the common sequence

**[\[SWS\\_J1939Dcm\\_00114\]](#page-26-3)** and **[\[SWS\\_J1939Dcm\\_00034\]](#page-26-4)**.⌋ ()

Note: The exception prevents a too high busload.

(J1939DcmDiagnosticMessageSupportChannelRef) the

'DTCStatusFilter' and 'DTCKind' according to [Table 2.](#page-21-0)⌋ ()

**[\[SWS\\_J1939Dcm\\_00031\]](#page-25-3)**.⌋ ()

requested node.

stopped.⌋ ()

available bandwidth of BAM.

**7.7.2 Diagnostic message 2 (DM02)**

The DM02 message reports previously active DTCs.

'DTCStatusFilter' and 'DTCKind' according to table [Table 2](#page-21-0)⌋ ()

27 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

**[SWS\_J1939Dcm\_00035]**⌈ On reception of request for DM02 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter [7.6.1](#page-20-1) ['DTC status'](#page-20-1) with the parameters

**[SWS\_J1939Dcm\_00036]**⌈ The return values 'J1939DTC' and 'OccurenceCounter'

**[SWS\_J1939Dcm\_00037]**⌈ On reception of request for DM03 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall trigger Dem\_J1939DcmClearDTC with parameter DTCTypeFilter set to

**[SWS\_J1939Dcm\_00038]**⌈ If the return value of the function Dem\_J1939DcmClearDTC is DEM\_PENDING, the J1939 Diagnostic Communication Manager shall retrigger Dem\_J1939DcmClearDTC (with parameter DTCTypeFilter set to DEM\_J1939DTC\_CLEAR\_PREVIOUSLY\_ACTIVE) in the next call of

**[SWS\_J1939Dcm\_00039]**⌈ If the return value of the function Dem\_J1939DcmClearDTC is E\_OK, the J1939 Diagnostic Communication Manager shall send a positive acknowledgement (PACK) by J1939Rm\_SendAck with

**[SWS\_J1939Dcm\_00040]**⌈ If return value Std\_ReturnType is other than E\_OK or DEM\_PENDING, the J1939 Diagnostic Communication Manager shall send a negative acknowledgement (NACK) by J1939Rm\_SendAck with parameters

Note: In case the destination address of the request was broadcast (0xFF), no acknowledgement shall be send according to SAE J1939-73 (refer

**[SWS\_J1939Dcm\_00041]**⌈ On reception of request for DM04 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter ["7.6.2](#page-22-0) [FreezeFrame"](#page-22-0) with the parameters

<span id="page-27-0"></span>shall be encoded into the DM02 layout according to SAE J1939-73.⌋ ()

**7.7.3 Diagnostic message 3 (DM03)**

J1939Dcm\_MainFunction.⌋ ()

<span id="page-27-1"></span>**[\[SWS\\_J1939Dcm\\_00113\]](#page-18-4)**).

The DM03 message clears previously active DTCs

DEM\_J1939DTC\_CLEAR\_PREVIOUSLY\_ACTIVE.⌋ ()

parameters 'ackCode' set to J1939RM\_ACK\_POSITIVE.⌋ ()

'ackCode' set to J1939RM\_ACK\_NEGATIVE.⌋ ()

**7.7.4 Diagnostic message 4 (DM04)**

**7.7.5 Diagnostic message 5 (DM05)**

The DM05 message reports the diagnostic readiness.

The DM04 message reports the stored FreezeFrame(s).

<span id="page-27-2"></span>'FreezeFrameKind' set to 'DEM\_J1939DCM\_FREEZEFRAME'.⌋ ()

28 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

**[SWS\_J1939Dcm\_00042]**⌈ On reception of request for DM05 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall call Dem\_J1939DcmReadDiagnosticReadiness1 with the assigned 'DemClient' of the

**[SWS\_J1939Dcm\_00043]**⌈ If the return value of Dem\_J1939DcmReadDiagnosticReadiness1 is E\_OK, the return parameter

Afterwards PduR\_J1939DcmTransmit with the PduId of the requested message shall be called with the destination address (via MetaData) set according to the source address of the request, or to 0xFF when the destination of the request was 0xFF.⌋ ()

**[SWS\_J1939Dcm\_00045]**⌈ If the return value of Dem\_J1939DcmReadDiagnosticReadiness1 is unequal E\_OK, the J1939 Diagnostic Communication Manager shall call J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_NEGATIVE to send a negative acknowledgement (NACK)

**[SWS\_J1939Dcm\_00046]**⌈ On reception of request for DM06 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter [7.6.1](#page-20-1) ['DTC status'](#page-20-1) with the parameters

**[SWS\_J1939Dcm\_00047]**⌈ The return values 'J1939DTC' and 'OccurenceCounter'

The DM11 message should at least clear all applicable diagnostic data pertaining to

**[SWS\_J1939Dcm\_00048]**⌈ On reception of request for DM11 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according Table 1 column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall trigger Dem\_J1939DcmClearDTC with parameter DTCTypeFilter set to

'DataValue' shall be encoded into the DM05 layout according to SAE J1939-73.

requested 'node' latest on next J1939Dcm\_MainFunction.⌋ ()

(considering **[\[SWS\\_J1939Dcm\\_00113\]](#page-18-4)**).⌋ ()

<span id="page-28-0"></span>**7.7.6 Diagnostic message 6 (DM06)**

**7.7.7 Diagnostic message 11 (DM11)**

The DM06 message reports OBD-relevant pending DTCs.

'DTCStatusFilter' and 'DTCKind' according to [Table 2.](#page-21-0)⌋ ()

<span id="page-28-1"></span>shall be encoded into the DM06 layout according to SAE J1939-73.⌋ ()

active DTCs (further affected diagnostic data refer SAE J1939-73).

'DEM\_J1939DTC\_CLEAR\_ACTIVE'.⌋ (SRS\_Diag\_04112)

29 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

**[SWS\_J1939Dcm\_00049]**⌈ If return value of the function Dem\_J1939DcmClearDTC is DEM\_PENDING, the J1939 Diagnostic Communication Manager shall retrigger Dem\_J1939DcmClearDTC (with parameter DTCTypeFilter set to

'DEM\_J1939DTC\_CLEAR\_ACTIVE') in the next call of

**[SWS\_J1939Dcm\_00050]**⌈ If the return value of the function Dem\_J1939DcmClearDTC is E\_OK, the J1939 Diagnostic Communication Manager shall send a positive acknowledgement (PACK) by J1939Rm\_SendAck with

**[SWS\_J1939Dcm\_00051]**⌈ If return value of the function Dem\_J1939DcmClearDTC is other than E\_OK, the J1939 Diagnostic Communication Manager shall send a negative acknowledgement (NACK) by J1939Rm\_SendAck with parameters

Note: In case the destination address of the request was broadcast (0xFF), no acknowledgement shall be sent according to SAE J1939-73 (refer

**[SWS\_J1939Dcm\_00052]**⌈ On reception of request for DM12 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter [7.6.1](#page-20-1) ['DTC status'](#page-20-1) with the parameters

**[SWS\_J1939Dcm\_00053]**⌈ The return values 'J1939DTC' and 'OccurenceCounter'

The DM13 message stops and starts the broadcast of messages to certain networks.

J1939Dcm\_MainFunction.⌋ (SRS\_Diag\_04112)

'ackCode' set to J1939RM\_ACK\_NEGATIVE.⌋ ()

**7.7.8 Diagnostic message 12 (DM12)**

**7.7.9 Diagnostic message 13 (DM13)**

7. Other, Manufacture Specified Port

3. J1939 Network #1, Primary vehicle network

1. J1587 2. J1922

5. ISO 9141 6. J1850

4. J1939 Network #2

8. SAE J1939 Network #3 9. Proprietary Network #1 10. Proprietary Network #2 11. J1939 Network #4

The DM12 message reports OBD-relevant active DTCs.

'DTCStatusFilter' and 'DTCKind' according to [Table 2.](#page-21-0)⌋ ()

<span id="page-29-1"></span>shall be encoded into the DM12 layout according to SAE J1939-73.⌋ ()

The following networks are available: (see also J1939DcmBusType)

<span id="page-29-0"></span>**[\[SWS\\_J1939Dcm\\_00113\]](#page-18-4)**).

parameters 'ackCode' set to J1939RM\_ACK\_POSITIVE.⌋ ()

30 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

**[SWS\_J1939Dcm\_00129]**⌈ The J1939Dcm shall maintain the *broadcast status information* of the DM13 command message. The initial value of the *broadcast status* 

<span id="page-30-4"></span>**[SWS\_J1939Dcm\_00054]**⌈ On reception of DM13 command message via call of J1939Dcm\_RxIndication with parameter RxPduId set to the configured J1939DcmRxPduId and the hold signal set to 'not available', the J1939 Diagnostic Communication Manager shall start timeout supervision and call BswM\_J1939DcmBroadcastStatus with the updated *broadcast status information*; see also **[\[SWS\\_J1939Dcm\\_00055\]](#page-30-0)**, **[\[SWS\\_J1939Dcm\\_00056\]](#page-30-1)**,

<span id="page-30-0"></span>**[SWS\_J1939Dcm\_00055]**⌈ For network "Current Data Link", the corresponding ComMChannelId of received DM13 command message determines the network bit

**[SWS\_J1939Dcm\_00092]**⌈ For other bus types in the DM13 command message, if there is an adequate J1939DcmBusType the corresponding referenced ComMChannelId of J1939DcmComMChannelRef shall represent the network bit in

<span id="page-30-1"></span>**[SWS\_J1939Dcm\_00056]**⌈ A 'Stop Broadcast' shall result in a '0' in the bit associated with the network in the *broadcast status information* provided to BswM.⌋ ()

<span id="page-30-2"></span>**[SWS\_J1939Dcm\_00057]**⌈ A 'Start Broadcast' shall result in a '1' in the bit associated with the network in the *broadcast status information* provided to BswM.⌋ ()

<span id="page-30-3"></span>**[SWS\_J1939Dcm\_00058]**⌈ A 'Don't Care/take no action (leave as is)' in the bit associated with the network in the *broadcast status information* shall not update the

**[SWS\_J1939Dcm\_00134]** ⌈ On reception of DM13 command message via call of J1939Dcm\_RxIndication with parameter RxPduId set to the configured J1939DcmRxPduId and the hold signal set to 'all devices' or to 'devices whose broadcast state has been modified', the J1939 Diagnostic Communication Manager

Note: Timeout supervision is only started when the node has been addressed as described by **[\[SWS\\_J1939Dcm\\_00054\]](#page-30-4)**. When the node was not addressed by a DM13 message without hold signal, it will therefore not be affected by the hold signal

**[SWS\_J1939Dcm\_00135]** ⌈ When timeout occurs after 6 seconds without another DM13 message, all buses shall be set back to broadcast mode by calling BswM\_J1939DcmBroadcastStatus with a *broadcast status information* where all

the NetworkMask reported to BswM. Otherwise the request is ignored.⌋ ()

*information* is the normal broadcasting mode for all networks.⌋ ()

**[\[SWS\\_J1939Dcm\\_00057\]](#page-30-2)**, and **[\[SWS\\_J1939Dcm\\_00058\]](#page-30-3)**.⌋ ()

J1939Dcm internal broadcast status information.⌋ ()

'devices whose broadcast state has been modified'.

shall restart timeout supervision.⌋ ()

buses are set to '1'.⌋ ()

time.

reported to BswM.⌋ ()

31 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

Note: It's up to the application to use the broadcast state reported to BswM in order to avoid setting diagnostic trouble codes because some signals where not received in

<span id="page-31-0"></span>**7.7.10 Diagnostic message 19 (DM19)**

<span id="page-31-1"></span>**7.7.11 Diagnostic message 20 (DM20)**

<span id="page-31-2"></span>use the common sequence of chapter ["7.6.3](#page-24-0) [Ratio"](#page-24-0).⌋ ()

**7.7.12 Diagnostic message 21 (DM21)**

The DM21 message reports the diagnostic readiness.

store the last calculated CVN(s).

part of the CVN.⌋ ()

SAE J1939-73.

The DM19 message reports the Calibration Verification Number.

**[SWS\_J1939Dcm\_00059]**⌈ On reception of request for DM19 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall trigger the operation GetCalibrationVerificationNumber of port prototype J1939Dcm\_CalibrationInformation to collect the CVN (see also chapter [8.7.3.1\)](#page-55-1).⌋ ()

**[SWS\_J1939Dcm\_00060]**⌈ If the returned value is any value other than E\_OK or E\_NEXT, the J1939 Diagnostic Communication Manager shall send the acknowledgement by J1939Rm\_SendAck with parameters 'ackCode' set to

Note: Some regulations require that the last computed value be stored and reported while a current cycle calculation is underway. For this case, the application needs to

**[SWS\_J1939Dcm\_00061]**⌈ If the returned value is E\_NEXT, the J1939 Diagnostic Communication Manager shall encode the return parameter 'CalibrationVerificationNumber' and 'CalibrationID' into the DM19 layout according to SAE J1939-73. Afterwards the operation GetCalibrationVerificationNumber of port prototype J1939Dcm\_CalibrationInformation shall be re-triggered to collect the next

**[SWS\_J1939Dcm\_00062]**⌈ If the returned value is E\_OK, the J1939 Diagnostic Communication Manager shall encode the return parameter 'CalibrationVerificationNumber' and 'CalibrationID' into the DM19 layout according to

Afterwards PduR\_J1939DcmTransmit with the PduId of the requested message shall be triggered and set the destination address (via MetaData) according to the source address of the request, or to 0xFF when the destination of the request was 0xFF.⌋ ()

**[SWS\_J1939Dcm\_00063]**⌈ On reception of request for DM20 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall

The DM20 message reports the In-Use-Monitor Performance Ratio (IUMPR).

J1939RM\_ACK\_NEGATIVE (considering **[\[SWS\\_J1939Dcm\\_00113\]](#page-18-4)**).⌋ ()

32 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

**[SWS\_J1939Dcm\_00064]**⌈ On reception of request for DM21 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall call Dem\_J1939DcmReadDiagnosticReadiness2 with the assigned 'DemClient' of the

**[SWS\_J1939Dcm\_00065]**⌈ If the return value of Dem\_J1939DcmReadDiagnosticReadiness2 is E\_OK, the return parameter

Afterwards PduR\_J1939DcmTransmit with the PduId of DM21 shall be triggered and the destination address shall be set (via MetaData) to the source address of the

**[SWS\_J1939Dcm\_00067]**⌈ If the return value of Dem\_J1939DcmReadDiagnosticReadiness2 is unequal E\_OK, the J1939 Diagnostic Communication Manager shall call J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_NEGATIVE to send a negative acknowledgement (NACK)

**[SWS\_J1939Dcm\_00068]**⌈ On reception of request for DM23 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter [7.6.1](#page-20-1) ['DTC status'](#page-20-1) with the parameters

**[SWS\_J1939Dcm\_00069]**⌈ The return values 'J1939DTC' and 'OccurenceCounter'

**[SWS\_J1939Dcm\_00118]**⌈ On reception of request for DM24 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter ["7.6.2](#page-22-0) [FreezeFrame"](#page-22-0) with the parameters 'FreezeFrameKind' set to

'DataValue' shall be encoded into the DM21 layout according to SAE J1939-73.

requested 'node' latest on next J1939Dcm\_MainFunction cycle.⌋ ()

request, or to 0xFF when the destination of the request was 0xFF.⌋ ()

The DM23 message reports OBD-relevant previously-active DTCs.

<span id="page-32-1"></span>shall be encoded into the DM23 layout according to SAE J1939-73.⌋ ()

The DM24 message reports supported SPNs of DM25 and DataStream.

<span id="page-32-2"></span>'DEM\_J1939DCM\_SPNS\_IN\_EXPANDED\_FREEZEFRAME'.⌋ ()

<span id="page-32-0"></span>(considering **[\[SWS\\_J1939Dcm\\_00113\]](#page-18-4)**).⌋ ()

**7.7.13 Diagnostic message 23 (DM23)**

'DTCStatusFilter' and 'DTCKind' according to [Table 2.](#page-21-0)⌋ ()

**7.7.14 Diagnostic message 24 (DM24)**

**7.7.15 Diagnostic message 25 (DM25)**

The DM25 reports the data of the expanded Freeze Frame

33 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

**[SWS\_J1939Dcm\_00117]**⌈ On reception of request for DM25 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter ["7.6.2](#page-22-0) [FreezeFrame"](#page-22-0) with the parameters

**[SWS\_J1939Dcm\_00070]**⌈ On reception of request for DM26 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall call Dem\_J1939DcmReadDiagnosticReadiness3 with the assigned 'DemClient' of the

**[SWS\_J1939Dcm\_00071]**⌈ If the return value of Dem\_J1939DcmReadDiagnosticReadiness3 is E\_OK, the return parameter

Afterwards PduR\_J1939DcmTransmit with the PduId of DM26 shall be triggered and the destination address (via MetaData) set according to the source address of the

**[SWS\_J1939Dcm\_00073]**⌈ If the return value of Dem\_J1939DcmReadDiagnosticReadiness3 is unequal E\_OK, the J1939 Diagnostic Communication Manager shall call J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_NEGATIVE to send a negative acknowledgement (NACK)

**[SWS\_J1939Dcm\_00074]**⌈ On reception of request for DM28 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter [7.6.1](#page-20-1) ['DTC status'](#page-20-1) with the parameters

**[SWS\_J1939Dcm\_00075]**⌈ The return values 'J1939DTC' and 'OccurenceCounter'

'DataValue' shall be encoded into the DM26 layout according to SAE J1939-73.

'FreezeFrameKind' set to 'DEM\_J1939DCM\_EXPANDED\_FREEZEFRAME'.⌋ ()

<span id="page-33-0"></span>**7.7.16 Diagnostic message 26 (DM26)**

<span id="page-33-1"></span>(considering **[\[SWS\\_J1939Dcm\\_00113\]](#page-18-4)**).⌋ ()

**7.7.17 Diagnostic message 28 (DM28)**

The DM28 message reports OBD-relevant permanent DTCs.

'DTCStatusFilter' and 'DTCKind' according to [Table 2.](#page-21-0)⌋ ()

**7.7.18 Diagnostic message 29 (DM29)**

<span id="page-33-2"></span>shall be encoded into the DM28 layout according to SAE J1939-73.⌋ ()

The DM29 message reports the count of DTCs in each category.

The DM26 message reports the diagnostic readiness.

requested 'node' latest on next J1939Dcm\_MainFunction cycle.⌋ ()

request, or to 0xFF when the destination of the request was 0xFF.⌋ ()

34 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

REL\_DTCS

REL\_DTCS

REL\_DTCS

REL\_DTCS

DEM\_DTC\_KIND\_EMISSION\_

**[SWS\_J1939Dcm\_00076]**⌈ On reception of request for DM29 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall call for each byte in the response message the Dem\_J1939DcmSetDTCFilter with

Byte 1 Pending DTCs DEM\_J1939DTC\_PENDING DEM\_DTC\_KIND\_EMISSION\_

Byte 2 All Pending DTCs DEM\_J1939DTC\_PENDING DEM\_DTC\_KIND\_ALL\_DTCS Byte 3 MIL-On DTCs DEM\_J1939DTC\_ACTIVE DEM\_DTC\_KIND\_EMISSION\_

Byte 5 Permanent DTCs DEM\_J1939DTC\_PERMANENT DEM\_DTC\_KIND\_EMISSION\_

**[SWS\_J1939Dcm\_00077]**⌈ After each call of Dem\_J1939DcmSetDTCFilter, the J1939 Diagnostic Communication Manager shall call Dem\_J1939DcmGetNumberOfFilteredDTC to get the current count of matching

**[SWS\_J1939Dcm\_00078]**⌈ If the returned value is DEM\_NUMBER\_OK, the J1939 Diagnostic Communication Manager shall copy the value of return parameter NumberOfFilteredDTC to the corresponding byte in the response message of

**[SWS\_J1939Dcm\_00079]**⌈ If the returned value is DEM\_NUMBER\_PENDING, the J1939 Diagnostic Communication Manager shall retrigger Dem\_J1939DcmGetNumberOfFilteredDTC in the next call of

**Dem\_J1939DcmSetDTCFilter parameters DTCStatusFilter DTCKind**

the parameters 'DTCStatusFilter' and 'DTCKind' as defined by [Table 3.](#page-34-1)⌋ ()

DEM\_J1939DTC\_ PREVIOUSLY\_ACTIVE

**Byte-**

**position Count of:**

Byte 6 0xFF Byte 7 0xFF Byte 8 0xFF

DTCs.⌋ ()

DM29.⌋ ()

streaming.⌋ ()

J1939Dcm\_MainFunction.

Byte 4 Previously MIL-On DTCs

<span id="page-34-1"></span>**Table 3: Response message structure of DM29**

<span id="page-34-0"></span>The unused bytes 6 to 8 shall be set to 0xFF.⌋ ()

**7.7.19 Diagnostic message 31 (DM31)**

The DM31 message reports DTC to Lamp Association.

35 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

**[SWS\_J1939Dcm\_00120]**⌈ The J1939 Diagnostic Communication Manager shall continue the sequence by subsequent calling the

**[SWS\_J1939Dcm\_00080]**⌈ On reception of request for DM31 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall call the function Dem\_J1939DcmFirstDTCwithLampStatus to start the data

Dem\_J1939DcmGetNextDTCwithLampStatus, except the maximum sequence counter threshold per MainFunction is reached (see *J1939DcmMaxDTCsPerMainFunction*) or the returned value is 'DEM\_PENDING'. In this case, the execution is postponed to the next J1939Dcm\_MainFunction call.⌋ ()

**[SWS\_J1939Dcm\_00081]**⌈ The return values 'J1939DTC', 'OccurenceCounter' and 'LampStatus' of each function call Dem\_J1939DcmGetNextDTCwithLampStatus shall be subsequently encoded into the DM31 layout according to SAE J1939-73.⌋ ()

**[SWS\_J1939Dcm\_00121]**⌈ If the returned value is 'DEM\_NO\_SUCH\_ELEMENT' the J1939 Diagnostic Communication Manager shall call PduR\_J1939DcmTransmit with the PduId of the requested message and set the destination address (via MetaData) according to the source address of the request, or to 0xFF when the

<span id="page-35-2"></span>**[SWS\_J1939Dcm\_00082]**⌈ On reception of request for DM35 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-2)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall start to collect all immediate DTCs and the summarized lamp status using the separate DM35 buffer and transmit the DM35 message with a period of 1s until

Note: AUTOSAR has chosen the option to transmit this message only once per

**[SWS\_J1939Dcm\_00200]** ⌈ The J1939Dcm shall provide a buffer in size of J1939DcmDM35BufferSize for the parallel DM35 processing to support

**[SWS\_J1939Dcm\_00083]**⌈ The DM35 shall use the common sequence of chapter [7.6.1](#page-20-1) ['DTC status'](#page-20-1) with the parameters 'DTCStatusFilter' and 'DTCKind' according to

**[SWS\_J1939Dcm\_00084]**⌈ The return values 'J1939DTC' and 'OccurenceCounter'

<span id="page-35-1"></span>shall be encoded into the DM35 layout according to SAE J1939-73.⌋ ()

**7.7.21 Active Service Only DTCs (DM53)**

The DM53 message reports active service only DTCs.

destination of the request was 0xFF.⌋ ()

module shutdown. ⌋ ()

table [Table 2.](#page-21-0)⌋ ()

**[\[SWS\\_J1939Dcm\\_00082\]](#page-35-2)**.⌋ ()

second.

<span id="page-35-0"></span>**7.7.20 Diagnostic message 35 (DM35)**

The DM35 message reports the immediate fault status.

36 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

**[SWS\_J1939Dcm\_00178]** ⌈ On reception of request for DM53 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according Table 1 column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter 7.5.1 'DTC status' with the parameters

'DTCStatusFilter', 'DTCOrigin' and 'DTCKind' according to table [Table 2](#page-21-0) ⌋

**[SWS\_J1939Dcm\_00179]**⌈ The return values 'J1939DTC' and 'OccurrenceCounter' shall be encoded into the DM53 layout according to SAE J1939-73. ⌋

**[SWS\_J1939Dcm\_00180]** ⌈ On reception of request for DM54 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according Table 1 column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter 7.5.1 'DTC status' with the parameters 'DTCStatusFilter', 'DTCOrigin' and 'DTCKind' according to table [Table 2.](#page-21-0) ⌋

**[SWS\_J1939Dcm\_00181]**⌈ The return values 'J1939DTC' and 'OccurrenceCounter' shall be encoded into the DM54 layout according to SAE J1939-73. ⌋

**[SWS\_J1939Dcm\_00182]** ⌈ On reception of request for DM55 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according Table 1 column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall trigger Dem\_J1939DcmClearDTC with parameter DTCTypeFilter set to DEM\_J1939DTC\_CLEAR\_ACTIVE\_AND\_PREVIOUSLY\_ACTIVE and DTCOrigin set to definition from J1939DcmServiceOnlyDTCsMemoryDestinationRef. ⌋

**[SWS\_J1939Dcm\_00183]** ⌈ If the return value of the function Dem\_J1939DcmClearDTC is DEM\_PENDING, the J1939 Diagnostic Communication Manager shall retrigger Dem\_J1939DcmClearDTC (with parameter DTCTypeFilter set to DEM\_J1939DTC\_CLEAR\_ACTIVE\_AND\_PREVIOUSLY\_ACTIVE) in the next

**[SWS\_J1939Dcm\_00184]** ⌈ If the return value of the function Dem\_J1939DcmClearDTC is E\_OK or DEM\_PENDING, the J1939 Diagnostic Communication Manager shall send a positive acknowledgement (PACK) by J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_POSITIVE.⌋

**7.7.23 Diagnostic Data Clear/Reset for All Service Only DTCs** 

**7.7.22 Previously Active Service Only DTCs (DM54)**

The DM54 message reports previously active service only DTCs.

(SRS\_Diag\_04112)

<span id="page-36-0"></span>(SRS\_Diag\_04112)

(SRS\_Diag\_04112)

<span id="page-36-1"></span>(SRS\_Diag\_04112)

**(DM55)**

(SRS\_Diag\_04112)

(SRS\_Diag\_04112)

The DM55 message clears all service only DTCs.

call of J1939Dcm\_MainFunction.⌋ (SRS\_Diag\_04112)

37 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

**[SWS\_J1939Dcm\_00185]**⌈ If return value is other than E\_OK or DEM\_PENDING, the J1939 Diagnostic Communication Manager shall send a negative acknowledgement (NACK) by J1939Rm\_SendAck with parameters 'ackCode' set to

Note: In case the destination address of the request was broadcast (0xFF), no acknowledgement shall be send according to SAE J1939-73 (refer

On errors and exceptions, the J1939Dcm module shall not modify its current module

**[SWS\_J1939Dcm\_00090]**⌈ J1939Dcm shall use the following development errors:

*Type or error Related error code Value [hex]*

Dem\_Init used in initialized state J1939DCM\_E\_REINIT 0x21

J1939DCM\_E\_INVALID\_PDU\_SDU\_ID 0x01

J1939DCM\_E\_PARAM\_POINTER 0x11

J1939DCM\_E\_INIT\_FAILED 0x14

J1939DCM\_E\_UNINIT 0x20

J1939DCM\_E\_INVALID\_STATE 0x06

J1939DCM\_E\_INVALID\_NODE 0x08

J1939DCM\_E\_INVALID\_CHANNEL 0x0B

J1939DCM\_E\_INVALID\_PGN 0x0D

The J1939Dcm module supports reporting of development and runtime errors.

J1939RM\_ACK\_NEGATIVE.⌋ ()

<span id="page-37-0"></span>**[\[SWS\\_J1939Dcm\\_00113\]](#page-18-4)**).

**7.8 Error Classification**

**[SWS\_J1939Dcm\_00089]** ⌈

**7.8.1 Development Errors**

API service called with wrong PDU

API function called with a NULL

Dem initialisation failed (refer to

API service used in un-initialized

API service called with or in a

API service called with wrong

**7.8.2 Runtime Errors**

API service called with wrong node

API service called with wrong PGN

or SDU.

state

wrong state

parameter

parameter

<span id="page-37-2"></span>⌋()

channel parameter

Pointer (refer to [SWS\_BSW\_00212])

[SWS\_BSW\_00050])

<span id="page-37-1"></span>state but shall simply report the error event. ⌋ ( )

38 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

[SWS\_J1939Dcm\_00198]⌈ Table of runtime errors used by the J1939Dcm module: *Type of error Related error code Value [hex]*

Buffer too small J1939DCM\_E\_BUFFER\_TOO\_SMALL 0x0E

<span id="page-38-0"></span>⌋ ()

**7.8.3 Transient Faults**

<span id="page-38-1"></span>There are no transient faults.

**7.8.4 Production Errors**

<span id="page-38-2"></span>There are no production errors.

**7.8.5 Extended Production Errors**

There are no extended production errors.

39 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

<span id="page-39-0"></span>**8 API specification**

<span id="page-39-1"></span>**8.1 Imported types** 

**[SWS\_J1939Dcm\_00085]** ⌈

<span id="page-39-2"></span>⌋ ()

**8.2 Type definitions**

«structure» J1939Dcm\_Types:: J1939Dcm\_ConfigType + implementation specific

**Figure 2: Overview of type definitions**

<span id="page-39-3"></span>**8.2.1 J1939Dcm\_ConfigType**

*Name:* J1939Dcm\_ConfigType

**[SWS\_J1939Dcm\_00111]** ⌈

In this chapter, all types included from the following modules are listed:

ComStackTypes.h PduIdType ComStackTypes.h PduInfoType ComStackTypes.h PduLengthType ComStackTypes.h RetryInfoType Dem Dem.h Dem\_J1939DcmDTCStatusFilterType

ComStackTypes.h NetworkHandleType

Dem\_J1939Dcm.h Dem\_DTCKindType Rte\_Dem\_Type.h Dem\_DTCOriginType

Rte\_J1939Rm\_Type.h J1939Rm\_ExtIdInfoType

«enumeration» J1939Dcm\_Types::J1939Dcm\_StateType

> J1939DCM\_STATE\_ONLINE = 0x00 J1939DCM\_STATE\_OFFLINE = 0x01

StandardTypes.h Std\_VersionInfoType

J1939Rm Rte\_J1939Rm\_Type.h J1939Rm\_AckCode

«range»

Std\_Types StandardTypes.h Std\_ReturnType

Dem.h Dem\_J1939DcmDiagnosticReadiness1Type Dem.h Dem\_J1939DcmDiagnosticReadiness2Type Dem.h Dem\_J1939DcmDiagnosticReadiness3Type

Dem.h Dem\_J1939DcmSetFreezeFrameFilterType

Dem.h Dem\_J1939DcmLampStatusType Dem.h Dem\_J1939DcmSetClearFilterType

*Module Header File Imported Type* ComStack\_Types ComStackTypes.h BufReq\_ReturnType

40 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

--

A pointer to an instance of this structure will be used in the initialization of the

The content of this structure is defined in chapter 10 Configuration specification.

*Type:* Structure

*Available via:* J1939Dcm.h

**8.2.2 J1939Dcm\_StateType**

*Name:* J1939Dcm\_StateType

**[SWS\_J1939Dcm\_00123]** ⌈

*Type:* Enumeration

*Available via:* J1939Dcm.h

**8.3 Function definitions**

**8.3.1 J1939Dcm\_Init**

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

**[SWS\_J1939Dcm\_00098]** ⌈ *Service name:* J1939Dcm\_Init

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* J1939Dcm.h

See section [7.2.1](#page-16-1) for details.

*Syntax:* void J1939Dcm\_Init(

None

)

<span id="page-40-0"></span>⌋ ()

<span id="page-40-1"></span>⌋ ()

*Element:* void implementation

Manager.

specific

J1939 Diagnostic Communication Manager.

*Range:* J1939DCM\_STATE\_ONLINE 0x00 Normal communication

Communication Manager.

<span id="page-40-2"></span>This is a list of functions provided for upper layer modules.

*Parameters (in):* configPtr Pointer to selected configuration structure

*Description:* This type represents the communication state of the J1939 Diagnostic

*Description:* This is the base type for the configuration of the J1939 Diagnostic Communication

J1939DCM\_STATE\_OFFLINE 0x01 No diagnostic communication

41 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

*Description:* This function initializes the J1939 Diagnostic Communication Manager.

const J1939Dcm\_ConfigType\* configPtr

<span id="page-41-0"></span>**8.3.2 J1939Dcm\_DeInit**

**[SWS\_J1939Dcm\_00099]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* J1939Dcm.h

<span id="page-41-1"></span>See section [7.2.1](#page-16-1) for details

**[SWS\_J1939Dcm\_00100]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* J1939Dcm.h

**8.3.4 J1939Dcm\_SetState**

*Service name:* J1939Dcm\_SetState

)

**[SWS\_J1939Dcm\_00124]** ⌈

*Service ID[hex]:* 0x0b

*Sync/Async:* Synchronous

*Service ID[hex]:* 0x03

*Parameters (in):* None

*Return value:* None

*Parameters (inout):*

<span id="page-41-2"></span>⌋ ()

*Service ID[hex]:* 0x02

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Service name:* J1939Dcm\_DeInit

)

None

**8.3.3 J1939Dcm\_GetVersionInfo**

*Service name:* J1939Dcm\_GetVersionInfo

)

None

*Syntax:* void J1939Dcm\_DeInit(

void

uninitialized state.

*Syntax:* void J1939Dcm\_GetVersionInfo(

*Description:* Returns the version information of this module.

*Syntax:* Std\_ReturnType J1939Dcm\_SetState(

uint8 node,

*Description:* This function resets the J1939 Diagnostic Communication Manager to the

Std\_VersionInfoType \* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

42 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

NetworkHandleType channel,

J1939Dcm\_StateType newState

channel Channel for which the state shall be changed. node Node for which the state shall be changed.

Std\_ReturnType E\_OK: New communication state was set

**[SWS\_J1939Dcm\_00130]**⌈ The J1939 Diagnostic Manager shall reject the state change by returning E\_NOT\_OK when the 'newState' is not in the valid range. If DET is enabled via J1939DcmDevErrorDetect, the DET error

**[SWS\_J1939Dcm\_00147]** ⌈ If the configuration parameter J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled, the function J1939Dcm\_SetState shall check if the node parameter is configured (J1939DcmNmNodeRef [**[ECUC\\_J1939Dcm\\_00013 :](#page-67-0)** ]). In case of an error, the function J1939Dcm\_SetState shall return without any effect and shall report the error to the Default Error Tracer with the error code J1939DCM\_E\_INVALID\_NODE. ⌋ ()

**[SWS\_J1939Dcm\_00148]** ⌈ If the configuration parameter J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled, the function J1939Dcm\_SetState shall check if the channel parameter is configured (J1939DcmNodeChannelRef) for the requested node parameter. In case of an error, the function J1939Dcm\_SetState shall return without any effect and shall report the error to the Default Error Tracer with the error code

module. *Description:* Changes the communication state of J1939Dcm to offline or online.

J1939DCM\_E\_INVALID\_STATE shall be reported.⌋()

newState New state the J1939Dcm shall enter, see definition of J1939Dcm\_StateType for available states.

> E\_NOT\_OK: Communication state was not changed due to wrong value in NewState or wrong initialization state of the

*Reentrancy:* Reentrant

*Parameters (out):* None

*Available via:* J1939Dcm.h

None

J1939DCM\_E\_INVALID\_CHANNEL⌋ ()

This is a list of functions provided for other modules.

*Syntax:* void J1939Dcm\_RequestIndication( uint8 node,

<span id="page-42-1"></span>**8.4.1 J1939Dcm\_RequestIndication**

*Service name:* J1939Dcm\_RequestIndication

<span id="page-42-0"></span>**8.4 Call-back notifications**

**[SWS\_J1939Dcm\_00101]** ⌈

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

43 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

NetworkHandleType channel,

uint32 requestedPgn,

const J1939Rm\_ExtIdInfoType\* extIdInfo,

node Node by which the request was received. channel Channel on which the request was received.

sourceAddress Address of the node that sent the Request PG. destAddress Address of this node or 0xFF for broadcast.

requestedPgn PGN of the requested PG. extIdInfo Extended identifier bytes.

priority Priority of the Request PG.

**[SWS\_J1939Dcm\_00138]**⌈ When the interface J1939Dcm\_RequestIndication is called while the J1939Dcm is in offline state (refer API [J1939Dcm\\_SetState\)](#page-41-2), the J1939 Diagnostic Communication Manager shall ignore the request message. Further a call to DET with parameter J1939DCM\_E\_INVALID\_STATE shall be

J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled, the function J1939Dcm\_RequestIndication shall check if the node parameter is configured

J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled, the function J1939Dcm\_RequestIndication shall check if the channel parameter is configured (J1939DcmNodeChannelRef) for the requested node parameter. In case of an error, the function J1939Dcm\_RequestIndication shall return without any effect and shall

(J1939DcmNmNodeRef [ECUC\_J1939Dcm\_00013]). In case of an error, the function J1939Dcm\_RequestIndication shall return without any effect and shall report the

*Description:* Indicates reception of a Request or Request2 PG.

triggered if the configuration parameter J1939DcmDevErrorDetect

**[SWS\_J1939Dcm\_00149]**⌈ If the configuration parameter

**[SWS\_J1939Dcm\_00150]**⌈ If the configuration parameter

report the error to the Default Error Tracer with the error code

The parameter *requestedPgn* is verified in SWS\_J1939Dcm\_00006.

error to the Default Error Tracer with the error code

J1939DCM\_E\_INVALID\_NODE.⌋()

J1939DCM\_E\_INVALID\_CHANNEL.⌋()

requires therefore no special verification

uint8 sourceAddress, uint8 destAddress, uint8 priority

)

None

[**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled.⌋ ()

*Service ID[hex]:* 0x47

*Parameters (out):* None *Return value:* None

*Available via:* J1939Dcm.h

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

44 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

The parameter *destAddress* is only used to determine the broadcast address and

The parameter *sourceAddress* is used to set the destAddress for the transmission,

<span id="page-44-0"></span>The parameter *priority* needs not to be verified, because it is not considered at all.

but is already verified in J1939Rm.

**8.4.2 J1939Dcm\_RxIndication**

*Service name:* J1939Dcm\_RxIndication

)

None

*Syntax:* void J1939Dcm\_RxIndication(

PduIdType RxPduId,

RxPduId ID of the received PDU.

this PDU.

**[SWS\_J1939Dcm\_00151]**⌈ If the configuration parameter

J1939DCM\_E\_INVALID\_PDU\_SDU\_ID.⌋ ()

<span id="page-44-1"></span>**8.4.3 J1939Dcm\_TxConfirmation**

*Service name:* J1939Dcm\_TxConfirmation

*Syntax:* void J1939Dcm\_TxConfirmation(

PduIdType TxPduId,

**[SWS\_J1939Dcm\_00145]** ⌈

const PduInfoType\* PduInfoPtr

*Description:* Indication of a received PDU from a lower layer communication interface module.

**[SWS\_J1939Dcm\_00139]**⌈ When the interface J1939Dcm\_RxIndication is called while the J1939Dcm is in offline state (refer API [J1939Dcm\\_SetState\)](#page-41-2), the J1939 Diagnostic Communication Manager shall ignore the command message. Further a call to DET with parameter J1939DCM\_E\_INVALID\_STATE shall be triggered if the configuration parameter J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is

J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled, the function J1939Dcm\_RxIndication shall check if the RxPduId parameter is not configured

(J1939DcmRxPduId) on any DMx message (J1939DcmDiagnosticMessageSupport). In case of an error, the function J1939Dcm\_RxIndication shall return without any effect and shall report the error to the Default Error Tracer with the error code

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer to a

buffer (SduDataPtr) containing the PDU, and the MetaData related to

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

**[SWS\_J1939Dcm\_00128]** ⌈

*Service ID[hex]:* 0x42

*Parameters (out):* None *Return value:* None

*Available via:* J1939Dcm.h

*Parameters (in):*

*Parameters (inout):*

enabled.⌋ ()

⌋ ()

*Sync/Async:* Synchronous

45 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

Std\_ReturnType result

PDU, or the failure to transmit a PDU.

Diagnostic Communication Manager shall release the buffer (of **[\[SWS\\_J1939Dcm\\_00115\]](#page-17-2)**). Further a call to DET with parameter

**[SWS\_J1939Dcm\_00162]**⌈ If the configuration parameter

message over TP protocol. In case of an error, the function

*Syntax:* BufReq\_ReturnType J1939Dcm\_StartOfReception(

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

PduIdType id,

J1939DCM\_E\_INVALID\_PDU\_SDU\_ID.⌋ ()

<span id="page-45-0"></span>**8.4.4 J1939Dcm\_StartOfReception**

*Service name:* J1939Dcm\_StartOfReception

)

**[SWS\_J1939Dcm\_00102]** ⌈

*Service ID[hex]:* 0x46

J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled.⌋ ()

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

result E\_OK: The PDU was transmitted.

TxPduId ID of the PDU that has been transmitted.

*Description:* The lower layer communication interface module confirms the transmission of a

**[SWS\_J1939Dcm\_00146]**⌈ When the interface J1939Dcm\_TxConfirmation is called while the J1939Dcm is in offline state (refer API [J1939Dcm\\_SetState\)](#page-41-2), the J1939

J1939DCM\_E\_INVALID\_STATE shall be triggered if the configuration parameter

J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled, the function J1939Dcm\_TxConfirmation shall check if the id parameter is not configured

effect and shall report the error to the Default Error Tracer with the error code

is called out of context i.e. if the J1939Dcm is currently transmitting a response

J1939Dcm\_TxConfirmation shall return return without any effect. Further a call to DET with parameter J1939DCM\_E\_INVALID\_STATE shall be triggered if the

configuration parameter J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is

(J1939DcmTxPduId) on any DMx message (J1939DcmDiagnosticMessageSupport). In case of an error, the function J1939Dcm\_TxConfirmation shall return without any

**[SWS\_J1939Dcm\_00163]**⌈ The function J1939Dcm\_TxConfirmation shall check if it

E\_NOT\_OK: Transmission of the PDU failed.

)

None

*Service ID[hex]:* 0x40

*Parameters (out):* None *Return value:* None

*Available via:* J1939Dcm.h

*Parameters (in):*

*Parameters (inout):*

enabled.⌋ ()

⌋ ()

*Sync/Async:* Synchronous

46 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

data (without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this

parameter will be used to compute the Block Size (BS) in the

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is aborted. bufferSizePtr remains unchanged. BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

id Identification of the I-PDU.

info Pointer to a PduInfoType structure containing the payload

parameter is set to NULL\_PTR.

bufferSizePtr Available receive buffer in the receiving module. This

BufReq\_ReturnTypeBUFREQ\_OK: Connection has been accepted. bufferSizePtr

fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available

maximum buffer size when invoked with TpSduLength equal to 0.

size of 0 shall be indicated by bufferSizePtr.

transport protocol module.

TpSduLength Total length of the N-SDU to be received.

unchanged. *Description:* This function is called at the start of receiving an N-SDU. The N-SDU might be

**[SWS\_J1939Dcm\_00140]**⌈ When the interface J1939Dcm\_StartOfReception is called while the J1939Dcm is in offline state (refer API [J1939Dcm\\_SetState\)](#page-41-2), the J1939 Diagnostic Communication Manager shall reject this command message by

J1939DCM\_E\_INVALID\_STATE shall be triggered if the configuration parameter

J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled, the function J1939Dcm\_StartOfReception shall check if the id parameter is not configured

In case of an error, the function J1939Dcm\_StartOfReception shall return with

Error Tracer with the error code J1939DCM\_E\_INVALID\_PDU\_SDU\_ID.⌋()

the TpSduLength parameter is smaller or equal as the configured buffer size

(J1939DcmCommonBufferSize). In case of an error, the function J1939Dcm\_StartOfReception shall return with BUFREQ\_E\_OVFL.⌋()

(J1939DcmRxPduId) on any DMx message (J1939DcmDiagnosticMessageSupport).

BUFREQ\_E\_NOT\_OK and without any effect and shall report the error to the Default

[**SWS\_J1939Dcm\_00153**]⌈ The function J1939Dcm\_StartOfReception shall check if

returning BUFREQ\_E\_NOT\_OK. Further a call to DET with parameter

J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled.⌋ ()

**[SWS\_J1939Dcm\_00152]**⌈ If the configuration parameter

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

*Return value:*

⌋ ()

*Available via:* J1939Dcm.h

47 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

[**SWS\_J1939Dcm\_00155**]⌈ If the configuration parameter J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled, the function J1939Dcm\_StartOfReception shall check if the J1939Dcm is the right state to receive a command message over

TP protocol. In case of an error, the function J1939Dcm\_StartOfReception shall return with BUFREQ\_E\_NOT\_OK and without any effect and shall report the error to

the Default Error Tracer with the error code J1939DCM\_E\_INVALID\_STATE.⌋()

no further action shall be taken.⌋()

<span id="page-47-0"></span>**8.4.5 J1939Dcm\_CopyRxData**

*Service name:* J1939Dcm\_CopyRxData

)

None

to the upper layer.

bufferSizePtr.

*Syntax:* BufReq\_ReturnType J1939Dcm\_CopyRxData( PduIdType id,

> const PduInfoType\* info, PduLengthType\* bufferSizePtr

id Identification of the received I-PDU.

*Parameters (out):* bufferSizePtr Available receive buffer after data has been copied.

BufReq\_ReturnTypeBUFREQ\_OK: Data copied successfully

Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by

error occurred. *Description:* This function is called to provide the received data of an I-PDU segment (N-PDU)

**[SWS\_J1939Dcm\_00141]**⌈ The function J1939Dcm\_CopyRxData shall check if it is called out of context i.e. if the J1939Dcm is currently receiving a command message over TP protocol. In case of an error, the function J1939Dcm\_CopyRxData shall

J1939DCM\_E\_INVALID\_STATE shall be triggered if the configuration parameter

J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled, the function

return BUFREQ\_E\_NOT\_OK. Further a call to DET with parameter

**[SWS\_J1939Dcm\_00154]**⌈ If the configuration parameter

J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled.⌋ ()

J1939Dcm\_CopyRxData shall check if the id parameter is not configured

In case of an error, the function J1939Dcm\_CopyRxData shall return with

info Provides the source buffer (SduDataPtr) and the number of bytes to be copied (SduLength).

SduDataPtr may be a NULL\_PTR.

An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the

BUFREQ\_E\_NOT\_OK: Data was not copied because an

**[SWS\_J1939Dcm\_00103]** ⌈

*Service ID[hex]:* 0x44

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* J1939Dcm.h

**[SWS\_J1939Dcm\_00186]** ⌈ When the API J1939Dcm\_StartOfReception is invoked with TpSduLength equal to 0, the value BUFREQ\_E\_NOT\_OK shall be returned and

48 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

(J1939DcmRxPduId) on any DMx message (J1939DcmDiagnosticMessageSupport).

BUFREQ\_E\_NOT\_OK and without any effect and shall report the error to the Default

<span id="page-48-0"></span>Error Tracer with the error code J1939DCM\_E\_INVALID\_PDU\_SDU\_ID.⌋ ()

**8.4.6 J1939Dcm\_TpRxIndication**

*Service name:* J1939Dcm\_TpRxIndication

)

None

*Syntax:* void J1939Dcm\_TpRxIndication(

PduIdType id,

*Parameters (in):* id Identification of the received I-PDU.

result Result of the reception.

*Description:* Called after an I-PDU has been received via the TP API, the result indicates

**[SWS\_J1939Dcm\_00142]**⌈ The function J1939Dcm\_ TpRxIndication shall check if

TpRxIndication shall return without any effect. Further a call to DET with parameter J1939DCM\_E\_INVALID\_STATE shall be triggered if the configuration parameter

[**SWS\_J1939Dcm\_00156**]⌈ If the configuration parameter J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled, the function J1939Dcm\_TpRxIndication shall check if the id parameter is not configured (J1939DcmRxPduId) on any DMx message (J1939DcmDiagnosticMessageSupport). In case of an error, the function J1939Dcm\_TpRxIndication shall return and without any effect and shall report the

whether the transmission was successful or not.

it is called out of context i.e. if the J1939Dcm is currently receiving a response

message over TP protocol. In case of an error, the function J1939Dcm\_

J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled.⌋ ()

error to the Default Error Tracer with the error code

*Syntax:* BufReq\_ReturnType J1939Dcm\_CopyTxData( PduIdType id,

> const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

<span id="page-48-1"></span>J1939DCM\_E\_INVALID\_PDU\_SDU\_ID.⌋ ()

**8.4.7 J1939Dcm\_CopyTxData**

*Service name:* J1939Dcm\_CopyTxData

)

**[SWS\_J1939Dcm\_00105]** ⌈

Std\_ReturnType result

**[SWS\_J1939Dcm\_00104]** ⌈

*Service ID[hex]:* 0x45

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* J1939Dcm.h

49 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned.

An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for

TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will

TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

the upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp) to determine the size of the following CFs.

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request

id Identification of the transmitted I-PDU.

error recovery.

be confirmed later.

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

info Provides the destination buffer (SduDataPtr) and the number of bytes to be copied (SduLength).

The lower layer module may retry the call.

to retransmit data after transmission problems.

must point to a valid RetryInfoType element.

SduDataPtr may be a NULL\_PTR. retry This parameter is used to acknowledge transmitted data or

*Service ID[hex]:* 0x43

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

*Return value:*

⌋ ()

None

by availableDataPtr.

*Available via:* J1939Dcm.h

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

50 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

**[SWS\_J1939Dcm\_00143]**⌈ The function J1939Dcm\_CopyTxData shall check if it is

message over TP protocol. In case of an error, the function J1939Dcm\_CopyTxData

called out of context i.e. if the J1939Dcm is currently transmiting a response

shall return BUFREQ\_E\_NOT\_OK. Further a call to DET with parameter

J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled.⌋ ()

J1939Dcm\_CopyTxData shall check if the id parameter is not configured

In case of an error, the function J1939Dcm\_CopyTxData shall return with

<span id="page-50-0"></span>Error Tracer with the error code J1939DCM\_E\_INVALID\_PDU\_SDU\_ID.⌋()

Std\_ReturnType result

result Result of the transmission of the I-PDU.

*Description:* This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful or not.

J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled, the function J1939Dcm\_TpTxConfirmation shall check if the id parameter is not configured

In case of an error, the function J1939Dcm\_TpTxConfirmation shall return and

(J1939DcmTxPduId) on any DMx message (J1939DcmDiagnosticMessageSupport).

without any effect and shall report the error to the Default Error Tracer with the error

**[SWS\_J1939Dcm\_00161]**⌈ The function J1939Dcm\_TpTxConfirmation shall check if it is called out of context i.e. if the J1939Dcm is currently transmitting a response

J1939Dcm\_TpTxConfirmation shall return and without any effect. Further a call to DET with parameter J1939DCM\_E\_INVALID\_STATE shall be triggered if the

configuration parameter J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is

**[SWS\_J1939Dcm\_00158]**⌈ If the configuration parameter

**8.4.8 J1939Dcm\_TpTxConfirmation**

*Service name:* J1939Dcm\_TpTxConfirmation

)

None

*Syntax:* void J1939Dcm\_TpTxConfirmation( PduIdType id,

*Parameters (in):* id Identification of the transmitted I-PDU.

**[SWS\_J1939Dcm\_00160]**⌈ If the configuration parameter

message over TP protocol. In case of an error, the function

code J1939DCM\_E\_INVALID\_PDU\_SDU\_ID.⌋()

**[SWS\_J1939Dcm\_00106]** ⌈

*Service ID[hex]:* 0x48

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

enabled.⌋ ()

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* J1939Dcm.h

J1939DCM\_E\_INVALID\_STATE shall be triggered if the configuration parameter

J1939DcmDevErrorDetect [**[ECUC\\_J1939Dcm\\_00003 :](#page-60-1)** ] is enabled, the function

(J1939DcmTxPduId) on any DMx message (J1939DcmDiagnosticMessageSupport).

BUFREQ\_E\_NOT\_OK and without any effect and shall report the error to the Default

51 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

<span id="page-51-0"></span>**8.4.9 Call-back notifications from DEM** 

<span id="page-51-4"></span>**8.4.9.1 J1939Dcm\_DemTriggerOnDTCStatus**

*Service name:* J1939Dcm\_DemTriggerOnDTCStatus

*Syntax:* void J1939Dcm\_DemTriggerOnDTCStatus( uint32 DTC, uint8 ClientId

*Parameters (in):* DTC Diagnostic Trouble Code in UDS format.

*Reentrancy:* Re-entrant for different ClientIDs, Non re-entrant for same ClientId.

*Description:* Trigger for DM01 message that a UDS status change has happened.

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameters. All functions shall be non-

*Description:* Main function of the J1939 Diagnostic Communication Manager. Used for

**[SWS\_J1939Dcm\_00108]**⌈ The frequency of invocations of J1939Dcm\_MainFunction is determined by the configuration parameter

scheduling purposes and timeout supervision.

In this chapter all external interfaces required from other modules are listed.

ClientId DemClientId value that references the fault memory assigned to the DTC.

**[SWS\_J1939Dcm\_00122]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

<span id="page-51-1"></span>⌋ ()

<span id="page-51-2"></span>reentrant.

⌋ ()

*Sync/Async:* Synchronous

)

None

*Available via:* J1939Dcm\_Dem.h

**8.5 Scheduled functions**

**8.5.1 J1939Dcm\_MainFunction**

*Service name:* J1939Dcm\_MainFunction

)

*Available via:* SchM\_J1939Dcm.h

<span id="page-51-3"></span>J1939DcmMainFunctionPeriod. ⌋ ()

**8.6 Expected Interfaces**

*Syntax:* void J1939Dcm\_MainFunction( void

**[SWS\_J1939Dcm\_00107]** ⌈

*Service ID[hex]:* 0x04

52 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

This chapter defines all external interfaces which are required to fulfill a mandatory

*Description*

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has been

This chapter defines all external interfaces which are required to fulfill an optional

BswM\_J1939DcmBroadcastStatus BswM\_J1939Dcm.h This API tells the BswM the desired

Dem\_J1939DcmClearDTC Dem\_J1939Dcm.h Clears the status of all event(s)

Dem\_J1939DcmFirstDTCwithLampStatus Dem\_J1939Dcm.h The function sets the filter to the first

Dem\_J1939DcmGetNextDTCwithLampStatus Dem\_J1939Dcm.h Gets the next filtered J1939 DTC for

Dem\_J1939DcmGetNumberOfFilteredDTC Dem\_J1939Dcm.h Gets the number of currently filtered

Dem\_J1939DcmReadDiagnosticReadiness1 Dem\_J1939Dcm.h Service to report the value of

Dem\_J1939DcmReadDiagnosticReadiness2 Dem\_J1939Dcm.h Service to report the value of

Dem\_J1939DcmReadDiagnosticReadiness3 Dem\_J1939Dcm.h Service to report the value of

Dem\_J1939DcmGetNextFilteredDTC Dem\_J1939Dcm.h Gets the next filtered J1939 DTC. Dem\_J1939DcmGetNextFilteredRatio Dem\_J1939Dcm.h Gets the next filtered Ratio. Dem\_J1939DcmGetNextFreezeFrame Dem\_J1939Dcm.h Gets next freeze frame data. The

Dem\_J1939DcmGetNextSPNInFreezeFrame Dem\_J1939Dcm.h Gets next SPN.

*API function Header File Description*

configured then this callout shall be called.

<span id="page-52-0"></span>**8.6.1 Mandatory Interfaces**

functionality of the module.

**[SWS\_J1939Dcm\_00199]** ⌈

**8.6.2 Optional Interfaces**

functionality of the module.

**[SWS\_J1939Dcm\_00132]** ⌈

<span id="page-52-1"></span>⌋ ()

*API function Header* 

*File*

53 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

Dem\_J1939DcmSetDTCFilter Dem\_J1939Dcm.h The function sets the DTC filter for a

Manager for SAE J1939 AUTOSAR CP Release 4.4.0

communication status of the available networks. The status will typically be activated via COM I-

related to the specified DTC(s), as well as all associated event memory

DM31 including current LampStatus.

PDU group switches.

entries for these event(s).

applicable DTC for the DM31 response for a specific node.

function stores the data in the

Diagnostic Readiness 1 (DM05)

Diagnostic Readiness 2 (DM21)

Diagnostic Readiness 3 (DM26)

specific node and returns the composite lamp status of the filtered

provided DestBuffer.

DTCs set by the function Dem\_J1939DcmSetDTCFilter.

computed by the Dem.

computed by the Dem.

computed by the Dem.

filter for a specific node.

Acknowledgement PG.

transport protocol module.

a specific node and returns the corresponding Ignition Cycle Counter and General Denominator.

reception of a PDU in a lower layer

transmission of a PDU in a lower layer communication module.

DTCs.

errors.

Dem\_J1939DcmSetFreezeFrameFilter Dem\_J1939Dcm.h The function sets the FreezeFrame

Dem\_J1939DcmSetRatioFilter Dem\_J1939Dcm.h The function sets the Ratio filter for

PduR\_J1939DcmCancelReceive PduR\_J1939Dcm.h Requests cancellation of an ongoing

PduR\_J1939DcmCancelTransmit PduR\_J1939Dcm.h Requests cancellation of an ongoing

PduR\_J1939DcmTransmit PduR\_J1939Dcm.h Requests transmission of a PDU.

**[SWS\_J1939Dcm\_00167]**⌈ The parameter "broadcast" of J1939Rm\_SendAck shall

Background: The ACKM message is never sent as response to a broadcast request. This is precluded by SAE J1939-21 for negative acknowledgements, and by SAE

⌈ The parameter "extIdInfo" of J1939Rm\_SendAck shall always be set to

<span id="page-53-0"></span>J1939-73 for positive acknowledgements of DM3, DM11, and DM55.

The *J1939Dcm Service Component* shall provide the port interface *J1939Dcm\_CalibrationInformation*, if DM19 is configured (refer

<span id="page-53-1"></span>The J1939Dcm does not have any configurable interfaces.

⌋ ()

always be set to FALSE.⌋ ()

**[SWS\_J1939Dcm\_00187]**

**8.6.3 Configurable interfaces**

<span id="page-53-2"></span>**8.7.1 Client-Server-Interfaces**

**8.7.1.1 J1939Dcm\_CalibrationInformation**

**8.7 Service Interfaces**

**[SWS\_J1939Dcm\_00097]** ⌈

NULL\_PTR.⌋ ()

Det\_ReportError Det.h Service to report development

J1939Rm\_SendAck J1939Rm.h Requests transmission of an

54 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

**[ECUC\\_J1939Dcm\\_00042 :](#page-70-1)** J1939DcmDmxSupport == J1939DcmDm19Support).

Name J1939Dcm\_CalibrationInformation

J1939DcmDm19Support

1 E\_NOT\_READY

CalibrationVerificationNumber

CalibrationID

E\_NOT\_READY

<span id="page-54-0"></span>**8.7.2 Implementation Data Types**

**8.7.2.1 CalibrationIDArrayType**

0 E\_OK

2 E\_NEXT

GetCalibrationVerificationNumber

{ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmNode/

J1939DcmDiagnosticMessageSupport.J1939DcmDmxSupport)} ==

Comment --

Variation --

Comment --

Variation --

E\_OK E\_OK is used if the CVN calculation is finished and

E\_NEXT E\_NEXT is used if the CVN calculation is finished, but not all CVNs returned yet.

completed.

again.

Direction OUT

Direction OUT

Type CalibrationIDArrayType

E\_NOT\_READY is used if the CVN calculation is not finished yet. The tool needs to send the request

Type uint32

Comment --

Variation

Possible Errors

Operations

Comments --

Variation --

Parameters

Possible Errors

⌋ ()

IsService true

55 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

The *J1939Dcm Service Component* shall provide the implementation data type CalibrationIDArrayType, if DM19 is configured (refer **[ECUC\\_J1939Dcm\\_00042 :](#page-70-1)** 

Kind Array Element type uint8

J1939DcmDmxSupport == J1939DcmDm19Support).

Name CalibrationIDArrayType

Available via Rte\_J1939Dcm\_Type.h

<span id="page-55-1"></span>**8.7.3.1 J1939Dcm\_CalibrationInformation**

Name J1939Dcm\_CalibrationInformation

J1939DcmDm19Support

The J1939Dcm Service Component shall provide the port prototype J1939Dcm\_CalibrationInformation, if DM19 is configured (refer

Kind RequiredPort Interface J1939Dcm\_CalibrationInformation

{ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmNode/

**[ECUC\\_J1939Dcm\\_00042 :](#page-70-1)** J1939DcmDmxSupport == J1939DcmDm19Support).

Description Port to retrieve the Calibration Verification Numbers (CVNs) from the application.

J1939DcmDiagnosticMessageSupport.J1939DcmDmxSupport)} ==

Size 16 Elements

**[SWS\_J1939Dcm\_00136]** ⌈

Description --

Variation --

**[SWS\_J1939Dcm\_00137]** ⌈

<span id="page-55-0"></span>⌋ ()

**8.7.3 Ports**

Variation

⌋ ()

56 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

<span id="page-56-0"></span>**9 Sequence diagrams**

This version of the J1939 SWS does not include sequence diagrams.

57 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

<span id="page-57-0"></span>**10 Configuration specification**

Diagnostic Communication Manager.

**10.1How to read this chapter**

described in chapters [7](#page-15-0) and [7.](#page-15-0)

**10.2Containers and configuration parameters**

<span id="page-57-1"></span>Manager

<span id="page-57-2"></span>SWS\_BSWGeneral.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification section 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Section 10.2 specifies the structure (containers) and the parameters of the J1939

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following sections summarize all configuration parameters of the J1939 Diagnostic Communication Manager. The detailed meaning of the parameters is

Section 10.3 specifies published information of the J1939 Diagnostic Communication

intend to leave section 10.1 in the specification to guarantee comprehension.

58 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

J1939DcmVersionInfoApi: EcucBooleanParamDef defaultValue = false J1939DcmDevErrorDetect: EcucBooleanParamDef defaultValue = false J1939DcmMainFunctionPeriod: EcucFloatParamDef

> max = INF min = 0

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 65535

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = 20

+parameter

+parameter

+parameter

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmMaxDTCsPerMainFunction: EcucIntegerParamDef

J1939DcmMaxFreezeFramesPerMainFunction: EcucIntegerParamDef

J1939DcmMaxRatiosPerMainFunction: EcucIntegerParamDef

> J1939DcmCommonBufferSize: EcucIntegerParamDef

J1939DcmDM01BufferSize: EcucIntegerParamDef

J1939DcmDM01MaxDTCs: EcucIntegerParamDef

J1939DcmDM35BufferSize: EcucIntegerParamDef

J1939Dcm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

59 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

J1939DcmConfigSet: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

+container

<span id="page-59-0"></span>**10.2.1 J1939Dcm**

*Module Name J1939Dcm*

J1939DcmConfigSet: EcucParamConfContainerDef

<span id="page-59-1"></span>**10.2.2 J1939DcmConfigSet**

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_J1939Dcm\_00009 :** 

*Container Name* J1939DcmConfigSet

lowerMultiplicity = 1 upperMultiplicity = 1

*Post-Build Variant Support* true

*Included Containers* 

*SWS Item* **ECUC\_J1939Dcm\_00005 :** 

*Module Description* The SAE J1939 Dcm module

*Container Name Multiplicity Scope / Dependency* 

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

J1939DcmConfigSet 1 This container contains the configuration parameters and sub

J1939DcmGeneral 1 Contains the general configuration parameters of the module.

+subContainer

+subContainer

+subContainer

+subContainer

containers of the AUTOSAR J1939Dcm module.

J1939DcmNode: EcucParamConfContainerDef

J1939DcmChannel: EcucParamConfContainerDef

J1939DcmProcessingConditions: EcucParamConfContainerDef

J1939DcmDspExternalSRDataElementClass: EcucChoiceContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

60 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

J1939DcmChannel 1..\* Contains the J1939DcmChannel parameters. J1939DcmDspExternalSRDataElementClas 0..1 This container defines the source of data in a

*Description* This container contains the configuration parameters and sub containers of

the AUTOSAR J1939Dcm module.

*Container Name Multiplicity Scope / Dependency* 

This container shall contain either one

arbitration functionality of the J1939Dcm

J1939DcmDataElementInstance

target of data in a required port which shall be

J1939DcmSubElementInDataElementInstance

J1939DcmSubElementInImplDataElementInstance

s provided port which shall be read respectively the

J1939DcmNode 1..\* Contains the parameters for the support of a

*Description* Contains the general configuration parameters of the module.

<span id="page-60-1"></span>*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

true: detection and notification is enabled.

false: detection and notification is disabled.

*Description* Size of common buffer (in Bytes). The buffer size should be as large as the longest command or response message.

<span id="page-60-0"></span>**10.2.3 J1939DcmGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Parent Container* J1939DcmGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Dcm\_00001 :** 

*SWS Item* **ECUC\_J1939Dcm\_00040 :**  *Name* J1939DcmCommonBufferSize

*Container Name* J1939DcmGeneral

*Parent Container* J1939DcmGeneral

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Dcm\_00003 :**  *Name* J1939DcmDevErrorDetect

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

J1939DcmProcessingConditions 0..1 This container contains the configuration for mode

written.

OR

OR

reference.

logical J1939 node.

61 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Range* 1 .. 255 *Default value* 20 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 1 .. 65535

*Parent Container* J1939DcmGeneral

*Type* EcucIntegerParamDef

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Parent Container* J1939DcmGeneral

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Dcm\_00073 :**  *Name* J1939DcmDM35BufferSize

*SWS Item* **ECUC\_J1939Dcm\_00050 :**  *Name* J1939DcmDM01MaxDTCs

*Parent Container* J1939DcmGeneral

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Dcm\_00041 :**  *Name* J1939DcmDM01BufferSize

*Description* Size of DM01 buffer (in Bytes). The buffer size should be as large as the

*Pre-compile time* X All Variants

*Description* Configuration value of limitation of maximum DTCs to be reported in the

*Description* Size of DM35 buffer (in Bytes). The buffer size should be as large as the

longest DM35 response message.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

longest DM01 response message.

*Link time* -- *Post-build time* --

<span id="page-61-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

DM01 message.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

62 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* ]0 .. INF[

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 1 .. 255 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 1 .. 255 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Parent Container* J1939DcmGeneral

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Dcm\_00007 :** 

cycle.

*Multiplicity Configuration* 

*Parent Container* J1939DcmGeneral

*Type* EcucIntegerParamDef

*Parent Container* J1939DcmGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_J1939Dcm\_00004 :**  *Name* J1939DcmMainFunctionPeriod

*SWS Item* **ECUC\_J1939Dcm\_00006 :** 

*Name* J1939DcmMaxDTCsPerMainFunction

*Description* Call cycle in seconds of J1939Dcm\_MainFunction.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Maximum threshold of DTCs filtered in a single MainFunction cycle.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Maximum threshold of FreezeFrames filtered in a single MainFunction

*Value Configuration Class Pre-compile time* X All Variants

*Name* J1939DcmMaxFreezeFramesPerMainFunction

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

63 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_J1939Dcm\_00008 :** 

*Parent Container* J1939DcmGeneral

*Type* EcucIntegerParamDef

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 1 .. 255 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_J1939Dcm\_00002 :**  *Name* J1939DcmVersionInfoApi *Parent Container* J1939DcmGeneral

*Type* EcucBooleanParamDef

*Multiplicity Configuration* 

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* J1939DcmMaxRatiosPerMainFunction

*Description* Maximum threshold of Ratios filtered in a single MainFunction cycle.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling version info API support.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

64 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

+parameter

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

EcucEnumerationLiteralDef

J1939DCM\_J1922: EcucEnumerationLiteralDef

J1939DCM\_J1939\_NETWORK\_1: EcucEnumerationLiteralDef

J1939DCM\_J1939\_NETWORK\_2: EcucEnumerationLiteralDef

J1939DCM\_ISO9141: EcucEnumerationLiteralDef

J1939DCM\_J1850: EcucEnumerationLiteralDef

J1939DCM\_OTHER: EcucEnumerationLiteralDef

J1939DCM\_J1939\_NETWORK\_3: EcucEnumerationLiteralDef

J1939DCM\_J1939\_NETWORK\_4: EcucEnumerationLiteralDef

J1939DCM\_PROPRIETARY\_NETWORK\_1: EcucEnumerationLiteralDef

J1939DCM\_PROPRIETARY\_NETWORK\_2: EcucEnumerationLiteralDef

communications port.

communication port.

J1939DcmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939DcmComMChannelRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

EcucEnumerationParamDef J1939DCM\_J1587:

+literal

+literal

+literal

+literal

+destination

+literal

+literal

+literal

+literal

+literal

+literal

+literal

J1939DcmBusType:

+reference

+parameter

<span id="page-64-0"></span>**10.2.4 J1939DcmChannel**

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_J1939Dcm\_00011 :** 

*Description* Contains the J1939DcmChannel parameters.

*Container Name* J1939DcmChannel

*SWS Item* **ECUC\_J1939Dcm\_00039 :** 

*Type* EcucEnumerationParamDef

*Description* Identifies the communication port

*Name* J1939DcmBusType *Parent Container* J1939DcmChannel

65 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

J1939DCM\_J1587 Identifies the J1587

*Range* J1939DCM\_ISO9141 Identifies the ISO 9141

Manager for SAE J1939 AUTOSAR CP Release 4.4.0

> ComMChannelId: EcucIntegerParamDef symbolicNameValue = true max = 255 min = 0

J1939DCM\_J1850 Identifies the J1850

J1939DCM\_J1922 Identifies the J1922

J1939DCM\_OTHER Identifies the "Other,

J1939DCM\_PROPRIETARY\_NETWORK\_1 Identifies the Proprietary

J1939DCM\_PROPRIETARY\_NETWORK\_2 Identifies the Proprietary

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

scope: local

*Parent Container* J1939DcmChannel

*SWS Item* **ECUC\_J1939Dcm\_00038 :**  *Name* J1939DcmComMChannelRef

*Description* Reference to the ComMChannel.

*Type* Symbolic name reference to [ ComMChannel ]

J1939DCM\_J1939\_NETWORK\_1 Identifies the J1939 Network #1,

J1939DCM\_J1939\_NETWORK\_2 Identifies the J1939 Network #2

J1939DCM\_J1939\_NETWORK\_3 Identifies the J1939 Network #3

J1939DCM\_J1939\_NETWORK\_4 Identifies the J1939 Network #4

66 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

Manager for SAE J1939 AUTOSAR CP Release 4.4.0

communication port.

communication port.

communication port.

communication port.

communication port.

communication port.

Manufacture Specified Port"

Network #1 communication port.

Network #2 communication port.

Primary Vehicle Network communication port.

J1939DcmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939DcmRxPduId: EcucIntegerParamDef

J1939DcmTxPduId: EcucIntegerParamDef

J1939DcmRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939DcmTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 symbolicNameValue = true

+parameter

+parameter

+parameter

+reference

+destination

min = 0 max = 65535 symbolicNameValue = true

J1939NmNodeId: EcucIntegerParamDef min = 0 max = 255 symbolicNameValue = true

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

+reference

+subContainer

+subContainer

+destination

+destination

J1939DcmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmDiagnosticMessageSupportChannelRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

DemUserDefinedMemory: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 30

+parameter

J1939DcmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmDcmUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

*Description* Contains the parameters for the support of a logical J1939 node.

*Description* Defines the SPNs available in data stream for use in DM24.

DemClient: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

J1939DcmNmNodeRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939DcmSPNsInDataStream: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = \* min = 0 max = 524287

+parameter

+reference

+reference

J1939DcmDiagnosticMessageSupport: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939DcmServiceOnlyDTCsMemoryDestinationRef: EcucReferenceDef

J1939DcmNodeRmUserRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939DcmDemClientRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

*SWS Item* **ECUC\_J1939Dcm\_00010 :** 

*SWS Item* **ECUC\_J1939Dcm\_00047 :**  *Name* J1939DcmSPNsInDataStream

+reference

<span id="page-66-0"></span>**10.2.5 J1939DcmNode**

*Configuration Parameters* 

*Multiplicity* 0..\*

*Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Container Name* J1939DcmNode

*Parent Container* J1939DcmNode

*Range* 0 .. 524287

*Type* EcucIntegerParamDef

+reference

+subContainer

J1939DcmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

67 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

Manager for SAE J1939 AUTOSAR CP Release 4.4.0

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-67-0"></span>*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Reference to the J1939RmUser used by J1939Dcm.

*Type* Symbolic name reference to [ J1939RmDcmUser ]

*Name* J1939DcmServiceOnlyDTCsMemoryDestinationRef

*Type* Symbolic name reference to [ DemUserDefinedMemory ]

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the corresponding Dem Client.

*Description* Reference to the corresponding J1939Nm node.

*Type* Symbolic name reference to [ J1939NmNode ]

*Type* Symbolic name reference to [ DemClient ]

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* J1939DcmNode

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* J1939DcmNode

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* J1939DcmNode

*SWS Item* **ECUC\_J1939Dcm\_00072 :**  *Name* J1939DcmDemClientRef

*SWS Item* **ECUC\_J1939Dcm\_00013 :**  *Name* J1939DcmNmNodeRef *Parent Container* J1939DcmNode

*SWS Item* **ECUC\_J1939Dcm\_00049 :**  *Name* J1939DcmNodeRmUserRef

*SWS Item* **ECUC\_J1939Dcm\_00051 :** 

*Class* 

68 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

*Description* Reference to the user defined memory used for the Service Only DTCs handled by DM53, DM54, and DM55.

dependency: The referenced event memory shall be assigned to the

DemEventMemorySet of the DemClient referenced by

message support

*Link time* -- *Post-build time* --

t 1..\* Contains parameters to configure the diagnostic

DemUserDefinedMemory is changed to DemEventMemory. If the RFC#72884 is

J1939DcmDemClientRef.

Remark for implementation: According to RFC#72884, the reference to

*Container Name Multiplicity Scope / Dependency* 

*Scope / Dependency* scope: local

J1939DcmDiagnosticMessageSuppor

implemented, this should be renamed.

*Included Containers* 

69 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

J1939DcmDiagnosticMessageSupport: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939DCM\_DM01\_SUPPORT: EcucEnumerationLiteralDef

J1939DcmDmxSupport: EcucEnumerationParamDef

> J1939DCM\_DM03\_SUPPORT: EcucEnumerationLiteralDef

> J1939DCM\_DM05\_SUPPORT: EcucEnumerationLiteralDef

> J1939DCM\_DM07\_SUPPORT: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

J1939DCM\_DM09\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM11\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM13\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM15\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM17\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM19\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM21\_SUPPORT: EcucEnumerationLiteralDef J1939DCM\_DM23\_SUPPORT: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

J1939DCM\_DM25\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM27\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM29\_SUPPORT: EcucEnumerationLiteralDef J1939DCM\_DM31\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM35\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM37\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM39\_SUPPORT: EcucEnumerationLiteralDef J1939DCM\_DM41\_SUPPORT: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

J1939DCM\_DM43\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM45\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM47\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM49\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM51\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM53\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM55\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM57\_SUPPORT: EcucEnumerationLiteralDef

+destination

J1939DcmDiagnosticMessageModeRuleRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

J1939DCM\_DM33\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM02\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM04\_SUPPORT: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

J1939DCM\_DM06\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM08\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM10\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM12\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM14\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM16\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM18\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM20\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM22\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM24\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM26\_SUPPORT: EcucEnumerationLiteralDef J1939DCM\_DM28\_SUPPORT: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

J1939DCM\_DM30\_SUPPORT: EcucEnumerationLiteralDef J1939DCM\_DM32\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM34\_SUPPORT: EcucEnumerationLiteralDef J1939DCM\_DM36\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM38\_SUPPORT: EcucEnumerationLiteralDef J1939DCM\_DM40\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM42\_SUPPORT: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

J1939DCM\_DM44\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM46\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM48\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM50\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM52\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM54\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM56\_SUPPORT: EcucEnumerationLiteralDef

70 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

+literal

+literal

+literal

+literal

+literal

+literal

J1939DcmModeRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

Codes

DTCs

DTCs

Trouble Codes

Monitored Test

for Active DTCs

Active DTCs

for Previously Active DTCs

continuously Monitored Systems

System Test Identifiers Support

Active and Previously Active DTC

J1939DCM\_DM02\_SUPPORT DM02: Previously Active Diagnostic

J1939DCM\_DM03\_SUPPORT DM03: Diagnostic Data Clear/Reset

J1939DCM\_DM07\_SUPPORT DM07: Command Non-continuously

J1939DCM\_DM09\_SUPPORT DM09: Oxygen Sensor Test Results J1939DCM\_DM10\_SUPPORT DM10: Non-continuously Monitored

J1939DCM\_DM11\_SUPPORT DM11: Diagnostic Data Clear/Reset

J1939DCM\_DM12\_SUPPORT DM12: Emissions Related Active

J1939DCM\_DM13\_SUPPORT DM13: Stop Start Broadcast J1939DCM\_DM14\_SUPPORT DM14: Memory Access Request J1939DCM\_DM15\_SUPPORT DM15: Memory Access Response J1939DCM\_DM16\_SUPPORT DM16: Binary Data Transfer J1939DCM\_DM17\_SUPPORT DM17: Boot Load Data J1939DCM\_DM18\_SUPPORT DM18: Data Security

J1939DCM\_DM19\_SUPPORT DM19: Calibration Information J1939DCM\_DM20\_SUPPORT DM20: Monitor Performance Ratio J1939DCM\_DM21\_SUPPORT DM21: Diagnostic Readiness 2 J1939DCM\_DM22\_SUPPORT DM22: Individual Clear/Reset of

J1939DCM\_DM23\_SUPPORT DM23: Emission Related Previously

J1939DCM\_DM25\_SUPPORT DM25: Expanded Freeze Frame J1939DCM\_DM26\_SUPPORT DM26: Diagnostic Readiness 3 J1939DCM\_DM27\_SUPPORT DM27: All Pending DTCs J1939DCM\_DM28\_SUPPORT DM28: Permanent DTCs J1939DCM\_DM29\_SUPPORT DM29: Regulated DTC Counts

J1939DCM\_DM08\_SUPPORT DM08: Test Results for Non-

J1939DCM\_DM04\_SUPPORT DM04: Freeze Frame Parameters J1939DCM\_DM05\_SUPPORT DM05: Diagnostic Readiness 1 J1939DCM\_DM06\_SUPPORT DM06: Emission Related Pending

<span id="page-70-0"></span>**10.2.6 J1939DcmDiagnosticMessageSupport**

*Container Name* J1939DcmDiagnosticMessageSupport

*Description* This parameter is used to identify the actual DMx message.

*Description* Contains parameters to configure the diagnostic message support

*Range* J1939DCM\_DM01\_SUPPORT DM01: Active Diagnostic Trouble

*SWS Item* **ECUC\_J1939Dcm\_00014 :** 

*Parent Container* J1939DcmDiagnosticMessageSupport

<span id="page-70-1"></span>*SWS Item* **ECUC\_J1939Dcm\_00042 :**  *Name* J1939DcmDmxSupport

*Type* EcucEnumerationParamDef

*Configuration Parameters* 

*Multiplicity* 1

71 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

J1939DCM\_DM24\_SUPPORT DM24: SPN Support

Level Exceedance

- Vehicle (HRWV)

- System (HRWS)

System (HCMI)

Counts (HB1C)

Active

Active

Active

Active

Only DTCs

Certification Information

J1939DCM\_DM30\_SUPPORT DM30: Scaled Test Results J1939DCM\_DM31\_SUPPORT DM31: DTC to Lamp Association J1939DCM\_DM32\_SUPPORT DM32: Regulated Exhaust Emission

J1939DCM\_DM34\_SUPPORT DM34: NTE Status

J1939DCM\_DM33\_SUPPORT DM33: Emission Increasing Auxiliary

J1939DCM\_DM37\_SUPPORT DM37: Harmonized Roadworthiness

J1939DCM\_DM35\_SUPPORT iDM35: Immediate Fault Status J1939DCM\_DM36\_SUPPORT DM36: Harmonized Roadworthiness

J1939DCM\_DM38\_SUPPORT DM38: Harmonized Global

J1939DCM\_DM39\_SUPPORT DM39: Harmonized Cumulative

J1939DCM\_DM40\_SUPPORT DM40: Harmonized B1 Failure

J1939DCM\_DM42\_SUPPORT DM42: DTCs - A, Confirmed and

J1939DCM\_DM43\_SUPPORT DM43: DTCs - A, Previously Active

J1939DCM\_DM45\_SUPPORT DM45: DTCs - B1, Confirmed and

J1939DCM\_DM46\_SUPPORT DM46: DTCs - B1, Previously Active

J1939DCM\_DM48\_SUPPORT DM48: DTCs - B2, Confirmed and

J1939DCM\_DM49\_SUPPORT DM49: DTCs - B2, Previously Active

J1939DCM\_DM51\_SUPPORT DM51: DTCs - C, Confirmed and

J1939DCM\_DM52\_SUPPORT DM52: DTCs - C, Previously Active J1939DCM\_DM53\_SUPPORT DM53: Active Service Only DTCs J1939DCM\_DM54\_SUPPORT DM54: Previously Active Service

J1939DCM\_DM55\_SUPPORT DM55: Clear All Service Only DTCs

J1939DCM\_DM41\_SUPPORT DM41: DTCs - A, Pending

J1939DCM\_DM44\_SUPPORT DM44: DTCs - B1, Pending

J1939DCM\_DM47\_SUPPORT DM47: DTCs - B2, Pending

J1939DCM\_DM50\_SUPPORT DM50: DTCs - C, Pending

J1939DCM\_DM56\_SUPPORT DM56: Engine Emissions

J1939DCM\_DM57\_SUPPORT DM57: OBD Information

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Post-Build Variant Value* false

*Multiplicity* 0..1

scope: local

*SWS Item* **ECUC\_J1939Dcm\_00070 :** 

*Name* J1939DcmDiagnosticMessageModeRuleRef *Parent Container* J1939DcmDiagnosticMessageSupport

DiagnosticMessage.

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

72 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

*Description* Reference to a J1939DcmModeRule which controls the execution of a

Manager for SAE J1939 AUTOSAR CP Release 4.4.0

Emission Control Device Active Time

Regulation Description (HGRD)

Continuous Malfunction Indicator -

*Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

> Contains parameters to configure the J1939DcmRxPdu. This PDU consumes meta data items of type CAN\_ID\_32 for

SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16, and

Contains parameters to configure the J1939DcmTxPdu. This PDU produces meta data items of type CAN\_ID\_32 for

SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16, and

PDUs received from CanIf, and of type

PDUs transmitted via CanIf, and of type

Contains parameters to configure the J1939DcmRxPdu.

received from CanIf, and of type SOURCE\_ADDRESS\_16,

This PDU consumes meta data items of type CAN\_ID\_32 for PDUs

TARGET\_ADDRESS\_16, and PRIORITY\_8 for PDUs received from

PRIORITY\_8 for PDUs received from J1939Tp.

PRIORITY\_8 for PDUs transmitted via J1939Tp.

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Post-build time* --

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Name* J1939DcmDiagnosticMessageSupportChannelRef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

*Description* Reference to J1939DcmChannel for which this diagnostic message is

POST-BUILD

POST-BUILD

*Type* Reference to [ J1939DcmModeRule ]

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

J1939DcmRxPdu 0..1

J1939DcmTxPdu 0..1

<span id="page-72-0"></span>**10.2.7 J1939DcmRxPdu**

*Container Name* J1939DcmRxPdu

*SWS Item* **ECUC\_J1939Dcm\_00046 :** 

J1939Tp.

*SWS Item* **ECUC\_J1939Dcm\_00048 :** 

*Parent Container* J1939DcmDiagnosticMessageSupport

supported.

*Type* Reference to [ J1939DcmChannel ]

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity Configuration* 

73 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

*SWS Item* **ECUC\_J1939Dcm\_00016 :** 

*SWS Item* **ECUC\_J1939Dcm\_00017 :** 

*Name* J1939DcmRxPduRef *Parent Container* J1939DcmRxPdu

*Type* Reference to [ Pdu ]

*Description* The I-PDU identifier used for communication with PduR.

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Reference to the global Pdu element in the Ecuc module.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Contains parameters to configure the J1939DcmTxPdu.

This PDU produces meta data items of type CAN\_ID\_32 for PDUs transmitted via CanIf, and of type SOURCE\_ADDRESS\_16,

TARGET\_ADDRESS\_16, and PRIORITY\_8 for PDUs transmitted via

*Name* J1939DcmRxPduId *Parent Container* J1939DcmRxPdu

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-73-0"></span>**10.2.8 J1939DcmTxPdu**

*Container Name* J1939DcmTxPdu

*SWS Item* **ECUC\_J1939Dcm\_00045 :** 

*SWS Item* **ECUC\_J1939Dcm\_00044 :** 

*Name* J1939DcmTxPduId *Parent Container* J1939DcmTxPdu

J1939Tp.

*Description* The I-PDU identifier used to identify the Tx message.

*Value Configuration Class Pre-compile time* X All Variants

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

74 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

*Link time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Post-build time* --

*Description* Reference to the global Pdu element in the Ecuc module.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

J1939DcmLogicalOperator: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmArgumentRef: EcucChoiceReferenceDef upperMultiplicity = \* lowerMultiplicity = 1 requiresIndex = true

J1939DcmConditionType: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 destinationType = MODE-DECLARATION

lowerMultiplicity = 0 upperMultiplicity = 1 destinationType = MODE-DECLARATION destinationContext = MODE-DECLARATION-GROUP-PROTOTYPE

J1939DcmSwcSRDataElementRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

+destination +reference

J1939DcmSwcSRDataElementValue: EcucChoiceContainerDef

+subContainer

<span id="page-74-0"></span>**10.2.9 J1939DcmProcessingConditions**

*Container Name Multiplicity Scope / Dependency* 

of the J1939Dcm

*SWS Item* **ECUC\_J1939Dcm\_00052 :**  *Container Name* J1939DcmProcessingConditions

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> J1939DCM\_AND: EcucEnumerationLiteralDef J1939DCM\_OR: EcucEnumerationLiteralDef

J1939DcmModeRuleNrcValue: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 1 max = 255

J1939DCM\_EQUALS: EcucEnumerationLiteralDef

J1939DCM\_GREATER\_THAN: EcucEnumerationLiteralDef J1939DCM\_GREATER\_OR\_EQUAL: EcucEnumerationLiteralDef

+literal

+literal +literal

+literal

+parameter

+literal

J1939DcmSwcModeRef: EcucInstanceReferenceDef

+literal

+literal +literal

destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE P-PORT-PROTOTYPE MODE-DECLARATION-GROUP-PROTOTYPE J1939DcmBswModeRef: EcucInstanceReferenceDef

> J1939DcmDspExternalSRDataElementClass: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> > +parameter

+subContainer

or an environmental conditions which can be used as

J1939DcmSwcSRDataElementPrimitive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1 J1939DcmSwcSRDataElementArray: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+choice

J1939DCM\_EQUALS\_NOT: EcucEnumerationLiteralDef

J1939DCM\_LESS\_OR\_EQUAL: EcucEnumerationLiteralDef J1939DCM\_LESS\_THAN: EcucEnumerationLiteralDef

J1939DcmSwcSRDataElementPrimitiveValue: EcucIntegerParamDef

J1939DcmSwcSRDataElementArrayElement: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939DcmSwcSRDataElementArrayElementIndex: EcucIntegerParamDef J1939DcmSwcSRDataElementArrayElementValue: EcucIntegerParamDef

+parameter +parameter

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*No Included Containers* 

+subContainer

+subContainer

*Configuration Parameters* 

*Included Containers* 

J1939DcmProcessingConditions: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

J1939DcmModeCondition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

+reference

+reference

+reference

+parameter

+parameter

J1939DcmModeRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*SWS Item* **ECUC\_J1939Dcm\_00043 :** 

*Name* J1939DcmTxPduRef *Parent Container* J1939DcmTxPdu

*Type* Reference to [ Pdu ]

75 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

J1939DcmModeCondition 1..\* This container contains the configuration of a mode condition

*Description* This container contains the configuration for mode arbitration functionality

One J1939DcmModeCondition shall contain either one J1939DcmSwcModeRef or one J1939DcmBswModeRef or

Please note that the J1939Dcm acts as well as mode

one J1939DcmBswModeRef might point to provided

In case of a configured J1939DcmSwcModeRef or

manager. Therefore the references J1939DcmSwcModeRef or

ModeDeclarationGroupPrototypes of the J1939Dcm itself as well as to provided ModeDeclarationGroupPrototypes of other

J1939DcmBswModeRef only the J1939DcmConditionType J1939DCM\_EQUALS or J1939DCM\_EQUALS\_NOT are

In case of J1939DcmSwcSRDataElementRef all literals of

This container contains the configuration of a mode rule which

J1939DcmModeConditions or other J1939DcmModeRules as

All arguments are processed with the operator defined by

Argument\_A AND Argument\_B AND Argument\_C

This container contains the configuration of a mode condition or an environmental conditions which can be used as argument in

J1939DcmSwcModeRef or one J1939DcmBswModeRef or one

Please note that the J1939Dcm acts as well as mode manager. Therefore the references J1939DcmSwcModeRef or one J1939DcmBswModeRef might point to provided ModeDeclarationGroupPrototypes of the

J1939Dcm itself as well as to provided ModeDeclarationGroupPrototypes

One J1939DcmModeCondition shall contain either one

of other Bsw Modules or software components.

In case of a configured J1939DcmSwcModeRef or

J1939DcmBswModeRef only the J1939DcmConditionType

In case of J1939DcmSwcSRDataElementRef all literals of

J1939DCM\_EQUALS or J1939DCM\_EQUALS\_NOT are applicable.

argument in J1939DcmModeRules.

one J1939DcmSwcSRDataElementRef.

Bsw Modules or software components.

J1939DcmConditionType are possible.

represents a logical expression with

DcmLogicalOperator, for instance:

applicable.

arguments.

J1939DcmModeRules.

J1939DcmSwcSRDataElementRef.

J1939DcmModeRule 1..\*

*Description* 

*Configuration Parameters* 

*SWS Item* **ECUC\_J1939Dcm\_00057 :**  *Name* J1939DcmConditionType

<span id="page-75-0"></span>**10.2.10 J1939DcmModeCondition**

*SWS Item* **ECUC\_J1939Dcm\_00071 :**  *Container Name* J1939DcmModeCondition

76 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

J1939DcmConditionType are possible.

*Description* This parameter specifies what kind of comparison that is made for the evaluation of

*Pre-compile time* X All Variants

*Description* This parameter references a mode of a ModeDeclarationGroupPrototype

*Pre-compile time* X All Variants

provided by a Basic Software Module used for the condition.

Please note that such ModeDeclarationGroupPrototype are owned by a Basic Software Module Description in the role providedModeGroup.

J1939DCM\_EQUALS\_NOT -- J1939DCM\_GREATER\_OR\_EQUAL -- J1939DCM\_GREATER\_THAN -- J1939DCM\_LESS\_OR\_EQUAL -- J1939DCM\_LESS\_THAN --

*Link time* -- *Post-build time* --

*Type* Instance reference to [ MODE-DECLARATION context: MODE-DECLARATION-GROUP-PROTOTYPE ]

> *Link time* -- *Post-build time* --

> *Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* J1939DcmModeCondition

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_J1939Dcm\_00059 :**  *Name* J1939DcmBswModeRef *Parent Container* J1939DcmModeCondition

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_J1939Dcm\_00058 :**  *Name* J1939DcmSwcModeRef *Parent Container* J1939DcmModeCondition

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency*  the mode condition.

*Range* J1939DCM\_EQUALS --

77 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Description* This parameter references a mode in a particular mode request port of a software component that is used for the condition.

> COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE P-PORT-PROTOTYPE MODE-DECLARATION-GROUP-PROTOTYPE ]

*Type* Instance reference to [ MODE-DECLARATION context: ROOT-SW-

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

It is possible to reference a S/R Receiver-Port to read physical values and compare (equal, greater, less,...) them with a configured value that is

<sup>1</sup>This container contains the configuration of a S/R

SR data element compare value.

0..1 This container contains the configuration of a primitive SR data element compare value.

*Link time* -- *Post-build time* --

*Type* Reference to [ J1939DcmDspExternalSRDataElementClass ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This container contains the configuration of a S/R compare value.

J1939DcmSwcSRDataElementArray 0..1 This container contains the configuration of a array

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

<span id="page-77-0"></span>**10.2.11 J1939DcmSwcSRDataElementValue**

*Choice container Name* J1939DcmSwcSRDataElementValue

<span id="page-77-1"></span>**10.2.12 J1939DcmSwcSRDataElementArray**

*Container Name* J1939DcmSwcSRDataElementArray

compare value.

*SWS Item* **ECUC\_J1939Dcm\_00076 :** 

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_J1939Dcm\_00074 :** 

defined by J1939DcmSwcSRDataElementValue.

*Pre-compile time* X All Variants

compare value.

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

J1939DcmSwcSRDataElementValu

J1939DcmSwcSRDataElementPrimitiv

*Configuration Parameters* 

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Container Choices* 

*Class* 

e

e

*SWS Item* **ECUC\_J1939Dcm\_00060 :**  *Name* J1939DcmSwcSRDataElementRef

*Description* Reference to environmental conditions.

*Parent Container* J1939DcmModeCondition

78 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

*Description* This container contains the configuration of a array SR data element

array element SR data element compare value.

*Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 ..

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* 

*No Included Containers* 

*Scope / Dependency* 

J1939DcmSwcSRDataElementArrayElemen

*SWS Item* **ECUC\_J1939Dcm\_00080 :** 

*SWS Item* **ECUC\_J1939Dcm\_00078 :** 

*SWS Item* **ECUC\_J1939Dcm\_00079 :** 

*Type* EcucIntegerParamDef

*Type* EcucIntegerParamDef

*Description* Index to an array SR data element.

*Container Name Multiplicity Scope / Dependency* 

<span id="page-78-0"></span>**10.2.13 J1939DcmSwcSRDataElementArrayElement**

element compare value.

*Name* J1939DcmSwcSRDataElementArrayElementIndex *Parent Container* J1939DcmSwcSRDataElementArrayElement

18446744073709551615

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* J1939DcmSwcSRDataElementArrayElementValue *Parent Container* J1939DcmSwcSRDataElementArrayElement *Description* Value of an array SR data element compare value.

18446744073709551615

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-78-1"></span>**10.2.14 J1939DcmSwcSRDataElementPrimitive**

*Container Name* J1939DcmSwcSRDataElementPrimitive

*SWS Item* **ECUC\_J1939Dcm\_00075 :** 

*Container Name* J1939DcmSwcSRDataElementArrayElement

t 0..\* This container contains the configuration of a

*Description* This container contains the configuration of a array element SR data

79 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

This container contains the configuration of a mode rule which represents

a logical expression with J1939DcmModeConditions or other

the expression only consists of a single condition this parameter shall not be used.

All arguments are processed with the operator defined by

Argument\_A AND Argument\_B AND Argument\_C

*Description* This parameter specifies the logical operator to be used in the logical expression. If

*Description* This container contains the configuration of a primitive SR data element

compare value.

*Name* J1939DcmSwcSRDataElementPrimitiveValue *Parent Container* J1939DcmSwcSRDataElementPrimitive

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a primitive SR data element compare value.

18446744073709551615

*Link time* -- *Post-build time* --

J1939DcmModeRules as arguments.

DcmLogicalOperator, for instance:

J1939DCM\_OR --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_J1939Dcm\_00077 :** 

*Type* EcucIntegerParamDef

<span id="page-79-0"></span>**10.2.15 J1939DcmModeRule**

*SWS Item* **ECUC\_J1939Dcm\_00054 :**  *Name* J1939DcmLogicalOperator *Parent Container* J1939DcmModeRule

*Type* EcucEnumerationParamDef

*Range* J1939DCM\_AND --

*SWS Item* **ECUC\_J1939Dcm\_00053 :**  *Container Name* J1939DcmModeRule

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*No Included Containers* 

80 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Scope / Dependency*  scope: local

*SWS Item* **ECUC\_J1939Dcm\_00056 :**  *Name* J1939DcmModeRuleNrcValue

*Description* Optional parameter which defines the NRC to be sent in case the mode

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

rule condition is not valid.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

rule serving as sub-expression.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

> lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

destinationType = AUTOSAR-DATA-PROTOTYPE

destinationType = APPLICATION-COMPOSITE-ELEMENT-DATA-PROTOTYPE

*Description* This is a choice reference either to a mode condition or a an other mode

*Type* Choice reference to [ J1939DcmModeCondition , J1939DcmModeRule ]

*Pre-compile time* X All Variants

*Parent Container* J1939DcmModeRule

*Type* EcucIntegerParamDef

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 1 .. 255 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

J1939DcmSubElementInDataElementInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice +reference

+choice +reference

+reference +choice

J1939DcmDataElementInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmSubElementInImplDataElementInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

*Multiplicity Configuration* 

*No Included Containers* 

J1939DcmDspExternalSRDataElementClass: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_J1939Dcm\_00055 :**  *Name* J1939DcmArgumentRef *Parent Container* J1939DcmModeRule

**Attributes:**

requiresIndex=true

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

81 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

destinationType = IMPLEMENTATION-DATA-TYPE-ELEMENT

J1939DcmDataElementInstanceRef: EcucInstanceReferenceDef

J1939DcmSubElementInDataElementInstanceRef: EcucInstanceReferenceDef

destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE AUTOSAR-DATA-PROTOTYPE APPLICATION-COMPOSITE-ELEMENT-DATA-PROTOTYPE\*

J1939DcmSubElementInImplDataElementInstanceRef: EcucInstanceReferenceDef

destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE AUTOSAR-DATA-PROTOTYPE IMPLEMENTATION-DATA-TYPE-ELEMENT\*

destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE

This container defines the source of data in a provided port which shall be read respectively the target of data in a required port which shall be

<span id="page-81-0"></span>**10.2.16 J1939DcmDspExternalSRDataElementClass**

This container shall contain either one

J1939DcmDataElementInstance

*Container Name Multiplicity Scope / Dependency* 

ImplementationDataType.

J1939DcmSubElementInDataElementInstance

J1939DcmSubElementInImplDataElementInstance

0..1

is typed with an ApplicationPrimitveDataType or an

Instance Reference to the primitive data in a port where the data element

Supported are VariableDataPrototypes in SenderReceiverInterfaces and NvDataInterfaces and ParameterDataPrototypes in ParameterInterfaces

This reference is applicable if the AutosarDataPrototype is typed with a ApplicationPrimitiveDataType of category VALUE or BOOLEAN or if the AutosarDataPrototype is typed with a ImplementationDataType of category

SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE

VALUE or TYPE\_REFERENCE that in turn boils down to VALUE

*Choice container Name* J1939DcmDspExternalSRDataElementClass

written.

OR

OR

J1939DcmDataElementInstance 0..1

J1939DcmSubElementInDataElementInstance 0..1

<span id="page-81-1"></span>**10.2.17 J1939DcmDataElementInstance**

*SWS Item* **ECUC\_J1939Dcm\_00064 :**  *Container Name* J1939DcmDataElementInstance

*SWS Item* **ECUC\_J1939Dcm\_00067 :** 

*Name* J1939DcmDataElementInstanceRef *Parent Container* J1939DcmDataElementInstance

(read only).

PORT-PROTOTYPE ]

J1939DcmSubElementInImplDataElementInstanc

reference.

*SWS Item* **ECUC\_J1939Dcm\_00062 :** 

*Description* 

*Container Choices* 

e

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

82 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

*Type* Instance reference to [ AUTOSAR-DATA-PROTOTYPE context: ROOT-

*Description* Instance Reference to the primitive data which shall be read or written.

Manager for SAE J1939 AUTOSAR CP Release 4.4.0

Instance Reference to the primitive data in a port where the data element is typed with an ApplicationPrimitveDataType or

Instance Reference to the primitve subelement (at any level) of composite data in a port where the data element is typed with an ApplicationCompositeDataType.

Instance Reference to the primitve subelement (at any level) of composite data in a port where the data element is typed

with an ImplementationDataType.

an ImplementationDataType.

Instance Reference to the primitve sub-element (at any level) of composite

Supported are VariableDataPrototypes in SenderReceiverInterfaces and NvDataInterfaces and ParameterDataPrototypes in ParameterInterfaces

This reference is applicable if the AutosarDataPrototype is typed with a

PROTOTYPE context: ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE AUTOSAR-DATA-PROTOTYPE APPLICATION-COMPOSITE-ELEMENT-DATA-

Instance Reference to the primitve sub-element (at any level) of composite

data in a port where the data element is typed with an

*Description* Instance Reference to the primitve sub-element (at any level) of composite

*Post-Build Variant Value* false

*Scope / Dependency* 

*Description* 

<span id="page-82-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* 

*Description* 

<span id="page-82-1"></span>*No Included Containers* 

*Configuration Parameters* 

*Value Configuration Class Pre-compile time* X All Variants

**10.2.18 J1939DcmSubElementInDataElementInstance**

*Container Name* J1939DcmSubElementInDataElementInstance

*Name* J1939DcmSubElementInDataElementInstanceRef *Parent Container* J1939DcmSubElementInDataElementInstance

(read only).

PROTOTYPE\* ]

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_J1939Dcm\_00065 :** 

*SWS Item* **ECUC\_J1939Dcm\_00068 :** 

*SWS Item* **ECUC\_J1939Dcm\_00063 :** 

*SWS Item* **ECUC\_J1939Dcm\_00066 :** 

*Link time* -- *Post-build time* --

ApplicationCompositeDataType.

data in a port which shall be read.

ApplicationCompositeDataType.

*Link time* -- *Post-build time* --

**10.2.19 J1939DcmSubElementInImplDataElementInstance**

*Container Name* J1939DcmSubElementInImplDataElementInstance

ImplementationDataType.

*Name* J1939DcmSubElementInImplDataElementInstanceRef

*Type* Instance reference to [ APPLICATION-COMPOSITE-ELEMENT-DATA-

83 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -

data in a port where the data element is typed with an

Supported are VariableDataPrototypes in SenderReceiverInterfaces and NvDataInterfaces and ParameterDataPrototypes in ParameterInterfaces

This reference is applicable if the AutosarDataPrototype is typed with a

context: ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE AUTOSAR-DATA-PROTOTYPE

ImplementationDataType of category STRUCTURE or ARRAY. Please note that in case of ARRAY the index attribute in the target

reference has to be set to select a single array element.

*Parent Container* J1939DcmSubElementInImplDataElementInstance

(read only).

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Post-Build Variant Value* false

<span id="page-83-0"></span>**10.3Published Information**

*Scope / Dependency* 

*No Included Containers* 

*Description* Instance Reference to the primitve sub-element (at any level) of composite

data in a port which shall be read.

*Type* Instance reference to [ IMPLEMENTATION-DATA-TYPE-ELEMENT

For details, refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

*Link time* -- *Post-build time* --

IMPLEMENTATION-DATA-TYPE-ELEMENT\* ]

84 of 84 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager - AUTOSAR confidential -