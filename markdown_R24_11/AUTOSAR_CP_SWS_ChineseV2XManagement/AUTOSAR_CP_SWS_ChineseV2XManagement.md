Vehicle-2-X Management

• No content changes

• No content changes

• Initial release

**Document Title** Specification of Chinese

**Document Change History**

1 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1031

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to other modules](#page-8-0) 9

[6 Requirements Tracing](#page-9-0) 10

[7 Functional specification](#page-10-0) 11

[8 API specification](#page-12-0) 13

3 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

[8.1 Imported types](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [8.2 Type definitions](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [8.2.1 CnV2xM\\_ConfigType](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . 13 [8.2.2 CnV2xM\\_ChanType](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14 [8.3 Function definitions](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [8.3.1 CnV2xM\\_Init](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [8.3.2 CnV2xM\\_GetVersionInfo](#page-14-0) . . . . . . . . . . . . . . . . . . . . . 15 [8.3.3 CnV2xM\\_GetChanTxParams](#page-15-0) . . . . . . . . . . . . . . . . . . . 16 [8.4 Callback notifications](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.5 Scheduled functions](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.5.1 CnV2xM\\_MainFunction](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . 18 [8.6 Expected interfaces](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[7.1 Startup Behavior](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.2 Shutdown Behavior](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.3 Common Channel Parameter Acquisition](#page-10-3) . . . . . . . . . . . . . . . . . . 11 [7.4 Error Classification](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.4.1 Development Errors](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.4.2 Runtime Errors](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.4.3 Production Errors](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.4.4 Extended Production Errors](#page-11-4) . . . . . . . . . . . . . . . . . . . . 12

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . . 7 [3.2 Related specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . 8

[5.1 AUTOSAR Default Error Tracer \(DET\)](#page-8-1) . . . . . . . . . . . . . . . . . . . 9 [5.2 AUTOSAR Ecu State Manager \(EcuM\)](#page-8-2) . . . . . . . . . . . . . . . . . . . 9 [5.3 AUTOSAR Ethernet Interface \(EthIf\)](#page-8-3) . . . . . . . . . . . . . . . . . . . . 9 [5.4 AUTOSAR Chinese Vehicle-2-X Message \(CnV2xMsg\)](#page-8-4) . . . . . . . . . . 9

[1.1 Architecture Overview](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Functional Overview](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

[8.6.1 Mandatory interfaces](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . 18 [8.6.2 Optional interfaces](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . 19

[9 Sequence diagrams](#page-19-0) 20

[10 Configuration specification](#page-21-0) 22

[A Not applicable requirements](#page-25-0) 26

[B Change history of AUTOSAR traceable items](#page-26-0) 27

4 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

[lease R23-11](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [B.1.1 Added Specification Items in R24-11](#page-26-2) . . . . . . . . . . . . . . . 27 [B.1.2 Changed Specification Items in R24-11](#page-26-3) . . . . . . . . . . . . . 27 [B.1.3 Deleted Specification Items in R24-11](#page-26-4) . . . . . . . . . . . . . . 27 [B.1.4 Added Specification Items in R23-11](#page-26-5) . . . . . . . . . . . . . . . 27 [B.1.5 Changed Specification Items in R23-11](#page-26-6) . . . . . . . . . . . . . 27 [B.1.6 Deleted Specification Items in R23-11](#page-26-7) . . . . . . . . . . . . . . 27

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-26-1)

[9.1 CnV2xM Initialization](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [9.2 Initialization of Cellular V2X Drivers](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21

[10.1 Containers and configuration parameters](#page-21-1) . . . . . . . . . . . . . . . . . . 22 [10.1.1 Variants](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [10.1.2 CnV2xM](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [10.1.3 CnV2xMGeneral](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23

<span id="page-4-0"></span>**1 Introduction and functional overview**

the Chinese V2X stack within the AUTOSAR architecture.

assumed that the reader is familiar with these standards.

<span id="page-4-1"></span>**1.1 Architecture Overview**

ware architecture is shown in below.

<span id="page-4-2"></span>**1.2 Functional Overview**

level.

Basic Software module Chinese Vehicle-2-X Management (CnV2xM).

This document specifies the functionality, APIs and the configuration of the AUTOSAR

The Chinese Vehicle-2-X Management (CnV2xM) together with the Chinese Vehicle-2- X Message (CnV2xMsg), Chinese Vehicle-2-X Network (CnV2xNet), Chinese Vehicle-2-X Security (CnV2xSec) and AUTOSAR BSW module Ethernet Interface (EthIf) forms

The bases for this document are the Chinese LTE-V2X based standards [\[1\]](#page-6-3) [\[2\]](#page-6-4). It is

Positioning of the CnV2xM module within the AUTOSAR BSW and the Layered Soft-

**Figure 1.1: AUTOSAR BSW software architecture - CnV2xM scope**

The CnV2xM module support the operation of the Chinese V2X protocol stack in com-

In future,the CnV2xM module will implement some basic services of DME specified in [\[2\]](#page-6-4), and will support Chinese V2X unicast services based on LTE-V2X on application

5 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

mon V2X channel parameter acquisiton and initialization of cellular V2X driver.

control and user plane for ProSe (Proximity-based Services) Di-

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

BSM Basic safety Message

CBR Channel Busy Ratio

LTE Long Term Evolution

PPPP ProSe Per-Packet Priority

TP Transmit Power

C-V2X Cellular based Vehicle to Everything

CnV2xMsg Chinese Vehicle-2-X Message CnV2xM Chinese Vehicle-2-X Management CnV2xNet Chinese Vehicle-2-X Network CnV2xSec Chinese Vehicle-2-X Security DME Dedicated Management Entity

LTE-V2X LTE based Vehicle to Everything

CCSA China Communications Standards Association

NTCAS National Technical Committee of Auto Standardization

PC5 The reference point between the UEs (User equipment) used for

6 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

rect Communication for V2X Service

**Abbreviation / Acronym: Description:**

<span id="page-6-0"></span>**3 Related documentation**

<http://www.catarc.org.cn/>

<http://www.ccsa.org.cn/>

<span id="page-6-5"></span>[3] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

AUTOSAR\_CP\_SWS\_EthernetInterface

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-6-6"></span>[4] Specification of Default Error Tracer

<span id="page-6-7"></span>[5] Specification of ECU State Manager

<span id="page-6-8"></span>[6] Specification of Ethernet Interface

<span id="page-6-2"></span>**3.2 Related specification**

quired specification for CnV2xM.

also valid for CnV2xM.

communication

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-6-3"></span>[1] GB/T: Technical requirements and test methods of vehicular communication system based on LTE-V2X direct communication (Draft Edition: 2022-04-01)

<span id="page-6-4"></span>[2] YD/T 3707-2020: Technical requirements of network layer of LTE-based vehicular

AUTOSAR provides a General Specification on Basic Software modules [\[3\]](#page-6-5), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

7 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

• The Chinese V2X modules follow the guidance regarding the Day-1 V2X alloca-

• Wireless communication supports LTE-V2X PC5 only. Other cellular based wireless communication can be extended in future release of AUTOSAR standard.

• DME functions specified in [\[2\]](#page-6-4) will be implemented to support LTE-V2X based

8 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

tions defined in [\[1\]](#page-6-3) [\[2\]](#page-6-4), which are by NTCAS and CCSA respectively.

<span id="page-7-0"></span>**4 Constraints and assumptions**

<span id="page-7-1"></span>**4.1 Limitations**

unicast service in future.

<span id="page-7-2"></span>**4.2 Applicability to car domains**

This specification is applicable to all car domains.

<span id="page-8-0"></span>**5 Dependencies to other modules**

<span id="page-8-1"></span>**5.1 AUTOSAR Default Error Tracer (DET)**

<span id="page-8-2"></span>**5.2 AUTOSAR Ecu State Manager (EcuM)**

<span id="page-8-3"></span>**5.3 AUTOSAR Ethernet Interface (EthIf)**

function of DET Module [\[4\]](#page-6-6).

in this document.

this document.

optional for the realization of CnV2xM module and services.

This section describes the relations of CnV2xM module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or

In development mode, CnV2xM module reports errors through the Det\_ReportError

The EcuM [\[5\]](#page-6-7) initializes the CnV2xM module by calling CnV2xM\_Init specified in [8.3.1](#page-13-2)

The CnV2xMsg can get channel parameters by calling CnV2xM\_GetChanTxParams in

9 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

The Ethernet Interface [\[6\]](#page-6-8) is the lower layer module of CnV2xNet module.

<span id="page-8-4"></span>**5.4 AUTOSAR Chinese Vehicle-2-X Message (CnV2xMsg)**

[\[CP\\_SWS\\_CnV2xM\\_01003\]](#page-13-3)

[\[CP\\_SWS\\_CnV2xM\\_00002\]](#page-10-4) [\[CP\\_SWS\\_CnV2xM\\_00003\]](#page-10-5) [\[CP\\_SWS\\_CnV2xM\\_00004\]](#page-10-6) [\[CP\\_SWS\\_CnV2xM\\_02001\]](#page-13-4) [\[CP\\_SWS\\_CnV2xM\\_02005\]](#page-14-1) [\[CP\\_SWS\\_CnV2xM\\_02007\]](#page-15-1) [\[CP\\_SWS\\_CnV2xM\\_02008\]](#page-15-2) [\[CP\\_SWS\\_CnV2xM\\_02020\]](#page-17-4)

[\[CP\\_SWS\\_CnV2xM\\_00005\]](#page-10-7)

[\[CP\\_SWS\\_CnV2xM\\_03001\]](#page-21-4)

[\[CP\\_SWS\\_CnV2xM\\_02004\]](#page-14-2)

<span id="page-9-0"></span>**6 Requirements Tracing**

<span id="page-9-5"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-9-4"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-9-3"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-9-1"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-9-2"></span>**[CP\_SRS\_CnV2X\_-**

**00301]**

**00401]**

**00404]**

**Requirement Description Satisfied by**

The Access layer of Chinese V2X Communication shall be compliant to CCSA specification of Air Interface for LTE-based Vehicular Communication

The network layer of Chinese V2X communication shall support a CCSA compliant Network layer protocol of LTE-based vehicular communication

The network layer of Chinese V2X communication shall provide CBR or Max data rate to message Layer

pre-compile configuration

configuration structure as single

**Table 6.1: Requirements Tracing**

10 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

<span id="page-10-0"></span>**7 Functional specification**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-9-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-9-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-9-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00404](#page-9-2)

<span id="page-10-3"></span>**7.3 Common Channel Parameter Acquisition**

spective configured EthIfController CnV2xMEthIfCtrlRef.c

dThe function CnV2xM\_Init of the CnV2xM shall initialize the underlying MCAL/ECUAL module CV2x by EthIf\_GetControllerMode and EthIf\_SetControllerMode with the re-

dThe Ethernet State Manager (EthSm) shall not be involved in the startup of the Cellu-

dThe Cellular V2X Communication shall be active unless the ECU hardware is being shut down or reset. There are no means to stop the Cellular Vehicle-2-X communica-

dThe CnV2xM module shall implement cellular V2X Channel parameter acquisition via

11 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

<span id="page-10-1"></span>**7.1 Startup Behavior**

<span id="page-10-4"></span>**[CP\_SWS\_CnV2xM\_00002]** *Status:* DRAFT

<span id="page-10-5"></span>**[CP\_SWS\_CnV2xM\_00003]** *Status:* DRAFT

<span id="page-10-2"></span>**7.2 Shutdown Behavior**

<span id="page-10-6"></span>**[CP\_SWS\_CnV2xM\_00004]** *Status:* DRAFT

<span id="page-10-7"></span>**[CP\_SWS\_CnV2xM\_00005]** *Status:* DRAFT

API CnV2xM\_GetChanTxParams.c

lar V2X stack.c

tion in advance.c

**[CP\_SWS\_CnV2xM\_00006] Definiton of development errors in module CnV2xM** d

12 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

*Type of error Related error code Error value* API service called with invalid parameter CNV2XM\_E\_PARAM 0x01 API service called with invalid pointer CNV2XM\_E\_PARAM\_POINTER 0x02 API service used withou module initialization CNV2XM\_E\_UNINIT 0x03 API service called with invalid configuration pointer CNV2XM\_E\_INIT\_FAILED 0x04

<span id="page-11-0"></span>**7.4 Error Classification**

<span id="page-11-1"></span>**7.4.1 Development Errors**

<span id="page-11-2"></span>**7.4.2 Runtime Errors**

There are no runtime errors

<span id="page-11-3"></span>**7.4.3 Production Errors**

There are no production errors.

<span id="page-11-4"></span>**7.4.4 Extended Production Errors**

There are no extended production errors.

c

<span id="page-12-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

CV2x CV2x\_GeneralTypes.h CV2x\_GetChanTxParamIdType (draft)

Std\_Types.h Std\_VersionInfoType

**[CP\_SWS\_CnV2xM\_01002] Definition of datatype CnV2xM\_ConfigType**

*Type* V2xM\_ConfigType

<span id="page-12-4"></span>specific.

13 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

*Comment* The content of the configuration data structure is implementation

*Module Header File Imported Type*

Eth Eth\_GeneralTypes.h Eth\_ModeType Std Std\_Types.h Std\_ReturnType

V2xM V2xM.h V2xM\_ConfigType

**[CP\_SWS\_CnV2xM\_01001] Definition of imported datatypes of module CnV2xM**

<span id="page-12-1"></span>**8.1 Imported types**

<span id="page-12-2"></span>**8.2 Type definitions**

*Kind* Structure

*Available via* CnV2xM.h

*Status:* DRAFT

<span id="page-12-3"></span>**8.2.1 CnV2xM\_ConfigType**

*Name* CnV2xM\_ConfigType (draft)

implementation specific

*Description* Configuration data structure of the CnV2xM module. **Tags:** atp.Status=draft

d

c

d

c

*Elements*

<span id="page-13-0"></span>**8.2.2 CnV2xM\_ChanType**

*Status:* DRAFT

*Kind* Enumeration

*Available via* CnV2xM.h

<span id="page-13-1"></span>**8.3 Function definitions**

*Status:* DRAFT

*Service Name* CnV2xM\_Init (draft) *Syntax* void CnV2xM\_Init (

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CnV2xM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-9-1)

)

*Description* Initialize the CnV2xM module

**Tags:** atp.Status=draft

<span id="page-13-2"></span>**8.3.1 CnV2xM\_Init**

*Name* CnV2xM\_ChanType (draft)

d

c

d

c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00301](#page-9-3)

<span id="page-13-3"></span>**[CP\_SWS\_CnV2xM\_01003] Definition of datatype CnV2xM\_ChanType**

*Range* CN\_V2X\_CH1 – Channel of 5905-5925MHz band

*Description* Specifies the channel assigned for LTE based V2X in China.

This is a list of functions provided for upper layer modules.

<span id="page-13-4"></span>**[CP\_SWS\_CnV2xM\_02001] Definition of API function CnV2xM\_Init**

[const CnV2xM\\_ConfigType\\*](#page-12-4) CfgPtr

*Parameters (in)* CfgPtr ConfigPtr Pointer to the selected configuration set

14 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

<span id="page-13-5"></span>**Tags:** atp.Status=draft

dThe function CnV2xM\_Init shall store the access to the configuration structure for

dIf development error detection is enabled: The function CnV2xM\_Init shall check the parameter CfgPtr for containing a valid configuration. If the check fails, the function

dThe Configuration pointer configPtr shall always have a NULL\_PTR value.c

<span id="page-14-1"></span>**[CP\_SWS\_CnV2xM\_02005] Definition of API function CnV2xM\_GetVersionInfo**

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

15 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

shall raise the development error CNV2XM\_E\_INIT\_FAILED.c

**[CP\_SWS\_CnV2xM\_02002]**

**[CP\_SWS\_CnV2xM\_02003]**

<span id="page-14-2"></span>**[CP\_SWS\_CnV2xM\_02004]** *Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-9-4)

<span id="page-14-0"></span>**8.3.2 CnV2xM\_GetVersionInfo**

*Status:* DRAFT

*Service ID [hex]* 0x02

*Return value* None

*Available via* CnV2xM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

d

c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-9-1)

*Service Name* CnV2xM\_GetVersionInfo (draft) *Syntax* void CnV2xM\_GetVersionInfo (

)

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

*Status:* DRAFT

*Status:* DRAFT

subsequent API calls.c

dIf development error detection is enabled: the function CnV2xM\_GetVersionInfo shall check the parameter VersionInfoPtr for being valid. If the check fails, the function shall

<span id="page-15-1"></span>**[CP\_SWS\_CnV2xM\_02007] Definition of API function CnV2xM\_GetChanTx**

raise the development error CNV2XM\_E\_PARAM\_POINTER.c

**[CP\_SWS\_CnV2xM\_02006]**

<span id="page-15-0"></span>**8.3.3 CnV2xM\_GetChanTxParams**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-9-1)

*Service Name* CnV2xM\_GetChanTxParams (draft)

)

*Syntax* Std\_ReturnType CnV2xM\_GetChanTxParams ( uint8 CtrlId,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Value of the requested Parameters

Channel Busy Ratio(CBR) **Tags:** atp.Status=draft

[const CnV2xM\\_ChanType](#page-13-5) ChannelId,

const CV2x\_GetChanTxParamIdType\* ParamIds,

ChannelId Index of Transceiver's Radio Channel ParamIds IDs of the Parameters to read

NumParams Number of parameters to read

dThe function CnV2xM\_GetChanTxParams shall provide Tx Channel parameters.c

16 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

*Return value* Std\_ReturnType E\_OK: success E\_NOT\_OK: failed setting parameter *Description* Read values related to the receive direction of the channel. For example, this could be a

CtrlId Index of the controller within the context of the Cellular V2X Driver

*Status:* DRAFT

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Available via* CnV2xM.h

<span id="page-15-2"></span>**[CP\_SWS\_CnV2xM\_02008]** *Status:* DRAFT

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-9-1)

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Status:* DRAFT

**Params**

d

c

dIf development error detection is enabled: the function CnV2xM\_GetChanTxParams shall check that the service CnV2xM\_Init was previously called. If the check fails, the

dIf development error detection is enabled: the function CnV2xM\_GetChanTxParams shall check the parameter CtrlId for being valid. If the check fails, the function shall

dIf development error detection is enabled: the function CnV2xM\_GetChanTxParams shall check the parameter ChannelId for being valid. If the check fails, the function

dIf development error detection is enabled: the function CnV2xM\_GetChanTxParams shall check the parameter ParamIds for being valid. If the check fails, the function shall

dIf development error detection is enabled: the function CnV2xM\_GetChanTxParams shall check the parameter ParamValues for being valid. If the check fails, the function

17 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

function shall raise the development error CNV2XM\_E\_UNINIT.c

raise the development error CNV2XM\_E\_PARAM.c

shall raise the development error CNV2XM\_E\_PARAM.c

raise the development error CNV2XM\_E\_PARAM\_POINTER.c

shall raise the development error CNV2XM\_E\_PARAM\_POINTER.c

The CnV2xM does not provide any callback functions.

**[CP\_SWS\_CnV2xM\_02009]**

**[CP\_SWS\_CnV2xM\_02010]**

**[CP\_SWS\_CnV2xM\_02011]**

**[CP\_SWS\_CnV2xM\_02012]**

**[CP\_SWS\_CnV2xM\_02013]**

<span id="page-16-0"></span>**8.4 Callback notifications**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

<span id="page-17-4"></span>**[CP\_SWS\_CnV2xM\_02020] Definition of scheduled function CnV2xM\_MainFunc-**

*Description* Main function of the CnV2xM module for periodical execution of protocol operations.

dThe function CnV2xM\_MainFunction shall be used for getting Tx channel parameters

This chapter defines all external interfaces, which are required to fulfill the core func-

**[CP\_SWS\_CnV2xM\_02022] Definition of mandatory interfaces required by mod-**

EthIf\_GetChanCV2xPC5TxParams – Read values related to the receive direction of the

18 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

EthIf\_GetControllerMode EthIf.h Obtains the state of the indexed controller EthIf\_SetControllerMode EthIf.h Enables / disables the indexed controller

Ratio(CBR)

channel. For example, this could be a Channel Busy

via EthIf\_GetChanCV2xPC5TxParams API call from Celluar V2X Driver.c

<span id="page-17-0"></span>**8.5 Scheduled functions**

<span id="page-17-1"></span>**8.5.1 CnV2xM\_MainFunction**

*Status:* DRAFT

*Service ID [hex]* 0x04

*Available via* SchM\_CnV2xM.h

**[CP\_SWS\_CnV2xM\_02021]**

<span id="page-17-2"></span>**8.6 Expected interfaces**

<span id="page-17-3"></span>**8.6.1 Mandatory interfaces**

tionality of the module.

**ule CnV2xM** d

c

*Status:* DRAFT

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-9-1)

**Tags:** atp.Status=draft

*API Function Header File Description*

*Service Name* CnV2xM\_MainFunction (draft) *Syntax* void CnV2xM\_MainFunction ( void )

**tion**

d

c

This chapter defines all external interfaces, which are required to fulfill an optional

**[CP\_SWS\_CnV2xM\_02023] Definition of optional interfaces requested by module**

19 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

<span id="page-18-0"></span>**8.6.2 Optional interfaces**

functionality of the module.

**CnV2xM** d

c

**Figure 9.1: CnV2xM Initialization**

20 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

<span id="page-19-0"></span>**9 Sequence diagrams**

<span id="page-19-1"></span>**9.1 CnV2xM Initialization**

<span id="page-20-0"></span>**9.2 Initialization of Cellular V2X Drivers**

**Figure 9.2: Initialization of Cellular V2X Drivers**

21 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

<span id="page-21-0"></span>**10 Configuration specification**

<span id="page-21-1"></span>**10.1 Containers and configuration parameters**

dThe CnV2xM module only supports VARIANT-PRE-COMPILEc

**[ECUC\_CnV2xM\_00001] Definition of EcucModuleDef CnV2xM**

**Description** Configuration of the CnV2xM module.

**Container Name Multiplicity Scope / Dependency**

[CnV2xMGeneral](#page-22-1) 1 This container contains the general configuration parameters of

22 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

<span id="page-21-5"></span>the BSW module CnV2xM. **Tags:** atp.Status=draft

**Supported Config Variants** VARIANT-PRE-COMPILE

of the parameters describe Chapter [7](#page-10-0) and Chapter [8.](#page-12-0)

CnV2xM.

<span id="page-21-2"></span>**10.1.1 Variants**

<span id="page-21-3"></span>**10.1.2 CnV2xM**

*Status:* DRAFT

**Included Containers**

d

c

<span id="page-21-4"></span>**[CP\_SWS\_CnV2xM\_03001]** *Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00345](#page-9-5)

**Module Name** CnV2xM

**Post-Build Variant Support** false

Chapter [10.1](#page-21-1) specifies the structure (containers) and the parameters of the module

The following chapters summarize all configuration parameters. The detailed meanings

**[ECUC\_CnV2xM\_00002] Definition of EcucParamConfContainerDef CnV2xMGen-**

**Description** This container contains the general configuration parameters of the BSW module Cn

<span id="page-22-3"></span>**[ECUC\_CnV2xM\_00004] Definition of EcucBooleanParamDef CnV2xMDevError**

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF. - true: enabled (ON) - false: disabled (OFF)

**Link time** –

**Post-build time** –

23 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

**Pre-compile time** X All Variants

<span id="page-22-2"></span>**Tags:** atp.Status=draft

<span id="page-22-0"></span>**10.1.3 CnV2xMGeneral**

**Container Name** CnV2xMGeneral **Parent Container** [CnV2xM](#page-21-5)

**Parameter Name** CnV2xMDevErrorDetect **Parent Container** [CnV2xMGeneral](#page-22-1)

**Type** EcucBooleanParamDef

<span id="page-22-1"></span>V2xM.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[CnV2xMDevErrorDetect](#page-22-2) 1 [\[ECUC\\_CnV2xM\\_00004\]](#page-22-3) [CnV2xMMainFunctionPeriod](#page-23-0) 1 [\[ECUC\\_CnV2xM\\_00003\]](#page-23-1) [CnV2xMVersionInfoApi](#page-23-2) 1 [\[ECUC\\_CnV2xM\\_00005\]](#page-23-3) [CnV2xMEthIfCtrlRef](#page-24-0) 1 [\[ECUC\\_CnV2xM\\_00006\]](#page-24-1)

**eral**

d

c

d

c

**Detect**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-23-1"></span>**[ECUC\_CnV2xM\_00003] Definition of EcucFloatParamDef CnV2xMMainFunction**

**Description** This parameter defines the schedule period of CnV2xM\_MainFunction.Unit:[s]

**Link time** –

**Post-build time** –

<span id="page-23-3"></span>**[ECUC\_CnV2xM\_00005] Definition of EcucBooleanParamDef CnV2xMVersion**

**Description** Enable/disables the API for reading the version information of the CnV2xM Module. true: enabled (ON) - false: disabled (OFF)

**Link time** –

**Post-build time** –

24 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

**Pre-compile time** X All Variants

<span id="page-23-2"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

<span id="page-23-0"></span>**Tags:** atp.Status=draft

**Period**

d

c

d

c

**InfoApi**

*Status:* DRAFT

*Status:* DRAFT

**Parameter Name** CnV2xMMainFunctionPeriod

**Parent Container** [CnV2xMGeneral](#page-22-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. 1[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CnV2xMVersionInfoApi **Parent Container** [CnV2xMGeneral](#page-22-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-24-1"></span>**[ECUC\_CnV2xM\_00006] Definition of EcucReferenceDef CnV2xMEthIfCtrlRef**

**Description** This is represents the reference to the Ethernet interface taken to transmit the C-V2X

**Link time** –

**Post-build time** –

25 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

**Pre-compile time** X All Variants

*Status:* DRAFT

**Parameter Name** CnV2xMEthIfCtrlRef **Parent Container** [CnV2xMGeneral](#page-22-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-24-0"></span>packets to.

**Type** Symbolic name reference to EthIfController

**Tags:** atp.Status=draft

d

c

<span id="page-25-0"></span>**A Not applicable requirements**

26 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

None.

<span id="page-26-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

none

none

none

none

none

**AUTOSAR Release R23-11**

<span id="page-26-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-26-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-26-4"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-26-5"></span>**B.1.4 Added Specification Items in R23-11**

<span id="page-26-6"></span>**B.1.5 Changed Specification Items in R23-11**

<span id="page-26-7"></span>**B.1.6 Deleted Specification Items in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-26-1"></span>**B.1 Traceable item history of this document according to**

27 of 27 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement