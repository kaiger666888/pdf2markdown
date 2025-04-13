Management for SAE J1939

• Converted to LATEX

• No content changes

generated tables

address conflicts

Final to published

• Fixed include hierarchy

• SetEventStatus replaces ReportErrorStatus

container

timeout

1 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

• Fixed generic component names

• Improved structure of error sections • Replaced error descriptions with

• Clarification of AC transmission • Constraint regarding detection of

• Changed Document Status from

• Changed header file structure • Harmonized J1939NM\_E\_UNINIT

• Removed multiple configuration

• Address coordination for gateways • Improved handling of meta data • Reliable TxConfirmation replaces

**Document Title** Specification of Network

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 612

J1939

• Support for networks without

• Fixed state notifications to BswM • Introduction of further error classes

• Enhanced description of extended

J1939NM\_E\_ADDRESS\_LOST • Fixed usage of 'const' in NM APIs • Harmonized with SWS BSW General

• Removed configurable dummy APIs

• Additional development errors for function parameter checks • Removed change documentation

• Introduction of random delays

address claiming

production error

• Fixed state diagram

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration • Initial release

2 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

J1939

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

J1939

[1 Introduction and Functional Overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related Documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to Other Modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional Specification](#page-17-0) 18

[8 API Specification](#page-28-0) 29

4 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

[8.1 API Parameter Checking](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2 Imported Types](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3 Type Definitions](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[7.1 Overview](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2 Module Handling](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1 Initialization](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.2 Timing Related Functionality](#page-18-0) . . . . . . . . . . . . . . . . . . 19 [7.3 Network Management States of the J1939Nm](#page-18-1) . . . . . . . . . . . . . . 19 [7.3.1 ECU Startup](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.2 Address Loss](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.3 ECU Shutdown](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.4 Transmission of AddressClaimed](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [7.5 Reception of AddressClaimed](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6 Request for AddressClaimed](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . 25 [7.7 Address Coordination](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.8 Error Classification](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.8.1 Development Errors](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . 26 [7.8.2 Runtime Errors](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.8.3 Transient Faults](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.8.4 Production Errors](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.8.5 Extended Production Errors](#page-26-3) . . . . . . . . . . . . . . . . . . . 27

[3.1 Input Documents & Related Standards and Norms](#page-7-1) . . . . . . . . . . . 8 [3.2 Related Specifications](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to Car Domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 File Structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 Code File Structure](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.2 Header File Structure](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . 11

[1.1 Network Management According to SAE J1939](#page-5-1) . . . . . . . . . . . . . 6 [1.2 J1939 Network Management BSW Module](#page-5-2) . . . . . . . . . . . . . . . . 6

**Contents**

J1939

[8.3.1 J1939Nm\\_ConfigType](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . 30 [8.4 Function Definitions](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.4.1 J1939Nm\\_Init](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.4.2 J1939Nm\\_DeInit](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.4.3 J1939Nm\\_GetVersionInfo](#page-31-0) . . . . . . . . . . . . . . . . . . . . 32 [8.4.4 J1939Nm\\_NetworkRequest](#page-31-1) . . . . . . . . . . . . . . . . . . . 32 [8.4.5 J1939Nm\\_NetworkRelease](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [8.4.6 J1939Nm\\_GetState](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.4.7 J1939Nm\\_GetBusOffDelay](#page-33-0) . . . . . . . . . . . . . . . . . . . 34 [8.4.8 J1939Nm\\_PassiveStartUp](#page-33-1) . . . . . . . . . . . . . . . . . . . 34 [8.5 Callback Notifications](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.5.1 J1939Nm\\_RxIndication](#page-34-1) . . . . . . . . . . . . . . . . . . . . . 35 [8.5.2 J1939Nm\\_TxConfirmation](#page-34-2) . . . . . . . . . . . . . . . . . . . 35 [8.5.3 J1939Nm\\_RequestIndication](#page-35-0) . . . . . . . . . . . . . . . . . . 36 [8.6 Scheduled Functions](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.6.1 J1939Nm\\_MainFunction](#page-36-1) . . . . . . . . . . . . . . . . . . . . 37 [8.7 Expected Interfaces](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.7.1 Mandatory Interfaces](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . 37 [8.7.2 Optional Interfaces](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.7.3 Configurable Interfaces](#page-37-1) . . . . . . . . . . . . . . . . . . . . . 38 [8.7.3.1 <User\\_AddressClaimedIndication>](#page-38-0) . . . . . . . . . . 39

[9 Sequence Diagrams](#page-39-0) 40

[10 Configuration Specification](#page-41-0) 42

[A Not Applicable Requirements](#page-64-0) 65

5 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

[10.1 Containers and Configuration Parameters](#page-42-0) . . . . . . . . . . . . . . . . 43 [10.1.1 J1939Nm](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.1.2 J1939NmGeneral](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.1.3 J1939NmConfigSet](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . 49 [10.1.4 J1939NmSharedAddressSpace](#page-49-0) . . . . . . . . . . . . . . . . 50 [10.1.5 J1939NmChannel](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.1.6 J1939NmTxPdu](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.1.7 J1939NmRxPdu](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [10.1.8 J1939NmNodeSpecificDemEventParameterRefs](#page-52-1) . . . . . . . 53 [10.1.9 J1939NmNode](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [10.1.10 J1939NmExternalNode](#page-58-0) . . . . . . . . . . . . . . . . . . . . . 59 [10.2 Configuration of NM Interface](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . 64

[9.1 Transmission of AddressClaimed](#page-39-1) . . . . . . . . . . . . . . . . . . . . . 40 [9.2 Reception of AddressClaimed](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . 40 [9.3 Request for AddressClaimed](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . 41

J1939

<span id="page-5-0"></span>**1 Introduction and Functional Overview**

[Basic Software](#page-6-1) module [J1939 Network Management](#page-6-2).

unique address to each ECU.

[Request Manager](#page-6-10)).

<span id="page-5-1"></span>**1.1 Network Management According to SAE J1939**

[address](#page-6-7)). The [AddressClaimed](#page-6-3) [PG](#page-6-6) must also be sent upon request.

<span id="page-5-2"></span>**1.2 J1939 Network Management BSW Module**

does not send any messages during startup or after address loss.

This specification specifies the functionality, API and the configuration of the AUTOSAR

In contrast to other AUTOSAR network management approaches, the task of [J1939](#page-6-2) [network management](#page-6-2) is not to handle sleep and wake-up of ECUs, but to assign a

This is achieved by sending the [AddressClaimed](#page-6-3) ([AC](#page-6-4), 0x0EE00) [parameter](#page-6-5) [group](#page-6-5) ([PG](#page-6-6)) at start-up, which announces the desired address. If another ECU claims the same address, and has higher priority, the ECU has to go silent after sending the [CannotClaimAddress](#page-6-3) [parameter group](#page-6-5) ([AC](#page-6-4) with null address 0xFE as [source](#page-6-7)

The [J1939 Network Management](#page-6-2) module ([J1939Nm](#page-6-8)) handles received and transmitted [AddressClaimed](#page-6-3) ([AC](#page-6-4)) [PGs](#page-6-6). It supports transmission of [AC](#page-6-4) on start-up, after a contending [AC](#page-6-4) received from another [node](#page-6-9), and on request (triggered by the [J1939](#page-6-10)

Besides this, the [J1939 Network Management](#page-6-2) module also ensures that the ECU

6 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

<span id="page-6-3"></span><span id="page-6-1"></span>**Description**

<span id="page-6-33"></span><span id="page-6-31"></span><span id="page-6-25"></span><span id="page-6-20"></span>not defined by AUTOSAR

<span id="page-6-13"></span>0xFE BSW Basic Software (module) BswM Basic Software Mode Manager

<span id="page-6-34"></span>ComM Communication Manager DA Destination Address

<span id="page-6-29"></span><span id="page-6-27"></span><span id="page-6-10"></span><span id="page-6-2"></span>tion errors

<span id="page-6-22"></span><span id="page-6-8"></span>J1939Nm SAE J1939 Network Management J1939Rm SAE J1939 Request Manager NAME The 64 bit NAME of a [Node](#page-6-9)

<span id="page-6-24"></span><span id="page-6-23"></span>Nm Network Management Interface

<span id="page-6-18"></span>RQST J1939 Request [PG](#page-6-6) ([PGN](#page-6-11) = 0x0EA00) RTE AUTOSAR Runtime Environment

<span id="page-6-6"></span><span id="page-6-5"></span>PG Parameter Group

<span id="page-6-12"></span><span id="page-6-7"></span>SA Source Address

<span id="page-6-35"></span>NodeChannel The connection of a [node](#page-6-9) to one channel

<span id="page-6-17"></span><span id="page-6-16"></span>PDUF PDU Format, the middle byte of the 18 bit [PGN](#page-6-11) PDUS PDU Specific, the lower byte of the 18 bit [PGN](#page-6-11)

<span id="page-6-37"></span><span id="page-6-36"></span>SchM Basic Software Schedule Manager, part of the [RTE](#page-6-18)

<span id="page-6-26"></span><span id="page-6-21"></span>CanIf CAN Interface

**Abbreviation / Acronym**

The glossary below includes acronyms and abbreviations relevant to the [SAE J1939](#page-6-2) [Network Management](#page-6-2) module that are not included in the [\[1,](#page-7-2) AUTOSAR Glossary].

<span id="page-6-4"></span>AC J1939 AddressClaimed [PG](#page-6-6) ([PGN](#page-6-11) = 0x0EE00), CannotClaimAddress when [SA](#page-6-12) =

<span id="page-6-32"></span>CDD Complex Driver, any software that interfaces directly with AUTOSAR [BSW](#page-6-13), but is

<span id="page-6-28"></span>DEM Diagnostic Event Manager, stores diagnostic events, including extended produc-

<span id="page-6-30"></span>DET Default Error Tracer, supports development and run-time error reporting

<span id="page-6-15"></span><span id="page-6-14"></span>DP Data Page, the most significant bit (MSB) of the 18 bit [PGN](#page-6-11) EDP Extended Data Page, the second bit (after MSB) of the 18 bit [PGN](#page-6-11)

<span id="page-6-19"></span><span id="page-6-9"></span>Node J1939 node - can be attached to more than one channel

<span id="page-6-11"></span>PGN Parameter Group Number (18 bits, contains [EDP](#page-6-14), [DP](#page-6-15), [PDUF](#page-6-16), [PDUS](#page-6-17))

7 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-7-0"></span>**3 Related Documentation**

AUTOSAR\_TR\_Glossary

[4] Layered Software Architecture

<span id="page-7-6"></span>[5] Specification of CAN Interface

AUTOSAR\_SWS\_CANInterface

<span id="page-7-8"></span>[7] Specification of Network Management

AUTOSAR\_SWS\_NetworkManagement

<span id="page-7-10"></span>[9] Specification of Diagnostic Event Manager AUTOSAR\_SWS\_DiagnosticEventManager

AUTOSAR\_SWS\_DefaultErrorTracer

AUTOSAR\_TPS\_ECUConfiguration

<span id="page-7-14"></span>[13] Specification of Communication Manager AUTOSAR\_SWS\_COMManager

<span id="page-7-15"></span>[14] Requirements on BSW Modules for SAE J1939

<span id="page-7-17"></span>[16] Specification of Communication Stack Types

<span id="page-7-16"></span>[15] General Requirements on Basic Software Modules

AUTOSAR\_SWS\_CommunicationStackTypes

8 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

<span id="page-7-12"></span>[11] Complex Driver design and integration guideline

AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline

<span id="page-7-11"></span>[10] Specification of Default Error Tracer

<span id="page-7-13"></span>[12] Specification of ECU Configuration

AUTOSAR\_SRS\_SAEJ1939

AUTOSAR\_SRS\_BSWGeneral

<span id="page-7-18"></span>[17] Specification of Standard Types

AUTOSAR\_SWS\_StandardTypes

<span id="page-7-9"></span>[8] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager

AUTOSAR\_SWS\_BSWGeneral

<span id="page-7-5"></span><span id="page-7-4"></span>[3] SAE J1939-81 Network Management

<span id="page-7-2"></span>[1] Glossary

<span id="page-7-1"></span>**3.1 Input Documents & Related Standards and Norms**

<span id="page-7-3"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<span id="page-7-7"></span>[6] Specification of a Request Manager for SAE J1939 AUTOSAR\_SWS\_SAEJ1939RequestManager

J1939

<span id="page-8-1"></span>[18] List of Basic Software Modules

<span id="page-8-2"></span>[19] Specification of RTE Software AUTOSAR\_SWS\_RTE

<span id="page-8-0"></span>**3.2 Related Specifications**

<span id="page-8-3"></span>[20] System Template

AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR provides a General Specification on [Basic Software](#page-6-1) modules [\[2,](#page-7-3) SWS

Thus, the specification [\[2,](#page-7-3) SWS BSW General] shall be considered as additional and

9 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

BSW General], which is also valid for [SAE J1939 Network Management](#page-6-2).

required specification for [SAE J1939 Network Management](#page-6-2).

J1939

<span id="page-9-0"></span>**4 Constraints and assumptions**

The [J1939 Network Management](#page-6-2) module does not support all features defined in

• Changing the [NAME](#page-6-19) of a [node](#page-6-9) using the Name Management protocol.

• Detection of address violations by messages other than [AddressClaimed](#page-6-3).

J1939 is developed by the SAE as a standard for heavy-duty on-highway, farming, and

10 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

construction vehicles. It is not applicable to passenger cars or light trucks.

• Changing the address of a [node](#page-6-9) after reception of CommandedAddress or after

<span id="page-9-1"></span>**4.1 Limitations**

[\[3,](#page-7-4) SAE J1939-81], especially:

an address loss.

<span id="page-9-2"></span>**4.2 Applicability to Car Domains**

J1939

<span id="page-10-0"></span>**5 Dependencies to Other Modules**

modules of the [J1939 Network Management](#page-6-2).

ager]).

General].

General].

<span id="page-10-1"></span>**5.1 File Structure**

<span id="page-10-2"></span>**5.1.1 Code File Structure**

<span id="page-10-3"></span>**5.1.2 Header File Structure**

The [\[4,](#page-7-5) EXP Layered Software Architecture] shows an overview of the neighboring

The [J1939 Network Management](#page-6-2) module ([J1939Nm](#page-6-8)) has direct interfaces and/or configuration dependencies towards the [CAN Interface](#page-6-20) ([CanIf](#page-6-21), [\[5,](#page-7-6) SWS CAN Interface]), the [J1939 Request Manager](#page-6-10) ([J1939Rm](#page-6-22), [\[6,](#page-7-7) SWS SAE J1939 Request Manager]), the [Network Management Interface](#page-6-23) ([Nm](#page-6-24), [\[7,](#page-7-8) SWS Network Management]), the [Basic Software Mode Manager](#page-6-25) ([BswM](#page-6-26), see [\[8,](#page-7-9) SWS Basic Software Mode Manager]), the [Diagnostic Event Manager](#page-6-27) ([DEM](#page-6-28), [\[9,](#page-7-10) SWS Diagnostic Event Manager]), and the [Default Error Tracer](#page-6-29) ([DET](#page-6-30), [\[10,](#page-7-11) SWS Default Error Tracer]), and also to [Complex Drivers](#page-6-31) ([CDD](#page-6-32), see [\[11,](#page-7-12) CDD Design And Integration Guideline] and [\[12,](#page-7-13) TPS ECU Configuration]). Besides these, there are also indirect dependencies towards the [Communication Manager](#page-6-33) ([ComM](#page-6-34), [\[13,](#page-7-14) SWS Communication Man-

The [J1939 Network Management](#page-6-2) module includes header files of the [CAN Inter](#page-6-20)[face](#page-6-20), the [Network Management Interface](#page-6-23), the [J1939 Request Manager](#page-6-10), the

For details, refer to the subsection 5.1.6 "Code file structure" of the [\[2,](#page-7-3) SWS BSW

For details, refer to the subsection 5.1.7 "Header file structure" of the [\[2,](#page-7-3) SWS BSW

11 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

[Diagnostic Event Manager](#page-6-27), and the [Default Error Tracer](#page-6-29).

J1939

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_00059\]](#page-38-1) [\[SWS\\_J1939Nm\\_00060\]](#page-24-2)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_00005\]](#page-17-4)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_00005\]](#page-17-4) [\[SWS\\_J1939Nm\\_00025\]](#page-28-3) [\[SWS\\_J1939Nm\\_00026\]](#page-28-4) [\[SWS\\_J1939Nm\\_00067\]](#page-35-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

The following tables reference the requirements specified in [\[14,](#page-7-15) SRS SAE J1939] (Requirements on BSW Modules for SAE J1939) and [\[15,](#page-7-16) SRS BSW General] and

**Requirement Description Satisfied by**

Layer (MCAL) may not have hard coded horizontal interfaces

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

shall provide a hardware

by a function defined in a common API in the Basis-SW

instead of functions where source code is used and runtime

and configuration of Basic SW modules shall be preferably in

specific methods to map objects

return a module specific types

configuration and conditions for

in a separate segment and shall

12 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

be loaded after the code

<span id="page-11-4"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_J1939Nm\\_00012\]](#page-26-4)

Basic-SW component that is not required in the ECU shall be configurable at pre-compile-time

abstraction layer

<span id="page-11-5"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction

<span id="page-11-6"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software

<span id="page-11-7"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software

<span id="page-11-8"></span>**[SRS\_BSW\_00168]** SW components shall be tested

<span id="page-11-9"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

is critical

<span id="page-11-10"></span>**[SRS\_BSW\_00343]** The unit of time for specification

<span id="page-11-1"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

errors.

<span id="page-11-12"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall

<span id="page-11-13"></span>**[SRS\_BSW\_00377]** A Basic Software Module can

<span id="page-11-2"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-11-14"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located

<span id="page-11-11"></span>**[SRS\_BSW\_00351]** Encapsulation of compiler

physical time unit

Modules shall allow the enabling/disabling of detection and reporting of development

report wake-up reasons

detecting an error

<span id="page-11-3"></span>**[SRS\_BSW\_00171]** Optional functionality of a

<span id="page-11-0"></span>**6 Requirements Tracing**

links to the fulfillment of these.

J1939

[\[SWS\\_J1939Nm\\_00002\]](#page-17-5)

[\[SWS\\_J1939Nm\\_00033\]](#page-31-2)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_00012\]](#page-26-4)

[\[SWS\\_J1939Nm\\_00012\]](#page-26-4)

[\[SWS\\_J1939Nm\\_00012\]](#page-26-4)

[\[SWS\\_J1939Nm\\_00012\]](#page-26-4)

[\[SWS\\_J1939Nm\\_00012\]](#page-26-4)

**Requirement Description Satisfied by**

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

a function to read out the version information of a dedicated module implementation

instances of BSW modules shall

initialized shall be configurable

SW-C shall report error events only after the Dem is fully

configuration parameter is implemented as const it should be placed into a separate c-file

information is done within the

template shall provide means to model the defined trigger conditions of schedulable

Autosar Application Software shall return a Std\_ReturnType

order to harmonize BSW

production errors and extended

detection of production errors the ability to heal from previously detected production errors

production errors with the same

13 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

production error detection

<span id="page-12-0"></span>**[SRS\_BSW\_00406]** A static status variable denoting

<span id="page-12-6"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide

<span id="page-12-7"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

be done

<span id="page-12-8"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-12-9"></span>**[SRS\_BSW\_00417]** Software which is not part of the

operational.

<span id="page-12-11"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

Dem

<span id="page-12-12"></span>**[SRS\_BSW\_00425]** The BSW module description

objects

harmonized

<span id="page-12-15"></span>**[SRS\_BSW\_00456]** A Header file shall be defined in

Modules

production errors

production errors

<span id="page-12-16"></span>**[SRS\_BSW\_00458]** Classification of production errors

<span id="page-12-1"></span>**[SRS\_BSW\_00466]** Classification of extended

<span id="page-12-3"></span>**[SRS\_BSW\_00470]** Execution frequency of

<span id="page-12-5"></span>**[SRS\_BSW\_00472]** Avoid detection of two

<span id="page-12-2"></span>**[SRS\_BSW\_00469]** Fault detection and healing of

<span id="page-12-4"></span>**[SRS\_BSW\_00471]** Do not cause dead-locks on

root cause.

<span id="page-12-13"></span>**[SRS\_BSW\_00449]** BSW Service APIs used by

<span id="page-12-14"></span>**[SRS\_BSW\_00453]** BSW Modules shall be

<span id="page-12-10"></span>**[SRS\_BSW\_00419]** If a pre-compile time

module is called

J1939

[\[SWS\\_J1939Nm\\_00039\]](#page-36-4)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

**Requirement Description Satisfied by**

from external devices

<span id="page-13-16"></span>**[SRS\_BSW\_00479]** Interfaces for handling request

<span id="page-13-18"></span>**[SRS\_BSW\_00492]** Reporting of security events

<span id="page-13-20"></span>**[SRS\_BSW\_00495]** If tracing is enabled, all

<span id="page-13-1"></span>**[SRS\_J1939\_-**

<span id="page-13-2"></span>**[SRS\_J1939\_-**

<span id="page-13-3"></span>**[SRS\_J1939\_-**

<span id="page-13-4"></span>**[SRS\_J1939\_-**

<span id="page-13-5"></span>**[SRS\_J1939\_-**

<span id="page-13-6"></span>**[SRS\_J1939\_-**

<span id="page-13-7"></span>**[SRS\_J1939\_-**

<span id="page-13-8"></span>**[SRS\_J1939\_-**

<span id="page-13-9"></span>**[SRS\_J1939\_-**

<span id="page-13-10"></span>**[SRS\_J1939\_-**

<span id="page-13-11"></span>**[SRS\_J1939\_-**

<span id="page-13-12"></span>**[SRS\_J1939\_-**

<span id="page-13-13"></span>**[SRS\_J1939\_-**

<span id="page-13-14"></span>**[SRS\_J1939\_-**

**00001]**

**00002]**

**00003]**

**00004]**

**00005]**

**00006]**

**00007]**

**00008]**

**00009]**

**00010]**

**00011]**

**00012]**

**00013]**

**00014]**

<span id="page-13-19"></span>**[SRS\_BSW\_00494]** ServiceInterface argument with

during startup

variant BAM

a pointer datatype

entry and exit points.

AUTOSAR Basic Software Modules should allow tracing its

The J1939 Transport Layer module shall be configurable to support only transport protocol

The J1939 Transport Layer module shall identify each N-SDU with a unique identifier

The J1939 Transport Layer module shall identify each N-PDU with a unique identifier

shall be configurable

configured

configurable

be configurable

The N-PDUs used to transport a J1939Tp N-SDUs shall be statically configured

The local addresses of the ECU

The properties of a J1939Tp N-SDU shall be statically

The queue size for transmitted PGs shall be configurable

Requestable PGNs shall be

The upper layers using J1939 Request Manager services shall

The J1939 Transport Layer module shall implement an interface for initialization

The J1939 Transport Layer services shall not be operational before initializing the module

The J1939 Request Manager shall provide an interface for

The J1939 Request Manager shall provide an interface for

The J1939 Request Manager shall forward incoming requests to configured destinations

14 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

module initialization

module shutdown

<span id="page-13-15"></span><span id="page-13-0"></span>**[SRS\_BSW\_00473]** Classification of transient faults [\[SWS\\_J1939Nm\\_NA\]](#page-64-1) **[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_J1939Nm\\_00006\]](#page-18-2)

<span id="page-13-17"></span>**[SRS\_BSW\_00490]** List possible security events [\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

J1939

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_00002\]](#page-17-5) [\[SWS\\_J1939Nm\\_00007\]](#page-19-1) [\[SWS\\_J1939Nm\\_00031\]](#page-29-4)

[\[SWS\\_J1939Nm\\_00003\]](#page-17-6) [\[SWS\\_J1939Nm\\_00032\]](#page-30-1)

[\[SWS\\_J1939Nm\\_00012\]](#page-26-4)

**Requirement Description Satisfied by**

The J1939 Request Manager shall forward incoming acknowledgements to configured destinations

The J1939 Request Manager shall provide an interface for transmission of request

The J1939 Request Manager shall provide an interface for

acknowledgement messages

The J1939 Transport Layer module shall support the transport protocol variant BAM

The J1939 Transport Layer module shall be compliant with the CAN Interface module

The J1939 Transport Layer module shall handle unexpected PDUs according to the SAE

Unused Bytes in N-PDUs shall

The J1939 Transport Layer module shall be able to manage connections via BAM and CMDT

The J1939 Request Manager

shall support timeout supervision for outgoing

The J1939 Network Management module shall provide an interface for module

The J1939 Network Management module shall provide an interface for module

The J1939 Network Management module shall report a failed address claim to the Diagnostic Event Manager

15 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

notifications

be supervised

be padded

in parallel

requests

initialization

shutdown

J1939 specification

The AUTOSAR J1939 Transport Layer module shall support concurrent connections

The AUTOSAR J1939 Transport Layer module shall support the transport protocol variant CMDT

The timeout values of the J1939 transport protocol variants shall

messages

transmission of

<span id="page-14-3"></span>**[SRS\_J1939\_-**

<span id="page-14-4"></span>**[SRS\_J1939\_-**

<span id="page-14-5"></span>**[SRS\_J1939\_-**

<span id="page-14-6"></span>**[SRS\_J1939\_-**

<span id="page-14-7"></span>**[SRS\_J1939\_-**

<span id="page-14-8"></span>**[SRS\_J1939\_-**

<span id="page-14-9"></span>**[SRS\_J1939\_-**

<span id="page-14-10"></span>**[SRS\_J1939\_-**

<span id="page-14-11"></span>**[SRS\_J1939\_-**

<span id="page-14-12"></span>**[SRS\_J1939\_-**

<span id="page-14-13"></span>**[SRS\_J1939\_-**

<span id="page-14-14"></span>**[SRS\_J1939\_-**

<span id="page-14-0"></span>**[SRS\_J1939\_-**

<span id="page-14-1"></span>**[SRS\_J1939\_-**

<span id="page-14-2"></span>**[SRS\_J1939\_-**

**00015]**

**00016]**

**00017]**

**00018]**

**00019]**

**00020]**

**00021]**

**00022]**

**00023]**

**00024]**

**00025]**

**00026]**

**00030]**

**00031]**

**00032]**

J1939

[\[SWS\\_J1939Nm\\_00009\]](#page-19-2) [\[SWS\\_J1939Nm\\_00016\]](#page-22-1) [\[SWS\\_J1939Nm\\_00017\]](#page-22-2) [\[SWS\\_J1939Nm\\_00019\]](#page-22-3) [\[SWS\\_J1939Nm\\_00062\]](#page-22-4) [\[SWS\\_J1939Nm\\_00073\]](#page-22-5)

[\[SWS\\_J1939Nm\\_00014\]](#page-21-2) [\[SWS\\_J1939Nm\\_00016\]](#page-22-1) [\[SWS\\_J1939Nm\\_00017\]](#page-22-2) [\[SWS\\_J1939Nm\\_00018\]](#page-22-6) [\[SWS\\_J1939Nm\\_00019\]](#page-22-3) [\[SWS\\_J1939Nm\\_00020\]](#page-23-1) [\[SWS\\_J1939Nm\\_00021\]](#page-23-2) [\[SWS\\_J1939Nm\\_00062\]](#page-22-4) [\[SWS\\_J1939Nm\\_00068\]](#page-18-3) [\[SWS\\_J1939Nm\\_00069\]](#page-18-4) [\[SWS\\_J1939Nm\\_00073\]](#page-22-5) [\[SWS\\_J1939Nm\\_00074\]](#page-23-3)

[\[SWS\\_J1939Nm\\_00016\]](#page-22-1) [\[SWS\\_J1939Nm\\_00017\]](#page-22-2) [\[SWS\\_J1939Nm\\_00018\]](#page-22-6) [\[SWS\\_J1939Nm\\_00019\]](#page-22-3) [\[SWS\\_J1939Nm\\_00022\]](#page-24-3) [\[SWS\\_J1939Nm\\_00023\]](#page-24-4) [\[SWS\\_J1939Nm\\_00043\]](#page-35-2) [\[SWS\\_J1939Nm\\_00062\]](#page-22-4) [\[SWS\\_J1939Nm\\_00073\]](#page-22-5)

[\[SWS\\_J1939Nm\\_00010\]](#page-20-0) [\[SWS\\_J1939Nm\\_00011\]](#page-20-1) [\[SWS\\_J1939Nm\\_00015\]](#page-21-3) [\[SWS\\_J1939Nm\\_00021\]](#page-23-2) [\[SWS\\_J1939Nm\\_00044\]](#page-31-3) [\[SWS\\_J1939Nm\\_00045\]](#page-32-2) [\[SWS\\_J1939Nm\\_00063\]](#page-20-2) [\[SWS\\_J1939Nm\\_00064\]](#page-20-3) [\[SWS\\_J1939Nm\\_00065\]](#page-21-4) [\[SWS\\_J1939Nm\\_00066\]](#page-21-5)

[\[SWS\\_J1939Nm\\_00010\]](#page-20-0) [\[SWS\\_J1939Nm\\_00013\]](#page-20-4) [\[SWS\\_J1939Nm\\_00061\]](#page-20-5) [\[SWS\\_J1939Nm\\_00063\]](#page-20-2)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

**Requirement Description Satisfied by**

The J1939 Network Management module shall perform an initial address claim

The J1939 Network

The J1939 Network

The J1939 Network

The J1939 Network

address claim

module

TP frames

Claimed PG

Management module shall react correctly to contending address

Management module shall react to requests for the Address

Management module shall only allow communication after a successful address claim

Management module shall delay communication after initial

The J1939 Transport Layer module shall provide an API to shut down operation of the

The J1939 Transport Layer module shall be able to cope with invalid values in received

The AUTOSAR J1939 Transport Layer module shall be based on SAE J1939 specifications

16 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

at startup

claims

<span id="page-15-1"></span>**[SRS\_J1939\_-**

<span id="page-15-0"></span>**[SRS\_J1939\_-**

<span id="page-15-4"></span>**[SRS\_J1939\_-**

<span id="page-15-2"></span>**[SRS\_J1939\_-**

<span id="page-15-3"></span>**[SRS\_J1939\_-**

<span id="page-15-5"></span>**[SRS\_J1939\_-**

<span id="page-15-6"></span>**[SRS\_J1939\_-**

<span id="page-15-7"></span>**[SRS\_J1939\_-**

**00037]**

**00038]**

**00039]**

**00040]**

**00036]**

**00035]**

**00033]**

**00034]**

J1939

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

[\[SWS\\_J1939Nm\\_00073\]](#page-22-5) [\[SWS\\_J1939Nm\\_00074\]](#page-23-3)

[\[SWS\\_J1939Nm\\_00071\]](#page-25-2) [\[SWS\\_J1939Nm\\_00072\]](#page-25-3)

[\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

**Requirement Description Satisfied by**

in the layered software

architecture

channels

N-SDUs

timeout

frames

MetaData

The J1939 Transport Layer module shall implement

The J1939 Transport Layer interface shall be independent of

The J1939 Transport Layer module shall support generic

The J1939 Transport Layer module shall support generic

The J1939 Transport Layer module shall handle protocol

The J1939 Transport Layer module shall support automatic calculation of block sizes

The J1939 Transport Layer module shall support retransmission of lost TP.DT

The J1939 Transport Layer module shall support cancellation of ongoing reception and transmission

J1939 Modules shall support

The J1939 Request Manager shall route incoming requests and acknowledgements to connected channels

Management module shall route received address claims to connected channels

<span id="page-16-11"></span>**[SRS\_J1939\_NA]** [\[SWS\\_J1939Nm\\_NA\]](#page-64-1)

17 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

The J1939 Network

its internal configuration

transport protocol functionalities

<span id="page-16-2"></span>**[SRS\_J1939\_-**

<span id="page-16-3"></span>**[SRS\_J1939\_-**

<span id="page-16-4"></span>**[SRS\_J1939\_-**

<span id="page-16-5"></span>**[SRS\_J1939\_-**

<span id="page-16-6"></span>**[SRS\_J1939\_-**

<span id="page-16-7"></span>**[SRS\_J1939\_-**

<span id="page-16-8"></span>**[SRS\_J1939\_-**

<span id="page-16-9"></span>**[SRS\_J1939\_-**

<span id="page-16-0"></span>**[SRS\_J1939\_-**

<span id="page-16-10"></span>**[SRS\_J1939\_-**

<span id="page-16-1"></span>**[SRS\_J1939\_-**

**00041]**

**00042]**

**00043]**

**00044]**

**00045]**

**00046]**

**00047]**

**00048]**

**00049]**

**00050]**

**00051]**

J1939

<span id="page-17-0"></span>**7 Functional Specification**

[chapter](#page-41-0) [10.](#page-41-0)

<span id="page-17-1"></span>**7.1 Overview**

to a contending address claim.

<span id="page-17-2"></span>**7.2 Module Handling**

*[J1939\\_00030,](#page-14-0) [SRS\\_BSW\\_00406\)](#page-12-0)*

*[00350,](#page-11-1) [SRS\\_BSW\\_00386\)](#page-11-2)*

[Management](#page-6-2) module.

<span id="page-17-3"></span>**7.2.1 Initialization**

This chapter defines the behavior of the [J1939 Network Management](#page-6-2) module. The API of the module is defined in [chapter](#page-28-0) [8,](#page-28-0) while the configuration is defined in chapter

The [J1939 Network Management](#page-6-2) module supports transmission and reception of [AddressClaimed](#page-6-3) [PGs](#page-6-6), and handling of requests for the [AddressClaimed](#page-6-3) [PG](#page-6-6). It also ensures that the ECU does not send messages during the initial address claiming phase or after the ECU sent a [CannotClaimAddress](#page-6-3) [PG](#page-6-6) because it lost its address

This section contains description of auxiliary functionality of the [J1939 Network](#page-6-2)

The [J1939 Network Management](#page-6-2) module is initialized via [J1939Nm\\_Init](#page-29-5), and de-initialized via [J1939Nm\\_DeInit](#page-30-2). Except for [J1939Nm\\_GetVersionInfo](#page-31-4) and [J1939Nm\\_Init](#page-29-5), the API functions of the [J1939 Network Management](#page-6-2) module

<span id="page-17-5"></span>**[SWS\_J1939Nm\_00002]** dA call to [J1939Nm\\_Init](#page-29-5) initializes all internal variables and sets the [J1939 Network Management](#page-6-2) module to the initialized state.c*[\(SRS\\_-](#page-14-0)*

<span id="page-17-6"></span>**[SWS\_J1939Nm\_00003]** dA call to [J1939Nm\\_DeInit](#page-30-2) sets the [J1939 Network](#page-6-2)

<span id="page-17-4"></span>**[SWS\_J1939Nm\_00005]** dWhen [J1939Nm\\_Init](#page-29-5) is called in initialized state, the [J1939 Network Management](#page-6-2) module shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code [J1939NM\\_E\\_REINIT](#page-25-4) if development error detection is enabled via [J1939NmDevErrorDetect](#page-47-0).c*[\(SRS\\_BSW\\_-](#page-11-1)*

18 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

[Management](#page-6-2) module back to the uninitialized state.c*[\(SRS\\_J1939\\_00031\)](#page-14-1)*

may only be called after the module has been properly initialized.

J1939

To be able to measure times, the [J1939 Network Management](#page-6-2) module is triggered

<span id="page-18-2"></span>**[SWS\_J1939Nm\_00006]** dThe [J1939 Network Management](#page-6-2) module shall use the

The recovery after a bus off must be delayed by a random time to avoid repeating bus offs when two [nodes](#page-6-9) try to claim the same address. This random delay is also required when sending a [CannotClaimAddress](#page-6-3) [PG](#page-6-6) after a contending address claim or after

<span id="page-18-3"></span>**[SWS\_J1939Nm\_00068]** dThe [J1939Nm](#page-6-8) shall calculate a random number for delaying bus off recovery and transmission of a [CannotClaimAddress](#page-6-3) [PG](#page-6-6). The calculation

<span id="page-18-4"></span>**[SWS\_J1939Nm\_00069]** dWhen [J1939Nm\\_GetBusOffDelay](#page-33-2) is called, [J1939Nm](#page-6-8) shall return a random number based on the [NAMEs](#page-6-19) of all [nodes](#page-6-9) attached to the reported channel. This random number gives the delay time, based on the tick time

While the [NM Interface](#page-6-23) handles network management states on channel level, the [J1939 Network Management](#page-6-2) module needs a finer granularity, because several [nodes](#page-6-9) can be attached to each channel. The connection of a [node](#page-6-9) to one channel is

The following picture shows the internal NM related states of the [J1939 Network](#page-6-2) [Management](#page-6-2) module for one of its [NodeChannels](#page-6-35) (i.e. one channel of a single

19 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

configured via [J1939NmBusOffDelayTickPeriod](#page-46-2).c*[\(SRS\\_J1939\\_00034\)](#page-15-0)*

[J1939Nm\\_MainFunction](#page-36-5) for timing related purposes.c*[\(SRS\\_BSW\\_00478\)](#page-13-0)*

<span id="page-18-0"></span>**7.2.2 Timing Related Functionality**

cyclically via the [J1939Nm\\_MainFunction](#page-36-5).

a request for the [AddressClaimed](#page-6-3) [PG](#page-6-6).

called [NodeChannel](#page-6-35) hereafter.

[node](#page-6-9)), and the transitions between these states:

shall use the [NAME](#page-6-19) of a [node](#page-6-9) as seed.c*[\(SRS\\_J1939\\_00034\)](#page-15-0)*

<span id="page-18-1"></span>**7.3 Network Management States of the J1939Nm**

J1939

BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE)

/BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION)

PowerOff

BswM\_J1939Nm\_StateChangeNotification

J1939Nm\_NetworkRelease() /Nm\_BusSleepMode()

(NM\_STATE\_BUS\_SLEEP)

/BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE)

[face](#page-6-23) and to the [Basic Software Mode Manager](#page-6-25).

ports states to the [BswM](#page-6-26) separately for each [NodeChannel](#page-6-35).

work request issued from the [ComM](#page-6-34) via [NM Interface](#page-6-23).

J1939Nm\_RxIndication(AC)

<span id="page-19-0"></span>**7.3.1 ECU Startup**

[nels](#page-6-35).c*[\(SRS\\_J1939\\_00030\)](#page-14-0)*

*[\(SRS\\_J1939\\_00033\)](#page-15-1)*

J1939Nm\_Init()

SleepMode (NM\_MODE\_BUS\_SLEEP)

NetworkMode (NM\_MODE\_NETWORK) Offline (NM\_STATE\_OFFLINE)

J1939Nm\_NetworkRequest() /CanIf\_Transmit(AC) Nm\_NetworkMode()

AcLost Claiming

J1939Nm\_RxIndication(AC)

NormalOperation (NM\_STATE\_NORMAL\_OPERATION)

**Figure 7.1: Internal states of J1939Nm with startup delay**

The [J1939 Network Management](#page-6-2) module reports state changes to the [NM Inter-](#page-6-23)

While the states reported to the [NM Interface](#page-6-23) are accumulated states of all [NodeChannels](#page-6-35) of a CAN channel, the [J1939 Network Management](#page-6-2) module re-

The [J1939 Network Management](#page-6-2) module starts all [NodeChannels](#page-6-35) in 'SleepMode' (corresponding to NM\_MODE\_BUS\_SLEEP). The CAN channels will be switched to 'NetworkMode' (corresponding to NM\_MODE\_NETWORK) immediately afterwards by a net-

<span id="page-19-1"></span>**[SWS\_J1939Nm\_00007]** dDuring initialization via [J1939Nm\\_Init](#page-29-5), the [J1939 Net](#page-6-2)[work Management](#page-6-2) module shall silently assume the 'SleepMode' for all [NodeChan-](#page-6-35)

<span id="page-19-2"></span>**[SWS\_J1939Nm\_00009]** dA call to [J1939Nm\\_NetworkRequest](#page-31-5) shall set all [NodeChannels](#page-6-35) of the reported channel to 'NetworkMode'. The [J1939 Network](#page-6-2) [Management](#page-6-2) module shall notify this mode change to the [NM Interface](#page-6-23) via Nm\_NetworkMode, and shall trigger transmission of an [AddressClaimed](#page-6-3) [PG](#page-6-6) for each [NodeChannel](#page-6-35) where [J1939NmChannelUsesAddressArbitration](#page-50-0) is enabled.c

The transmission of the [AddressClaimed](#page-6-3) [PG](#page-6-6) is described in detail in [section](#page-22-0) [7.4.](#page-22-0)

20 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

250ms

J1939

When entering the network mode, the behavior of the [J1939 Network Management](#page-6-2) module depends on the configuration parameter [J1939NmNodeStartUpDelay](#page-57-0). Controlled by this parameter, the [J1939 Network Management](#page-6-2) module switches the state of the affected [NodeChannels](#page-6-35) either to the sub state 'Claiming' of the state 'Offline' (corresponding to NM\_STATE\_OFFLINE), or to the state 'NormalOperation'

<span id="page-20-0"></span>**[SWS\_J1939Nm\_00010]** dIf a [node](#page-6-9) of the [J1939 Network Management](#page-6-2) module is configured for deferred online state ([J1939NmNodeStartUpDelay](#page-57-0) enabled), its [NodeChannels](#page-6-35) shall enter the sub state 'Claiming' of the state 'Offline' immediately after the switch from 'SleepMode' to 'NetworkMode'. The [J1939 Network Manage](#page-6-2)[ment](#page-6-2) module shall report this state change to the [Basic Software Mode Manager](#page-6-25) via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE).c*[\(SRS\\_-](#page-15-2)*

<span id="page-20-1"></span>**[SWS\_J1939Nm\_00011]** dIf a [node](#page-6-9) of the [J1939 Network Management](#page-6-2) module is configured for immediate online state ([J1939NmNodeStartUpDelay](#page-57-0) disabled), its [NodeChannels](#page-6-35) shall enter the state 'NormalOperation' immediately after the switch from 'SleepMode' to 'NetworkMode'. The [J1939 Network Management](#page-6-2) module shall report this state change to the [Basic Software Mode Manager](#page-6-25) via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION)

<span id="page-20-2"></span>**[SWS\_J1939Nm\_00063]** dWhen all [NodeChannels](#page-6-35) of a channel are configured for deferred online state ([J1939NmNodeStartUpDelay](#page-57-0) enabled), the [J1939 Network](#page-6-2) [Management](#page-6-2) module shall report the state change of these [NodeChannels](#page-6-35) to the 'Offline' state immediately to the [NM Interface](#page-6-23) via Nm\_StateChangeNotification

<span id="page-20-3"></span>**[SWS\_J1939Nm\_00064]** dWhen the first [NodeChannel](#page-6-35) of a channel changes its state to 'NormalOperation', the [J1939 Network Management](#page-6-2) module shall report this state change immediately to the [NM Interface](#page-6-23) via Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION).c*[\(SRS\\_-](#page-15-2)*

When a [NodeChannel](#page-6-35) has stayed for 250ms in state 'Claiming' after transmission of

<span id="page-20-5"></span>**[SWS\_J1939Nm\_00061]** dWhen [J1939Nm\\_TxConfirmation](#page-34-3) is called with result E\_OK for the initial [AddressClaimed](#page-6-3) [PG](#page-6-6) of a [NodeChannel](#page-6-35) (transmitted during the transition to the 'Claiming' sub state), the [J1939 Network Management](#page-6-2) module

<span id="page-20-4"></span>**[SWS\_J1939Nm\_00013]** dWhen the delay timer of a [NodeChannel](#page-6-35) expires in sub state 'Claiming', the [J1939 Network Management](#page-6-2) module shall switch that [NodeChannel](#page-6-35) to state 'NormalOperation' and shall report this state change to the [Basic Software Mode Manager](#page-6-25) via

21 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

(corresponding to NM\_STATE\_NORMAL\_OPERATION).

The [NM Interface](#page-6-23) expects an accumulated channel state.

(NM\_STATE\_OFFLINE).c*[\(SRS\\_J1939\\_00036,](#page-15-2) [SRS\\_J1939\\_00037\)](#page-15-3)*

the initial [AddressClaimed](#page-6-3) [PG](#page-6-6), it will switch to state 'NormalOperation'.

shall start the delay timer for this [NodeChannel](#page-6-35).c*[\(SRS\\_J1939\\_00037\)](#page-15-3)*

*[J1939\\_00036,](#page-15-2) [SRS\\_J1939\\_00037\)](#page-15-3)*

.c*[\(SRS\\_J1939\\_00036\)](#page-15-2)*

*[J1939\\_00036\)](#page-15-2)*

J1939

BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION)

When a [node](#page-6-9) of the [J1939 Network Management](#page-6-2) module loses its claimed address on one of its channels (see [section](#page-23-0) [7.5\)](#page-23-0), it will switch that [NodeChannel](#page-6-35) to the sub state 'AcLost' of state 'Offline', notifying the [NM Interface](#page-6-23) and the [BswM](#page-6-26) of this state change and sending a [CannotClaimAddress](#page-6-3) [PG](#page-6-6) for the losing [node](#page-6-9) on that channel

<span id="page-21-2"></span>**[SWS\_J1939Nm\_00014]** dWhen a [NodeChannel](#page-6-35) loses its address in 'NetworkMode', it shall switch to the sub state 'AcLost' of state 'Offline' and, after a delay calculated according to [\[SWS\\_J1939Nm\\_00068\]](#page-18-3), trigger transmission of a [CannotClaimAddress](#page-6-3)

<span id="page-21-4"></span>**[SWS\_J1939Nm\_00065]** dWhen a [NodeChannel](#page-6-35) switches from state 'NormalOperation' to the sub state 'AcLost' of state 'Offline', the [J1939 Net](#page-6-2)[work Management](#page-6-2) module shall notify the [Basic Software Mode Manager](#page-6-25) via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE).c*[\(SRS\\_-](#page-15-2)*

<span id="page-21-5"></span>**[SWS\_J1939Nm\_00066]** dWhen the last [NodeChannel](#page-6-35) of a channel changes its state to 'Offline', the [J1939 Network Management](#page-6-2) module shall report this state change immediately to the [NM Interface](#page-6-23) via Nm\_StateChangeNotification

To shut down the network, [ComM](#page-6-34) calls the Nm\_NetworkRelease API of the [NM In](#page-6-23)[terface](#page-6-23), which in turn calls [J1939Nm\\_NetworkRelease](#page-32-3). The [J1939 Network](#page-6-2) [Management](#page-6-2) module will then switch to 'SleepMode', and notify this to the [NM In-](#page-6-23)

<span id="page-21-3"></span>**[SWS\_J1939Nm\_00015]** dA call to [J1939Nm\\_NetworkRelease](#page-32-3) shall set all [NodeChannels](#page-6-35) of the reported channel to 'SleepMode'. The J1939 Network Management module shall notify this mode change to the [NM Interface](#page-6-23) via Nm\_BusSleepMode, and shall report a state change to 'SleepMode' to the [NM In](#page-6-23)[terface](#page-6-23) via Nm\_StateChangeNotification(NM\_STATE\_BUS\_SLEEP) and to [BswM](#page-6-26) via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_BUS\_SLEEP)

22 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

.c*[\(SRS\\_J1939\\_00037\)](#page-15-3)*

<span id="page-21-0"></span>**7.3.2 Address Loss**

(see [section](#page-22-0) [7.4\)](#page-22-0).

*[J1939\\_00036\)](#page-15-2)*

[terface](#page-6-23).

[PG](#page-6-6).c*[\(SRS\\_J1939\\_00034\)](#page-15-0)*

<span id="page-21-1"></span>**7.3.3 ECU Shutdown**

.c*[\(SRS\\_J1939\\_00036\)](#page-15-2)*

(NM\_STATE\_OFFLINE).c*[\(SRS\\_J1939\\_00036\)](#page-15-2)*

J1939

<span id="page-22-0"></span>**7.4 Transmission of AddressClaimed**

*[J1939\\_00035\)](#page-15-4)*

a state change.

*[00035\)](#page-15-4)*

*[00035\)](#page-15-4)*

[nel](#page-6-35) that stores only the last transmission request is sufficient.

*[J1939\\_00034,](#page-15-0) [SRS\\_J1939\\_00035,](#page-15-4) [SRS\\_J1939\\_00049\)](#page-16-0)*

*[\(SRS\\_J1939\\_00033,](#page-15-1) [SRS\\_J1939\\_00034,](#page-15-0) [SRS\\_J1939\\_00035\)](#page-15-4)*

[notClaimAddress](#page-6-3) [PG](#page-6-6).c*[\(SRS\\_J1939\\_00034,](#page-15-0) [SRS\\_J1939\\_00035\)](#page-15-4)*

variable [source address](#page-6-7) contained in the meta data of the PDU.

For each [NodeChannel](#page-6-35), the [J1939 Network Management](#page-6-2) module needs to ensure that a contending [AddressClaimed](#page-6-3) [PG](#page-6-6) or a request for [AddressClaimed](#page-6-3) is answered by at least one [AddressClaimed](#page-6-3) [PG](#page-6-6). If an [AddressClaimed](#page-6-3) [PG](#page-6-6) is still pending for that [NodeChannel](#page-6-35), but now a [CannotClaimAddress](#page-6-3) [PG](#page-6-6) must be sent, it suffices to send the [CannotClaimAddress](#page-6-3). Therefore, a single buffer per [NodeChan-](#page-6-35)

For the transmission of both the [AddressClaimed](#page-6-3) and the [CannotClaimAddress](#page-6-3) [PG](#page-6-6), the [J1939 Network Management](#page-6-2) module uses just one PDU per channel with

<span id="page-22-1"></span>**[SWS\_J1939Nm\_00016]** dWhen the [J1939 Network Management](#page-6-2) module needs to send an [AddressClaimed](#page-6-3) (or [CannotClaimAddress](#page-6-3)) [PG](#page-6-6), and no previous transmission is pending, it shall directly forward the corresponding PDU to the [CAN In](#page-6-20)[terface](#page-6-20) via CanIf\_Transmit.c*[\(SRS\\_J1939\\_00033,](#page-15-1) [SRS\\_J1939\\_00034,](#page-15-0) [SRS\\_-](#page-15-4)*

<span id="page-22-5"></span>**[SWS\_J1939Nm\_00073]** dThe [J1939 Network Management](#page-6-2) module shall use a meta data item of type CAN\_ID\_32 to provide the [source address](#page-6-7) of transmitted [AddressClaimed](#page-6-3) and [CannotClaimAddress](#page-6-3) [PGs](#page-6-6). The [source address](#page-6-7) resides in the last (least significant) byte of the meta data item.c*[\(SRS\\_J1939\\_00033,](#page-15-1) [SRS\\_-](#page-15-0)*

<span id="page-22-2"></span>**[SWS\_J1939Nm\_00017]** dWhen the [J1939 Network Management](#page-6-2) module needs to send an [AddressClaimed](#page-6-3) (or [CannotClaimAddress](#page-6-3)) [PG](#page-6-6), and the [CAN Inter](#page-6-20)[face](#page-6-20) has not yet called [J1939Nm\\_TxConfirmation](#page-34-3) for the previous transmission, the [J1939 Network Management](#page-6-2) module shall buffer this [PG](#page-6-6) for later transmission.c

<span id="page-22-6"></span>**[SWS\_J1939Nm\_00018]** dApart from the initial [AddressClaimed](#page-6-3) [PG](#page-6-6), the [J1939](#page-6-2) [Network Management](#page-6-2) module shall buffer only the latest [AddressClaimed](#page-6-3) or [Can-](#page-6-3)

Rationale: The initial [AddressClaimed](#page-6-3) [PG](#page-6-6) must be transmitted before any [Cannot-](#page-6-3)[ClaimAddress](#page-6-3) [PG](#page-6-6) according to [\[3,](#page-7-4) SAE J1939-81]. Otherwise, the [J1939 Network](#page-6-2) [Management](#page-6-2) module should report current state even if the original request preceded

<span id="page-22-3"></span>**[SWS\_J1939Nm\_00019]** dA call to [J1939Nm\\_TxConfirmation](#page-34-3) with result E\_OK shall trigger transmission of a buffered [AddressClaimed](#page-6-3) or [CannotClaimAddress](#page-6-3) [PG](#page-6-6) via CanIf\_Transmit.c*[\(SRS\\_J1939\\_00033,](#page-15-1) [SRS\\_J1939\\_00034,](#page-15-0) [SRS\\_J1939\\_-](#page-15-4)*

<span id="page-22-4"></span>**[SWS\_J1939Nm\_00062]** dWhen CanIf\_Transmit returns with E\_NOT\_OK or when [J1939Nm\\_TxConfirmation](#page-34-3) is called with result E\_NOT\_OK, the transmission of that [PG](#page-6-6) shall be triggered again.c*[\(SRS\\_J1939\\_00033,](#page-15-1) [SRS\\_J1939\\_00034,](#page-15-0) [SRS\\_J1939\\_-](#page-15-4)*

23 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-23-0"></span>**7.5 Reception of AddressClaimed**

*[J1939\\_00049\)](#page-16-0)*

*[\(SRS\\_J1939\\_00034\)](#page-15-0)*

See also [section](#page-22-0) [7.4.](#page-22-0)

[PG](#page-6-6) (see [section](#page-22-0) [7.4\)](#page-22-0).

out function (see [section](#page-23-0) [7.5\)](#page-23-0).

'Offline'.c*[\(SRS\\_J1939\\_00034,](#page-15-0) [SRS\\_J1939\\_00036\)](#page-15-2)*

The [source address](#page-6-7) of received [AddressClaimed](#page-6-3) [PGs](#page-6-6) must be immediately compared to the [source addresses](#page-6-7) of all [NodeChannels](#page-6-35) attached to the same channel (see [J1939NmNodePreferredAddress](#page-57-1)). If any of these matches, the payload of the received [PG](#page-6-6) must be compared to the configured [NAME](#page-6-19) for the matching [source](#page-6-7) [address](#page-6-7) (see [J1939NmNodeNameXxx\)](#page-54-0), and depending on the relative priority, the [J1939 Network Management](#page-6-2) module must send an [AddressClaimed](#page-6-3) or a [Can](#page-6-3)[notClaimAddress](#page-6-3) [PG](#page-6-6). The priority is determined by the numerical value of the [NAME](#page-6-19).

To be able to identify the [source address](#page-6-7), the PDU associated with the [Address-](#page-6-3)[Claimed](#page-6-3) [PG](#page-6-6) shall have a variable [source address](#page-6-7) contained in the meta data of

<span id="page-23-3"></span>**[SWS\_J1939Nm\_00074]** dThe [J1939 Network Management](#page-6-2) module shall use a meta data item of type CAN\_ID\_32 to determine the [source address](#page-6-7) of received [AddressClaimed](#page-6-3) and [CannotClaimAddress](#page-6-3) [PGs](#page-6-6). The [source address](#page-6-7) resides in the last (least significant) byte of the meta data item.c*[\(SRS\\_J1939\\_00034,](#page-15-0) [SRS\\_-](#page-16-0)*

<span id="page-23-1"></span>**[SWS\_J1939Nm\_00020]** dIf [J1939NmChannelUsesAddressArbitration](#page-50-0) is enabled, a call to [J1939Nm\\_RxIndication](#page-34-4) indicating reception of an [Ad](#page-6-3)[dressClaimed](#page-6-3) [PG](#page-6-6) with one of the [source addresses](#page-6-7) configured via [J1939NmNodePreferredAddress](#page-57-1) and a payload that has a higher numerical value than the [NAME](#page-6-19) for this [source address](#page-6-7) configured via [J1939NmNodeNameXxx](#page-54-0) shall trigger transmission of an [AddressClaimed](#page-6-3) [PG](#page-6-6) for the according [NodeChannel](#page-6-35).c

<span id="page-23-2"></span>**[SWS\_J1939Nm\_00021]** dIf [J1939NmChannelUsesAddressArbitration](#page-50-0) is enabled, a call to [J1939Nm\\_RxIndication](#page-34-4) indicating reception of an [Ad](#page-6-3)[dressClaimed](#page-6-3) [PG](#page-6-6) with one of the [source addresses](#page-6-7) configured via [J1939NmNodePreferredAddress](#page-57-1) and a payload that has a lower numerical value than the [NAME](#page-6-19) for this [source address](#page-6-7) configured via [J1939NmNodeNameXxx](#page-54-0) shall induce a state change of the according [NodeChannel](#page-6-35) to the sub state 'AcLost' of state

The state change to 'Offline' will be notified to the [NM Interface](#page-6-23) and the [Basic](#page-6-25) [Software Mode Manager](#page-6-25) and will trigger transmission of a [CannotClaimAddress](#page-6-3)

Sometimes, the application needs to know the content of all [AddressClaimed](#page-6-3) messages on the bus, e.g. to build up a table that maps functions to addresses. The [J1939 Network Management](#page-6-2) module shall support this use case via a generic call-

24 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

the PDU. In addition, the priority needs to be ignored for this PDU.

J1939

<span id="page-24-2"></span>**[SWS\_J1939Nm\_00060]** dIf enabled via [J1939NmUserCallout](#page-47-1), the [J1939Nm](#page-6-8) shall forward the [source address](#page-6-7) and the content of each [Address-](#page-6-3)[Claimed](#page-6-3) [PG](#page-6-6) to the call-out function <[User\\_AddressClaimedIndication](#page-38-2)> (see

When the [J1939 Network Management](#page-6-2) module receives a request for the [Ad](#page-6-3)[dressClaimed](#page-6-3) [PGN](#page-6-11) from the [J1939 Request Manager](#page-6-10), it will answer either with an [AddressClaimed](#page-6-3) or with a [CannotClaimAddress](#page-6-3) [PG](#page-6-6), depending on the current

Independent of the request being global or specific, the transmitted [PG](#page-6-6) is always global.

<span id="page-24-3"></span>**[SWS\_J1939Nm\_00022]** dA call to [J1939Nm\\_RequestIndication](#page-35-3) shall trigger transmission of an [AddressClaimed](#page-6-3) [PG](#page-6-6) when the addressed [NodeChannel](#page-6-35) is in state 'NormalOperation' or sub state 'Claiming' of state 'Offline'.c*[\(SRS\\_J1939\\_00035\)](#page-15-4)*

<span id="page-24-4"></span>**[SWS\_J1939Nm\_00023]** dA call to [J1939Nm\\_RequestIndication](#page-35-3) shall trigger transmission of a [CannotClaimAddress](#page-6-3) [PG](#page-6-6) after a delay calculated according to [\[SWS\\_J1939Nm\\_00068\]](#page-18-3) when the addressed [NodeChannel](#page-6-35) is in sub state 'AcLost'

The [J1939Nm\\_RequestIndication](#page-35-3) will never be triggered in state 'SleepMode', be-

The [J1939 Network Management](#page-6-2) module is able to coordinate the addresses of different J1939 channels connected to a gateway, so that routed messages have valid

1. Several J1939 channels form one common address space. In this scenario, the [J1939 Network Management](#page-6-2) module replicates all [AddressClaimed](#page-6-3) messages appearing on one of the networks on all other networks of the same address space. [Nodes](#page-6-9) connected via the gateway perform a direct arbitration of

2. Selected [nodes](#page-6-9) of one channel appear also on one or more other channels. In this scenario, the [J1939 Network Management](#page-6-2) module claims the addresses of configured external [nodes](#page-6-9). Address arbitration is performed between the gate-

25 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

[\[SWS\\_J1939Nm\\_00028\]](#page-38-3)).c*[\(SRS\\_BSW\\_00171\)](#page-11-3)*

<span id="page-24-0"></span>**7.6 Request for AddressClaimed**

of state 'Offline'.c*[\(SRS\\_J1939\\_00035\)](#page-15-4)*

<span id="page-24-1"></span>**7.7 Address Coordination**

There are two basic strategies:

addresses.

cause then no CAN messages can be received.

addresses on every bus on which they appear.

way and the [nodes](#page-6-9) on one channel.

state (see below).

J1939

A single gateway can combine both strategies for different sets of channels. The main difference of the strategies is that addresses are not shared in the second strategy, and

<span id="page-25-2"></span>**[SWS\_J1939Nm\_00071]** dIf gateway support is enabled via [J1939NmGatewaySupport](#page-47-2), and the configuration contains a [J1939NmSharedAddressSpace](#page-49-2), the [J1939Nm](#page-6-8) shall transmit all [Address-](#page-6-3)[Claimed](#page-6-3) messages received on one of the channels referenced by [J1939NmSharedAddressSpace](#page-49-2) on all other channels referenced by the same

<span id="page-25-3"></span>**[SWS\_J1939Nm\_00072]** dIf gateway support is enabled via [J1939NmGatewaySupport](#page-47-2), and the configuration contains

a [J1939NmExternalNode](#page-58-1), the channels referenced by [J1939NmExternalNodeGatewayedChannelRef](#page-62-0) shall be treated like internal [NodeChannels](#page-6-35), with the difference that the state transition from 'SleepMode' to 'NetworkMode' is triggered by the reception of an [AddressClaimed](#page-6-3) message from the external [node](#page-6-9) and enters 'NormalOperation' immediately, and the transition to 'SleepMode' is triggered by the reception of a [CannotClaimAddress](#page-6-3) message from

Section 7.2 "Error Handling" of the document [\[2,](#page-7-3) SWS BSW General] describes the error handling of the [Basic Software](#page-6-1) in detail. Above all, it constitutes a classification

Based on this foundation, this section specifies particular errors arranged in the re-

*Type of error Related error code Error value*

The Init API was called twice J1939NM\_E\_REINIT 0x02

An API service was called with a NULL pointer J1939NM\_E\_PARAM\_POINTER 0x10 An API service was called with a wrong ID J1939NM\_E\_INVALID\_PDU\_SDU\_ID 0x11

An API was called with an unsupported PGN J1939NM\_E\_INVALID\_PGN 0x13

<span id="page-25-9"></span><span id="page-25-7"></span><span id="page-25-6"></span><span id="page-25-5"></span>5

26 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

J1939NM\_E\_UNINIT 0x01

<span id="page-25-8"></span><span id="page-25-4"></span>J1939NM\_E\_INIT\_FAILED 0x03

J1939NM\_E\_INVALID\_NETWORK\_ID 0x12

scheme consisting of five error types which may occur in [BSW](#page-6-13) modules.

therefore more than 254 [nodes](#page-6-9) can be present within one system.

[J1939NmSharedAddressSpace](#page-49-2).c*[\(SRS\\_J1939\\_00051\)](#page-16-1)*

the same [node](#page-6-9).c*[\(SRS\\_J1939\\_00051\)](#page-16-1)*

<span id="page-25-0"></span>**7.8 Error Classification**

spective subsections below.

<span id="page-25-1"></span>**7.8.1 Development Errors**

**[SWS\_J1939Nm\_00024]** d

An API was called while the module was

J1939Nm\_Init was called with an invalid

An API service was called with wrong network

uninitialized

handle

configuration pointer

J1939

4 *Type of error Related error code Error value* An API was called with an illegal priority J1939NM\_E\_INVALID\_PRIO 0x14 An API was called with an illegal node address J1939NM\_E\_INVALID\_ADDRESS 0x15 An API was called with an illegal node ID J1939NM\_E\_INVALID\_NODE 0x16

Extended production errors are handled as events of the [Diagnostic Event Man](#page-6-27)[ager](#page-6-27). The event IDs are defined in the following tables, while the actual values are assigned externally by the configuration of the [Diagnostic Event Manager](#page-6-27), and

Long Description: During start-up of the ECU, all [J1939Nm](#page-6-8) [nodes](#page-6-9) need to send an address claim to

27 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

networks where this can happen. 5

<span id="page-26-5"></span>the bus and wait for acceptance of the claimed address. If another ECU claims the same address and has a higher priority, the ECU loses its address and stops communication. This is a critical problem, because [J1939Nm](#page-6-8) was not specified for

are included in the [J1939 Network Management](#page-6-2) module via Dem.h.

Error Name: J1939NM\_E\_ADDRESS\_LOST

Short Description: The desired address could not be claimed.

c*()*

<span id="page-26-0"></span>**7.8.2 Runtime Errors**

<span id="page-26-1"></span>**7.8.3 Transient Faults**

There are no transient faults.

<span id="page-26-2"></span>**7.8.4 Production Errors**

<span id="page-26-4"></span>**[SWS\_J1939Nm\_00012]** d

There are no production errors.

<span id="page-26-3"></span>**7.8.5 Extended Production Errors**

Runtime errors have not yet been classified.

<span id="page-26-8"></span><span id="page-26-7"></span><span id="page-26-6"></span>J1939

event status

event status

[DEM](#page-6-28).

time when addresses can change at run time or ECUs are attached later (or wake

[DEM](#page-6-28).

Pass When address claiming succeeded,

Fail When address claiming failed, because

4

Secondary Parameters: Address claiming is started when a [node](#page-6-9) enters NetworkMode for a channel. Time Required: Typically 250ms after changing to NetworkMode, but possible during entire run

c*[\(SRS\\_J1939\\_00032,](#page-14-2) [SRS\\_BSW\\_00385,](#page-11-4) [SRS\\_BSW\\_00466,](#page-12-1) [SRS\\_BSW\\_00469,](#page-12-2)*

28 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

Monitor Frequency The bus is continuously monitored for [AddressClaimed](#page-6-3) messages.

up later).

*[SRS\\_BSW\\_00470,](#page-12-3) [SRS\\_BSW\\_00471,](#page-12-4) [SRS\\_BSW\\_00472\)](#page-12-5)*

Detection Criteria:

J1939

AUTOSAR CP R22-11

an AddressClaimed message with higher priority was received (see [\[SWS\\_J1939Nm\\_00021\]](#page-23-2)), the [J1939](#page-6-2) [Network Management](#page-6-2) module shall report the extended production error [J1939NM\\_E\\_ADDRESS\\_LOST](#page-26-5) with

DEM\_EVENT\_STATUS\_PREFAILED to

DEM\_EVENT\_STATUS\_PREPASSED to

because the [J1939 Network](#page-6-2) [Management](#page-6-2) entered the state 'NormalOperation' (see [\[SWS\\_J1939Nm\\_00011\]](#page-20-1) and [\[SWS\\_J1939Nm\\_00013\]](#page-20-4)), the [J1939](#page-6-2) [Network Management](#page-6-2) module shall report the extended production error [J1939NM\\_E\\_ADDRESS\\_LOST](#page-26-5) with

The [J1939 Network Management](#page-6-2) module performs parameter checks for all called APIs. It reports the development error [J1939NM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-25-5) when a check of a PDU/SDU ID fails, [J1939NM\\_E\\_INVALID\\_NETWORK\\_ID](#page-25-6) when a check of a network handle fails, and [J1939NM\\_E\\_PARAM\\_POINTER](#page-25-7) when a call provides a NULL

<span id="page-28-3"></span>**[SWS\_J1939Nm\_00025]** dIf development error detection is enabled via [J1939NmDevErrorDetect](#page-47-0), the [J1939 Network Management](#page-6-2) module shall check PduIdType parameters (SDU/PDU IDs) of its API functions against the configured IDs, and shall report the development error [J1939NM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-25-5)

<span id="page-28-4"></span>**[SWS\_J1939Nm\_00026]** dIf development error detection is enabled via [J1939NmDevErrorDetect](#page-47-0), the [J1939 Network Management](#page-6-2) module shall check NetworkHandleType parameters (network handles) of its API functions against the referenced network handles of [ComM](#page-6-34), and shall report the development error [J1939NM\\_E\\_INVALID\\_NETWORK\\_ID](#page-25-6) when an unknown handle is provided by the

[J1939NM\\_E\\_PARAM\\_POINTER](#page-25-7) shall be reported as specified in [\[2,](#page-7-3) SWS BSW Gen-

In this section, all types used by the [J1939 Network Management](#page-6-2) module are listed

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Rte\_Dem\_Type.h Dem\_EventStatusType

Rte\_J1939Rm\_Type.h J1939Rm\_ExtIdType

5

29 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

NmStack\_types.h Nm\_StateType

when an unknown ID is provided by the call.c*[\(SRS\\_BSW\\_00386\)](#page-11-2)*

<span id="page-28-0"></span>**8 API Specification**

call.c*[\(SRS\\_BSW\\_00386\)](#page-11-2)*

eral] by [SWS\_BSW\_00212].

<span id="page-28-2"></span>**8.2 Imported Types**

**[SWS\_J1939Nm\_00029]** d

ComStack\_Types

together with the defining module:

*Module Header File Imported Type*

Dem Rte\_Dem\_Type.h Dem\_EventIdType

Nm NmStack\_types.h Nm\_ModeType

J1939Rm Rte\_J1939Rm\_Type.h J1939Rm\_ExtIdInfoType

pointer.

<span id="page-28-1"></span>**8.1 API Parameter Checking**

J1939

4

The types that are declared in ComStack\_Types.h are defined in [\[16,](#page-7-17) SWS Communication Stack Types], while the types declared in Std\_Types.h are defined in [\[17,](#page-7-18)

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

c*()*

SWS Standard Types].

<span id="page-29-0"></span>**8.3 Type Definitions**

**[SWS\_J1939Nm\_00030]** d

*Kind* Structure

*Available via* J1939Nm.h

<span id="page-29-2"></span>**8.4 Function Definitions**

<span id="page-29-3"></span>**8.4.1 J1939Nm\_Init**

<span id="page-29-4"></span>**[SWS\_J1939Nm\_00031]** d

*Service ID [hex]* 0x01

*Service Name* J1939Nm\_Init

*Syntax* void J1939Nm\_Init (

)

*Elements*

c*()*

<span id="page-29-1"></span>**8.3.1 J1939Nm\_ConfigType**

*Name* J1939Nm\_ConfigType

<span id="page-29-6"></span>implementation specific *Type* –

Management module.

*Comment* –

This is a list of functions provided for upper layer modules.

*Description* This is the base type for the configuration of the J1939 Network Management module.

<span id="page-29-5"></span>[const J1939Nm\\_ConfigType\\*](#page-29-6) configPtr

5

30 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

A pointer to an instance of this structure will be used in the initialization of the J1939 Network

The content of this structure is defined in chapter 10 Configuration specification.

J1939

4

[J1939NM\\_E\\_INIT\\_FAILED](#page-25-8) shall be reported as specified in [\[2,](#page-7-3) SWS BSW General]

*Description* This function resets the J1939 Network Management module to the uninitialized state.

31 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the J1939 Network Management module.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_J1939\\_00030\)](#page-14-0)*

by [SWS\_BSW\_00050].

<span id="page-30-0"></span>**8.4.2 J1939Nm\_DeInit**

<span id="page-30-1"></span>**[SWS\_J1939Nm\_00032]** d

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* J1939Nm.h

See [subsection](#page-17-3) [7.2.1](#page-17-3) for details.

c*[\(SRS\\_J1939\\_00031\)](#page-14-1)*

*Service Name* J1939Nm\_DeInit

*Syntax* void J1939Nm\_DeInit (

<span id="page-30-2"></span>void )

*Available via* J1939Nm.h

See [subsection](#page-17-3) [7.2.1](#page-17-3) for details.

See [section](#page-28-1) [8.1](#page-28-1) for parameter checks.

J1939

<span id="page-31-0"></span>**8.4.3 J1939Nm\_GetVersionInfo**

*Service Name* J1939Nm\_GetVersionInfo

)

*Syntax* void J1939Nm\_GetVersionInfo (

*Description* Returns the version information of this module.

<span id="page-31-4"></span>Std\_VersionInfoType\* versionInfo

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

See subsection 8.3.4 "Get Version Information" of [\[2,](#page-7-3) SWS BSW General] for details. The module ID of the [J1939 Network Management](#page-6-2) is defined in [\[18,](#page-8-1) TR BSW Mod-

<span id="page-31-2"></span>**[SWS\_J1939Nm\_00033]** d

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

c*[\(SRS\\_BSW\\_00407\)](#page-12-6)*

ule List].

*Available via* J1939Nm.h

See [section](#page-28-1) [8.1](#page-28-1) for parameter checks.

<span id="page-31-1"></span>**8.4.4 J1939Nm\_NetworkRequest**

*Service Name* J1939Nm\_NetworkRequest

)

*Syntax* Std\_ReturnType J1939Nm\_NetworkRequest (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Request the network, since ECU needs to communicate on the bus.

See [subsection](#page-17-3) [7.2.1](#page-17-3) for error handling and [section](#page-28-1) [8.1](#page-28-1) for parameter checks.

32 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

<span id="page-31-5"></span>NetworkHandleType nmChannelHandle

E\_NOT\_OK: Requesting of network has failed

<span id="page-31-3"></span>**[SWS\_J1939Nm\_00044]** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Nm.h

See [subsection](#page-19-0) [7.3.1](#page-19-0) for details.

c*[\(SRS\\_J1939\\_00036\)](#page-15-2)*

*Sync/Async* Synchronous

*Sync/Async* Synchronous *Reentrancy* Non Reentrant J1939

E\_NOT\_OK: Releasing of network has failed

nmStatePtr Pointer where state of the network management shall be copied

E\_NOT\_OK: Getting of NM state has failed

nmModePtr Pointer where the mode of the network management shall be

<span id="page-32-0"></span>**8.4.5 J1939Nm\_NetworkRelease**

*Service Name* J1939Nm\_NetworkRelease

)

*Syntax* Std\_ReturnType J1939Nm\_NetworkRelease (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Release the network, since ECU doesn't have to communicate on the bus.

See [subsection](#page-17-3) [7.2.1](#page-17-3) for error handling and [section](#page-28-1) [8.1](#page-28-1) for parameter checks.

NetworkHandleType NetworkHandle, Nm\_StateType\* nmStatePtr, Nm\_ModeType\* nmModePtr

to.

See [subsection](#page-17-3) [7.2.1](#page-17-3) for error handling and [section](#page-28-1) [8.1](#page-28-1) for parameter checks.

33 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

copied to.

*Parameters (in)* NetworkHandle Identification of the NM-channel

*Description* Returns the state and the mode of the network management.

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

*Syntax* Std\_ReturnType J1939Nm\_GetState (

*Return value* Std\_ReturnType E\_OK: No error

<span id="page-32-3"></span>NetworkHandleType nmChannelHandle

<span id="page-32-2"></span>**[SWS\_J1939Nm\_00045]** d

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Nm.h

See [subsection](#page-21-1) [7.3.3](#page-21-1) for details.

<span id="page-32-1"></span>**8.4.6 J1939Nm\_GetState**

**[SWS\_J1939Nm\_00052]** d

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Available via* J1939Nm.h

*Parameters (out)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* J1939Nm\_GetState

)

c*[\(SRS\\_J1939\\_00036\)](#page-15-2)*

*Sync/Async* Asynchronous

J1939

E\_NOT\_OK: Passive startup of network management has failed

<span id="page-33-0"></span>**8.4.7 J1939Nm\_GetBusOffDelay**

*Service Name* J1939Nm\_GetBusOffDelay

)

*Reentrancy* Reentrant for different networks

*Syntax* void J1939Nm\_GetBusOffDelay (

<span id="page-33-2"></span>NetworkHandleType network, uint8\* delayCyclesPtr

*Parameters (in)* network CAN network where a BusOff occurred.

after a BusOff occurred.

*Syntax* Std\_ReturnType J1939Nm\_PassiveStartUp (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

without requesting the network.

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

*Parameters (out)* delayCyclesPtr Number of CanSM base cycles to wait additionally to L1/L2 after

*Description* This callout function returns the number of CanSM base cycles to wait additionally to L1/L2

See [subsection](#page-17-3) [7.2.1](#page-17-3) for error handling and [section](#page-28-1) [8.1](#page-28-1) for parameter checks.

NetworkHandleType nmChannelHandle

*Description* Passive startup of the NM. It triggers the transition from Bus-Sleep Mode to the Network Mode

This API is just a dummy to satisfy [NM Interface](#page-6-23) linkage. It shall always return

34 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

See [subsection](#page-17-3) [7.2.1](#page-17-3) for error handling and [section](#page-28-1) [8.1](#page-28-1) for parameter checks.

a BusOff occurred.

**[SWS\_J1939Nm\_00070]** d

*Service ID [hex]* 0x10

*Parameters (inout)* None

*Return value* None

c*()*

c*()*

E\_NOT\_OK.

*Available via* J1939Nm.h

<span id="page-33-1"></span>**8.4.8 J1939Nm\_PassiveStartUp**

*Service Name* J1939Nm\_PassiveStartUp

)

**[SWS\_J1939Nm\_00054]** d

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Nm.h

*Sync/Async* Synchronous

*Sync/Async* Synchronous

J1939

<span id="page-34-0"></span>**8.5 Callback Notifications**

<span id="page-34-1"></span>**8.5.1 J1939Nm\_RxIndication**

*Service Name* J1939Nm\_RxIndication

*Syntax* void J1939Nm\_RxIndication (

)

<span id="page-34-4"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

See [subsection](#page-17-3) [7.2.1](#page-17-3) for error handling and [section](#page-28-1) [8.1](#page-28-1) for parameter checks.

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

5

35 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

**[SWS\_J1939Nm\_00036]** d

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

*Available via* J1939Nm.h

See [section](#page-23-0) [7.5](#page-23-0) for details.

**[SWS\_J1939Nm\_00037]** d

*Service ID [hex]* 0x40

*Parameters (inout)* None

*Sync/Async* Synchronous

<span id="page-34-2"></span>**8.5.2 J1939Nm\_TxConfirmation**

*Service Name* J1939Nm\_TxConfirmation

)

*Syntax* void J1939Nm\_TxConfirmation (

<span id="page-34-3"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

*Sync/Async* Synchronous

This is a list of functions provided for other modules.

J1939

4

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

See [subsection](#page-17-3) [7.2.1](#page-17-3) for error handling and [section](#page-28-1) [8.1](#page-28-1) for parameter checks.

<span id="page-35-3"></span>NetworkHandleType channel, uint32 requestedPgn,

uint8 sourceAddress, uint8 destAddress, uint8 priority

const J1939Rm\_ExtIdInfoType\* extIdInfo,

<span id="page-35-7"></span>requestedPgn PGN of the requested PG. extIdInfo Extended identifier bytes.

<span id="page-35-5"></span>priority Priority of the Request PG.

<span id="page-35-1"></span>**[SWS\_J1939Nm\_00067]** dThe [J1939 Network Management](#page-6-2) module shall ignore the call to [J1939Nm\\_RequestIndication](#page-35-3) when the [sourceAddress](#page-35-4) or the [pri](#page-35-5)[ority](#page-35-5) are not in the valid range, or when [node](#page-35-6) is not one of the configured [node](#page-6-9) [I](#page-35-8)Ds (see [J1939NmNodeId](#page-54-1)), or when [requestedPgn](#page-35-7) is not the [PGN](#page-6-11) of [AC](#page-6-4), or when

36 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

<span id="page-35-6"></span>node Node by which the request was received. channel Channel on which the request was received.

<span id="page-35-8"></span><span id="page-35-4"></span>sourceAddress Address of the node that sent the Request PG. destAddress Address of this node or 0xFF for broadcast.

failure to transmit a PDU.

*Parameters (out)* None *Return value* None

c*()*

*Available via* J1939Nm.h

See [section](#page-22-0) [7.4](#page-22-0) for details.

<span id="page-35-2"></span>**[SWS\_J1939Nm\_00043]** d

*Service ID [hex]* 0x47

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_J1939\\_00035\)](#page-15-4)*

See [section](#page-24-0) [7.6](#page-24-0) for details.

*Available via* J1939Nm.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-35-0"></span>**8.5.3 J1939Nm\_RequestIndication**

*Service Name* J1939Nm\_RequestIndication

)

*Syntax* void J1939Nm\_RequestIndication ( uint8 node,

*Description* Indicates reception of a Request or Request2 PG.

J1939

[destAddress](#page-35-8) is not 0xFF or the address of the reported [node](#page-6-9). If development error detection is enabled via [J1939NmDevErrorDetect](#page-47-0), the [J1939 Network Man](#page-6-2)[agement](#page-6-2) module shall report the corresponding development error: [J1939NM\\_E\\_IN-](#page-26-6)[VALID\\_NODE](#page-26-6) for [node](#page-35-6), [J1939NM\\_E\\_INVALID\\_PGN](#page-25-9) for [requestedPgn](#page-35-7), [J1939NM\\_-](#page-26-7) [E\\_INVALID\\_ADDRESS](#page-26-7) for [sourceAddress](#page-35-4) or [destAddress](#page-35-8), and [J1939NM\\_E\\_IN-](#page-26-8)

See [subsection](#page-17-3) [7.2.1](#page-17-3) for further error handling and [section](#page-28-1) [8.1](#page-28-1) for further parameter

This function is directly called by the [Basic Software Scheduler](#page-6-36) ([SchM](#page-6-37), see [\[19,](#page-8-2)

*Description* Main function of the J1939 Network Management module. Used for scheduling purposes and

<span id="page-36-4"></span>**[SWS\_J1939Nm\_00039]** dThe frequency of invocations of [J1939Nm\\_MainFunction](#page-36-5) is determined by the configuration parameter [J1939NmMainFunctionPeriod](#page-47-3).c

This subsection defines all interfaces that are required to fulfill the core functionality of

37 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

[VALID\\_PRIO](#page-26-8) for [priority](#page-35-5).c*[\(SRS\\_BSW\\_00386\)](#page-11-2)*

<span id="page-36-0"></span>**8.6 Scheduled Functions**

<span id="page-36-1"></span>**8.6.1 J1939Nm\_MainFunction**

*Service Name* J1939Nm\_MainFunction

*Available via* SchM\_J1939Nm.h

<span id="page-36-2"></span>**8.7 Expected Interfaces**

<span id="page-36-3"></span>**8.7.1 Mandatory Interfaces**

*Syntax* void J1939Nm\_MainFunction ( void )

<span id="page-36-5"></span>timeout supervision.

In this section all interfaces required from other modules are listed.

**[SWS\_J1939Nm\_00038]** d

*Service ID [hex]* 0x04

*[\(SRS\\_BSW\\_00478\)](#page-13-0)*

the module.

checks.

SWS RTE]).

c*()*

J1939

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

BswM\_J1939Nm.h Notification of current J1939Nm state after state changes.

entered Bus-Sleep Mode.

entered Network Mode.

<Bus>Nm has changed.

**[SWS\_J1939Nm\_00040]** d

<span id="page-37-0"></span>**8.7.2 Optional Interfaces**

**[SWS\_J1939Nm\_00041]** d

<span id="page-37-1"></span>**8.7.3 Configurable Interfaces**

of the module.

BswM\_J1939Nm\_StateChange

Notification

c*()*

c*()*

*API Function Header File Description*

*API Function Header File Description*

interfaces is not fixed because they are configurable.

CanIf\_Transmit CanIf.h Requests transmission of a PDU.

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

Nm\_BusSleepMode Nm.h Notification that the network management has

Nm\_NetworkMode Nm.h Notification that the network management has

This subsection defines all interfaces that are required to fulfill an optional functionality

In this subsection, all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The name of this kind of

38 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

Det\_ReportError Det.h Service to report development errors.

Nm\_StateChangeNotification Nm.h Notification that the state of the lower layer

J1939

<span id="page-38-0"></span>**8.7.3.1 <User\_AddressClaimedIndication>**

*Service Name* < User\_AddressClaimedIndication >

)

*Syntax* void < User\_AddressClaimedIndication > (

*Description* Provides the content of received AddressClaimed (AC) PGs.

<span id="page-38-2"></span>NetworkHandleType channel, uint8 sourceAddress, const uint8\* name

channel Channel on which the AC was received.

<span id="page-38-1"></span>**[SWS\_J1939Nm\_00059]** dThe <[User\\_AddressClaimedIndication](#page-38-2)> function shall only be available if [J1939NmUserCallout](#page-47-1) is configured.c*[\(SRS\\_BSW\\_00171\)](#page-11-3)*

39 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

sourceAddress Address of the node that sent the AC or NULL address (0xFE).

name Pointer to the byte array containing the 64bit NAME.

<span id="page-38-3"></span>**[SWS\_J1939Nm\_00028]** d

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None *Return value* None

See [section](#page-23-0) [7.5](#page-23-0) for details.

*Available via* J1939Nm\_Externals.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

J1939

The following sequence diagrams shall give an impression of the way the [J1939 Net](#page-6-2)[work Management](#page-6-2) module shall behave and interoperate with other [BSW](#page-6-13) modules.

The following diagram shows the interaction with [CanIf](#page-6-21) when an [AddressClaimed](#page-6-3)

CanIf\_Transmit()

J1939Nm\_TxConfirmation()

CanIf\_Transmit()

J1939Nm\_TxConfirmation()

**Figure 9.1: Transmission of AddressClaimed PG**

The following diagram shows the interaction with [CanIf](#page-6-21) when an [AddressClaimed](#page-6-3)

40 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

They are not complete and not binding for the implementation.

<span id="page-39-1"></span>**9.1 Transmission of AddressClaimed**

<span id="page-39-0"></span>**9 Sequence Diagrams**

«module» J1939Nm

opt AddressClaimed Pending

<span id="page-39-2"></span>**9.2 Reception of AddressClaimed**

[true]

is received.

opt Tx Pdu State [idle]

is transmitted.

J1939

AUTOSAR CP R22-11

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

<span id="page-40-0"></span>**9.3 Request for AddressClaimed**

J1939Nm\_RequestIndication()

J1939Nm\_RequestIndication()

for [AddressClaimed](#page-6-3) is handled.

«module» J1939Rm

[Claiming || NormalOperation]

alt NM State

[AcLost]

J1939Nm AC Transmission

J1939Nm\_RxIndication()

J1939Nm AC Transmission

J1939Nm\_RxIndication()

**Figure 9.2: Reception of AddressClaimed PG**

The following diagram shows the interaction with [J1939Rm](#page-6-22) and [CanIf](#page-6-21) when a request

«module» J1939Nm

ref

ref

**Figure 9.3: Request for the AddressClaimed PG**

41 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

J1939Nm AC Transmission

J1939Nm AC Transmission

J1939

<span id="page-41-0"></span>**10 Configuration Specification**

[Network Management](#page-6-2) module.

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the section 10.1 "Introduction to configuration specification" in [\[2,](#page-7-3) SWS BSW General]. For details about published information of the [J1939 Network Management](#page-6-2) module, refer to the section 10.3 "Published Information" in [\[15,](#page-7-16) SRS BSW General].

Section [10.1](#page-42-0) specifies the structure (containers) and the parameters of the [J1939](#page-6-2)

Section [10.2](#page-63-0) gives hints on how to configure the [NM Interface](#page-6-23) to support [J1939Nm](#page-6-8).

42 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

J1939

J1939NmDevErrorDetect: EcucBooleanParamDef defaultValue = false

> max = INF min = 0 defaultValue = 0.01

min = 0 max = INF defaultValue = 0.02 lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

**Figure 10.1: Configuration container J1939Nm**

43 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

+subContainer

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

J1939NmMainFunctionPeriod: EcucFloatParamDef

+parameter

J1939NmBusOffDelayTickPeriod: EcucFloatParamDef

J1939NmGatewaySupport: EcucBooleanParamDef

> J1939NmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmSharedAddressSpace: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939NmExternalNode: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939Nm Ecu lowe uppe

+reference

+destination

J1939NmVersionInfoApi: EcucBooleanParamDef defaultValue = false

<span id="page-42-0"></span>**10.1 Containers and Configuration Parameters**

J1939NmGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

+container

J1939NmConfigSet: EcucParamConfContainerDef

[7](#page-17-0) and [8.](#page-28-0)

[J1939Nm](#page-6-8):

J1939Nm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

The following subsections summarize all configuration parameters of the [J1939 Net](#page-6-2)[work Management](#page-6-2). The detailed meaning of the parameters is described in chapters

Some of these containers and parameters are derived from classes and attributes of the [\[20,](#page-8-3) TPS System Template], which also contains the rules for these derivations.

The following pictures show an overview of the configuration parameters available for

J1939

AUTOSAR CP R22-11

J1939NmUserCallout: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

> J1939NmTxPduId: EcucIntegerParamDef

J1939NmTxPduRef: EcucReferenceDef

J1939NmRxPduRef: EcucReferenceDef

> min = 0 max = 65535 symbolicNameValue = true

+reference

+destination

+reference

+parameter

+destination

J1939NmRxPduId: EcucIntegerParamDef

> DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

J1939NM\_E\_ADDRESS\_LOST: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939NmNodeRef: EcucReferenceDef

+destination

+destination

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 65535 symbolicNameValue = true

+destination

+parameter

+reference

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939NmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

+subContainer

+subContainer

+parameter

J1939NmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939NmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939NmChannelUsesAddressArbitration: EcucBooleanParamDef defaultValue = True lowerMultiplicity = 1 upperMultiplicity = 1

J1939NmNodeSpecificDemEventParameterRefs: EcucParamConfContainerDef

+subContainer +reference

**Figure 10.2: Configuration container J1939NmChannel**

44 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

lowerMultiplicity = 0 upperMultiplicity = \*

J1939NmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939

J1939NmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> J1939NmNodeId: EcucIntegerParamDef

symbolicNameValue = true

J1939NmNodeNameArbitraryAddressCapable: EcucBooleanParamDef

EcucIntegerParamDef

J1939NmNodeNameFunctionInstance: EcucIntegerParamDef

EcucIntegerParamDef

J1939NmNodeNameIndustryGroup: EcucIntegerParamDef

min = 0

min = 0 max = 255

+parameter

+destination

min = 0

min = 0 max = 31

min = 0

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

**Figure 10.3: Configuration container J1939NmNode**

45 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

max = 7 J1939NmNodeNameVehicleSystem:

max = 15 J1939NmNodeNameFunction:

max = 2047 J1939NmNodeNameIdentityNumber:

min = 0 max = 253

min = 0

min = 0 max = 255

min = 0

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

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

46 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

max = 255 J1939NmExternalNodeNameFunctionInstance:

min = 0 max = 65535 symbolicNameValue = true

+parameter

min = 0 max = 7

min = 0 max = 31

min = 0 max = 7

> min = 0 max = 127

min = 0 max = 15

+parameter

+parameter

+reference

+reference

+parameter

+parameter

+parameter

J1939NmExternalNode: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939

AUTOSAR CP R22-11

J1939NmExternalNodeNameArbitraryAddressCapable: EcucBooleanParamDef

J1939NmExternalNodeNameFunction: EcucIntegerParamDef

J1939NmExternalNodeNameIdentityNumber: EcucIntegerParamDef

J1939NmExternalNodeNameManufacturerCode: EcucIntegerParamDef

J1939NmExternalNodePreferredAddress: EcucIntegerParamDef

> J1939NmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

min = 0

min = 0 max = 2097151

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 2047

> min = 0 max = 253

+destination

<span id="page-46-4"></span><span id="page-46-3"></span>containers of the AUTOSAR J1939Nm module.

<span id="page-46-2"></span>This parameter must be synchronized with the main function period of the CAN State

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-46-0"></span>**10.1.1 J1939Nm**

**Included Containers**

<span id="page-46-1"></span>**10.1.2 J1939NmGeneral**

**Configuration Parameters**

**SWS Item [ECUC\_J1939Nm\_00028]**

**SWS Item [ECUC\_J1939Nm\_00001]**

**SWS Item [ECUC\_J1939Nm\_00034] Parameter Name** J1939NmBusOffDelayTickPeriod

**Container Name** J1939NmGeneral **Parent Container** [J1939Nm](#page-46-4)

**Parent Container** [J1939NmGeneral](#page-46-3)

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

[J1939NmConfigSet](#page-48-1) 1 This container contains the configuration parameters and sub

[J1939NmGeneral](#page-46-3) 1 Contains the general configuration parameters of the module.

**Description** Duration of ticks that are used to time BusOff delays after conflicting address claims.

**Post-build time** –

**Post-build time** –

47 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

**Module Name** J1939Nm

**Post-Build Variant Support** true

J1939

**SWS Item [ECUC\_J1939Nm\_00003] Parameter Name** J1939NmDevErrorDetect **Parent Container** [J1939NmGeneral](#page-46-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Nm\_00036] Parameter Name** J1939NmGatewaySupport

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [J1939NmGeneral](#page-46-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Nm\_00004] Parameter Name** J1939NmMainFunctionPeriod

**Description** Call cycle in seconds of J1939Nm\_MainFunction.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.01 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Nm\_00032] Parameter Name** J1939NmUserCallout **Parent Container** [J1939NmGeneral](#page-46-3)

**Scope / Dependency** scope: local

**Parent Container** [J1939NmGeneral](#page-46-3)

**Type** EcucFloatParamDef

**Value Configuration Class**

**Description** Switches the development error detection and notification on or off.

<span id="page-47-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Link time** –

<span id="page-47-2"></span>**Post-build time** –

**Description** Enables/disables support for claiming the addresses of routed messages.

**Link time** –

<span id="page-47-3"></span>**Post-build time** –

**Post-build time** –

the name of the callout function.

**Description** Pre-processor switch for enabling the <User\_AddressClaimedIndication> and defining

<span id="page-47-1"></span>5

48 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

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

[J1939NmExternalNode](#page-58-1) 0..\* Logical node implemented in another ECU. Configures potential

5

49 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

each of these channels.

communication partners. If this container is connected to more than one channel, the external ECU is linked to the local ECU by

<span id="page-48-1"></span>AUTOSAR J1939Nm module.

[J1939NmChannel](#page-49-3) 1..\* Physical CAN channel handled by J1939Nm.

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

<span id="page-48-0"></span>**10.1.3 J1939NmConfigSet**

**Parent Container** [J1939Nm](#page-46-4)

**SWS Item [ECUC\_J1939Nm\_00002] Parameter Name** J1939NmVersionInfoApi **Parent Container** [J1939NmGeneral](#page-46-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Nm\_00027] Container Name** J1939NmConfigSet

**Value Configuration Class**

**Type** EcucFunctionNameDef

J1939

<span id="page-49-2"></span>Address claims will be routed between these channels.

4

[J1939NmNode](#page-53-1) 1..\* Logical node representing one function handled by J1939Nm. [J1939NmSharedAddressSpace](#page-49-2) 0..\* Set of J1939NmChannels that share a common address space.

**Description** Set of J1939NmChannels that share a common address space. Address claims will be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-49-3"></span>5

50 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

routed between these channels.

**Description** Reference to a channel that belongs to the shared address space.

**Container Name Multiplicity Scope / Dependency**

<span id="page-49-0"></span>**10.1.4 J1939NmSharedAddressSpace**

**Parent Container** [J1939NmConfigSet](#page-48-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 2..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Nm\_00005]**

**Container Name** J1939NmChannel **Parent Container** [J1939NmConfigSet](#page-48-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-49-1"></span>**10.1.5 J1939NmChannel**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_J1939Nm\_00037] Container Name** J1939NmSharedAddressSpace

**SWS Item [ECUC\_J1939Nm\_00038] Parameter Name** J1939NmSharedChannelRef **Parent Container** [J1939NmSharedAddressSpace](#page-49-2)

**Type** Reference to [J1939NmChannel](#page-49-3)

**Included Containers**

J1939

<span id="page-50-0"></span>4

**Description** Defines whether the nodes attached to this channel use an initial address claim, and

**Description** Reference to the channel defined by the ComMChannel providing access to the unique

channel index ComMChannelId.

**Post-build time** –

[J1939NmRxPdu](#page-52-3) 1 Contains the configuration of the PDU used to receive the

5

51 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

to other address claims.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

whether they react to contending address claims of other nodes.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

0..\* Container for the references to DemEventParameter elements

vendor-specific error references.

type CAN\_ID\_32.

VARIANT-POST-BUILD

related to one J1939NmNode which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEvent Parameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

AddressClaimed PG. This PDU consumes a meta data item of

True: The initial address claim is sent, and the node reacts to address claims of other nodes. False: The node only sends an address claim upon request, and does not react

**Description** Physical CAN channel handled by J1939Nm.

**Parameter Name** J1939NmChannelUsesAddressArbitration

**SWS Item [ECUC\_J1939Nm\_00035]**

**Parent Container** [J1939NmChannel](#page-49-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Nm\_00008]**

**Parent Container** [J1939NmChannel](#page-49-3)

**Parameter Name** J1939NmComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

[ParameterRefs](#page-52-2)

[J1939NmNodeSpecificDemEvent](#page-52-2)

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

J1939

AddressClaimed PG. This PDU produces a meta data item of

4

<span id="page-51-1"></span>type CAN\_ID\_32.

[J1939NmTxPdu](#page-51-1) 1 Contains the configuration of the PDU used to transmit the

**Description** Contains the configuration of the PDU used to transmit the AddressClaimed PG. This PDU produces a meta data item of type CAN\_ID\_32.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_J1939Nm\_00009]**

**SWS Item [ECUC\_J1939Nm\_00011]**

**Description** The PDU identifier used for TxConfirmation from CanIf.

**Description** Reference to the Pdu object representing the PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Post-build time** –

52 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

**Parameter Name** J1939NmTxPduId **Parent Container** [J1939NmTxPdu](#page-51-1)

**Container Name** J1939NmTxPdu **Parent Container** [J1939NmChannel](#page-49-3)

**Included Containers**

<span id="page-51-0"></span>**10.1.6 J1939NmTxPdu**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Nm\_00012] Parameter Name** J1939NmTxPduRef **Parent Container** [J1939NmTxPdu](#page-51-1)

J1939

<span id="page-52-0"></span>**10.1.7 J1939NmRxPdu**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Nm\_00013] Parameter Name** J1939NmRxPduRef **Parent Container** [J1939NmRxPdu](#page-52-3)

**SWS Item [ECUC\_J1939Nm\_00010]**

**SWS Item [ECUC\_J1939Nm\_00014]**

**Description** The PDU identifier used for RxIndication from CanIf.

**Description** Reference to the Pdu object representing the PDU.

<span id="page-52-1"></span>**10.1.8 J1939NmNodeSpecificDemEventParameterRefs**

**Container Name** J1939NmNodeSpecificDemEventParameterRefs

**SWS Item [ECUC\_J1939Nm\_00006]**

**Parent Container** [J1939NmChannel](#page-49-3)

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Post-build time** –

<span id="page-52-2"></span>5

53 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

**Parameter Name** J1939NmRxPduId **Parent Container** [J1939NmRxPdu](#page-52-3)

**Description** Contains the configuration of the PDU used to receive the AddressClaimed PG. This PDU consumes a meta data item of type CAN\_ID\_32.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-52-3"></span>**Container Name** J1939NmRxPdu **Parent Container** [J1939NmChannel](#page-49-3) J1939

4 **Description** Container for the references to DemEventParameter elements related to one J1939Nm

**Description** Reference to the DemEventParameter which shall be issued when the ECU failed to

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

<span id="page-53-0"></span>**10.1.9 J1939NmNode**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Nm\_00053] Parameter Name** J1939NmNodeRef

**Description** Reference to J1939NmNode.

**Type** Reference to [J1939NmNode](#page-53-1)

**SWS Item [ECUC\_J1939Nm\_00015]**

**Description** Logical node representing one function handled by J1939Nm.

<span id="page-53-1"></span>5

54 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

**Container Name** J1939NmNode **Parent Container** [J1939NmConfigSet](#page-48-1)

**Post-Build Variant Multiplicity** true

**SWS Item [ECUC\_J1939Nm\_00007] Parameter Name** J1939NM\_E\_ADDRESS\_LOST

**Parent Container** [J1939NmNodeSpecificDemEventParameterRefs](#page-52-2)

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [J1939NmNodeSpecificDemEventParameterRefs](#page-52-2)

claim one of its addresses.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

Node which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEvent Parameter's DemEventId symbolic value. The standardized errors are provided in this

container and can be extended by vendor-specific error references.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

J1939

4

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

<span id="page-54-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity Configuration Class**

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [J1939NmNode](#page-53-1)

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-53-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_J1939Nm\_00018]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Nm\_00024] Parameter Name** J1939NmNodeNameECUInstance

**Description** ECU Instance field of the NAME of this node.

**Parameter Name** J1939NmNodeNameArbitraryAddressCapable

**Description** Arbitrary Address Capable field of the NAME of this node.

**SWS Item [ECUC\_J1939Nm\_00030]**

**Description** Unique identifier of this node.

**Parameter Name** J1939NmNodeId **Parent Container** [J1939NmNode](#page-53-1)

**Configuration Parameters**

**Value Configuration Class**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-54-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

55 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

J1939

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

56 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

**SWS Item [ECUC\_J1939Nm\_00022] Parameter Name** J1939NmNodeNameFunction

**Description** Function field of the NAME of this node.

**Parent Container** [J1939NmNode](#page-53-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-53-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-53-1)

**Range** 0 .. 2097151

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-53-1)

**SWS Item [ECUC\_J1939Nm\_00019]**

**Parameter Name** J1939NmNodeNameIndustryGroup

**Description** Industry Group field of the NAME of this node.

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**SWS Item [ECUC\_J1939Nm\_00026]**

**Parameter Name** J1939NmNodeNameIdentityNumber

**Description** Identity Number field of the NAME of this node.

**SWS Item [ECUC\_J1939Nm\_00023]**

**Parameter Name** J1939NmNodeNameFunctionInstance

**Description** Function Instance field of the NAME of this node.

J1939

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-53-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 2047 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-53-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 127 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-53-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** true

**SWS Item [ECUC\_J1939Nm\_00020]**

**Parameter Name** J1939NmNodeNameVehicleSystemInstance

**Description** Vehicle System Instance field of the NAME of this node.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

57 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

**SWS Item [ECUC\_J1939Nm\_00021]**

**Parameter Name** J1939NmNodeNameVehicleSystem

**Description** Vehicle System field of the NAME of this node.

**SWS Item [ECUC\_J1939Nm\_00025]**

**Parameter Name** J1939NmNodeNameManufacturerCode

**Description** Manufacturer Code field of the NAME of this node.

**Value Configuration Class**

J1939

<span id="page-57-1"></span>4

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-53-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 253 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [J1939NmNode](#page-53-1)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [J1939NmNode](#page-53-1)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_J1939Nm\_00017] Parameter Name** J1939NmNodeStartUpDelay

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Nm\_00029] Parameter Name** J1939NmNodeChannelRef

**Type** Reference to [J1939NmChannel](#page-49-3)

**Description** Reference to the channels this node has access to.

**SWS Item [ECUC\_J1939Nm\_00016] Parameter Name** J1939NmNodePreferredAddress

**Description** Source address of this node used for address claiming.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

CAs with desired source addresses in the ranges 0..127 or 248..253.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

58 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

<span id="page-57-0"></span>of the initial AddressClaimed, depending on the configured J1939NmNodePreferred Address. If disabled, the node will start communication immediately at network start-up. Please note: According to J1939/81, the 250ms delay is not required for single address

**Description** If enabled, the node will start communication after a delay of 250ms after transmission

J1939

VARIANT-POST-BUILD

4

**Post-build time** –

**Description** Logical node implemented in another ECU. Configures potential communication

**Link time** –

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Parameter Name** J1939NmExternalNodeNameArbitraryAddressCapable

**Description** Arbitrary Address Capable field of the NAME of this external node.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

59 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

linked to the local ECU by each of these channels.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** X VARIANT-LINK-TIME

**Scope / Dependency** scope: local

<span id="page-58-0"></span>**10.1.10 J1939NmExternalNode**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Nm\_00041]**

**Parent Container** [J1939NmExternalNode](#page-58-1)

**Type** EcucBooleanParamDef

**Configuration Parameters**

**SWS Item [ECUC\_J1939Nm\_00039] Container Name** J1939NmExternalNode **Parent Container** [J1939NmConfigSet](#page-48-1)

**SWS Item [ECUC\_J1939Nm\_00040] Parameter Name** J1939NmExternalNodeId **Parent Container** [J1939NmExternalNode](#page-58-1)

**Description** Unique identifier of this external node.

**No Included Containers**

**Link time** X VARIANT-LINK-TIME,

<span id="page-58-1"></span>partners. If this container is connected to more than one channel, the external ECU is

J1939

4

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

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

**SWS Item [ECUC\_J1939Nm\_00044]**

**Parent Container** [J1939NmExternalNode](#page-58-1)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_J1939Nm\_00043]**

**Parent Container** [J1939NmExternalNode](#page-58-1)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmExternalNodeNameFunction

**Description** Function field of the NAME of this external node.

**Parameter Name** J1939NmExternalNodeNameFunctionInstance

**Description** Function Instance field of the NAME of this external node.

**SWS Item [ECUC\_J1939Nm\_00042]**

**Parent Container** [J1939NmExternalNode](#page-58-1)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmExternalNodeNameECUInstance

**Description** ECU Instance field of the NAME of this external node.

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

60 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

J1939

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

61 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

**SWS Item [ECUC\_J1939Nm\_00045]**

**Parent Container** [J1939NmExternalNode](#page-58-1)

**Type** EcucIntegerParamDef

**Range** 0 .. 2097151

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Nm\_00046]**

**Parent Container** [J1939NmExternalNode](#page-58-1)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmExternalNodeNameIndustryGroup

**Description** Industry Group field of the NAME of this external node.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 2047 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_J1939Nm\_00048]**

**Parent Container** [J1939NmExternalNode](#page-58-1)

**Parameter Name** J1939NmExternalNodeNameVehicleSystem

**Description** Vehicle System field of the NAME of this external node.

**SWS Item [ECUC\_J1939Nm\_00047]**

**Parent Container** [J1939NmExternalNode](#page-58-1)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmExternalNodeNameManufacturerCode

**Description** Manufacturer Code field of the NAME of this external node.

**Value Configuration Class**

**Parameter Name** J1939NmExternalNodeNameIdentityNumber

**Description** Identity Number field of the NAME of this external node.

J1939

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Description** Reference to the channels of the local ECU this external node has access to.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

62 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

**Type** EcucIntegerParamDef

**Range** 0 .. 127 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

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

**SWS Item [ECUC\_J1939Nm\_00051]**

**Parent Container** [J1939NmExternalNode](#page-58-1)

**Parameter Name** J1939NmExternalNodeChannelRef

**Type** Reference to [J1939NmChannel](#page-49-3)

**SWS Item [ECUC\_J1939Nm\_00049]**

**Parent Container** [J1939NmExternalNode](#page-58-1)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmExternalNodePreferredAddress

**Description** Source address of this external node.

**SWS Item [ECUC\_J1939Nm\_00050]**

**Parent Container** [J1939NmExternalNode](#page-58-1)

**Type** EcucIntegerParamDef

**Parameter Name** J1939NmExternalNodeNameVehicleSystemInstance

**Description** Vehicle System Instance field of the NAME of this external node.

**Value Configuration Class**

J1939

<span id="page-62-0"></span>4

**Description** Reference to the channels on which messages to/from this external node shall be

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_J1939Nm\_00052]**

**Type** Reference to [J1939NmChannel](#page-49-3)

**Parent Container** [J1939NmExternalNode](#page-58-1)

**Parameter Name** J1939NmExternalNodeGatewayedChannelRef

channels.

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

gatewayed. The address claim from the external node will be replicated on these

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

63 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-63-0"></span>**10.2 Configuration of NM Interface**

ration in the [NM Interface](#page-6-23) to be operational:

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

The [J1939 Network Management](#page-6-2) module relies on the following channel configu-

64 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

J1939

<span id="page-64-0"></span>**A Not Applicable Requirements**

*[BSW\\_00495\)](#page-13-20)*

<span id="page-64-1"></span>**[SWS\_J1939Nm\_NA]** dThese requirements are not applicable to this specification.c*[\(SRS\\_J1939\\_00001,](#page-13-1) [SRS\\_J1939\\_00002,](#page-13-2) [SRS\\_J1939\\_00003,](#page-13-3) [SRS\\_J1939\\_-](#page-13-4) [00004,](#page-13-4) [SRS\\_J1939\\_00005,](#page-13-5) [SRS\\_J1939\\_00006,](#page-13-6) [SRS\\_J1939\\_00007,](#page-13-7) [SRS\\_J1939\\_-](#page-13-8) [00008,](#page-13-8) [SRS\\_J1939\\_00009,](#page-13-9) [SRS\\_J1939\\_00010,](#page-13-10) [SRS\\_J1939\\_00011,](#page-13-11) [SRS\\_J1939\\_-](#page-13-12) [00012,](#page-13-12) [SRS\\_J1939\\_00013,](#page-13-13) [SRS\\_J1939\\_00014,](#page-13-14) [SRS\\_J1939\\_00015,](#page-14-3) [SRS\\_J1939\\_-](#page-14-4) [00016,](#page-14-4) [SRS\\_J1939\\_00017,](#page-14-5) [SRS\\_J1939\\_00018,](#page-14-6) [SRS\\_J1939\\_00019,](#page-14-7) [SRS\\_J1939\\_-](#page-14-8) [00020,](#page-14-8) [SRS\\_J1939\\_00021,](#page-14-9) [SRS\\_J1939\\_00022,](#page-14-10) [SRS\\_J1939\\_00023,](#page-14-11) [SRS\\_J1939\\_-](#page-14-12) [00024,](#page-14-12) [SRS\\_J1939\\_00025,](#page-14-13) [SRS\\_J1939\\_00026,](#page-14-14) [SRS\\_J1939\\_00038,](#page-15-5) [SRS\\_J1939\\_-](#page-15-6) [00039,](#page-15-6) [SRS\\_J1939\\_00040,](#page-15-7) [SRS\\_J1939\\_00041,](#page-16-2) [SRS\\_J1939\\_00042,](#page-16-3) [SRS\\_J1939\\_-](#page-16-4) [00043,](#page-16-4) [SRS\\_J1939\\_00044,](#page-16-5) [SRS\\_J1939\\_00045,](#page-16-6) [SRS\\_J1939\\_00046,](#page-16-7) [SRS\\_J1939\\_-](#page-16-8) [00047,](#page-16-8) [SRS\\_J1939\\_00048,](#page-16-9) [SRS\\_J1939\\_00050,](#page-16-10) [SRS\\_J1939\\_NA,](#page-16-11) [SRS\\_BSW\\_00005,](#page-11-5) [SRS\\_BSW\\_00161,](#page-11-6) [SRS\\_BSW\\_00162,](#page-11-7) [SRS\\_BSW\\_00168,](#page-11-8) [SRS\\_BSW\\_00330,](#page-11-9) [SRS\\_-](#page-11-10) [BSW\\_00343,](#page-11-10) [SRS\\_BSW\\_00351,](#page-11-11) [SRS\\_BSW\\_00375,](#page-11-12) [SRS\\_BSW\\_00377,](#page-11-13) [SRS\\_-](#page-11-14) [BSW\\_00399,](#page-11-14) [SRS\\_BSW\\_00413,](#page-12-7) [SRS\\_BSW\\_00416,](#page-12-8) [SRS\\_BSW\\_00417,](#page-12-9) [SRS\\_-](#page-12-10) [BSW\\_00419,](#page-12-10) [SRS\\_BSW\\_00422,](#page-12-11) [SRS\\_BSW\\_00425,](#page-12-12) [SRS\\_BSW\\_00449,](#page-12-13) [SRS\\_-](#page-12-14) [BSW\\_00453,](#page-12-14) [SRS\\_BSW\\_00456,](#page-12-15) [SRS\\_BSW\\_00458,](#page-12-16) [SRS\\_BSW\\_00473,](#page-13-15) [SRS\\_-](#page-13-16) [BSW\\_00479,](#page-13-16) [SRS\\_BSW\\_00490,](#page-13-17) [SRS\\_BSW\\_00492,](#page-13-18) [SRS\\_BSW\\_00494,](#page-13-19) [SRS\\_-](#page-13-20)*

65 of 65 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement

J1939