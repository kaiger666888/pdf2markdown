• Changed document name to include

• Added configuration of dynamic

handle IDs to configuration

• Added information about automatic

• Fixed generic component names

• Improved structure of error sections

• Replaced error descriptions with

• Clarification of AC transmission

• Constraint regarding detection of

• Changed header file structure

• Harmonized J1939NM\_E\_UNINIT

• Changed Document Status from Final to

Management for SAE J1939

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

1 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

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

• Fixed include hierarchy

container

timeout

claiming

production error

• Fixed state diagram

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

Administration • Initial release

2 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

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

3 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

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

[8 API Specification](#page-25-0) 26

4 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

[8.1 API Parameter Checking](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2 Imported Types](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3 Type Definitions](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[7.1 Overview](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Module Handling](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.1 Initialization](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.2 Timing Related Functionality](#page-15-0) . . . . . . . . . . . . . . . . . . . 16 [7.3 Network Management States of the J1939Nm](#page-15-1) . . . . . . . . . . . . . . . 16 [7.3.1 ECU Startup](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.3.2 Address Loss](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3.3 ECU Shutdown](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.4 Transmission of AddressClaimed](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . 20 [7.5 Reception of AddressClaimed](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.6 Request for AddressClaimed](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.7 Address Coordination](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.8 Error Classification](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.8.1 Development Errors](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.8.2 Runtime Errors](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.8.3 Transient Faults](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.8.4 Production Errors](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.8.5 Extended Production Errors](#page-23-3) . . . . . . . . . . . . . . . . . . . . 24

[3.1 Input Documents & Related Standards and Norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related Specifications](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to Car Domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File Structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Code File Structure](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.2 Header File Structure](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . 12

[1.1 Network Management According to SAE J1939](#page-6-1) . . . . . . . . . . . . . . 7 [1.2 J1939 Network Management BSW Module](#page-6-2) . . . . . . . . . . . . . . . . . 7

**Contents**

J1939

[8.3.1 J1939Nm\\_ConfigType](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . 27 [8.4 Function Definitions](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.4.1 J1939Nm\\_Init](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.4.2 J1939Nm\\_DeInit](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.4.3 J1939Nm\\_GetVersionInfo](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [8.4.4 J1939Nm\\_NetworkRequest](#page-28-1) . . . . . . . . . . . . . . . . . . . . 29 [8.4.5 J1939Nm\\_NetworkRelease](#page-29-0) . . . . . . . . . . . . . . . . . . . . 30 [8.4.6 J1939Nm\\_GetState](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.4.7 J1939Nm\\_GetBusOffDelay](#page-30-0) . . . . . . . . . . . . . . . . . . . . 31 [8.4.8 J1939Nm\\_PassiveStartUp](#page-30-1) . . . . . . . . . . . . . . . . . . . . 31 [8.5 Callback Notifications](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.5.1 J1939Nm\\_RxIndication](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . 32 [8.5.2 J1939Nm\\_TxConfirmation](#page-31-2) . . . . . . . . . . . . . . . . . . . . 32 [8.5.3 J1939Nm\\_RequestIndication](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [8.6 Scheduled Functions](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.6.1 J1939Nm\\_MainFunction](#page-33-1) . . . . . . . . . . . . . . . . . . . . . 34 [8.7 Expected Interfaces](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.7.1 Mandatory Interfaces](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [8.7.2 Optional Interfaces](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.7.3 Configurable Interfaces](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . 35 [8.7.3.1 <User\\_AddressClaimedIndication>](#page-35-0) . . . . . . . . . . . 36

[9 Sequence Diagrams](#page-36-0) 37

[10 Configuration Specification](#page-38-0) 39

[A History of Constraints and Specification Items](#page-62-0) 63

5 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

[to AUTOSAR Release R23-11](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . 63 [A.1.1 Added Specification Items in R23-11](#page-62-2) . . . . . . . . . . . . . . . 63 [A.1.2 Changed Specification Items in R23-11](#page-62-3) . . . . . . . . . . . . . 63 [A.1.3 Deleted Specification Items in R23-11](#page-62-4) . . . . . . . . . . . . . . 63

[A.1 Constraint and Specification Item History of this Document According](#page-62-1)

[10.1 Containers and Configuration Parameters](#page-39-0) . . . . . . . . . . . . . . . . . 40 [10.1.1 J1939Nm](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.1.2 J1939NmGeneral](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.1.3 J1939NmConfigSet](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . 46 [10.1.4 J1939NmSharedAddressSpace](#page-46-0) . . . . . . . . . . . . . . . . . 47 [10.1.5 J1939NmChannel](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.1.6 J1939NmTxPdu](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.1.7 J1939NmRxPdu](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.1.8 J1939NmNodeSpecificDemEventParameterRefs](#page-50-0) . . . . . . . . 51 [10.1.9 J1939NmNode](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.1.10 J1939NmExternalNode](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . 57 [10.2 Configuration of NM Interface](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . 62

[9.1 Transmission of AddressClaimed](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . 37 [9.2 Reception of AddressClaimed](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.3 Request for AddressClaimed](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38

J1939

[B Not Applicable Requirements](#page-63-0) 64

6 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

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

7 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

<span id="page-7-3"></span><span id="page-7-1"></span>**Description**

<span id="page-7-33"></span><span id="page-7-31"></span><span id="page-7-25"></span><span id="page-7-20"></span>not defined by AUTOSAR

<span id="page-7-13"></span>0xFE BSW Basic Software (module) BswM Basic Software Mode Manager

<span id="page-7-34"></span>ComM Communication Manager DA Destination Address

<span id="page-7-29"></span><span id="page-7-27"></span><span id="page-7-10"></span><span id="page-7-2"></span>tion errors

<span id="page-7-22"></span><span id="page-7-8"></span>J1939Nm SAE J1939 Network Management J1939Rm SAE J1939 Request Manager NAME The 64 bit NAME of a [Node](#page-7-9)

<span id="page-7-24"></span><span id="page-7-23"></span>Nm Network Management Interface

<span id="page-7-18"></span>RQST J1939 Request [PG](#page-7-6) ([PGN](#page-7-11) = 0x0EA00) RTE AUTOSAR Runtime Environment

<span id="page-7-6"></span><span id="page-7-5"></span>PG Parameter Group

<span id="page-7-12"></span><span id="page-7-7"></span>SA Source Address

<span id="page-7-35"></span>NodeChannel The connection of a [node](#page-7-9) to one channel

<span id="page-7-17"></span><span id="page-7-16"></span>PDUF PDU Format, the middle byte of the 18 bit [PGN](#page-7-11) PDUS PDU Specific, the lower byte of the 18 bit [PGN](#page-7-11)

<span id="page-7-37"></span><span id="page-7-36"></span>SchM Basic Software Schedule Manager, part of the [RTE](#page-7-18)

<span id="page-7-26"></span><span id="page-7-21"></span>CanIf CAN Interface

**Abbreviation / Acronym**

The glossary below includes acronyms and abbreviations relevant to the [SAE J1939](#page-7-2) [Network Management](#page-7-2) module that are not included in the [\[1,](#page-8-2) AUTOSAR Glossary].

<span id="page-7-4"></span>AC J1939 AddressClaimed [PG](#page-7-6) ([PGN](#page-7-11) = 0x0EE00), CannotClaimAddress when [SA](#page-7-12) =

<span id="page-7-32"></span>CDD Complex Driver, any software that interfaces directly with AUTOSAR [BSW](#page-7-13), but is

<span id="page-7-28"></span>DEM Diagnostic Event Manager, stores diagnostic events, including extended produc-

<span id="page-7-30"></span>DET Default Error Tracer, supports development and run-time error reporting

<span id="page-7-15"></span><span id="page-7-14"></span>DP Data Page, the most significant bit (MSB) of the 18 bit [PGN](#page-7-11) EDP Extended Data Page, the second bit (after MSB) of the 18 bit [PGN](#page-7-11)

<span id="page-7-19"></span><span id="page-7-9"></span>Node J1939 node - can be attached to more than one channel

<span id="page-7-11"></span>PGN Parameter Group Number (18 bits, contains [EDP](#page-7-14), [DP](#page-7-15), [PDUF](#page-7-16), [PDUS](#page-7-17))

8 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-8-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-8-8"></span>[7] Specification of Network Management

<span id="page-8-5"></span><span id="page-8-4"></span>[3] SAE J1939-81 Network Management

[4] Layered Software Architecture

<span id="page-8-6"></span>[5] Specification of CAN Interface

<span id="page-8-3"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-8-7"></span>[6] Specification of a Request Manager for SAE J1939 AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-8-9"></span>[8] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

<span id="page-8-10"></span>[9] Specification of Diagnostic Event Manager

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-8-15"></span>[14] Requirements on BSW Modules for SAE J1939

<span id="page-8-16"></span>[15] General Requirements on Basic Software Modules

AUTOSAR\_CP\_SWS\_CommunicationStackTypes

9 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

<span id="page-8-14"></span>[13] Specification of Communication Manager AUTOSAR\_CP\_SWS\_COMManager

AUTOSAR\_CP\_SRS\_SAEJ1939

AUTOSAR\_CP\_SRS\_BSWGeneral

<span id="page-8-18"></span>[17] Specification of Standard Types

<span id="page-8-17"></span>[16] Specification of Communication Stack Types

AUTOSAR\_CP\_SWS\_StandardTypes

<span id="page-8-12"></span>[11] Complex Driver design and integration guideline

<span id="page-8-11"></span>[10] Specification of Default Error Tracer

<span id="page-8-13"></span>[12] Specification of ECU Configuration

<span id="page-8-2"></span>[1] Glossary

<span id="page-8-1"></span>**3.1 Input Documents & Related Standards and Norms**

J1939

<span id="page-9-1"></span>[18] List of Basic Software Modules

<span id="page-9-2"></span>[19] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-9-0"></span>**3.2 Related Specifications**

<span id="page-9-3"></span>[20] System Template

AUTOSAR\_CP\_TR\_BSWModuleList

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR provides a General Specification on [Basic Software](#page-7-1) modules [\[2,](#page-8-3) SWS

Thus, the specification [\[2,](#page-8-3) SWS BSW General] shall be considered as additional and

10 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

BSW General], which is also valid for [SAE J1939 Network Management](#page-7-2).

required specification for [SAE J1939 Network Management](#page-7-2).

J1939

<span id="page-10-0"></span>**4 Constraints and assumptions**

The [J1939 Network Management](#page-7-2) module does not support all features defined in

• Changing the [NAME](#page-7-19) of a [node](#page-7-9) using the Name Management protocol.

• Detection of address violations by messages other than [AddressClaimed](#page-7-3).

J1939 is developed by the SAE as a standard for heavy-duty on-highway, farming, and

11 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

construction vehicles. It is not applicable to passenger cars or light trucks.

• Changing the address of a [node](#page-7-9) after reception of CommandedAddress or after

<span id="page-10-1"></span>**4.1 Limitations**

[\[3,](#page-8-4) SAE J1939-81], especially:

an address loss.

<span id="page-10-2"></span>**4.2 Applicability to Car Domains**

J1939

<span id="page-11-0"></span>**5 Dependencies to Other Modules**

modules of the [J1939 Network Management](#page-7-2).

ager]).

General].

General].

<span id="page-11-1"></span>**5.1 File Structure**

<span id="page-11-2"></span>**5.1.1 Code File Structure**

<span id="page-11-3"></span>**5.1.2 Header File Structure**

The [\[4,](#page-8-5) EXP Layered Software Architecture] shows an overview of the neighboring

The [J1939 Network Management](#page-7-2) module ([J1939Nm](#page-7-8)) has direct interfaces and/or configuration dependencies towards the [CAN Interface](#page-7-20) ([CanIf](#page-7-21), [\[5,](#page-8-6) SWS CAN Interface]), the [J1939 Request Manager](#page-7-10) ([J1939Rm](#page-7-22), [\[6,](#page-8-7) SWS SAE J1939 Request Manager]), the [Network Management Interface](#page-7-23) ([Nm](#page-7-24), [\[7,](#page-8-8) SWS Network Management]), the [Basic Software Mode Manager](#page-7-25) ([BswM](#page-7-26), see [\[8,](#page-8-9) SWS Basic Software Mode Manager]), the [Diagnostic Event Manager](#page-7-27) ([DEM](#page-7-28), [\[9,](#page-8-10) SWS Diagnostic Event Manager]), and the [Default Error Tracer](#page-7-29) ([DET](#page-7-30), [\[10,](#page-8-11) SWS Default Error Tracer]), and also to [Complex Drivers](#page-7-31) ([CDD](#page-7-32), see [\[11,](#page-8-12) CDD Design And Integration Guideline] and [\[12,](#page-8-13) TPS ECU Configuration]). Besides these, there are also indirect dependencies towards the [Communication Manager](#page-7-33) ([ComM](#page-7-34), [\[13,](#page-8-14) SWS Communication Man-

The [J1939 Network Management](#page-7-2) module includes header files of the [CAN Inter](#page-7-20)[face](#page-7-20), the [Network Management Interface](#page-7-23), the [J1939 Request Manager](#page-7-10), the

For details, refer to the subsection 5.1.6 "Code file structure" of the [\[2,](#page-8-3) SWS BSW

For details, refer to the subsection 5.1.7 "Header file structure" of the [\[2,](#page-8-3) SWS BSW

12 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

[Diagnostic Event Manager](#page-7-27), and the [Default Error Tracer](#page-7-29).

J1939

[\[SWS\\_J1939Nm\\_00059\]](#page-35-1) [\[SWS\\_J1939Nm\\_00060\]](#page-21-2)

[\[SWS\\_J1939Nm\\_00005\]](#page-14-4) [\[SWS\\_J1939Nm\\_00025\]](#page-25-3) [\[SWS\\_J1939Nm\\_00026\]](#page-25-4) [\[SWS\\_J1939Nm\\_00067\]](#page-33-3)

[\[SWS\\_J1939Nm\\_00005\]](#page-14-4)

[\[SWS\\_J1939Nm\\_00002\]](#page-14-5)

[\[SWS\\_J1939Nm\\_00033\]](#page-28-2)

[\[SWS\\_J1939Nm\\_00012\]](#page-23-4)

[\[SWS\\_J1939Nm\\_00012\]](#page-23-4)

[\[SWS\\_J1939Nm\\_00012\]](#page-23-4)

[\[SWS\\_J1939Nm\\_00012\]](#page-23-4)

[\[SWS\\_J1939Nm\\_00012\]](#page-23-4)

[\[SWS\\_J1939Nm\\_00031\]](#page-26-4)

[\[SWS\\_J1939Nm\\_00012\]](#page-23-4)

[\[SWS\\_J1939Nm\\_00002\]](#page-14-5) [\[SWS\\_J1939Nm\\_00007\]](#page-16-1)

[\[SWS\\_J1939Nm\\_00003\]](#page-14-6) [\[SWS\\_J1939Nm\\_00032\]](#page-27-1)

[\[SWS\\_J1939Nm\\_00009\]](#page-16-2) [\[SWS\\_J1939Nm\\_00016\]](#page-19-1) [\[SWS\\_J1939Nm\\_00017\]](#page-19-2) [\[SWS\\_J1939Nm\\_00019\]](#page-19-3) [\[SWS\\_J1939Nm\\_00062\]](#page-19-4) [\[SWS\\_J1939Nm\\_00073\]](#page-19-5)

The following tables reference the requirements specified in [\[14,](#page-8-15) SRS SAE J1939] (Requirements on BSW Modules for SAE J1939) and [\[15,](#page-8-16) SRS BSW General] and

<span id="page-12-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

component that is not required in the ECU shall be configurable at

Modules shall allow the enabling/ disabling of detection and reporting of

configuration and conditions for

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

production errors and extended

of production errors - the ability to heal from previously detected

errors with the same root cause.

module shall provide an interface for

module shall provide an interface for

module shall report a failed address claim to the Diagnostic Event

module shall perform an initial address claim at startup

<span id="page-12-6"></span>**[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_J1939Nm\\_00006\]](#page-15-2) [\[SWS\\_J1939Nm\\_00039\]](#page-33-4)

5

13 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

<span id="page-12-10"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_J1939Nm\\_00012\]](#page-23-4)

<span id="page-12-8"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-12-4"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-12-5"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

pre-compile-time

development errors.

detecting an error

implementation

production errors

production errors

module initialization

module shutdown

<span id="page-12-2"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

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

links to the fulfillment of these.

J1939

[\[SWS\\_J1939Nm\\_00014\]](#page-18-2) [\[SWS\\_J1939Nm\\_00016\]](#page-19-1) [\[SWS\\_J1939Nm\\_00017\]](#page-19-2) [\[SWS\\_J1939Nm\\_00018\]](#page-19-6) [\[SWS\\_J1939Nm\\_00019\]](#page-19-3) [\[SWS\\_J1939Nm\\_00020\]](#page-20-1) [\[SWS\\_J1939Nm\\_00021\]](#page-20-2) [\[SWS\\_J1939Nm\\_00062\]](#page-19-4) [\[SWS\\_J1939Nm\\_00068\]](#page-15-3) [\[SWS\\_J1939Nm\\_00069\]](#page-15-4) [\[SWS\\_J1939Nm\\_00073\]](#page-19-5) [\[SWS\\_J1939Nm\\_00074\]](#page-20-3)

[\[SWS\\_J1939Nm\\_00016\]](#page-19-1) [\[SWS\\_J1939Nm\\_00017\]](#page-19-2) [\[SWS\\_J1939Nm\\_00018\]](#page-19-6) [\[SWS\\_J1939Nm\\_00019\]](#page-19-3) [\[SWS\\_J1939Nm\\_00022\]](#page-21-3) [\[SWS\\_J1939Nm\\_00023\]](#page-21-4) [\[SWS\\_J1939Nm\\_00043\]](#page-32-1) [\[SWS\\_J1939Nm\\_00062\]](#page-19-4)

[\[SWS\\_J1939Nm\\_00010\]](#page-17-0) [\[SWS\\_J1939Nm\\_00011\]](#page-17-1) [\[SWS\\_J1939Nm\\_00015\]](#page-18-3) [\[SWS\\_J1939Nm\\_00021\]](#page-20-2) [\[SWS\\_J1939Nm\\_00044\]](#page-28-3) [\[SWS\\_J1939Nm\\_00045\]](#page-29-2) [\[SWS\\_J1939Nm\\_00063\]](#page-17-2) [\[SWS\\_J1939Nm\\_00064\]](#page-17-3) [\[SWS\\_J1939Nm\\_00065\]](#page-18-4) [\[SWS\\_J1939Nm\\_00066\]](#page-18-5)

[\[SWS\\_J1939Nm\\_00010\]](#page-17-0) [\[SWS\\_J1939Nm\\_00013\]](#page-17-4) [\[SWS\\_J1939Nm\\_00061\]](#page-17-5) [\[SWS\\_J1939Nm\\_00063\]](#page-17-2)

[\[SWS\\_J1939Nm\\_00073\]](#page-19-5) [\[SWS\\_J1939Nm\\_00074\]](#page-20-3)

[\[SWS\\_J1939Nm\\_00071\]](#page-22-2) [\[SWS\\_J1939Nm\\_00072\]](#page-22-3)

[\[SWS\\_J1939Nm\\_00073\]](#page-19-5)

4

**Table 6.1: RequirementsTracing**

14 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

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

[chapter](#page-38-0) [10.](#page-38-0)

<span id="page-14-1"></span>**7.1 Overview**

to a contending address claim.

<span id="page-14-2"></span>**7.2 Module Handling**

*[J1939\\_00030,](#page-12-1) [SRS\\_BSW\\_00406\)](#page-12-2)*

*[00350,](#page-12-4) [SRS\\_BSW\\_00386\)](#page-12-5)*

[Management](#page-7-2) module.

<span id="page-14-3"></span>**7.2.1 Initialization**

This chapter defines the behavior of the [J1939 Network Management](#page-7-2) module. The API of the module is defined in [chapter](#page-25-0) [8,](#page-25-0) while the configuration is defined in chapter

The [J1939 Network Management](#page-7-2) module supports transmission and reception of [AddressClaimed](#page-7-3) [PGs](#page-7-6), and handling of requests for the [AddressClaimed](#page-7-3) [PG](#page-7-6). It also ensures that the ECU does not send messages during the initial address claiming phase or after the ECU sent a [CannotClaimAddress](#page-7-3) [PG](#page-7-6) because it lost its address

This section contains description of auxiliary functionality of the [J1939 Network](#page-7-2)

The [J1939 Network Management](#page-7-2) module is initialized via [J1939Nm\\_Init](#page-26-5), and de-initialized via [J1939Nm\\_DeInit](#page-27-2). Except for [J1939Nm\\_GetVersionInfo](#page-28-4) and [J1939Nm\\_Init](#page-26-5), the API functions of the [J1939 Network Management](#page-7-2) module

<span id="page-14-5"></span>**[SWS\_J1939Nm\_00002]** dA call to [J1939Nm\\_Init](#page-26-5) initializes all internal variables and sets the [J1939 Network Management](#page-7-2) module to the initialized state.c*[\(SRS\\_-](#page-12-1)*

<span id="page-14-6"></span>**[SWS\_J1939Nm\_00003]** dA call to [J1939Nm\\_DeInit](#page-27-2) sets the [J1939 Network](#page-7-2)

<span id="page-14-4"></span>**[SWS\_J1939Nm\_00005]** dWhen [J1939Nm\\_Init](#page-26-5) is called in initialized state, the [J1939 Network Management](#page-7-2) module shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code [J1939NM\\_E\\_REINIT](#page-22-4) if development error detection is enabled via [J1939NmDevErrorDetect](#page-44-0).c*[\(SRS\\_BSW\\_-](#page-12-4)*

15 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

[Management](#page-7-2) module back to the uninitialized state.c*[\(SRS\\_J1939\\_00031\)](#page-12-3)*

may only be called after the module has been properly initialized.

J1939

To be able to measure times, the [J1939 Network Management](#page-7-2) module is triggered

<span id="page-15-2"></span>**[SWS\_J1939Nm\_00006]** dThe [J1939 Network Management](#page-7-2) module shall use the

The recovery after a bus off must be delayed by a random time to avoid repeating bus offs when two [nodes](#page-7-9) try to claim the same address. This random delay is also required when sending a [CannotClaimAddress](#page-7-3) [PG](#page-7-6) after a contending address claim or after

<span id="page-15-3"></span>**[SWS\_J1939Nm\_00068]** dThe [J1939Nm](#page-7-8) shall calculate a random number for delaying bus off recovery and transmission of a [CannotClaimAddress](#page-7-3) [PG](#page-7-6). The calculation

<span id="page-15-4"></span>**[SWS\_J1939Nm\_00069]** dWhen [J1939Nm\\_GetBusOffDelay](#page-30-2) is called, [J1939Nm](#page-7-8) shall return a random number based on the [NAMEs](#page-7-19) of all [nodes](#page-7-9) attached to the reported channel. This random number gives the delay time, based on the tick time

While the [NM Interface](#page-7-23) handles network management states on channel level, the [J1939 Network Management](#page-7-2) module needs a finer granularity, because several [nodes](#page-7-9) can be attached to each channel. The connection of a [node](#page-7-9) to one channel is

The following picture shows the internal NM related states of the [J1939 Network](#page-7-2) [Management](#page-7-2) module for one of its [NodeChannels](#page-7-35) (i.e. one channel of a single

16 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

configured via [J1939NmBusOffDelayTickPeriod](#page-43-2).c*[\(SRS\\_J1939\\_00034\)](#page-13-0)*

[J1939Nm\\_MainFunction](#page-33-5) for timing related purposes.c*[\(SRS\\_BSW\\_00478\)](#page-12-6)*

<span id="page-15-0"></span>**7.2.2 Timing Related Functionality**

cyclically via the [J1939Nm\\_MainFunction](#page-33-5).

a request for the [AddressClaimed](#page-7-3) [PG](#page-7-6).

called [NodeChannel](#page-7-35) hereafter.

[node](#page-7-9)), and the transitions between these states:

shall use the [NAME](#page-7-19) of a [node](#page-7-9) as seed.c*[\(SRS\\_J1939\\_00034\)](#page-13-0)*

<span id="page-15-1"></span>**7.3 Network Management States of the J1939Nm**

J1939

BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE)

/BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION)

PowerOff

BswM\_J1939Nm\_StateChangeNotification

J1939Nm\_NetworkRelease() /Nm\_BusSleepMode()

(NM\_STATE\_BUS\_SLEEP)

/BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE)

[face](#page-7-23) and to the [Basic Software Mode Manager](#page-7-25).

ports states to the [BswM](#page-7-26) separately for each [NodeChannel](#page-7-35).

work request issued from the [ComM](#page-7-34) via [NM Interface](#page-7-23).

J1939Nm\_RxIndication(AC)

<span id="page-16-0"></span>**7.3.1 ECU Startup**

[nels](#page-7-35).c*[\(SRS\\_J1939\\_00030\)](#page-12-1)*

*[\(SRS\\_J1939\\_00033\)](#page-12-7)*

J1939Nm\_Init()

SleepMode (NM\_MODE\_BUS\_SLEEP)

NetworkMode (NM\_MODE\_NETWORK) Offline (NM\_STATE\_OFFLINE)

J1939Nm\_NetworkRequest() /CanIf\_Transmit(AC) Nm\_NetworkMode()

AcLost Claiming

J1939Nm\_RxIndication(AC)

NormalOperation (NM\_STATE\_NORMAL\_OPERATION)

**Figure 7.1: Internal states of J1939Nm with startup delay**

The [J1939 Network Management](#page-7-2) module reports state changes to the [NM Inter-](#page-7-23)

While the states reported to the [NM Interface](#page-7-23) are accumulated states of all [NodeChannels](#page-7-35) of a CAN channel, the [J1939 Network Management](#page-7-2) module re-

The [J1939 Network Management](#page-7-2) module starts all [NodeChannels](#page-7-35) in 'SleepMode' (corresponding to NM\_MODE\_BUS\_SLEEP). The CAN channels will be switched to 'NetworkMode' (corresponding to NM\_MODE\_NETWORK) immediately afterwards by a net-

<span id="page-16-1"></span>**[SWS\_J1939Nm\_00007]** dDuring initialization via [J1939Nm\\_Init](#page-26-5), the [J1939 Net](#page-7-2)[work Management](#page-7-2) module shall silently assume the 'SleepMode' for all [NodeChan-](#page-7-35)

<span id="page-16-2"></span>**[SWS\_J1939Nm\_00009]** dA call to [J1939Nm\\_NetworkRequest](#page-28-5) shall set all [NodeChannels](#page-7-35) of the reported channel to 'NetworkMode'. The [J1939 Network](#page-7-2) [Management](#page-7-2) module shall notify this mode change to the [NM Interface](#page-7-23) via Nm\_NetworkMode, and shall trigger transmission of an [AddressClaimed](#page-7-3) [PG](#page-7-6) for each [NodeChannel](#page-7-35) where [J1939NmChannelUsesAddressArbitration](#page-47-0) is enabled.c

The transmission of the [AddressClaimed](#page-7-3) [PG](#page-7-6) is described in detail in [section](#page-19-0) [7.4.](#page-19-0)

17 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

250ms

J1939

When entering the network mode, the behavior of the [J1939 Network Management](#page-7-2) module depends on the configuration parameter [J1939NmNodeStartUpDelay](#page-55-0). Controlled by this parameter, the [J1939 Network Management](#page-7-2) module switches the state of the affected [NodeChannels](#page-7-35) either to the sub state 'Claiming' of the state 'Offline' (corresponding to NM\_STATE\_OFFLINE), or to the state 'NormalOperation'

<span id="page-17-0"></span>**[SWS\_J1939Nm\_00010]** dIf a [node](#page-7-9) of the [J1939 Network Management](#page-7-2) module is configured for deferred online state ([J1939NmNodeStartUpDelay](#page-55-0) enabled), its [NodeChannels](#page-7-35) shall enter the sub state 'Claiming' of the state 'Offline' immediately after the switch from 'SleepMode' to 'NetworkMode'. The [J1939 Network Manage](#page-7-2)[ment](#page-7-2) module shall report this state change to the [Basic Software Mode Manager](#page-7-25) via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE).c*[\(SRS\\_-](#page-13-1)*

<span id="page-17-1"></span>**[SWS\_J1939Nm\_00011]** dIf a [node](#page-7-9) of the [J1939 Network Management](#page-7-2) module is configured for immediate online state ([J1939NmNodeStartUpDelay](#page-55-0) disabled), its [NodeChannels](#page-7-35) shall enter the state 'NormalOperation' immediately after the switch from 'SleepMode' to 'NetworkMode'. The [J1939 Network Management](#page-7-2) module shall report this state change to the [Basic Software Mode Manager](#page-7-25) via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION)

<span id="page-17-2"></span>**[SWS\_J1939Nm\_00063]** dWhen all [NodeChannels](#page-7-35) of a channel are configured for deferred online state ([J1939NmNodeStartUpDelay](#page-55-0) enabled), the [J1939 Network](#page-7-2) [Management](#page-7-2) module shall report the state change of these [NodeChannels](#page-7-35) to the 'Offline' state immediately to the [NM Interface](#page-7-23) via Nm\_StateChangeNotification

<span id="page-17-3"></span>**[SWS\_J1939Nm\_00064]** dWhen the first [NodeChannel](#page-7-35) of a channel changes its state to 'NormalOperation', the [J1939 Network Management](#page-7-2) module shall report this state change immediately to the [NM Interface](#page-7-23) via Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION).c*[\(SRS\\_-](#page-13-1)*

When a [NodeChannel](#page-7-35) has stayed for 250ms in state 'Claiming' after transmission of

<span id="page-17-5"></span>**[SWS\_J1939Nm\_00061]** dWhen [J1939Nm\\_TxConfirmation](#page-31-3) is called with result E\_OK for the initial [AddressClaimed](#page-7-3) [PG](#page-7-6) of a [NodeChannel](#page-7-35) (transmitted during the transition to the 'Claiming' sub state), the [J1939 Network Management](#page-7-2) module

<span id="page-17-4"></span>**[SWS\_J1939Nm\_00013]** dWhen the delay timer of a [NodeChannel](#page-7-35) expires in sub state 'Claiming', the [J1939 Network Management](#page-7-2) module shall switch that [NodeChannel](#page-7-35) to state 'NormalOperation' and shall report this state change to the [Basic Software Mode Manager](#page-7-25) via

18 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

(corresponding to NM\_STATE\_NORMAL\_OPERATION).

The [NM Interface](#page-7-23) expects an accumulated channel state.

(NM\_STATE\_OFFLINE).c*[\(SRS\\_J1939\\_00036,](#page-13-1) [SRS\\_J1939\\_00037\)](#page-13-2)*

the initial [AddressClaimed](#page-7-3) [PG](#page-7-6), it will switch to state 'NormalOperation'.

shall start the delay timer for this [NodeChannel](#page-7-35).c*[\(SRS\\_J1939\\_00037\)](#page-13-2)*

*[J1939\\_00036,](#page-13-1) [SRS\\_J1939\\_00037\)](#page-13-2)*

.c*[\(SRS\\_J1939\\_00036\)](#page-13-1)*

*[J1939\\_00036\)](#page-13-1)*

J1939

BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION)

When a [node](#page-7-9) of the [J1939 Network Management](#page-7-2) module loses its claimed address on one of its channels (see [section](#page-20-0) [7.5\)](#page-20-0), it will switch that [NodeChannel](#page-7-35) to the sub state 'AcLost' of state 'Offline', notifying the [NM Interface](#page-7-23) and the [BswM](#page-7-26) of this state change and sending a [CannotClaimAddress](#page-7-3) [PG](#page-7-6) for the losing [node](#page-7-9) on that channel

<span id="page-18-2"></span>**[SWS\_J1939Nm\_00014]** dWhen a [NodeChannel](#page-7-35) loses its address in 'NetworkMode', it shall switch to the sub state 'AcLost' of state 'Offline' and, after a delay calculated according to [\[SWS\\_J1939Nm\\_00068\]](#page-15-3), trigger transmission of a [CannotClaimAddress](#page-7-3)

<span id="page-18-4"></span>**[SWS\_J1939Nm\_00065]** dWhen a [NodeChannel](#page-7-35) switches from state 'NormalOperation' to the sub state 'AcLost' of state 'Offline', the [J1939 Net](#page-7-2)[work Management](#page-7-2) module shall notify the [Basic Software Mode Manager](#page-7-25) via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE).c*[\(SRS\\_-](#page-13-1)*

<span id="page-18-5"></span>**[SWS\_J1939Nm\_00066]** dWhen the last [NodeChannel](#page-7-35) of a channel changes its state to 'Offline', the [J1939 Network Management](#page-7-2) module shall report this state change immediately to the [NM Interface](#page-7-23) via Nm\_StateChangeNotification

To shut down the network, [ComM](#page-7-34) calls the Nm\_NetworkRelease API of the [NM In](#page-7-23)[terface](#page-7-23), which in turn calls [J1939Nm\\_NetworkRelease](#page-29-3). The [J1939 Network](#page-7-2) [Management](#page-7-2) module will then switch to 'SleepMode', and notify this to the [NM In-](#page-7-23)

<span id="page-18-3"></span>**[SWS\_J1939Nm\_00015]** dA call to [J1939Nm\\_NetworkRelease](#page-29-3) shall set all [NodeChannels](#page-7-35) of the reported channel to 'SleepMode'. The J1939 Network Management module shall notify this mode change to the [NM Interface](#page-7-23) via Nm\_BusSleepMode, and shall report a state change to 'SleepMode' to the [NM In](#page-7-23)[terface](#page-7-23) via Nm\_StateChangeNotification(NM\_STATE\_BUS\_SLEEP) and to [BswM](#page-7-26) via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_BUS\_SLEEP)

19 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

.c*[\(SRS\\_J1939\\_00037\)](#page-13-2)*

<span id="page-18-0"></span>**7.3.2 Address Loss**

(see [section](#page-19-0) [7.4\)](#page-19-0).

*[J1939\\_00036\)](#page-13-1)*

[terface](#page-7-23).

[PG](#page-7-6).c*[\(SRS\\_J1939\\_00034\)](#page-13-0)*

<span id="page-18-1"></span>**7.3.3 ECU Shutdown**

.c*[\(SRS\\_J1939\\_00036\)](#page-13-1)*

(NM\_STATE\_OFFLINE).c*[\(SRS\\_J1939\\_00036\)](#page-13-1)*

J1939

<span id="page-19-0"></span>**7.4 Transmission of AddressClaimed**

*[J1939\\_00035\)](#page-13-3)*

a state change.

*[00035\)](#page-13-3)*

*[00035\)](#page-13-3)*

[nel](#page-7-35) that stores only the last transmission request is sufficient.

*[J1939\\_00034,](#page-13-0) [SRS\\_J1939\\_00035,](#page-13-3) [SRS\\_J1939\\_00049\)](#page-13-4)*

*[\(SRS\\_J1939\\_00033,](#page-12-7) [SRS\\_J1939\\_00034,](#page-13-0) [SRS\\_J1939\\_00035\)](#page-13-3)*

[notClaimAddress](#page-7-3) [PG](#page-7-6).c*[\(SRS\\_J1939\\_00034,](#page-13-0) [SRS\\_J1939\\_00035\)](#page-13-3)*

variable [source address](#page-7-7) contained in the meta data of the PDU.

For each [NodeChannel](#page-7-35), the [J1939 Network Management](#page-7-2) module needs to ensure that a contending [AddressClaimed](#page-7-3) [PG](#page-7-6) or a request for [AddressClaimed](#page-7-3) is answered by at least one [AddressClaimed](#page-7-3) [PG](#page-7-6). If an [AddressClaimed](#page-7-3) [PG](#page-7-6) is still pending for that [NodeChannel](#page-7-35), but now a [CannotClaimAddress](#page-7-3) [PG](#page-7-6) must be sent, it suffices to send the [CannotClaimAddress](#page-7-3). Therefore, a single buffer per [NodeChan-](#page-7-35)

For the transmission of both the [AddressClaimed](#page-7-3) and the [CannotClaimAddress](#page-7-3) [PG](#page-7-6), the [J1939 Network Management](#page-7-2) module uses just one PDU per channel with

<span id="page-19-1"></span>**[SWS\_J1939Nm\_00016]** dWhen the [J1939 Network Management](#page-7-2) module needs to send an [AddressClaimed](#page-7-3) (or [CannotClaimAddress](#page-7-3)) [PG](#page-7-6), and no previous transmission is pending, it shall directly forward the corresponding PDU to the [CAN In](#page-7-20)[terface](#page-7-20) via CanIf\_Transmit.c*[\(SRS\\_J1939\\_00033,](#page-12-7) [SRS\\_J1939\\_00034,](#page-13-0) [SRS\\_-](#page-13-3)*

<span id="page-19-5"></span>**[SWS\_J1939Nm\_00073]** dThe [J1939 Network Management](#page-7-2) module shall use a meta data item of type CAN\_ID\_32 to provide the [source address](#page-7-7) of transmitted [AddressClaimed](#page-7-3) and [CannotClaimAddress](#page-7-3) [PGs](#page-7-6). The [source address](#page-7-7) resides in the last (least significant) byte of the meta data item.c*[\(SRS\\_J1939\\_00033,](#page-12-7) [SRS\\_-](#page-13-0)*

<span id="page-19-2"></span>**[SWS\_J1939Nm\_00017]** dWhen the [J1939 Network Management](#page-7-2) module needs to send an [AddressClaimed](#page-7-3) (or [CannotClaimAddress](#page-7-3)) [PG](#page-7-6), and the [CAN Inter](#page-7-20)[face](#page-7-20) has not yet called [J1939Nm\\_TxConfirmation](#page-31-3) for the previous transmission, the [J1939 Network Management](#page-7-2) module shall buffer this [PG](#page-7-6) for later transmission.c

<span id="page-19-6"></span>**[SWS\_J1939Nm\_00018]** dApart from the initial [AddressClaimed](#page-7-3) [PG](#page-7-6), the [J1939](#page-7-2) [Network Management](#page-7-2) module shall buffer only the latest [AddressClaimed](#page-7-3) or [Can-](#page-7-3)

Rationale: The initial [AddressClaimed](#page-7-3) [PG](#page-7-6) must be transmitted before any [Cannot-](#page-7-3)[ClaimAddress](#page-7-3) [PG](#page-7-6) according to [\[3,](#page-8-4) SAE J1939-81]. Otherwise, the [J1939 Network](#page-7-2) [Management](#page-7-2) module should report current state even if the original request preceded

<span id="page-19-3"></span>**[SWS\_J1939Nm\_00019]** dA call to [J1939Nm\\_TxConfirmation](#page-31-3) with result E\_OK shall trigger transmission of a buffered [AddressClaimed](#page-7-3) or [CannotClaimAddress](#page-7-3) [PG](#page-7-6) via CanIf\_Transmit.c*[\(SRS\\_J1939\\_00033,](#page-12-7) [SRS\\_J1939\\_00034,](#page-13-0) [SRS\\_J1939\\_-](#page-13-3)*

<span id="page-19-4"></span>**[SWS\_J1939Nm\_00062]** dWhen CanIf\_Transmit returns with E\_NOT\_OK or when [J1939Nm\\_TxConfirmation](#page-31-3) is called with result E\_NOT\_OK, the transmission of that [PG](#page-7-6) shall be triggered again.c*[\(SRS\\_J1939\\_00033,](#page-12-7) [SRS\\_J1939\\_00034,](#page-13-0) [SRS\\_J1939\\_-](#page-13-3)*

20 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-20-0"></span>**7.5 Reception of AddressClaimed**

*[J1939\\_00049\)](#page-13-4)*

*[\(SRS\\_J1939\\_00034\)](#page-13-0)*

See also [section](#page-19-0) [7.4.](#page-19-0)

[PG](#page-7-6) (see [section](#page-19-0) [7.4\)](#page-19-0).

out function (see [section](#page-20-0) [7.5\)](#page-20-0).

'Offline'.c*[\(SRS\\_J1939\\_00034,](#page-13-0) [SRS\\_J1939\\_00036\)](#page-13-1)*

The [source address](#page-7-7) of received [AddressClaimed](#page-7-3) [PGs](#page-7-6) must be immediately compared to the [source addresses](#page-7-7) of all [NodeChannels](#page-7-35) attached to the same channel (see [J1939NmNodePreferredAddress](#page-54-0)). If any of these matches, the payload of the received [PG](#page-7-6) must be compared to the configured [NAME](#page-7-19) for the matching [source](#page-7-7) [address](#page-7-7) (see [J1939NmNodeNameXxx\)](#page-52-0), and depending on the relative priority, the [J1939 Network Management](#page-7-2) module must send an [AddressClaimed](#page-7-3) or a [Can](#page-7-3)[notClaimAddress](#page-7-3) [PG](#page-7-6). The priority is determined by the numerical value of the [NAME](#page-7-19).

To be able to identify the [source address](#page-7-7), the PDU associated with the [Address-](#page-7-3)[Claimed](#page-7-3) [PG](#page-7-6) shall have a variable [source address](#page-7-7) contained in the meta data of

<span id="page-20-3"></span>**[SWS\_J1939Nm\_00074]** dThe [J1939 Network Management](#page-7-2) module shall use a meta data item of type CAN\_ID\_32 to determine the [source address](#page-7-7) of received [AddressClaimed](#page-7-3) and [CannotClaimAddress](#page-7-3) [PGs](#page-7-6). The [source address](#page-7-7) resides in the last (least significant) byte of the meta data item.c*[\(SRS\\_J1939\\_00034,](#page-13-0) [SRS\\_-](#page-13-4)*

<span id="page-20-1"></span>**[SWS\_J1939Nm\_00020]** dIf [J1939NmChannelUsesAddressArbitration](#page-47-0) is enabled, a call to [J1939Nm\\_RxIndication](#page-31-4) indicating reception of an [Ad](#page-7-3)[dressClaimed](#page-7-3) [PG](#page-7-6) with one of the [source addresses](#page-7-7) configured via [J1939NmNodePreferredAddress](#page-54-0) and a payload that has a higher numerical value than the [NAME](#page-7-19) for this [source address](#page-7-7) configured via [J1939NmNodeNameXxx](#page-52-0) shall trigger transmission of an [AddressClaimed](#page-7-3) [PG](#page-7-6) for the according [NodeChannel](#page-7-35).c

<span id="page-20-2"></span>**[SWS\_J1939Nm\_00021]** dIf [J1939NmChannelUsesAddressArbitration](#page-47-0) is enabled, a call to [J1939Nm\\_RxIndication](#page-31-4) indicating reception of an [Ad](#page-7-3)[dressClaimed](#page-7-3) [PG](#page-7-6) with one of the [source addresses](#page-7-7) configured via [J1939NmNodePreferredAddress](#page-54-0) and a payload that has a lower numerical value than the [NAME](#page-7-19) for this [source address](#page-7-7) configured via [J1939NmNodeNameXxx](#page-52-0) shall induce a state change of the according [NodeChannel](#page-7-35) to the sub state 'AcLost' of state

The state change to 'Offline' will be notified to the [NM Interface](#page-7-23) and the [Basic](#page-7-25) [Software Mode Manager](#page-7-25) and will trigger transmission of a [CannotClaimAddress](#page-7-3)

Sometimes, the application needs to know the content of all [AddressClaimed](#page-7-3) messages on the bus, e.g. to build up a table that maps functions to addresses. The [J1939 Network Management](#page-7-2) module shall support this use case via a generic call-

21 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

the PDU. In addition, the priority needs to be ignored for this PDU.

J1939

<span id="page-21-2"></span>**[SWS\_J1939Nm\_00060]** dIf enabled via [J1939NmUserCallout](#page-44-1), the [J1939Nm](#page-7-8) shall forward the [source address](#page-7-7) and the content of each [Address-](#page-7-3)[Claimed](#page-7-3) [PG](#page-7-6) to the call-out function <[User\\_AddressClaimedIndication](#page-35-2)> (see

When the [J1939 Network Management](#page-7-2) module receives a request for the [Ad](#page-7-3)[dressClaimed](#page-7-3) [PGN](#page-7-11) from the [J1939 Request Manager](#page-7-10), it will answer either with an [AddressClaimed](#page-7-3) or with a [CannotClaimAddress](#page-7-3) [PG](#page-7-6), depending on the current

Independent of the request being global or specific, the transmitted [PG](#page-7-6) is always global.

<span id="page-21-3"></span>**[SWS\_J1939Nm\_00022]** dA call to [J1939Nm\\_RequestIndication](#page-32-2) shall trigger transmission of an [AddressClaimed](#page-7-3) [PG](#page-7-6) when the addressed [NodeChannel](#page-7-35) is in state 'NormalOperation' or sub state 'Claiming' of state 'Offline'.c*[\(SRS\\_J1939\\_00035\)](#page-13-3)*

<span id="page-21-4"></span>**[SWS\_J1939Nm\_00023]** dA call to [J1939Nm\\_RequestIndication](#page-32-2) shall trigger transmission of a [CannotClaimAddress](#page-7-3) [PG](#page-7-6) after a delay calculated according to [\[SWS\\_J1939Nm\\_00068\]](#page-15-3) when the addressed [NodeChannel](#page-7-35) is in sub state 'AcLost'

The [J1939Nm\\_RequestIndication](#page-32-2) will never be triggered in state 'SleepMode', be-

The [J1939 Network Management](#page-7-2) module is able to coordinate the addresses of different J1939 channels connected to a gateway, so that routed messages have valid

1. Several J1939 channels form one common address space. In this scenario, the [J1939 Network Management](#page-7-2) module replicates all [AddressClaimed](#page-7-3) messages appearing on one of the networks on all other networks of the same address space. [Nodes](#page-7-9) connected via the gateway perform a direct arbitration of

2. Selected [nodes](#page-7-9) of one channel appear also on one or more other channels. In this scenario, the [J1939 Network Management](#page-7-2) module claims the addresses of configured external [nodes](#page-7-9). Address arbitration is performed between the gate-

22 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

[\[SWS\\_J1939Nm\\_00028\]](#page-35-3)).c*[\(SRS\\_BSW\\_00171\)](#page-12-8)*

<span id="page-21-0"></span>**7.6 Request for AddressClaimed**

of state 'Offline'.c*[\(SRS\\_J1939\\_00035\)](#page-13-3)*

<span id="page-21-1"></span>**7.7 Address Coordination**

There are two basic strategies:

addresses.

cause then no CAN messages can be received.

addresses on every bus on which they appear.

way and the [nodes](#page-7-9) on one channel.

state (see below).

J1939

A single gateway can combine both strategies for different sets of channels. The main difference of the strategies is that addresses are not shared in the second strategy, and

<span id="page-22-2"></span>**[SWS\_J1939Nm\_00071]** dIf gateway support is enabled via [J1939NmGatewaySupport](#page-44-2), and the configuration contains a [J1939NmSharedAddressSpace](#page-46-2), the [J1939Nm](#page-7-8) shall transmit all [Address-](#page-7-3)[Claimed](#page-7-3) messages received on one of the channels referenced by [J1939NmSharedAddressSpace](#page-46-2) on all other channels referenced by the same

<span id="page-22-3"></span>**[SWS\_J1939Nm\_00072]** dIf gateway support is enabled via [J1939NmGatewaySupport](#page-44-2), and the configuration contains

a [J1939NmExternalNode](#page-56-1), the channels referenced by [J1939NmExternalNodeGatewayedChannelRef](#page-59-0) shall be treated like internal [NodeChannels](#page-7-35), with the difference that the state transition from 'SleepMode' to 'NetworkMode' is triggered by the reception of an [AddressClaimed](#page-7-3) message from the external [node](#page-7-9) and enters 'NormalOperation' immediately, and the transition to 'SleepMode' is triggered by the reception of a [CannotClaimAddress](#page-7-3) message from

The section 7.2 "Error Handling" of the [\[2,](#page-8-3) SWS BSW General] describes the error handling of the [Basic Software](#page-7-1) in detail. Above all, it constitutes a classification

Based on this foundation, this section specifies particular errors arranged in the re-

**[SWS\_J1939Nm\_00024] Definiton of development errors in module J1939Nm** d

*Type of error Related error code Error value*

The Init API was called twice J1939NM\_E\_REINIT 0x02

An API service was called with a NULL pointer J1939NM\_E\_PARAM\_POINTER 0x10 An API service was called with a wrong ID J1939NM\_E\_INVALID\_PDU\_SDU\_ID 0x11

An API was called with an unsupported PGN J1939NM\_E\_INVALID\_PGN 0x13

<span id="page-22-9"></span><span id="page-22-7"></span><span id="page-22-6"></span><span id="page-22-5"></span>5

23 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939NM\_E\_UNINIT 0x01

<span id="page-22-8"></span><span id="page-22-4"></span>J1939NM\_E\_INIT\_FAILED 0x03

J1939NM\_E\_INVALID\_NETWORK\_ID 0x12

scheme consisting of five error types which may occur in [BSW](#page-7-13) modules.

therefore more than 254 [nodes](#page-7-9) can be present within one system.

[J1939NmSharedAddressSpace](#page-46-2).c*[\(SRS\\_J1939\\_00051\)](#page-13-5)*

the same [node](#page-7-9).c*[\(SRS\\_J1939\\_00051\)](#page-13-5)*

<span id="page-22-0"></span>**7.8 Error Classification**

spective subsections below.

<span id="page-22-1"></span>**7.8.1 Development Errors**

An API was called while the module was

J1939Nm\_Init was called with an invalid

An API service was called with wrong network

uninitialized

handle

configuration pointer

J1939

4 *Type of error Related error code Error value* An API was called with an illegal priority J1939NM\_E\_INVALID\_PRIO 0x14 An API was called with an illegal node address J1939NM\_E\_INVALID\_ADDRESS 0x15 An API was called with an illegal node ID J1939NM\_E\_INVALID\_NODE 0x16

Extended production errors are handled as events of the [Diagnostic Event Man](#page-7-27)[ager](#page-7-27). The event IDs are defined in the following tables, while the actual values are assigned externally by the configuration of the [Diagnostic Event Manager](#page-7-27), and

Long Description: During start-up of the ECU, all [J1939Nm](#page-7-8) [nodes](#page-7-9) need to send an address claim to

24 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

networks where this can happen. 5

<span id="page-23-5"></span>the bus and wait for acceptance of the claimed address. If another ECU claims the same address and has a higher priority, the ECU loses its address and stops communication. This is a critical problem, because [J1939Nm](#page-7-8) was not specified for

are included in the [J1939 Network Management](#page-7-2) module via Dem.h.

Error Name: J1939NM\_E\_ADDRESS\_LOST

Short Description: The desired address could not be claimed.

c*()*

<span id="page-23-0"></span>**7.8.2 Runtime Errors**

<span id="page-23-1"></span>**7.8.3 Transient Faults**

There are no transient faults.

<span id="page-23-2"></span>**7.8.4 Production Errors**

<span id="page-23-4"></span>**[SWS\_J1939Nm\_00012]** d

There are no production errors.

<span id="page-23-3"></span>**7.8.5 Extended Production Errors**

Runtime errors have not yet been classified.

<span id="page-23-8"></span><span id="page-23-7"></span><span id="page-23-6"></span>J1939

event status

event status

[DEM](#page-7-28).

time when addresses can change at run time or ECUs are attached later (or wake

[DEM](#page-7-28).

Pass When address claiming succeeded,

Fail When address claiming failed, because

4

Secondary Parameters: Address claiming is started when a [node](#page-7-9) enters NetworkMode for a channel. Time Required: Typically 250ms after changing to NetworkMode, but possible during entire run

c*[\(SRS\\_J1939\\_00032,](#page-12-9) [SRS\\_BSW\\_00385,](#page-12-10) [SRS\\_BSW\\_00466,](#page-12-11) [SRS\\_BSW\\_00469,](#page-12-12)*

25 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

Monitor Frequency The bus is continuously monitored for [AddressClaimed](#page-7-3) messages.

up later).

*[SRS\\_BSW\\_00470,](#page-12-13) [SRS\\_BSW\\_00471,](#page-12-14) [SRS\\_BSW\\_00472\)](#page-12-15)*

Detection Criteria:

J1939

AUTOSAR CP R23-11

an AddressClaimed message with higher priority was received (see [\[SWS\\_J1939Nm\\_00021\]](#page-20-2)), the [J1939](#page-7-2) [Network Management](#page-7-2) module shall report the extended production error [J1939NM\\_E\\_ADDRESS\\_LOST](#page-23-5) with

DEM\_EVENT\_STATUS\_PREFAILED to

DEM\_EVENT\_STATUS\_PREPASSED to

because the [J1939 Network](#page-7-2) [Management](#page-7-2) entered the state 'NormalOperation' (see [\[SWS\\_J1939Nm\\_00011\]](#page-17-1) and [\[SWS\\_J1939Nm\\_00013\]](#page-17-4)), the [J1939](#page-7-2) [Network Management](#page-7-2) module shall report the extended production error [J1939NM\\_E\\_ADDRESS\\_LOST](#page-23-5) with

The [J1939 Network Management](#page-7-2) module performs parameter checks for all called APIs. It reports the development error [J1939NM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-22-5) when a check of a PDU/SDU ID fails, [J1939NM\\_E\\_INVALID\\_NETWORK\\_ID](#page-22-6) when a check of a network handle fails, and [J1939NM\\_E\\_PARAM\\_POINTER](#page-22-7) when a call provides a NULL

<span id="page-25-3"></span>**[SWS\_J1939Nm\_00025]** dIf development error detection is enabled via [J1939NmDevErrorDetect](#page-44-0), the [J1939 Network Management](#page-7-2) module shall check PduIdType parameters (SDU/PDU IDs) of its API functions against the configured IDs, and shall report the development error [J1939NM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-22-5)

<span id="page-25-4"></span>**[SWS\_J1939Nm\_00026]** dIf development error detection is enabled via [J1939NmDevErrorDetect](#page-44-0), the [J1939 Network Management](#page-7-2) module shall check NetworkHandleType parameters (network handles) of its API functions against the referenced network handles of [ComM](#page-7-34), and shall report the development error [J1939NM\\_E\\_INVALID\\_NETWORK\\_ID](#page-22-6) when an unknown handle is provided by the

[J1939NM\\_E\\_PARAM\\_POINTER](#page-22-7) shall be reported as specified in [\[2,](#page-8-3) SWS BSW Gen-

In this section, all types used by the [J1939 Network Management](#page-7-2) module are listed

**[SWS\_J1939Nm\_00029] Definition of imported datatypes of module J1939Nm** d

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Rte\_Dem\_Type.h Dem\_EventStatusType

Rte\_J1939Rm\_Type.h J1939Rm\_ExtIdType

5

26 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

NmStack\_types.h Nm\_StateType

when an unknown ID is provided by the call.c*[\(SRS\\_BSW\\_00386\)](#page-12-5)*

<span id="page-25-0"></span>**8 API Specification**

call.c*[\(SRS\\_BSW\\_00386\)](#page-12-5)*

eral] by [SWS\_BSW\_00212].

<span id="page-25-2"></span>**8.2 Imported Types**

ComStack\_Types

together with the defining module:

*Module Header File Imported Type*

Dem Rte\_Dem\_Type.h Dem\_EventIdType

Nm NmStack\_types.h Nm\_ModeType

J1939Rm Rte\_J1939Rm\_Type.h J1939Rm\_ExtIdInfoType

pointer.

<span id="page-25-1"></span>**8.1 API Parameter Checking**

J1939

4

The types that are declared in ComStack\_Types.h are defined in [\[16,](#page-8-17) SWS Communication Stack Types], while the types declared in Std\_Types.h are defined in [\[17,](#page-8-18)

Std\_Types.h Std\_VersionInfoType

**[SWS\_J1939Nm\_00030] Definition of datatype J1939Nm\_ConfigType** d

*Description* This is the base type for the configuration of the J1939 Network Management module.

A pointer to an instance of this structure will be used in the initialization of the J1939 Network

The content of this structure is defined in chapter 10 Configuration specification.

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

c*()*

SWS Standard Types].

<span id="page-26-0"></span>**8.3 Type Definitions**

*Kind* Structure

*Available via* J1939Nm.h

<span id="page-26-2"></span>**8.4 Function Definitions**

*Service Name* J1939Nm\_Init

*Service ID [hex]* 0x01

*Syntax* void J1939Nm\_Init (

)

<span id="page-26-3"></span>**8.4.1 J1939Nm\_Init**

*Elements*

c*()*

<span id="page-26-1"></span>**8.3.1 J1939Nm\_ConfigType**

*Name* J1939Nm\_ConfigType

<span id="page-26-6"></span>implementation specific *Type* –

Management module.

*Comment* –

This is a list of functions provided for upper layer modules.

<span id="page-26-4"></span>**[SWS\_J1939Nm\_00031] Definition of API function J1939Nm\_Init** d

<span id="page-26-5"></span>[const J1939Nm\\_ConfigType\\*](#page-26-6) configPtr

5

27 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

4

[J1939NM\\_E\\_INIT\\_FAILED](#page-22-8) shall be reported as specified in [\[2,](#page-8-3) SWS BSW General]

<span id="page-27-1"></span>**[SWS\_J1939Nm\_00032] Definition of API function J1939Nm\_DeInit** d

*Description* This function resets the J1939 Network Management module to the uninitialized state.

28 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the J1939 Network Management module.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_J1939\\_00030\)](#page-12-1)*

by [SWS\_BSW\_00050].

<span id="page-27-0"></span>**8.4.2 J1939Nm\_DeInit**

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* J1939Nm.h

See [subsection](#page-14-3) [7.2.1](#page-14-3) for details.

c*[\(SRS\\_J1939\\_00031\)](#page-12-3)*

*Service Name* J1939Nm\_DeInit

*Syntax* void J1939Nm\_DeInit (

<span id="page-27-2"></span>void )

*Available via* J1939Nm.h

See [subsection](#page-14-3) [7.2.1](#page-14-3) for details.

See [section](#page-25-1) [8.1](#page-25-1) for parameter checks.

J1939

<span id="page-28-2"></span>**[SWS\_J1939Nm\_00033] Definition of API function J1939Nm\_GetVersionInfo** d

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

See subsection 8.3.4 "Get Version Information" of [\[2,](#page-8-3) SWS BSW General] for details. The module ID of the [J1939 Network Management](#page-7-2) is defined in [\[18,](#page-9-1) TR BSW Mod-

<span id="page-28-3"></span>**[SWS\_J1939Nm\_00044] Definition of API function J1939Nm\_NetworkRequest** d

E\_NOT\_OK: Requesting of network has failed

<span id="page-28-5"></span>NetworkHandleType nmChannelHandle

<span id="page-28-4"></span>Std\_VersionInfoType\* versionInfo

<span id="page-28-0"></span>**8.4.3 J1939Nm\_GetVersionInfo**

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

c*[\(SRS\\_BSW\\_00407\)](#page-12-16)*

ule List].

*Available via* J1939Nm.h

See [section](#page-25-1) [8.1](#page-25-1) for parameter checks.

<span id="page-28-1"></span>**8.4.4 J1939Nm\_NetworkRequest**

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Nm.h

See [subsection](#page-16-0) [7.3.1](#page-16-0) for details.

c*[\(SRS\\_J1939\\_00036\)](#page-13-1)*

*Sync/Async* Synchronous

*Service Name* J1939Nm\_NetworkRequest

)

*Syntax* Std\_ReturnType J1939Nm\_NetworkRequest (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Request the network, since ECU needs to communicate on the bus.

See [subsection](#page-14-3) [7.2.1](#page-14-3) for error handling and [section](#page-25-1) [8.1](#page-25-1) for parameter checks.

29 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* J1939Nm\_GetVersionInfo

)

*Syntax* void J1939Nm\_GetVersionInfo (

*Description* Returns the version information of this module.

J1939

E\_NOT\_OK: Releasing of network has failed

nmStatePtr Pointer where state of the network management shall be copied

E\_NOT\_OK: Getting of NM state has failed

nmModePtr Pointer where the mode of the network management shall be

<span id="page-29-2"></span>**[SWS\_J1939Nm\_00045] Definition of API function J1939Nm\_NetworkRelease** d

<span id="page-29-3"></span>NetworkHandleType nmChannelHandle

<span id="page-29-0"></span>**8.4.5 J1939Nm\_NetworkRelease**

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Nm.h

See [subsection](#page-18-1) [7.3.3](#page-18-1) for details.

<span id="page-29-1"></span>**8.4.6 J1939Nm\_GetState**

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Available via* J1939Nm.h

*Parameters (out)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* J1939Nm\_GetState

)

c*[\(SRS\\_J1939\\_00036\)](#page-13-1)*

*Sync/Async* Asynchronous

*Service Name* J1939Nm\_NetworkRelease

)

*Syntax* Std\_ReturnType J1939Nm\_NetworkRelease (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Release the network, since ECU doesn't have to communicate on the bus.

See [subsection](#page-14-3) [7.2.1](#page-14-3) for error handling and [section](#page-25-1) [8.1](#page-25-1) for parameter checks.

**[SWS\_J1939Nm\_00052] Definition of API function J1939Nm\_GetState** d

NetworkHandleType NetworkHandle, Nm\_StateType\* nmStatePtr, Nm\_ModeType\* nmModePtr

to.

See [subsection](#page-14-3) [7.2.1](#page-14-3) for error handling and [section](#page-25-1) [8.1](#page-25-1) for parameter checks.

30 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

copied to.

*Parameters (in)* NetworkHandle Identification of the NM-channel

*Description* Returns the state and the mode of the network management.

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

*Syntax* Std\_ReturnType J1939Nm\_GetState (

*Return value* Std\_ReturnType E\_OK: No error

J1939

E\_NOT\_OK: Passive startup of network management has failed

**[SWS\_J1939Nm\_00070] Definition of API function J1939Nm\_GetBusOffDelay** d

*Parameters (out)* delayCyclesPtr Number of CanSM base cycles to wait additionally to L1/L2 after

*Description* This callout function returns the number of CanSM base cycles to wait additionally to L1/L2

**[SWS\_J1939Nm\_00054] Definition of API function J1939Nm\_PassiveStartUp** d

*Description* Passive startup of the NM. It triggers the transition from Bus-Sleep Mode to the Network Mode

This API is just a dummy to satisfy [NM Interface](#page-7-23) linkage. It shall always return

31 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

See [subsection](#page-14-3) [7.2.1](#page-14-3) for error handling and [section](#page-25-1) [8.1](#page-25-1) for parameter checks.

See [subsection](#page-14-3) [7.2.1](#page-14-3) for error handling and [section](#page-25-1) [8.1](#page-25-1) for parameter checks.

NetworkHandleType nmChannelHandle

a BusOff occurred.

<span id="page-30-2"></span>NetworkHandleType network, uint8\* delayCyclesPtr

*Parameters (in)* network CAN network where a BusOff occurred.

after a BusOff occurred.

*Syntax* Std\_ReturnType J1939Nm\_PassiveStartUp (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

without requesting the network.

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

<span id="page-30-0"></span>**8.4.7 J1939Nm\_GetBusOffDelay**

*Service ID [hex]* 0x10

*Parameters (inout)* None

*Return value* None

c*()*

c*()*

E\_NOT\_OK.

*Available via* J1939Nm.h

<span id="page-30-1"></span>**8.4.8 J1939Nm\_PassiveStartUp**

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Nm.h

*Sync/Async* Synchronous

*Service Name* J1939Nm\_PassiveStartUp

)

*Sync/Async* Synchronous

*Service Name* J1939Nm\_GetBusOffDelay

)

*Reentrancy* Reentrant for different networks

*Syntax* void J1939Nm\_GetBusOffDelay (

J1939

<span id="page-31-0"></span>**8.5 Callback Notifications**

<span id="page-31-1"></span>**8.5.1 J1939Nm\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

**tion** d

*Available via* J1939Nm.h

See [section](#page-20-0) [7.5](#page-20-0) for details.

*Service ID [hex]* 0x40

*Sync/Async* Synchronous

<span id="page-31-2"></span>**8.5.2 J1939Nm\_TxConfirmation**

*Service Name* J1939Nm\_TxConfirmation

)

*Syntax* void J1939Nm\_TxConfirmation (

<span id="page-31-3"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

*Sync/Async* Synchronous

*Service Name* J1939Nm\_RxIndication

*Syntax* void J1939Nm\_RxIndication (

)

<span id="page-31-4"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

See [subsection](#page-14-3) [7.2.1](#page-14-3) for error handling and [section](#page-25-1) [8.1](#page-25-1) for parameter checks.

**[SWS\_J1939Nm\_00037] Definition of callback function J1939Nm\_TxConfirma-**

5

32 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

This is a list of functions provided for other modules.

**[SWS\_J1939Nm\_00036] Definition of callback function J1939Nm\_RxIndication** d

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

J1939

4

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

See [subsection](#page-14-3) [7.2.1](#page-14-3) for error handling and [section](#page-25-1) [8.1](#page-25-1) for parameter checks.

<span id="page-32-2"></span>NetworkHandleType channel, uint32 requestedPgn,

uint8 sourceAddress, uint8 destAddress, uint8 priority

<span id="page-32-1"></span>**[SWS\_J1939Nm\_00043] Definition of callback function J1939Nm\_RequestIndica-**

const J1939Rm\_ExtIdInfoType\* extIdInfo,

<span id="page-32-6"></span>requestedPgn PGN of the requested PG. extIdInfo Extended identifier bytes.

<span id="page-32-4"></span>priority Priority of the Request PG.

33 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

<span id="page-32-5"></span>node Node by which the request was received. channel Channel on which the request was received.

<span id="page-32-7"></span><span id="page-32-3"></span>sourceAddress Address of the node that sent the Request PG. destAddress Address of this node or 0xFF for broadcast.

failure to transmit a PDU.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Nm.h

See [section](#page-19-0) [7.4](#page-19-0) for details.

<span id="page-32-0"></span>**8.5.3 J1939Nm\_RequestIndication**

*Service Name* J1939Nm\_RequestIndication

)

*Service ID [hex]* 0x47

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_J1939\\_00035\)](#page-13-3)*

See [section](#page-21-0) [7.6](#page-21-0) for details.

*Available via* J1939Nm.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void J1939Nm\_RequestIndication ( uint8 node,

*Description* Indicates reception of a Request or Request2 PG.

c*()*

**tion** d

the PDU failed.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

J1939

<span id="page-33-3"></span>**[SWS\_J1939Nm\_00067]** dThe [J1939 Network Management](#page-7-2) module shall ignore the call to [J1939Nm\\_RequestIndication](#page-32-2) when the [sourceAddress](#page-32-3) or the [pri](#page-32-4)[ority](#page-32-4) are not in the valid range, or when [node](#page-32-5) is not one of the configured [node](#page-7-9) IDs (see [J1939NmNodeId](#page-51-1)), or when [requestedPgn](#page-32-6) is not the [PGN](#page-7-11) of [AC](#page-7-4), or when [destAddress](#page-32-7) is not 0xFF or the address of the reported [node](#page-7-9). If development error detection is enabled via [J1939NmDevErrorDetect](#page-44-0), the [J1939 Network Man](#page-7-2)[agement](#page-7-2) module shall report the corresponding development error: [J1939NM\\_E\\_IN-](#page-23-6)[VALID\\_NODE](#page-23-6) for [node](#page-32-5), [J1939NM\\_E\\_INVALID\\_PGN](#page-22-9) for [requestedPgn](#page-32-6), [J1939NM\\_-](#page-23-7) [E\\_INVALID\\_ADDRESS](#page-23-7) for [sourceAddress](#page-32-3) or [destAddress](#page-32-7), and [J1939NM\\_E\\_IN-](#page-23-8)

See [subsection](#page-14-3) [7.2.1](#page-14-3) for further error handling and [section](#page-25-1) [8.1](#page-25-1) for further parameter

This function is directly called by the [Basic Software Scheduler](#page-7-36) ([SchM](#page-7-37), see [\[19,](#page-9-2)

**[SWS\_J1939Nm\_00038] Definition of scheduled function J1939Nm\_MainFunc-**

*Description* Main function of the J1939 Network Management module. Used for scheduling purposes and

<span id="page-33-4"></span>**[SWS\_J1939Nm\_00039]** dThe frequency of invocations of [J1939Nm\\_MainFunction](#page-33-5) is determined by the configuration parameter [J1939NmMainFunctionPeriod](#page-44-3).c

34 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

[VALID\\_PRIO](#page-23-8) for [priority](#page-32-4).c*[\(SRS\\_BSW\\_00386\)](#page-12-5)*

<span id="page-33-0"></span>**8.6 Scheduled Functions**

<span id="page-33-1"></span>**8.6.1 J1939Nm\_MainFunction**

*Service ID [hex]* 0x04

*[\(SRS\\_BSW\\_00478\)](#page-12-6)*

*Service Name* J1939Nm\_MainFunction

*Available via* SchM\_J1939Nm.h

<span id="page-33-2"></span>**8.7 Expected Interfaces**

*Syntax* void J1939Nm\_MainFunction ( void )

<span id="page-33-5"></span>timeout supervision.

In this section all interfaces required from other modules are listed.

checks.

SWS RTE]).

**tion** d

c*()*

J1939

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

BswM\_J1939Nm.h Notification of current J1939Nm state after state changes.

entered Bus-Sleep Mode.

entered Network Mode.

<Bus>Nm has changed.

This subsection defines all interfaces that are required to fulfill the core functionality of

**[SWS\_J1939Nm\_00040] Definition of mandatory interfaces in module J1939Nm** d

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

Nm\_BusSleepMode Nm.h Notification that the network management has

Nm\_NetworkMode Nm.h Notification that the network management has

This subsection defines all interfaces that are required to fulfill an optional functionality

**[SWS\_J1939Nm\_00041] Definition of optional interfaces in module J1939Nm** d

In this subsection, all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The name of this kind of

35 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

Det\_ReportError Det.h Service to report development errors.

Nm\_StateChangeNotification Nm.h Notification that the state of the lower layer

*API Function Header File Description*

*API Function Header File Description*

interfaces is not fixed because they are configurable.

CanIf\_Transmit CanIf.h Requests transmission of a PDU.

<span id="page-34-0"></span>**8.7.1 Mandatory Interfaces**

BswM\_J1939Nm\_StateChange

<span id="page-34-1"></span>**8.7.2 Optional Interfaces**

<span id="page-34-2"></span>**8.7.3 Configurable Interfaces**

of the module.

the module.

Notification

c*()*

c*()*

J1939

<span id="page-35-0"></span>**8.7.3.1 <User\_AddressClaimedIndication>**

*Service Name* < User\_AddressClaimedIndication >

)

*Syntax* void < User\_AddressClaimedIndication > (

*Description* Provides the content of received AddressClaimed (AC) PGs.

<span id="page-35-2"></span>NetworkHandleType channel, uint8 sourceAddress, const uint8\* name

**ClaimedIndication >** d

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None *Return value* None

See [section](#page-20-0) [7.5](#page-20-0) for details.

*Available via* J1939Nm\_Externals.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-35-3"></span>**[SWS\_J1939Nm\_00028] Definition of configurable interface < User\_Address**

channel Channel on which the AC was received.

<span id="page-35-1"></span>**[SWS\_J1939Nm\_00059]** dThe <[User\\_AddressClaimedIndication](#page-35-2)> function shall only be available if [J1939NmUserCallout](#page-44-1) is configured.c*[\(SRS\\_BSW\\_00171\)](#page-12-8)*

36 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

sourceAddress Address of the node that sent the AC or NULL address (0xFE).

name Pointer to the byte array containing the 64bit NAME.

J1939

The following sequence diagrams shall give an impression of the way the [J1939 Net](#page-7-2)[work Management](#page-7-2) module shall behave and interoperate with other [BSW](#page-7-13) modules.

The following diagram shows the interaction with [CanIf](#page-7-21) when an [AddressClaimed](#page-7-3)

CanIf\_Transmit()

J1939Nm\_TxConfirmation()

CanIf\_Transmit()

J1939Nm\_TxConfirmation()

**Figure 9.1: Transmission of AddressClaimed PG**

The following diagram shows the interaction with [CanIf](#page-7-21) when an [AddressClaimed](#page-7-3)

37 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

They are not complete and not binding for the implementation.

<span id="page-36-1"></span>**9.1 Transmission of AddressClaimed**

<span id="page-36-0"></span>**9 Sequence Diagrams**

«module» J1939Nm

opt AddressClaimed Pending

<span id="page-36-2"></span>**9.2 Reception of AddressClaimed**

[true]

is received.

opt Tx Pdu State [idle]

is transmitted.

J1939

AUTOSAR CP R23-11

«module» CanIf

«module» CanIf

> -- -

«module» CanIf

> --

 

- 

--

«module» J1939Nm

ref

ref

[higher]

[lower]

alt Priority of Received AddressClaimed

<span id="page-37-0"></span>**9.3 Request for AddressClaimed**

J1939Nm\_RequestIndication()

J1939Nm\_RequestIndication()

for [AddressClaimed](#page-7-3) is handled.

«module» J1939Rm

[Claiming || NormalOperation]

alt NM State

[AcLost]

J1939Nm AC Transmission

J1939Nm\_RxIndication()

J1939Nm AC Transmission

J1939Nm\_RxIndication()

**Figure 9.2: Reception of AddressClaimed PG**

The following diagram shows the interaction with [J1939Rm](#page-7-22) and [CanIf](#page-7-21) when a request

«module» J1939Nm

ref

ref

**Figure 9.3: Request for the AddressClaimed PG**

38 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939Nm AC Transmission

J1939Nm AC Transmission

J1939

<span id="page-38-0"></span>**10 Configuration Specification**

[Network Management](#page-7-2) module.

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the section 10.1 "Introduction to configuration specification" in [\[2,](#page-8-3) SWS BSW General]. For details about published information of the [J1939 Network Management](#page-7-2) module, refer to the section 10.3 "Published Information" in [\[2,](#page-8-3) SWS BSW General].

Section [10.1](#page-39-0) specifies the structure (containers) and the parameters of the [J1939](#page-7-2)

Section [10.2](#page-61-0) gives hints on how to configure the [NM Interface](#page-7-23) to support [J1939Nm](#page-7-8).

39 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-39-0"></span>**10.1 Containers and Configuration Parameters**

J1939NmGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

J1939NmConfigSet: EcucParamConfContainerDef

+container

+container

[7](#page-14-0) and [8.](#page-25-0)

[J1939Nm](#page-7-8):

J1939Nm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

The following subsections summarize all configuration parameters of the [J1939 Net](#page-7-2)[work Management](#page-7-2). The detailed meaning of the parameters is described in chapters

Some of these containers and parameters are derived from classes and attributes of the [\[20,](#page-9-3) TPS System Template], which also contains the rules for these derivations.

The following pictures show an overview of the configuration parameters available for

J1939NmDevErrorDetect: EcucBooleanParamDef defaultValue = false

> max = INF min = 0 defaultValue = 0.01

min = 0 max = INF defaultValue = 0.02 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

J1939NmMainFunctionPeriod: EcucFloatParamDef

J1939NmBusOffDelayTickPeriod: EcucFloatParamDef

J1939NmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer +destination

J1939NmGatewaySupport: EcucBooleanParamDef

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmSharedAddressSpace: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939NmExternalNode: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

**Figure 10.1: Configuration container J1939Nm**

40 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

+subContainer

+subContainer

J1939NmVersionInfoApi: EcucBooleanParamDef defaultValue = false

J1939

AUTOSAR CP R23-11

J1939NmUserCallout: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

J1939NmSharedChannelRef: EcucReferenceDef lowerMultiplicity = 2 upperMultiplicity = \*

+reference

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

> J1939NmTxPduId: EcucIntegerParamDef

J1939NmTxPduRef: EcucReferenceDef

J1939NmRxPduRef: EcucReferenceDef

> min = 0 max = 65535 withAuto = true

+destination

+destination

+reference

+reference

symbolicNameValue = true J1939NmChannelUsesAddressArbitration:

+parameter

+reference

+parameter

+reference

+destination

J1939NmRxPduId: EcucIntegerParamDef

> DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

J1939NM\_E\_ADDRESS\_LOST: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939NmNodeRef: EcucReferenceDef

+destination

+destination

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 65535 withAuto = true symbolicNameValue = true

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939NmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

J1939NmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939NmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> EcucBooleanParamDef defaultValue = True lowerMultiplicity = 1 upperMultiplicity = 1

J1939NmNodeSpecificDemEventParameterRefs: EcucParamConfContainerDef

J1939NmChannelUsesDynamicAddressing: EcucBooleanParamDef

**Figure 10.2: Configuration container J1939NmChannel**

41 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+parameter

+subContainer

+subContainer

+reference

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

J1939NM\_AAC: EcucEnumerationLiteralDef

J1939NmNodeNameIndustryGroup: EcucIntegerParamDef

min = 0

min = 0 max = 255 withAuto = true symbolicNameValue = true

+destination

+parameter

min = 0

min = 0 max = 31

min = 0

+literal

+literal

+literal

+literal

+literal

max = 127 J1939NmNodeNameVehicleSystemInstance:

+parameter

+parameter

+parameter

max = 7 J1939NmNodeNameManufacturerCode:

+parameter

+parameter

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> J1939NmNodePreferredAddress: EcucIntegerParamDef

J1939NmNodeChannelRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmNodeStartUpDelay: EcucBooleanParamDef defaultValue = True

EcucIntegerParamDef

EcucIntegerParamDef

J1939NmNodeNameECUInstance: EcucIntegerParamDef

EcucIntegerParamDef

J1939NmAddressConfigurationCapability: EcucEnumerationParamDef defaultValue = J1939NM\_NCA lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: Configuration container J1939NmNode**

42 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

max = 7 J1939NmNodeNameVehicleSystem:

max = 15 J1939NmNodeNameFunction:

max = 2047 J1939NmNodeNameIdentityNumber:

min = 0 max = 253

min = 0

min = 0 max = 255

min = 0

min = 0 max = 2097151

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

J1939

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

43 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

max = 255 J1939NmExternalNodeNameFunctionInstance:

+parameter

+parameter

+parameter

+parameter

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 7

+parameter

+parameter

+parameter

min = 0 max = 31

min = 0 max = 7

> min = 0 max = 127

+parameter

+parameter

+parameter

+reference

+reference

min = 0 max = 15

J1939NmExternalNode: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939

AUTOSAR CP R23-11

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

> min = 0 max = 253

+destination

+parameter

<span id="page-43-4"></span><span id="page-43-3"></span>containers of the AUTOSAR J1939Nm module.

<span id="page-43-2"></span>This parameter must be synchronized with the main function period of the CAN State

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-43-0"></span>**10.1.1 J1939Nm**

**Included Containers**

<span id="page-43-1"></span>**10.1.2 J1939NmGeneral**

**Configuration Parameters**

**SWS Item [ECUC\_J1939Nm\_00028]**

**SWS Item [ECUC\_J1939Nm\_00001]**

**SWS Item [ECUC\_J1939Nm\_00034] Parameter Name** J1939NmBusOffDelayTickPeriod

**Container Name** J1939NmGeneral **Parent Container** [J1939Nm](#page-43-4)

**Parent Container** [J1939NmGeneral](#page-43-3)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.02 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the J1939 Network Management module.

**Description** Contains the general configuration parameters of the module.

Manager.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[J1939NmConfigSet](#page-45-1) 1 This container contains the configuration parameters and sub

[J1939NmGeneral](#page-43-3) 1 Contains the general configuration parameters of the module.

**Description** Duration of ticks that are used to time BusOff delays after conflicting address claims.

**Post-build time** –

**Post-build time** –

44 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Module Name** J1939Nm

**Post-Build Variant Support** true

J1939

**SWS Item [ECUC\_J1939Nm\_00003] Parameter Name** J1939NmDevErrorDetect **Parent Container** [J1939NmGeneral](#page-43-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Nm\_00036] Parameter Name** J1939NmGatewaySupport

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [J1939NmGeneral](#page-43-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Nm\_00004] Parameter Name** J1939NmMainFunctionPeriod

**Description** Call cycle in seconds of J1939Nm\_MainFunction.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.01 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Nm\_00032] Parameter Name** J1939NmUserCallout **Parent Container** [J1939NmGeneral](#page-43-3)

**Scope / Dependency** scope: local

**Parent Container** [J1939NmGeneral](#page-43-3)

**Type** EcucFloatParamDef

**Value Configuration Class**

**Description** Switches the development error detection and notification on or off.

<span id="page-44-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

<span id="page-44-2"></span>**Post-build time** –

**Description** Enables/disables support for claiming the addresses of routed messages.

**Link time** –

<span id="page-44-3"></span>**Post-build time** –

**Post-build time** –

the name of the callout function.

**Description** Pre-processor switch for enabling the <User\_AddressClaimedIndication> and defining

<span id="page-44-1"></span>5

45 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

J1939

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This container contains the configuration parameters and sub containers of the

[J1939NmExternalNode](#page-56-1) 0..\* Logical node implemented in another ECU. Configures potential

5

46 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

each of these channels.

communication partners. If this container is connected to more than one channel, the external ECU is linked to the local ECU by

<span id="page-45-1"></span>AUTOSAR J1939Nm module.

[J1939NmChannel](#page-46-3) 1..\* Physical CAN channel handled by J1939Nm.

**Container Name Multiplicity Scope / Dependency**

**Description** Pre-processor switch for enabling version info API support.

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-45-0"></span>**10.1.3 J1939NmConfigSet**

**Parent Container** [J1939Nm](#page-43-4)

**SWS Item [ECUC\_J1939Nm\_00002] Parameter Name** J1939NmVersionInfoApi **Parent Container** [J1939NmGeneral](#page-43-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Nm\_00027] Container Name** J1939NmConfigSet

**Value Configuration Class**

**Type** EcucFunctionNameDef

J1939

<span id="page-46-2"></span>Address claims will be routed between these channels.

4

[J1939NmNode](#page-51-2) 1..\* Logical node representing one function handled by J1939Nm. [J1939NmSharedAddressSpace](#page-46-2) 0..\* Set of J1939NmChannels that share a common address space.

**Description** Set of J1939NmChannels that share a common address space. Address claims will be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-46-3"></span>5

47 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

routed between these channels.

**Description** Reference to a channel that belongs to the shared address space.

**Container Name Multiplicity Scope / Dependency**

<span id="page-46-0"></span>**10.1.4 J1939NmSharedAddressSpace**

**Parent Container** [J1939NmConfigSet](#page-45-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 2..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Nm\_00005]**

**Container Name** J1939NmChannel **Parent Container** [J1939NmConfigSet](#page-45-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-46-1"></span>**10.1.5 J1939NmChannel**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_J1939Nm\_00037] Container Name** J1939NmSharedAddressSpace

**SWS Item [ECUC\_J1939Nm\_00038] Parameter Name** J1939NmSharedChannelRef **Parent Container** [J1939NmSharedAddressSpace](#page-46-2)

**Type** Reference to [J1939NmChannel](#page-46-3)

**Included Containers**

J1939

<span id="page-47-0"></span>4

**Description** Defines whether the nodes attached to this channel use an initial address claim, and

**Description** Defines whether fully dynamic address resolution according to SAE J1939-81 shall be

their addresses dynamically in case of an address conflict.

AddressConfigurationCapability shall not be set to J1939NM\_AAC.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

48 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

supported on this channel.

to other address claims.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

whether they react to contending address claims of other nodes.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

True: The initial address claim is sent, and the node reacts to address claims of other nodes. False: The node only sends an address claim upon request, and does not react

• True: The dynamically allocated addresses on the bus are matched at runtime to the configured addresses (see J1939NmNode.J1939NmNodePreferredAddress and J1939NmExternalNode.J1939NmExternalNodePreferredAddress). J1939NmNodes with J1939NmAddressConfigurationCapability set to J1939NM\_AAC will change

• False: The addresses on the bus resemble the configured addresses. J1939Nm

**Description** Physical CAN channel handled by J1939Nm.

**Parameter Name** J1939NmChannelUsesAddressArbitration

**SWS Item [ECUC\_J1939Nm\_00035]**

**Parent Container** [J1939NmChannel](#page-46-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Nm\_00054]**

**Parent Container** [J1939NmChannel](#page-46-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Nm\_00008]**

**Parent Container** [J1939NmChannel](#page-46-3)

**Parameter Name** J1939NmComMNetworkHandleRef

**Parameter Name** J1939NmChannelUsesDynamicAddressing

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

J1939

VARIANT-POST-BUILD

related to one J1939NmNode which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEvent Parameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

AddressClaimed PG. This PDU consumes a meta data item of

AddressClaimed PG. This PDU produces a meta data item of

4 **Description** Reference to the channel defined by the ComMChannel providing access to the unique

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

0..\* Container for the references to DemEventParameter elements

vendor-specific error references.

type CAN\_ID\_32.

<span id="page-48-1"></span>type CAN\_ID\_32.

channel index ComMChannelId.

**Post-build time** –

[J1939NmRxPdu](#page-49-1) 1 Contains the configuration of the PDU used to receive the

[J1939NmTxPdu](#page-48-1) 1 Contains the configuration of the PDU used to transmit the

**Description** Contains the configuration of the PDU used to transmit the AddressClaimed PG. This PDU produces a meta data item of type CAN\_ID\_32.

**Pre-compile time** X All Variants

**Type** Symbolic name reference to ComMChannel

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

[ParameterRefs](#page-50-1)

[J1939NmNodeSpecificDemEvent](#page-50-1)

<span id="page-48-0"></span>**10.1.6 J1939NmTxPdu**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**SWS Item [ECUC\_J1939Nm\_00009]**

**SWS Item [ECUC\_J1939Nm\_00011]**

**Description** The PDU identifier used for TxConfirmation from CanIf.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

49 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Parameter Name** J1939NmTxPduId **Parent Container** [J1939NmTxPdu](#page-48-1)

**Container Name** J1939NmTxPdu **Parent Container** [J1939NmChannel](#page-46-3)

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

J1939

VARIANT-POST-BUILD

4

<span id="page-49-1"></span>**Post-build time** –

**Description** Contains the configuration of the PDU used to receive the AddressClaimed PG. This PDU consumes a meta data item of type CAN\_ID\_32.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

withAuto = true

**Description** Reference to the Pdu object representing the PDU.

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-49-0"></span>**10.1.7 J1939NmRxPdu**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Nm\_00013] Parameter Name** J1939NmRxPduRef **Parent Container** [J1939NmRxPdu](#page-49-1)

**Post-Build Variant Value** false

**SWS Item [ECUC\_J1939Nm\_00012] Parameter Name** J1939NmTxPduRef **Parent Container** [J1939NmTxPdu](#page-48-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Nm\_00010]**

**SWS Item [ECUC\_J1939Nm\_00014]**

**Description** The PDU identifier used for RxIndication from CanIf.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

50 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Parameter Name** J1939NmRxPduId **Parent Container** [J1939NmRxPdu](#page-49-1)

**Container Name** J1939NmRxPdu **Parent Container** [J1939NmChannel](#page-46-3) J1939

<span id="page-50-1"></span>VARIANT-POST-BUILD

4

**Post-build time** –

**Description** Container for the references to DemEventParameter elements related to one J1939Nm

**Description** Reference to the DemEventParameter which shall be issued when the ECU failed to

**Link time** –

**Post-build time** –

5

51 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

Node which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEvent Parameter's DemEventId symbolic value. The standardized errors are provided in this

container and can be extended by vendor-specific error references.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Reference to the Pdu object representing the PDU.

<span id="page-50-0"></span>**10.1.8 J1939NmNodeSpecificDemEventParameterRefs**

**Container Name** J1939NmNodeSpecificDemEventParameterRefs

**Parent Container** [J1939NmNodeSpecificDemEventParameterRefs](#page-50-1)

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [J1939NmNodeSpecificDemEventParameterRefs](#page-50-1)

claim one of its addresses.

**SWS Item [ECUC\_J1939Nm\_00006]**

**SWS Item [ECUC\_J1939Nm\_00007] Parameter Name** J1939NM\_E\_ADDRESS\_LOST

**Parent Container** [J1939NmChannel](#page-46-3)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Nm\_00053] Parameter Name** J1939NmNodeRef

**Description** Reference to J1939NmNode.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Type** Reference to Pdu

**Scope / Dependency** scope: local

J1939

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-51-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-51-3"></span>J1939NM\_AAC Arbitrary Address Capable CA. J1939NM\_CCA Command Configurable Address CA. J1939NM\_NCA Non-Configurable Address CA. J1939NM\_SCA Self-Configurable Address CA.

J1939NM\_SVCA Service Configurable Address CA.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-51-1"></span>5

52 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Description** Defines the Address Configuration Capability of the J1939NmNode (corresponding to an SAE J1939 Controller Application, CA).

**Type** Reference to [J1939NmNode](#page-51-2)

**SWS Item [ECUC\_J1939Nm\_00015]**

**SWS Item [ECUC\_J1939Nm\_00055]**

**Type** EcucEnumerationParamDef

**Parent Container** [J1939NmNode](#page-51-2)

**Default value** [J1939NM\\_NCA](#page-51-3)

**Scope / Dependency** scope: local

**Parameter Name** J1939NmNodeId **Parent Container** [J1939NmNode](#page-51-2)

**SWS Item [ECUC\_J1939Nm\_00030]**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Value Configuration Class**

**Multiplicity** 0..1

**Parameter Name** J1939NmAddressConfigurationCapability

**Description** Logical node representing one function handled by J1939Nm.

**Container Name** J1939NmNode **Parent Container** [J1939NmConfigSet](#page-45-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Range**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

<span id="page-51-0"></span>**10.1.9 J1939NmNode**

J1939

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

53 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-52-0"></span>withAuto = true

**Description** Arbitrary Address Capable field of the NAME of this node.

**Parameter Name** J1939NmNodeNameArbitraryAddressCapable

**Description** Unique identifier of this node.

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [J1939NmNode](#page-51-2)

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-51-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-51-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 255 **Default value** –

**SWS Item [ECUC\_J1939Nm\_00022] Parameter Name** J1939NmNodeNameFunction

**Description** Function field of the NAME of this node.

**Value Configuration Class**

**SWS Item [ECUC\_J1939Nm\_00018]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Nm\_00024] Parameter Name** J1939NmNodeNameECUInstance

**Description** ECU Instance field of the NAME of this node.

J1939

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

54 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-51-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-51-2)

**Range** 0 .. 2097151

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-51-2)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_J1939Nm\_00019]**

**Parameter Name** J1939NmNodeNameIndustryGroup

**Description** Industry Group field of the NAME of this node.

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_J1939Nm\_00026]**

**Parameter Name** J1939NmNodeNameIdentityNumber

**Description** Identity Number field of the NAME of this node.

**SWS Item [ECUC\_J1939Nm\_00023]**

**Parameter Name** J1939NmNodeNameFunctionInstance

**Description** Function Instance field of the NAME of this node.

**Value Configuration Class**

J1939

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-54-0"></span>5

55 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**SWS Item [ECUC\_J1939Nm\_00025]**

**Parent Container** [J1939NmNode](#page-51-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 2047 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-51-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 127 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-51-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-51-2)

**Multiplicity** 1

**SWS Item [ECUC\_J1939Nm\_00016] Parameter Name** J1939NmNodePreferredAddress

**SWS Item [ECUC\_J1939Nm\_00020]**

**Parameter Name** J1939NmNodeNameVehicleSystemInstance

**Description** Vehicle System Instance field of the NAME of this node.

**Description** Source address of this node used for address claiming.

**SWS Item [ECUC\_J1939Nm\_00021]**

**Parameter Name** J1939NmNodeNameVehicleSystem

**Description** Vehicle System field of the NAME of this node.

**Parameter Name** J1939NmNodeNameManufacturerCode

**Description** Manufacturer Code field of the NAME of this node.

J1939

4

**Description** If enabled, the node will start communication after a delay of 250ms after transmission

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

CAs with desired source addresses in the ranges 0..127 or 248..253.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

56 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

<span id="page-55-0"></span>of the initial AddressClaimed, depending on the configured J1939NmNodePreferred Address. If disabled, the node will start communication immediately at network start-up. Please note: According to J1939/81, the 250ms delay is not required for single address

**Type** EcucIntegerParamDef

**Range** 0 .. 253 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [J1939NmNode](#page-51-2)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-51-2)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

**SWS Item [ECUC\_J1939Nm\_00017] Parameter Name** J1939NmNodeStartUpDelay

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Nm\_00029] Parameter Name** J1939NmNodeChannelRef

**Type** Reference to [J1939NmChannel](#page-46-3)

**Description** Reference to the channels this node has access to.

**Value Configuration Class**

J1939

<span id="page-56-1"></span>partners. If this container is connected to more than one channel, the external ECU is

<span id="page-56-0"></span>**10.1.10 J1939NmExternalNode**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Nm\_00041]**

**Parent Container** [J1939NmExternalNode](#page-56-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Nm\_00042]**

**Parent Container** [J1939NmExternalNode](#page-56-1)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmExternalNodeNameECUInstance

**Description** ECU Instance field of the NAME of this external node.

**Configuration Parameters**

**SWS Item [ECUC\_J1939Nm\_00039] Container Name** J1939NmExternalNode **Parent Container** [J1939NmConfigSet](#page-45-1)

**SWS Item [ECUC\_J1939Nm\_00040] Parameter Name** J1939NmExternalNodeId **Parent Container** [J1939NmExternalNode](#page-56-1)

**Description** Unique identifier of this external node.

**Description** Logical node implemented in another ECU. Configures potential communication

**Link time** –

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

withAuto = true

**Parameter Name** J1939NmExternalNodeNameArbitraryAddressCapable

**Description** Arbitrary Address Capable field of the NAME of this external node.

linked to the local ECU by each of these channels.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

57 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**SWS Item [ECUC\_J1939Nm\_00045]**

**Parent Container** [J1939NmExternalNode](#page-56-1)

**Type** EcucIntegerParamDef

**Range** 0 .. 2097151

**Parameter Name** J1939NmExternalNodeNameIdentityNumber

**Description** Identity Number field of the NAME of this external node.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

58 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**SWS Item [ECUC\_J1939Nm\_00044]**

**Parent Container** [J1939NmExternalNode](#page-56-1)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_J1939Nm\_00043]**

**Parent Container** [J1939NmExternalNode](#page-56-1)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmExternalNodeNameFunction

**Description** Function field of the NAME of this external node.

**Parameter Name** J1939NmExternalNodeNameFunctionInstance

**Description** Function Instance field of the NAME of this external node.

**Value Configuration Class**

J1939

4

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 2047 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 127 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Nm\_00048]**

**Parent Container** [J1939NmExternalNode](#page-56-1)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmExternalNodeNameVehicleSystem

**Description** Vehicle System field of the NAME of this external node.

**SWS Item [ECUC\_J1939Nm\_00047]**

**Parent Container** [J1939NmExternalNode](#page-56-1)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmExternalNodeNameManufacturerCode

**Description** Manufacturer Code field of the NAME of this external node.

**SWS Item [ECUC\_J1939Nm\_00046]**

**Parent Container** [J1939NmExternalNode](#page-56-1)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmExternalNodeNameIndustryGroup

**Description** Industry Group field of the NAME of this external node.

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

59 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

**SWS Item [ECUC\_J1939Nm\_00050]**

**Parent Container** [J1939NmExternalNode](#page-56-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 253 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Nm\_00052]**

**Parent Container** [J1939NmExternalNode](#page-56-1)

**Parameter Name** J1939NmExternalNodeGatewayedChannelRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_J1939Nm\_00051]**

**Parent Container** [J1939NmExternalNode](#page-56-1)

**Parameter Name** J1939NmExternalNodeChannelRef

**Type** Reference to [J1939NmChannel](#page-46-3)

**SWS Item [ECUC\_J1939Nm\_00049]**

**Parent Container** [J1939NmExternalNode](#page-56-1)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmExternalNodePreferredAddress

**Description** Source address of this external node.

**Parameter Name** J1939NmExternalNodeNameVehicleSystemInstance

**Description** Vehicle System Instance field of the NAME of this external node.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-59-0"></span>5

60 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

**Description** Reference to the channels of the local ECU this external node has access to.

J1939

4 **Description** Reference to the channels on which messages to/from this external node shall be

61 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

channels.

**Type** Reference to [J1939NmChannel](#page-46-3)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

gatewayed. The address claim from the external node will be replicated on these

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

J1939

<span id="page-61-0"></span>**10.2 Configuration of NM Interface**

ration in the [NM Interface](#page-7-23) to be operational:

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

62 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-62-0"></span>**A History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**According to AUTOSAR Release R23-11**

<span id="page-62-2"></span>**A.1.1 Added Specification Items in R23-11**

<span id="page-62-3"></span>**A.1.2 Changed Specification Items in R23-11**

<span id="page-62-4"></span>**A.1.3 Deleted Specification Items in R23-11**

none

none

none

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-62-1"></span>**A.1 Constraint and Specification Item History of this Document**

63 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-63-0"></span>**B Not Applicable Requirements**

**[SWS\_J1939Nm\_NA]** dThese requirements are not applicable to this specification.c*(SRS\_J1939\_00001, SRS\_J1939\_00002, SRS\_J1939\_00003, SRS\_J1939\_- 00004, SRS\_J1939\_00005, SRS\_J1939\_00006, SRS\_J1939\_00007, SRS\_J1939\_- 00008, SRS\_J1939\_00009, SRS\_J1939\_00010, SRS\_J1939\_00011, SRS\_J1939\_- 00012, SRS\_J1939\_00013, SRS\_J1939\_00014, SRS\_J1939\_00015, SRS\_J1939\_- 00016, SRS\_J1939\_00017, SRS\_J1939\_00018, SRS\_J1939\_00019, SRS\_J1939\_- 00020, SRS\_J1939\_00021, SRS\_J1939\_00022, SRS\_J1939\_00023, SRS\_J1939\_- 00024, SRS\_J1939\_00025, SRS\_J1939\_00026, SRS\_J1939\_00038, SRS\_J1939\_- 00039, SRS\_J1939\_00040, SRS\_J1939\_00041, SRS\_J1939\_00042, SRS\_J1939\_- 00043, SRS\_J1939\_00044, SRS\_J1939\_00045, SRS\_J1939\_00046, SRS\_J1939\_- 00047, SRS\_J1939\_00048, SRS\_J1939\_00050, SRS\_J1939\_NA, SRS\_BSW\_00005, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00168, SRS\_BSW\_00330, SRS\_- BSW\_00343, SRS\_BSW\_00351, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_- BSW\_00399, SRS\_BSW\_00413, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_- BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00425, SRS\_BSW\_00449, SRS\_- BSW\_00453, SRS\_BSW\_00456, SRS\_BSW\_00458, SRS\_BSW\_00473, SRS\_-*

*BSW\_00479, SRS\_BSW\_00490, SRS\_BSW\_00492, SRS\_BSW\_00494)*

64 of 64 Document ID 612: AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

J1939