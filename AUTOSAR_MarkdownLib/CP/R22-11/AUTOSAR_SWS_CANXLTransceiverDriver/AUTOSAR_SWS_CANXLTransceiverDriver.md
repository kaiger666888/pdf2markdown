**Document Title** Specification of CAN XL

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1015

Transceiver Driver

**Document Change History**

1 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-12-0) 13

[8 API specification](#page-15-0) 16

[9 Sequence diagrams](#page-23-0) 24

3 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

[8.1 Imported types](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.2 Type definitions](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.3 Function definitions](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.3.1 CanXLTrcv\\_ReportErrorState](#page-15-4) . . . . . . . . . . . . . . . . . . 16 [8.3.2 CanXLTrcv\\_TransceiverLinkStateRequest](#page-16-0) . . . . . . . . . . . 17 [8.3.3 CanXLTrcv\\_SetTransceiverMode](#page-17-0) . . . . . . . . . . . . . . . . 18 [8.3.4 CanXLTrcv\\_GetTransceiverMode](#page-18-0) . . . . . . . . . . . . . . . . 19 [8.3.5 CanXLTrcv\\_GetLinkState](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [8.3.6 CanXLTrcv\\_CheckWakeup](#page-20-0) . . . . . . . . . . . . . . . . . . . 21 [8.4 Callback notifications](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.5 Scheduled functions](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.6 Expected interfaces](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.6.1 Mandatory interfaces](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . 22 [8.6.2 Optional interfaces](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.6.3 Configurable interfaces](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23

[7.1 Initialization](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2 Communication state handling](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13 [7.3 Wake up handling](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.4 Error Classification](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4.1 Development Errors](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4.2 Runtime Errors](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4.3 Transient Faults](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4.4 Production Errors](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4.5 Extended Production Errors](#page-14-5) . . . . . . . . . . . . . . . . . . . 15

[5.1 File Structure](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.1 Code File Structure](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . 10

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . 7 [3.2 Related specification](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[9.1 CanXL BusOff handling for Ethernet](#page-23-1) . . . . . . . . . . . . . . . . . . . 24

[10.1 How to read this chapter](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [10.2 Containers and configuration parameters](#page-24-2) . . . . . . . . . . . . . . . . . 25 [10.2.1 CanXLTrcvChannel](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . 25 [10.3 Published Information](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[10 Configuration specification](#page-24-0) 25

[A Not applicable requirements](#page-26-0) 27

4 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

<span id="page-4-0"></span>**1 Introduction and functional overview**

Driver. Some general information is given for a better understanding.

This specification describes the functionality, API and the configuration for the AUTOSAR Basic Software module CAN XL Transceiver Driver. The CAN XL Transceiver Driver is an extension of the CAN Transceiver Driver so this document shall only provide information and specifications which differ from the CAN Transceiver

**Figure 1.1: Autosar CanXL Layered Architecture**

5 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-6-2) AUTOSAR glossary].

The CAN XL Transceiver Driver does not define any local acronyms or abbreviations

6 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

<span id="page-6-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SWS\_CANXLDriver

AUTOSAR\_SWS\_CANDriver

AUTOSAR\_SWS\_CANInterface

<span id="page-6-8"></span>[7] Specification of Ethernet Interface

AUTOSAR\_SWS\_EthernetInterface

<span id="page-6-7"></span>[6] Specification of CAN Interface

<span id="page-6-6"></span>[5] Specification of CAN Driver

<http://www.can-cia.org>

<span id="page-6-10"></span>[11] Requirements on CAN AUTOSAR\_SRS\_CAN

of service data unit types <http://www.can-cia.org>

AUTOSAR\_SRS\_BSWGeneral

<span id="page-6-11"></span>[12] Specification of Ethernet Transceiver Driver

AUTOSAR\_SWS\_EthernetTransceiverDriver

<span id="page-6-4"></span>[3] Specification of CAN Transceiver Driver AUTOSAR\_SWS\_CANTransceiverDriver

<span id="page-6-3"></span>[2] General Specification of Basic Software Modules

**References**

<span id="page-6-2"></span>[1] Glossary

faces

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-6-5"></span>[4] Specification for CANXL driver functionality to provide additional required inter-

[8] CiA 610-1 version 1.0.0 (DSP) - CAN XL specifications and test plans - Part 1:

[9] CiA 611-1 version 1.0.0 (DSP) - CAN XL higher layer functions - Part 1: Definition

7 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

Data link layer and physical coding sub-layer requirements

<span id="page-6-9"></span>[10] General Requirements on Basic Software Modules

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-6-3) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

8 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

General], which is also valid for CAN XL Transceiver Driver.

quired specification for CAN XL Transceiver Driver.

<span id="page-7-0"></span>**3.2 Related specification**

<span id="page-8-0"></span>**4 Constraints and assumptions**

for the CAN Transceiver Driver module.

The constraints and assumptions of the CAN XL Transceiver Driver are the same as

9 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

<span id="page-9-0"></span>**5 Dependencies to other modules**

and the [\[7,](#page-6-8) Ethernet Interface].

<span id="page-9-1"></span>**5.1 File Structure**

<span id="page-9-2"></span>**5.1.1 Code File Structure**

The CAN XL Transceiver Driver module extends the CAN Transceiver Driver [\[3\]](#page-6-4) and has interfaces towards the [\[4,](#page-6-5) CAN XL Driver], [\[5,](#page-6-6) CAN Driver], the [\[6,](#page-6-7) CAN Interface]

This section explains the file structure of the CAN XL Transceiver Driver module.

For details, refer to the section 5.1.6 "Code file structure" in [\[2,](#page-6-3) SWS BSW General].

10 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

[\[CP\\_SWS\\_CanXLTrcv\\_00001\]](#page-12-3)

[\[CP\\_SWS\\_CanXLTrcv\\_10007\]](#page-20-1) [\[CP\\_SWS\\_CanXLTrcv\\_10008\]](#page-19-1) [\[CP\\_SWS\\_CanXLTrcv\\_10009\]](#page-18-1) [\[CP\\_SWS\\_CanXLTrcv\\_10010\]](#page-17-1) [\[CP\\_SWS\\_CanXLTrcv\\_10011\]](#page-16-1)

[\[CP\\_SWS\\_CanXLTrcv\\_10002\]](#page-14-6)

[\[CP\\_SWS\\_CanXLTrcv\\_10001\]](#page-15-5)

[\[CP\\_SWS\\_CanXLTrcv\\_10001\]](#page-15-5) [\[CP\\_SWS\\_CanXLTrcv\\_10007\]](#page-20-1) [\[CP\\_SWS\\_CanXLTrcv\\_10008\]](#page-19-1) [\[CP\\_SWS\\_CanXLTrcv\\_10009\]](#page-18-1) [\[CP\\_SWS\\_CanXLTrcv\\_10010\]](#page-17-1) [\[CP\\_SWS\\_CanXLTrcv\\_10011\]](#page-16-1)

[\[CP\\_SWS\\_CanXLTrcv\\_10002\]](#page-14-6)

[\[CP\\_SWS\\_CanXLTrcv\\_10001\]](#page-15-5) [\[CP\\_SWS\\_CanXLTrcv\\_10007\]](#page-20-1) [\[CP\\_SWS\\_CanXLTrcv\\_10008\]](#page-19-1) [\[CP\\_SWS\\_CanXLTrcv\\_10009\]](#page-18-1) [\[CP\\_SWS\\_CanXLTrcv\\_10010\]](#page-17-1) [\[CP\\_SWS\\_CanXLTrcv\\_10011\]](#page-16-1)

[\[CP\\_SWS\\_CanXLTrcv\\_10001\]](#page-15-5)

<span id="page-10-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[10\]](#page-6-9) as well as [\[11\]](#page-6-10) and link to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

hardware in a separate initialization function

Modules shall allow the enabling/disabling of detection and reporting of development

a standard return type shall be

Modules shall not return specific development error codes via the

configuration and conditions for

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

detecting an error

module is called

shall be synchronous

<span id="page-10-4"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[CP\\_SWS\\_CanXLTrcv\\_10002\]](#page-14-6)

11 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

be able to initialize variables and

<span id="page-10-6"></span>**[SRS\_BSW\_00310]** API naming convention [\[CP\\_SWS\\_CanXLTrcv\\_10001\]](#page-15-5)

<span id="page-10-2"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[CP\\_SWS\\_CanXLTrcv\\_10002\]](#page-14-6)

<span id="page-10-1"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall

<span id="page-10-3"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

errors.

<span id="page-10-8"></span>**[SRS\_BSW\_00357]** For success/failure of an API call

defined

<span id="page-10-7"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

API

<span id="page-10-5"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-10-9"></span>**[SRS\_BSW\_00406]** A static status variable denoting

<span id="page-10-10"></span>**[SRS\_Can\_01097]** CAN Bus Transceiver driver API

[\[CP\\_SWS\\_CanXLTrcv\\_00001\]](#page-12-3) [\[CP\\_SWS\\_CanXLTrcv\\_00002\]](#page-13-1) [\[CP\\_SWS\\_CanXLTrcv\\_00033\]](#page-13-2) [\[CP\\_SWS\\_CanXLTrcv\\_00034\]](#page-13-3) [\[CP\\_SWS\\_CanXLTrcv\\_00036\]](#page-13-4) [\[CP\\_SWS\\_CanXLTrcv\\_00037\]](#page-13-5) [\[CP\\_SWS\\_CanXLTrcv\\_00050\]](#page-12-4) [\[CP\\_SWS\\_CanXLTrcv\\_00051\]](#page-12-5) [\[CP\\_SWS\\_CanXLTrcv\\_00052\]](#page-13-6) [\[CP\\_SWS\\_CanXLTrcv\\_10001\]](#page-15-5) [\[CP\\_SWS\\_CanXLTrcv\\_10007\]](#page-20-1) [\[CP\\_SWS\\_CanXLTrcv\\_10008\]](#page-19-1) [\[CP\\_SWS\\_CanXLTrcv\\_10009\]](#page-18-1) [\[CP\\_SWS\\_CanXLTrcv\\_10010\]](#page-17-1) [\[CP\\_SWS\\_CanXLTrcv\\_10011\]](#page-16-1)

[\[CP\\_SWS\\_CanXLTrcv\\_10008\]](#page-19-1)

[\[CP\\_SWS\\_CanXLTrcv\\_10007\]](#page-20-1)

**Requirement Description Satisfied by**

shall support CAN XL

<span id="page-11-0"></span>**[SRS\_Can\_02002]** The CAN bus transceiver driver

<span id="page-11-1"></span>**[SRS\_Eth\_00040]** The Ethernet Transceiver Driver

<span id="page-11-2"></span>**[SRS\_Eth\_00108]** The Ethernet Transceiver Driver

state.

shall provide access to the link

shall be able to wake-up an

12 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

Ethernet network.

<span id="page-12-0"></span>**7 Functional specification**

CanXLTransceiverDriver 'extension'.

<span id="page-12-2"></span>**7.2 Communication state handling**

ETH\_MODE\_DOWN.c*[\(SRS\\_Can\\_02002\)](#page-11-0)*

to ETHTRCV\_LINK\_STATE\_DOWN.c*[\(SRS\\_Can\\_02002\)](#page-11-0)*

of the CanXLDriver

<span id="page-12-1"></span>**7.1 Initialization**

*[SRS\\_BSW\\_00101\)](#page-10-1)*

Ethernet stack.

[subsection](#page-15-4) [8.3.1.](#page-15-4)

[Mode\(\)](#page-18-2).

The following section only describes additional CAN XL Transceiver specific 'Functional specifications'. The Specification of CAN Transceiver Driver [\[3\]](#page-6-4) is the base of this

For a description of the specific functional behavior of CAN XL refer to the Specification

<span id="page-12-3"></span>**[CP\_SWS\_CanXLTrcv\_00001]** dThe CanTrcv\_Init() shall be extended by all functionality necessary to initialize the CanXLTransceiverDriver.c*[\(SRS\\_Can\\_02002,](#page-11-0)*

The operation mode of each CAN XL Transceiver is controlled only via the CAN stack over CanTrcv\_SetOpMode() as described in the Specification of CAN Transceiver Driver [\[3\]](#page-6-4). Any transceiver mode request over the Ethernet stack has no influence on the actual operation mode of a CAN XL Transceiver. The corresponding APIs are only required so that the CanXLTransceiverDriver is compatible with the Ethernet stack. In order to inform the Ethernet stack whether a communication via the CAN bus is possible or not, the link state known in the Ethernet stack is reused. The current link state consists of the CAN XL Transceiver operation mode (CANTRCV\_TR-CVMODE\_NORMAL, CANTRCV\_TRCVMODE\_STANDBY or CANTRCV\_TRCVMODE\_SLEEP), the status (CAN\_ERRORSTATE\_ACTIVE, CAN\_ERRORSTATE\_PASSIVE or CAN\_ER-RORSTATE\_BUSOFF) of the corresponding physical CAN bus and the requested link state (ETHTRCV\_LINK\_STATE\_DOWN or ETHTRCV\_LINK\_STATE\_ACTIVE) from the

The Ethernet transceiver mode is stored by the CAN XL Transceiver Driver, and returned on request. See [subsection](#page-16-0) [8.3.2](#page-16-0) and [subsection](#page-17-0) [8.3.3](#page-17-0) for the behavior of [CanXLTrcv\\_SetTransceiverMode\(\)](#page-17-2) and [CanXLTrcv\\_GetTransceiver-](#page-18-2)

<span id="page-12-4"></span>**[CP\_SWS\_CanXLTrcv\_00050]** dThe Ethernet transceiver mode shall initially be set to

The requested Ethernet link state is stored by the CAN XL Transceiver Driver, and updated via [CanXLTrcv\\_TransceiverLinkStateRequest](#page-16-2) as described in

<span id="page-12-5"></span>**[CP\_SWS\_CanXLTrcv\_00051]** dThe requested Ethernet link state shall initially be set

13 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

The status of the physical CAN bus to which a CAN XL Transceiver is connected is reported as CAN error state from the CanXLDriver to the CanXLTransceiverDriver

<span id="page-13-1"></span>**[CP\_SWS\_CanXLTrcv\_00002]** dThe link state reported by [CanXLTrcv\\_-](#page-19-2) [GetLinkState](#page-19-2) shall be ETHTRCV\_LINK\_STATE\_ACTIVE if the CAN XL Transceiver operation mode is CANTRCV\_TRCVMODE\_NORMAL, the stored CAN error state is CAN\_ERRORSTATE\_ACTIVE or CAN\_ERRORSTATE\_PASSIVE and the requested link

<span id="page-13-2"></span>**[CP\_SWS\_CanXLTrcv\_00033]** dThe link state reported by [CanXLTrcv\\_-](#page-19-2) [GetLinkState](#page-19-2) shall be ETHTRCV\_LINK\_STATE\_DOWN if the requested link state is ETHTRCV\_LINK\_STATE\_DOWN (independent of the current CAN XL Transceiver

<span id="page-13-3"></span>**[CP\_SWS\_CanXLTrcv\_00034]** dThe link state reported by [CanXLTrcv\\_-](#page-19-2) [GetLinkState](#page-19-2) shall be ETHTRCV\_LINK\_STATE\_DOWN if the stored CAN error state is CAN\_ERRORSTATE\_BUSOFF (independent of the current CAN XL Transceiver

<span id="page-13-6"></span>**[CP\_SWS\_CanXLTrcv\_00052]** dThe stored CAN error state shall be initialized as

<span id="page-13-4"></span>**[CP\_SWS\_CanXLTrcv\_00036]** dThe link state reported by [CanXLTrcv\\_-](#page-19-2) [GetLinkState](#page-19-2) shall be ETHTRCV\_LINK\_STATE\_DOWN if the CAN XL Transceiver operation mode is CANTRCV\_TRCVMODE\_STANDBY or CANTRCV\_TRCVMODE\_- SLEEP (independent of the stored CAN error state and the requested link state).c

The wake up handling for each CAN XL Transceiver is only performed via the CAN stack as described in the Specification of CAN Transceiver Driver [\[3\]](#page-6-4). The Ethernet stack is neither part of the wake up handling nor is it informed about a occurred wake up event. The power saving state of a CAN XL Transceiver is indicated to the Ethernet stack as ETHTRCV\_LINK\_STATE\_DOWN (refer to [\[CP\\_SWS\\_CanXLTrcv\\_00036\]](#page-13-4)). After a successful wake up sequence the Ethernet stack can be informed over the link state (refer to [\[CP\\_SWS\\_CanXLTrcv\\_00002\]](#page-13-1)) that a communication via the CAN bus

<span id="page-13-5"></span>**[CP\_SWS\_CanXLTrcv\_00037]** dThe [CanXLTrcv\\_CheckWakeup](#page-20-2) shall not actively participate in the wake up handling of the CAN XL transceiver.c*[\(SRS\\_Can\\_02002\)](#page-11-0)*

14 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

via [CanXLTrcv\\_ReportErrorState](#page-15-6) each time it is changed.

state is ETHTRCV\_LINK\_STATE\_ACTIVE.c*[\(SRS\\_Can\\_02002\)](#page-11-0)*

operation mode and the stored CAN error state).c*[\(SRS\\_Can\\_02002\)](#page-11-0)*

operation mode and the requested link state).c*[\(SRS\\_Can\\_02002\)](#page-11-0)*

CAN\_ERRORSTATE\_BUSOFF.c*[\(SRS\\_Can\\_02002\)](#page-11-0)*

*[\(SRS\\_Can\\_02002\)](#page-11-0)*

is possible again.

<span id="page-13-0"></span>**7.3 Wake up handling**

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [19] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in BSW modules. Based on this foundation, the following section specifies particular

*Type of error Related error code Error value*

API called with null pointer parameter CANXLTRCV\_E\_PARAM\_POINTER 0x02 API service used without initialization CANXLTRCV\_E\_UNINIT 0x11 Invalid error state CANXLTRCV\_E\_INVALID\_ERROR\_STATE 0x30 Invalid link state CANXLTRCV\_E\_INVALID\_LINK\_STATE 0x31

c*[\(SRS\\_BSW\\_00327,](#page-10-2) [SRS\\_BSW\\_00350,](#page-10-3) [SRS\\_BSW\\_00385,](#page-10-4) [SRS\\_BSW\\_00386\)](#page-10-5)*

15 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

CANXLTRCV\_E\_INVALID\_TRANSCEIVER 0x01

<span id="page-14-0"></span>**7.4 Error Classification**

<span id="page-14-1"></span>**7.4.1 Development Errors**

<span id="page-14-6"></span>**[CP\_SWS\_CanXLTrcv\_10002]** d

API called with wrong parameter for the CAN

<span id="page-14-2"></span>**7.4.2 Runtime Errors**

<span id="page-14-3"></span>**7.4.3 Transient Faults**

<span id="page-14-4"></span>**7.4.4 Production Errors**

There are no addtitional runtime errors.

There are no addtitional transient faults.

There are no addtitional production errors.

There are no addtitional extended production errors.

<span id="page-14-5"></span>**7.4.5 Extended Production Errors**

transceiver

errors arranged in the respective subsections below.

Please note, that the CAN XL Transceiver Driver uses the MSN CanTrcv for parts that are shared with the [\[3,](#page-6-4) CAN Transceiver Driver] and the MSN CanXL-Trcv for extensions defined in this document. Deviating from SRS\_BSW\_00101 and SRS\_BSW\_00407, the CAN XL Transceiver Driver does not provide separate Init and GetVersionInfo APIs with the MSN CanXL. Following SWS\_MemMap\_00022, memory sections associated with APIs defined in this document will use the MSN CanXL, and also symbolic name values referring to containers

defined in this document will use the MSN CanXL to follow TPS\_ECUC\_02108.

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Can Can\_GeneralTypes.h Can\_ErrorStateType Eth Eth\_GeneralTypes.h Eth\_ModeType EthTrcv Eth\_GeneralTypes.h EthTrcv\_LinkStateType Std Std\_Types.h Std\_ReturnType

<span id="page-15-0"></span>**8 API specification**

<span id="page-15-1"></span>**8.1 Imported types**

<span id="page-15-2"></span>**8.2 Type definitions**

There are no additional type definitions.

<span id="page-15-4"></span>**8.3.1 CanXLTrcv\_ReportErrorState**

*Service Name* CanXLTrcv\_ReportErrorState

)

*Syntax* Std\_ReturnType CanXLTrcv\_ReportErrorState ( uint8 Transceiver,

Can\_ErrorStateType ErrorState

<span id="page-15-6"></span>5

16 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

<span id="page-15-3"></span>**8.3 Function definitions**

<span id="page-15-5"></span>**[CP\_SWS\_CanXLTrcv\_10001]** d

*Service ID [hex]* 0x1

*Sync/Async* Synchronous

c*()*

**[CP\_SWS\_CanXLTrcv\_10006]** d

4

*Return value* Std\_ReturnType E\_OK: Report was successful E\_NOT\_OK: Call was rejected

c*[\(SRS\\_Can\\_02002,](#page-11-0) [SRS\\_BSW\\_00310,](#page-10-6) [SRS\\_BSW\\_00369,](#page-10-7) [SRS\\_BSW\\_00357,](#page-10-8)*

Note: The service [CanXLTrcv\\_ReportErrorState\(\)](#page-15-6) is implemented in CanXL-TransceiverDriver and called by CanXLDriver after each change of the CAN

**[CP\_SWS\_CanXLTrcv\_00032]** dThe CAN error state shall be stored for each CAN XL Transceiver in the CanXLTransceiverDriver and shall be updated at each call of

**[CP\_SWS\_CanXLTrcv\_00038]** dIf development error detection is enabled: the function shall check that the service CanTrcv\_Init() was previously called. If the check fails,

**[CP\_SWS\_CanXLTrcv\_00039]** dIf development error detection is enabled: the function shall check the parameter Transceiver for being valid. If the check fails, the function

**[CP\_SWS\_CanXLTrcv\_00040]** dIf development error detection is enabled: the function shall check the parameter ErrorState for being valid. If the check fails, the function

the function shall raise the development error CANXLTRCV\_E\_UNINIT.c*()*

shall raise the development error CANXLTRCV\_E\_INVALID\_TRANSCEIVER.c*()*

shall raise the development error CANXLTRCV\_E\_INVALID\_ERROR\_STATE.c*()*

*Syntax* Std\_ReturnType CanXLTrcv\_TransceiverLinkStateRequest (

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

EthTrcv\_LinkStateType LinkState

TrcvIdx Index of the transceiver within the context of the Transceiver

<span id="page-16-2"></span>Driver

17 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

LinkState The link state of a physical connection. 5

ErrorState New error state of the corresponding CAN controller

*Parameters (in)* Transceiver CAN transceiver to which API call has to be applied

*Reentrancy* Non Reentrant

*Available via* CanXLTrcv.h

*[SRS\\_BSW\\_00406,](#page-10-9) [SRS\\_Can\\_01097\)](#page-10-10)*

*Description* Reports each change of the CAN error state.

error state at the corresponding CAN XL controller.

<span id="page-16-0"></span>**8.3.2 CanXLTrcv\_TransceiverLinkStateRequest**

*Service Name* CanXLTrcv\_TransceiverLinkStateRequest

)

uint8 TrcvIdx,

<span id="page-16-1"></span>**[CP\_SWS\_CanXLTrcv\_10011]** d

*Service ID [hex]* 0x02

*Parameters (in)*

*Sync/Async* Asynchronous

the [CanXLTrcv\\_ReportErrorState\(\)](#page-15-6).c*()*

*Parameters (inout)* None *Parameters (out)* None

E\_NOT\_OK: The request has not been accepted

4

c*[\(SRS\\_Can\\_02002,](#page-11-0) [SRS\\_BSW\\_00310,](#page-10-6) [SRS\\_BSW\\_00369,](#page-10-7) [SRS\\_BSW\\_00406\)](#page-10-9)*

Note: This API is derived from Ethernet Transceiver Driver ([SWS\_EthTrcv\_91025]). For better understanding of the API's original intention you may check [\[7,](#page-6-8) Ethernet

**[CP\_SWS\_CanXLTrcv\_00041]** dThe requested link state shall be stored for each CAN XL Transceiver in the CanXLTransceiverDriver and shall be updated at each call

**[CP\_SWS\_CanXLTrcv\_00047]** dIf development error detection is enabled: the function shall check that the service CanTrcv\_Init was previously called. If the check fails, the

**[CP\_SWS\_CanXLTrcv\_00048]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall

**[CP\_SWS\_CanXLTrcv\_00049]** dIf development error detection is enabled: the function shall check the parameter LinkState for being valid. If the check fails, the function shall

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Transceiver Driver 5

18 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Description* Request the given link state for the given transceiver

of [CanXLTrcv\\_TransceiverLinkStateRequest\(\)](#page-16-2).c*()*

function shall raise the development error CANXLTRCV\_E\_UNINIT.c*()*

raise the development error CANXLTRCV\_E\_INVALID\_TRANSCEIVER.c*()*

raise the development error CANXLTRCV\_E\_INVALID\_LINK\_STATE.c*()*

*Syntax* Std\_ReturnType CanXLTrcv\_SetTransceiverMode ( uint8 TrcvIdx, Eth\_ModeType TrcvMode

Interface] and [\[12,](#page-6-11) Ethernet Transceiver Driver].

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanXLTrcv.h

See also [section](#page-12-2) [7.2.](#page-12-2)

<span id="page-17-0"></span>**8.3.3 CanXLTrcv\_SetTransceiverMode**

*Service Name* CanXLTrcv\_SetTransceiverMode

<span id="page-17-2"></span>)

<span id="page-17-1"></span>**[CP\_SWS\_CanXLTrcv\_10010]** d

*Service ID [hex]* 0x03

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST: enable the transceiver and request to trigger a wake-up on the network, if the used PHY support such a feature. E.g. used for PHYs compliant

4

TrcvMode ETH\_MODE\_DOWN: disable the transceiver

to OA TC10

c*[\(SRS\\_Can\\_02002,](#page-11-0) [SRS\\_BSW\\_00310,](#page-10-6) [SRS\\_BSW\\_00369,](#page-10-7) [SRS\\_BSW\\_00406\)](#page-10-9)*

Note: This API is derived from Ethernet Transceiver Driver ([SWS\_EthTrcv\_00042]). For better understanding of the API's original intention you may check [\[7,](#page-6-8) Ethernet

**[CP\_SWS\_CanXLTrcv\_00005]** dThe set transceiver mode shall be stored for each CAN XL Transceiver in the CanXLTransceiverDriver and shall be updated at each call of [CanXLTrcv\\_SetTransceiverMode\(\)](#page-17-2). The CanXLTrcv shall directly

**[CP\_SWS\_CanXLTrcv\_00006]** dA new requested CanXLTrcv mode shall overwrite the last requested CanXLTrcv mode. If ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_RE-

**[CP\_SWS\_CanXLTrcv\_00011]** dIf development error detection is enabled: the function shall check that the service CanTrcv\_Init was previously called. If the check fails, the

**[CP\_SWS\_CanXLTrcv\_00012]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall

<span id="page-18-2"></span>5

19 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

QUEST was requested, ETH\_MODE\_ACTIVE shall be stored.c*()*

*Syntax* Std\_ReturnType CanXLTrcv\_GetTransceiverMode ( uint8 TrcvIdx,

Eth\_ModeType\* TrcvModePtr

function shall raise the development error CANXLTRCV\_E\_UNINIT.c*()*

raise the development error CANXLTRCV\_E\_INVALID\_TRANSCEIVER.c*()*

E\_NOT\_OK: Service denied

*Return value* Std\_ReturnType E\_OK: Service accepted

*Description* Enables / disables the indexed transceiver

Interface] and [\[12,](#page-6-11) Ethernet Transceiver Driver].

call EthIf\_TrcvModeIndication().c*()*

<span id="page-18-0"></span>**8.3.4 CanXLTrcv\_GetTransceiverMode**

*Service Name* CanXLTrcv\_GetTransceiverMode

)

<span id="page-18-1"></span>**[CP\_SWS\_CanXLTrcv\_10009]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanXLTrcv.h

See also [section](#page-12-2) [7.2.](#page-12-2)

ETH\_MODE\_ACTIVE: enable the transceiver

ETH\_MODE\_ACTIVE: the transceiver is enable

E\_NOT\_OK: transceiver could not be initialized

4

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Transceiver Driver

c*[\(SRS\\_Can\\_02002,](#page-11-0) [SRS\\_BSW\\_00310,](#page-10-6) [SRS\\_BSW\\_00369,](#page-10-7) [SRS\\_BSW\\_00406\)](#page-10-9)*

Note: This API is derived from Ethernet Transceiver Driver ([SWS\_EthTrcv\_00048]). For better understanding of the API's original intention you may check [\[7,](#page-6-8) Ethernet

**[CP\_SWS\_CanXLTrcv\_00015]** dThe function shall return the stored requested transceiver mode in CanXLTransceiverDriver for the corresponding transceiver.c

**[CP\_SWS\_CanXLTrcv\_00016]** dIf development error detection is enabled: the function shall check that the service CanTrcv\_Init was previously called. If the check fails, the

**[CP\_SWS\_CanXLTrcv\_00017]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall

**[CP\_SWS\_CanXLTrcv\_00018]** dIf development error detection is enabled: the function shall check the parameter TrcvModePtr for being valid. If the check fails, the function

function shall raise the development error CANXLTRCV\_E\_UNINIT.c*()*

raise the development error CANXLTRCV\_E\_INVALID\_TRANSCEIVER.c*()*

shall raise the development error CANXLTRCV\_E\_PARAM\_POINTER.c*()*

<span id="page-19-2"></span>EthTrcv\_LinkStateType\* LinkStatePtr

5

20 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

*Parameters (out)* TrcvModePtr ETH\_MODE\_DOWN: the transceiver is disabled

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the state of the indexed transceiver

Interface] and [\[12,](#page-6-11) Ethernet Transceiver Driver].

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* CanXLTrcv.h

See also [section](#page-12-2) [7.2.](#page-12-2)

<span id="page-19-0"></span>**8.3.5 CanXLTrcv\_GetLinkState**

<span id="page-19-1"></span>**[CP\_SWS\_CanXLTrcv\_10008]** d

*Service ID [hex]* 0x06

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanXLTrcv\_GetLinkState

)

*Syntax* Std\_ReturnType CanXLTrcv\_GetLinkState ( uint8 TrcvIdx,

*()*

*Parameters (inout)* None

ETHTRCV\_LINK\_STATE\_ACTIVE: transceiver is connected

E\_NOT\_OK: The function could not be successfully executed

E\_NOT\_OK: transceiver could not be initialized

4 *Parameters (in)* TrcvIdx Index of the transceiver within the context of the Transceiver Driver

*Parameters (out)* LinkStatePtr ETHTRCV\_LINK\_STATE\_DOWN: transceiver is disconnected

c*[\(SRS\\_Eth\\_00040,](#page-11-1) [SRS\\_Can\\_02002,](#page-11-0) [SRS\\_BSW\\_00310,](#page-10-6) [SRS\\_BSW\\_00369,](#page-10-7) [SRS\\_-](#page-10-9)*

Note: This API is derived from Ethernet Transceiver Driver ([SWS\_EthTrcv\_00061]). For better understanding of the API's original intention you may check [\[7,](#page-6-8) Ethernet

**[CP\_SWS\_CanXLTrcv\_00020]** dIf development error detection is enabled: the function shall check that the service CanTrcv\_Init() was previously called. If the check fails, the

**[CP\_SWS\_CanXLTrcv\_00021]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall

**[CP\_SWS\_CanXLTrcv\_00022]** dIf development error detection is enabled: the function shall check the parameter LinkStatePtr for being valid. If the check fails, the function

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Transceiver Driver

5

21 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

*Return value* Std\_ReturnType E\_OK: The function has been successfully executed

function shall raise the development error CANXLTRCV\_E\_UNINIT.c*()*

raise the development error CANXLTRCV\_E\_INVALID\_TRANSCEIVER.c*()*

shall raise the development error CANXLTRCV\_E\_PARAM\_POINTER.c*()*

*Parameters (inout)* None

*Available via* CanXLTrcv.h

*[BSW\\_00406\)](#page-10-9)*

See also [section](#page-12-2) [7.2.](#page-12-2)

<span id="page-20-0"></span>**8.3.6 CanXLTrcv\_CheckWakeup**

*Service Name* CanXLTrcv\_CheckWakeup

<span id="page-20-2"></span>)

*Syntax* Std\_ReturnType CanXLTrcv\_CheckWakeup ( uint8 TrcvIdx

<span id="page-20-1"></span>**[CP\_SWS\_CanXLTrcv\_10007]** d

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the link state of the indexed transceiver

Interface] and [\[12,](#page-6-11) Ethernet Transceiver Driver].

4

c*[\(SRS\\_Eth\\_00108,](#page-11-2) [SRS\\_Can\\_02002,](#page-11-0) [SRS\\_BSW\\_00310,](#page-10-6) [SRS\\_BSW\\_00369,](#page-10-7) [SRS\\_-](#page-10-9)*

Note: This API is derived from Ethernet Transceiver Driver ([SWS\_EthTrcv\_00134]). For better understanding of the API's original intention you may check [\[7,](#page-6-8) Ethernet

**[CP\_SWS\_CanXLTrcv\_00035]** dThis function shall have no functional behaviour and

**[CP\_SWS\_CanXLTrcv\_00027]** dIf development error detection is enabled: The function CanXLTrcv\_CheckWakeup() shall check that the service CanTrcv\_Init was previously called. If the check fails, the function shall raise the development error CANXL-

**[CP\_SWS\_CanXLTrcv\_00028]** dIf development error detection is enabled: The function CanXLTrcv\_CheckWakeup() shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error CANXLTRCV\_E\_IN-

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

In this chapter all interfaces required from other modules are listed.

The CAN XL Transceiver Driver does not specify any mandatory interfaces.

This section defines all interfaces, which are required to fulfill an optional functionality

22 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

*Description* Service is called by EthIf in case a wake-up interrupt is detected.

*Available via* CanXLTrcv.h

Interface] and [\[12,](#page-6-11) Ethernet Transceiver Driver].

*[BSW\\_00406\)](#page-10-9)*

return E\_OK.c*()*

TRCV\_E\_UNINIT.c*()*

VALID\_TRANSCEIVER.c*()*

<span id="page-21-0"></span>**8.4 Callback notifications**

<span id="page-21-1"></span>**8.5 Scheduled functions**

<span id="page-21-2"></span>**8.6 Expected interfaces**

<span id="page-21-3"></span>**8.6.1 Mandatory interfaces**

<span id="page-21-4"></span>**8.6.2 Optional interfaces**

of the module.

been read out. If the function is triggered by previous call of EthTrcv\_SetTransceiverMode it can directly be called within the trigger function.

**[CP\_SWS\_CanXLTrcv\_10004]** d

<span id="page-22-0"></span>**8.6.3 Configurable interfaces**

c*()*

*API Function Header File Description*

EthIf\_TrcvModeIndication EthIf.h Called asynchronously when a mode change has

The CAN XL Transceiver Driver does not specify any configurable interfaces.

23 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

«module» EthIf

CanXLTrcv\_ReportErrorState(Transceiver, CAN\_ERRORSTATE\_BUSOFF)

 -

CanXLTrcv\_ReportErrorState(Transceiver, CAN\_ERRORSTATE\_BUSOFF)

 -

 \$%-

 

&

!"##

CanXLTrcv\_GetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*\*)

<span id="page-23-0"></span>**9 Sequence diagrams**

«peripheral» CanController

[error signaling enabled]

-

 

BusOffDetection()

 

-

  '- !(

CheckForBusOffConditions()

%&

[error signaling disabled]

alt

<span id="page-23-1"></span>**9.1 CanXL BusOff handling for Ethernet**

 

 

«module» CanXL

opt BusOff detected

**Figure 9.1: CanXL BusOff handling for Ethernet**

24 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

AUTOSAR CP R22-11

«module» CanXLTrcv

<span id="page-24-0"></span>**10 Configuration specification**

CAN XL Transceiver Driver.

SWS\_BSWGeneral.

<span id="page-24-3"></span>**10.2.1 CanXLTrcvChannel**

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-24-1"></span>**10.1 How to read this chapter**

<span id="page-24-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-12-0) and Chapter [8.](#page-15-0)

**SWS Item [ECUC\_CanTrcv\_00195] Container Name** CanXLTrcvChannel **Parent Container** CanTrcvChannel

**SWS Item [ECUC\_CanTrcv\_00196] Parameter Name** CanXLTrcvEthEcucPartitionRef

**Parent Container** [CanXLTrcvChannel](#page-24-4)

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-24-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-24-2) specifies the structure (containers) and the parameters of the module

Chapter [10.3](#page-25-0) specifies published information of the module CAN XL Tranceiver Driver.

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**Description** This container is specified in the SWS CAN XL Transceiver Driver and represents a

**Pre-compile time** X All Variants

provide the extended CanXLTrcv API.

**Link time** –

**Post-build time** –

**Description** Maps the Ethernet Interface access to the CAN XL transceiver channel to zero or one

5

25 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

ECUC partitions.

<span id="page-24-4"></span>CAN XL transceiver channel. If this container is present, the CAN transceiver will

intend to leave Chapter [10.1](#page-24-1) in the specification to guarantee comprehension.

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

26 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Reference to EcucPartition

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-25-0"></span>**10.3 Published Information**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-26-0"></span>**A Not applicable requirements**

specification.c*()*

**[CP\_SWS\_CanXLTrcv\_NA\_00999]** dThese requirements are not applicable to this

27 of 27 Document ID 1015: AUTOSAR\_SWS\_CANXLTransceiverDriver