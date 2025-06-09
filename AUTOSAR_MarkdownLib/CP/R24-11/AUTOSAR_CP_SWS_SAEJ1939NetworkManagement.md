Management for SAE J1939

• Changed lower layer to LSduR

• Added configuration of dynamic

handle IDs to configuration

• Added information about automatic

• Fixed generic component names

• Improved structure of error sections

• Replaced error descriptions with

• Clarification of AC transmission

• Constraint regarding detection of

• Changed Document Status from Final to

• Changed document name to include

**Document Title** Specification of Network

**Document Change History**

"CP"

addressing

• Converted to LATEX

• No content changes

generated tables

address conflicts

published

5

1 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 612

J1939

• Changed header file structure

• Fixed include hierarchy

container

timeout

claiming

production error

• Fixed state diagram

• Harmonized J1939NM\_E\_UNINIT

• Removed multiple configuration

• Improved handling of meta data

• Reliable TxConfirmation replaces

• Support for networks without address

• Fixed state notifications to BswM

• Introduction of further error classes

• Enhanced description of extended

J1939NM\_E\_ADDRESS\_LOST

• Fixed usage of 'const' in NM APIs

• Introduction of random delays

• Harmonized with SWS BSW General

• Removed configurable dummy APIs

• Additional development errors for function parameter checks

• Removed change documentation

• SetEventStatus replaces ReportErrorStatus

• Address coordination for gateways

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration • Initial release

2 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

J1939

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

J1939

[1 Introduction and Functional Overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related Documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to Other Modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional Specification](#page-14-0) 15

[8 API Specification](#page-27-0) 28

4 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

[8.1 API Parameter Checking](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2 Imported Types](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3 Type Definitions](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.1 J1939Nm\\_ConfigType](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . 29

[7.1 Overview](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Module Handling](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.1 Initialization](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.2 Timing Related Functionality](#page-15-0) . . . . . . . . . . . . . . . . . . . 16 [7.3 Network Management States of the J1939Nm](#page-16-0) . . . . . . . . . . . . . . . 17 [7.3.1 ECU Startup](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.3.2 Address Loss](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3.3 ECU Shutdown](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4 Transmission of AddressClaimed](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 [7.5 Reception of AddressClaimed](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.6 Request for AddressClaimed](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.7 Address Coordination](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.8 Error Classification](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.8.1 Development Errors](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.8.2 Runtime Errors](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.8.3 Production Errors](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.8.4 Extended Production Errors](#page-25-2) . . . . . . . . . . . . . . . . . . . . 26

[3.1 Input Documents & Related Standards and Norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related Specifications](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to Car Domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File Structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Code File Structure](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.2 Header File Structure](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . 12

[1.1 Network Management According to SAE J1939](#page-6-1) . . . . . . . . . . . . . . 7 [1.2 J1939 Network Management BSW Module](#page-6-2) . . . . . . . . . . . . . . . . . 7

**Contents**

J1939

[8.4 Function Definitions](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.4.1 J1939Nm\\_Init](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.4.2 J1939Nm\\_DeInit](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.4.3 J1939Nm\\_GetVersionInfo](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [8.4.4 J1939Nm\\_NetworkRequest](#page-31-0) . . . . . . . . . . . . . . . . . . . . 32 [8.4.5 J1939Nm\\_NetworkRelease](#page-31-1) . . . . . . . . . . . . . . . . . . . . 32 [8.4.6 J1939Nm\\_GetState](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.4.7 J1939Nm\\_GetBusOffDelay](#page-33-0) . . . . . . . . . . . . . . . . . . . . 34 [8.4.8 J1939Nm\\_PassiveStartUp](#page-33-1) . . . . . . . . . . . . . . . . . . . . 34 [8.5 Callback Notifications](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.5.1 J1939Nm\\_RxIndication](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . 35 [8.5.2 J1939Nm\\_TxConfirmation](#page-35-0) . . . . . . . . . . . . . . . . . . . . 36 [8.5.3 J1939Nm\\_RequestIndication](#page-35-1) . . . . . . . . . . . . . . . . . . . 36 [8.6 Scheduled Functions](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.6.1 J1939Nm\\_MainFunction](#page-37-0) . . . . . . . . . . . . . . . . . . . . . 38 [8.7 Expected Interfaces](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.7.1 Mandatory Interfaces](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.7.2 Optional Interfaces](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.7.3 Configurable Interfaces](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . 39 [8.7.3.1 <User\\_AddressClaimedIndication>](#page-38-2) . . . . . . . . . . . 39

[9 Sequence Diagrams](#page-40-0) 41

[10 Configuration Specification](#page-42-0) 43

[A Not Applicable Requirements](#page-72-0) 73

[B Change History of AUTOSAR Traceable Items](#page-73-0) 74

5 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

[lease R24-11](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [B.1.1 Added Specification Items in R24-11](#page-73-2) . . . . . . . . . . . . . . . 74 [B.1.2 Changed Specification Items in R24-11](#page-73-3) . . . . . . . . . . . . . 74

[B.1 Traceable Item History of this Document According to AUTOSAR Re-](#page-73-1)

[10.1 Containers and Configuration Parameters](#page-43-0) . . . . . . . . . . . . . . . . . 44 [10.1.1 J1939Nm](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.1.2 J1939NmGeneral](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.1.3 J1939NmConfigSet](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . 51 [10.1.4 J1939NmSharedAddressSpace](#page-51-0) . . . . . . . . . . . . . . . . . 52 [10.1.5 J1939NmChannel](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [10.1.6 J1939NmTxPdu](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [10.1.7 J1939NmRxPdu](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.1.8 J1939NmNodeSpecificDemEventParameterRefs](#page-56-0) . . . . . . . . 57 [10.1.9 J1939NmNode](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.1.10 J1939NmExternalNode](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . 65 [10.2 Configuration of NM Interface](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . 72

[9.1 Transmission of AddressClaimed](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . 41 [9.2 Reception of AddressClaimed](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . 41 [9.3 Request for AddressClaimed](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . 42

J1939

[B.1.3 Deleted Specification Items in R24-11](#page-73-4) . . . . . . . . . . . . . . 74

[lease R23-11](#page-73-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [B.2.1 Added Specification Items in R23-11](#page-73-6) . . . . . . . . . . . . . . . 74 [B.2.2 Changed Specification Items in R23-11](#page-73-7) . . . . . . . . . . . . . 74 [B.2.3 Deleted Specification Items in R23-11](#page-73-8) . . . . . . . . . . . . . . 74

[B.2 Traceable Item History of this Document According to AUTOSAR Re-](#page-73-5)

6 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-6-0"></span>**1 Introduction and Functional Overview**

[Basic Software](#page-7-1) module [J1939 Network Management](#page-7-2).

unique address to each ECU.

[Request Manager](#page-7-10)).

<span id="page-6-1"></span>**1.1 Network Management According to SAE J1939**

[address](#page-7-7)). The [AddressClaimed](#page-7-3) [PG](#page-7-6) must also be sent upon request.

<span id="page-6-2"></span>**1.2 J1939 Network Management BSW Module**

does not send any messages during startup or after address loss.

This specification specifies the functionality, API and the configuration of the AUTOSAR

In contrast to other AUTOSAR network management approaches, the task of [J1939](#page-7-2) [network management](#page-7-2) is not to handle sleep and wake-up of ECUs, but to assign a

This is achieved by sending the [AddressClaimed](#page-7-3) ([AC](#page-7-4), 0x0EE00) [parameter](#page-7-5) [group](#page-7-5) ([PG](#page-7-6)) at start-up, which announces the desired address. If another ECU claims the same address, and has higher priority, the ECU has to go silent after sending the [CannotClaimAddress](#page-7-3) [parameter group](#page-7-5) ([AC](#page-7-4) with null address 0xFE as [source](#page-7-7)

The [J1939 Network Management](#page-7-2) module ([J1939Nm](#page-7-8)) handles received and transmitted [AddressClaimed](#page-7-3) ([AC](#page-7-4)) [PGs](#page-7-6). It supports transmission of [AC](#page-7-4) on start-up, after a contending [AC](#page-7-4) received from another [node](#page-7-9), and on request (triggered by the [J1939](#page-7-10)

Besides this, the [J1939 Network Management](#page-7-2) module also ensures that the ECU

7 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

<span id="page-7-3"></span><span id="page-7-1"></span>**Description**

<span id="page-7-35"></span><span id="page-7-33"></span><span id="page-7-27"></span><span id="page-7-22"></span>not defined by AUTOSAR

<span id="page-7-13"></span>0xFE BSW Basic Software (module) BswM Basic Software Mode Manager

<span id="page-7-36"></span>ComM Communication Manager DA Destination Address

<span id="page-7-31"></span><span id="page-7-29"></span><span id="page-7-20"></span><span id="page-7-10"></span><span id="page-7-2"></span>tion errors

<span id="page-7-19"></span>NAME The 64 bit NAME of a [Node](#page-7-9)

<span id="page-7-26"></span><span id="page-7-25"></span>Nm Network Management Interface

<span id="page-7-18"></span>RQST J1939 Request [PG](#page-7-6) ([PGN](#page-7-11) = 0x0EA00) RTE AUTOSAR Runtime Environment

<span id="page-7-24"></span><span id="page-7-8"></span>J1939Nm SAE J1939 Network Management J1939Rm SAE J1939 Request Manager

<span id="page-7-37"></span>NodeChannel The connection of a [node](#page-7-9) to one channel

<span id="page-7-17"></span><span id="page-7-16"></span>PDUF PDU Format, the middle byte of the 18 bit [PGN](#page-7-11) PDUS PDU Specific, the lower byte of the 18 bit [PGN](#page-7-11)

<span id="page-7-39"></span><span id="page-7-38"></span>SchM Basic Software Schedule Manager, part of the [RTE](#page-7-18)

<span id="page-7-28"></span><span id="page-7-23"></span>CanIf CAN Interface

<span id="page-7-21"></span>LSduR L-SDU Router

<span id="page-7-6"></span><span id="page-7-5"></span>PG Parameter Group

<span id="page-7-12"></span><span id="page-7-7"></span>SA Source Address

**Abbreviation / Acronym**

The glossary below includes acronyms and abbreviations relevant to the [SAE J1939](#page-7-2) [Network Management](#page-7-2) module that are not included in the [\[1,](#page-8-2) AUTOSAR Glossary].

<span id="page-7-4"></span>AC J1939 AddressClaimed [PG](#page-7-6) ([PGN](#page-7-11) = 0x0EE00), CannotClaimAddress when [SA](#page-7-12) =

<span id="page-7-34"></span>CDD Complex Driver, any software that interfaces directly with AUTOSAR [BSW](#page-7-13), but is

<span id="page-7-30"></span>DEM Diagnostic Event Manager, stores diagnostic events, including extended produc-

<span id="page-7-32"></span>DET Default Error Tracer, supports development and run-time error reporting

<span id="page-7-15"></span><span id="page-7-14"></span>DP Data Page, the most significant bit (MSB) of the 18 bit [PGN](#page-7-11) EDP Extended Data Page, the second bit (after MSB) of the 18 bit [PGN](#page-7-11)

<span id="page-7-9"></span>Node J1939 node - can be attached to more than one channel

<span id="page-7-11"></span>PGN Parameter Group Number (18 bits, contains [EDP](#page-7-14), [DP](#page-7-15), [PDUF](#page-7-16), [PDUS](#page-7-17))

8 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-8-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-8-5"></span><span id="page-8-4"></span>[3] SAE J1939-81 Network Management

AUTOSAR\_CP\_SWS\_LSduRouter

AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-8-9"></span>[8] Specification of Network Management

[4] Layered Software Architecture

<span id="page-8-7"></span>[6] Specification of CAN Interface

<span id="page-8-3"></span>[2] General Specification of Basic Software Modules

<span id="page-8-6"></span>[5] Specification of Linklayer Sdu Routing Module

<span id="page-8-8"></span>[7] Specification of a Request Manager for SAE J1939 AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-8-10"></span>[9] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

<span id="page-8-11"></span>[10] Specification of Diagnostic Event Manager

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-8-16"></span>[15] Requirements on BSW Modules for SAE J1939

<span id="page-8-17"></span>[16] General Requirements on Basic Software Modules

AUTOSAR\_CP\_SWS\_CommunicationStackTypes

9 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

<span id="page-8-15"></span>[14] Specification of Communication Manager AUTOSAR\_CP\_SWS\_COMManager

<span id="page-8-13"></span>[12] Complex Driver design and integration guideline

<span id="page-8-12"></span>[11] Specification of Default Error Tracer

<span id="page-8-14"></span>[13] Specification of ECU Configuration

AUTOSAR\_CP\_RS\_SAEJ1939

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-8-18"></span>[17] Specification of Communication Stack Types

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-8-2"></span>[1] Glossary

<span id="page-8-1"></span>**3.1 Input Documents & Related Standards and Norms**

J1939

<span id="page-9-1"></span>[18] Specification of Standard Types

<span id="page-9-2"></span>[19] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-9-0"></span>**3.2 Related Specifications**

<span id="page-9-3"></span>[20] System Template

AUTOSAR\_CP\_SWS\_StandardTypes

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR provides a General Specification on [Basic Software](#page-7-1) modules [\[2,](#page-8-3) SWS

Thus, the specification [\[2,](#page-8-3) SWS BSW General] shall be considered as additional and

10 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

BSW General], which is also valid for [SAE J1939 Network Management](#page-7-2).

required specification for [SAE J1939 Network Management](#page-7-2).

J1939

<span id="page-10-0"></span>**4 Constraints and assumptions**

The [J1939 Network Management](#page-7-2) module does not support all features defined in

• Changing the [NAME](#page-7-19) of a [node](#page-7-9) using the Name Management protocol.

• Detection of address violations by messages other than [AddressClaimed](#page-7-3).

J1939 is developed by the SAE as a standard for heavy-duty on-highway, farming, and

11 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

construction vehicles. It is not applicable to passenger cars or light trucks.

• Changing the address of a [node](#page-7-9) after reception of CommandedAddress or after

<span id="page-10-1"></span>**4.1 Limitations**

[\[3,](#page-8-4) SAE J1939-81], especially:

an address loss.

<span id="page-10-2"></span>**4.2 Applicability to Car Domains**

J1939

<span id="page-11-0"></span>**5 Dependencies to Other Modules**

modules of the [J1939 Network Management](#page-7-2).

<span id="page-11-1"></span>**5.1 File Structure**

General].

General].

<span id="page-11-2"></span>**5.1.1 Code File Structure**

<span id="page-11-3"></span>**5.1.2 Header File Structure**

The [\[4,](#page-8-5) EXP Layered Software Architecture] shows an overview of the neighboring

The [J1939 Network Management](#page-7-2) module ([J1939Nm](#page-7-8)) has direct interfaces and/or configuration dependencies towards the [L-SDU Router](#page-7-20) ([LSduR](#page-7-21), [\[5,](#page-8-6) SWS L-SDU Router]), [CAN Interface](#page-7-22) ([CanIf](#page-7-23), [\[6,](#page-8-7) SWS CAN Interface]), the [J1939 Request](#page-7-10) [Manager](#page-7-10) ([J1939Rm](#page-7-24), [\[7,](#page-8-8) SWS SAE J1939 Request Manager]), the [Network Man](#page-7-25)[agement Interface](#page-7-25) ([Nm](#page-7-26), [\[8,](#page-8-9) SWS Network Management]), the [Basic Software](#page-7-27) [Mode Manager](#page-7-27) ([BswM](#page-7-28), see [\[9,](#page-8-10) SWS Basic Software Mode Manager]), the [Diag](#page-7-29)[nostic Event Manager](#page-7-29) ([DEM](#page-7-30), [\[10,](#page-8-11) SWS Diagnostic Event Manager]), and the [De](#page-7-31)[fault Error Tracer](#page-7-31) ([DET](#page-7-32), [\[11,](#page-8-12) SWS Default Error Tracer]), and also to [Complex](#page-7-33) [Drivers](#page-7-33) ([CDD](#page-7-34), see [\[12,](#page-8-13) CDD Design And Integration Guideline] and [\[13,](#page-8-14) TPS ECU Configuration]). Besides these, there are also indirect dependencies towards the [Com-](#page-7-35)

The [J1939 Network Management](#page-7-2) module includes header files of the [L-SDU](#page-7-20) [Router](#page-7-20), the [Network Management Interface](#page-7-25), the [J1939 Request Manager](#page-7-10),

For details, refer to the subsection 5.1.6 "Code file structure" of the [\[2,](#page-8-3) SWS BSW

For details, refer to the subsection 5.1.7 "Header file structure" of the [\[2,](#page-8-3) SWS BSW

12 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

[munication Manager](#page-7-35) ([ComM](#page-7-36), [\[14,](#page-8-15) SWS Communication Manager]).

the [Diagnostic Event Manager](#page-7-29), and the [Default Error Tracer](#page-7-31).

J1939

[\[SWS\\_J1939Nm\\_00059\]](#page-39-0) [\[SWS\\_J1939Nm\\_00060\]](#page-22-1)

[\[SWS\\_J1939Nm\\_00005\]](#page-15-1) [\[SWS\\_J1939Nm\\_00025\]](#page-27-3) [\[SWS\\_J1939Nm\\_00026\]](#page-27-4) [\[SWS\\_J1939Nm\\_00067\]](#page-36-1)

[\[SWS\\_J1939Nm\\_00002\]](#page-14-4) [\[SWS\\_J1939Nm\\_00007\]](#page-17-0)

[\[SWS\\_J1939Nm\\_00003\]](#page-14-5) [\[SWS\\_J1939Nm\\_00032\]](#page-29-3)

[\[SWS\\_J1939Nm\\_00009\]](#page-17-1) [\[SWS\\_J1939Nm\\_00016\]](#page-20-1) [\[SWS\\_J1939Nm\\_00017\]](#page-20-2) [\[SWS\\_J1939Nm\\_00019\]](#page-21-1) [\[SWS\\_J1939Nm\\_00062\]](#page-21-2) [\[SWS\\_J1939Nm\\_00073\]](#page-20-3)

[\[SWS\\_J1939Nm\\_00005\]](#page-15-1)

[\[SWS\\_J1939Nm\\_00033\]](#page-30-1)

[\[SWS\\_J1939Nm\\_00012\]](#page-25-3)

[\[SWS\\_J1939Nm\\_00012\]](#page-25-3)

[\[SWS\\_J1939Nm\\_00012\]](#page-25-3)

[\[SWS\\_J1939Nm\\_00012\]](#page-25-3)

[\[SWS\\_J1939Nm\\_00012\]](#page-25-3)

[\[SWS\\_J1939Nm\\_00031\]](#page-29-2)

[\[SWS\\_J1939Nm\\_00012\]](#page-25-3)

The following tables reference the requirements specified in [\[15,](#page-8-16) SRS SAE J1939] (Requirements on BSW Modules for SAE J1939) and [\[16,](#page-8-17) SRS BSW General] and

<span id="page-12-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

component that is not required in the ECU shall be configurable at

Modules shall allow the enabling/ disabling of detection and reporting of

configuration and conditions for

function to read out the version information of a dedicated module

production errors and extended

of production errors - the ability to heal from previously detected

errors with the same root cause.

module shall provide an interface for

module shall provide an interface for

module shall report a failed address claim to the Diagnostic Event

module shall perform an initial address claim at startup

<span id="page-12-6"></span>**[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_J1939Nm\\_00006\]](#page-15-2) [\[SWS\\_J1939Nm\\_00039\]](#page-37-3)

5

13 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

<span id="page-12-10"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_J1939Nm\\_00012\]](#page-25-3)

<span id="page-12-2"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_J1939Nm\\_00002\]](#page-14-4)

<span id="page-12-8"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-12-4"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-12-5"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-12-16"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-12-11"></span>**[SRS\_BSW\_00466]** Classification of extended production errors

<span id="page-12-12"></span>**[SRS\_BSW\_00469]** Fault detection and healing of

<span id="page-12-13"></span>**[SRS\_BSW\_00470]** Execution frequency of production error detection

<span id="page-12-15"></span>**[SRS\_BSW\_00472]** Avoid detection of two production

<span id="page-12-1"></span>**[SRS\_J1939\_00030]** The J1939 Network Management

<span id="page-12-3"></span>**[SRS\_J1939\_00031]** The J1939 Network Management

<span id="page-12-9"></span>**[SRS\_J1939\_00032]** The J1939 Network Management

<span id="page-12-7"></span>**[SRS\_J1939\_00033]** The J1939 Network Management

Manager

<span id="page-12-14"></span>**[SRS\_BSW\_00471]** Do not cause dead-locks on detection

pre-compile-time

development errors.

detecting an error

implementation

production errors

production errors

module initialization

module shutdown

links to the fulfillment of these.

J1939

[\[SWS\\_J1939Nm\\_00014\]](#page-19-1) [\[SWS\\_J1939Nm\\_00016\]](#page-20-1) [\[SWS\\_J1939Nm\\_00017\]](#page-20-2) [\[SWS\\_J1939Nm\\_00018\]](#page-20-4) [\[SWS\\_J1939Nm\\_00019\]](#page-21-1) [\[SWS\\_J1939Nm\\_00020\]](#page-21-3) [\[SWS\\_J1939Nm\\_00021\]](#page-22-2) [\[SWS\\_J1939Nm\\_00062\]](#page-21-2) [\[SWS\\_J1939Nm\\_00068\]](#page-15-3) [\[SWS\\_J1939Nm\\_00069\]](#page-15-4) [\[SWS\\_J1939Nm\\_00073\]](#page-20-3) [\[SWS\\_J1939Nm\\_00074\]](#page-21-4)

[\[SWS\\_J1939Nm\\_00016\]](#page-20-1) [\[SWS\\_J1939Nm\\_00017\]](#page-20-2) [\[SWS\\_J1939Nm\\_00018\]](#page-20-4) [\[SWS\\_J1939Nm\\_00019\]](#page-21-1) [\[SWS\\_J1939Nm\\_00022\]](#page-23-1) [\[SWS\\_J1939Nm\\_00023\]](#page-23-2) [\[SWS\\_J1939Nm\\_00043\]](#page-35-2) [\[SWS\\_J1939Nm\\_00062\]](#page-21-2)

[\[SWS\\_J1939Nm\\_00010\]](#page-17-2) [\[SWS\\_J1939Nm\\_00011\]](#page-17-3) [\[SWS\\_J1939Nm\\_00015\]](#page-19-2) [\[SWS\\_J1939Nm\\_00021\]](#page-22-2) [\[SWS\\_J1939Nm\\_00044\]](#page-31-2) [\[SWS\\_J1939Nm\\_00045\]](#page-31-3) [\[SWS\\_J1939Nm\\_00063\]](#page-18-1) [\[SWS\\_J1939Nm\\_00064\]](#page-18-2) [\[SWS\\_J1939Nm\\_00065\]](#page-19-3) [\[SWS\\_J1939Nm\\_00066\]](#page-19-4)

[\[SWS\\_J1939Nm\\_00010\]](#page-17-2) [\[SWS\\_J1939Nm\\_00013\]](#page-18-3) [\[SWS\\_J1939Nm\\_00061\]](#page-18-4) [\[SWS\\_J1939Nm\\_00063\]](#page-18-1)

[\[SWS\\_J1939Nm\\_00073\]](#page-20-3) [\[SWS\\_J1939Nm\\_00074\]](#page-21-4)

[\[SWS\\_J1939Nm\\_00071\]](#page-23-3) [\[SWS\\_J1939Nm\\_00072\]](#page-24-2)

[\[SWS\\_J1939Nm\\_00073\]](#page-20-3)

4

**Table 6.1: Requirements Tracing**

14 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Requirement Description Satisfied by**

AddressClaimed PG

module shall only allow

address claim

module shall react correctly to contending address claims

module shall react to requests for the

communication after a successful

module shall delay communication after initial address claim

module shall route received address claims to connected channels

<span id="page-13-0"></span>**[SRS\_J1939\_00034]** The J1939 Network Management

<span id="page-13-3"></span>**[SRS\_J1939\_00035]** The J1939 Network Management

<span id="page-13-1"></span>**[SRS\_J1939\_00036]** The J1939 Network Management

<span id="page-13-2"></span>**[SRS\_J1939\_00037]** The J1939 Network Management

<span id="page-13-4"></span>**[SRS\_J1939\_00049]** J1939 Modules shall support Meta Data

<span id="page-13-5"></span>**[SRS\_J1939\_00051]** The J1939 Network Management

J1939

<span id="page-14-0"></span>**7 Functional Specification**

[Chapter](#page-42-0) [10.](#page-42-0)

<span id="page-14-1"></span>**7.1 Overview**

to a contending address claim.

<span id="page-14-2"></span>**7.2 Module Handling**

[Management](#page-7-2) module.

<span id="page-14-3"></span>**7.2.1 Initialization**

<span id="page-14-4"></span>**[SWS\_J1939Nm\_00002]**

<span id="page-14-5"></span>**[SWS\_J1939Nm\_00003]**

the uninitialized state.c

This chapter defines the behavior of the [J1939 Network Management](#page-7-2) module. The API of the module is defined in [Chapter](#page-27-0) [8,](#page-27-0) while the configuration is defined in chapter

The [J1939 Network Management](#page-7-2) module supports transmission and reception of [AddressClaimed](#page-7-3) [PGs](#page-7-6), and handling of requests for the [AddressClaimed](#page-7-3) [PG](#page-7-6). It also ensures that the ECU does not send messages during the initial address claiming phase or after the ECU sent a [CannotClaimAddress](#page-7-3) [PG](#page-7-6) because it lost its address

This section contains description of auxiliary functionality of the [J1939 Network](#page-7-2)

The [J1939 Network Management](#page-7-2) module is initialized via [J1939Nm\\_Init](#page-29-4), and de-initialized via [J1939Nm\\_DeInit](#page-29-5). Except for [J1939Nm\\_GetVersionInfo](#page-30-2) and [J1939Nm\\_Init](#page-29-4), the API functions of the [J1939 Network Management](#page-7-2) module

dA call to [J1939Nm\\_Init](#page-29-4) initializes all internal variables and sets the [J1939 Net-](#page-7-2)

dA call to [J1939Nm\\_DeInit](#page-29-5) sets the [J1939 Network Management](#page-7-2) module back to

15 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

may only be called after the module has been properly initialized.

*Upstream requirements:* [SRS\\_J1939\\_00030,](#page-12-1) [SRS\\_BSW\\_00406](#page-12-2)

[work Management](#page-7-2) module to the initialized state.c

*Upstream requirements:* [SRS\\_J1939\\_00031](#page-12-3)

J1939

<span id="page-15-1"></span>**[SWS\_J1939Nm\_00005]**

<span id="page-15-2"></span>**[SWS\_J1939Nm\_00006]**

<span id="page-15-3"></span>**[SWS\_J1939Nm\_00068]**

<span id="page-15-4"></span>**[SWS\_J1939Nm\_00069]**

[node](#page-7-9) as seed.c

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-12-4) [SRS\\_BSW\\_00386](#page-12-5)

tection is enabled via [J1939NmDevErrorDetect](#page-48-0).c

<span id="page-15-0"></span>**7.2.2 Timing Related Functionality**

cyclically via the [J1939Nm\\_MainFunction](#page-37-4).

*Upstream requirements:* [SRS\\_BSW\\_00478](#page-12-6)

a request for the [AddressClaimed](#page-7-3) [PG](#page-7-6).

*Upstream requirements:* [SRS\\_J1939\\_00034](#page-13-0)

*Upstream requirements:* [SRS\\_J1939\\_00034](#page-13-0)

[J1939NmBusOffDelayTickPeriod](#page-48-1).c

[tion](#page-37-4) for timing related purposes.c

dWhen [J1939Nm\\_Init](#page-29-4) is called in initialized state, the [J1939 Network Man](#page-7-2)[agement](#page-7-2) module shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code [J1939NM\\_E\\_REINIT](#page-24-3) if development error de-

To be able to measure times, the [J1939 Network Management](#page-7-2) module is triggered

dThe [J1939 Network Management](#page-7-2) module shall use the [J1939Nm\\_MainFunc-](#page-37-4)

The recovery after a bus off must be delayed by a random time to avoid repeating bus offs when two [nodes](#page-7-9) try to claim the same address. This random delay is also required when sending a [CannotClaimAddress](#page-7-3) [PG](#page-7-6) after a contending address claim or after

dThe [J1939Nm](#page-7-8) shall calculate a random number for delaying bus off recovery and transmission of a [CannotClaimAddress](#page-7-3) [PG](#page-7-6). The calculation shall use the [NAME](#page-7-19) of a

dWhen [J1939Nm\\_GetBusOffDelay](#page-33-2) is called, [J1939Nm](#page-7-8) shall return a random number based on the [NAMEs](#page-7-19) of all [nodes](#page-7-9) attached to the reported channel. This random number gives the delay time, based on the tick time configured via

16 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

/BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION)

BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE)

<span id="page-16-0"></span>**7.3 Network Management States of the J1939Nm**

called [NodeChannel](#page-7-37) hereafter.

PowerOff

J1939Nm\_RxIndication(AC)

<span id="page-16-1"></span>**7.3.1 ECU Startup**

J1939Nm\_NetworkRelease() /Nm\_BusSleepMode()

[node](#page-7-9)), and the transitions between these states:

J1939Nm\_Init()

BswM\_J1939Nm\_StateChangeNotification (NM\_STATE\_BUS\_SLEEP)

/BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE)

[face](#page-7-25) and to the [Basic Software Mode Manager](#page-7-27).

ports states to the [BswM](#page-7-28) separately for each [NodeChannel](#page-7-37).

work request issued from the [ComM](#page-7-36) via [NM Interface](#page-7-25).

While the [NM Interface](#page-7-25) handles network management states on channel level, the [J1939 Network Management](#page-7-2) module needs a finer granularity, because several [nodes](#page-7-9) can be attached to each channel. The connection of a [node](#page-7-9) to one channel is

The following picture shows the internal NM related states of the [J1939 Network](#page-7-2) [Management](#page-7-2) module for one of its [NodeChannels](#page-7-37) (i.e. one channel of a single

> J1939Nm\_NetworkRequest() /LSduR\_J1939NmTransmit(AC) Nm\_NetworkMode()

SleepMode (NM\_MODE\_BUS\_SLEEP)

NetworkMode (NM\_MODE\_NETWORK) Offline (NM\_STATE\_OFFLINE)

AcLost Claiming

J1939Nm\_RxIndication(AC)

NormalOperation (NM\_STATE\_NORMAL\_OPERATION)

250ms

**Figure 7.1: Internal states of J1939Nm with startup delay**

The [J1939 Network Management](#page-7-2) module reports state changes to the [NM Inter-](#page-7-25)

While the states reported to the [NM Interface](#page-7-25) are accumulated states of all [NodeChannels](#page-7-37) of a CAN channel, the [J1939 Network Management](#page-7-2) module re-

The [J1939 Network Management](#page-7-2) module starts all [NodeChannels](#page-7-37) in 'SleepMode' (corresponding to NM\_MODE\_BUS\_SLEEP). The CAN channels will be switched to 'NetworkMode' (corresponding to NM\_MODE\_NETWORK) immediately afterwards by a net-

17 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-17-0"></span>**[SWS\_J1939Nm\_00007]**

<span id="page-17-1"></span>**[SWS\_J1939Nm\_00009]**

<span id="page-17-2"></span>**[SWS\_J1939Nm\_00010]**

<span id="page-17-3"></span>**[SWS\_J1939Nm\_00011]**

*Upstream requirements:* [SRS\\_J1939\\_00036](#page-13-1)

*Upstream requirements:* [SRS\\_J1939\\_00030](#page-12-1)

*Upstream requirements:* [SRS\\_J1939\\_00033](#page-12-7)

shall silently assume the 'SleepMode' for all [NodeChannels](#page-7-37).c

[J1939NmChannelUsesAddressArbitration](#page-53-0) is enabled.c

(corresponding to NM\_STATE\_NORMAL\_OPERATION).

*Upstream requirements:* [SRS\\_J1939\\_00036,](#page-13-1) [SRS\\_J1939\\_00037](#page-13-2)

The [NM Interface](#page-7-25) expects an accumulated channel state.

dDuring initialization via [J1939Nm\\_Init](#page-29-4), the [J1939 Network Management](#page-7-2) module

dA call to [J1939Nm\\_NetworkRequest](#page-31-4) shall set all [NodeChannels](#page-7-37) of the reported channel to 'NetworkMode'. The [J1939 Network Management](#page-7-2) module shall notify this mode change to the [NM Interface](#page-7-25) via Nm\_NetworkMode, and shall trigger transmission of an [AddressClaimed](#page-7-3) [PG](#page-7-6) for each [NodeChannel](#page-7-37) where

The transmission of the [AddressClaimed](#page-7-3) [PG](#page-7-6) is described in detail in [Section](#page-20-0) [7.4.](#page-20-0)

When entering the network mode, the behavior of the [J1939 Network Management](#page-7-2) module depends on the configuration parameter [J1939NmNodeStartUpDelay](#page-64-1). Controlled by this parameter, the [J1939 Network Management](#page-7-2) module switches the state of the affected [NodeChannels](#page-7-37) either to the sub state 'Claiming' of the state 'Offline' (corresponding to NM\_STATE\_OFFLINE), or to the state 'NormalOperation'

dIf a [node](#page-7-9) of the [J1939 Network Management](#page-7-2) module is configured for deferred online state ([J1939NmNodeStartUpDelay](#page-64-1) enabled), its [NodeChannels](#page-7-37) shall enter the sub state 'Claiming' of the state 'Offline' immediately after the switch from 'SleepMode' to 'NetworkMode'. The [J1939 Network Management](#page-7-2) module shall report this state change to the [Basic Software Mode Manager](#page-7-27) via

dIf a [node](#page-7-9) of the [J1939 Network Management](#page-7-2) module is configured for immediate online state ([J1939NmNodeStartUpDelay](#page-64-1) disabled), its [NodeChan](#page-7-37)[nels](#page-7-37) shall enter the state 'NormalOperation' immediately after the switch from 'SleepMode' to 'NetworkMode'. The [J1939 Network Management](#page-7-2) module shall report this state change to the [Basic Software Mode Manager](#page-7-27) via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION).c

18 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE).c

J1939

<span id="page-18-1"></span>**[SWS\_J1939Nm\_00063]**

<span id="page-18-2"></span>**[SWS\_J1939Nm\_00064]**

<span id="page-18-4"></span>**[SWS\_J1939Nm\_00061]**

for this [NodeChannel](#page-7-37).c

<span id="page-18-3"></span>**[SWS\_J1939Nm\_00013]**

<span id="page-18-0"></span>**7.3.2 Address Loss**

(see [Section](#page-20-0) [7.4\)](#page-20-0).

*Upstream requirements:* [SRS\\_J1939\\_00036](#page-13-1)

*Upstream requirements:* [SRS\\_J1939\\_00037](#page-13-2)

*Upstream requirements:* [SRS\\_J1939\\_00037](#page-13-2)

*Upstream requirements:* [SRS\\_J1939\\_00036,](#page-13-1) [SRS\\_J1939\\_00037](#page-13-2)

Nm\_StateChangeNotification(NM\_STATE\_OFFLINE).c

dWhen all [NodeChannels](#page-7-37) of a channel are configured for deferred online state ([J1939NmNodeStartUpDelay](#page-64-1) enabled), the [J1939 Net](#page-7-2)[work Management](#page-7-2) module shall report the state change of these [NodeChannels](#page-7-37) to the 'Offline' state immediately to the [NM Interface](#page-7-25) via

dWhen the first [NodeChannel](#page-7-37) of a channel changes its state to 'NormalOperation', the [J1939 Network Management](#page-7-2) module shall report this state change immediately to the [NM Interface](#page-7-25) via

When a [NodeChannel](#page-7-37) has stayed for 250ms in state 'Claiming' after transmission of

dWhen [J1939Nm\\_TxConfirmation](#page-35-3) is called with result E\_OK for the initial [Ad](#page-7-3)[dressClaimed](#page-7-3) [PG](#page-7-6) of a [NodeChannel](#page-7-37) (transmitted during the transition to the 'Claiming' sub state), the [J1939 Network Management](#page-7-2) module shall start the delay timer

dWhen the delay timer of a [NodeChannel](#page-7-37) expires in sub state 'Claiming', the [J1939](#page-7-2) [Network Management](#page-7-2) module shall switch that [NodeChannel](#page-7-37) to state 'NormalOperation' and shall report this state change to the [Basic Software Mode Manager](#page-7-27) via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION).c

When a [node](#page-7-9) of the [J1939 Network Management](#page-7-2) module loses its claimed address on one of its channels (see [Section](#page-21-0) [7.5\)](#page-21-0), it will switch that [NodeChannel](#page-7-37) to the sub state 'AcLost' of state 'Offline', notifying the [NM Interface](#page-7-25) and the [BswM](#page-7-28) of this state change and sending a [CannotClaimAddress](#page-7-3) [PG](#page-7-6) for the losing [node](#page-7-9) on that channel

19 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION).c

the initial [AddressClaimed](#page-7-3) [PG](#page-7-6), it will switch to state 'NormalOperation'.

J1939

<span id="page-19-1"></span>**[SWS\_J1939Nm\_00014]**

<span id="page-19-3"></span>**[SWS\_J1939Nm\_00065]**

<span id="page-19-4"></span>**[SWS\_J1939Nm\_00066]**

<span id="page-19-0"></span>**7.3.3 ECU Shutdown**

<span id="page-19-2"></span>**[SWS\_J1939Nm\_00015]**

*Upstream requirements:* [SRS\\_J1939\\_00036](#page-13-1)

[terface](#page-7-25).

*Upstream requirements:* [SRS\\_J1939\\_00034](#page-13-0)

*Upstream requirements:* [SRS\\_J1939\\_00036](#page-13-1)

*Upstream requirements:* [SRS\\_J1939\\_00036](#page-13-1)

dWhen a [NodeChannel](#page-7-37) loses its address in 'NetworkMode', it shall switch to the sub state 'AcLost' of state 'Offline' and, after a delay calculated according to

dWhen a [NodeChannel](#page-7-37) switches from state 'NormalOperation' to the sub state 'AcLost' of state 'Offline', the [J1939 Network Manage](#page-7-2)[ment](#page-7-2) module shall notify the [Basic Software Mode Manager](#page-7-27) via

dWhen the last [NodeChannel](#page-7-37) of a channel changes its state to 'Offline', the [J1939](#page-7-2) [Network Management](#page-7-2) module shall report this state change immediately to the [NM](#page-7-25)

To shut down the network, [ComM](#page-7-36) calls the Nm\_NetworkRelease API of the [NM In](#page-7-25)[terface](#page-7-25), which in turn calls [J1939Nm\\_NetworkRelease](#page-31-5). The [J1939 Network](#page-7-2) [Management](#page-7-2) module will then switch to 'SleepMode', and notify this to the [NM In-](#page-7-25)

dA call to [J1939Nm\\_NetworkRelease](#page-31-5) shall set all [NodeChannels](#page-7-37) of the reported channel to 'SleepMode'. The J1939 Network Management module shall notify this mode change to the [NM Interface](#page-7-25) via Nm\_BusSleepMode, and shall report a state change to 'SleepMode' to the [NM Interface](#page-7-25) via Nm\_StateChangeNotification(NM\_STATE\_BUS\_SLEEP) and to [BswM](#page-7-28) via

20 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_BUS\_SLEEP).c

[Interface](#page-7-25) via Nm\_StateChangeNotification(NM\_STATE\_OFFLINE).c

BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE).c

[\[SWS\\_J1939Nm\\_00068\]](#page-15-3), trigger transmission of a [CannotClaimAddress](#page-7-3) [PG](#page-7-6).c

J1939

<span id="page-20-0"></span>**7.4 Transmission of AddressClaimed**

<span id="page-20-1"></span>**[SWS\_J1939Nm\_00016]**

duR\_J1939NmTransmit.c

<span id="page-20-3"></span>**[SWS\_J1939Nm\_00073]**

<span id="page-20-2"></span>**[SWS\_J1939Nm\_00017]**

<span id="page-20-4"></span>**[SWS\_J1939Nm\_00018]**

cant) byte of the meta data item.c

[nel](#page-7-37) that stores only the last transmission request is sufficient.

[J1939\\_00049](#page-13-4)

variable [source address](#page-7-7) contained in the meta data of the PDU.

*Upstream requirements:* [SRS\\_J1939\\_00033,](#page-12-7) [SRS\\_J1939\\_00034,](#page-13-0) [SRS\\_J1939\\_00035](#page-13-3)

For each [NodeChannel](#page-7-37), the [J1939 Network Management](#page-7-2) module needs to ensure that a contending [AddressClaimed](#page-7-3) [PG](#page-7-6) or a request for [AddressClaimed](#page-7-3) is answered by at least one [AddressClaimed](#page-7-3) [PG](#page-7-6). If an [AddressClaimed](#page-7-3) [PG](#page-7-6) is still pending for that [NodeChannel](#page-7-37), but now a [CannotClaimAddress](#page-7-3) [PG](#page-7-6) must be sent, it suffices to send the [CannotClaimAddress](#page-7-3). Therefore, a single buffer per [NodeChan-](#page-7-37)

For the transmission of both the [AddressClaimed](#page-7-3) and the [CannotClaimAddress](#page-7-3) [PG](#page-7-6), the [J1939 Network Management](#page-7-2) module uses just one PDU per channel with

dWhen the [J1939 Network Management](#page-7-2) module needs to send an [Address-](#page-7-3)[Claimed](#page-7-3) (or [CannotClaimAddress](#page-7-3)) [PG](#page-7-6), and no previous transmission is pending, it shall directly forward the corresponding PDU to the [CAN Interface](#page-7-22) via LS-

*Upstream requirements:* [SRS\\_J1939\\_00033,](#page-12-7) [SRS\\_J1939\\_00034,](#page-13-0) [SRS\\_J1939\\_00035,](#page-13-3) [SRS\\_-](#page-13-4)

dThe [J1939 Network Management](#page-7-2) module shall use a meta data item of type CAN\_ID\_32 to provide the [source address](#page-7-7) of transmitted [AddressClaimed](#page-7-3) and [CannotClaimAddress](#page-7-3) [PGs](#page-7-6). The [source address](#page-7-7) resides in the last (least signifi-

dWhen the [J1939 Network Management](#page-7-2) module needs to send an [Address-](#page-7-3)[Claimed](#page-7-3) (or [CannotClaimAddress](#page-7-3)) [PG](#page-7-6), and the [CAN Interface](#page-7-22) has not yet called [J1939Nm\\_TxConfirmation](#page-35-3) for the previous transmission, the [J1939 Net-](#page-7-2)

dApart from the initial [AddressClaimed](#page-7-3) [PG](#page-7-6), the [J1939 Network Management](#page-7-2) module shall buffer only the latest [AddressClaimed](#page-7-3) or [CannotClaimAddress](#page-7-3) [PG](#page-7-6).c

Rationale: The initial [AddressClaimed](#page-7-3) [PG](#page-7-6) must be transmitted before any [Cannot-](#page-7-3)[ClaimAddress](#page-7-3) [PG](#page-7-6) according to [\[3,](#page-8-4) SAE J1939-81]. Otherwise, the [J1939 Network](#page-7-2)

21 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

*Upstream requirements:* [SRS\\_J1939\\_00033,](#page-12-7) [SRS\\_J1939\\_00034,](#page-13-0) [SRS\\_J1939\\_00035](#page-13-3)

[work Management](#page-7-2) module shall buffer this [PG](#page-7-6) for later transmission.c

*Upstream requirements:* [SRS\\_J1939\\_00034,](#page-13-0) [SRS\\_J1939\\_00035](#page-13-3)

J1939

[Management](#page-7-2) module should report current state even if the original request preceded

dA call to [J1939Nm\\_TxConfirmation](#page-35-3) with result E\_OK shall trigger transmission of a buffered [AddressClaimed](#page-7-3) or [CannotClaimAddress](#page-7-3) [PG](#page-7-6) via LS-

dWhen LSduR\_J1939NmTransmit returns with E\_NOT\_OK or when [J1939Nm\\_Tx-](#page-35-3)[Confirmation](#page-35-3) is called with result E\_NOT\_OK, the transmission of that [PG](#page-7-6) shall be

The [source address](#page-7-7) of received [AddressClaimed](#page-7-3) [PGs](#page-7-6) must be immediately compared to the [source addresses](#page-7-7) of all [NodeChannels](#page-7-37) attached to the same channel (see [J1939NmNodePreferredAddress](#page-63-0)). If any of these matches, the payload of the received [PG](#page-7-6) must be compared to the configured [NAME](#page-7-19) for the matching [source](#page-7-7) [address](#page-7-7) (see [J1939NmNodeNameXxx](#page-60-0)), and depending on the relative priority, the [J1939 Network Management](#page-7-2) module must send an [AddressClaimed](#page-7-3) or a [Can](#page-7-3)[notClaimAddress](#page-7-3) [PG](#page-7-6). The priority is determined by the numerical value of the [NAME](#page-7-19).

To be able to identify the [source address](#page-7-7), the PDU associated with the [Address-](#page-7-3)[Claimed](#page-7-3) [PG](#page-7-6) shall have a variable [source address](#page-7-7) contained in the meta data of

dThe [J1939 Network Management](#page-7-2) module shall use a meta data item of type CAN\_ID\_32 to determine the [source address](#page-7-7) of received [AddressClaimed](#page-7-3) and [CannotClaimAddress](#page-7-3) [PGs](#page-7-6). The [source address](#page-7-7) resides in the last (least signifi-

dIf [J1939NmChannelUsesAddressArbitration](#page-53-0) is enabled, a call to [J1939Nm\\_-](#page-34-2) [RxIndication](#page-34-2) indicating reception of an [AddressClaimed](#page-7-3) [PG](#page-7-6) with one of the

22 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

the PDU. In addition, the priority needs to be ignored for this PDU.

*Upstream requirements:* [SRS\\_J1939\\_00034,](#page-13-0) [SRS\\_J1939\\_00049](#page-13-4)

*Upstream requirements:* [SRS\\_J1939\\_00033,](#page-12-7) [SRS\\_J1939\\_00034,](#page-13-0) [SRS\\_J1939\\_00035](#page-13-3)

*Upstream requirements:* [SRS\\_J1939\\_00033,](#page-12-7) [SRS\\_J1939\\_00034,](#page-13-0) [SRS\\_J1939\\_00035](#page-13-3)

a state change.

<span id="page-21-1"></span>**[SWS\_J1939Nm\_00019]**

duR\_J1939NmTransmit.c

<span id="page-21-2"></span>**[SWS\_J1939Nm\_00062]**

<span id="page-21-4"></span>**[SWS\_J1939Nm\_00074]**

<span id="page-21-3"></span>**[SWS\_J1939Nm\_00020]**

cant) byte of the meta data item.c

*Upstream requirements:* [SRS\\_J1939\\_00034](#page-13-0)

<span id="page-21-0"></span>**7.5 Reception of AddressClaimed**

triggered again.c

J1939

[source addresses](#page-7-7) configured via [J1939NmNodePreferredAddress](#page-63-0) and a payload that has a higher numerical value than the [NAME](#page-7-19) for this [source address](#page-7-7) configured via [J1939NmNodeNameXxx](#page-60-0) shall trigger transmission of an [AddressClaimed](#page-7-3)

dIf [J1939NmChannelUsesAddressArbitration](#page-53-0) is enabled, a call to [J1939Nm\\_-](#page-34-2) [RxIndication](#page-34-2) indicating reception of an [AddressClaimed](#page-7-3) [PG](#page-7-6) with one of the [source addresses](#page-7-7) configured via [J1939NmNodePreferredAddress](#page-63-0) and a payload that has a lower numerical value than the [NAME](#page-7-19) for this [source address](#page-7-7) configured via [J1939NmNodeNameXxx](#page-60-0) shall induce a state change of the according

The state change to 'Offline' will be notified to the [NM Interface](#page-7-25) and the [Basic](#page-7-27) [Software Mode Manager](#page-7-27) and will trigger transmission of a [CannotClaimAddress](#page-7-3)

Sometimes, the application needs to know the content of all [AddressClaimed](#page-7-3) messages on the bus, e.g. to build up a table that maps functions to addresses. The [J1939 Network Management](#page-7-2) module shall support this use case via a generic call-

dIf enabled via [J1939NmUserCallout](#page-49-0), the [J1939Nm](#page-7-8) shall forward the [source ad](#page-7-7)[dress](#page-7-7) and the content of each [AddressClaimed](#page-7-3) [PG](#page-7-6) to the call-out function <[User\\_-](#page-38-3)

When the [J1939 Network Management](#page-7-2) module receives a request for the [Ad](#page-7-3)[dressClaimed](#page-7-3) [PGN](#page-7-11) from the [J1939 Request Manager](#page-7-10), it will answer either with an [AddressClaimed](#page-7-3) or with a [CannotClaimAddress](#page-7-3) [PG](#page-7-6), depending on the current

Independent of the request being global or specific, the transmitted [PG](#page-7-6) is always global.

23 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

[AddressClaimedIndication](#page-38-3)> (see [\[SWS\\_J1939Nm\\_00028\]](#page-38-4)).c

[PG](#page-7-6) for the according [NodeChannel](#page-7-37).c

*Upstream requirements:* [SRS\\_J1939\\_00034,](#page-13-0) [SRS\\_J1939\\_00036](#page-13-1)

[NodeChannel](#page-7-37) to the sub state 'AcLost' of state 'Offline'.c

See also [Section](#page-20-0) [7.4.](#page-20-0)

[PG](#page-7-6) (see [Section](#page-20-0) [7.4\)](#page-20-0).

out function (see [Section](#page-21-0) [7.5\)](#page-21-0).

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-12-8)

<span id="page-22-0"></span>**7.6 Request for AddressClaimed**

<span id="page-22-1"></span>**[SWS\_J1939Nm\_00060]**

state (see below).

<span id="page-22-2"></span>**[SWS\_J1939Nm\_00021]**

J1939

<span id="page-23-1"></span>**[SWS\_J1939Nm\_00022]**

<span id="page-23-2"></span>**[SWS\_J1939Nm\_00023]**

*Upstream requirements:* [SRS\\_J1939\\_00035](#page-13-3)

*Upstream requirements:* [SRS\\_J1939\\_00035](#page-13-3)

cause then no CAN messages can be received.

addresses on every bus on which they appear.

way and the [nodes](#page-7-9) on one channel.

*Upstream requirements:* [SRS\\_J1939\\_00051](#page-13-5)

<span id="page-23-0"></span>**7.7 Address Coordination**

There are two basic strategies:

addresses.

<span id="page-23-3"></span>**[SWS\_J1939Nm\_00071]**

state 'Claiming' of state 'Offline'.c

dA call to [J1939Nm\\_RequestIndication](#page-35-4) shall trigger transmission of an [Address-](#page-7-3)[Claimed](#page-7-3) [PG](#page-7-6) when the addressed [NodeChannel](#page-7-37) is in state 'NormalOperation' or sub

dA call to [J1939Nm\\_RequestIndication](#page-35-4) shall trigger transmission of a [Cannot-](#page-7-3)[ClaimAddress](#page-7-3) [PG](#page-7-6) after a delay calculated according to [\[SWS\\_J1939Nm\\_00068\]](#page-15-3)

The [J1939Nm\\_RequestIndication](#page-35-4) will never be triggered in state 'SleepMode', be-

The [J1939 Network Management](#page-7-2) module is able to coordinate the addresses of different J1939 channels connected to a gateway, so that routed messages have valid

1. Several J1939 channels form one common address space. In this scenario, the [J1939 Network Management](#page-7-2) module replicates all [AddressClaimed](#page-7-3) messages appearing on one of the networks on all other networks of the same address space. [Nodes](#page-7-9) connected via the gateway perform a direct arbitration of

2. Selected [nodes](#page-7-9) of one channel appear also on one or more other channels. In this scenario, the [J1939 Network Management](#page-7-2) module claims the addresses of configured external [nodes](#page-7-9). Address arbitration is performed between the gate-

A single gateway can combine both strategies for different sets of channels. The main difference of the strategies is that addresses are not shared in the second strategy, and

dIf gateway support is enabled via [J1939NmGatewaySupport](#page-49-1), and the configuration contains a [J1939NmSharedAddressSpace](#page-51-1), the [J1939Nm](#page-7-8) shall transmit [a](#page-51-1)ll [AddressClaimed](#page-7-3) messages received on one of the channels referenced by

24 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

therefore more than 254 [nodes](#page-7-9) can be present within one system.

when the addressed [NodeChannel](#page-7-37) is in sub state 'AcLost' of state 'Offline'.c

J1939

[J1939NmSharedAddressSpace](#page-51-1) on all other channels referenced by the same

dIf gateway support is enabled via [J1939NmGatewaySupport](#page-49-1), and the configuration contains a [J1939NmExternalNode](#page-65-0), the channels referenced by [J1939NmExternalNodeGatewayedChannelRef](#page-70-0) shall be treated like internal [NodeChannels](#page-7-37), with the difference that the state transition from 'SleepMode' to 'NetworkMode' is triggered by the reception of an [AddressClaimed](#page-7-3) message from the external [node](#page-7-9) and enters 'NormalOperation' immediately, and the transition to 'Sleep-Mode' is triggered by the reception of a [CannotClaimAddress](#page-7-3) message from the

The section 7.2 "Error Handling" of the [\[2,](#page-8-3) SWS BSW General] describes the error handling of the [Basic Software](#page-7-1) in detail. Above all, it constitutes a classification

Based on this foundation, this section specifies particular errors arranged in the re-

**[SWS\_J1939Nm\_00024] Definiton of development errors in module J1939Nm** d

*Type of error Related error code Error value*

The Init API was called twice J1939NM\_E\_REINIT 0x02

An API service was called with a NULL pointer J1939NM\_E\_PARAM\_POINTER 0x10 An API service was called with a wrong ID J1939NM\_E\_INVALID\_PDU\_SDU\_ID 0x11

An API was called with an unsupported PGN J1939NM\_E\_INVALID\_PGN 0x13 An API was called with an illegal priority J1939NM\_E\_INVALID\_PRIO 0x14 An API was called with an illegal node address J1939NM\_E\_INVALID\_ADDRESS 0x15 An API was called with an illegal node ID J1939NM\_E\_INVALID\_NODE 0x16

25 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939NM\_E\_UNINIT 0x01

<span id="page-24-7"></span><span id="page-24-6"></span><span id="page-24-3"></span>J1939NM\_E\_INIT\_FAILED 0x03

<span id="page-24-11"></span><span id="page-24-10"></span><span id="page-24-9"></span><span id="page-24-8"></span><span id="page-24-5"></span><span id="page-24-4"></span>J1939NM\_E\_INVALID\_NETWORK\_ID 0x12

scheme consisting of five error types which may occur in [BSW](#page-7-13) modules.

[J1939NmSharedAddressSpace](#page-51-1).c

*Upstream requirements:* [SRS\\_J1939\\_00051](#page-13-5)

<span id="page-24-2"></span>**[SWS\_J1939Nm\_00072]**

<span id="page-24-0"></span>**7.8 Error Classification**

spective subsections below.

<span id="page-24-1"></span>**7.8.1 Development Errors**

An API was called while the module was

J1939Nm\_Init was called with an invalid

An API service was called with wrong network

uninitialized

handle

c

configuration pointer

same [node](#page-7-9).c

J1939

<span id="page-25-0"></span>**7.8.2 Runtime Errors**

<span id="page-25-1"></span>**7.8.3 Production Errors**

<span id="page-25-3"></span>**[SWS\_J1939Nm\_00012]**

d

Detection Criteria:

There are no production errors.

<span id="page-25-2"></span>**7.8.4 Extended Production Errors**

Extended production errors are handled as events of the [Diagnostic Event Man](#page-7-29)[ager](#page-7-29). The event IDs are defined in the following tables, while the actual values are assigned externally by the configuration of the [Diagnostic Event Manager](#page-7-29), and

*Upstream requirements:* [SRS\\_J1939\\_00032,](#page-12-9) [SRS\\_BSW\\_00385,](#page-12-10) [SRS\\_BSW\\_00466,](#page-12-11) [SRS\\_-](#page-12-12)

Long Description: During start-up of the ECU, all [J1939Nm](#page-7-8) [nodes](#page-7-9) need to send an address claim to

networks where this can happen.

Secondary Parameters: Address claiming is started when a [node](#page-7-9) enters NetworkMode for a channel. 5

26 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

[BSW\\_00469,](#page-12-12) [SRS\\_BSW\\_00470,](#page-12-13) [SRS\\_BSW\\_00471,](#page-12-14) [SRS\\_BSW\\_00472](#page-12-15)

the bus and wait for acceptance of the claimed address. If another ECU claims the same address and has a higher priority, the ECU loses its address and stops communication. This is a critical problem, because [J1939Nm](#page-7-8) was not specified for

Fail When address claiming failed, because

event status

event status

[DEM](#page-7-30).

[DEM](#page-7-30).

Pass When address claiming succeeded,

<span id="page-25-4"></span>an AddressClaimed message with higher priority was received (see [\[SWS\\_J1939Nm\\_00021\]](#page-22-2)), the [J1939](#page-7-2) [Network Management](#page-7-2) module shall report the extended production error [J1939NM\\_E\\_ADDRESS\\_LOST](#page-25-4) with

DEM\_EVENT\_STATUS\_PREFAILED to

DEM\_EVENT\_STATUS\_PREPASSED to

because the [J1939 Network](#page-7-2) [Management](#page-7-2) entered the state 'NormalOperation' (see [\[SWS\\_J1939Nm\\_00011\]](#page-17-3) and [\[SWS\\_J1939Nm\\_00013\]](#page-18-3)), the [J1939](#page-7-2) [Network Management](#page-7-2) module shall report the extended production error [J1939NM\\_E\\_ADDRESS\\_LOST](#page-25-4) with

are included in the [J1939 Network Management](#page-7-2) module via Dem.h.

Error Name: J1939NM\_E\_ADDRESS\_LOST

Short Description: The desired address could not be claimed.

Runtime errors have not yet been classified.

J1939

time when addresses can change at run time or ECUs are attached later (or wake

4 Time Required: Typically 250ms after changing to NetworkMode, but possible during entire run

27 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

up later).

c

Monitor Frequency The bus is continuously monitored for [AddressClaimed](#page-7-3) messages.

J1939

The [J1939 Network Management](#page-7-2) module performs parameter checks for all called APIs. It reports the development error [J1939NM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-24-4) when a check of a PDU/SDU ID fails, [J1939NM\\_E\\_INVALID\\_NETWORK\\_ID](#page-24-5) when a check of a network handle fails, and [J1939NM\\_E\\_PARAM\\_POINTER](#page-24-6) when a call provides a NULL

dIf development error detection is enabled via [J1939NmDevErrorDetect](#page-48-0), the [J1939](#page-7-2) [Network Management](#page-7-2) module shall check PduIdType parameters (SDU/PDU IDs) of its API functions against the configured IDs, and shall report the development error [J1939NM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-24-4) when an unknown ID is provided by the call.c

dIf development error detection is enabled via [J1939NmDevErrorDetect](#page-48-0), the [J1939](#page-7-2) [Network Management](#page-7-2) module shall check NetworkHandleType parameters (network handles) of its API functions against the referenced network handles of [ComM](#page-7-36), and shall report the development error [J1939NM\\_E\\_INVALID\\_NETWORK\\_ID](#page-24-5) when an unknown

[J1939NM\\_E\\_PARAM\\_POINTER](#page-24-6) shall be reported as specified in [\[2,](#page-8-3) SWS BSW Gen-

In this section, all types used by the [J1939 Network Management](#page-7-2) module are listed

**[SWS\_J1939Nm\_00029] Definition of imported datatypes of module J1939Nm** d

5

28 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

<span id="page-27-0"></span>**8 API Specification**

<span id="page-27-3"></span>**[SWS\_J1939Nm\_00025]**

<span id="page-27-4"></span>**[SWS\_J1939Nm\_00026]**

handle is provided by the call.c

eral] by [SWS\_BSW\_00212].

<span id="page-27-2"></span>**8.2 Imported Types**

Comtype

together with the defining module:

*Module Header File Imported Type*

pointer.

<span id="page-27-1"></span>**8.1 API Parameter Checking**

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-12-5)

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-12-5)

J1939

4

The types that are declared in ComStack\_Types.h are defined in [\[17,](#page-8-18) SWS Communication Stack Types], while the types declared in Std\_Types.h are defined in [\[18,](#page-9-1)

Rte\_Dem\_Type.h Dem\_EventStatusType

Rte\_J1939Rm\_Type.h J1939Rm\_ExtIdType

Std\_Types.h Std\_VersionInfoType

**[SWS\_J1939Nm\_00030] Definition of datatype J1939Nm\_ConfigType** d

*Description* This is the base type for the configuration of the J1939 Network Management module.

A pointer to an instance of this structure will be used in the initialization of the J1939 Network

The content of this structure is defined in chapter 10 Configuration specification.

29 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

NmStack\_types.h Nm\_StateType

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Nm NmStack\_types.h Nm\_ModeType

Std Std\_Types.h Std\_ReturnType

c

SWS Standard Types].

<span id="page-28-0"></span>**8.3 Type Definitions**

*Kind* Structure

*Available via* J1939Nm.h

<span id="page-28-2"></span>**8.4 Function Definitions**

*Elements*

c

<span id="page-28-1"></span>**8.3.1 J1939Nm\_ConfigType**

*Name* J1939Nm\_ConfigType

<span id="page-28-3"></span>implementation specific *Type* –

Management module.

*Comment* –

This is a list of functions provided for upper layer modules.

J1939Rm Rte\_J1939Rm\_Type.h J1939Rm\_ExtIdInfoType

J1939

<span id="page-29-0"></span>**8.4.1 J1939Nm\_Init**

d

c

d

*Upstream requirements:* [SRS\\_J1939\\_00030](#page-12-1)

*Syntax* void J1939Nm\_Init (

)

*Service Name* J1939Nm\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Nm.h

See [Section](#page-14-3) [7.2.1](#page-14-3) for details.

by [SWS\_BSW\_00050].

<span id="page-29-1"></span>**8.4.2 J1939Nm\_DeInit**

See [Section](#page-27-1) [8.1](#page-27-1) for parameter checks.

*Upstream requirements:* [SRS\\_J1939\\_00031](#page-12-3)

*Syntax* void J1939Nm\_DeInit (

<span id="page-29-5"></span>void )

*Service Name* J1939Nm\_DeInit

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-29-2"></span>**[SWS\_J1939Nm\_00031] Definition of API function J1939Nm\_Init**

<span id="page-29-4"></span>[const J1939Nm\\_ConfigType\\*](#page-28-3) configPtr

[J1939NM\\_E\\_INIT\\_FAILED](#page-24-7) shall be reported as specified in [\[2,](#page-8-3) SWS BSW General]

5

30 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

*Parameters (in)* configPtr Pointer to selected configuration structure

<span id="page-29-3"></span>**[SWS\_J1939Nm\_00032] Definition of API function J1939Nm\_DeInit**

*Description* This function initializes the J1939 Network Management module.

J1939

4

*Description* This function resets the J1939 Network Management module to the uninitialized state.

<span id="page-30-1"></span>**[SWS\_J1939Nm\_00033] Definition of API function J1939Nm\_GetVersionInfo**

<span id="page-30-2"></span>Std\_VersionInfoType\* versionInfo

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

See subsection 8.3.4 "Get Version Information" of [\[2,](#page-8-3) SWS BSW General] for details. The module ID of the [J1939 Network Management](#page-7-2) is also defined in [\[2,](#page-8-3) SWS BSW

31 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

*Parameters (out)* None *Return value* None

c

d

c

General].

*Available via* J1939Nm.h

See [Section](#page-14-3) [7.2.1](#page-14-3) for details.

<span id="page-30-0"></span>**8.4.3 J1939Nm\_GetVersionInfo**

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-12-16)

*Service Name* J1939Nm\_GetVersionInfo

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* J1939Nm.h

See [Section](#page-27-1) [8.1](#page-27-1) for parameter checks.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* void J1939Nm\_GetVersionInfo (

*Description* Returns the version information of this module.

J1939

E\_NOT\_OK: Requesting of network has failed

<span id="page-31-0"></span>**8.4.4 J1939Nm\_NetworkRequest**

d

c

d

*Upstream requirements:* [SRS\\_J1939\\_00036](#page-13-1)

*Service Name* J1939Nm\_NetworkRequest

)

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Nm.h

See [Section](#page-16-1) [7.3.1](#page-16-1) for details.

<span id="page-31-1"></span>**8.4.5 J1939Nm\_NetworkRelease**

*Upstream requirements:* [SRS\\_J1939\\_00036](#page-13-1)

*Service Name* J1939Nm\_NetworkRelease

)

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType J1939Nm\_NetworkRelease (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType J1939Nm\_NetworkRequest (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Request the network, since ECU needs to communicate on the bus.

See [Section](#page-14-3) [7.2.1](#page-14-3) for error handling and [Section](#page-27-1) [8.1](#page-27-1) for parameter checks.

<span id="page-31-3"></span>**[SWS\_J1939Nm\_00045] Definition of API function J1939Nm\_NetworkRelease**

5

32 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

<span id="page-31-5"></span>NetworkHandleType nmChannelHandle

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

<span id="page-31-2"></span>**[SWS\_J1939Nm\_00044] Definition of API function J1939Nm\_NetworkRequest**

<span id="page-31-4"></span>NetworkHandleType nmChannelHandle

J1939

E\_NOT\_OK: Releasing of network has failed

nmStatePtr Pointer where state of the network management shall be copied

E\_NOT\_OK: Getting of NM state has failed

nmModePtr Pointer where the mode of the network management shall be

4

*Description* Release the network, since ECU doesn't have to communicate on the bus.

See [Section](#page-14-3) [7.2.1](#page-14-3) for error handling and [Section](#page-27-1) [8.1](#page-27-1) for parameter checks.

**[SWS\_J1939Nm\_00052] Definition of API function J1939Nm\_GetState** d

NetworkHandleType NetworkHandle, Nm\_StateType\* nmStatePtr, Nm\_ModeType\* nmModePtr

to.

copied to.

33 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

*Parameters (in)* NetworkHandle Identification of the NM-channel

*Description* Returns the state and the mode of the network management.

See [Section](#page-14-3) [7.2.1](#page-14-3) for error handling and [Section](#page-27-1) [8.1](#page-27-1) for parameter checks.

*Return value* Std\_ReturnType E\_OK: No error

*Available via* J1939Nm.h

See [Section](#page-19-0) [7.3.3](#page-19-0) for details.

<span id="page-32-0"></span>**8.4.6 J1939Nm\_GetState**

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Available via* J1939Nm.h

*Parameters (out)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* J1939Nm\_GetState

)

*Syntax* Std\_ReturnType J1939Nm\_GetState (

*Return value* Std\_ReturnType E\_OK: No error

c

J1939

E\_NOT\_OK: Passive startup of network management has failed

**[SWS\_J1939Nm\_00070] Definition of API function J1939Nm\_GetBusOffDelay** d

*Parameters (out)* delayCyclesPtr Number of CanSM base cycles to wait additionally to L1/L2 after

*Description* This callout function returns the number of CanSM base cycles to wait additionally to L1/L2

**[SWS\_J1939Nm\_00054] Definition of API function J1939Nm\_PassiveStartUp** d

*Description* Passive startup of the NM. It triggers the transition from Bus-Sleep Mode to the Network Mode

34 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

See [Section](#page-14-3) [7.2.1](#page-14-3) for error handling and [Section](#page-27-1) [8.1](#page-27-1) for parameter checks.

NetworkHandleType nmChannelHandle

a BusOff occurred.

<span id="page-33-2"></span>NetworkHandleType network, uint8\* delayCyclesPtr

*Parameters (in)* network CAN network where a BusOff occurred.

after a BusOff occurred.

*Syntax* Std\_ReturnType J1939Nm\_PassiveStartUp (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

without requesting the network.

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

<span id="page-33-0"></span>**8.4.7 J1939Nm\_GetBusOffDelay**

*Service Name* J1939Nm\_GetBusOffDelay

)

*Reentrancy* Reentrant for different networks

*Service ID [hex]* 0x10

*Parameters (inout)* None

*Return value* None

c

c

*Available via* J1939Nm.h

<span id="page-33-1"></span>**8.4.8 J1939Nm\_PassiveStartUp**

*Service Name* J1939Nm\_PassiveStartUp

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Nm.h

*Sync/Async* Synchronous

)

*Sync/Async* Synchronous

*Syntax* void J1939Nm\_GetBusOffDelay (

J1939

This API is just a dummy to satisfy [NM Interface](#page-7-25) linkage. It shall always return

**[SWS\_J1939Nm\_00036] Definition of callback function J1939Nm\_RxIndication** d

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

See [Section](#page-14-3) [7.2.1](#page-14-3) for error handling and [Section](#page-27-1) [8.1](#page-27-1) for parameter checks.

E\_NOT\_OK.

<span id="page-34-0"></span>**8.5 Callback Notifications**

<span id="page-34-1"></span>**8.5.1 J1939Nm\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

*Available via* J1939Nm.h

See [Section](#page-21-0) [7.5](#page-21-0) for details.

*Sync/Async* Synchronous

*Service Name* J1939Nm\_RxIndication

*Syntax* void J1939Nm\_RxIndication (

)

<span id="page-34-2"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

See [Section](#page-14-3) [7.2.1](#page-14-3) for error handling and [Section](#page-27-1) [8.1](#page-27-1) for parameter checks.

35 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

This is a list of functions provided for other modules.

J1939

**[SWS\_J1939Nm\_00037] Definition of callback function J1939Nm\_TxConfirma-**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

<span id="page-35-2"></span>**[SWS\_J1939Nm\_00043] Definition of callback function J1939Nm\_RequestIndica-**

See [Section](#page-14-3) [7.2.1](#page-14-3) for error handling and [Section](#page-27-1) [8.1](#page-27-1) for parameter checks.

<span id="page-35-0"></span>**8.5.2 J1939Nm\_TxConfirmation**

*Service Name* J1939Nm\_TxConfirmation

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Nm.h

See [Section](#page-20-0) [7.4](#page-20-0) for details.

<span id="page-35-1"></span>**8.5.3 J1939Nm\_RequestIndication**

*Upstream requirements:* [SRS\\_J1939\\_00035](#page-13-3)

*Service Name* J1939Nm\_RequestIndication

)

*Service ID [hex]* 0x47

*Syntax* void J1939Nm\_RequestIndication ( uint8 node,

> <span id="page-35-4"></span>NetworkHandleType channel, uint32 requestedPgn,

uint8 sourceAddress, uint8 destAddress, uint8 priority

const J1939Rm\_ExtIdInfoType\* extIdInfo,

5

36 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

*Sync/Async* Synchronous

)

*Syntax* void J1939Nm\_TxConfirmation (

<span id="page-35-3"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

**tion** d

c

**tion**

d

J1939

4

<span id="page-36-5"></span>requestedPgn PGN of the requested PG. extIdInfo Extended identifier bytes.

<span id="page-36-3"></span>priority Priority of the Request PG.

dThe [J1939 Network Management](#page-7-2) module shall ignore the call to [J1939Nm\\_Re](#page-35-4)[questIndication](#page-35-4) when the [sourceAddress](#page-36-2) or the [priority](#page-36-3) are not in the valid range, or when [node](#page-36-4) is not one of the configured [node](#page-7-9) IDs (see [J1939NmNodeId](#page-59-0)), or when [requestedPgn](#page-36-5) is not the [PGN](#page-7-11) of [AC](#page-7-4), or when [destAddress](#page-36-6) is not 0xFF or the address of the reported [node](#page-7-9). If development error detection is enabled via [J1939NmDevErrorDetect](#page-48-0), the [J1939 Network Management](#page-7-2) module shall report the corresponding development error: [J1939NM\\_E\\_INVALID\\_NODE](#page-24-8) for [node](#page-36-4), [J1939NM\\_E\\_INVALID\\_PGN](#page-24-9) for [requestedPgn](#page-36-5), [J1939NM\\_E\\_INVALID\\_ADDRESS](#page-24-10) for [sourceAddress](#page-36-2) or [destAddress](#page-36-6), and [J1939NM\\_E\\_INVALID\\_PRIO](#page-24-11) for [pri-](#page-36-3)

See [Section](#page-14-3) [7.2.1](#page-14-3) for further error handling and [Section](#page-27-1) [8.1](#page-27-1) for further parameter

This function is directly called by the [Basic Software Scheduler](#page-7-38) ([SchM](#page-7-39), see [\[19,](#page-9-2)

37 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

*Description* Indicates reception of a Request or Request2 PG.

<span id="page-36-4"></span>node Node by which the request was received. channel Channel on which the request was received.

<span id="page-36-6"></span><span id="page-36-2"></span>sourceAddress Address of the node that sent the Request PG. destAddress Address of this node or 0xFF for broadcast.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Nm.h

See [Section](#page-22-0) [7.6](#page-22-0) for details.

<span id="page-36-1"></span>**[SWS\_J1939Nm\_00067]**

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-12-5)

<span id="page-36-0"></span>**8.6 Scheduled Functions**

*Parameters (in)*

c

[ority](#page-36-3).c

checks.

SWS RTE]).

J1939

**[SWS\_J1939Nm\_00038] Definition of scheduled function J1939Nm\_MainFunc-**

*Description* Main function of the J1939 Network Management module. Used for scheduling purposes and

dThe frequency of invocations of [J1939Nm\\_MainFunction](#page-37-4) is determined by the con-

This subsection defines all interfaces that are required to fulfill the core functionality of

<span id="page-37-5"></span>**[SWS\_J1939Nm\_00040] Definition of mandatory interfaces required by module**

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

5

38 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

LSduR\_J1939NmTransmit (draft) LSduR\_J1939Nm.h Requests transmission of a PDU.

BswM\_J1939Nm.h Notification of current J1939Nm state after state changes.

> status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

<span id="page-37-0"></span>**8.6.1 J1939Nm\_MainFunction**

*Service Name* J1939Nm\_MainFunction

*Available via* SchM\_J1939Nm.h

*Upstream requirements:* [SRS\\_BSW\\_00478](#page-12-6)

*Service ID [hex]* 0x04

<span id="page-37-3"></span>**[SWS\_J1939Nm\_00039]**

<span id="page-37-1"></span>**8.7 Expected Interfaces**

<span id="page-37-2"></span>**8.7.1 Mandatory Interfaces**

the module.

**J1939Nm** d

Notification

BswM\_J1939Nm\_StateChange

*Syntax* void J1939Nm\_MainFunction ( void )

<span id="page-37-4"></span>timeout supervision.

figuration parameter [J1939NmMainFunctionPeriod](#page-49-2).c

In this section all interfaces required from other modules are listed.

*API Function Header File Description*

**tion** d

c

J1939

entered Bus-Sleep Mode.

entered Network Mode.

<Bus>Nm has changed.

4

This subsection defines all interfaces that are required to fulfill an optional functionality

**[SWS\_J1939Nm\_00041] Definition of optional interfaces requested by module**

In this subsection, all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The name of this kind of

<span id="page-38-4"></span>**[SWS\_J1939Nm\_00028] Definition of configurable interface < User\_Address**

<span id="page-38-3"></span>5

39 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

Det\_ReportError Det.h Service to report development errors.

Nm\_BusSleepMode Nm.h Notification that the network management has

Nm\_NetworkMode Nm.h Notification that the network management has

Nm\_StateChangeNotification Nm.h Notification that the state of the lower layer

*API Function Header File Description*

*API Function Header File Description*

interfaces is not fixed because they are configurable.

<span id="page-38-2"></span>**8.7.3.1 <User\_AddressClaimedIndication>**

*Service Name* < User\_AddressClaimedIndication >

)

*Syntax* void < User\_AddressClaimedIndication > (

NetworkHandleType channel, uint8 sourceAddress, const uint8\* name

c

<span id="page-38-0"></span>**8.7.2 Optional Interfaces**

<span id="page-38-1"></span>**8.7.3 Configurable Interfaces**

**ClaimedIndication >** d

of the module.

**J1939Nm** d

c

J1939

4

channel Channel on which the AC was received.

dThe <[User\\_AddressClaimedIndication](#page-38-3)> function shall only be available if

40 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

*Description* Provides the content of received AddressClaimed (AC) PGs.

sourceAddress Address of the node that sent the AC or NULL address (0xFE).

name Pointer to the byte array containing the 64bit NAME.

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-39-0"></span>**[SWS\_J1939Nm\_00059]**

See [Section](#page-21-0) [7.5](#page-21-0) for details.

*Available via* J1939Nm\_Externals.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-12-8)

[J1939NmUserCallout](#page-49-0) is configured.c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

J1939

The following sequence diagrams shall give an impression of the way the [J1939 Net](#page-7-2)[work Management](#page-7-2) module shall behave and interoperate with other [BSW](#page-7-13) modules.

The following diagram shows the interaction with [CanIf](#page-7-23) when an [AddressClaimed](#page-7-3)

«module» LSduR

**Figure 9.1: Transmission of AddressClaimed PG ("J1939Nm AC Transmission")**

The following diagram shows the interaction with [CanIf](#page-7-23) when an [AddressClaimed](#page-7-3)

41 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

They are not complete and not binding for the implementation.

LSduR\_J1939NmTransmit()

J1939Nm\_TxConfirmation()

J1939Nm\_TxConfirmation()

LSduR\_J1939NmTransmit()

<span id="page-40-1"></span>**9.1 Transmission of AddressClaimed**

<span id="page-40-0"></span>**9 Sequence Diagrams**

«module» J1939Nm

opt AddressClaimed Pending

<span id="page-40-2"></span>**9.2 Reception of AddressClaimed**

[true]

is received.

opt Tx Pdu State [idle]

is transmitted.

J1939

AUTOSAR CP R24-11

«module» CanIf

LSduR\_CanIfTxConfirmation()

CanIf\_Transmit()

CanIf\_Transmit()

LSduR\_CanIfTxConfirmation()

«module» LSduR

J1939Nm AC Transmission

J1939Nm AC Transmission

**Figure 9.2: Reception of AddressClaimed PG**

The following diagram shows the interaction with [J1939Rm](#page-7-24) and [CanIf](#page-7-23) when a request

«module» J1939Nm

ref

ref

**Figure 9.3: Request for the AddressClaimed PG**

42 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

LSduR\_CanIfRxIndication()

«module» LSduR

J1939Nm AC Transmission

J1939Nm AC Transmission

LSduR\_CanIfRxIndication()

«module» CanIf

«module» J1939Nm

[higher]

[lower]

alt Priority of Received AddressClaimed

J1939Nm\_RxIndication()

J1939Nm\_RequestIndication()

J1939Nm\_RequestIndication()

<span id="page-41-0"></span>**9.3 Request for AddressClaimed**

for [AddressClaimed](#page-7-3) is handled.

«module» J1939Rm

[Claiming || NormalOperation]

alt NM State

[AcLost]

J1939Nm\_RxIndication()

ref

ref

J1939

AUTOSAR CP R24-11

-- -

-- 

 

- 

«module» CanIf

--

<span id="page-42-0"></span>**10 Configuration Specification**

[Network Management](#page-7-2) module.

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the section 10.1 "Introduction to configuration specification" in [\[2,](#page-8-3) SWS BSW General]. For details about published information of the [J1939 Network Management](#page-7-2) module, refer to the section 10.3 "Published Information" in [\[2,](#page-8-3) SWS BSW General].

Section [10.1](#page-43-0) specifies the structure (containers) and the parameters of the [J1939](#page-7-2)

Section [10.2](#page-71-0) gives hints on how to configure the [NM Interface](#page-7-25) to support [J1939Nm](#page-7-8).

43 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-43-0"></span>**10.1 Containers and Configuration Parameters**

J1939NmGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

+container

J1939NmConfigSet: EcucParamConfContainerDef

[7](#page-14-0) and [8.](#page-27-0)

[J1939Nm](#page-7-8):

J1939Nm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

The following subsections summarize all configuration parameters of the [J1939 Net](#page-7-2)[work Management](#page-7-2). The detailed meaning of the parameters is described in chapters

Some of these containers and parameters are derived from classes and attributes of the [\[20,](#page-9-3) TPS System Template], which also contains the rules for these derivations.

The following pictures show an overview of the configuration parameters available for

+parameter

+parameter

+parameter

J1939NmDevErrorDetect: EcucBooleanParamDef defaultValue = false

J1939NmMainFunctionPeriod: EcucFloatParamDef

J1939NmBusOffDelayTickPeriod: EcucFloatParamDef

J1939NmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmGatewaySupport: EcucBooleanParamDef

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmSharedAddressSpace: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939NmExternalNode: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

max = INF min = 0 defaultValue = 0.01

min = 0 max = INF defaultValue = 0.02 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+subContainer

+subContainer

+subContainer

+subContainer

**Figure 10.1: Configuration container J1939Nm**

44 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939NmVersionInfoApi: EcucBooleanParamDef defaultValue = false

J1939

AUTOSAR CP R24-11

J1939NmUserCallout: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

J1939NmSharedChannelRef: EcucReferenceDef lowerMultiplicity = 2 upperMultiplicity = \*

+reference

+destination

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

> J1939NmTxPduId: EcucIntegerParamDef

J1939NmTxPduRef: EcucReferenceDef

J1939NmRxPduRef: EcucReferenceDef

min = 0 max = 65535 withAuto = true

+reference

symbolicNameValue = true J1939NmChannelUsesAddressArbitration:

+parameter

+reference

J1939NmRxPduId: EcucIntegerParamDef

> DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

J1939NM\_E\_ADDRESS\_LOST: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939NmNodeRef: EcucReferenceDef

+destination

+destination

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+destination

+destination

+reference

+parameter

+destination

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939NmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

+subContainer

J1939NmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939NmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> EcucBooleanParamDef defaultValue = True lowerMultiplicity = 1 upperMultiplicity = 1

J1939NmNodeSpecificDemEventParameterRefs: EcucParamConfContainerDef

+subContainer +reference

J1939NmChannelUsesDynamicAddressing: EcucBooleanParamDef

**Figure 10.2: Configuration container J1939NmChannel**

45 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+subContainer

lowerMultiplicity = 0 upperMultiplicity = \*

J1939NmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939

J1939NmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> J1939NmNodeId: EcucIntegerParamDef

J1939NmNodeNameArbitraryAddressCapable: EcucBooleanParamDef

EcucIntegerParamDef

J1939NmNodeNameFunctionInstance: EcucIntegerParamDef

EcucIntegerParamDef

J1939NM\_NCA: EcucEnumerationLiteralDef

J1939NM\_SVCA: EcucEnumerationLiteralDef

J1939NM\_SCA: EcucEnumerationLiteralDef

J1939NM\_CCA: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

J1939NM\_AAC: EcucEnumerationLiteralDef

J1939NmNodeNameIndustryGroup: EcucIntegerParamDef

min = 0

min = 0 max = 255 withAuto = true symbolicNameValue = true

+destination

+parameter

+parameter

+parameter

+parameter

min = 0

min = 0 max = 31

min = 0

max = 127 J1939NmNodeNameVehicleSystemInstance:

max = 7 J1939NmNodeNameManufacturerCode:

+parameter

+parameter

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> J1939NmNodePreferredAddress: EcucIntegerParamDef

J1939NmNodeChannelRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

J1939NmNodeStartUpDelay: EcucBooleanParamDef defaultValue = True

EcucIntegerParamDef

EcucIntegerParamDef

J1939NmNodeNameECUInstance: EcucIntegerParamDef

EcucIntegerParamDef

J1939NmAddressConfigurationCapability: EcucEnumerationParamDef defaultValue = J1939NM\_NCA lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: Configuration container J1939NmNode**

46 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

max = 7 J1939NmNodeNameVehicleSystem:

max = 15 J1939NmNodeNameFunction:

max = 2047 J1939NmNodeNameIdentityNumber:

min = 0 max = 253

min = 0

min = 0 max = 255

min = 0

min = 0 max = 2097151 J1939

J1939NmExternalNodeId: EcucIntegerParamDef

J1939NmExternalNodeNameECUInstance: EcucIntegerParamDef

EcucIntegerParamDef

J1939NmExternalNodeNameIndustryGroup: EcucIntegerParamDef

J1939NmExternalNodeNameVehicleSystem: EcucIntegerParamDef

J1939NmExternalNodeNameVehicleSystemInstance: EcucIntegerParamDef

J1939NmExternalNodeGatewayedChannelRef: EcucReferenceDef

J1939NmExternalNodeChannelRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

> lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.4: Configuration container J1939NmExternalNode**

47 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

max = 255 J1939NmExternalNodeNameFunctionInstance:

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 7

min = 0 max = 31

min = 0 max = 7

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+reference

min = 0 max = 127

min = 0 max = 15

J1939NmExternalNode: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939

AUTOSAR CP R24-11

J1939NmExternalNodeNameArbitraryAddressCapable: EcucBooleanParamDef

J1939NmExternalNodeNameFunction: EcucIntegerParamDef

J1939NmExternalNodeNameIdentityNumber: EcucIntegerParamDef

J1939NmExternalNodeNameManufacturerCode: EcucIntegerParamDef

J1939NmExternalNodePreferredAddress: EcucIntegerParamDef

> J1939NmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

min = 0

min = 0 max = 2097151

min = 0 max = 2047

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 253

+destination

<span id="page-47-3"></span><span id="page-47-2"></span>containers of the AUTOSAR J1939Nm module.

<span id="page-47-0"></span>**10.1.1 J1939Nm**

**Included Containers**

<span id="page-47-1"></span>**10.1.2 J1939NmGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** J1939NmGeneral **Parent Container** [J1939Nm](#page-47-3)

c

**General** d

**Module Name** J1939Nm

**Post-Build Variant Support** true

**[ECUC\_J1939Nm\_00028] Definition of EcucModuleDef J1939Nm** d

**Description** Configuration of the J1939 Network Management module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[J1939NmConfigSet](#page-50-1) 1 This container contains the configuration parameters and sub

[J1939NmGeneral](#page-47-2) 1 Contains the general configuration parameters of the module.

**[ECUC\_J1939Nm\_00001] Definition of EcucParamConfContainerDef J1939Nm**

**Description** Contains the general configuration parameters of the module.

**Parameter Name Multiplicity ECUC ID**

[J1939NmBusOffDelayTickPeriod](#page-48-1) 0..1 [\[ECUC\\_J1939Nm\\_00034\]](#page-48-2) [J1939NmDevErrorDetect](#page-48-0) 1 [\[ECUC\\_J1939Nm\\_00003\]](#page-48-3) [J1939NmGatewaySupport](#page-49-1) 1 [\[ECUC\\_J1939Nm\\_00036\]](#page-49-3) [J1939NmMainFunctionPeriod](#page-49-2) 1 [\[ECUC\\_J1939Nm\\_00004\]](#page-49-4) [J1939NmUserCallout](#page-49-0) 0..1 [\[ECUC\\_J1939Nm\\_00032\]](#page-49-5) [J1939NmVersionInfoApi](#page-50-2) 1 [\[ECUC\\_J1939Nm\\_00002\]](#page-50-3)

48 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-48-1"></span>This parameter must be synchronized with the main function period of the CAN State

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-48-2"></span>**[ECUC\_J1939Nm\_00034] Definition of EcucFloatParamDef J1939NmBusOffDelay**

**Description** Duration of ticks that are used to time BusOff delays after conflicting address claims.

**Post-build time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

<span id="page-48-3"></span>**[ECUC\_J1939Nm\_00003] Definition of EcucBooleanParamDef J1939NmDevError**

<span id="page-48-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

49 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Pre-compile time** X All Variants

**TickPeriod** d

**Parameter Name** J1939NmBusOffDelayTickPeriod

Manager.

**Parent Container** [J1939NmGeneral](#page-47-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Detect** d

**Range** ]0 .. INF[ **Default value** 0.02 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939NmDevErrorDetect **Parent Container** [J1939NmGeneral](#page-47-2)

**Type** EcucBooleanParamDef

J1939

<span id="page-49-3"></span>**[ECUC\_J1939Nm\_00036] Definition of EcucBooleanParamDef J1939NmGateway**

<span id="page-49-1"></span>**Pre-compile time** X All Variants

**Description** Enables/disables support for claiming the addresses of routed messages.

**Link time** –

**Post-build time** –

**Post-build time** –

<span id="page-49-5"></span>**[ECUC\_J1939Nm\_00032] Definition of EcucFunctionNameDef J1939NmUserCall-**

**Description** Pre-processor switch for enabling the <User\_AddressClaimedIndication> and defining

5

50 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

<span id="page-49-0"></span>the name of the callout function.

<span id="page-49-4"></span>**[ECUC\_J1939Nm\_00004] Definition of EcucFloatParamDef J1939NmMainFunc-**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-49-2"></span>VARIANT-POST-BUILD

**Support** d

c

c

**out** d

**tionPeriod** d

**Parameter Name** J1939NmGatewaySupport

**Type** EcucBooleanParamDef

**Parameter Name** J1939NmMainFunctionPeriod

**Description** Call cycle in seconds of J1939Nm\_MainFunction.

**Parent Container** [J1939NmGeneral](#page-47-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.01 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** J1939NmUserCallout **Parent Container** [J1939NmGeneral](#page-47-2)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false

**Parent Container** [J1939NmGeneral](#page-47-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

J1939

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling version info API support.

<span id="page-50-3"></span>**[ECUC\_J1939Nm\_00002] Definition of EcucBooleanParamDef J1939NmVersion**

<span id="page-50-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_J1939Nm\_00027] Definition of EcucParamConfContainerDef J1939Nm**

51 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-50-1"></span>AUTOSAR J1939Nm module.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** J1939NmConfigSet

**Parent Container** [J1939Nm](#page-47-3)

<span id="page-50-0"></span>**10.1.3 J1939NmConfigSet**

**Parameter Name** J1939NmVersionInfoApi **Parent Container** [J1939NmGeneral](#page-47-2)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**ConfigSet** d

**Configuration Parameters**

**No Included Parameters**

**InfoApi** d

J1939

communication partners. If this container is connected to more than one channel, the external ECU is linked to the local ECU by

Address claims will be routed between these channels.

**Included Containers**

c

**Container Name Multiplicity Scope / Dependency**

<span id="page-51-0"></span>**10.1.4 J1939NmSharedAddressSpace**

**Parent Container** [J1939NmConfigSet](#page-50-1)

**Container Name** J1939NmSharedAddressSpace

**Parameter Name** J1939NmSharedChannelRef **Parent Container** [J1939NmSharedAddressSpace](#page-51-1)

**Type** Reference to [J1939NmChannel](#page-52-1)

**Multiplicity** 2..\*

**Post-Build Variant Multiplicity** true

**SharedAddressSpace** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**nelRef** d

[J1939NmChannel](#page-52-1) 1..\* Physical CAN channel handled by J1939Nm.

[J1939NmExternalNode](#page-65-0) 0..\* Logical node implemented in another ECU. Configures potential

[J1939NmNode](#page-58-1) 1..\* Logical node representing one function handled by J1939Nm. [J1939NmSharedAddressSpace](#page-51-1) 0..\* Set of J1939NmChannels that share a common address space.

**[ECUC\_J1939Nm\_00037] Definition of EcucParamConfContainerDef J1939Nm**

**Description** Set of J1939NmChannels that share a common address space. Address claims will be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-51-1"></span>routed between these channels.

[J1939NmSharedChannelRef](#page-51-2) 2..\* [\[ECUC\\_J1939Nm\\_00038\]](#page-51-3)

**Description** Reference to a channel that belongs to the shared address space.

<span id="page-51-3"></span>**[ECUC\_J1939Nm\_00038] Definition of EcucReferenceDef J1939NmSharedChan-**

<span id="page-51-2"></span>5

52 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Parameter Name Multiplicity ECUC ID**

each of these channels.

J1939

4

**[ECUC\_J1939Nm\_00005] Definition of EcucParamConfContainerDef J1939Nm**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-52-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

0..\* Container for the references to DemEventParameter elements

vendor-specific error references.

type CAN\_ID\_32.

type CAN\_ID\_32.

related to one J1939NmNode which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEvent Parameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

AddressClaimed PG. This PDU consumes a meta data item of

AddressClaimed PG. This PDU produces a meta data item of

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** J1939NmChannel **Parent Container** [J1939NmConfigSet](#page-50-1)

**Description** Physical CAN channel handled by J1939Nm.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name Multiplicity ECUC ID**

[J1939NmChannelUsesAddressArbitration](#page-53-0) 1 [\[ECUC\\_J1939Nm\\_00035\]](#page-53-1) [J1939NmChannelUsesDynamicAddressing](#page-53-2) 0..1 [\[ECUC\\_J1939Nm\\_00054\]](#page-53-3) [J1939NmComMNetworkHandleRef](#page-54-1) 1 [\[ECUC\\_J1939Nm\\_00008\]](#page-54-2)

[J1939NmRxPdu](#page-55-1) 1 Contains the configuration of the PDU used to receive the

[J1939NmTxPdu](#page-54-3) 1 Contains the configuration of the PDU used to transmit the

53 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Multiplicity Configuration Class**

<span id="page-52-0"></span>**10.1.5 J1939NmChannel**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[ParameterRefs](#page-57-0)

c

[J1939NmNodeSpecificDemEvent](#page-57-0)

**Value Configuration Class**

c

**Channel** d

J1939

<span id="page-53-1"></span>**[ECUC\_J1939Nm\_00035] Definition of EcucBooleanParamDef J1939NmChannel**

**Description** Defines whether the nodes attached to this channel use an initial address claim, and

<span id="page-53-3"></span>**[ECUC\_J1939Nm\_00054] Definition of EcucBooleanParamDef J1939NmChannel**

**Description** Defines whether fully dynamic address resolution according to SAE J1939-81 shall be

their addresses dynamically in case of an address conflict.

AddressConfigurationCapability shall not be set to J1939NM\_AAC.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

54 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

<span id="page-53-2"></span>supported on this channel.

to other address claims.

<span id="page-53-0"></span>whether they react to contending address claims of other nodes.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

True: The initial address claim is sent, and the node reacts to address claims of other nodes. False: The node only sends an address claim upon request, and does not react

• True: The dynamically allocated addresses on the bus are matched at runtime to the configured addresses (see J1939NmNode.J1939NmNodePreferredAddress and J1939NmExternalNode.J1939NmExternalNodePreferredAddress). J1939NmNodes with J1939NmAddressConfigurationCapability set to J1939NM\_AAC will change

• False: The addresses on the bus resemble the configured addresses. J1939Nm

**UsesAddressArbitration** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**UsesDynamicAddressing** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Scope / Dependency** scope: local

**Parent Container** [J1939NmChannel](#page-52-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

c

**Parent Container** [J1939NmChannel](#page-52-1)

**Type** EcucBooleanParamDef

**Parameter Name** J1939NmChannelUsesAddressArbitration

**Parameter Name** J1939NmChannelUsesDynamicAddressing

J1939

<span id="page-54-1"></span>VARIANT-POST-BUILD

<span id="page-54-2"></span>**[ECUC\_J1939Nm\_00008] Definition of EcucReferenceDef J1939NmComMNet-**

**Description** Reference to the channel defined by the ComMChannel providing access to the unique

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

channel index ComMChannelId.

<span id="page-54-3"></span>**Post-build time** –

**[ECUC\_J1939Nm\_00009] Definition of EcucParamConfContainerDef J1939NmTx**

**Description** Contains the configuration of the PDU used to transmit the AddressClaimed PG. This PDU produces a meta data item of type CAN\_ID\_32.

<span id="page-54-5"></span>**[ECUC\_J1939Nm\_00011] Definition of EcucIntegerParamDef J1939NmTxPduId** d

<span id="page-54-4"></span>5

55 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Parameter Name Multiplicity ECUC ID**

**Description** The PDU identifier used for TxConfirmation from LSduR.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

[J1939NmTxPduId](#page-54-4) 1 [\[ECUC\\_J1939Nm\\_00011\]](#page-54-5) [J1939NmTxPduRef](#page-55-2) 1 [\[ECUC\\_J1939Nm\\_00012\]](#page-55-3)

**workHandleRef** d

**Parameter Name** J1939NmComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Parent Container** [J1939NmChannel](#page-52-1)

**Multiplicity** 1

**Value Configuration Class**

<span id="page-54-0"></span>**10.1.6 J1939NmTxPdu**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Pdu** d

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** J1939NmTxPdu **Parent Container** [J1939NmChannel](#page-52-1)

**Parameter Name** J1939NmTxPduId **Parent Container** [J1939NmTxPdu](#page-54-3)

**Multiplicity** 1

J1939

4

**Link time** –

**Post-build time** –

<span id="page-55-3"></span>**[ECUC\_J1939Nm\_00012] Definition of EcucReferenceDef J1939NmTxPduRef** d

<span id="page-55-1"></span>**Post-build time** –

**[ECUC\_J1939Nm\_00010] Definition of EcucParamConfContainerDef J1939NmRx**

**Description** Contains the configuration of the PDU used to receive the AddressClaimed PG. This PDU consumes a meta data item of type CAN\_ID\_32.

56 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Parameter Name Multiplicity ECUC ID**

[J1939NmRxPduId](#page-56-1) 1 [\[ECUC\\_J1939Nm\\_00014\]](#page-56-2) [J1939NmRxPduRef](#page-56-3) 1 [\[ECUC\\_J1939Nm\\_00013\]](#page-56-4)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-55-2"></span>withAuto = true

**Description** Reference to the Pdu object representing the PDU.

**Pre-compile time** X All Variants

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939NmTxPduRef **Parent Container** [J1939NmTxPdu](#page-54-3)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Container Name** J1939NmRxPdu **Parent Container** [J1939NmChannel](#page-52-1)

**Multiplicity** 1

**Value Configuration Class**

<span id="page-55-0"></span>**10.1.7 J1939NmRxPdu**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Post-Build Variant Value** false

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**Pdu** d

c

J1939

<span id="page-56-2"></span>**[ECUC\_J1939Nm\_00014] Definition of EcucIntegerParamDef J1939NmRxPduId** d

<span id="page-56-1"></span>**Pre-compile time** X All Variants

**Parameter Name** J1939NmRxPduId **Parent Container** [J1939NmRxPdu](#page-55-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Value Configuration Class**

c

c

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939NmRxPduRef **Parent Container** [J1939NmRxPdu](#page-55-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**NodeSpecificDemEventParameterRefs** d

**Description** The PDU identifier used for RxIndication from LSduR.

<span id="page-56-3"></span>withAuto = true

**Description** Reference to the Pdu object representing the PDU.

<span id="page-56-0"></span>**10.1.8 J1939NmNodeSpecificDemEventParameterRefs**

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-56-4"></span>**[ECUC\_J1939Nm\_00013] Definition of EcucReferenceDef J1939NmRxPduRef** d

**Post-build time** –

**[ECUC\_J1939Nm\_00006] Definition of EcucParamConfContainerDef J1939Nm**

57 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

J1939

**Container Name** J1939NmNodeSpecificDemEventParameterRefs

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** J1939NM\_E\_ADDRESS\_LOST

**Parent Container** [J1939NmNodeSpecificDemEventParameterRefs](#page-57-0)

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [J1939NmNodeSpecificDemEventParameterRefs](#page-57-0)

<span id="page-57-1"></span>claim one of its addresses.

[J1939NM\\_E\\_ADDRESS\\_LOST](#page-57-1) 1 [\[ECUC\\_J1939Nm\\_00007\]](#page-57-2) [J1939NmNodeRef](#page-57-3) 1 [\[ECUC\\_J1939Nm\\_00053\]](#page-57-4)

<span id="page-57-2"></span>**[ECUC\_J1939Nm\_00007] Definition of EcucReferenceDef J1939NM\_E\_AD-**

**Description** Reference to the DemEventParameter which shall be issued when the ECU failed to

**Link time** –

**Post-build time** –

<span id="page-57-4"></span>**[ECUC\_J1939Nm\_00053] Definition of EcucReferenceDef J1939NmNodeRef** d

<span id="page-57-3"></span>5

58 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Pre-compile time** X All Variants

**Description** Container for the references to DemEventParameter elements related to one J1939Nm

Node which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEvent Parameter's DemEventId symbolic value. The standardized errors are provided in this

container and can be extended by vendor-specific error references.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [J1939NmChannel](#page-52-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**DRESS\_LOST** d

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939NmNodeRef

**Multiplicity** 1

**Post-Build Variant Value** true

**Description** Reference to J1939NmNode.

**Type** Reference to [J1939NmNode](#page-58-1)

c

c

<span id="page-57-0"></span>J1939

4

**[ECUC\_J1939Nm\_00015] Definition of EcucParamConfContainerDef J1939Nm**

**Description** Logical node representing one function handled by J1939Nm.

**Parameter Name Multiplicity ECUC ID**

[J1939NmAddressConfigurationCapability](#page-59-1) 0..1 [\[ECUC\\_J1939Nm\\_00055\]](#page-59-2) [J1939NmNodeId](#page-59-0) 1 [\[ECUC\\_J1939Nm\\_00030\]](#page-59-3) [J1939NmNodeNameArbitraryAddressCapable](#page-60-0) 1 [\[ECUC\\_J1939Nm\\_00018\]](#page-60-1) [J1939NmNodeNameECUInstance](#page-60-2) 1 [\[ECUC\\_J1939Nm\\_00024\]](#page-60-3) [J1939NmNodeNameFunction](#page-60-4) 1 [\[ECUC\\_J1939Nm\\_00022\]](#page-60-5) [J1939NmNodeNameFunctionInstance](#page-61-0) 1 [\[ECUC\\_J1939Nm\\_00023\]](#page-61-1) [J1939NmNodeNameIdentityNumber](#page-61-2) 1 [\[ECUC\\_J1939Nm\\_00026\]](#page-61-3) [J1939NmNodeNameIndustryGroup](#page-62-0) 1 [\[ECUC\\_J1939Nm\\_00019\]](#page-62-1) [J1939NmNodeNameManufacturerCode](#page-62-2) 1 [\[ECUC\\_J1939Nm\\_00025\]](#page-62-3) [J1939NmNodeNameVehicleSystem](#page-62-4) 1 [\[ECUC\\_J1939Nm\\_00021\]](#page-62-5) [J1939NmNodeNameVehicleSystemInstance](#page-63-1) 1 [\[ECUC\\_J1939Nm\\_00020\]](#page-63-2) [J1939NmNodePreferredAddress](#page-63-0) 1 [\[ECUC\\_J1939Nm\\_00016\]](#page-63-3) [J1939NmNodeStartUpDelay](#page-64-1) 1 [\[ECUC\\_J1939Nm\\_00017\]](#page-64-2) [J1939NmNodeChannelRef](#page-64-3) 1..\* [\[ECUC\\_J1939Nm\\_00029\]](#page-64-4)

59 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Value Configuration Class**

<span id="page-58-0"></span>**10.1.9 J1939NmNode**

c

**Node** d

**Scope / Dependency** scope: local

**Container Name** J1939NmNode **Parent Container** [J1939NmConfigSet](#page-50-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-58-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

J1939

<span id="page-59-2"></span>**[ECUC\_J1939Nm\_00055] Definition of EcucEnumerationParamDef J1939NmAd-**

**Description** Defines the Address Configuration Capability of the J1939NmNode (corresponding to an SAE J1939 Controller Application, CA).

<span id="page-59-3"></span>**[ECUC\_J1939Nm\_00030] Definition of EcucIntegerParamDef J1939NmNodeId** d

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

60 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

withAuto = true

<span id="page-59-4"></span>J1939NM\_AAC Arbitrary Address Capable CA. J1939NM\_CCA Command Configurable Address CA. J1939NM\_NCA Non-Configurable Address CA. J1939NM\_SCA Self-Configurable Address CA.

J1939NM\_SVCA Service Configurable Address CA.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-59-0"></span>**Post-build time** X VARIANT-POST-BUILD

**dressConfigurationCapability** d

**Multiplicity** 0..1

**Range**

c

c

**Parent Container** [J1939NmNode](#page-58-1)

**Default value** [J1939NM\\_NCA](#page-59-4)

**Scope / Dependency** scope: local

**Parameter Name** J1939NmNodeId **Parent Container** [J1939NmNode](#page-58-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Description** Unique identifier of this node.

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Value Configuration Class**

**Type** EcucEnumerationParamDef

**Parameter Name** J1939NmAddressConfigurationCapability

<span id="page-59-1"></span>J1939

<span id="page-60-1"></span>**[ECUC\_J1939Nm\_00018] Definition of EcucBooleanParamDef J1939NmNode**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-60-2"></span>**Post-build time** –

<span id="page-60-3"></span>**[ECUC\_J1939Nm\_00024] Definition of EcucIntegerParamDef J1939NmNode**

<span id="page-60-5"></span>**[ECUC\_J1939Nm\_00022] Definition of EcucIntegerParamDef J1939NmNode**

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-60-4"></span>5

61 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**NameArbitraryAddressCapable** d

**Parent Container** [J1939NmNode](#page-58-1)

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-58-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-58-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Parameter Name** J1939NmNodeNameFunction

**Description** Function field of the NAME of this node.

**Type** EcucBooleanParamDef

**Parameter Name** J1939NmNodeNameECUInstance

**Description** ECU Instance field of the NAME of this node.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**NameECUInstance** d

**Value Configuration Class**

**NameFunction** d

c

c

**Parameter Name** J1939NmNodeNameArbitraryAddressCapable

**Description** Arbitrary Address Capable field of the NAME of this node.

<span id="page-60-0"></span>J1939

<span id="page-61-0"></span>4

<span id="page-61-1"></span>**[ECUC\_J1939Nm\_00023] Definition of EcucIntegerParamDef J1939NmNode**

<span id="page-61-3"></span>**[ECUC\_J1939Nm\_00026] Definition of EcucIntegerParamDef J1939NmNode**

62 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-58-1)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmNodeNameFunctionInstance

**Parameter Name** J1939NmNodeNameIdentityNumber

**Description** Identity Number field of the NAME of this node.

**Description** Function Instance field of the NAME of this node.

**NameFunctionInstance** d

**Multiplicity** 1

**Value Configuration Class**

**NameIdentityNumber** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-58-1)

**Range** 0 .. 2097151

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

c

c

c

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-61-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

J1939

<span id="page-62-1"></span>**[ECUC\_J1939Nm\_00019] Definition of EcucIntegerParamDef J1939NmNode**

<span id="page-62-3"></span>**[ECUC\_J1939Nm\_00025] Definition of EcucIntegerParamDef J1939NmNode**

<span id="page-62-5"></span>**[ECUC\_J1939Nm\_00021] Definition of EcucIntegerParamDef J1939NmNode**

<span id="page-62-4"></span>5

63 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

<span id="page-62-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-62-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**NameIndustryGroup** d

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-58-1)

**Type** EcucIntegerParamDef

**NameManufacturerCode** d

**Multiplicity** 1

**Value Configuration Class**

**NameVehicleSystem** d

**Multiplicity** 1

**Range** 0 .. 127 **Default value** – **Post-Build Variant Value** true

**Range** 0 .. 2047 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-58-1)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmNodeNameIndustryGroup

**Description** Industry Group field of the NAME of this node.

**Parameter Name** J1939NmNodeNameManufacturerCode

**Parameter Name** J1939NmNodeNameVehicleSystem

**Description** Vehicle System field of the NAME of this node.

**Description** Manufacturer Code field of the NAME of this node.

**Parent Container** [J1939NmNode](#page-58-1)

**Type** EcucIntegerParamDef

J1939

<span id="page-63-1"></span>4

<span id="page-63-2"></span>**[ECUC\_J1939Nm\_00020] Definition of EcucIntegerParamDef J1939NmNode**

<span id="page-63-3"></span>**[ECUC\_J1939Nm\_00016] Definition of EcucIntegerParamDef J1939NmNodePre-**

64 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Value Configuration Class**

c

c

c

**Scope / Dependency** scope: local

**NameVehicleSystemInstance** d

**Multiplicity** 1

**Value Configuration Class**

**ferredAddress** d

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-58-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 253 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** J1939NmNodePreferredAddress

**Description** Source address of this node used for address claiming.

**Parent Container** [J1939NmNode](#page-58-1)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmNodeNameVehicleSystemInstance

**Description** Vehicle System Instance field of the NAME of this node.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-63-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

J1939

<span id="page-64-2"></span>**[ECUC\_J1939Nm\_00017] Definition of EcucBooleanParamDef J1939NmNode**

**Description** If enabled, the node will start communication after a delay of 250ms after transmission

<span id="page-64-1"></span>of the initial AddressClaimed, depending on the configured J1939NmNodePreferred Address. If disabled, the node will start communication immediately at network start-up. Please note: According to J1939/81, the 250ms delay is not required for single address

CAs with desired source addresses in the ranges 0..127 or 248..253.

<span id="page-64-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**[ECUC\_J1939Nm\_00039] Definition of EcucParamConfContainerDef J1939Nm**

65 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

<span id="page-64-4"></span>**[ECUC\_J1939Nm\_00029] Definition of EcucReferenceDef J1939NmNodeChannel**

**StartUpDelay** d

**Parameter Name** J1939NmNodeStartUpDelay

**Type** EcucBooleanParamDef

**Parameter Name** J1939NmNodeChannelRef

**Type** Reference to [J1939NmChannel](#page-52-1)

**Description** Reference to the channels this node has access to.

**Parent Container** [J1939NmNode](#page-58-1)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-64-0"></span>**10.1.10 J1939NmExternalNode**

**Multiplicity Configuration Class**

**Value Configuration Class**

**ExternalNode** d

**Parent Container** [J1939NmNode](#page-58-1)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Ref** d

J1939

<span id="page-65-0"></span>partners. If this container is connected to more than one channel, the external ECU is

**Container Name** J1939NmExternalNode **Parent Container** [J1939NmConfigSet](#page-50-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** J1939NmExternalNodeId **Parent Container** [J1939NmExternalNode](#page-65-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Description** Unique identifier of this external node.

c

**NodeId** d

**Description** Logical node implemented in another ECU. Configures potential communication

**Link time** –

**Post-build time** –

[J1939NmExternalNodeId](#page-65-1) 1 [\[ECUC\\_J1939Nm\\_00040\]](#page-65-2) [J1939NmExternalNodeNameArbitraryAddressCapable](#page-66-0) 1 [\[ECUC\\_J1939Nm\\_00041\]](#page-66-1) [J1939NmExternalNodeNameECUInstance](#page-66-2) 1 [\[ECUC\\_J1939Nm\\_00042\]](#page-66-3) [J1939NmExternalNodeNameFunction](#page-67-0) 1 [\[ECUC\\_J1939Nm\\_00043\]](#page-67-1) [J1939NmExternalNodeNameFunctionInstance](#page-67-2) 1 [\[ECUC\\_J1939Nm\\_00044\]](#page-67-3) [J1939NmExternalNodeNameIdentityNumber](#page-67-4) 1 [\[ECUC\\_J1939Nm\\_00045\]](#page-67-5) [J1939NmExternalNodeNameIndustryGroup](#page-68-0) 1 [\[ECUC\\_J1939Nm\\_00046\]](#page-68-1) [J1939NmExternalNodeNameManufacturerCode](#page-68-2) 1 [\[ECUC\\_J1939Nm\\_00047\]](#page-68-3) [J1939NmExternalNodeNameVehicleSystem](#page-69-0) 1 [\[ECUC\\_J1939Nm\\_00048\]](#page-69-1) [J1939NmExternalNodeNameVehicleSystemInstance](#page-69-2) 1 [\[ECUC\\_J1939Nm\\_00050\]](#page-69-3) [J1939NmExternalNodePreferredAddress](#page-69-4) 1 [\[ECUC\\_J1939Nm\\_00049\]](#page-69-5) [J1939NmExternalNodeChannelRef](#page-70-1) 1..\* [\[ECUC\\_J1939Nm\\_00051\]](#page-70-2) [J1939NmExternalNodeGatewayedChannelRef](#page-70-0) 0..\* [\[ECUC\\_J1939Nm\\_00052\]](#page-70-3)

<span id="page-65-2"></span>**[ECUC\_J1939Nm\_00040] Definition of EcucIntegerParamDef J1939NmExternal**

<span id="page-65-1"></span>**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

66 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Parameter Name Multiplicity ECUC ID**

linked to the local ECU by each of these channels.

**Pre-compile time** X All Variants

J1939

<span id="page-66-0"></span>4

<span id="page-66-1"></span>**[ECUC\_J1939Nm\_00041] Definition of EcucBooleanParamDef J1939NmExternal**

<span id="page-66-3"></span>**[ECUC\_J1939Nm\_00042] Definition of EcucIntegerParamDef J1939NmExternal**

67 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-66-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

withAuto = true

**Parameter Name** J1939NmExternalNodeNameArbitraryAddressCapable

**Parameter Name** J1939NmExternalNodeNameECUInstance

**Description** ECU Instance field of the NAME of this external node.

**Parent Container** [J1939NmExternalNode](#page-65-0)

**Type** EcucIntegerParamDef

**Description** Arbitrary Address Capable field of the NAME of this external node.

**Scope / Dependency** scope: ECU

**NodeNameArbitraryAddressCapable** d

**Parent Container** [J1939NmExternalNode](#page-65-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**NodeNameECUInstance** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

J1939

<span id="page-67-1"></span>**[ECUC\_J1939Nm\_00043] Definition of EcucIntegerParamDef J1939NmExternal**

<span id="page-67-3"></span>**[ECUC\_J1939Nm\_00044] Definition of EcucIntegerParamDef J1939NmExternal**

<span id="page-67-5"></span>**[ECUC\_J1939Nm\_00045] Definition of EcucIntegerParamDef J1939NmExternal**

<span id="page-67-4"></span>5

68 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-67-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**NodeNameFunction** d

**Value Configuration Class**

c

c

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**NodeNameFunctionInstance** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**NodeNameIdentityNumber** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Parent Container** [J1939NmExternalNode](#page-65-0)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmExternalNodeNameFunction

**Description** Function field of the NAME of this external node.

**Parameter Name** J1939NmExternalNodeNameFunctionInstance

**Parameter Name** J1939NmExternalNodeNameIdentityNumber

**Description** Identity Number field of the NAME of this external node.

**Parent Container** [J1939NmExternalNode](#page-65-0)

**Type** EcucIntegerParamDef

**Range** 0 .. 2097151

**Description** Function Instance field of the NAME of this external node.

**Parent Container** [J1939NmExternalNode](#page-65-0)

**Type** EcucIntegerParamDef

<span id="page-67-0"></span>J1939

<span id="page-68-0"></span>4

<span id="page-68-1"></span>**[ECUC\_J1939Nm\_00046] Definition of EcucIntegerParamDef J1939NmExternal**

<span id="page-68-3"></span>**[ECUC\_J1939Nm\_00047] Definition of EcucIntegerParamDef J1939NmExternal**

69 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Value Configuration Class**

c

c

c

**Scope / Dependency** scope: local

**Parameter Name** J1939NmExternalNodeNameIndustryGroup

**Description** Industry Group field of the NAME of this external node.

**Parameter Name** J1939NmExternalNodeNameManufacturerCode

**Description** Manufacturer Code field of the NAME of this external node.

**Parent Container** [J1939NmExternalNode](#page-65-0)

**Type** EcucIntegerParamDef

**NodeNameIndustryGroup** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**NodeNameManufacturerCode** d

**Range** 0 .. 2047 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Parent Container** [J1939NmExternalNode](#page-65-0)

**Type** EcucIntegerParamDef

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-68-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

J1939

<span id="page-69-1"></span>**[ECUC\_J1939Nm\_00048] Definition of EcucIntegerParamDef J1939NmExternal**

<span id="page-69-3"></span>**[ECUC\_J1939Nm\_00050] Definition of EcucIntegerParamDef J1939NmExternal**

<span id="page-69-5"></span>**[ECUC\_J1939Nm\_00049] Definition of EcucIntegerParamDef J1939NmExternal**

<span id="page-69-4"></span>5

70 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-69-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**NodeNameVehicleSystem** d

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range** 0 .. 127 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**NodeNameVehicleSystemInstance** d

**Multiplicity** 1

**Value Configuration Class**

**NodePreferredAddress** d

**Multiplicity** 1

**Range** 0 .. 253 **Default value** – **Post-Build Variant Value** true

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmExternalNode](#page-65-0)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmExternalNodeNameVehicleSystem

**Description** Vehicle System field of the NAME of this external node.

**Parameter Name** J1939NmExternalNodeNameVehicleSystemInstance

**Parameter Name** J1939NmExternalNodePreferredAddress

**Description** Source address of this external node.

**Parent Container** [J1939NmExternalNode](#page-65-0)

**Type** EcucIntegerParamDef

**Description** Vehicle System Instance field of the NAME of this external node.

**Parent Container** [J1939NmExternalNode](#page-65-0)

**Type** EcucIntegerParamDef

<span id="page-69-0"></span>J1939

4

<span id="page-70-2"></span>**[ECUC\_J1939Nm\_00051] Definition of EcucReferenceDef J1939NmExternalNode**

**Description** Reference to the channels of the local ECU this external node has access to.

**Value Configuration Class**

**ChannelRef** d

c

c

c

**Scope / Dependency** scope: ECU

**Parameter Name** J1939NmExternalNodeChannelRef

**Type** Reference to [J1939NmChannel](#page-52-1)

**Parameter Name** J1939NmExternalNodeGatewayedChannelRef

channels.

**Parent Container** [J1939NmExternalNode](#page-65-0)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmExternalNode](#page-65-0)

**Type** Reference to [J1939NmChannel](#page-52-1)

**Multiplicity Configuration Class**

**GatewayedChannelRef** d

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-70-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-70-0"></span>gatewayed. The address claim from the external node will be replicated on these

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

71 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

<span id="page-70-3"></span>**[ECUC\_J1939Nm\_00052] Definition of EcucReferenceDef J1939NmExternalNode**

**Description** Reference to the channels on which messages to/from this external node shall be

J1939

<span id="page-71-0"></span>**10.2 Configuration of NM Interface**

ration in the [NM Interface](#page-7-25) to be operational:

• NmBusSynchronizationEnabled: False

• NmActiveCoordinator: False

• NmChannelSleepMaster: True

• NmComControlEnabled: False

• NmCoordClusterIndex: <undefined>

• NmCoordinatorSyncSupport: False

• NmNodeDetectionEnabled: False

• NmPassiveModeEnabled: False

• NmShutdownDelayTimer: 0.0

• NmStateReportEnabled: False

• NmSynchronizingNetwork: False

• NmUserDataEnabled: False

• NmRemoteSleepIndEnabled: False

• NmStateReportSignalRef: <undefined>

• NmNodeIdEnabled: False

The [J1939 Network Management](#page-7-2) module relies on the following channel configu-

72 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-72-0"></span>**A Not Applicable Requirements**

00492

dThese requirements are not applicable to this specification.c

**[SWS\_J1939Nm\_NA\_00001] Requirements Not Applicable to this Specification** *Upstream requirements:* SRS\_BSW\_00168, SRS\_BSW\_00375, SRS\_BSW\_00399, SRS\_BSW\_-

73 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00425, SRS\_BSW\_00458, SRS\_BSW\_00490, SRS\_BSW\_-

J1939

<span id="page-73-0"></span>**B Change History of AUTOSAR Traceable Items**

links in the document.

none

none

none

none

none

[J1939Nm\\_00062\]](#page-21-2)

**AUTOSAR Release R24-11**

<span id="page-73-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-73-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-73-4"></span>**B.1.3 Deleted Specification Items in R24-11**

**AUTOSAR Release R23-11**

<span id="page-73-6"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-73-7"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-73-8"></span>**B.2.3 Deleted Specification Items in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-73-1"></span>**B.1 Traceable Item History of this Document According to**

[\[SWS\\_J1939Nm\\_00016\]](#page-20-1) [\[SWS\\_J1939Nm\\_00019\]](#page-21-1) [\[SWS\\_J1939Nm\\_00040\]](#page-37-5) [\[SWS\\_-](#page-21-2)

<span id="page-73-5"></span>**B.2 Traceable Item History of this Document According to**

74 of 74 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939