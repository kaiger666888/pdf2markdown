Vehicle-2-X Management

• No content changes

• Initial release

**Document Title** Specification of Chinese

**Document Change History**

1 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1031

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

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

3 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

[8.1 Imported types](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [8.2 Type definitions](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [8.2.1 CnV2xM\\_ConfigType](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . 13 [8.2.2 CnV2xM\\_ChanType](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14 [8.3 Function definitions](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [8.3.1 CnV2xM\\_Init](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [8.3.2 CnV2xM\\_GetVersionInfo](#page-14-0) . . . . . . . . . . . . . . . . . . . . . 15 [8.3.3 CnV2xM\\_GetChanTxParams](#page-14-1) . . . . . . . . . . . . . . . . . . . 15 [8.4 Callback notifications](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.5 Scheduled functions](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.5.1 CnV2xM\\_MainFunction](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . 17

[7.1 Startup Behavior](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.2 Shutdown Behavior](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.3 Common Channel Parameter Acquisition](#page-10-3) . . . . . . . . . . . . . . . . . . 11 [7.4 Error Classification](#page-10-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.4.1 Development Errors](#page-10-5) . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.4.2 Runtime Errors](#page-10-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.4.3 Transient Faults](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.4.4 Production Errors](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.4.5 Extended Production Errors](#page-11-2) . . . . . . . . . . . . . . . . . . . . 12

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . . 7 [3.2 Related specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . 8

[5.1 AUTOSAR Default Error Tracer \(DET\)](#page-8-1) . . . . . . . . . . . . . . . . . . . 9 [5.2 AUTOSAR Ecu State Manager \(EcuM\)](#page-8-2) . . . . . . . . . . . . . . . . . . . 9 [5.3 AUTOSAR Ethernet Interface \(EthIf\)](#page-8-3) . . . . . . . . . . . . . . . . . . . . 9 [5.4 AUTOSAR Chinese Vehicle-2-X Message \(CnV2xMsg\)](#page-8-4) . . . . . . . . . . 9

[1.1 Architecture Overview](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Functional Overview](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

[8.6 Expected interfaces](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.6.1 Mandatory interfaces](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . 17 [8.6.2 Optional interfaces](#page-16-4) . . . . . . . . . . . . . . . . . . . . . . . . . 17

[9 Sequence diagrams](#page-18-0) 19

[10 Configuration specification](#page-20-0) 21

[A Not applicable requirements](#page-23-0) 24

[B Change history of AUTOSAR traceable items](#page-24-0) 25

4 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

[lease R23-11](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [B.1.1 Added Specification Items in R23-11](#page-24-2) . . . . . . . . . . . . . . . 25 [B.1.2 Changed Specification Items in R23-11](#page-24-3) . . . . . . . . . . . . . 25 [B.1.3 Deleted Specification Items in R23-11](#page-24-4) . . . . . . . . . . . . . . 25

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-24-1)

[9.1 CnV2xM Initialization](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [9.2 Initialization of Cellular V2X Drivers](#page-19-0) . . . . . . . . . . . . . . . . . . . . . 20

[10.1 Containers and configuration parameters](#page-20-1) . . . . . . . . . . . . . . . . . . 21 [10.1.1 Variants](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [10.1.2 CnV2xM](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [10.1.3 CnV2xMGeneral](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 21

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

5 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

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

6 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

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

<span id="page-6-3"></span>[1] GB/T:Technical requirements and test methods of vehicular communication sys-

<span id="page-6-4"></span>[2] YD/T 3707-2020:Technical requirements of network layer of LTE-based vehicular

AUTOSAR provides a General Specification on Basic Software modules [\[3\]](#page-6-5), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

7 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

tem based on LTE-V2X direct communication (Draft Edition:2022-04-01)

• The Chinese V2X modules follow the guidance regarding the Day-1 V2X alloca-

• Wireless communication supports LTE-V2X PC5 only. Other cellular based wireless communication can be extended in future release of AUTOSAR standard.

• DME functions specified in [\[2\]](#page-6-4) will be implemented to support LTE-V2X based

8 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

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

9 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

The Ethernet Interface [\[6\]](#page-6-8) is the lower layer module of CnV2xNet module.

<span id="page-8-4"></span>**5.4 AUTOSAR Chinese Vehicle-2-X Message (CnV2xMsg)**

[\[CP\\_SWS\\_CnV2xM\\_01003\]](#page-13-3)

[\[CP\\_SWS\\_CnV2xM\\_00002\]](#page-10-7) [\[CP\\_SWS\\_CnV2xM\\_00003\]](#page-10-8) [\[CP\\_SWS\\_CnV2xM\\_00004\]](#page-10-9) [\[CP\\_SWS\\_CnV2xM\\_02001\]](#page-13-4) [\[CP\\_SWS\\_CnV2xM\\_02005\]](#page-14-2) [\[CP\\_SWS\\_CnV2xM\\_02007\]](#page-14-3) [\[CP\\_SWS\\_CnV2xM\\_02008\]](#page-15-1) [\[CP\\_SWS\\_CnV2xM\\_02020\]](#page-16-5)

[\[CP\\_SWS\\_CnV2xM\\_00005\]](#page-10-10)

[\[CP\\_SWS\\_CnV2xM\\_03001\]](#page-20-5)

[\[CP\\_SWS\\_CnV2xM\\_02004\]](#page-13-5)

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

**Table 6.1: RequirementsTracing**

10 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

<span id="page-10-7"></span>**[CP\_SWS\_CnV2xM\_00002]**{DRAFT} dThe function CnV2xM\_Init of the CnV2xM shall initialize the underlying MCAL/ECUAL module CV2x by EthIf\_GetControllerMode and EthIf\_SetControllerMode with the respective configured EthIfController

<span id="page-10-8"></span>**[CP\_SWS\_CnV2xM\_00003]**{DRAFT} dThe Ethernet State Manager (EthSm) shall not

<span id="page-10-9"></span>**[CP\_SWS\_CnV2xM\_00004]**{DRAFT} dThe Cellular V2X Communication shall be active unless the ECU hardware is being shut down or reset. There are no means to stop

<span id="page-10-10"></span>**[CP\_SWS\_CnV2xM\_00005]**{DRAFT} dThe CnV2xM module shall implement cellular V2X Channel parameter acquisition via API CnV2xM\_GetChanTxParams.c*[\(CP\\_SRS\\_-](#page-9-2)*

**[CP\_SWS\_CnV2xM\_00006] Definiton of development errors in module CnV2xM** d

11 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

*Type of error Related error code Error value* API service called with invalid parameter CNV2XM\_E\_PARAM 0x01 API service called with invalid pointer CNV2XM\_E\_PARAM\_POINTER 0x02 API service used withou module initialization CNV2XM\_E\_UNINIT 0x03 API service called with invalid configuration pointer CNV2XM\_E\_INIT\_FAILED 0x04

be involved in the startup of the Cellular V2X stack.c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-9-1)*

the Cellular Vehicle-2-X communication in advance.c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-9-1)*

<span id="page-10-3"></span>**7.3 Common Channel Parameter Acquisition**

<span id="page-10-0"></span>**7 Functional specification**

CnV2xMEthIfCtrlRef.c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-9-1)*

<span id="page-10-1"></span>**7.1 Startup Behavior**

<span id="page-10-2"></span>**7.2 Shutdown Behavior**

<span id="page-10-4"></span>**7.4 Error Classification**

<span id="page-10-5"></span>**7.4.1 Development Errors**

<span id="page-10-6"></span>**7.4.2 Runtime Errors**

There are no runtime errors

*[CnV2X\\_00404\)](#page-9-2)*

c*()*

<span id="page-11-0"></span>**7.4.3 Transient Faults**

There are no transient faults.

<span id="page-11-1"></span>**7.4.4 Production Errors**

There are no production errors.

<span id="page-11-2"></span>**7.4.5 Extended Production Errors**

There are no extended production errors.

12 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

<span id="page-12-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

CV2x CV2x\_GeneralTypes.h CV2x\_GetChanTxParamIdType (draft)

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

Eth Eth\_GeneralTypes.h Eth\_ModeType Std Std\_Types.h Std\_ReturnType

V2xM V2xM.h V2xM\_ConfigType

implementation specific

*Description* Configuration data structure of the CnV2xM module. **Tags:** atp.Status=draft

*Type* V2xM\_ConfigType

<span id="page-12-4"></span>specific.

13 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

**[CP\_SWS\_CnV2xM\_01001] Definition of imported datatypes of module CnV2xM**

**[CP\_SWS\_CnV2xM\_01002]**{DRAFT} **Definition of datatype CnV2xM\_ConfigType**

*Comment* The content of the configuration data structure is implementation

<span id="page-12-1"></span>**8.1 Imported types**

<span id="page-12-2"></span>**8.2 Type definitions**

*Kind* Structure

*Available via* CnV2xM.h

<span id="page-12-3"></span>**8.2.1 CnV2xM\_ConfigType**

*Name* CnV2xM\_ConfigType (draft)

d

c*()*

d

c*()*

*Elements*

<span id="page-13-3"></span>**[CP\_SWS\_CnV2xM\_01003]**{DRAFT} **Definition of datatype CnV2xM\_ChanType** d

*Range* CN\_V2X\_CH1 – Channel of 5905-5925MHz band

<span id="page-13-4"></span>**[CP\_SWS\_CnV2xM\_02001]**{DRAFT} **Definition of API function CnV2xM\_Init** d

[const CnV2xM\\_ConfigType\\*](#page-12-4) CfgPtr

*Parameters (in)* CfgPtr ConfigPtr Pointer to the selected configuration set

**[CP\_SWS\_CnV2xM\_02002]**{DRAFT} dThe function CnV2xM\_Init shall store the ac-

**[CP\_SWS\_CnV2xM\_02003]**{DRAFT} dIf development error detection is enabled: The function CnV2xM\_Init shall check the parameter CfgPtr for containing a valid configuration. If the check fails, the function shall raise the development error

<span id="page-13-5"></span>**[CP\_SWS\_CnV2xM\_02004]**{DRAFT} dThe Configuration pointer configPtr shall al-

14 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

*Description* Specifies the channel assigned for LTE based V2X in China.

This is a list of functions provided for upper layer modules.

<span id="page-13-6"></span>**Tags:** atp.Status=draft

<span id="page-13-0"></span>**8.2.2 CnV2xM\_ChanType**

*Kind* Enumeration

*Available via* CnV2xM.h

c*[\(CP\\_SRS\\_CnV2X\\_00301\)](#page-9-3)*

<span id="page-13-2"></span>**8.3.1 CnV2xM\_Init**

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CnV2xM.h

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-9-1)*

CNV2XM\_E\_INIT\_FAILED.c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-13-1"></span>**8.3 Function definitions**

*Service Name* CnV2xM\_Init (draft) *Syntax* void CnV2xM\_Init (

)

*Description* Initialize the CnV2xM module

**Tags:** atp.Status=draft

cess to the configuration structure for subsequent API calls.c*()*

ways have a NULL\_PTR value.c*[\(SRS\\_BSW\\_00414\)](#page-9-4)*

*Name* CnV2xM\_ChanType (draft)

<span id="page-14-2"></span>**[CP\_SWS\_CnV2xM\_02005]**{DRAFT} **Definition of API function CnV2xM\_GetVer-**

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

**[CP\_SWS\_CnV2xM\_02006]**{DRAFT} dIf development error detection is enabled: the function CnV2xM\_GetVersionInfo shall check the parameter VersionInfoPtr for being valid. If the check fails, the function shall raise the development error

<span id="page-14-3"></span>**[CP\_SWS\_CnV2xM\_02007]**{DRAFT} **Definition of API function CnV2xM\_GetChan**

const CV2x\_GetChanTxParamIdType\* ParamIds,

ChannelId Index of Transceiver's Radio Channel ParamIds IDs of the Parameters to read

5

15 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

NumParams Number of parameters to read

CtrlId Index of the controller within the context of the Cellular V2X Driver

[const CnV2xM\\_ChanType](#page-13-6) ChannelId,

Std\_VersionInfoType\* VersionInfoPtr

<span id="page-14-0"></span>**8.3.2 CnV2xM\_GetVersionInfo**

*Service ID [hex]* 0x02

*Return value* None

*Available via* CnV2xM.h

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-9-1)*

**TxParams** d

*Parameters (in)*

CNV2XM\_E\_PARAM\_POINTER.c*()*

<span id="page-14-1"></span>**8.3.3 CnV2xM\_GetChanTxParams**

*Service Name* CnV2xM\_GetChanTxParams (draft)

)

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CnV2xM\_GetChanTxParams ( uint8 CtrlId,

> uint32\* ParamValues, uint8 NumParams

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* CnV2xM\_GetVersionInfo (draft) *Syntax* void CnV2xM\_GetVersionInfo (

)

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

**sionInfo** d

4

<span id="page-15-1"></span>**[CP\_SWS\_CnV2xM\_02008]**{DRAFT} dThe function CnV2xM\_GetChanTxParams

**[CP\_SWS\_CnV2xM\_02009]**{DRAFT} dIf development error detection is enabled: the function CnV2xM\_GetChanTxParams shall check that the service CnV2xM\_Init was previously called. If the check fails, the function shall raise the development error

**[CP\_SWS\_CnV2xM\_02010]**{DRAFT} dIf development error detection is enabled: the function CnV2xM\_GetChanTxParams shall check the parameter CtrlId for being valid. If the check fails, the function shall raise the development error CNV2XM\_E\_PARAM.c

**[CP\_SWS\_CnV2xM\_02011]**{DRAFT} dIf development error detection is enabled: the function CnV2xM\_GetChanTxParams shall check the parameter ChannelId for being valid. If the check fails, the function shall raise the development error

**[CP\_SWS\_CnV2xM\_02012]**{DRAFT} dIf development error detection is enabled: the function CnV2xM\_GetChanTxParams shall check the parameter ParamIds for being valid. If the check fails, the function shall raise the development error

**[CP\_SWS\_CnV2xM\_02013]**{DRAFT} dIf development error detection is enabled: the function CnV2xM\_GetChanTxParams shall check the parameter ParamValues for being valid. If the check fails, the function shall raise the development error

16 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

*Return value* Std\_ReturnType E\_OK: success E\_NOT\_OK: failed setting parameter *Description* Read values related to the receive direction of the channel. For example, this could be a

*Parameters (out)* ParamValues Value of the requested Parameters

shall provide Tx Channel parameters.c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-9-1)*

Channel Busy Ratio(CBR) **Tags:** atp.Status=draft

*Available via* CnV2xM.h

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-9-1)*

CNV2XM\_E\_UNINIT.c*()*

CNV2XM\_E\_PARAM.c*()*

CNV2XM\_E\_PARAM\_POINTER.c*()*

CNV2XM\_E\_PARAM\_POINTER.c*()*

<span id="page-15-0"></span>**8.4 Callback notifications**

The CnV2xM does not provide any callback functions.

*()*

<span id="page-16-5"></span>**[CP\_SWS\_CnV2xM\_02020]**{DRAFT} **Definition of scheduled function CnV2xM\_**

**[CP\_SWS\_CnV2xM\_02021]**{DRAFT} dThe function CnV2xM\_MainFunction shall be used for getting Tx channel parameters via EthIf\_GetChanCV2xPC5TxParams API

This chapter defines all external interfaces, which are required to fulfill the core func-

**[CP\_SWS\_CnV2xM\_02022] Definition of mandatory interfaces in module CnV2x**

EthIf\_GetChanCV2xPC5TxParams – Read values related to the receive direction of the

This chapter defines all external interfaces, which are required to fulfill an optional

17 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

EthIf\_GetControllerMode EthIf.h Obtains the state of the indexed controller EthIf\_SetControllerMode EthIf.h Enables / disables the indexed controller

Ratio(CBR)

channel. For example, this could be a Channel Busy

*Description* Main function of the CnV2xM module for periodical execution of protocol operations.

<span id="page-16-0"></span>**8.5 Scheduled functions**

<span id="page-16-1"></span>**8.5.1 CnV2xM\_MainFunction**

*Service Name* CnV2xM\_MainFunction (draft) *Syntax* void CnV2xM\_MainFunction ( void )

**Tags:** atp.Status=draft

*API Function Header File Description*

**MainFunction** d

*Service ID [hex]* 0x04

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-9-1)*

call from Celluar V2X Driver.c*()*

<span id="page-16-2"></span>**8.6 Expected interfaces**

<span id="page-16-3"></span>**8.6.1 Mandatory interfaces**

tionality of the module.

<span id="page-16-4"></span>**8.6.2 Optional interfaces**

functionality of the module.

**M** d

c*()*

*Available via* SchM\_CnV2xM.h

**[CP\_SWS\_CnV2xM\_02023] Definition of optional interfaces in module CnV2xM** d

18 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

c*()*

**Figure 9.1: CnV2xM Initialization**

19 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

<span id="page-18-0"></span>**9 Sequence diagrams**

<span id="page-18-1"></span>**9.1 CnV2xM Initialization**

<span id="page-19-0"></span>**9.2 Initialization of Cellular V2X Drivers**

**Figure 9.2: Initialization of Cellular V2X Drivers**

20 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

<span id="page-20-0"></span>**10 Configuration specification**

<span id="page-20-1"></span>**10.1 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-10-0) and Chapter [8.](#page-12-0)

**SWS Item [ECUC\_CnV2xM\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**SWS Item [ECUC\_CnV2xM\_00002]**

**Container Name** CnV2xMGeneral **Parent Container** [CnV2xM](#page-20-7)

**Description** Configuration of the CnV2xM module.

**Container Name Multiplicity Scope / Dependency**

<span id="page-20-6"></span>V2xM.

**Tags:** atp.Status=draft

CnV2xM.

<span id="page-20-2"></span>**10.1.1 Variants**

<span id="page-20-3"></span>**10.1.2 CnV2xM**

**Included Containers**

<span id="page-20-4"></span>**10.1.3 CnV2xMGeneral**

**Configuration Parameters**

PRE-COMPILEc*[\(SRS\\_BSW\\_00345\)](#page-9-5)*

**Module Name** CnV2xM

**Post-Build Variant Support** false

Chapter [10.1](#page-20-1) specifies the structure (containers) and the parameters of the module

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-20-5"></span>**[CP\_SWS\_CnV2xM\_03001]**{DRAFT} dThe CnV2xM module only supports VARIANT-

[CnV2xMGeneral](#page-20-6) 1 This container contains the general configuration parameters of

**Description** This container contains the general configuration parameters of the BSW module Cn

21 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

<span id="page-20-7"></span>the BSW module CnV2xM. **Tags:** atp.Status=draft

**SWS Item [ECUC\_CnV2xM\_00004] Parameter Name** CnV2xMDevErrorDetect **Parent Container** [CnV2xMGeneral](#page-20-6)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CnV2xM\_00003] Parameter Name** CnV2xMMainFunctionPeriod

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CnV2xMGeneral](#page-20-6)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. 1[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CnV2xM\_00005] Parameter Name** CnV2xMVersionInfoApi **Parent Container** [CnV2xMGeneral](#page-20-6)

**Type** EcucBooleanParamDef

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF. - true: enabled (ON) - false: disabled (OFF)

**Link time** –

**Post-build time** –

**Description** This parameter defines the schedule period of CnV2xM\_MainFunction.Unit:[s]

**Link time** –

**Post-build time** –

**Description** Enable/disables the API for reading the version information of the CnV2xM Module. true: enabled (ON) - false: disabled (OFF)

**Link time** –

**Post-build time** –

22 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**SWS Item [ECUC\_CnV2xM\_00006] Parameter Name** CnV2xMEthIfCtrlRef **Parent Container** [CnV2xMGeneral](#page-20-6)

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

packets to.

**Type** Symbolic name reference to EthIfController

**Tags:** atp.Status=draft

**Description** This is represents the reference to the Ethernet interface taken to transmit the C-V2X

**Link time** –

**Post-build time** –

23 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

**Pre-compile time** X All Variants

<span id="page-23-0"></span>**A Not applicable requirements**

24 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement

None.

<span id="page-24-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**AUTOSAR Release R23-11**

<span id="page-24-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-24-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-24-4"></span>**B.1.3 Deleted Specification Items in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-24-1"></span>**B.1 Traceable item history of this document according to**

25 of 25 Document ID 1031: AUTOSAR\_CP\_SWS\_ChineseV2XManagement