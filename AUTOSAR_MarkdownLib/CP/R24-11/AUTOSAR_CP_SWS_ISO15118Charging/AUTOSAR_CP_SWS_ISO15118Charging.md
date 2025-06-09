**Document Title** Specification of ISO15118

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1095

Charging

**Document Change History**

• Added chapter 8

interfaces

• Section 3.2 updated

requirements

• Initial release

1 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

• Added missing references

• Fixed the scale of figures

• Revised diagrams in chapter 9

• replaced ChrgM with ISO15118Chrg

• Removed appendix A with no applicable

• changed lowercase to uppercase starting letters in bullet points

• requirements updated with service

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Traceability](#page-13-0) 14

[7 Functional specification](#page-17-0) 18

[7.1 Charging Manager \(ISO15118Chrg\) Overview](#page-17-1) . . . . . . . . . . . . . . 18 [7.2 Charging Manager General Requirements](#page-17-2) . . . . . . . . . . . . . . . . 18 [7.2.1 Transmission of Charging Control Messages](#page-19-0) . . . . . . . . . 20 [7.2.2 Reception of Charging Control Messages](#page-20-0) . . . . . . . . . . . 21 [7.3 ISO15118Chrg Connection Setup](#page-23-0) . . . . . . . . . . . . . . . . . . . . . 24 [7.4 ISO15118Chrg Charging Control Messages](#page-29-0) . . . . . . . . . . . . . . . 30 [7.4.1 General Control Messages](#page-29-1) . . . . . . . . . . . . . . . . . . . 30 [7.4.1.1 Control Messages for AC Charging](#page-38-0) . . . . . . . . . . 39 [7.4.1.2 Control Messages for DC Charging](#page-40-0) . . . . . . . . . . 41

[7.5 Error Classification](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.5.1 Development Errors](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50 [7.5.2 Runtime Errors](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.5.3 Production Errors](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.5.4 Extended Production Errors](#page-49-3) . . . . . . . . . . . . . . . . . . . 50 [7.6 Security Events](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51

[8 API specification](#page-51-0) 52

3 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

[3.1 Input documents](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.2 Related Standards](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 ECU State Manager \(EcuM\)](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.2 Basic Software Mode Manager \(BswM\)](#page-11-2) . . . . . . . . . . . . . . . . . . 12 [5.3 BSW Scheduler \(SchM\)](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.4 Ethernet State Manager \(EthSM\)](#page-11-4) . . . . . . . . . . . . . . . . . . . . . 12 [5.5 Socket Adaptor \(SoAd\)](#page-11-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.6 TcpIp](#page-11-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.7 Ethernet Interface \(EthIf\)](#page-11-7) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.8 Ethernet Driver \(EthDrv\)](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.9 Ethernet Transceiver Driver \(EthTrcv\)](#page-12-1) . . . . . . . . . . . . . . . . . . . 13 [5.10 Crypto Service Module \(Csm\)](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13 [5.11 Key Manager \(KeyM\)](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[8.1 Imported types](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.2 Type definitions](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.2.1 ISO15118Chrg\\_ConfigType](#page-52-1) . . . . . . . . . . . . . . . . . . . 53 [8.2.2 ISO15118Chrg\\_AC\\_EVChargeParameterType](#page-52-2) . . . . . . . . 53 [8.2.3 ISO15118Chrg\\_AC\\_EVSEChargeParameterType](#page-53-0) . . . . . . 54 [8.2.4 ISO15118Chrg\\_AC\\_EVSEStatusType](#page-54-0) . . . . . . . . . . . . . 55 [8.2.5 ISO15118Chrg\\_AppProtocolType](#page-55-0) . . . . . . . . . . . . . . . 56 [8.2.6 ISO15118Chrg\\_AppProtocolType\\_ArrayType](#page-56-0) . . . . . . . . . 57 [8.2.7 ISO15118Chrg\\_CertificateChainType](#page-56-1) . . . . . . . . . . . . . 57 [8.2.8 ISO15118Chrg\\_ChargeProgressType](#page-57-0) . . . . . . . . . . . . . 58 [8.2.9 ISO15118Chrg\\_ChargeServiceType](#page-58-0) . . . . . . . . . . . . . . 59 [8.2.10 ISO15118Chrg\\_ChargingProfileType](#page-59-0) . . . . . . . . . . . . . 60 [8.2.11 ISO15118Chrg\\_ChargingSequenceStateType](#page-59-1) . . . . . . . . 60 [8.2.12 ISO15118Chrg\\_ChargingSequenceSubStateType](#page-60-0) . . . . . . 61 [8.2.13 ISO15118Chrg\\_ChargingSessionType](#page-61-0) . . . . . . . . . . . . . 62 [8.2.14 ISO15118Chrg\\_ConsumptionCostType](#page-61-1) . . . . . . . . . . . . 62 [8.2.15 ISO15118Chrg\\_CostKindType](#page-62-0) . . . . . . . . . . . . . . . . . 63 [8.2.16 ISO15118Chrg\\_CostType](#page-63-0) . . . . . . . . . . . . . . . . . . . . 64 [8.2.17 ISO15118Chrg\\_DC\\_EVChargeParameterType](#page-63-1) . . . . . . . . 64 [8.2.18 ISO15118Chrg\\_DC\\_EVErrorCodeType](#page-65-0) . . . . . . . . . . . . 66 [8.2.19 ISO15118Chrg\\_DC\\_EVPowerDeliveryParameterType](#page-66-0) . . . . 67 [8.2.20 ISO15118Chrg\\_DC\\_EVSEChargeParameterType](#page-66-1) . . . . . . 67 [8.2.21 ISO15118Chrg\\_DC\\_EVSEStatusCodeType](#page-67-0) . . . . . . . . . . 68 [8.2.22 ISO15118Chrg\\_DC\\_EVSEStatusType](#page-68-0) . . . . . . . . . . . . . 69 [8.2.23 ISO15118Chrg\\_DC\\_EVStatusType](#page-69-0) . . . . . . . . . . . . . . 70 [8.2.24 ISO15118Chrg\\_eMAIDType](#page-70-0) . . . . . . . . . . . . . . . . . . 71 [8.2.25 ISO15118Chrg\\_EnergyTransferModeType](#page-70-1) . . . . . . . . . . 71 [8.2.26 ISO15118Chrg\\_EntryType](#page-71-0) . . . . . . . . . . . . . . . . . . . 72 [8.2.27 ISO15118Chrg\\_EVSEIdType](#page-71-1) . . . . . . . . . . . . . . . . . . 72 [8.2.28 ISO15118Chrg\\_EVSENotificationType](#page-72-0) . . . . . . . . . . . . . 73 [8.2.29 ISO15118Chrg\\_IsolationLevelTypeType](#page-72-1) . . . . . . . . . . . . 73 [8.2.30 ISO15118Chrg\\_MeterInfoType](#page-73-0) . . . . . . . . . . . . . . . . . 74 [8.2.31 ISO15118Chrg\\_ParameterSetTypeType](#page-74-0) . . . . . . . . . . . . 75 [8.2.32 ISO15118Chrg\\_ParameterSetType\\_ArrayType](#page-74-1) . . . . . . . . 75 [8.2.33 ISO15118Chrg\\_ParameterType](#page-75-0) . . . . . . . . . . . . . . . . 76 [8.2.34 ISO15118Chrg\\_PaymentOptionListType](#page-76-0) . . . . . . . . . . . . 77 [8.2.35 ISO15118Chrg\\_PaymentOptionType](#page-76-1) . . . . . . . . . . . . . . 77 [8.2.36 ISO15118Chrg\\_PhysicalValueType](#page-77-0) . . . . . . . . . . . . . . 78 [8.2.37 ISO15118Chrg\\_PmaxScheduleEntryType](#page-77-1) . . . . . . . . . . . 78 [8.2.38 ISO15118Chrg\\_PMaxScheduleType\\_ArrayType](#page-78-0) . . . . . . . 79 [8.2.39 ISO15118Chrg\\_PMaxScheduleTypePtr](#page-79-0) . . . . . . . . . . . . 80 [8.2.40 ISO15118Chrg\\_ProfileEntryType](#page-79-1) . . . . . . . . . . . . . . . . 80 [8.2.41 ISO15118Chrg\\_ProtocolNameSpaceType](#page-80-0) . . . . . . . . . . . 81 [8.2.42 ISO15118Chrg\\_RelativeTimeIntervalType](#page-80-1) . . . . . . . . . . . 81 [8.2.43 ISO15118Chrg\\_ResponseCodeType](#page-81-0) . . . . . . . . . . . . . 82 [8.2.44 ISO15118Chrg\\_SalesTariffEntryType](#page-83-0) . . . . . . . . . . . . . 84

4 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

[8.2.45 ISO15118Chrg\\_SalesTariffEntryType\\_ArrayType](#page-83-1) . . . . . . . 84 [8.2.46 ISO15118Chrg\\_SalesTariffType](#page-84-0) . . . . . . . . . . . . . . . . 85 [8.2.47 ISO15118Chrg\\_SAScheduleListType](#page-85-0) . . . . . . . . . . . . . 86 [8.2.48 ISO15118Chrg\\_SAScheduleTupleType](#page-85-1) . . . . . . . . . . . . 86 [8.2.49 ISO15118Chrg\\_SelectedServiceListType](#page-86-0) . . . . . . . . . . . 87 [8.2.50 ISO15118Chrg\\_SelectedServiceType](#page-87-0) . . . . . . . . . . . . . 88 [8.2.51 ISO15118Chrg\\_ServiceCategoryType](#page-87-1) . . . . . . . . . . . . . 88 [8.2.52 ISO15118Chrg\\_ServiceListType](#page-88-0) . . . . . . . . . . . . . . . . 89 [8.2.53 ISO15118Chrg\\_ServiceParameterListTypePtr](#page-88-1) . . . . . . . . 89 [8.2.54 ISO15118Chrg\\_ServiceScopeType](#page-89-0) . . . . . . . . . . . . . . 90 [8.2.55 ISO15118Chrg\\_StateMachineControlType](#page-89-1) . . . . . . . . . . 90 [8.2.56 ISO15118Chrg\\_StringType](#page-90-0) . . . . . . . . . . . . . . . . . . . 91 [8.2.57 ISO15118Chrg\\_SubCertificatesType](#page-90-1) . . . . . . . . . . . . . . 91 [8.2.58 ISO15118Chrg\\_SupportedEnergyTransferModeType](#page-91-0) . . . . 92 [8.2.59 ISO15118Chrg\\_TariffDescriptionType](#page-91-1) . . . . . . . . . . . . . 92 [8.2.60 ISO15118Chrg\\_UnitMultiplierType](#page-92-0) . . . . . . . . . . . . . . . 93 [8.2.61 ISO15118Chrg\\_UnitSymbolType](#page-92-1) . . . . . . . . . . . . . . . . 93 [8.3 Function definitions](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.4 Callback notifications](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.5 Scheduled functions](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [8.6 Expected interfaces](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [8.6.1 Mandatory Interfaces](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . 102 [8.6.2 Optional Interfaces](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . 103 [8.6.3 Configurable Interfaces](#page-103-0) . . . . . . . . . . . . . . . . . . . . . 104 [8.7 Service Interfaces](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [8.7.1 Charge Parameters](#page-103-2) . . . . . . . . . . . . . . . . . . . . . . . 104 [8.7.2 Charge Control](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 117 [8.8 Ports Interfaces](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [8.8.1 Required Service Port](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . 118 [8.8.2 Provided Service Port](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . 119

[9 Sequence diagrams](#page-119-0) 120

[10 Configuration specification](#page-123-0) 124

5 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

[10.1 How to read this chapter](#page-123-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [10.2 Containers and configuration parameters](#page-123-2) . . . . . . . . . . . . . . . . . 124 [10.2.1 ISO15118Chrg](#page-123-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [10.2.2 ISO15118ChrgGeneral](#page-124-0) . . . . . . . . . . . . . . . . . . . . . 125 [10.2.3 ISO15118ChrgTimer](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . 127 [10.2.4 ISO15118ChrgV2GTP](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . 129 [10.2.5 ISO15118ChrgService](#page-133-0) . . . . . . . . . . . . . . . . . . . . . 134 [10.3 Published Information](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 135

[9.1 Data Link Indication](#page-119-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [9.2 Start IP Address Assignment](#page-119-2) . . . . . . . . . . . . . . . . . . . . . . . 120 [9.3 SECC Discovery Process](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . 121 [9.4 Transmission](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [9.5 Reception](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123

[A Change history of AUTOSAR traceable items](#page-135-0) 136

[lease R23-11](#page-135-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [A.1.1 Added Specification Items in R23-11](#page-135-2) . . . . . . . . . . . . . . 136 [A.1.2 Changed Specification Items in R23-11](#page-136-0) . . . . . . . . . . . . 137 [A.1.3 Deleted Specification Items in R23-11](#page-136-1) . . . . . . . . . . . . . 137

[lease R24-11](#page-136-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137 [A.2.1 Added Specification Items in R24-11](#page-136-3) . . . . . . . . . . . . . . 137 [A.2.2 Changed Specification Items in R24-11](#page-140-0) . . . . . . . . . . . . 141 [A.2.3 Deleted Specification Items in R24-11](#page-140-1) . . . . . . . . . . . . . 141

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-135-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-136-2)

6 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

**Known Limitations**

• Charging over LIN

• Wireless charging as per [\[1\]](#page-9-3)

• Bi-directional charging as per [\[1\]](#page-9-3)

• Charging over CAN as per Chademo

Currently the Charging Manager does not support the following:

7 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-7-0"></span>**1 Introduction and functional overview**

and verification.

below describes the architecture:

This specification describes the functionality, API and the configuration for the AUTOSAR Basic Software module ISO15118Chrg. The charging module (ISO15118Chrg) belongs to the service layer of the AUTOSAR layered architecture.

The ISO15118Chrg implements the V2GTP (vehicle to grid transport protocol) and the EXI (efficient XML interchange), the V2GTP defines the structure of the PDU; which is the header and payload definitions. The EXI is responsible for compression of the XML data for faster processing. The ISO15118Chrg module communicates with the Crypto stack to support data authentication and encryption, as well as certificate management

Refer to chapter 5 for ISO15118Chrg interaction with other modules. The figure given

**AUTOSAR Layered Architecture**

8 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

V2GTP Vechile to Grid Transport Protocol EVCC Electric Vehicle Communcation Controller SECC Supply Equipment Communcation Controller

EVSE Electrical Vehicle Supply Equipment

HLC High Level Communcation

SDP SECC Discovery Protocol PLC Pilot Line Communcation

CCS Combined Charging System EXI Efficient XML Interchange eMAID e-Mobility Account Identifier EIM External Identification Means

EV Electric Vehicle

**Abbreviation / Acronym: Description:** ISO15118-2 Charging Manager Charging Manager

The glossary below includes the relevant acronyms and abbreviations.

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

9 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-9-0"></span>**3 Related documentation**

Application Protocol Requirements

AUTOSAR\_CP\_RS\_ChargingManager

AUTOSAR\_CP\_SWS\_SocketAdaptor

AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-9-8"></span>[6] Specification of Ethernet State Manager

AUTOSAR\_CP\_SWS\_EthernetStateManager

<span id="page-9-9"></span>[7] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-9-5"></span>[3] Requirements on Charging Manager

<span id="page-9-6"></span>[4] Specification of Socket Adaptor

<span id="page-9-7"></span>[5] Specification of PDU Router

<span id="page-9-10"></span>[8] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

Data Link Requirements

<span id="page-9-13"></span>[11] Specification of Key Manager

<span id="page-9-2"></span>**3.2 Related Standards**

application protocol requirements.

<span id="page-9-11"></span>[9] Specification of ECU State Manager

AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-9-14"></span>[12] Specification of Crypto Service Manager

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-9-15"></span>[13] General Specification of Basic Software Modules

<span id="page-9-3"></span>[1] ISO 15118-20: Road Vehicles – Vehicle to Grid Interface – Part 20: 2nd Genera-

<span id="page-9-4"></span>[2] ISO 15118-2: Road Vehicles – Vehicle to Grid Interface – Part 2: Network and

<span id="page-9-12"></span>[10] ISO 15118-3: Road Vehicles – Vehicle to Grid Interface – Part 3: Physical and

ISO15118-2: Road vehicles Vehicle to Grid Communication Interface, Network and

10 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

tion Network and Application Protocol Requirements

<span id="page-9-1"></span>**3.1 Input documents**

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

The ISO15118Chrg module (charging manager) supports communication between the EV and the EVSE as per the standard ISO-15118, other communication standards such as CAN, LIN, FlexRay are not supported. The wireless and the wired ethernet and transceiver drivers must be configured to support IEEE802.1X and HomePlugPHY standards respectively. The ISO15118Chrg module does not support bi-directional

The ISO15118Chrg module can be used wherever wired and wireless charging over

11 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-10-1"></span>**4.1 Limitations**

charging.

ethernet is used.

<span id="page-11-0"></span>**5 Dependencies to other modules**

The EcuM module intializes the ISO15118Chrg module.

<span id="page-11-2"></span>**5.2 Basic Software Mode Manager (BswM)**

The ISO15118Chrg module will notify the BswM about the mode changes of the ether-

The BSW Scheduler module calls the main function of the ISO15118Chrg module.

The Ethernet state manager (EthSM) will notify the ISO15118Chrg module about the

The socket adaptor is the upper layer of the TCPIP stack and is used by the ISO15118Chrg module for opening and closing of sockets for TCP and UDP connec-

The TCPIP stack will be used by the ISO15118Chrg module to provide services such

The ethernet interface provides APIs to access the ethernet drivers and the ethernet transceiver drivers. It also provides APIs to the TCPIP stack for transmission and

12 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-11-1"></span>**5.1 ECU State Manager (EcuM)**

<span id="page-11-3"></span>**5.3 BSW Scheduler (SchM)**

<span id="page-11-5"></span>**5.5 Socket Adaptor (SoAd)**

<span id="page-11-4"></span>**5.4 Ethernet State Manager (EthSM)**

communication modes of the ethernet network(s).

as TCP, UDP, ICMPv6, SLAAC, DHCP, NDP, etc.

<span id="page-11-7"></span>**5.7 Ethernet Interface (EthIf)**

reception of TCP and UDP packets.

net network(s).

tions.

<span id="page-11-6"></span>**5.6 TcpIp**

<span id="page-12-0"></span>**5.8 Ethernet Driver (EthDrv)**

it must support HomePlugPHY standard.

<span id="page-12-1"></span>**5.9 Ethernet Transceiver Driver (EthTrcv)**

<span id="page-12-2"></span>**5.10 Crypto Service Module (Csm)**

cryption and decryption of messages.

<span id="page-12-3"></span>**5.11 Key Manager (KeyM)**

cate management and verfication.

which transmits and receives data to and from the ethernet bus.

The ethernet driver is used to configure the ethernet controller, as per the concept [\[2\]](#page-9-4)

The ethernet transceiver driver provides the APIs to configure the ethernet transceiver,

The ISO15118Chrg module will use the services of the crypto module to support en-

The ISO15118Chrg module will use the services of the KeyManager to support certifi-

13 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

[\[CP\\_SWS\\_ISO15118Chrg\\_00015\]](#page-23-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00017\]](#page-24-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00018\]](#page-24-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00020\]](#page-25-0)

[\[CP\\_SWS\\_ISO15118Chrg\\_00015\]](#page-23-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00018\]](#page-24-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00019\]](#page-25-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00021\]](#page-25-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00022\]](#page-26-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00076\]](#page-25-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00215\]](#page-29-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00021\]](#page-25-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00023\]](#page-26-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00024\]](#page-27-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00078\]](#page-26-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00079\]](#page-27-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00216\]](#page-29-3) [\[SWS\\_ISO15118Chrg\\_00092\]](#page-48-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00026\]](#page-28-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00220\]](#page-29-4)

[\[CP\\_SWS\\_ISO15118Chrg\\_00003\]](#page-18-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00086\]](#page-34-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00089\]](#page-35-0)

[\[CP\\_SWS\\_ISO15118Chrg\\_00081\]](#page-28-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00082\]](#page-28-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00091\]](#page-37-0)

[\[CP\\_SWS\\_ISO15118Chrg\\_00004\]](#page-18-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1)

<span id="page-13-0"></span>**6 Requirements Traceability**

document.

The following tables reference the requirements specified in [\[3,](#page-9-5) CP RS ChargingManager] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this

<span id="page-13-5"></span>**[CP\_RS\_ChrgM\_00003]** The ChrgM shall establish a TCP-TLS session. [\[CP\\_SWS\\_ISO15118Chrg\\_00015\]](#page-23-1)

<span id="page-13-7"></span>**[CP\_RS\_ChrgM\_00004]** The ChrgM shall establish a V2G session. [\[CP\\_SWS\\_ISO15118Chrg\\_00025\]](#page-28-0)

<span id="page-13-6"></span>**[CP\_RS\_ChrgM\_00007]** The ChrgM shall store, verify and update certificates. [\[CP\\_SWS\\_ISO15118Chrg\\_00080\]](#page-27-2)

5

14 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

**Requirement Description Satisfied by**

SECC Discovery Process (SDP).

<span id="page-13-3"></span>**[CP\_RS\_ChrgM\_00001]** The ChrgM module shall initiate the process of IP address assignment.

<span id="page-13-4"></span>**[CP\_RS\_ChrgM\_00002]** The ChrgM module shall initiate the process of

<span id="page-13-1"></span>**[CP\_RS\_ChrgM\_00005]** The ChrgM shall implement the EXI (efficient XML interchange).

<span id="page-13-8"></span>**[CP\_RS\_ChrgM\_00006]** The ChrgM shall provide security and authentication for V2G messages.

<span id="page-13-2"></span>**[CP\_RS\_ChrgM\_00008]** The ChrgM shall implement the V2GTp (vehicle to grid transport protocol).

[\[CP\\_SWS\\_ISO15118Chrg\\_00001\]](#page-17-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00002\]](#page-18-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00016\]](#page-24-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00027\]](#page-31-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00028\]](#page-32-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00029\]](#page-32-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00030\]](#page-32-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00031\]](#page-32-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00032\]](#page-33-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00033\]](#page-33-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00034\]](#page-33-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00035\]](#page-33-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00036\]](#page-34-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00037\]](#page-34-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00038\]](#page-34-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00039\]](#page-35-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00040\]](#page-35-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00041\]](#page-36-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00042\]](#page-36-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00043\]](#page-36-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00044\]](#page-36-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00045\]](#page-37-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00046\]](#page-37-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00047\]](#page-37-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00048\]](#page-37-4) [\[CP\\_SWS\\_ISO15118Chrg\\_00049\]](#page-38-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00050\]](#page-38-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00051\]](#page-38-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00052\]](#page-39-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00053\]](#page-39-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00054\]](#page-39-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00055\]](#page-40-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00056\]](#page-40-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00057\]](#page-40-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00058\]](#page-43-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00059\]](#page-43-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00060\]](#page-43-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00061\]](#page-43-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00062\]](#page-43-4) [\[CP\\_SWS\\_ISO15118Chrg\\_00063\]](#page-44-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00064\]](#page-44-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00065\]](#page-44-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00066\]](#page-45-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00067\]](#page-45-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00068\]](#page-45-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00069\]](#page-46-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00070\]](#page-46-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00071\]](#page-46-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00072\]](#page-46-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00073\]](#page-47-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00074\]](#page-48-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00075\]](#page-48-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00077\]](#page-47-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00084\]](#page-35-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00085\]](#page-35-4) [\[CP\\_SWS\\_ISO15118Chrg\\_00087\]](#page-45-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00090\]](#page-34-4)

[\[CP\\_SWS\\_ISO15118Chrg\\_00005\]](#page-18-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4) [\[CP\\_SWS\\_ISO15118Chrg\\_00219\]](#page-22-0)

4

**Requirement Description Satisfied by**

<span id="page-14-0"></span>**[CP\_RS\_ChrgM\_00009]** The ChrgM shall communicate with the RTE and

<span id="page-14-1"></span>**[CP\_RS\_ChrgM\_00010]** The ChrgM shall provide timers for managing communication.

mechanism for V2G messages.

5

15 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-14-2"></span>**[CP\_RS\_ChrgM\_00011]** The ChrgM shall provide an error handling

CDDs.

[\[CP\\_SWS\\_ISO15118Chrg\\_00141\]](#page-97-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00143\]](#page-99-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00217\]](#page-22-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00218\]](#page-22-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00119\]](#page-93-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00115\]](#page-51-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00149\]](#page-116-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00150\]](#page-103-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00151\]](#page-118-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00152\]](#page-117-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00153\]](#page-52-4) [\[CP\\_SWS\\_ISO15118Chrg\\_00154\]](#page-53-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00155\]](#page-54-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00156\]](#page-55-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00157\]](#page-56-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00158\]](#page-56-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00159\]](#page-57-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00160\]](#page-58-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00161\]](#page-59-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00162\]](#page-59-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00163\]](#page-60-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00164\]](#page-61-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00165\]](#page-61-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00166\]](#page-62-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00167\]](#page-63-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00168\]](#page-63-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00169\]](#page-65-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00170\]](#page-66-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00171\]](#page-66-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00172\]](#page-67-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00173\]](#page-68-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00174\]](#page-69-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00175\]](#page-70-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00176\]](#page-70-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00177\]](#page-71-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00178\]](#page-71-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00179\]](#page-72-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00180\]](#page-72-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00181\]](#page-73-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00182\]](#page-74-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00183\]](#page-74-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00184\]](#page-75-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00185\]](#page-76-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00186\]](#page-76-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00187\]](#page-77-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00188\]](#page-77-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00189\]](#page-78-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00190\]](#page-79-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00191\]](#page-79-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00192\]](#page-80-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00193\]](#page-80-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00194\]](#page-81-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00195\]](#page-83-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00196\]](#page-83-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00197\]](#page-84-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00198\]](#page-85-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00199\]](#page-85-3) 5

4

<span id="page-15-0"></span>**[CP\_RS\_ChrgM\_00012]** The ChrgM shall provide callback functions. [\[CP\\_SWS\\_ISO15118Chrg\\_00140\]](#page-96-1)

<span id="page-15-2"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[CP\\_SWS\\_ISO15118Chrg\\_00116\]](#page-52-3)

5

16 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

variables and hardware in a separate initialization

**Requirement Description Satisfied by**

<span id="page-15-3"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be able to initialize

<span id="page-15-1"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software Modules shall only

import the necessary information

function

4

<span id="page-16-5"></span>**[SRS\_BSW\_00310]** API naming convention [\[CP\\_SWS\\_ISO15118Chrg\\_00119\]](#page-93-1)

<span id="page-16-0"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[CP\\_SWS\\_ISO15118Chrg\\_00113\]](#page-49-4)

<span id="page-16-4"></span><span id="page-16-3"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure [\[CP\\_SWS\\_ISO15118Chrg\\_00116\]](#page-52-3) **[SRS\_BSW\_00452]** Classification of runtime errors [\[CP\\_SWS\\_ISO15118Chrg\\_00114\]](#page-49-5) **Table 6.1: Requirements Tracing**

17 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

the enabling/disabling of detection and reporting of

AUTOSAR Basic Software Modules shall be void

specify at least in the description which other

**Requirement Description Satisfied by**

<span id="page-16-1"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software Modules shall check

<span id="page-16-2"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software Modules shall allow

development errors.

<span id="page-16-6"></span>**[SRS\_BSW\_00358]** The return type of init() functions implemented by

<span id="page-16-8"></span>**[SRS\_BSW\_00384]** The Basic Software Module specifications shall

modules they require

<span id="page-16-7"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a configuration structure as single parameter

passed API parameters for validity

AUTOSAR CP R24-11

4 [\[CP\\_SWS\\_ISO15118Chrg\\_00201\]](#page-87-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00202\]](#page-87-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00203\]](#page-88-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00204\]](#page-88-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00205\]](#page-89-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00206\]](#page-89-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00207\]](#page-90-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00208\]](#page-90-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00209\]](#page-91-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00210\]](#page-91-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00211\]](#page-92-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00212\]](#page-92-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00214\]](#page-86-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00122\]](#page-94-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00125\]](#page-95-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00128\]](#page-98-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00131\]](#page-94-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00133\]](#page-97-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00140\]](#page-96-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00141\]](#page-97-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00143\]](#page-99-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00145\]](#page-100-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00146\]](#page-100-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00113\]](#page-49-4)

[\[CP\\_SWS\\_ISO15118Chrg\\_00113\]](#page-49-4)

[\[CP\\_SWS\\_ISO15118Chrg\\_00119\]](#page-93-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00147\]](#page-101-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00148\]](#page-102-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00119\]](#page-93-1)

<span id="page-17-0"></span>**7 Functional specification**

ISO15118–1.

The Charging Manager (ISO15118Chrg) module enables the charging process between the supply equipment (EVSE) and the vehicle (EV), the charging process is based upon the standard [\[2,](#page-9-4) ISO 15118-2], which supports both AC and DC charging with the option of 2 payment methods PnC (plug and charge) and EIM (external identification means). The communication between the EV (electric vehicle) and the EVSE (electric vehicle suppy equipment) is established using two modems on each

The ISO15118Chrg (charging module) is introduced in the AUTOSAR layered architecture as a communication module in the service layer and it controls the charging process using different sets of messages. It provides interfaces to communicate with the upper layer, and the lower layers such as the socket adaptor [\[4,](#page-9-6) Socket Adaptor] and the [\[5,](#page-9-7) PDU Router]. The ISO15118Chrg also communicates with the ethernet state manager [\[6,](#page-9-8) Ethernet State Manager], the basic software mode manager [\[7,](#page-9-9) BSW Mode Manager], the basic software scheduler [\[8,](#page-9-10) RTE] and the [\[9,](#page-9-11) Ecu State Manager].

The process of charging begins when the vehicle plugs itself in the supply equipment, the EVCC (electric vehicle communication controllers) senses a voltage at the CP line, an application software SwC needs to poll this CP line, once a voltage is sensed, the SwC will inform the ISO15118Chrg via the operation [SetCpLineStatus](#page-117-3). This marks the beginning of the charging process. For different states of the CP line, refer to

The EVCC then establishes a data link connection with the SECC, once the data link is established it informs the ISO15118Chrg. The charging interface used in the European Union is the CCS-Type2. The exchange of messages between the vehicle and the supply equipment will take place over the PP and CP lines of the CCS-Type2 connector, and it is called Pilot Line Communication (PLC), the EVCC and the SECC must comply

dThe ISO15118Chrg shall provide service interfaces to the upper layer, through which

18 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

side, these modems are configured as per the HomePlugPHY standard.

<span id="page-17-1"></span>**7.1 Charging Manager (ISO15118Chrg) Overview**

with [\[10,](#page-9-12) ISO 15118-3] for data link connection.

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Status:* DRAFT

The high-level architecture is given in the [Chapter](#page-7-0) [1.](#page-7-0)

<span id="page-17-2"></span>**7.2 Charging Manager General Requirements**

<span id="page-17-3"></span>**[CP\_SWS\_ISO15118Chrg\_00001] General Requirement**

the request and response messages shall be exchanged.c

<span id="page-18-2"></span>**[CP\_SWS\_ISO15118Chrg\_00002] General Requirement**

<span id="page-18-0"></span>**[CP\_SWS\_ISO15118Chrg\_00003] General Requirement**

<span id="page-18-1"></span>**[CP\_SWS\_ISO15118Chrg\_00004] General Requirement**

<span id="page-18-3"></span>**[CP\_SWS\_ISO15118Chrg\_00005] General Requirement**

ceives in the request message from the upper layer.c

dThe ISO15118Chrg shall be able to create the V2G message from the dataPtr it re-

dThe ISO15118Chrg shall implement EXI encoding and decoding as per [\[2,](#page-9-4) ISO

dThe ISO15118Chrg shall implement the V2GTP as per [\[2,](#page-9-4) ISO 15118-2]. The V2GTP

dThe ISO15118Chrg shall provide the following timers with their respecitve timeouts

<span id="page-18-8"></span>• V2G\_EVCC\_CommunicationSetup\_Timer : Communication Setup Timer in the

<span id="page-18-9"></span>• V2G\_EVCC\_CommunicationSetup\_Timeout : Timeout for the Communication

<span id="page-18-5"></span>• V2G\_EVCC\_CableCheck\_Timer : Cable Check Timer in the EVCC

<span id="page-18-6"></span>• V2G\_EVCC\_PreCharge\_Timer : PreCharge Timer in the EVCC

<span id="page-18-7"></span>• V2G\_EVCC\_Ongoing\_Timer : Ongoing Timer in the EVCC

is the timee between a request-response pair.

• V2G\_EVCC\_Precharge\_Timeout : Timeout for the PreCharge Timer

• V2G\_EVCC\_Ongoing\_Timeout : Timeout for Ongoing Timer in the EVCC

<span id="page-18-4"></span>• ISO15118ChrgV2G\_EVCC\_Msg\_Timer : Timer for message request-response

• ISO15118ChrgV2G\_EVCC\_Msg\_Timeout : Timeout for the Message Time. This

19 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

• V2G\_EVCC\_CableCheck\_Timeout : Timeout for the CableCheck Timer

is the standard communication protocol between the EV and the EVSE.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

as per [\[2,](#page-9-4) ISO 15118-2]:

Setup Timer

EVCC

pair.

15118-2].c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00005](#page-13-1)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00008](#page-13-2)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00010](#page-14-1)

<span id="page-19-5"></span>• ISO15118Chrg\_SDPTimer : Timer for SDP message.

<span id="page-19-0"></span>**7.2.1 Transmission of Charging Control Messages**

V2GTP format as mentioned in [\[2,](#page-9-4) ISO15118-2].c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00011](#page-14-2)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00008](#page-13-2)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00011](#page-14-2)

and go to the state [ISO15118Chrg\\_Init](#page-93-2).c

go to the state [ISO15118Chrg\\_Init](#page-93-2).c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

<span id="page-19-1"></span>**[CP\_SWS\_ISO15118Chrg\_00006] General Requirement**

<span id="page-19-3"></span>**[CP\_SWS\_ISO15118Chrg\_00007] General Requirement**

<span id="page-19-2"></span>**[CP\_SWS\_ISO15118Chrg\_00008] General Requirement**

<span id="page-19-4"></span>**[CP\_SWS\_ISO15118Chrg\_00009] General Requirement**

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00008,](#page-13-2) [CP\\_RS\\_ChrgM\\_00005](#page-13-1)

c

• ISO15118Chrg\_SDPTimerTimeout : Timeout for SDP message.

Note: Positive response codes start with 'OK', Negative response codes with 'FAILED'.

dThe ISO15118Chrg shall encode the V2G message into the EXI format, upon successful EXI encoding, the ISO15118Chrg shall then pack this EXI stream into the

dIf there is an error during the EXI encoding operation, then the ISO15118Chrg shall inform the upper layer with an error message and shall stop the charging process and

dThe ISO15118Chrg shall send the V2GTPPDU to the lower layer by calling PduR\_<User:Up>Transmit. The ISO15118Chrg shall also start the timer [ISO15118ChrgV2G\\_EVCC\\_Msg\\_Timer](#page-18-4) when it sends the 'Request' message.c

dIf there is an error during the V2GTP formatting process, then the ISO15118Chrg shall inform the upper layer with an error message and shall stop the V2G session,

20 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-20-0"></span>**7.2.2 Reception of Charging Control Messages**

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00008](#page-13-2)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00008](#page-13-2)

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

• Discard the received PDU,

ISO15118Chrg shall:

c

c

<span id="page-20-1"></span>**[CP\_SWS\_ISO15118Chrg\_00010] General Requirement**

<span id="page-20-2"></span>**[CP\_SWS\_ISO15118Chrg\_00011] General Requirement**

timeouts are respected, then the ISO15118Chrg shall:

• Reset the timer [ISO15118ChrgV2G\\_EVCC\\_Msg\\_Timer](#page-18-4),

• Send the complete message (header + payload) to the upper layer,

• Decode received EXI encoded message,

• Wait for the next message to be triggered

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00008](#page-13-2)

<span id="page-20-3"></span>**[CP\_SWS\_ISO15118Chrg\_00012] General Requirement**

• Inform the upper layer with an error message,

• Stop the charging process an go to state [Init](#page-23-2),

• Reset the timer [V2G\\_EVCC\\_CableCheck\\_Timer](#page-18-5),

• Reset the timer [V2G\\_EVCC\\_PreCharge\\_Timer](#page-18-6),

• Reset the timer [V2G\\_EVCC\\_Ongoing\\_Timer](#page-18-7),

• Delete the SECC IP address and Port Number

• Reset the timer [ISO15118ChrgV2G\\_EVCC\\_Msg\\_Timer](#page-18-4),

• Close the TCP-TLS connection by calling SoAd\_CloseSoCon,

• Release the IP address by calling SoAd\_ReleaseIpAddrAssignment,

21 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

dUpon reception of message from the lower layer, the ISO15118Chrg shall perform header checks in accordance with the V2GTP as mentioned in [\[2,](#page-9-4) ISO15118-2].c

dIf the header checks are successful and the response code starts with 'OK', and all

dIf timeouts are respected and the header checks are unsuccessful then the

<span id="page-21-0"></span>**[CP\_SWS\_ISO15118Chrg\_00013] General Requirement**

dIf the header checks are successful, all timeouts are respected, and response code

*Status:* DRAFT

• Discard the received PDU,

*Status:* DRAFT

• Discard the received PDU,

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00008](#page-13-2)

dIf any timer exceeds its respective timeout, then:

• Inform the upper layer with an error message,

• Stop the charging process and go to state [Init](#page-23-2),

• Reset the timer [V2G\\_EVCC\\_CableCheck\\_Timer](#page-18-5),

• Reset the timer [V2G\\_EVCC\\_PreCharge\\_Timer](#page-18-6),

• Reset the timer [V2G\\_EVCC\\_Ongoing\\_Timer](#page-18-7),

• Delete the SECC IP address and Port Number

• Reset the timer [ISO15118ChrgV2G\\_EVCC\\_Msg\\_Timer](#page-18-4),

• Close the TCP-TLS connection by calling SoAd\_CloseSoCon,

• Release the IP address by calling SoAd\_ReleaseIpAddrAssignment,

22 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

c

c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00008](#page-13-2)

starts with 'FAILED' then the ISO15118Chrg shall:

• Inform the upper layer with an error message,

• Stop the charging process and go to state [Init](#page-23-2),

• Reset the timer [V2G\\_EVCC\\_CableCheck\\_Timer](#page-18-5),

• Reset the timer [V2G\\_EVCC\\_PreCharge\\_Timer](#page-18-6),

• Reset the timer [V2G\\_EVCC\\_Ongoing\\_Timer](#page-18-7),

• Delete the SECC IP address and Port Number

<span id="page-21-1"></span>**[CP\_SWS\_ISO15118Chrg\_00014] General Requirement**

• Reset the timer [ISO15118ChrgV2G\\_EVCC\\_Msg\\_Timer](#page-18-4),

• Close the TCP-TLS connection by calling SoAd\_CloseSoCon,

• Release the IP address by calling SoAd\_ReleaseIpAddrAssignment,

<span id="page-22-1"></span>**[CP\_SWS\_ISO15118Chrg\_00217] General Requirement**

<span id="page-22-2"></span>**[CP\_SWS\_ISO15118Chrg\_00218] General Requirement**

<span id="page-22-0"></span>**[CP\_SWS\_ISO15118Chrg\_00219] General Requirement**

ISO15118Chrg shall report errors to the upper layer.c

dThe ISO15118Chrg provides the operation [StateParams](#page-115-0) using which, the states of

dUsing the operations [SessionSetupParams](#page-114-0) and [SessionStopParams](#page-114-1), the charg-

dISO15118Chrg provides the operation [ErrorNotification](#page-108-0), using which the

23 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00012](#page-15-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00012](#page-15-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00011](#page-14-2)

ing session shall be started or stopped.c

the ISO15118Chrg shall be controlled.c

<span id="page-23-0"></span>**7.3 ISO15118Chrg Connection Setup**

**Figure 7.1: ISO15118ChrgStateMachine**

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00001,](#page-13-3) [CP\\_RS\\_ChrgM\\_00002,](#page-13-4) [CP\\_RS\\_ChrgM\\_00003](#page-13-5)

dThe ISO15118Chrg controls the state machine as given in Figure which shall contain

<span id="page-23-4"></span>• Discovering SECC : ISO15118Chrg establishing UDP connection and discover-

24 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-23-3"></span>• Assigning IP address : Initiates the process of assigning IP address..

<span id="page-23-1"></span>**[CP\_SWS\_ISO15118Chrg\_00015] General Requirement**

<span id="page-23-2"></span>• Init : Initialization of the ISO15118Chrg module.

ing the SECC IP address and Port number.

*Status:* DRAFT

the following states:

<span id="page-24-3"></span>• Establishing TCP-TLS : ISO15118Chrg establishing TCP-TLS connection.

dThe ISO15118Chrg shall move to the state [Init](#page-23-2) when a call to [ISO15118Chrg\\_-](#page-93-2)

• [ISO15118Chrg\\_DataLinkIndication](#page-94-2) is called with

• The operation [SetChargeState](#page-116-2) is called with parameter StateMachine control

• [ISO15118Chrg\\_V2GTpLocalIpAddrAssignmentChg](#page-96-2) returns

then, the ISO15118Chrg shall move to the state [Discovering SECC](#page-23-4) by calling SoAd\_OpenSoCon to open a UDP socket and wait for the response toSoAd-SoConModeChg. If SoAdSoConModeChg returns 'SOAD\_SOCON\_ONLINE', then the ISO15118Chrg shall send a SDP request message using the source port as V2G\_UDP\_SDP\_CLIENT and the destination port as V2G\_UDP\_SDP\_SERVER. The socket connection referenced by the parame-

25 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

then, the ISO15118Chrg shall move to the state [Assigning IP Address](#page-23-3) by calling SoAd\_RequestIpAddrAssignment with parameters SoConId which the ISO15118Chrg shall get from [ISO15118ChrgSoAdSocketConnectionRef](#page-133-1), Type, LocalIpAddrPtr, Netmask and DefaultRouterPtr. The ISO15118Chrg shall start the

<span id="page-24-4"></span>• Establishing V2G Session : ISO15118Chrg establishing V2G session.

<span id="page-24-5"></span>• V2G Session Ongoing : ISO15118Chrg in V2G session.

<span id="page-24-2"></span>**[CP\_SWS\_ISO15118Chrg\_00016] General Requirement**

<span id="page-24-0"></span>**[CP\_SWS\_ISO15118Chrg\_00017] General Requirement**

*Status:* DRAFT

*Status:* DRAFT

[Init](#page-93-2) is made.c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00001](#page-13-3)

set to 'ISO15118\_START',

*Status:* DRAFT

dWhile the ISO15118Chrg is in the state [Init](#page-23-2), if:

'ETHTRCV\_LINK\_STATE\_ACTIV', and

timer [V2G\\_EVCC\\_CommunicationSetup\\_Timer](#page-18-8).c

'TCPIP\_IPADDR\_STATE\_ASSIGNED',

<span id="page-24-1"></span>**[CP\_SWS\_ISO15118Chrg\_00018] General Requirement**

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00001,](#page-13-3) [CP\\_RS\\_ChrgM\\_00002](#page-13-4)

dWhile the ISO15118Chrg is in the state [Assigning IP Address](#page-23-3), if:

c

<span id="page-24-6"></span>• V2G Session Paused : ISO15118Chrg pausing V2G session.

ter [ISO15118ChrgV2GUdpSdpClientRef](#page-129-0) shall be configured with the ports

V2G\_UDP\_SDP\_CLIENT, V2G\_UDP\_SDP\_SERVER as per [\[2,](#page-9-4) ISO 15118-2].c

dThe ISO15118Chrg shall use a separate UDP packet for each request message.c

dThe ISO15118Chrg shall wait for at least 250ms after sending each SDP request message, the timer [ISO15118Chrg\\_SDPTimer](#page-19-5) shall be implemented for this. After this timer expires, a new SDP request message shall be sent and the counter shall be

• [ISO15118Chrg\\_V2GTpLocalIpAddrAssignmentChg](#page-96-2) Does not return

• [V2G\\_EVCC\\_CommunicationSetup\\_Timer](#page-18-8) Exceeds the [V2G\\_EVCC\\_Commu-](#page-18-9)

then, the ISO15118Chrg shall stop the charging process and move to the state [Init](#page-23-2).

then, the ISO15118Chrg shall move to the state [Establishing TCP-TLS](#page-24-3) by calling SoAd\_OpenSoCon to open a TCP socket and wait for the response to SoAdSo-ConModeChg. If, SoAdSoConModeChg returns 'SOAD\_SOCON\_ONLINE', then the

26 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

The ISO15118Chrg shall also inform the upper layer with an error message.c

• [ISO15118Chrg\\_DataLinkIndication](#page-94-2) States 'ETHTRCV\_LINK\_STATE\_INACTIV',

<span id="page-25-3"></span>**[CP\_SWS\_ISO15118Chrg\_00076] General Requirement**

<span id="page-25-1"></span>**[CP\_SWS\_ISO15118Chrg\_00019] General Requirement**

<span id="page-25-0"></span>**[CP\_SWS\_ISO15118Chrg\_00020] General Requirement**

dWhile the ISO15118Chrg is in the state [Assigning IP Address](#page-23-3), if:

• SoAdSoConModeChg Returns 'SOAD\_SOCON\_OFFLINE'

• Operation [SetCpLineStatus](#page-117-3) returns 'INACTIVE', or

<span id="page-25-2"></span>**[CP\_SWS\_ISO15118Chrg\_00021] General Requirement**

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00002,](#page-13-4) [CP\\_RS\\_ChrgM\\_00003](#page-13-5)

dWhile the ISO15118Chrg is in the state [Discovering SECC](#page-23-4), if:

• A valid SECC IP address and Port Number are received

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

incremented.c

or

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00002](#page-13-4)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00002](#page-13-4)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00001](#page-13-3)

[nicationSetup\\_Timeout](#page-18-9), or

'TCPIP\_IPADDR\_STATE\_ASSIGNED', or

ISO15118Chrg shall establish a TLS connection over this TCP socket and close the

• [V2G\\_EVCC\\_CommunicationSetup\\_Timer](#page-18-8) Exceeds the [V2G\\_EVCC\\_Commu-](#page-18-9)

• Release the IP address by calling SoAd\_ReleaseIpAddrAssignment,

dThe ISO15118Chrg shall only support the message set EIM if TLS is not available.

then, then the ISO15118Chrg shall trigger the message 'SupportedAppProtocolReq' [t](#page-24-4)o initiate the establishment of the V2G session and go to the state [Establishing](#page-24-4)

27 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

• [ISO15118Chrg\\_DataLinkIndication](#page-94-2) States 'ETHTRCV\_LINK\_STATE\_INACTIV',

previous UDP connection by calling SoAd\_CloseSoCon.c

<span id="page-26-0"></span>**[CP\_SWS\_ISO15118Chrg\_00022] General Requirement**

dWhile the ISO15118Chrg is in the state [Discovering SECC](#page-23-4), if:

• Operation [SetCpLineStatus](#page-117-3) returns 'INACTIVE', or

• Close the UDP socket by calling SoAd\_CloseSoCon,

• Stop the charging process by going to the state [Init](#page-23-2),

• Inform the upper layer with an error message

<span id="page-26-2"></span>**[CP\_SWS\_ISO15118Chrg\_00078] General Requirement**

<span id="page-26-1"></span>**[CP\_SWS\_ISO15118Chrg\_00023] General Requirement**

• TCP-TLS connection was succesfully established,

TLS comptibility can be checked in the SDP response message.c

dWhile the ISO15118Chrg is in the state [Establishing TCP-TLS](#page-24-3), if:

• A valid SECC IP address and Port Number are not received, or

*Status:* DRAFT

• SDP header checks fail, or

then, the ISO15118Chrg shall:

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00003](#page-13-5)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00003](#page-13-5)

or

c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00002](#page-13-4)

• TLS versions are not compatible, or

[nicationSetup\\_Timeout](#page-18-9), or

[V2G Session](#page-24-4). The ISO15118Chrg shall start the timer [ISO15118ChrgV2G\\_EVCC\\_-](#page-18-4)

• [V2G\\_EVCC\\_CommunicationSetup\\_Timer](#page-18-8) Exceeds the [V2G\\_EVCC\\_Commu-](#page-18-9)

• Release the IP address by calling SoAd\_ReleaseIpAddrAssignment,

dThe ISO15118Chrg shall ensure that if a previously established TLS session is switched off, then the charging process shall stop. The user shall be notified with

dDuring the TLS handhshake process, the received SECC certificate or certificate chain shall be verified by calling KeyM\_VerifyCertificate as mentioned in [\[11,](#page-9-13)

28 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

• [ISO15118Chrg\\_DataLinkIndication](#page-94-2) States 'ETHTRCV\_LINK\_STATE\_INACTIV',

[Msg\\_Timer](#page-18-4) when this message is triggered.c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00003](#page-13-5)

[nicationSetup\\_Timeout](#page-18-9), or

then, then the ISO15118Chrg shall:

*Status:* DRAFT

*Status:* DRAFT

an error message.c

KeyManager].c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00003](#page-13-5)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00007](#page-13-6)

*Status:* DRAFT

or

c

<span id="page-27-0"></span>**[CP\_SWS\_ISO15118Chrg\_00024] General Requirement**

• TCP-TLS connection could not be established, or

• Operation [SetCpLineStatus](#page-117-3) returns 'INACTIVE', or

• Close the TCP socket by calling SoAd\_CloseSoCon,

• Stop the charging process by going to the state [Init](#page-23-2),

• Inform the upper layer with an error message

<span id="page-27-1"></span>**[CP\_SWS\_ISO15118Chrg\_00079] General Requirement**

<span id="page-27-2"></span>**[CP\_SWS\_ISO15118Chrg\_00080] General Requirement**

dWhile the ISO15118Chrg is in the state [Establishing TCP-TLS](#page-24-3), if:

<span id="page-28-2"></span>**[CP\_SWS\_ISO15118Chrg\_00081] General Requirement**

<span id="page-28-3"></span>**[CP\_SWS\_ISO15118Chrg\_00082] General Requirement**

<span id="page-28-0"></span>**[CP\_SWS\_ISO15118Chrg\_00025] General Requirement**

• Close the TCP socket by calling SoAd\_CloseSoCon,

• Stop the charging process by going to the state [Init](#page-23-2),

• Inform the upper layer with an error message

<span id="page-28-1"></span>**[CP\_SWS\_ISO15118Chrg\_00026] General Requirement**

• Close the TCP socket by calling SoAd\_CloseSoCon,

• Stop the charging process by going to the state [Init](#page-23-2),

• Inform the upper layer with an error message

dDuring the TLS handhshake a list of all supported V2G root certificates shall be sent

dDuring the TLS handhshake, encryption and decryption mechanism shall be applied

dWhile in the state [Establishing V2G Session](#page-24-4), if the response message 'SupportedAppProtocolRes' is returned with 'Ok', then the ISO15118Chrg shall trigger the next message 'SessionSetupReq' and shall wait for the response. If the response 'SupportedAppProtocolRes' is returned with 'FAILED' then the ISO15118Chrg shall:

• Release the IP address by calling SoAd\_ReleaseIpAddrAssignment,

dWhile in the state [Establishing V2G Session](#page-24-4), if the response message 'SessionSetupRes' is returned with 'Ok', then a call to the message 'ServiceDetailReq' shall take the ISO15118Chrg to the state [V2G Session Ongoing](#page-24-5). If the response

'SessionSetupRes' is returned with 'FAILED' then the ISO15118Chrg shall:

• Release the IP address by calling SoAd\_ReleaseIpAddrAssignment,

29 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00004](#page-13-7)

as mentioned in [\[2,](#page-9-4) ISO-15118-2].c

to the SECC.c

c

c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00007](#page-13-6)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00007](#page-13-6)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00004](#page-13-7)

<span id="page-29-2"></span>**[CP\_SWS\_ISO15118Chrg\_00215] General Requirement**

<span id="page-29-3"></span>**[CP\_SWS\_ISO15118Chrg\_00216] General Requirement**

<span id="page-29-4"></span>**[CP\_SWS\_ISO15118Chrg\_00220] General Requirement**

<span id="page-29-0"></span>**7.4 ISO15118Chrg Charging Control Messages**

dThe ISO15118Chrg shall acquire SLAC information using the operation [Slac-](#page-114-2)

dThe ISO15118Chrg shall acquire SECC and TLS related information using the oper-

dUsing the operation [SupportedAppProtocolParams](#page-115-1), the supportedAppProtocol

The ISO15118Chrg has two sets of messages to control AC and DC charging. It also offers two different sets of messages depending on whether EiM or PnC is selected as

30 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Status:* DRAFT

*Status:* DRAFT

ation [SeccConnectionParams](#page-112-0).c

*Status:* DRAFT

parameters shall be fetched.c

<span id="page-29-1"></span>**7.4.1 General Control Messages**

The message set for AC charging EiM is as follows:

a payment method.

[StateParams](#page-114-2).c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00002](#page-13-4)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00003](#page-13-5)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00004](#page-13-7)

**Figure 7.2: AC EIM**

31 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

The message set for AC charging PnC is as follows:

**Figure 7.3: AC PNC**

dThrough the operation [ServiceDiscoveryParams](#page-113-0), the message 'ServiceDis[c](#page-24-5)overyReq' shall be triggered while the ISO15118Chrg is in the state [V2G](#page-24-5)

32 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-31-0"></span>**[CP\_SWS\_ISO15118Chrg\_00027] General Requirement**

*Status:* DRAFT

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

[Session Ongoing](#page-24-5). Then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The

dUpon reception of the response message 'ServiceDiscoveryRes', the ISO15118Chrg shall proceed per the requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3),

dOnce the message 'ServiceDiscoveryRes' has been processed succesfully, a call to the operation [ServiceDetailParams](#page-112-1), shall trigger the message 'ServiceDetailReq'. Then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The

dUpon reception of the response message 'ServiceDetailRes', the ISO15118Chrg shall proceed per the requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3),

dThe message 'ServiceDetailReq' shall be triggered again if further ServiceDetailReq

Note: If the EVSE does not offer a list of services, then the message 'ServiceDetailReq'

33 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

[\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1).c

[\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1).c

ISO15118Chrg shall wait for the response message.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

<span id="page-32-0"></span>**[CP\_SWS\_ISO15118Chrg\_00028] General Requirement**

<span id="page-32-1"></span>**[CP\_SWS\_ISO15118Chrg\_00029] General Requirement**

ISO15118Chrg shall wait for the response message.c

<span id="page-32-2"></span>**[CP\_SWS\_ISO15118Chrg\_00030] General Requirement**

<span id="page-32-3"></span>**[CP\_SWS\_ISO15118Chrg\_00031] General Requirement**

shall be skipped and the next message shall be triggered.

are necessary to retrieve the detailed information from the SECC.c

<span id="page-33-0"></span>**[CP\_SWS\_ISO15118Chrg\_00032] General Requirement**

<span id="page-33-1"></span>**[CP\_SWS\_ISO15118Chrg\_00033] General Requirement**

<span id="page-33-2"></span>**[CP\_SWS\_ISO15118Chrg\_00034] General Requirement**

ISO15118Chrg shall wait for the response message.c

<span id="page-33-3"></span>**[CP\_SWS\_ISO15118Chrg\_00035] General Requirement**

dOnce the message 'ServiceDetailRes' or 'ServiceDiscoveryReq' has been processed succesfully, the a call to the operation [PaymentServiceSelection-](#page-109-0)[Params](#page-109-0), shall trigger the message 'PaymentServiceSelectionReq'. Then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The ISO15118Chrg shall wait for the response

dUpon reception of the response message 'PaymentServiceSelection-Res', the ISO15118Chrg shall proceed per the requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0),

dIf the the payment option is 'AC Charging PnC or DC Charging PnC' and there is no intention to use message sets 'CertificateInstallationReq' and 'CertificateUpdateReq', then the message 'PaymentDetailsReq' shall be triggered through the operation [PaymentDetailsParams](#page-109-1). Then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The

dUpon reception of the response message 'PaymentDetailRes', the ISO15118Chrg shall proceed per the requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3),

34 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

[\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1).c

*Status:* DRAFT

*Status:* DRAFT

[\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1).c

*Status:* DRAFT

*Status:* DRAFT

message.c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

<span id="page-34-1"></span>**[CP\_SWS\_ISO15118Chrg\_00036] General Requirement**

ISO15118Chrg shall wait for the response message.c

<span id="page-34-0"></span>**[CP\_SWS\_ISO15118Chrg\_00086] General Requirement**

<span id="page-34-2"></span>**[CP\_SWS\_ISO15118Chrg\_00037] General Requirement**

message 'PaymentDetailsReq' shall then be triggered.c

<span id="page-34-4"></span>**[CP\_SWS\_ISO15118Chrg\_00090] General Requirement**

<span id="page-34-3"></span>**[CP\_SWS\_ISO15118Chrg\_00038] General Requirement**

dUpon succesfully processing the response message 'PaymentServiceSelectionRes', the message 'CertificateInstallationReq' shall be triggered by the ISO15118Chrg itself, if the response message 'ServiceDetailRes' indicated that Certificate Installation is available and if the message set 'Certificate Installation' is to be used. Then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The

dThe ISO15118Chrg shall digitally sign all fields of the EXI encoded message 'Certifi-

dUpon reception of the message 'CertificateInstalltionRes' the ISO15118Chrg shall proceed per the requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1). Then the

dThe ISO15118Chrg shall decrypt the field ContractSignatureEncryptedPrivateKey in the response message 'CertificateInstallationRes' by calling Csm\_Decrypt of the [\[12,](#page-9-14)

dUpon succesfully processing the response message 'PaymentServiceSelectionRes', the the message 'CertificateUpdateReq' shall be triggered by the ISO15118Chrg itself, if the response message 'ServiceDetailRes' indicated that Certificate Update is available and if the message set 'Certificate Update' is to be used. Then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3),

35 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

cateInstallationReq' using the signature from the OEM provisioning certificate.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

CryptoServiceManager].c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00006](#page-13-8)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

[\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The

dThe ISO15118Chrg shall digitally sign all fields of the EXI encoded message 'Certifi-

dUpon reception of the message 'CertificateUpdateRes' the ISO15118Chrg shall proceed per the requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1). Then the

dThe ISO15118Chrg decrypt the field ContractSignatureEncryptedPrivateKey in the response message 'CertificateUpdateRes' by calling Csm\_Decrypt of the [\[12,](#page-9-14) Cryp-

dAfter succesfully processing the message 'PaymentDetailRes', the message 'AuthorizationReq' shall be triggered through the operation [Autho](#page-103-4)[rizationParams](#page-103-4). Then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The

dThe ISO15118Chrg shall digitally sign all fields of the EXI encoded message 'AuthorizationReq' by using Csm\_SignatureGenerate of the [\[12,](#page-9-14) CryptoServiceMan-

36 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

ISO15118Chrg shall wait for the response message.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

ager].c

toServiceManager].c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00006](#page-13-8)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

message 'PaymentDetailsReq' shall be triggered.c

<span id="page-35-4"></span>**[CP\_SWS\_ISO15118Chrg\_00085] General Requirement**

<span id="page-35-1"></span>**[CP\_SWS\_ISO15118Chrg\_00039] General Requirement**

<span id="page-35-0"></span>**[CP\_SWS\_ISO15118Chrg\_00089] General Requirement**

<span id="page-35-2"></span>**[CP\_SWS\_ISO15118Chrg\_00040] General Requirement**

ISO15118Chrg shall wait for the response message.c

<span id="page-35-3"></span>**[CP\_SWS\_ISO15118Chrg\_00084] General Requirement**

cateUpdateReq' using the signature from the contract certificate.c

<span id="page-36-0"></span>**[CP\_SWS\_ISO15118Chrg\_00041] General Requirement**

<span id="page-36-1"></span>**[CP\_SWS\_ISO15118Chrg\_00042] General Requirement**

<span id="page-36-2"></span>**[CP\_SWS\_ISO15118Chrg\_00043] General Requirement**

ISO15118Chrg shall wait for the response message.c

<span id="page-36-3"></span>**[CP\_SWS\_ISO15118Chrg\_00044] General Requirement**

dUpon reception of the response message 'AuthorizationRes', the ISO15118Chrg shall proceed per the requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3),

dThe ISO15118Chrg shall trigger the timer [V2G\\_EVCC\\_Ongoing\\_Timer](#page-18-7) if the paramater EVSEProcessing is set to Ongoing upon reception of the first 'AuthorizationRes'

dIf the parameter EVSEProcessing is set to Finished in the response message 'AuthorizationRes' and the response message was succesfully processed, then the message 'ChargeParameterDiscoveryReq' shall be triggered through the operation [ChargePa](#page-104-0)[rameterDiscoveryParams](#page-104-0). Then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The

dIf the parameter EVSEProcessing is set to Finished in the response message 'AuthorizationRes', and the response message was succesfully processed as per the requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1), then the message 'ChargeParameterDiscoveryReq' shall be triggered through the operation [ChargeParameterDiscoveryParams](#page-104-0). Then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The ISO15118Chrg shall wait for the response

37 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

[\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1).c

message, and wait for parameter EVSEProcessing equal to Finished.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

message.c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

<span id="page-37-1"></span>**[CP\_SWS\_ISO15118Chrg\_00045] General Requirement**

<span id="page-37-2"></span>**[CP\_SWS\_ISO15118Chrg\_00046] General Requirement**

<span id="page-37-0"></span>**[CP\_SWS\_ISO15118Chrg\_00091] General Requirement**

<span id="page-37-3"></span>**[CP\_SWS\_ISO15118Chrg\_00047] General Requirement**

<span id="page-37-4"></span>**[CP\_SWS\_ISO15118Chrg\_00048] General Requirement**

dIf the parameter EVSEProcessing is set to Ongoing in the response message 'AuthorizationRes', and the response message was succesfully processed as per the requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1), then the request message 'AuthorizationReq' shall be triggered again. The consecutive 'AuthorizationReq' messages shall be sent without a Signature, Id and GenChallenge.c

dUpon reception of the message 'ChargeParameterDiscoveryRes', the ISO15118Chrg shall proceed as per requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3),

dThe ISO15118Chrg shall verify the digital signature in the message 'ChargeParameterDiscoveryRes' using Csm\_SignatureVerify of the [\[12,](#page-9-14) CryptoServiceManager].c

dThe ISO15118Chrg shall trigger the timer [V2G\\_EVCC\\_Ongoing\\_Timer](#page-18-7) if the paramater EVSEProcessing is set to Ongoing upon reception of the first 'ChargeParameter-DiscoveryRes' message, and wait for parameter EVSEProcessing equal to Finished.c

dIf the parameter EVSEProcessing is set to Ongoing in the response message 'ChargeParameterDiscoveryRes', and the response message was succesfully processed as per the requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1), then the

38 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

request message 'ChargeParameterDiscoveryReq' shall be triggered again.c

[\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1).c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00007](#page-13-6)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

Note: Till here message sequence is same for AC and DC.

<span id="page-38-1"></span>**[CP\_SWS\_ISO15118Chrg\_00049] General Requirement**

ISO15118Chrg shall wait for the response message.c

<span id="page-38-2"></span>**[CP\_SWS\_ISO15118Chrg\_00050] General Requirement**

<span id="page-38-3"></span>**[CP\_SWS\_ISO15118Chrg\_00051] General Requirement**

dIf the parameter EVSEProcessing is set to Finished in the response message 'ChargeParameterDiscoveryRes', and the response message was succesfully processed as per the requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1), then the request message 'PowerDeliveryReq' shall be triggered through the operation [PowerDeliveryParams](#page-110-0). Then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The

dUpon reception of the message 'PowerDeliveryRes', the ISO15118Chrg shall proceed as per requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1). If the response message is succesfully processed, then the message 'ChargeStatusReq' shall be triggered through the operation [ChargingStatusParams](#page-105-0). Then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The ISO15118Chrg shall wait for the response

dUpon reception of the message 'ChargeStatusRes', the ISO15118Chrg shall proceed as per requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1). If the the response message is succesfully processed, then message 'MeteringReceiptReq' shall be triggered by the ISO15118Chrg itself, given that that parameter ReceiptRequired was set to TRUE in the response message 'ChargeStatusRes', if the parameter

39 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-38-0"></span>**7.4.1.1 Control Messages for AC Charging**

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

message.c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

ReceiptRequired was set to FALSE, then the message 'ChargeStatusReq' shall be

dUpon reception of the message 'MeteringReceiptRes', the ISO15118Chrg shall proceed as per requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1). The message 'ChargeStatusReq' shall be triggered again. The ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The

dAfter succesfully processing the response message 'ChargeStatusRes', the message 'PowerDeliveryReq' shall be triggered with the parameter ChargeProgress set to STOP,

dIf the message 'PowerDeliveryReq' was triggered with parameter Charge-Progress set to STOP, then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The ISO15118Chrg shall wait for the response message. Upon reception and succesful processing of the response 'PowerDeliveryRes' message as per [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1), then request message 'SesssionStopReq'

40 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-39-0"></span>**[CP\_SWS\_ISO15118Chrg\_00052] General Requirement**

ISO15118Chrg shall wait for the response message.c

<span id="page-39-1"></span>**[CP\_SWS\_ISO15118Chrg\_00053] General Requirement**

<span id="page-39-2"></span>**[CP\_SWS\_ISO15118Chrg\_00054] General Requirement**

sent again.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

if the charging process is to be STOPPED.c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

shall be trigegred to stop the AC charging process.c

Note: The following requirements are for EV initiated renegotiation.

<span id="page-40-1"></span>**[CP\_SWS\_ISO15118Chrg\_00055] General Requirement**

<span id="page-40-2"></span>**[CP\_SWS\_ISO15118Chrg\_00056] General Requirement**

<span id="page-40-3"></span>**[CP\_SWS\_ISO15118Chrg\_00057] General Requirement**

Note: The following requirements are for EVSE initiated renegotiation.

dAfter succesfully processing the response message 'ChargeStatusRes', the charge profile can be renegotiated by sending the request message 'PowerDeliveryReq' with

dAfter succesfully processing the response message 'MeteringReceiptRes', the charge profile can be reneogtiated by sending the request message 'PowerDeliveryReq' with

dAfter succesfully processing the response message 'ChargeStatusRes', if the parameter EVSENotification in EVSEStatus was set to Renegotiate, the renegotiatiation of the charge profile shall happen by sending the request message 'PowerDeliveryReq' with parameter ChargeProgess set to Renegotiate within the number of seconds pro-

41 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

vided in NotificationMaxDelay.c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

parameter ChargeProgess set to Renegotiate.c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

parameter ChargeProgess set to Renegotiate.c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

<span id="page-40-0"></span>**7.4.1.2 Control Messages for DC Charging**

The message set for DC charging EiM is as follows:

**Figure 7.4: DC EIM**

42 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

The message set for DC charging PnC is as follows:

**Figure 7.5: DC PNC**

43 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-43-0"></span>**[CP\_SWS\_ISO15118Chrg\_00058] General Requirement**

ISO15118Chrg shall wait for the response message.c

<span id="page-43-1"></span>**[CP\_SWS\_ISO15118Chrg\_00059] General Requirement**

<span id="page-43-2"></span>**[CP\_SWS\_ISO15118Chrg\_00060] General Requirement**

<span id="page-43-3"></span>**[CP\_SWS\_ISO15118Chrg\_00061] General Requirement**

<span id="page-43-4"></span>**[CP\_SWS\_ISO15118Chrg\_00062] General Requirement**

sending the first request message 'CableCheckReq'.c

dAfter succesfully processing the response message 'ChargeParameterDiscoveryRes', the message 'CableCheckReq' shall be triggered through the operation [CableCheckParams](#page-104-1). Then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The

dUpon reception of the message 'CableCheckRes', the ISO15118Chrg shall proceed as per requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1). If the response message is succesfully processed, and if it contains the parameter EVSEProcessing set to Ongoing, then the message 'CableCheckReq' shall be sent

dThe ISO15118Chrg shall trigger the timer [V2G\\_EVCC\\_Ongoing\\_Timer](#page-18-7) if the paramater EVSEProcessing is set to Ongoing upon reception of the first 'CableCheckRes'

dThe ISO15118Chrg shall trigger the timer [V2G\\_EVCC\\_CableCheck\\_Timer](#page-18-5) when

dUpon reception of the message 'CableCheckRes', the ISO15118Chrg shall proceed as per requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1). If the response message is succesfully processed, and if it contains the parameter EVSEProcessing set to Finished, then the message 'PreChargeReq' shall be triggered through

44 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

message, and wait for parameter EVSEProcessing equal to Finished.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

again.c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

the operation [PreChargeParams](#page-111-0). Then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The

dUpon reception of the message 'PreChargeRes', the ISO15118Chrg shall proceed as per requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1). If the message is succesfully processed and the response contains the paramater EVSEPresentVoltage which does not fulfill the threshold requirement of the EV, then the

dThe ISO15118Chrg shall trigger the timer [V2G\\_EVCC\\_PreCharge\\_Timer](#page-18-6) when sending the request message 'PreChargeReq' for the first time. The ISO15118Chrg shall only process the response message if the response indicates that EVSE output voltage has been adjusted to EV RESS voltage, else the ISO15118Chrg shall discard

dUpon reception of the message 'PreChargeRes', the ISO15118Chrg shall proceed as per requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1). If the message is succesfully processed and the response contains the paramater EVSEPresentVoltage which fulfills the threshold requirement of the EV, then the message 'PowerDeliveyReq' shall be triggered through the operation [Pow](#page-110-0)[erDeliveryParams](#page-110-0). Then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The

45 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

ISO15118Chrg shall wait for the response message.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

message 'PreChargeReq' shall be sent again.c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

the response and stop the V2G session.c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

<span id="page-44-0"></span>**[CP\_SWS\_ISO15118Chrg\_00063] General Requirement**

<span id="page-44-1"></span>**[CP\_SWS\_ISO15118Chrg\_00064] General Requirement**

<span id="page-44-2"></span>**[CP\_SWS\_ISO15118Chrg\_00065] General Requirement**

ISO15118Chrg shall wait for the response message.c

<span id="page-45-0"></span>**[CP\_SWS\_ISO15118Chrg\_00066] General Requirement**

<span id="page-45-1"></span>**[CP\_SWS\_ISO15118Chrg\_00067] General Requirement**

ISO15118Chrg shall wait for the response message.c

<span id="page-45-3"></span>**[CP\_SWS\_ISO15118Chrg\_00087] General Requirement**

<span id="page-45-2"></span>**[CP\_SWS\_ISO15118Chrg\_00068] General Requirement**

dUpon reception of the message 'PowerDeliveryRes', the ISO15118Chrg shall proceed as per requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1). If the message is succesfully processed then the message 'CurrentDemandReq' shall be triggered through the operation [CurrentDemandParams](#page-106-0). Then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The ISO15118Chrg shall wait for the response

dUpon reception of the message 'CurrentDemandRes', the ISO15118Chrg shall proceed as per requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1). If the message is succesfully processed and the response contains the parameter MeteringReceipt set to TRUE, then the message 'MeteringReceiptReq' shall be triggered by the ISO15118Chrg itself. Then the ISO15118Chrg shall proceed as per requirements [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) to [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4). The

dThe ISO15118Chrg shall digitally sign all fields of the EXI encoded message 'MeteringReceiptReq' by using Csm\_SignatureGenerate of the [\[12,](#page-9-14) CryptoServiceMan-

dUpon reception of the message 'CurrentDemandRes', the ISO15118Chrg shall proceed as per requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1). If the message is succesfully processed and the response contains the parameter Meter-

46 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

message.c

ager].c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

ingReceipt set to FALSE and if the charging process is to be continued, then the

dUpon reception of the message 'MeteringReceiptRes', the ISO15118Chrg shall proceed as per requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1). If the message is succesfully processed if the charging process is to be continued, then the

dUpon reception of the message 'MeteringReceiptRes', the ISO15118Chrg shall proceed as per requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1). If the message is succesfully processed if the charging process is to be stopped, then the message 'PowerDeliveryReq' with the parameter ChargeProgress set to STOP shall

dUpon reception of the message 'CurrentDemandRes', the ISO15118Chrg shall proceed as per requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1). If the message is succesfully processed if the charging process is to be stopped, then the message 'PowerDeliveryReq' with the parameter ChargeProgress set to STOP shall

dUpon reception of the message 'PowerDeliveryRes' to the previous 'PowerDeliveryReq' with ChargeProgress set to STOP, the message 'WeldingDetectionReq' shal be triggered through the operation [WeldingDetectionParams](#page-115-2) if welding detection

47 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

is to be performed, else the message 'SessionStopReq' shall be triggered.c

message 'CurrentDemandReq' shall be triggered again.c

<span id="page-46-0"></span>**[CP\_SWS\_ISO15118Chrg\_00069] General Requirement**

message 'CurrentDemandReq' shall be triggered again.c

<span id="page-46-1"></span>**[CP\_SWS\_ISO15118Chrg\_00070] General Requirement**

<span id="page-46-2"></span>**[CP\_SWS\_ISO15118Chrg\_00071] General Requirement**

<span id="page-46-3"></span>**[CP\_SWS\_ISO15118Chrg\_00072] General Requirement**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

be triggered.c

be triggered.c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

<span id="page-47-1"></span>**[CP\_SWS\_ISO15118Chrg\_00077] General Requirement**

<span id="page-47-0"></span>**[CP\_SWS\_ISO15118Chrg\_00073] General Requirement**

dUpon reception of the message 'WeldingDetectionRes', the ISO15118Chrg shall proceed as per requirements mentioned [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1), [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2), [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3), [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0), [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1). If the message is succesfully processed, then the message 'SessionStopReq' shall be

dIf the message 'SessionSetupReq' is triggered with parameter ChargingSession set to PAUSE, then ISO15118Chrg shall move to the state [V2G Session Paused](#page-24-6), stop the V2G session and terminate the transport layer, un-assign the IP, delete the SECC Port Number and IP address. The ISO15118Chrg shall be able to resume a 'PAUSED' session, by going to the state [Assigning IP Address](#page-23-3) by calling 'SessionSetupReq',

• SessionID which was communicated in the header of the SessionSetupRes message in the previous V2G Communication Session (for all request messages

• DepartureTime in ChargeParameterDiscoveryReq reduced by the elapsed time

• Parameter EAmount in ChargeParameterDiscoveryReq reduced by the energy

Note: An EVCC can resume a charging session by sending a SesstionSetupReq with a message header including the SessionID value from the previously paused V2G Communication Session. Note: The following requirements are for renegotiation during

48 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Status:* DRAFT

*Status:* DRAFT

the following shall take place:

• Perform SDP again

• Assign the IP address again

• Establish V2G session again

The following need to be provided:

that was already charged

DC charging phase.

c

• Establish TCP-TLS session again

starting from SessionSetupReq).

• SelectedPaymentOption (PaymentServiceSelectionReq)

• RequestedEnergyTransferMode (ChargeParameterDiscoveryReq)

triggered.c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

<span id="page-48-2"></span>**[CP\_SWS\_ISO15118Chrg\_00074] General Requirement**

<span id="page-48-3"></span>**[CP\_SWS\_ISO15118Chrg\_00075] General Requirement**

dAfter succesfully processing the response message 'CurrentDemandRes', the charge profile can be renegotiated by sending the request message 'PowerDeliveryReq' with

dAfter succesfully processing the response message 'MeteringReceiptRes', the charge profile can be renegotiated by sending the request message 'PowerDeliveryReq' with

dISO15118Chrg module shall retrieve TLS related information such as the TLS version by following the configuration references of [ISO15118ChrgSoAdSocketConnectionRef](#page-133-1) and corresponding *SoAdSock-*

Section "Error Handling" of the document [\[13\]](#page-9-15) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

49 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*etTcpTlsConnectionRef*.c

BSW modules.

<span id="page-48-0"></span>**7.5 Error Classification**

the respective subsections below.

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

parameter ChargeProgess set to Renegotiate.c

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00009](#page-14-0)

parameter ChargeProgess set to Renegotiate.c

<span id="page-48-1"></span>**[SWS\_ISO15118Chrg\_00092] DRAFT**

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00003](#page-13-5)

<span id="page-49-4"></span>**[CP\_SWS\_ISO15118Chrg\_00113] Definiton of development errors in module**

*Type of error Related error code Error value* API service called before initializing the module ISO15118CHRG\_E\_UNINIT 0x01 API service called with NULL pointer ISO15118CHRG\_E\_PARAM\_POINTER 0x02 Invalid argument ISO15118CHRG\_E\_INV\_ARG 0x03 Invalid configuration set selection ISO15118CHRG\_E\_INIT\_FAILED 0x06

<span id="page-49-5"></span>**[CP\_SWS\_ISO15118Chrg\_00114] Definiton of runtime errors in module**

*Type of error Related error code Error value* No buffer space available ISO15118CHRG\_E\_NOBUFS 0x07

50 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-16-0) [SRS\\_BSW\\_00323,](#page-16-1) [SRS\\_BSW\\_00350](#page-16-2)

<span id="page-49-0"></span>**7.5.1 Development Errors**

*Status:* DRAFT

<span id="page-49-1"></span>**7.5.2 Runtime Errors**

*Status:* DRAFT

<span id="page-49-2"></span>**7.5.3 Production Errors**

<span id="page-49-3"></span>**7.5.4 Extended Production Errors**

No extended production errors.

No production errors.

*Upstream requirements:* [SRS\\_BSW\\_00452](#page-16-3)

**ISO15118Chrg**

**ISO15118Chrg**

d

c

d

c

<span id="page-50-0"></span>**7.6 Security Events**

The module does not report any security events.

51 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-51-0"></span>**8 API specification**

<span id="page-51-1"></span>**8.1 Imported types**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-15-1)

*Module Header File Imported Type* BswM BswM.h BswM\_ModeType

**ISO15118Chrg**

d

Comtype

KeyM

TcpIp

c

Note: Chapters 8 and 9 are available at the following link:

In this chapter all types included from the following files are listed.

BswM.h BswM\_UserType ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

Rte\_KeyM\_Type.h KeyM\_ServiceCertificateType

TcpIp.h TcpIp\_IpAddrAssignmentType TcpIp.h TcpIp\_IpAddrStateType TcpIp.h TcpIp\_LocalAddrIdType TcpIp.h TcpIp\_ReturnType

52 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

SoAd.h SoAd\_SoConModeType

TcpIp.h TcpIp\_DomainType

TcpIp.h TcpIp\_SockAddrType

KeyM.h KeyM\_CertDataType Rte\_KeyM\_Type.h KeyM\_CertElementIdType Rte\_KeyM\_Type.h KeyM\_CertificateIdType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

Csm Rte\_Csm\_Type.h Crypto\_OperationModeType

EthTrcv Eth\_GeneralTypes.h EthTrcv\_LinkStateType

SoAd SoAd.h SoAd\_SoConIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-51-2"></span>**[CP\_SWS\_ISO15118Chrg\_00115] Definition of imported datatypes of module**

<span id="page-52-0"></span>**8.2 Type definitions**

**Type**

d

c

d

*Elements*

<span id="page-52-1"></span>**8.2.1 ISO15118Chrg\_ConfigType**

*Status:* DRAFT

*Kind* Structure

*Available via* Rte\_ISO15118Chrg.h

*Status:* DRAFT

*Kind* Structure

*Name* ISO15118Chrg\_ConfigType (draft)

*Upstream requirements:* [SRS\\_BSW\\_00438,](#page-16-4) [SRS\\_BSW\\_00305](#page-15-2)

<span id="page-52-5"></span>**Tags:** atp.Status=draft

<span id="page-52-2"></span>**8.2.2 ISO15118Chrg\_AC\_EVChargeParameterType**

*Name* ISO15118Chrg\_AC\_EVChargeParameterType (draft)

*Type* uint32

**ISO15118Chrg\_AC\_EVChargeParameterType**

DepartureTime

EAmount

EVMaxVoltage

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Description* This is the type of the data structure containing the initialization data for COM.

<span id="page-52-3"></span>**[CP\_SWS\_ISO15118Chrg\_00116] Definition of datatype ISO15118Chrg\_Config**

<span id="page-52-4"></span>**[CP\_SWS\_ISO15118Chrg\_00153] Definition of ImplementationDataType**

this message.

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4) 5

53 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Comment* This element is used to indicate when the vehicle intends to finish the

*Comment* Amount of energy reflecting the EV's estimate how much energy is

solely charging the HV battery of an EV.

<span id="page-52-6"></span>charging process. Offset in seconds from the point in time of sending

needed to fulfill the user configured charging goal for the current charging session. This might include energy for other purposes than

4

*Comment* Maximum current supported by the EV per phase.

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

reasons.

<span id="page-53-1"></span>**[CP\_SWS\_ISO15118Chrg\_00154] Definition of ImplementationDataType**

*Type* [ISO15118Chrg\\_AC\\_EVSEStatusType](#page-54-2)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4) 5

54 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Comment* Line voltage supported by the EVSE. This is the voltage measured

the SASchedule entities.

<span id="page-53-2"></span>between one phases and neutral. If the EVSE supports multiple phase charging the EV might easily calculate the voltage between phases. This parameter is also used as reference for calculating the corresponding maximum charging current out of the PMax values in

*Comment* Current status of the EVSE

EVMaxCurrent

EVMinCurrent

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

<span id="page-53-0"></span>**8.2.3 ISO15118Chrg\_AC\_EVSEChargeParameterType**

*Name* ISO15118Chrg\_AC\_EVSEChargeParameterType (draft)

**ISO15118Chrg\_AC\_EVSEChargeParameterType**

AC\_EVSEStatus

EVSENominalVoltage

EVSEMaxCurrent

*Variation* –

c

d

*Elements*

*Available via* Rte\_ISO15118Chrg.h

*Status:* DRAFT

*Kind* Structure

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Comment* The RMS of the maximal nominal voltage the vehicle can accept, measured between one phase and neutral.

*Comment* EVMinCurrent is used to indicate to the SECC that charging below this

minimum is not energy/cost efficient for the EV. It is recommended that the SECC considers this value during the target setting process (e.g. sale tariff table should account for this value). However, if there is physical limitations or limitations indicated by the PWM signal these limitations overwrite the EVMinCurrent the EV indicated. It is implementation specific whether a vehicle chooses not to charge if the EVMinCurrent is higher than the physical limitations for efficiency

4

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

<span id="page-54-0"></span>**8.2.4 ISO15118Chrg\_AC\_EVSEStatusType**

**ISO15118Chrg\_AC\_EVSEStatusType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

RCD

*Name* ISO15118Chrg\_AC\_EVSEStatusType (draft)

NotificationMaxDelay

EVSENotification

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

*Type* boolean

*Type* uint16

*Status:* DRAFT

*Kind* Structure

*Variation* –

c

*Available via* Rte\_ISO15118Chrg.h

*Variation* –

c

d

*Elements*

*Available via* Rte\_ISO15118Chrg.h

PWM ratio information.

<span id="page-54-1"></span>**[CP\_SWS\_ISO15118Chrg\_00155] Definition of ImplementationDataType**

*Comment* Indicates the current status of the Residual Current Device (RCD). If

*Comment* This value is the time in seconds from the point in time this message is

*Comment* This value is used by the SECC to influence the behavior of the EVCC.

request indicated in EVSENotification.

informational purpose only.

*Type* [ISO15118Chrg\\_EVSENotificationType](#page-72-4)

55 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-54-2"></span>RCD is equal to true, the RCD has detected an error. If RCD is equal to false, the RCD has not detected an error. This status flag is for

sent (relative time) and expected to perform the action immediately. The SECC uses the NotificationMaxDelay element in the EVSEStatus to indicate the time until it expects the EVCC to react on the action

The EVSENotification contains an action that the SECC wants the EVCC to perform. The requested action is expected by the EVCC until the time provided in NotificationMaxDelay. If the target time is not in the future, the EVCC is expected to perform the action immediately. During normal operation the value of EVSENotification is set to "none".

*Comment* Maximum allowed line current restriction set by the EVSE per phase. If

the PWM ratio is set to 5% ratio then this is the only line current restriction processed by the EVCC. Otherwise, the EVCC applies the smaller current constraint from the EVSEMaxCurrent value and the

<span id="page-55-0"></span>**8.2.5 ISO15118Chrg\_AppProtocolType**

**ISO15118Chrg\_AppProtocolType** *Status:* DRAFT

*Kind* Structure

d

*Elements*

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_AppProtocolType (draft)

ProtocolNameSpace

ProtocolNameSpaceLength *Type* uint8

*Type* uint16

*Type* uint16

*Type* uint8

*Type* uint8

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

VersionNumberMajor

VersionNumberMinor

SchemaID

Priority

*Variation* –

c

*Available via* Rte\_ISO15118Chrg.h

<span id="page-55-1"></span>**[CP\_SWS\_ISO15118Chrg\_00156] Definition of ImplementationDataType**

*Type* [ISO15118Chrg\\_ProtocolNameSpaceType](#page-80-4)

*Comment* This message element is used by the EVCC to uniquely identify the

*Comment* Defines the length of the ProtocolNameSpace argument.

ProtocolNamespace.

ProtocolNamespace.

NumberMinor.

based on priorities.

56 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Comment* This message element is used by the EVCC to indicate the major

*Comment* This message element is used by the EVCC to indicate the minor

*Comment* This message element is used by the EVCC to indicate the SchemaID

*Comment* This message element is used by the EVCC for indicating the protocol

is the protocol name of the related protocol.

<span id="page-55-2"></span>Namespace URI of a specific protocol supported by the EVCC, i.e. this

version number of the protocol indicated in the message element

version number of the protocol indicated in the message element

assigned by the EVCC to the protocol indicated in the message element ProtocolNamespace, VersionNumberMajor and Version

priority of a specific protocol allowing the SECC to select a protocol

<span id="page-56-0"></span>**8.2.6 ISO15118Chrg\_AppProtocolType\_ArrayType**

*Name* ISO15118Chrg\_AppProtocolType\_ArrayType (draft)

*Description* An array of 20 elements as defined in ISO15118-2. **Tags:** atp.Status=draft

<span id="page-56-1"></span>**8.2.7 ISO15118Chrg\_CertificateChainType**

**ISO15118Chrg\_CertificateChainType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

Id

Certificate

SubCertificates

*Type* uint16

*Name* ISO15118Chrg\_CertificateChainType (draft)

*Status:* DRAFT

*Kind* Structure

**ISO15118Chrg\_AppProtocolType\_ArrayType**

<span id="page-56-5"></span>*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Size* 20 Elements

*Available via* Rte\_ISO15118Chrg.h

*Variation* –

d

c

d

*Elements*

<span id="page-56-2"></span>**[CP\_SWS\_ISO15118Chrg\_00157] Definition of ImplementationDataType**

<span id="page-56-3"></span>**[CP\_SWS\_ISO15118Chrg\_00158] Definition of ImplementationDataType**

*Comment* This attribute is used for referencing the message element in the

*Comment* An x.509v3 Certificate (the "client" certificate). The certificate is DER

*Comment* The Chain with all Subcertificates to the Root-Certificate (not including

response messages only.

<span id="page-56-4"></span>signature header when a signature needs to be applied. It is used in

*Type* [ISO15118Chrg\\_StringType](#page-90-4)

encoded.

*Type* [ISO15118Chrg\\_SubCertificatesType](#page-90-5)

root certificate) 5

57 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Kind* Array *Element type* [ISO15118Chrg\\_AppProtocolType](#page-55-2)

4

<span id="page-57-1"></span>**[CP\_SWS\_ISO15118Chrg\_00159] Definition of ImplementationDataType**

<span id="page-57-2"></span>ISO15118\_Start 0x00 – ISO15118\_Stop 0x01 –

ISO15118\_Renegotiate 0x02 –

58 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

<span id="page-57-0"></span>**8.2.8 ISO15118Chrg\_ChargeProgressType**

**ISO15118Chrg\_ChargeProgressType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_ChargeProgressType (draft)

*Description* An enumeration having values as per ISO15118-2. **Tags:** atp.Status=draft

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_ISO15118Chrg.h

*Variation* –

c

d

c

*Range*

*Available via* Rte\_ISO15118Chrg.h

<span id="page-58-0"></span>**8.2.9 ISO15118Chrg\_ChargeServiceType**

**ISO15118Chrg\_ChargeServiceType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_ChargeServiceType (draft)

*Type* uint16

*Type* [ISO15118Chrg\\_StringType](#page-90-4) *Comment* Human readable service name

*Type* [ISO15118Chrg\\_ServiceCategoryType](#page-87-4)

*Type* [ISO15118Chrg\\_ServiceScopeType](#page-89-4)

*Comment* Defines length of element ServiceScope.

element.

*Type* [ISO15118Chrg\\_SupportedEnergyTransferModeType](#page-91-4)

59 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Comment* Available energy transfer modes supported by the EVSE.

from the base service

*Comment* Additional information about usage of that service

<span id="page-58-2"></span>ServiceId

ServiceName

ServiceCategory

ServiceScope

FreeService

ServiceScopeLength

*Type* uint8

*Type* boolean

SupportedEnergyTransferMode

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

*Variation* –

c

*Available via* Rte\_ISO15118Chrg.h

*Status:* DRAFT

*Kind* Structure

d

*Elements*

<span id="page-58-1"></span>**[CP\_SWS\_ISO15118Chrg\_00160] Definition of ImplementationDataType**

*Comment* This element identifies a service which has been offered by the SECC in the ServiceDiscoveryRes message.

*Comment* Category of a service, corresponds to the defined services, derived

*Comment* This element is used by the SECC to indicate if a service can be used

by the EVCC free of charge or not. If FreeService is equal to true, the EV can use the offered service without payment. If FreeService is equal to false, the service, if used by the EV, will be billed using the payment method negotiated using the payment option message

<span id="page-59-0"></span>**8.2.10 ISO15118Chrg\_ChargingProfileType**

*Name* ISO15118Chrg\_ChargingProfileType (draft)

<span id="page-59-4"></span>**Tags:** atp.Status=draft

<span id="page-59-1"></span>**8.2.11 ISO15118Chrg\_ChargingSequenceStateType**

*Name* ISO15118Chrg\_ChargingSequenceStateType (draft)

ISO15118\_CS\_AssigningIp

ISO15118\_CS\_Discovering

ISO15118\_CS\_Establishing

ISO15118\_CS\_Supported

ISO15118\_CS\_Session

ISO15118\_CS\_Service

**ISO15118Chrg\_ChargingSequenceStateType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

Address

Secc

TcpTls

Setup

Discovery

AppProtocol

**ISO15118Chrg\_ChargingProfileType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Size* 24 Elements

*Variation* –

*Description* An array of 24 elements.

*Available via* Rte\_ISO15118Chrg.h

*Status:* DRAFT

*Kind* Type *Derived from* uint8

d

c

d

*Range*

<span id="page-59-2"></span>**[CP\_SWS\_ISO15118Chrg\_00161] Definition of ImplementationDataType**

<span id="page-59-3"></span>**[CP\_SWS\_ISO15118Chrg\_00162] Definition of ImplementationDataType**

ISO15118\_CS\_INIT 0x00 – ISO15118\_CS\_Slac 0x01 –

5

60 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-59-5"></span>0x02 –

0x03 –

0x04 –

0x05 –

0x06 –

0x07 –

*Kind* Array *Element type* [ISO15118Chrg\\_ProfileEntryType](#page-79-4)

4

ISO15118\_CS\_CableCheck 0x0F – ISO15118\_CS\_PreCharge 0x1A –

ISO15118\_CS\_SessionStop 0x2A –

<span id="page-60-1"></span>**[CP\_SWS\_ISO15118Chrg\_00163] Definition of ImplementationDataType**

<span id="page-60-2"></span>5

61 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

0x08 –

0x09 –

0x0A –

0x0B –

0x0C –

0x0D –

0x0E –

0x1B –

0x1C –

0x1D –

0x1E –

0x1F –

ISO15118\_CS\_Service

ISO15118\_CS\_Service PaymentSelection

ISO15118\_CS\_Certificate

ISO15118\_CS\_Certificate

ISO15118\_CS\_Payment

ISO15118\_CS\_Charge ParameterDiscovery

ISO15118\_CS\_Power

ISO15118\_CS\_Current

ISO15118\_CS\_Charging

ISO15118\_CS\_Metering

ISO15118\_CS\_Welding

**Tags:** atp.Status=draft

<span id="page-60-0"></span>**8.2.12 ISO15118Chrg\_ChargingSequenceSubStateType**

**ISO15118Chrg\_ChargingSequenceSubStateType**

*Name* ISO15118Chrg\_ChargingSequenceSubStateType (draft)

*Range* Implementation specific 0x00 to 0x7F –

Detail

Installation

Update

Details

Delivery

Demand

Status

Receipt

Detection

*Description* Charge states

*Available via* Rte\_ISO15118Chrg.h

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Variation* –

c

d

ISO15118\_CS\_ Authorization

4

<span id="page-61-2"></span>**[CP\_SWS\_ISO15118Chrg\_00164] Definition of ImplementationDataType**

<span id="page-61-5"></span>ISO15118\_Pause 0x01 –

<span id="page-61-3"></span>**[CP\_SWS\_ISO15118Chrg\_00165] Definition of ImplementationDataType**

<span id="page-61-4"></span>5

62 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Description* Charge states. Literals have implementation specific values from 0x00 to 0x7F.

**Tags:** atp.Status=draft

<span id="page-61-0"></span>**8.2.13 ISO15118Chrg\_ChargingSessionType**

*Name* ISO15118Chrg\_ChargingSessionType (draft)

*Description* An enumeration having values as per ISO15118-2. **Tags:** atp.Status=draft

<span id="page-61-1"></span>**8.2.14 ISO15118Chrg\_ConsumptionCostType**

*Name* ISO15118Chrg\_ConsumptionCostType (draft)

**ISO15118Chrg\_ConsumptionCostType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Kind* Structure *Elements* Cost

*Range* ISO15118\_Terminate 0x00 –

**ISO15118Chrg\_ChargingSessionType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_ISO15118Chrg.h

*Variation* –

c

d

c

d

*Available via* Rte\_ISO15118Chrg.h

4

*Comment* Encapsulating element describing all relevant cost details for this consumption block in this Tariff Entry.

*Comment* The lowest level of consumption that defines the starting point of this

<span id="page-62-2"></span>0x00 –

0x01 –

0x02 –

consumption block. The block interval extends to the start of the next

*Type* [ISO15118Chrg\\_CostType](#page-63-4)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

interval.

<span id="page-62-1"></span>**[CP\_SWS\_ISO15118Chrg\_00166] Definition of ImplementationDataType**

63 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

startValue

*Variation* –

c

d

c

*Range*

*Available via* Rte\_ISO15118Chrg.h

<span id="page-62-0"></span>**8.2.15 ISO15118Chrg\_CostKindType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_CostKindType (draft)

Percentage

Emission

*Available via* Rte\_ISO15118Chrg.h

ISO15118\_RelativePrice

ISO15118\_Renewable GenerationPercentage

ISO15118\_CarbonDioxide

*Description* An enumeration having values as per ISO15118-2. **Tags:** atp.Status=draft

**ISO15118Chrg\_CostKindType** *Status:* DRAFT

*Kind* Type *Derived from* uint8

*Variation* –

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

<span id="page-63-0"></span>**8.2.16 ISO15118Chrg\_CostType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_CostType (draft)

amount

costKind

amountMultiplier

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

<span id="page-63-1"></span>**8.2.17 ISO15118Chrg\_DC\_EVChargeParameterType**

*Name* ISO15118Chrg\_DC\_EVChargeParameterType (draft)

*Type* uint32

**ISO15118Chrg\_DC\_EVChargeParameterType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Type* uint16

**ISO15118Chrg\_CostType** *Status:* DRAFT

*Kind* Structure

*Variation* –

*Available via* Rte\_ISO15118Chrg.h

*Status:* DRAFT

*Kind* Structure *Elements* DepartureTime

d

c

d

*Elements*

<span id="page-63-2"></span>**[CP\_SWS\_ISO15118Chrg\_00167] Definition of ImplementationDataType**

*Comment* The estimated or actual cost per kWh

*Comment* The amountMultiplier defines the exponent to base 10 (dec). The final

*Comment* The kind of cost referred to in the message element amount (refer to

<span id="page-63-4"></span>value is determined by amount \* 10 ˆ amountMultiplier.

Table 82 for the semantics description of individual enumeration values

*Type* [ISO15118Chrg\\_UnitMultiplierType](#page-92-4)

*Type* [ISO15118Chrg\\_CostKindType](#page-62-2)

defined for this type).

<span id="page-63-3"></span>**[CP\_SWS\_ISO15118Chrg\_00168] Definition of ImplementationDataType**

<span id="page-63-5"></span>5

64 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

4

this message.

*Type* [ISO15118Chrg\\_DC\\_EVStatusType](#page-69-2)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4) *Comment* Maximum current supported by the EV

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4) *Comment* Maximum power supported by the EV

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4) *Comment* Maximum voltage supported by the EV

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Comment* Amount of energy the EV requests from the EVSE.

65 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Comment* SOC at which the EV considers the battery to be fully charged

*Comment* SOC at which the EV considers a fast charge process to end.

*Comment* Energy capacity of the EV

*Comment* Current status of the EV

DC\_EVStatus

EVMaximumCurrentLimit

EVMaximumPowerLimit

EVMaximumVoltageLimit

EVEnergyCapacity

EVEnergyRequest

*Type* uint8

*Type* uint8

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

FullSOC

BulkSOC

*Variation* –

c

*Available via* Rte\_ISO15118Chrg.h

*Comment* This element is used to indicate when the vehicle intends to finish the

charging process. Offset in seconds from the point in time of sending

<span id="page-65-0"></span>**8.2.18 ISO15118Chrg\_DC\_EVErrorCodeType**

*Name* ISO15118Chrg\_DC\_EVErrorCodeType (draft)

ISO15118\_FAILED\_ RESSTemperatureInhibit

ISO15118\_FAILED\_ ChargerConnectorLockFault

ISO15118\_FAILED\_ EVRESSMalfunction

ISO15118\_FAILED\_ ChargingCurrentdifferential

ISO15118\_FAILED\_ ChargingVoltageOutOf

ISO15118\_FAILED\_ ChargingSystem Incompatibility

*Description* An enumeration having values as per ISO15118-2. **Tags:** atp.Status=draft

Position

Range

ISO15118\_FAILED\_EVShift

**ISO15118Chrg\_DC\_EVErrorCodeType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Variation* –

c

*Available via* Rte\_ISO15118Chrg.h

d

*Range*

<span id="page-65-1"></span>**[CP\_SWS\_ISO15118Chrg\_00169] Definition of ImplementationDataType**

ISO15118\_No\_Error 0x00 –

ISO15118\_Reserved\_A 0x07 – ISO15118\_Reserved\_B 0x08 – ISO15118\_Reserved\_C 0x09 –

ISO15118\_NoData 0x11 –

66 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-65-2"></span>0x01 –

0x02 –

0x03 –

0x04 –

0x05 –

0x06 –

0x10 –

<span id="page-66-0"></span>**8.2.19 ISO15118Chrg\_DC\_EVPowerDeliveryParameterType**

**ISO15118Chrg\_DC\_EVPowerDeliveryParameterType**

*Name* ISO15118Chrg\_DC\_EVPowerDeliveryParameterType (draft)

*Type* boolean

*Type* boolean

<span id="page-66-1"></span>**8.2.20 ISO15118Chrg\_DC\_EVSEChargeParameterType**

*Name* ISO15118Chrg\_DC\_EVSEChargeParameterType (draft)

EVSEMaximumCurrentLimit

**ISO15118Chrg\_DC\_EVSEChargeParameterType**

DC\_EVSEStatus

*Status:* DRAFT

*Kind* Structure

*Variation* –

*Available via* Rte\_ISO15118Chrg.h

*Status:* DRAFT

*Kind* Structure

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

d

c

d

*Elements*

*Elements*

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

DC\_EVStatus

BulkChargingComplete

ChargingComplete

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

<span id="page-66-2"></span>**[CP\_SWS\_ISO15118Chrg\_00170] Definition of ImplementationDataType**

*Type* [ISO15118Chrg\\_DC\\_EVStatusType](#page-69-2)

<span id="page-66-5"></span>is complete.

complete.

<span id="page-66-3"></span>**[CP\_SWS\_ISO15118Chrg\_00171] Definition of ImplementationDataType**

*Type* [ISO15118Chrg\\_DC\\_EVSEStatusType](#page-68-2)

<span id="page-66-4"></span>5

67 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Comment* Current status of the EVSE

*Comment* If set to TRUE, the EV indicates that bulk charge (approx. 80% SOC)

*Comment* If set to TRUE, the EV indicates that full charge (100% SOC) is

*Comment* Current status of the EV.

4

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4) *Comment* Maximum current the EVSE can deliver

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4) *Comment* Maximum power the EVSE can deliver

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4) *Comment* Maximum voltage the EVSE can deliver

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Comment* Amount of energy to be delivered by the EVSE

<span id="page-67-1"></span>**[CP\_SWS\_ISO15118Chrg\_00172] Definition of ImplementationDataType**

<span id="page-67-2"></span>5

68 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Comment* Minimum current the EVSE can deliver with the expected accuracy

*Comment* Minimum voltage the EVSE can deliver with the expected accuracy

*Comment* Absolute magnitude of the regulation tolerance of the EVSA

*Comment* Peak-to-peak magnitude of the current ripple of the EVSE

EVSEMaximumPowerLimit

EVSEMaximumVoltageLimit

EVSEMinimumCurrentLimit

EVSEMinimumVoltageLimit

EVSEPeakCurrentRipple

EVSEEnergyToBeDelivered

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

<span id="page-67-0"></span>**8.2.21 ISO15118Chrg\_DC\_EVSEStatusCodeType**

*Name* ISO15118Chrg\_DC\_EVSEStatusCodeType (draft)

**ISO15118Chrg\_DC\_EVSEStatusCodeType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Variation* –

c

d

*Available via* Rte\_ISO15118Chrg.h

EVSECurrentRegulationTolerance

4

ISO15118\_EVSE\_Ready 0x01 –

ISO15118\_Reserved\_8 0x07 – ISO15118\_Reserved\_9 0x08 – ISO15118\_Reserved\_A 0x09 – ISO15118\_Reserved\_B 0x10 –

ISO15118\_Reserved\_C 0x11 –

<span id="page-68-1"></span>**[CP\_SWS\_ISO15118Chrg\_00173] Definition of ImplementationDataType**

*Type* [ISO15118Chrg\\_EVSENotificationType](#page-72-4) 5

69 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Comment* This value is the time in seconds from the point in time this message is

request indicated in EVSENotification.

<span id="page-68-2"></span>sent (relative time) and expected to perform the action immediately. The SECC uses the NotificationMaxDelay element in the EVSEStatus to indicate the time until it expects the EVCC to react on the action

0x00 –

0x02 –

0x03 –

0x04 –

0x05 –

0x06 –

ISO15118\_EVSE\_Not

ISO15118\_EVSE\_ Shutdown

InterruptEvent

MonitoringActive

ISO15118\_EVSE\_ EmergencyShutdown

ISO15118\_EVSE\_ Malfunction

*Description* An enumeration having values as per ISO15118-2. **Tags:** atp.Status=draft

<span id="page-68-0"></span>**8.2.22 ISO15118Chrg\_DC\_EVSEStatusType**

*Name* ISO15118Chrg\_DC\_EVSEStatusType (draft)

EVSENotification

NotificationMaxDelay

*Type* uint16

**ISO15118Chrg\_DC\_EVSEStatusType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Kind* Structure

ISO15118\_EVSE\_Utility

ISO15118\_EVSE\_Isolation

Ready

*Range*

*Variation* –

c

d

*Elements*

*Available via* Rte\_ISO15118Chrg.h

4

*Type* [ISO15118Chrg\\_IsolationLevelType](#page-72-5)

*Type* [ISO15118Chrg\\_DC\\_EVSEStatusCodeType](#page-67-2)

<span id="page-69-1"></span>**[CP\_SWS\_ISO15118Chrg\_00174] Definition of ImplementationDataType**

*Comment* If set to TRUE, the EV is ready to charge.

*Type* [ISO15118Chrg\\_DC\\_EVErrorCodeType](#page-65-2) *Comment* Indicates the EV internal status.

*Comment* State of charge of the EV's battery (RESS)

70 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

EVSEIsolationStatus

DC\_EVSEStatusCode

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

*Variation* –

c

d

c

*Elements*

*Available via* Rte\_ISO15118Chrg.h

**ISO15118Chrg\_DC\_EVStatusType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_DC\_EVStatusType (draft)

*Type* boolean

*Type* uint8

<span id="page-69-2"></span>EVReady

EVErrorCode

EVRESSSOC

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

*Status:* DRAFT

*Kind* Structure

*Variation* –

*Available via* Rte\_ISO15118Chrg.h

<span id="page-69-0"></span>**8.2.23 ISO15118Chrg\_DC\_EVStatusType**

*Comment* This value is used by the SECC to influence the behavior of the EVCC.

*Comment* Indicates the isolation condition (result of the isolation monitoring). The

*Comment* Indicates the internal state of the EVSE. Refer to ISO15118-2

The EVSENotification contains an action that the SECC wants the EVCC to perform. The requested action is expected by the EVCC until the time provided in NotificationMaxDelay. If the target time is not in the future, the EVCC is expected to perform the action immediately. During normal operation the value of EVSENotification is set to "none".

parameter shall be handled according to IEC CDV 61851-23

<span id="page-70-0"></span>**8.2.24 ISO15118Chrg\_eMAIDType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_eMAIDType (draft)

*Description* An array to support uint8 characters.

*Kind* Array *Element type* uint8

<span id="page-70-5"></span>**Tags:** atp.Status=draft

<span id="page-70-1"></span>**8.2.25 ISO15118Chrg\_EnergyTransferModeType**

*Name* ISO15118Chrg\_EnergyTransferModeType (draft)

ISO15118\_AC\_single\_

ISO15118\_AC\_three\_

ISO15118\_DC\_Combo\_

*Description* An enumeration having values as per ISO15118-2. **Tags:** atp.Status=draft

phase\_core

phase\_core

core

*Available via* Rte\_ISO15118Chrg.h

**ISO15118Chrg\_EnergyTransferModeType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Variation* –

**ISO15118Chrg\_eMAIDType** *Status:* DRAFT

*Size* 15 Elements

*Available via* Rte\_ISO15118Chrg.h

*Variation* –

d

c

d

c

*Range*

<span id="page-70-2"></span>**[CP\_SWS\_ISO15118Chrg\_00175] Definition of ImplementationDataType**

<span id="page-70-3"></span>**[CP\_SWS\_ISO15118Chrg\_00176] Definition of ImplementationDataType**

ISO15118\_DC\_core 0x02 – ISO15118\_DC\_Extended 0x03 –

ISO15118\_DC\_Unique 0x05 –

71 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-70-4"></span>0x00 –

0x01 –

0x04 –

<span id="page-71-0"></span>**8.2.26 ISO15118Chrg\_EntryType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_EntryType (draft)

<span id="page-71-4"></span>TimeInterval

*Comment* – *Description* A structure having element TimeInterval as per ISO15118-2

**Tags:** atp.Status=draft

**ISO15118Chrg\_EntryType** *Status:* DRAFT

*Kind* Structure

*Variation* –

*Available via* Rte\_ISO15118Chrg.h

<span id="page-71-1"></span>**8.2.27 ISO15118Chrg\_EVSEIdType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_EVSEIdType (draft)

*Kind* Array *Element type* uint8

<span id="page-71-5"></span>**Tags:** atp.Status=draft

*Description* An array which can support maximum of 37 uint8 characters.

**ISO15118Chrg\_EVSEIdType** *Status:* DRAFT

*Size* 37 Elements

*Available via* Rte\_ISO15118Chrg.h

*Variation* –

d

c

d

c

*Elements*

<span id="page-71-2"></span>**[CP\_SWS\_ISO15118Chrg\_00177] Definition of ImplementationDataType**

*Type* [ISO15118Chrg\\_RelativeTimeIntervalType](#page-80-5)

<span id="page-71-3"></span>**[CP\_SWS\_ISO15118Chrg\_00178] Definition of ImplementationDataType**

72 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-72-0"></span>**8.2.28 ISO15118Chrg\_EVSENotificationType**

*Name* ISO15118Chrg\_EVSENotificationType (draft)

*Description* An enumeration having values as per ISO15118-2. **Tags:** atp.Status=draft

<span id="page-72-1"></span>**8.2.29 ISO15118Chrg\_IsolationLevelTypeType**

**ISO15118Chrg\_EVSENotificationType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_ISO15118Chrg.h

**ISO15118Chrg\_IsolationLevelType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_IsolationLevelType (draft)

*Description* An enumeration having values as per ISO15118-2. **Tags:** atp.Status=draft

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_ISO15118Chrg.h

d

c

d

c

*Range*

*Range*

<span id="page-72-2"></span>**[CP\_SWS\_ISO15118Chrg\_00179] Definition of ImplementationDataType**

<span id="page-72-4"></span>ISO15118\_None 0x00 – ISO15118\_StopCharging 0x01 –

ISO15118\_Renegotiate 0x02 –

<span id="page-72-3"></span>**[CP\_SWS\_ISO15118Chrg\_00180] Definition of ImplementationDataType**

<span id="page-72-5"></span>ISO15118\_Invalid 0x00 – ISO15118\_Valid 0x01 – ISO15118\_Warning 0x02 – ISO15118\_Fault 0x03 –

ISO15118\_No\_IMD 0x04 –

73 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-73-0"></span>**8.2.30 ISO15118Chrg\_MeterInfoType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_MeterInfoType (draft)

<span id="page-73-2"></span>MeterID

MeterReading

SigMeterReading

MeterStatus

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

*Type* uint32

*Type* uint32

*Type* uint16

**ISO15118Chrg\_MeterInfoType** *Status:* DRAFT

*Kind* Structure

*Variation* –

c

*Available via* Rte\_ISO15118Chrg.h

d

*Elements*

<span id="page-73-1"></span>**[CP\_SWS\_ISO15118Chrg\_00181] Definition of ImplementationDataType**

*Comment* Current meter reading in Watthours from the EVSE

*Comment* Signature of the meter reading This signature is generated by the

*Comment* Current status of the meter. The definition of the content of the Meter

the EVSE operator or utility.

74 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

EVSE meter. It is not verified at the EVCC. It might be used by a SA system for billing purposes if local regulations on metering permit it

Status is out of scope of the standard. The content may be defined by

*Type* [ISO15118Chrg\\_StringType](#page-90-4) *Comment* ID of the meter in the EVSE

<span id="page-74-0"></span>**8.2.31 ISO15118Chrg\_ParameterSetTypeType**

**ISO15118Chrg\_ParameterSetType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_ParameterSetType (draft)

ParameterSetID

Parameter

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

<span id="page-74-1"></span>**8.2.32 ISO15118Chrg\_ParameterSetType\_ArrayType**

*Name* ISO15118Chrg\_ParameterSetType\_ArrayType (draft)

*Description* A structure having elements as defined in ISO15118-2. **Tags:** atp.Status=draft

**ISO15118Chrg\_ParameterSetType\_ArrayType**

*Type* uint16

*Status:* DRAFT

*Kind* Structure

*Variation* –

*Available via* Rte\_ISO15118Chrg.h

*Status:* DRAFT

*Size* 255 Elements

*Available via* Rte\_ISO15118Chrg.h

*Variation* –

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

d

c

d

c

*Elements*

<span id="page-74-2"></span>**[CP\_SWS\_ISO15118Chrg\_00182] Definition of ImplementationDataType**

*Comment* This element is used to select a specific parameter set for a specific

*Comment* This element is used by the SECC to indicate which service specific

SelectionReq message.

<span id="page-74-3"></span>**[CP\_SWS\_ISO15118Chrg\_00183] Definition of ImplementationDataType**

*Kind* Array *Element type* [ISO15118Chrg\\_ParameterSetType](#page-74-4)

75 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Type* [ISO15118Chrg\\_ParameterType](#page-75-2)

<span id="page-74-4"></span>ServideID when selecting a service using the PaymentService

<span id="page-74-5"></span>SetID. The number of Parameter elements is limited to 16.

parameters can be selected for a certain service using the Parameter

<span id="page-75-0"></span>**8.2.33 ISO15118Chrg\_ParameterType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_ParameterType (draft)

BooleanValue

ByteValue

ShortValue

IntValue

PhysicalValue

StringValue

*Type* boolean

*Type* uint8 *Comment* –

*Type* uint16 *Comment* –

*Type* uint32 *Comment* –

*Comment* –

*Comment* – *Description* Pointer to an array of 255 elements as per ISO15118-2. **Tags:** atp.Status=draft

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

76 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Type* [ISO15118Chrg\\_StringType](#page-90-4)

**ISO15118Chrg\_ParameterType** *Status:* DRAFT

*Kind* Structure

*Variation* –

c

*Available via* Rte\_ISO15118Chrg.h

d

*Elements*

<span id="page-75-1"></span>**[CP\_SWS\_ISO15118Chrg\_00184] Definition of ImplementationDataType**

*Comment* This element is used to indicate the value for the parameter indicated

for each parameter can be selected.

<span id="page-75-2"></span>by the element Name. A choice of 6 different element types. Only one

<span id="page-76-0"></span>**8.2.34 ISO15118Chrg\_PaymentOptionListType**

*Name* ISO15118Chrg\_PaymentOptionListType (draft)

<span id="page-76-5"></span>**Tags:** atp.Status=draft

<span id="page-76-1"></span>**8.2.35 ISO15118Chrg\_PaymentOptionType**

*Name* ISO15118Chrg\_PaymentOptionType (draft)

*Description* An enumeration having values as per ISO15118-2. **Tags:** atp.Status=draft

*Range* ISO15118\_Contract 0x00 –

**ISO15118Chrg\_PaymentOptionType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_ISO15118Chrg.h

**ISO15118Chrg\_PaymentOptionListType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Size* 2 Elements

*Variation* –

*Description* An array of 2 elements.

*Available via* Rte\_ISO15118Chrg.h

d

c

d

c

<span id="page-76-2"></span>**[CP\_SWS\_ISO15118Chrg\_00185] Definition of ImplementationDataType**

*Kind* Array *Element type* [ISO15118Chrg\\_PaymentOptionType](#page-76-4)

<span id="page-76-3"></span>**[CP\_SWS\_ISO15118Chrg\_00186] Definition of ImplementationDataType**

<span id="page-76-4"></span>ISO15118\_ExternalPayment 0x01 –

77 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-77-0"></span>**8.2.36 ISO15118Chrg\_PhysicalValueType**

**ISO15118Chrg\_PhysicalValueType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_PhysicalValueType (draft)

<span id="page-77-4"></span>Multiplier

Unit

Value

*Available via* Rte\_ISO15118Chrg.h

*Status:* DRAFT

*Kind* Structure

*Variation* –

d

c

d

*Elements*

*Elements*

<span id="page-77-2"></span>**[CP\_SWS\_ISO15118Chrg\_00187] Definition of ImplementationDataType**

*Type* [ISO15118Chrg\\_UnitMultiplierType](#page-92-4)

*Type* [ISO15118Chrg\\_UnitSymbolType](#page-92-5)

*Comment* Value which has to be multiplied

<span id="page-77-3"></span>**[CP\_SWS\_ISO15118Chrg\_00188] Definition of ImplementationDataType**

5

78 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Comment* Extends the TimeIntervalType and defines the time interval the PMax

<span id="page-77-5"></span>ScheduleEntry is valid for based upon relative times.

*Type* [ISO15118Chrg\\_EntryType](#page-71-4)

*Comment* Unit of the value.

*Type* uint16

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

<span id="page-77-1"></span>**8.2.37 ISO15118Chrg\_PmaxScheduleEntryType**

*Name* ISO15118Chrg\_PmaxScheduleEntryType (draft)

RelativeTimeInterval

**ISO15118Chrg\_PmaxScheduleEntryType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

PMax

*Status:* DRAFT

*Kind* Structure

*Comment* The Multiplier defines the exponent to base 10 (dec). The final physical value is determined by: Value \* 10 ˆ Multiplier [Unit]

4

<span id="page-78-1"></span>**[CP\_SWS\_ISO15118Chrg\_00189] Definition of ImplementationDataType**

*Kind* Array *Element type* [ISO15118Chrg\\_PmaxScheduleEntryType](#page-77-5)

79 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Comment* Defines maximum amount of power for a time interval to be drawn

<span id="page-78-2"></span>represents the total power over all selected phases.

from the EVSE power outlet the vehicle is connected to. This value

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

<span id="page-78-0"></span>**8.2.38 ISO15118Chrg\_PMaxScheduleType\_ArrayType**

**ISO15118Chrg\_PMaxScheduleType\_ArrayType**

*Name* ISO15118Chrg\_PMaxScheduleType\_ArrayType (draft)

*Description* An array of 1024 structure variables as per ISO15118-2 **Tags:** atp.Status=draft

*Variation* –

c

d

c

*Available via* Rte\_ISO15118Chrg.h

*Status:* DRAFT

*Size* 1024 Elements

*Available via* Rte\_ISO15118Chrg.h

*Variation* –

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

<span id="page-79-0"></span>**8.2.39 ISO15118Chrg\_PMaxScheduleTypePtr**

*Name* ISO15118Chrg\_PMaxScheduleTypePtr (draft)

*Type* [ISO15118Chrg\\_PMaxScheduleType\\_ArrayType\\*](#page-78-2) *Description* Pointer to an array of PMaxScheduleEntry elements. **Tags:** atp.Status=draft

**ISO15118Chrg\_PMaxScheduleTypePtr**

<span id="page-79-5"></span>*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Available via* Rte\_ISO15118Chrg.h

**ISO15118Chrg\_ProfileEntryType** *Status:* DRAFT

*Kind* Structure

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_ProfileEntryType (draft)

ChargingProfileEntryStart *Type* uint16

ChargingProfileEntryMaxPower

<span id="page-79-1"></span>**8.2.40 ISO15118Chrg\_ProfileEntryType**

*Status:* DRAFT

*Kind* Pointer

*Variation* –

d

c

d

*Elements*

<span id="page-79-2"></span>**[CP\_SWS\_ISO15118Chrg\_00190] Definition of ImplementationDataType**

<span id="page-79-3"></span>**[CP\_SWS\_ISO15118Chrg\_00191] Definition of ImplementationDataType**

<span id="page-79-4"></span>from NOW

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

5

80 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

ChargingProfileEntryMaxNumberOfPhasesInUse

*Comment* Time when chargingProfileEntry starts to be valid. Offset in seconds

*Comment* Maximum power in Watt consumed by the EV within the current

*Comment* This element is used by the EV to indicate the maximum number of

ProfileEntryStart of this ProfileEntry.

charging profile entry (beginning from ChargingProfileEntryStart)

phases it intends to use during the time interval defined by Charging

4

<span id="page-80-2"></span>**[CP\_SWS\_ISO15118Chrg\_00192] Definition of ImplementationDataType**

<span id="page-80-3"></span>**[CP\_SWS\_ISO15118Chrg\_00193] Definition of ImplementationDataType**

*Comment* Duration of the interval, in seconds. 5

81 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

<span id="page-80-0"></span>**8.2.41 ISO15118Chrg\_ProtocolNameSpaceType**

*Name* ISO15118Chrg\_ProtocolNameSpaceType (draft)

*Description* An array to support maximum 100 elements. **Tags:** atp.Status=draft

<span id="page-80-1"></span>**8.2.42 ISO15118Chrg\_RelativeTimeIntervalType**

*Name* ISO15118Chrg\_RelativeTimeIntervalType (draft)

*Type* uint32

**ISO15118Chrg\_RelativeTimeIntervalType**

<span id="page-80-5"></span>Duration

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Kind* Structure

*Kind* Array *Element type* uint8

**ISO15118Chrg\_ProtocolNameSpaceType**

<span id="page-80-4"></span>*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Size* 100 Elements

*Available via* Rte\_ISO15118Chrg.h

*Variation* –

*Variation* –

c

d

c

d

*Elements*

*Available via* Rte\_ISO15118Chrg.h

4

*Comment* Start of the interval, in seconds from NOW.

<span id="page-81-1"></span>**[CP\_SWS\_ISO15118Chrg\_00194] Definition of ImplementationDataType**

ISO15118\_FAILED – –

5

82 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-81-2"></span>– –

– –

– –

– –

– –

– –

– –

– –

– –

– –

– –

Start

*Available via* Rte\_ISO15118Chrg.h

*Variation* –

c

d

*Range*

*Type* uint32

*Description* A structure having elements as per ISO15118-2. **Tags:** atp.Status=draft

<span id="page-81-0"></span>**8.2.43 ISO15118Chrg\_ResponseCodeType**

*Name* ISO15118Chrg\_ResponseCodeType (draft)

Established

ExpiresSoon

Deviation

IDInvalid

Joined

ISO15118\_Ok\_NewSession

ISO15118\_OK\_OldSession

ISO15118\_OK\_Certificate

ISO15118\_Successful NegotiationwithMinor

ISO15118\_FAILED\_ SequenceError

ISO15118\_FAILED\_ UnknownSession

ISO15118\_FAILED\_ PaymentSelectionInvalid

ISO15118\_FAILED\_ CertificateExpired

ISO15118\_FAILED\_ SignatureError

SelectionInvalid

ISO15118\_FAILED\_Service

ISO15118\_FAILED\_Service

**ISO15118Chrg\_ResponseCodeType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Kind* Type *Derived from* uint8

4

– –

– –

– –

– –

– –

– –

– –

– –

– –

– –

– –

– –

– –

– –

– –

– –

– –

ISO15118\_MsgTimeout – –

ISO15118\_OngoingTimeout – –

ISO15118\_Ok 0x01 –

83 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

ISO15118\_FAILED\_No CertificateAvailable

ISO15118\_FAILED\_Cert

ISO15118\_FAILED\_ ChallengeInvalid

ISO15118\_FAILED\_ ContractCanceled

ISO15118\_FAILED\_Wrong ChargeParameter

ISO15118\_FAILED\_Power DeliveryNotApplied

ISO15118\_FAILED\_Tariff SelectionInvalid

ISO15118\_FAILED\_ ChargingProfileInvalid

ISO15118\_FAILED\_ MeteringSignatureNotValid

ISO15118\_FAILED\_ ContactorError

ISO15118\_FAILED\_ CertificateNotAllowedAtThis

ISO15118\_FAILED\_ CertificateRevoked

SetupTimeout

Timeout

Timeout

*Available via* Rte\_ISO15118Chrg.h

*Variation* –

c

ISO15118\_Communication

ISO15118\_CableCheck

ISO15118\_Precharge

*Description* An enumeration having values as per ISO15118-2. **Tags:** atp.Status=draft

EVSE

ISO15118\_FAILED\_No ChargeServiceSelected

ISO15118\_FAILED\_Wrong EnergyTransferMode

ChainError

<span id="page-83-0"></span>**8.2.44 ISO15118Chrg\_SalesTariffEntryType**

*Name* ISO15118Chrg\_SalesTariffEntryType (draft)

EPriceLevel

ConsumptionCost

*Description* A structure having elements as per ISO15118-2. **Tags:** atp.Status=draft

<span id="page-83-1"></span>**8.2.45 ISO15118Chrg\_SalesTariffEntryType\_ArrayType**

**ISO15118Chrg\_SalesTariffEntryType\_ArrayType**

*Name* ISO15118Chrg\_SalesTariffEntryType\_ArrayType (draft)

RelativeTimeInterval

*Type* uint16

**ISO15118Chrg\_SalesTariffEntryType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Kind* Structure

*Variation* –

*Available via* Rte\_ISO15118Chrg.h

*Status:* DRAFT

*Size* 1024 Elements

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

d

c

d

*Elements*

<span id="page-83-2"></span>**[CP\_SWS\_ISO15118Chrg\_00195] Definition of ImplementationDataType**

*Type* [ISO15118Chrg\\_RelativeTimeIntervalType](#page-80-5)

TariffEntry.

*Type* [ISO15118Chrg\\_ConsumptionCostType](#page-61-4)

alternative costs.

<span id="page-83-3"></span>**[CP\_SWS\_ISO15118Chrg\_00196] Definition of ImplementationDataType**

*Kind* Array *Element type* [ISO15118Chrg\\_SalesTariffEntryType](#page-83-4)

<span id="page-83-5"></span>5

84 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Comment* Extends the TimeIntervalType and defines the time interval the Sales TariffEntry is valid for based upon relative times.

*Comment* Defines the price level of this SalesTariffEntry (referring to NumEPrice

*Comment* Defines additional means for further relative price information and/or

<span id="page-83-4"></span>Levels). Small values for the EPriceLevel represent a cheaper Tariff Entry. Large values for the EPriceLevel represent a more expensive

4

<span id="page-84-1"></span>**[CP\_SWS\_ISO15118Chrg\_00197] Definition of ImplementationDataType**

*Comment* This attribute is used for referencing the message element in the

*Comment* SalesTariff identifier used to identify one sales tariff. A SAID remains a

*Comment* A human readable title/short description of the sales tariff e.g. for HMI

<span id="page-84-2"></span>signature header when a signature needs to be applied.

unique identifier for one schedule throughout a charging session.

interval of the SalesTariff. The number of SalesTariffEntry elements is

limited by the parameter MaxEntriesSAScheduleTuple.

*Type* [ISO15118Chrg\\_StringType](#page-90-4)

*Type* [ISO15118Chrg\\_TariffDescriptionType](#page-91-5)

display purposes.

*Comment* Defines length of the SalesTariffDescription argument.

*Type* [ISO15118Chrg\\_SalesTariffEntryType\\_ArrayType](#page-83-5)

5

85 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Comment* Defines the overall number of distinct price levels used across all provided SalesTariff elements.

*Comment* Encapsulating element describing all relevant details for one time

*Description* An array as per ISO15118-2

<span id="page-84-0"></span>**8.2.46 ISO15118Chrg\_SalesTariffType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

Id

*Name* ISO15118Chrg\_SalesTariffType (draft)

SalesTariffID

*Type* uint8

SalesTariffDescription

NumEPriceLevels

SalesTariffEntry

*Description* A structure having elements as per ISO15118-2. **Tags:** atp.Status=draft

SalesTariffDescriptionLength *Type* uint8

*Type* uint16

*Available via* Rte\_ISO15118Chrg.h

**ISO15118Chrg\_SalesTariffType** *Status:* DRAFT

*Kind* Structure

*Variation* –

c

d

*Elements*

**Tags:** atp.Status=draft

4

<span id="page-85-2"></span>**[CP\_SWS\_ISO15118Chrg\_00198] Definition of ImplementationDataType**

*Kind* Array *Element type* [ISO15118Chrg\\_SAScheduleTupleType](#page-85-4)

<span id="page-85-3"></span>**[CP\_SWS\_ISO15118Chrg\_00199] Definition of ImplementationDataType**

*Comment* Unique identifier within a charging session for a SAScheduleTuple

throughout a charging session.

5

86 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-85-4"></span>element An SAID remains a unique identifier for one schedule

*Variation* –

c

d

c

d

*Elements*

*Available via* Rte\_ISO15118Chrg.h

<span id="page-85-0"></span>**8.2.47 ISO15118Chrg\_SAScheduleListType**

*Name* ISO15118Chrg\_SAScheduleListType (draft)

<span id="page-85-5"></span>**Tags:** atp.Status=draft

<span id="page-85-1"></span>**8.2.48 ISO15118Chrg\_SAScheduleTupleType**

*Name* ISO15118Chrg\_SAScheduleTupleType (draft)

SAScheduleTupleID

PMaxSchedule

*Type* uint8

**ISO15118Chrg\_SAScheduleTupleType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Kind* Structure

**ISO15118Chrg\_SAScheduleListType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Size* 3 Elements

*Variation* –

*Description* An array of 3 elements.

*Available via* Rte\_ISO15118Chrg.h

4 *Type* [ISO15118Chrg\\_PMaxScheduleTypePtr](#page-79-5)

<span id="page-86-1"></span>**[CP\_SWS\_ISO15118Chrg\_00214] Definition of ImplementationDataType**

*Kind* Array *Element type* [ISO15118Chrg\\_SelectedServiceType](#page-87-5)

87 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Type* [ISO15118Chrg\\_SalesTariffType](#page-84-2)

SalesTariff

*Variation* –

c

d

c

*Available via* Rte\_ISO15118Chrg.h

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

<span id="page-86-0"></span>**8.2.49 ISO15118Chrg\_SelectedServiceListType**

*Name* ISO15118Chrg\_SelectedServiceListType (draft)

<span id="page-86-2"></span>**Tags:** atp.Status=draft

**ISO15118Chrg\_SelectedServiceListType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Size* 16 Elements

*Variation* –

*Description* An array of 16 elements.

*Available via* Rte\_ISO15118Chrg.h

*Comment* Encapsulating element describing all relevant details for one PMax Schedule from the secondary actor.

*Comment* Encapsulating element describing all relevant details for one Sales Tariff from the secondary actor

<span id="page-87-0"></span>**8.2.50 ISO15118Chrg\_SelectedServiceType**

*Name* ISO15118Chrg\_SelectedServiceType (draft)

ParameterSetID

*Description* A structure having elements as per ISO15118-2 **Tags:** atp.Status=draft

<span id="page-87-1"></span>**8.2.51 ISO15118Chrg\_ServiceCategoryType**

*Name* ISO15118Chrg\_ServiceCategoryType (draft)

ISO15118\_Contract Certificate

**ISO15118Chrg\_ServiceCategoryType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Type* uint16

*Type* uint16

*Comment* Unique identifier of the service

*Comment* This element is used to select a specific parameter set for a specific

SelectionReq message.

<span id="page-87-3"></span>**[CP\_SWS\_ISO15118Chrg\_00202] Definition of ImplementationDataType**

ISO15118\_EVCharging 0x00 – ISO15118\_Internet 0x01 –

ISO15118\_OtherCustom 0x03 – 5

88 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-87-4"></span>0x02 –

<span id="page-87-5"></span>ServideID when selection a service using the PaymentService

ServiceID

**ISO15118Chrg\_SelectedServiceType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Kind* Structure

*Variation* –

*Available via* Rte\_ISO15118Chrg.h

d

c

d

*Range*

*Elements*

<span id="page-87-2"></span>**[CP\_SWS\_ISO15118Chrg\_00201] Definition of ImplementationDataType**

4

<span id="page-88-2"></span>**[CP\_SWS\_ISO15118Chrg\_00203] Definition of ImplementationDataType**

*Kind* Array *Element type* [ISO15118Chrg\\_ChargeServiceType](#page-58-2)

<span id="page-88-3"></span>**[CP\_SWS\_ISO15118Chrg\_00204] Definition of ImplementationDataType**

<span id="page-88-4"></span>5

89 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Description* An enumeration having values as per ISO15118-2. **Tags:** atp.Status=draft

*Variation* –

c

d

c

d

*Available via* Rte\_ISO15118Chrg.h

**ISO15118Chrg\_ServiceListType** *Status:* DRAFT

*Size* 8 Elements

*Variation* –

*Description* An array of 8 elements.

*Available via* Rte\_ISO15118Chrg.h

*Status:* DRAFT

*Kind* Pointer

<span id="page-88-0"></span>**8.2.52 ISO15118Chrg\_ServiceListType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_ServiceListType (draft)

<span id="page-88-5"></span>**Tags:** atp.Status=draft

<span id="page-88-1"></span>**8.2.53 ISO15118Chrg\_ServiceParameterListTypePtr**

*Name* ISO15118Chrg\_ServiceParameterListTypePtr (draft)

*Description* Pointer to an array of 255 elements as per ISO15118-2. **Tags:** atp.Status=draft

*Type* [ISO15118Chrg\\_ParameterSetType\\_ArrayType\\*](#page-74-5)

**ISO15118Chrg\_ServiceParameterListTypePtr**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

4

<span id="page-89-2"></span>**[CP\_SWS\_ISO15118Chrg\_00205] Definition of ImplementationDataType**

<span id="page-89-3"></span>**[CP\_SWS\_ISO15118Chrg\_00206] Definition of ImplementationDataType**

ISO15118\_START 0x00 – ISO15118\_RENEGOTIATE 0x01 – ISO15118\_NORMAL\_STOP 0x02 –

5

90 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-89-5"></span>0x03 –

*Variation* –

c

d

c

d

*Range*

*Available via* Rte\_ISO15118Chrg.h

**ISO15118Chrg\_ServiceScopeType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_ServiceScopeType (draft)

*Kind* Array *Element type* uint8

<span id="page-89-4"></span>**Tags:** atp.Status=draft

<span id="page-89-1"></span>**8.2.55 ISO15118Chrg\_StateMachineControlType**

*Name* ISO15118Chrg\_StateMachineControlType (draft)

ISO15118\_EMERGENCY\_

**ISO15118Chrg\_StateMachineControlType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

STOP

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Description* An array which can support maximum of 32 uint8 characters.

*Status:* DRAFT

*Size* 32 Elements

*Available via* Rte\_ISO15118Chrg.h

*Variation* –

<span id="page-89-0"></span>**8.2.54 ISO15118Chrg\_ServiceScopeType**

4

<span id="page-90-2"></span>**[CP\_SWS\_ISO15118Chrg\_00207] Definition of ImplementationDataType**

*Description* An array of uint8 of which supports maximum of 64 characters. Note: Use NULL character as the

<span id="page-90-3"></span>**[CP\_SWS\_ISO15118Chrg\_00208] Definition of ImplementationDataType**

<span id="page-90-5"></span>5

91 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Description* Machine control commands

*Available via* Rte\_ISO15118Chrg.h

<span id="page-90-0"></span>**8.2.56 ISO15118Chrg\_StringType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_StringType (draft)

<span id="page-90-4"></span>ending.

<span id="page-90-1"></span>**8.2.57 ISO15118Chrg\_SubCertificatesType**

*Name* ISO15118Chrg\_SubCertificatesType (draft)

*Kind* Array *Element type* uint16

**ISO15118Chrg\_SubCertificatesType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Size* 4 Elements

*Kind* Array *Element type* uint8

**Tags:** atp.Status=draft

**ISO15118Chrg\_StringType** *Status:* DRAFT

*Size* 64 Elements

*Available via* Rte\_ISO15118Chrg.h

*Variation* –

*Variation* –

c

d

c

d

**Tags:** atp.Status=draft

4

<span id="page-91-2"></span>**[CP\_SWS\_ISO15118Chrg\_00209] Definition of ImplementationDataType**

*Kind* Array *Element type* [ISO15118Chrg\\_EnergyTransferModeType](#page-70-4)

<span id="page-91-3"></span>**[CP\_SWS\_ISO15118Chrg\_00210] Definition of ImplementationDataType**

<span id="page-91-5"></span>5

92 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Description* An array of 4 elements.

*Available via* Rte\_ISO15118Chrg.h

*Status:* DRAFT

*Size* 6 Elements

*Variation* –

*Description* An array of 6 elements.

*Available via* Rte\_ISO15118Chrg.h

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Variation* –

c

d

c

d

**Tags:** atp.Status=draft

<span id="page-91-0"></span>**8.2.58 ISO15118Chrg\_SupportedEnergyTransferModeType**

**ISO15118Chrg\_SupportedEnergyTransferModeType**

*Name* ISO15118Chrg\_SupportedEnergyTransferModeType (draft)

<span id="page-91-4"></span>**Tags:** atp.Status=draft

<span id="page-91-1"></span>**8.2.59 ISO15118Chrg\_TariffDescriptionType**

*Name* ISO15118Chrg\_TariffDescriptionType (draft)

**Tags:** atp.Status=draft

*Kind* Array *Element type* uint8

*Description* An array which can support maximum of 32 uint8 characters.

**ISO15118Chrg\_TariffDescriptionType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Status:* DRAFT

*Size* 32 Elements

4

<span id="page-92-2"></span>**[CP\_SWS\_ISO15118Chrg\_00211] Definition of ImplementationDataType**

*Description* The Multiplier defines the exponent to base 10 (dec). The final physical value is determined by:

<span id="page-92-3"></span>**[CP\_SWS\_ISO15118Chrg\_00212] Definition of ImplementationDataType**

<span id="page-92-5"></span>h 0x00 time in hours m 0x01 time in minutes

s 0x02 time in seconds 5

93 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Variation* –

c

d

c

d

*Range*

*Available via* Rte\_ISO15118Chrg.h

**ISO15118Chrg\_UnitMultiplierType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_UnitMultiplierType (draft)

*Range* -3..+3 – –

<span id="page-92-4"></span>Value \* 10 ˆ Multiplier [Unit]. **Tags:** atp.Status=draft

*Status:* DRAFT

*Kind* Type *Derived from* sint8

*Variation* –

*Available via* Rte\_ISO15118Chrg.h

**ISO15118Chrg\_UnitSymbolType** *Status:* DRAFT

*Kind* Type *Derived from* uint8

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ISO15118Chrg\_UnitSymbolType (draft)

<span id="page-92-1"></span>**8.2.61 ISO15118Chrg\_UnitSymbolType**

<span id="page-92-0"></span>**8.2.60 ISO15118Chrg\_UnitMultiplierType**

4

<span id="page-93-1"></span>**[CP\_SWS\_ISO15118Chrg\_00119] Definition of API function ISO15118Chrg\_Init**

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-16-5) [SRS\\_BSW\\_00101,](#page-15-3) [SRS\\_BSW\\_00358,](#page-16-6) [SRS\\_BSW\\_-](#page-16-7)

<span id="page-93-2"></span>[const ISO15118Chrg\\_ConfigType\\*](#page-52-5) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to configuration parameter set, used e.g., for post build parameters

94 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Description* –

*Variation* –

c

d

c

*Available via* Rte\_ISO15118Chrg.h

<span id="page-93-0"></span>**8.3 Function definitions**

*Status:* DRAFT

*Service ID [hex]* 0x1

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* ISO15118Chrg.h

*Service Name* ISO15118Chrg\_Init (draft) *Syntax* void ISO15118Chrg\_Init (

)

**Tags:** atp.Status=draft

[00414](#page-16-7)

*Description* This service initializes the ISO15118Chrg module **Tags:** atp.Status=draft

A 0x03 current in ampere V 0x04 voltage in volt W 0x05 power in watts Wh 0x06 energy in watthours

<span id="page-94-0"></span>**[CP\_SWS\_ISO15118Chrg\_00122] Definition of API function ISO15118Chrg\_Data**

EthTrcv\_LinkStateType TransceiverLinkState

<span id="page-94-2"></span>Interface

*Description* This API is called by the EthSM to inform the ISO15118Chrg module about the state of the data

<span id="page-94-1"></span>**[CP\_SWS\_ISO15118Chrg\_00131] Definition of callback function ISO15118Chrg\_**

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

info Provides the source buffer (SduDataPtr) and the number of bytes

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

TransceiverLinkState Actual transceiver link state of the specific network handle

**LinkIndication**

d

c

d

*Status:* DRAFT

*Service ID [hex]* 0x2

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**V2GTpCopyRxData**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* ISO15118Chrg.h

*Status:* DRAFT

*Service ID [hex]* 0x44

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-16-5)

)

*Service Name* ISO15118Chrg\_V2GTpCopyRxData (draft)

PduIdType id,

*Syntax* BufReq\_ReturnType ISO15118Chrg\_V2GTpCopyRxData (

*Parameters (in)* id Identification of the received I-PDU.

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

5

95 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-16-5)

)

*Service Name* ISO15118Chrg\_DataLinkIndication (draft)

link connection. **Tags:** atp.Status=draft

*Syntax* void ISO15118Chrg\_DataLinkIndication ( uint8 CtrlIdx,

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

4

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

<span id="page-95-0"></span>**[CP\_SWS\_ISO15118Chrg\_00125] Definition of callback function ISO15118Chrg\_**

id Identification of the transmitted I-PDU.

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

5

96 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

retransmit data after transmission problems.

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

layer. Each call to this function provides the next part of the I-PDU data. The size of the

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

**Tags:** atp.Status=draft

*Available via* ISO15118Chrg.h

*Status:* DRAFT

*Service ID [hex]* 0x43

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-16-5)

)

*Service Name* ISO15118Chrg\_V2GTpCopyTxData (draft)

PduIdType id,

*Syntax* BufReq\_ReturnType ISO15118Chrg\_V2GTpCopyTxData (

const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

**V2GTpCopyTxData**

c

d

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

to determine the size of the following CFs.

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

4 *Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr.

**Tags:** atp.Status=draft

This is a list of functions provided for other modules.

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00012,](#page-15-0) [SRS\\_BSW\\_00310](#page-16-5)

*Service Name* ISO15118Chrg\_V2GTpLocalIpAddrAssignmentChg (draft)

**Tags:** atp.Status=draft

*Syntax* void ISO15118Chrg\_V2GTpLocalIpAddrAssignmentChg (

TcpIp\_LocalAddrIdType IpAddrId, TcpIp\_IpAddrStateType State

*Available via* ISO15118Chrg.h

<span id="page-96-0"></span>**8.4 Callback notifications**

**V2GTpLocalIpAddrAssignmentChg**

)

*Status:* DRAFT

*Service ID [hex]* 0x18

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c

d

*Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

<span id="page-96-1"></span>**[CP\_SWS\_ISO15118Chrg\_00140] Definition of callback function ISO15118Chrg\_**

IpAddrId IP address Identifier, representing an IP address specified in the

controller 0).

State state of IP address assignment

*Description* The SoAd calls this API to inform the ISO15118Chrg module about the status of the IP address.

5

97 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-96-2"></span>TcpIp module configuraiton (e.g. static IPv4 address on EthIf

4

<span id="page-97-1"></span>**[CP\_SWS\_ISO15118Chrg\_00133] Definition of callback function ISO15118Chrg\_**

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

PDU failed.

*Description* Called by the lower layer after an I-PDU has been received or after the final I-PDU has been

<span id="page-97-0"></span>**[CP\_SWS\_ISO15118Chrg\_00141] Definition of callback function ISO15118Chrg\_**

5

98 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Available via* ISO15118Chrg\_SoAd.h

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-16-5)

)

*Service Name* ISO15118Chrg\_V2GTpRxIndication (draft) *Syntax* void ISO15118Chrg\_V2GTpRxIndication ( PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

received in case of segmentation.

**Tags:** atp.Status=draft

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00012,](#page-15-0) [SRS\\_BSW\\_00310](#page-16-5)

SoAd\_SoConIdType SoConId, SoAd\_SoConModeType Mode

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

*Service Name* ISO15118Chrg\_V2GTpSoConModeChg (draft) *Syntax* void ISO15118Chrg\_V2GTpSoConModeChg (

)

**V2GTpRxIndication**

*Status:* DRAFT

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**V2GTpSoConModeChg**

*Service ID [hex]* 0x21

*Sync/Async* Synchronous

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ISO15118Chrg.h

c

d

c

d

4

Mode new socket connection mode

*Description* The SoAd calls this API to inform the ISO15118Chrg module about the status of the socket

<span id="page-98-0"></span>**[CP\_SWS\_ISO15118Chrg\_00128] Definition of callback function ISO15118Chrg\_**

of the CP-SWS-SocketAdaptor shall be configured.

**Tags:** atp.Status=draft

*Service Name* ISO15118Chrg\_V2GTpStartOfReception (draft)

PduIdType id,

*Syntax* BufReq\_ReturnType ISO15118Chrg\_V2GTpStartOfReception (

id Identification of the I-PDU.

TpSduLength Total length of the N-SDU to be received.

protocol module.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

5

99 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

*Parameters (in)*

c

d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**V2GTpStartOfReception**

*Service ID [hex]* 0x46

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Status:* DRAFT

*Available via* ISO15118Chrg\_SoAd.h

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-16-5)

)

mode change.

SoConId socket connection index specifying the socket connection with the

connection. Note: The parameter SoAdSocketSoConModeChgNotifUpperLayerRef of SoAd SocketConnectionGroup in container SoAdSocketConnectionGroup (see ECUC\_SoAd\_00161)

info Pointer to a PduInfoType structure containing the payload data

shall be indicated by bufferSizePtr.

aborted. bufferSizePtr remains unchanged.

(without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

will be used to compute the Block Size (BS) in the transport

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

4 *Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

<span id="page-99-1"></span>**[CP\_SWS\_ISO15118Chrg\_00143] Definition of callback function ISO15118Chrg\_**

Length equal to 0. **Tags:** atp.Status=draft

*Upstream requirements:* [CP\\_RS\\_ChrgM\\_00012,](#page-15-0) [SRS\\_BSW\\_00310](#page-16-5)

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

**Tags:** atp.Status=draft

*Service Name* ISO15118Chrg\_V2GTpTxConfirmation (draft) *Syntax* void ISO15118Chrg\_V2GTpTxConfirmation ( PduIdType id,

)

*Available via* ISO15118Chrg.h

**V2GTpTxConfirmation**

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ISO15118Chrg.h

<span id="page-99-0"></span>**8.5 Scheduled functions**

*Status:* DRAFT

c

d

c

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer calls this API of the ISO15118Chrg module to inform the ISO15118Chrg module about the status of the transmitted PDU.

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

100 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-100-1"></span>**[CP\_SWS\_ISO15118Chrg\_00146] Definition of scheduled function**

*Description* This function performs the processing of the AUTOSAR ISO15118Chrg module's receive

<span id="page-100-0"></span>**[CP\_SWS\_ISO15118Chrg\_00145] Definition of scheduled function**

*Description* This function performs the processing of the AUTOSAR ISO15118Chrg module's transmit

101 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

**ISO15118Chrg\_MainFunction\_Rx** *Status:* DRAFT

*Service ID [hex]* 0x24

*Service ID [hex]* 0x23

d

c

d

c

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-16-5)

*Available via* ISO15118Chrg\_SchM.h

**ISO15118Chrg\_MainFunction\_Tx** *Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-16-5)

*Available via* ISO15118Chrg\_SchM.h

*Service Name* ISO15118Chrg\_MainFunction\_Tx (draft) *Syntax* void ISO15118Chrg\_MainFunction\_Tx ( void )

processing.

**Tags:** atp.Status=draft

*Service Name* ISO15118Chrg\_MainFunction\_Rx (draft) *Syntax* void ISO15118Chrg\_MainFunction\_Rx ( void )

processing.

**Tags:** atp.Status=draft

function shall only be used by other BSW modules that does not have a specific mode request

decrypted plaintext in the memory location pointed

the memory location pointed by the result pointer.

given key identified by the keyId. The given key contains the key elements for the password and salt. The derived key is stored in the key element with the id 1 of the key identified by targetCryptoKeyId.

the key exchange and stores the public key in the memory location pointed by the public value pointer.

exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is stored as a key element in the same

memory location pointed by the result pointer.

location pointed by the result pointer.

generated with the given data.

calculation and stores the signature in the memory

been configured then this callout shall be called.

element. The certificate configuration defines how the certificate submodule can find the element, e.g. by providing the object identifier (OID). This function is used to retrieve this information if only one element is assigned to the respective OID.

<span id="page-101-0"></span>**8.6 Expected interfaces**

<span id="page-101-1"></span>**8.6.1 Mandatory Interfaces**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-16-8)

*API Function Header File Description*

**module ISO15118Chrg**

d

<span id="page-101-2"></span>**[CP\_SWS\_ISO15118Chrg\_00147] Definition of mandatory interfaces required by**

BswM\_RequestMode BswM.h Generic function call to request modes. This

Csm\_Decrypt Csm.h Decrypts the given encrypted data and store the

Csm\_Encrypt Csm.h Encrypts the given data and store the ciphertext in

Csm\_KeyDerive Csm.h Derives a new key by using the key elements in the

Csm\_KeyElementSet Csm.h Sets the given key element bytes to the key

Csm\_KeyExchangeCalcSecret Csm.h Calculates the shared secret key for the key

Csm\_RandomGenerate Csm.h Generate a random number and stores it in the

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature

Csm\_SignatureVerify Csm.h Verifies the given signature by checking if it was

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

5

102 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

KeyM\_CertElementGet KeyM.h Provides the content of a specific certificate

Csm\_KeyExchangeCalcPubVal Csm.h Calculates the public value of the current user for

interface.

by the result pointer.

identified by keyId.

key.

client. The type of operation is specified in the first parameter KeyM\_ServiceCertificateType. Certificate operation requests are operated through this function. This function is only available if the configuration parameter KeyMServiceCertificate

management module to temporarily store the

previously provided with KeyM\_SetCertificate() against already stored and provided certificates

socket connection is possible for a dedicated remote address. It includes that the socket connection is bound to a socket, a physical address is available for the requested remote address and if a security association is configured that a secured connection

which shall be used for the socket connection

specified by SoConId is initiated.

FunctionEnabled is set to TRUE.

stored with other certificate IDs.

4

KeyM\_GetCertificate KeyM.h This function provides the DER encoded certificate

KeyM\_ServiceCertificate KeyM.h The key server requests an operation from the key

KeyM\_SetCertificate KeyM.h This function provides the certificate data to the key

KeyM\_Update KeyM.h This function is used to initiate the key generation or

SoAd\_CloseSoCon SoAd.h This service closes the socket connection specified

SoAd\_IsConnectionReady SoAd.h API allows to check if a communication over this

SoAd\_OpenSoCon SoAd.h This service opens the socket connection specified

SoAd\_RequestIpAddrAssignment SoAd.h By this API service the local IP address assignment

<span id="page-102-1"></span>**[CP\_SWS\_ISO15118Chrg\_00148] Definition of optional interfaces requested by**

103 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

KeyM\_VerifyCertificate KeyM.h This function verifies a certificate that was

PduR\_ISO15118ChrgTransmit PduR\_ISO15118Chrg.h Requests transmission of a PDU.

SoAd\_IfTransmit SoAd.h Requests transmission of a PDU.

c

d

c

<span id="page-102-0"></span>**8.6.2 Optional Interfaces**

**module ISO15118Chrg**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-16-8)

*API Function Header File Description*

Det\_ReportError Det.h Service to report development errors.

data

certificate.

update process.

by SoConId.

by SoConId.

is already established.

*API Function Header File Description*

<span id="page-103-0"></span>**8.6.3 Configurable Interfaces**

<span id="page-103-1"></span>**8.7 Service Interfaces**

<span id="page-103-2"></span>**8.7.1 Charge Parameters**

*Status:* DRAFT

*IsService* true *Variation* –

*Possible Errors*

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ChargeParameters (draft)

*Operation* AuthorizationParams

*Parameters* ResponseCode

*Comment* Get Id. *Mapped to API* – *Variation* –

This section provides the necessary service interfaces.

<span id="page-103-3"></span>**[CP\_SWS\_ISO15118Chrg\_00150] Definition of ClientServerInterface ChargePa-**

0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

<span id="page-103-9"></span>Slac state available

<span id="page-103-10"></span>Slac state not available

<span id="page-103-11"></span>State details available

State details not available

Connection details available

<span id="page-103-8"></span>Connection details not available

<span id="page-103-6"></span><span id="page-103-5"></span>SLACSTATEAVAILABLE

STATENOTAVAILABLE

CONNECTIONDETAIL-

CONNECTIONDETAIL-SNOTAVAILABLE

EDETAILSAVAILABLE

<span id="page-103-12"></span><span id="page-103-4"></span>STATEDETAILSNO-TAVAILABLE

*Type* [ISO15118Chrg\\_ResponseCodeType](#page-81-2)

5

104 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Comment* ISO15118 module uses this interface to request data from the ASW.

<span id="page-103-13"></span>**Tags:** atp.Status=draft

2 ISO15118CHRG\_

4 ISO15118CHRG\_

5 ISO15118CHRG\_

7 ISO15118CHRG\_

3 ISO15118CHRG\_SLAC-

<span id="page-103-7"></span>SAVAILABLE

6 ISO15118CHRG\_STAT-

Not applicable.

**rameters**

d

4

*Comment* Id as per ISO15118-2. String will be implemented as an array of uint8's.

*Comment* Response code as per ISO15118-2

*Type* [ISO15118Chrg\\_DC\\_EVStatusType](#page-69-2)

*Comment* DC\_EVStatus as per ISO15118-2

*Type* [ISO15118Chrg\\_ResponseCodeType](#page-81-2)

*Comment* ResponseCode as per ISO15118-2

*Type* [ISO15118Chrg\\_DC\\_EVSEStatusType](#page-68-2)

*Comment* DC\_EVSEStatus as per ISO15118-2

*Type* [ISO15118Chrg\\_AC\\_EVChargeParameterType](#page-52-6)

*Comment* AC\_EVChargeParameter as per ISO15118-2

*Type* [ISO15118Chrg\\_DC\\_EVChargeParameterType](#page-63-5)

*Comment* DC\_EVChargeParameter as per ISO15118-2. 5

105 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Type* [ISO15118Chrg\\_StringType](#page-90-4)

*Direction* IN

*Variation* –

*Direction* OUT

*Variation* –

<span id="page-104-1"></span>[E\\_NOT\\_OK](#page-103-6)

DC\_EVStatus

*Direction* IN

*Variation* – ResponseCode

*Direction* IN

*Variation* – DC\_EVSEStatus

*Direction* IN

*Variation* –

AC\_EVChargeParameter

*Direction* IN

*Variation* – DC\_EVChargeParameter

*Direction* IN

<span id="page-104-0"></span>[E\\_NOT\\_OK](#page-103-6)

*Operation* ChargeParameterDiscoveryParams *Comment* Get charge discovery parameters.

Id

*Comment* Get parameters for cable check.

*Possible Errors* [E\\_OK](#page-103-5)

*Mapped to API* – *Variation* –

*Possible Errors* [E\\_OK](#page-103-5)

*Mapped to API* – *Variation* –

*Parameters*

*Parameters*

*Operation* CableCheckParams

4

*Type* [ISO15118Chrg\\_ResponseCodeType](#page-81-2)

*Comment* Response code as per ISO15118-2

*Type* [ISO15118Chrg\\_SAScheduleListType](#page-85-5)

*Comment* SAScheduleList as per ISO15118-2

*Type* [ISO15118Chrg\\_AC\\_EVSEChargeParameterType](#page-53-2)

*Comment* AC\_EVSEChargeParameter as per ISO15118-2

*Type* [ISO15118Chrg\\_DC\\_EVSEChargeParameterType](#page-66-4)

*Comment* DC\_EVSEChargeParameter as per ISO15118-2

*Comment* MaxEntriesSAScheduleTuple as per ISO15118.

*Comment* RequestedEnergyTransferMode as per ISO15118-2

*Type* [ISO15118Chrg\\_EnergyTransferModeType](#page-70-4)

*Type* [ISO15118Chrg\\_ResponseCodeType](#page-81-2)

*Comment* Response code as per ISO15118-2

5

106 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Variation* – ResponseCodeType

*Direction* IN

*Variation* – SAScheduleList

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

*Variation* –

*Direction* OUT

*Variation* –

<span id="page-105-0"></span>[E\\_NOT\\_OK](#page-103-6)

ResponseCode

*Direction* IN

*Variation* – SAScheduleTupleID

*Type* uint8

*Possible Errors* [E\\_OK](#page-103-5)

*Mapped to API* – *Variation* –

*Parameters*

*Operation* ChargingStatusParams

AC\_EVSEChargeParameter

DC\_EVSEChargeParameter

MaxEntriesSAScheduleTuple *Type* uint16 *Direction* OUT

RequestedEnergyTransferMode

*Comment* Send response code, SAScheduleTupleID, AC\_EVSEStatusPtr.

4

*Comment* SAScheduleTupleID as per ISO15118-2

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Comment* EVSEMaxCurrent as per ISO15118-2

*Type* [ISO15118Chrg\\_AC\\_EVSEStatusType](#page-54-2)

*Comment* AC\_EVSEStatus as per ISO15118-2

*Type* [ISO15118Chrg\\_DC\\_EVStatusType](#page-69-2)

*Comment* DC\_EVStatus as per ISO15118-2

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Comment* EVTargetCurrent as per ISO15118-2

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Comment* EVMaximumVoltageLimit as per ISO15118-2

*Comment* EVMaximumPowerLimit as per ISO15118-2

*Comment* EVMaximumPowerLimit as per ISO15118-2

5

107 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Direction* IN

*Variation* – EVSEMaxCurrent

*Direction* IN

*Variation* – AC\_EVSEStatus

*Direction* IN

*Variation* –

<span id="page-106-0"></span>[E\\_NOT\\_OK](#page-103-6)

*Comment* Get Current demand request parameters.

DC\_EVStatus

*Direction* IN

*Variation* – EVTargetCurrentPtr

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

EVMaximumVoltageLimitPtr

EVMaximumCurrentLimitPtr

EVMaximumPowerLimitPtr

RemainingTimeToFullSoCPtr

*Operation* CurrentDemandParams

*Possible Errors* [E\\_OK](#page-103-5)

*Mapped to API* – *Variation* –

*Parameters*

4

*Comment* The ASW provides the parameter RemainingTimeToFullSoC to the ISO15118.

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Comment* EVTargetVoltage as per Iso15118-2.

*Type* [ISO15118Chrg\\_ResponseCodeType](#page-81-2)

*Comment* Response Code as per ISO15118-2.

*Type* [ISO15118Chrg\\_DC\\_EVSEStatusType](#page-68-2)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Comment* EVSEPresentVoltage as per ISO15118-2.

*Comment* EVSEPresentCurrent as per ISO15118-2

*Comment* EVSECurrentLimitAchieved as per ISO15118-2

*Comment* EVSEVoltageLimitAchieved as per ISO15118-2

5

108 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Comment* ISO15118 provides the DC\_EVSEStatus to ASW.

*Comment* RemainingTimeToBulkSoC as per ISO15118-2

*Direction* IN

*Variation* –

*Direction* IN

*Variation* – EVTargetVoltagePtr

*Direction* IN

*Variation* – ResponseCodeType

*Direction* IN

*Variation* – DC\_EVSEStatus

*Direction* IN

*Variation* – EVSEPresentVoltage

*Direction* IN

*Variation* – EVSEPresentCurrent

*Direction* IN

*Variation* –

*Variation* –

*Variation* – EVSEPowerLimitAchieved *Type* boolean

EVSECurrentLimitAchieved *Type* boolean *Direction* IN

EVSEVoltageLimitAchieved *Type* boolean *Direction* IN

RemainingTimeToBulkSoCPtr

4

*Comment* EVSEPowerLimitAchieved as per ISO15118-2

*Comment* EVSEMaximumPowerLimit as per ISO15118-2

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_EVSEIdType](#page-71-5)

*Comment* EVSEID as per ISO15118-2

*Comment* Defines length of EVSEID argument.

*Comment* SAScheduleTupleID as per ISO15118-2

*Type* [ISO15118Chrg\\_MeterInfoType](#page-73-2)

*Comment* MeterInfo as per ISO15118-2

*Comment* BulkCharging as per ISO15118-2.

*Comment* ChargingComplete as per ISO15118-2

5

109 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

*Direction* IN

*Variation* – EVSEID\_Length *Type* uint8 *Direction* IN

*Variation* – SAScheduleTupleID *Type* uint8 *Direction* IN

*Variation* – MeterInfo

*Direction* IN

*Variation* – BulkChargingComplete *Type* boolean *Direction* OUT

*Variation* – ChargingComplete *Type* boolean *Direction* OUT

*Variation* –

<span id="page-108-0"></span>[E\\_NOT\\_OK](#page-103-6)

*Comment* Error notification to the upper layer.

*Possible Errors* [E\\_OK](#page-103-5)

*Mapped to API* – *Variation* –

*Operation* ErrorNotification

*Parameters* ResponseCode

EVSEID

EVSEMaximumPowerLimit

4

*Type* [ISO15118Chrg\\_ResponseCodeType](#page-81-2)

*Comment* Response code as per ISO15118-2

*Type* [ISO15118Chrg\\_ResponseCodeType](#page-81-2)

*Comment* Response code as per ISO15118-2

*Type* [ISO15118Chrg\\_eMAIDType](#page-70-5)

*Comment* eMAID as per ISO15118-2.

*Comment* Define length of eMAID.

*Type* [ISO15118Chrg\\_CertificateChainType](#page-56-4)

*Type* [ISO15118Chrg\\_ResponseCodeType](#page-81-2)

*Comment* Response code as per ISO15118-2

<span id="page-109-0"></span>5

110 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Comment* ContractSignatureCertificateChain as per ISO15118-2.

*Comment* ISO15118 provides the EVSETimeStamp to ASW

*Direction* IN

<span id="page-109-1"></span>*Variation* –

*Comment* Get eMAID and ContractSignatureCertificateChain.

ResponseCodeType

*Direction* IN

*Variation* – EVSETimeStamp *Type* uint32 *Direction* IN

*Variation* –

*Direction* OUT

*Variation* – eMAID\_Length *Type* uint8 *Direction* OUT

*Variation* –

*Direction* OUT

*Variation* –

ResponseCodeType

*Direction* IN

[E\\_NOT\\_OK](#page-103-6)

*Operation* PaymentServiceSelectionParams *Comment* Get PaymentOption and ServiceList.

*Possible Errors* [E\\_OK](#page-103-5)

*Mapped to API* – *Variation* –

*Parameters*

ContractSignatureCertChain

eMAID

*Possible Errors* –

*Mapped to API* – *Variation* –

*Parameters*

*Operation* PaymentDetailsParams

4

*Type* [ISO15118Chrg\\_PaymentOptionType](#page-76-4)

*Comment* PaymentOption as per ISO15118-2

*Comment* ServiceList as per ISO15118-2

*Type* [ISO15118Chrg\\_SelectedServiceListType](#page-86-2)

*Comment* Get ChargeProgress, SAScheduleTupleId, ChargingProfile, DC\_EVPowerDeliveryParameter.

*Type* [ISO15118Chrg\\_DC\\_EVPowerDeliveryParameterType](#page-66-5)

*Comment* DC\_EVPowerDeliveryParameter as per ISO15118-2.

*Comment* ISO15118 provides the AC\_EVSEStatus to the ASW.

*Comment* ISO15118 provides the DC\_EVSEStatus to the ASW.

*Type* [ISO15118Chrg\\_ResponseCodeType](#page-81-2)

*Comment* ResponseCode as per ISO15118-2

*Type* [ISO15118Chrg\\_AC\\_EVSEStatusType](#page-54-2)

*Type* [ISO15118Chrg\\_DC\\_EVSEStatusType](#page-68-2)

*Type* [ISO15118Chrg\\_ChargeProgressType](#page-57-2)

*Comment* ChargeProgress as per ISO15118-2.

5

111 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Variation* – SelectedPaymentOption

*Direction* OUT

*Direction* OUT

DC\_EVPowerDeliveryParameter

*Variation* –

*Direction* IN

*Variation* – ResponseCodeType

*Direction* IN

*Variation* – AC\_EVSEStatus

*Direction* IN

*Variation* – DC\_EVSEStatus

*Direction* IN

*Variation* – ChargeProgress

*Direction* OUT

*Direction* OUT

*Variation* – SAScheduleTupleID *Type* uint8

<span id="page-110-0"></span>[E\\_NOT\\_OK](#page-103-6)

*Possible Errors* [E\\_OK](#page-103-5)

*Mapped to API* – *Variation* –

*Parameters*

*Operation* PowerDeliveryParams

*Variation* – SelectedServiceList

4

*Comment* SAScheduleTupleId as per ISO15118-2.

*Type* [ISO15118Chrg\\_ChargingProfileType](#page-59-4)

*Comment* ChargingProfile as per ISO15118-2.

*Type* [ISO15118Chrg\\_DC\\_EVStatusType](#page-69-2)

*Comment* DC\_EVSEStatus as per ISO15118-2

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Type* [ISO15118Chrg\\_ResponseCodeType](#page-81-2)

*Comment* Response code as per ISO15118-2

*Type* [ISO15118Chrg\\_DC\\_EVSEStatusType](#page-68-2)

*Comment* DC\_EVSEStatus as per ISO15118-2

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Comment* EVSEPresentVoltage as per ISO15118-2

5

112 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Comment* EVSEPresentVoltage as per ISO15118-2.

*Comment* EVSEPresentCurrent as per ISO15118-2.

*Variation* – ChargingProfile

*Direction* OUT

*Variation* –

<span id="page-111-0"></span>[E\\_NOT\\_OK](#page-103-6)

DC\_EVStatus

*Direction* IN

*Variation* – EVTargetVoltage

*Direction* IN

*Variation* – EVTargetCurrent

*Direction* IN

*Variation* – ResponseCodeType

*Direction* IN

*Variation* – DC\_EVSEStatus

*Direction* IN

*Variation* – EVSEPresentVoltage

*Direction* IN

*Variation* –

*Possible Errors* [E\\_OK](#page-103-5)

*Mapped to API* – *Variation* –

*Parameters*

*Operation* PreChargeParams

*Comment* Get pre charge parameters.

<span id="page-112-0"></span>4

*Comment* This parameter provides the Secc Ip address to the application software.

*Comment* This parameter provides the Secc port number to the application software.

*Comment* Value 1 for IP address assigned, Value 0 for IP address not assigned

*Comment* Value 1 for TLS successful, Value 0 for TLS unsuccessful

<span id="page-112-1"></span>[ISO15118CHRG\\_CONNECTIONDETAILSNOTAVAILABLE](#page-103-8)

*Type* [ISO15118Chrg\\_ResponseCodeType](#page-81-2)

*Comment* Response code as per ISO15118-2

*Type* [ISO15118Chrg\\_ServiceParameterListTypePtr](#page-88-4)

5

113 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Possible Errors* [E\\_OK](#page-103-5)

*Mapped to API* – *Variation* –

*Parameters*

[E\\_NOT\\_OK](#page-103-6)

SeccIpAddr

*Type* uint64 *Direction* IN

*Variation* – SeccPortNumber *Type* uint16 *Direction* IN

*Variation* –

*Direction* IN

*Variation* –

*Variation* –

*Variation* – *Possible Errors* [ISO15118CHRG\\_CONNECTIONDETAILSAVAILABLE](#page-103-7)

ResponseCode

*Direction* IN

*Variation* – ServiceParameterListPtr

*Direction* IN

*Operation* ServiceDetailParams *Comment* Get ServiceId

*Mapped to API* – *Variation* –

*Parameters*

*Type* boolean *Direction* IN

TLSAssignmentSucceeded *Type* boolean *Direction* IN

TLSInfo

*Comment* Acquire SeccIp, Secc Port Number and TLS connection information.

*Type* [ISO15118Chrg\\_StringType](#page-90-4)

IPAddressAssignmentSucceeded

*Comment* TLS information, such as version info.

*Operation* SeccConnectionParams

4

*Comment* ServiceParameterList as per ISO15118-2

*Comment* ServiceId as per ISO15118-2

*Type* [ISO15118Chrg\\_ResponseCodeType](#page-81-2)

*Comment* Response code as per ISO15118-2

*Type* [ISO15118Chrg\\_PaymentOptionListType](#page-76-5)

*Comment* PaymentOptionList as per ISO15118-2

*Type* [ISO15118Chrg\\_ChargeServiceType](#page-58-2)

*Comment* Charge service as per ISO15118-2

*Type* [ISO15118Chrg\\_ServiceListType](#page-88-5)

*Comment* Service list as per ISO15118-2

*Type* [ISO15118Chrg\\_ServiceScopeType](#page-89-4)

*Comment* ServiceScope as per ISO15118-2

*Type* [ISO15118Chrg\\_ServiceCategoryType](#page-87-4)

*Comment* ServiceCategory as per ISO15118-2

5

114 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Variation* – ServiceId

*Variation* –

<span id="page-113-0"></span>[E\\_NOT\\_OK](#page-103-6)

*Comment* Get ServiceScope and ServiceCategory.

ResponseCode

*Direction* IN

*Variation* – PaymentOptionList

*Direction* IN

*Variation* – ChargeService

*Direction* IN

*Variation* – ServiceList

*Direction* IN

*Variation* – ServiceScope

*Direction* OUT

*Direction* OUT

*Variation* –

*Variation* – ServiceCategory

*Operation* ServiceDiscoveryParams

*Possible Errors* [E\\_OK](#page-103-5)

*Mapped to API* – *Variation* –

*Parameters*

*Type* uint16 *Direction* OUT

<span id="page-114-0"></span>4

*Type* [ISO15118Chrg\\_ResponseCodeType](#page-81-2)

*Comment* Response code as per ISO15118-2

*Comment* EVSETimeStamp as per ISO15118-2

*Type* [ISO15118Chrg\\_ResponseCodeType](#page-81-2)

*Comment* ResponseCode as per ISO15118-2

*Type* [ISO15118Chrg\\_ChargingSessionType](#page-61-5)

*Comment* ChargingSession as per ISO15118-2.

*Comment* 1: EVSE\_FOUND , 0: EVSE\_NOT\_FOUND

5

115 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Possible Errors* [E\\_OK](#page-103-5)

*Mapped to API* – *Variation* –

*Possible Errors* [E\\_OK](#page-103-5)

*Mapped to API* – *Variation* –

*Possible Errors* [E\\_OK](#page-103-5)

*Mapped to API* – *Variation* –

*Parameters*

*Operation* SlacStateParams

*Comment* Acquire SLAC information.

*Parameters*

*Operation* SessionStopParams *Comment* Get ChargingSession.

*Parameters*

*Operation* SessionSetupParams

[E\\_NOT\\_OK](#page-103-6)

ResponseCode

*Direction* IN

*Variation* – EVSETimeStamp *Type* uint32 *Direction* IN

*Variation* –

ResponseCodeType

*Direction* IN

*Variation* – ChargingSession

*Direction* OUT

*Variation* –

<span id="page-114-2"></span>[E\\_NOT\\_OK](#page-103-6)

EVSEState

*Type* boolean *Direction* IN

*Variation* –

<span id="page-114-1"></span>[E\\_NOT\\_OK](#page-103-6)

*Comment* Handle EVCCID for session setup.

4

*Type* [ISO15118Chrg\\_ChargingSequenceStateType](#page-59-5)

*Comment* This enumeration provides the state information.

*Type* [ISO15118Chrg\\_ChargingSequenceSubStateType](#page-60-2)

<span id="page-115-1"></span>[ISO15118CHRG\\_STATEDETAILSNOTAVAILABLE](#page-103-12)

*Type* [ISO15118Chrg\\_AppProtocolType\\_ArrayType](#page-56-5)

*Comment* AppProtocol as per ISO15118-2

*Type* [ISO15118Chrg\\_PhysicalValueType](#page-77-4)

*Comment* EVSEPresentVoltage as per ISO15118-2

*Type* [ISO15118Chrg\\_ResponseCodeType](#page-81-2)

*Comment* ResponseCode as per ISO15118-2

5

116 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-115-0"></span>[ISO15118CHRG\\_SLACSTATENOTAVAILABLE](#page-103-10)

*Possible Errors* [ISO15118CHRG\\_SLACSTATEAVAILABLE](#page-103-9)

*Comment* Provides the current state of the ISO15118 state machine

ChargingSequenceState

ChargingSequenceSubState

*Direction* IN

*Variation* –

*Direction* IN *Comment* –

*Variation* – *Possible Errors* [ISO15118CHRG\\_STATEDETAILSAVAILABLE](#page-103-11)

*Operation* SupportedAppProtocolParams

*Comment* Get SupportedAppProtocol parameters.

AppProtocol

*Direction* OUT

EVSEPresentVoltage

*Direction* IN

*Variation* – ResponseCode

*Direction* IN

*Variation* –

DC\_EVSEStatus

*Variation* –

<span id="page-115-2"></span>[E\\_NOT\\_OK](#page-103-6)

*Operation* WeldingDetectionParams *Comment* Get DC\_EVStatus.

*Operation* StateParams

*Mapped to API* – *Variation* –

*Mapped to API* – *Variation* –

*Possible Errors* [E\\_OK](#page-103-5)

*Mapped to API* – *Variation* –

*Parameters*

*Parameters*

*Parameters*

4

<span id="page-116-1"></span>**[CP\_SWS\_ISO15118Chrg\_00149] Definition of ClientServerInterface ChargeCon-**

*Comment* Using this interface, the application software can fetch connection details from the ISO15118.

0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

Connection details available

<span id="page-116-5"></span>State available

<span id="page-116-6"></span>State not available

Connection details not available

*Type* [ISO15118Chrg\\_DC\\_EVSEStatusType](#page-68-2)

*Comment* DC\_EVSEStatus as per ISO15118-2

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-103-6)

*Possible Errors* [E\\_OK](#page-103-5)

<span id="page-116-0"></span>**8.7.2 Charge Control**

*Status:* DRAFT

*IsService* true *Variation* –

*Possible Errors*

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

<span id="page-116-7"></span>**Tags:** atp.Status=draft

4 ISO15118CHRG\_

5 ISO15118CHRG\_

8 ISO15118CHRG\_

9 ISO15118CHRG\_

using this operation.

StateMachineControl

*Direction* IN

SAVAILABLE

<span id="page-116-4"></span><span id="page-116-3"></span>CONNECTIONDETAIL-

CONNECTIONDETAIL-SNOTAVAILABLE

STATEAVAILABLE

<span id="page-116-2"></span>STATEUNAVAILABLE

*Comment* The application software can control the state machine of the ISO15118 charging manager

*Type* [ISO15118Chrg\\_StateMachineControlType](#page-89-5)

*Comment* This enumeration provides the different control states. 5

117 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Name* ChargeControl (draft)

*Operation* SetChargeState

*Mapped to API* – *Variation* –

*Parameters*

c

**trol**

d

4

*Comment* 1: CP\_LINE\_ACTIVE , 0: CP\_LINE\_INACTIVE

<span id="page-117-2"></span>**[CP\_SWS\_ISO15118Chrg\_00152] Definition of Port ChargeParametersPort re-**

*Description* This is a required port at the application software side using which Tx\Rx parameters are

118 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

*Variation* –

*Comment* Acquire Cp line status information from application software.

*Type* boolean *Direction* IN

[ISO15118CHRG\\_STATEUNAVAILABLE](#page-116-6)

<span id="page-117-3"></span>[E\\_NOT\\_OK](#page-116-4)

CpLineStatus

*Variation* –

*Possible Errors* [ISO15118CHRG\\_STATEAVAILABLE](#page-116-5)

*Possible Errors* [E\\_OK](#page-116-3)

*Mapped to API* – *Variation* –

<span id="page-117-0"></span>**8.8 Ports Interfaces**

<span id="page-117-1"></span>**8.8.1 Required Service Port**

**quired by module ISO15118Chrg** *Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Name* ChargeParametersPort (draft)

*Variation* –

*Kind* RequiredPort *Interface* [ChargeParameters](#page-103-13)

exchanged via V2G messages.

**Tags:** atp.Status=draft

The necessary ports are provided here.

*Parameters*

c

d

c

*Operation* SetCpLineStatus

<span id="page-118-1"></span>**[CP\_SWS\_ISO15118Chrg\_00151] Definition of Port ChargeControlPort provided**

*Description* This is a provided port at the ISO15118 BSW module to control the state of the ISO15118, and

119 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-118-0"></span>**8.8.2 Provided Service Port**

**by module ISO15118Chrg** *Status:* DRAFT

*Variation* –

d

c

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-15-2)

*Kind* ProvidedPort *Interface* [ChargeControl](#page-116-7)

fetch connection details. **Tags:** atp.Status=draft

*Name* ChargeControlPort (draft)

EthTrcvGetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*\*)

TcpIp\_RequestIpAddrAssignment(Std\_ReturnType, TcpIp\_LocalAddrIdType, TcpIp\_IpAddrAssignmentType, const TcpIp\_SockAddrType\*, uint8, const TcpIp\_SockAddrType\*)

«module» EthIf

<span id="page-119-0"></span>**9 Sequence diagrams**

ISO15118Chrg\_DataLinkIndication (uint8, EthTrcv\_LinkStateType)

<span id="page-119-2"></span>**9.2 Start IP Address Assignment**

SoAd\_RequestIpAddrAssignment(Std\_ReturnType, SoAd\_SoConIdType, TcpIp\_IpAddrAssignmentType, const TcpIp\_SockAddrType\*, uint8, const TcpIp\_SockAddrType\*)

«module» EthSM

> EthIf\_TransceiverGetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*\*)

**Figure 9.1: Data Link Indication**

«module» SoAd

**Figure 9.2: IP Address Assignment**

120 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-119-1"></span>**9.1 Data Link Indication**

«module» ISO15118Chrg

«module» ISO15118Chrg AUTOSAR CP R24-11

«module» EthTrcv

«module» TcpIp

«module» SoAd

<span id="page-120-0"></span>**9.3 SECC Discovery Process**

ISO15118Chrg\_V2GTpRxIndication (PduIdType, Std\_ReturnType)

ISO15118Chrg

«module» PduR

ISO15118Chrg\_V2GTpSoConModeChg(SoAd\_SoConIdType, SoAd\_SoConModeType)

SoAd\_OpenSoCon(Std\_ReturnType, SoAd\_SoConIdType)

PduR\_ISO15118ChrgTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

SoAd\_CloseSoCon(Std\_ReturnType, SoAd\_SoConIdType, boolean)

ISO15118Chrg\_V2GTpSoConModeChg(SoAd\_SoConIdType, SoAd\_SoConModeType)

**Figure 9.3: SECC Discovery**

121 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

«module» Grid

PduR\_SoAdIfRxIndication (PduIdType, const PduInfoType\*)

SoAd\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

AUTOSAR CP R24-11

SoAd\_MainFunction()

sent SDP request via ethernet stack()

SoAd\_MainFunction()

Sent ISO15118Chrg message via ethernet stack()

«module» SoAd

«module» PduR

SoAd\_OpenSoCon(Std\_ReturnType, SoAd\_SoConIdType)

ISO15118Chrg\_V2GTpSoConModeChg(SoAd\_SoConIdType, SoAd\_SoConModeType)

(PduIdType, Std\_ReturnType) ISO15118Chrg\_V2GTpTxConfirmation

**Figure 9.4: Transmission**

122 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

PduR\_ISO15118ChrgTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

(PduIdType, Std\_ReturnType)

ISO15118Chrg\_V2GTpCopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, const RetryInfoType\*, PduLengthType\*\*)

Copy data()

«module» Grid

PduR\_SoAdTpCopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, const RetryInfoType\*, PduLengthType\*\*)

SoAd\_TpTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SoAdTpTxConfirmation

<span id="page-121-0"></span>**9.4 Transmission**

ISO15118Chrg

«module» SoAd

Message from Grid()

«module» PduR

PduInfoType\*, PduLengthType, PduLengthType\*\*) ISO15118Chrg\_V2GTpStartOfReception

ISO15118Chrg\_V2GTpSoConModeChg(SoAd\_SoConIdType, SoAd\_SoConModeType)

**Figure 9.5: Reception**

123 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

SoAd\_CloseSoCon(Std\_ReturnType, SoAd\_SoConIdType, boolean)

ISO15118Chrg\_V2GTpRxIndication (PduIdType, Std\_ReturnType)

ISO15118Chrg\_V2GTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*\*)

(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*\*)

Copy data()

«module» Grid

PduR\_SoAdTpCopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, const RetryInfoType\*, PduLengthType\*\*)

PduR\_SoAdTpRxIndication(PduIdType, Std\_ReturnType)

PduR\_SoAdTpStartOfReception (BufReq\_ReturnType, PduIdType, const

<span id="page-122-0"></span>**9.5 Reception**

ISO15118Chrg

<span id="page-123-0"></span>**10 Configuration specification**

<span id="page-123-1"></span>**10.1 How to read this chapter**

**Module Name** ISO15118Chrg

**Supported Config Variants** VARIANT-PRE-COMPILE

**Post-Build Variant Support** false

ISO15118Chrg.

SWS\_BSWGeneral.

<span id="page-123-3"></span>**10.2.1 ISO15118Chrg**

*Status:* DRAFT

**Included Containers**

d

c

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-123-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-123-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

**[ECUC\_ISO15118Chrg\_00001] Definition of EcucModuleDef ISO15118Chrg**

[ISO15118ChrgGeneral](#page-124-1) 1 General configuration of the ISO15118 module.

[ISO15118ChrgTimer](#page-127-0) 0..\* Configuration of ISO15118Chrg Timers.

[ISO15118ChrgService](#page-133-2) 1 Configuration paramters to configure the ISO15118ChrgService

124 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

[ISO15118ChrgV2GTP](#page-128-1) 0..1 Configuration of the Vehicle to Grid Transport Protocol

<span id="page-123-4"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

intend to leave Chapter [10.1](#page-123-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-134-0) specifies published information of the module ISO15118Chrg.

<span id="page-123-2"></span>**10.2 Containers and configuration parameters**

**Description** Configuration of the ISO15118 module.

**Container Name Multiplicity Scope / Dependency**

ISO15118ChrgTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ISO15118ChrgV2GTP: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ISO15118ChrgService: EcucParamConfContainerDef

ISO15118ChrgGeneral: EcucParamConfContainerDef

+container

+container

**Figure 10.1: Top level configuration structure of ISO15118Chrg**

**[ECUC\_ISO15118Chrg\_00009] Definition of EcucParamConfContainerDef**

+container

+container

ISO15118Chrg: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

+module

<span id="page-124-0"></span>**10.2.2 ISO15118ChrgGeneral**

**Container Name** ISO15118ChrgGeneral **Parent Container** [ISO15118Chrg](#page-123-4)

**Description** General configuration of the ISO15118 module.

<span id="page-124-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[ISO15118ChrgDevErrorDetect](#page-125-0) 1 [\[ECUC\\_ISO15118Chrg\\_00029\]](#page-125-1) [ISO15118ChrgMainFunctionCycleTime](#page-125-2) 1 [\[ECUC\\_ISO15118Chrg\\_00031\]](#page-125-3) [ISO15118ChrgVersionInfoApi](#page-126-1) 1 [\[ECUC\\_ISO15118Chrg\\_00030\]](#page-126-2)

125 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

**ISO15118ChrgGeneral**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

d

c

AUTOSARParameterDefinition: EcucDefinitionCollection (from ECUCParameterDefinitions)

<span id="page-125-1"></span>**[ECUC\_ISO15118Chrg\_00029] Definition of EcucBooleanParamDef**

**Description** Switches the development error detection and notification on or off.

**Tags:** atp.Status=draft

<span id="page-125-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** This parameter defines the cycle time in seconds of the periodic calling of ISO15118Chrg main function. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

126 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-125-3"></span>**[ECUC\_ISO15118Chrg\_00031] Definition of EcucFloatParamDef ISO15118Chrg**

<span id="page-125-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**ISO15118ChrgDevErrorDetect**

**Multiplicity** 1

**Value Configuration Class**

**MainFunctionCycleTime**

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

*Status:* DRAFT

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** ISO15118ChrgDevErrorDetect **Parent Container** [ISO15118ChrgGeneral](#page-124-1)

**Type** EcucBooleanParamDef

**Parameter Name** ISO15118ChrgMainFunctionCycleTime

**Parent Container** [ISO15118ChrgGeneral](#page-124-1)

**Type** EcucFloatParamDef

*Status:* DRAFT

d

c

d

c

<span id="page-126-2"></span>**[ECUC\_ISO15118Chrg\_00030] Definition of EcucBooleanParamDef**

**Pre-compile time** X All Variants

ISO15118ChrgDevErrorDetect: EcucBooleanParamDef defaultValue = false ISO15118ChrgVersionInfoApi: EcucBooleanParamDef defaultValue = false

ISO15118ChrgMainFunctionCycleTime: EcucFloatParamDef

> min = 0 max = INF

+parameter

**Figure 10.2: General Configuration parameters of ISO15118Chrg**

**[ECUC\_ISO15118Chrg\_00033] Definition of EcucParamConfContainerDef**

127 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

+parameter

**Link time** –

**Post-build time** –

**ISO15118ChrgVersionInfoApi**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-126-0"></span>**10.2.3 ISO15118ChrgTimer**

**ISO15118ChrgTimer**

*Status:* DRAFT

d

**Parameter Name** ISO15118ChrgVersionInfoApi **Parent Container** [ISO15118ChrgGeneral](#page-124-1)

**Type** EcucBooleanParamDef

**Description** Enables and disables the version info API.

ISO15118ChrgGeneral:

EcucParamConfContainerDef +parameter

<span id="page-126-1"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

d

c

**Container Name** ISO15118ChrgTimer **Parent Container** [ISO15118Chrg](#page-123-4)

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**V2gEvccMsgTimeout**

**Multiplicity** 1

**Default value** –

**Scope / Dependency** scope: ECU

*Status:* DRAFT

c

d

c

**Description** Configuration of ISO15118Chrg Timers.

**Parameter Name** ISO15118ChrgV2gEvccMsgTimeout

ISO15118ChrgTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Parent Container** [ISO15118ChrgTimer](#page-127-0)

**Type** EcucFloatParamDef **Range** [-INF .. INF]

<span id="page-127-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[ISO15118ChrgV2gEvccMsgTimeout](#page-127-1) 1 [\[ECUC\\_ISO15118Chrg\\_00013\]](#page-127-2)

<span id="page-127-2"></span>**[ECUC\_ISO15118Chrg\_00013] Definition of EcucFloatParamDef ISO15118Chrg**

**Description** This parameter define the maximum time that is allowed between a request and its corresponding response message.

+parameter

**Figure 10.3: ISO15118Chrg Timers**

128 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

ISO15118ChrgV2gEvccMsgTimeout: EcucFloatParamDef

<span id="page-127-1"></span>**Tags:** atp.Status=draft

**[ECUC\_ISO15118Chrg\_00010] Definition of EcucParamConfContainerDef**

<span id="page-128-0"></span>**10.2.4 ISO15118ChrgV2GTP**

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**V2GSrcTcpDataRef**

**Multiplicity** 1

**Multiplicity Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

*Status:* DRAFT

**Container Name** ISO15118ChrgV2GTP **Parent Container** [ISO15118Chrg](#page-123-4)

**Description** Configuration of the Vehicle to Grid Transport Protocol **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** ISO15118ChrgV2GSrcTcpDataRef

**Type** Reference to SoAdSocketConnectionGroup

**Parent Container** [ISO15118ChrgV2GTP](#page-128-1)

[ISO15118ChrgV2GSrcTcpDataRef](#page-128-2) 1 [\[ECUC\\_ISO15118Chrg\\_00026\]](#page-128-3) [ISO15118ChrgV2GUdpSdpClientRef](#page-129-0) 0..1 [\[ECUC\\_ISO15118Chrg\\_00034\]](#page-129-1)

[ISO15118ChrgV2GTPPdu](#page-129-2) 0..1 Contains the configuration parameters of the ISO15118 module's

<span id="page-128-3"></span>**[ECUC\_ISO15118Chrg\_00026] Definition of EcucReferenceDef ISO15118Chrg**

**Description** Reference to SoAdSocketConnectionGroup to access the local IP address and TCP

**Link time** –

**Post-build time** –

5

129 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

**Tags:** atp.Status=draft

<span id="page-128-2"></span>port for building the endpoint option to send V2G messages.

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

<span id="page-128-1"></span>Pdus that are exchanged between ISO15118 and the PduR.

**ISO15118ChrgV2GTP**

*Status:* DRAFT

d

c

d

4

<span id="page-129-1"></span>**[ECUC\_ISO15118Chrg\_00034] Definition of EcucReferenceDef ISO15118Chrg**

**Description** Reference to SoAdSocketConnectionGroup to access the local IP address and Udp

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_ISO15118Chrg\_00035] Definition of EcucParamConfContainerDef**

**Description** Contains the configuration parameters of the ISO15118 module's Pdus that are exchanged between ISO15118 and the PduR.

<span id="page-129-2"></span>5

130 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-129-0"></span>port for building the endpoint option for SECC discovery process.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Value Configuration Class**

**V2GUdpSdpClientRef**

*Status:* DRAFT

c

d

c

d

**Scope / Dependency** scope: ECU

**Parameter Name** ISO15118ChrgV2GUdpSdpClientRef

**Type** Reference to SoAdSocketConnectionGroup

**Parent Container** [ISO15118ChrgV2GTP](#page-128-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** ISO15118ChrgV2GTPPdu **Parent Container** [ISO15118ChrgV2GTP](#page-128-1)

**Multiplicity Configuration Class**

**ISO15118ChrgV2GTPPdu**

**Post-Build Variant Multiplicity** true

*Status:* DRAFT

**Value Configuration Class**

**Pre-compile time** X All Variants

4

**Post-build time** –

[ISO15118ChrgV2GTPPduHandleId](#page-130-0) 0..1 [\[ECUC\\_ISO15118Chrg\\_00023\]](#page-130-1) [ISO15118ChrgV2GTPPduPayloadType](#page-131-0) 1 [\[ECUC\\_ISO15118Chrg\\_00027\]](#page-131-1) [ISO15118ChrgV2GTPPduProtocolVersion](#page-131-2) 1 [\[ECUC\\_ISO15118Chrg\\_00028\]](#page-131-3) [ISO15118ChrgV2GTPPduRef](#page-132-0) 1 [\[ECUC\\_ISO15118Chrg\\_00024\]](#page-132-1)

<span id="page-130-1"></span>**[ECUC\_ISO15118Chrg\_00023] Definition of EcucIntegerParamDef ISO15118Chrg**

**Description** PDU identifier assigned by ISO15118Chrg module. The parameter is required by the

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

131 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

TxData to transmit respectively confirm transmissions of I-PDUs.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-130-0"></span>API calls ISO15118\_V2GTpRxIndication, ISO15118\_V2GTpCopyRxData, ISO15118\_ V2GTpStartOfReception to receive I-PDUs from the PduR. For Tx-I-PDUs this handle Id is used for the APIs calls ISO15118\_V2GTpTxConfirmation, ISO15118\_V2GTpCopy

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** ISO15118ChrgV2GTPPduHandleId

**Parent Container** [ISO15118ChrgV2GTPPdu](#page-129-2)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**V2GTPPduHandleId**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

*Status:* DRAFT

c

d

c

<span id="page-131-1"></span>**[ECUC\_ISO15118Chrg\_00027] Definition of EcucIntegerParamDef ISO15118Chrg**

**Description** This parameter contains the information about how to decode the payload following the

<span id="page-131-3"></span>**[ECUC\_ISO15118Chrg\_00028] Definition of EcucIntegerParamDef ISO15118Chrg**

**Description** This parameter specifies the protocol version of the V2GTP message that is

132 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-131-2"></span>transmitted in the Pdu. **Tags:** atp.Status=draft

**V2GTPPduPayloadType**

**Multiplicity** 1

**Default value** –

**V2GTPPduProtocolVersion**

**Multiplicity** 1

**Range** 0 .. 255 **Default value** –

**Scope / Dependency** scope: local

*Status:* DRAFT

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** ISO15118ChrgV2GTPPduPayloadType

**Parameter Name** ISO15118ChrgV2GTPPduProtocolVersion

**Parent Container** [ISO15118ChrgV2GTPPdu](#page-129-2)

**Type** EcucIntegerParamDef

<span id="page-131-0"></span>V2GTP header. **Tags:** atp.Status=draft

**Parent Container** [ISO15118ChrgV2GTPPdu](#page-129-2)

**Type** EcucIntegerParamDef

*Status:* DRAFT

d

c

d

c

<span id="page-132-1"></span>**[ECUC\_ISO15118Chrg\_00024] Definition of EcucReferenceDef ISO15118Chrg**

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**Link time** –

**Post-build time** –

ISO15118ChrgV2GTPPduHandleId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 symbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

ISO15118ChrgV2GSrcTcpDataRef: EcucReferenceDef

ISO15118ChrgV2GUdpSdpClientRef: EcucReferenceDef

ISO15118ChrgV2GTPPduRef: EcucReferenceDef

ISO15118ChrgV2GTPPduPayloadType: EcucIntegerParamDef

ISO15118ChrgV2GTPPduProtocolVersion: EcucIntegerParamDef

**Figure 10.4: Configuration of V2G protocol**

133 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

min = 0 max = 65535

min = 0 max = 65535

+parameter

+reference

+parameter

+parameter

min = 0 max = 255

**Pre-compile time** X VARIANT-PRE-COMPILE

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPdu)

+destination

+destination

+destination

**V2GTPPduRef** *Status:* DRAFT

**Multiplicity** 1

ISO15118ChrgV2GTP: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ISO15118ChrgV2GTPPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**Value Configuration Class**

**Scope / Dependency**

**Post-Build Variant Value** false

**Type** Reference to Pdu

**Parameter Name** ISO15118ChrgV2GTPPduRef **Parent Container** [ISO15118ChrgV2GTPPdu](#page-129-2)

<span id="page-132-0"></span>COM-Stack.

+reference

+reference

**Tags:** atp.Status=draft

d

c

AUTOSAR CP R24-11

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from SoAd)

<span id="page-133-0"></span>**10.2.5 ISO15118ChrgService**

<span id="page-133-2"></span>**Container Name** ISO15118ChrgService **Parent Container** [ISO15118Chrg](#page-123-4)

**ISO15118ChrgService**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**AdSocketConnectionRef**

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

*Status:* DRAFT

d

c

d

c

**[ECUC\_ISO15118Chrg\_00032] Definition of EcucParamConfContainerDef**

**Description** Configuration paramters to configure the ISO15118ChrgService **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** ISO15118ChrgSoAdSocketConnectionRef

**Tags:** atp.Status=draft

**Type** Symbolic name reference to SoAdSocketConnection

**Parent Container** [ISO15118ChrgService](#page-133-2)

[ISO15118ChrgSoAdSocketConnectionRef](#page-133-1) 1 [\[ECUC\\_ISO15118Chrg\\_00025\]](#page-133-3)

<span id="page-133-3"></span>**[ECUC\_ISO15118Chrg\_00025] Definition of EcucReferenceDef ISO15118ChrgSo**

**Description** Reference to SoAdSocketConnection, which specifies the socket connection of the

**Link time** –

**Post-build time** –

134 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

<span id="page-133-1"></span>socket connection group. The ISO15118Chrg receives the SoConId for API calls between ISO15118Chrg and SoAd. The ISO15118Chrg shall use this parameter to access TLS information. Since the referenced SoAdSocketConnection is part of a So AdSocketConnectionGroup the SoAdSocketTcpTlsConnectionRef of the same SoAd

SocketConnectionGroup can be used to retrieve the TLS information.

**Pre-compile time** X All Variants

SoAdSocketConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from SoAd)

ISO15118ChrgService:

<span id="page-134-0"></span>**10.3 Published Information**

EcucParamConfContainerDef ISO15118ChrgSoAdSocketConnectionRef:

EcucReferenceDef

**Figure 10.5: Configuration of ISO15118Chrg services**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

135 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

+reference +destination

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

<span id="page-135-0"></span>**A Change history of AUTOSAR traceable items**

[\[CP\\_SWS\\_ISO15118Chrg\\_00001\]](#page-17-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00002\]](#page-18-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00003\]](#page-18-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00004\]](#page-18-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00005\]](#page-18-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00006\]](#page-19-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00007\]](#page-19-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00008\]](#page-19-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00009\]](#page-19-4) [\[CP\\_SWS\\_ISO15118Chrg\\_00010\]](#page-20-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00011\]](#page-20-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00012\]](#page-20-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00013\]](#page-21-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00014\]](#page-21-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00015\]](#page-23-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00016\]](#page-24-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00017\]](#page-24-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00018\]](#page-24-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00019\]](#page-25-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00020\]](#page-25-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00021\]](#page-25-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00022\]](#page-26-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00023\]](#page-26-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00024\]](#page-27-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00025\]](#page-28-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00026\]](#page-28-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00027\]](#page-31-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00028\]](#page-32-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00029\]](#page-32-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00030\]](#page-32-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00031\]](#page-32-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00032\]](#page-33-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00033\]](#page-33-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00034\]](#page-33-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00035\]](#page-33-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00036\]](#page-34-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00037\]](#page-34-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00038\]](#page-34-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00039\]](#page-35-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00040\]](#page-35-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00041\]](#page-36-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00042\]](#page-36-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00043\]](#page-36-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00044\]](#page-36-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00045\]](#page-37-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00046\]](#page-37-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00047\]](#page-37-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00048\]](#page-37-4) [\[CP\\_SWS\\_ISO15118Chrg\\_00049\]](#page-38-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00050\]](#page-38-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00051\]](#page-38-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00052\]](#page-39-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00053\]](#page-39-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00054\]](#page-39-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00055\]](#page-40-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00056\]](#page-40-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00057\]](#page-40-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00058\]](#page-43-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00059\]](#page-43-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00060\]](#page-43-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00061\]](#page-43-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00062\]](#page-43-4) [\[CP\\_SWS\\_ISO15118Chrg\\_00063\]](#page-44-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00064\]](#page-44-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00065\]](#page-44-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00066\]](#page-45-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00067\]](#page-45-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00068\]](#page-45-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00069\]](#page-46-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00070\]](#page-46-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00071\]](#page-46-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00072\]](#page-46-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00073\]](#page-47-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00074\]](#page-48-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00075\]](#page-48-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00076\]](#page-25-3)

**TOSAR Release R23-11**

<span id="page-135-2"></span>**A.1.1 Added Specification Items in R23-11**

<span id="page-135-1"></span>**A.1 Traceable item history of this document according to AU-**

136 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

[\[CP\\_SWS\\_ISO15118Chrg\\_00077\]](#page-47-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00078\]](#page-26-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00079\]](#page-27-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00080\]](#page-27-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00081\]](#page-28-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00082\]](#page-28-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00084\]](#page-35-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00085\]](#page-35-4) [\[CP\\_SWS\\_ISO15118Chrg\\_00086\]](#page-34-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00087\]](#page-45-3) [\[CP\\_SWS\\_ISO15118Chrg\\_00089\]](#page-35-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00090\]](#page-34-4) [\[CP\\_SWS\\_ISO15118Chrg\\_00091\]](#page-37-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00113\]](#page-49-4) [\[CP\\_SWS\\_ISO15118Chrg\\_00114\]](#page-49-5) [\[CP\\_SWS\\_ISO15118Chrg\\_00115\]](#page-51-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00116\]](#page-52-3) [CP\_SWS\_ISO15118Chrg\_00117] [CP\_SWS\_ISO15118Chrg\_00118] [\[CP\\_SWS\\_ISO15118Chrg\\_00119\]](#page-93-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00122\]](#page-94-0) [CP\_SWS\_ISO15118Chrg\_00123] [\[CP\\_SWS\\_ISO15118Chrg\\_00125\]](#page-95-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00128\]](#page-98-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00131\]](#page-94-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00133\]](#page-97-1) [CP\_SWS\_ISO15118Chrg\_00135] [CP\_SWS\_ISO15118Chrg\_00136] [CP\_SWS\_ISO15118Chrg\_00137] [CP\_SWS\_ISO15118Chrg\_00138] [CP\_SWS\_ISO15118Chrg\_00139] [\[CP\\_SWS\\_ISO15118Chrg\\_00140\]](#page-96-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00141\]](#page-97-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00143\]](#page-99-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00145\]](#page-100-0) [\[CP\\_SWS\\_ISO15118Chrg\\_00146\]](#page-100-1) [\[CP\\_SWS\\_ISO15118Chrg\\_00147\]](#page-101-2) [\[CP\\_SWS\\_ISO15118Chrg\\_00148\]](#page-102-1)

<span id="page-136-0"></span>**A.1.2 Changed Specification Items in R23-11**

<span id="page-136-1"></span>**A.1.3 Deleted Specification Items in R23-11**

**TOSAR Release R24-11**

**Number Heading**

[\[CP\\_SWS\\_ISO15118Chrg\\_00151\]](#page-118-1)

<span id="page-136-3"></span>**A.2.1 Added Specification Items in R24-11**

<span id="page-136-2"></span>**A.2 Traceable item history of this document according to AU-**

Definition of Port ChargeControlPort provided by module

[\[CP\\_SWS\\_ISO15118Chrg\\_00149\]](#page-116-1) Definition of ClientServerInterface ChargeControl [\[CP\\_SWS\\_ISO15118Chrg\\_00150\]](#page-103-3) Definition of ClientServerInterface ChargeParameters

ISO15118Chrg

5

137 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

none

none

Definition of Port ChargeParametersPort required by module

Definition of ImplementationDataType ISO15118Chrg\_AC\_

Definition of ImplementationDataType ISO15118Chrg\_AC\_

Definition of ImplementationDataType ISO15118Chrg\_AC\_

Definition of ImplementationDataType ISO15118Chrg\_App

Definition of ImplementationDataType ISO15118Chrg\_App

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_Cost

Definition of ImplementationDataType ISO15118Chrg\_Cost

Definition of ImplementationDataType ISO15118Chrg\_DC\_

Definition of ImplementationDataType ISO15118Chrg\_DC\_

Definition of ImplementationDataType ISO15118Chrg\_DC\_

Definition of ImplementationDataType ISO15118Chrg\_DC\_

Definition of ImplementationDataType ISO15118Chrg\_DC\_

Definition of ImplementationDataType ISO15118Chrg\_DC\_

4

EVChargeParameterType

ProtocolType\_ArrayType

CertificateChainType

ChargeProgressType

ChargeServiceType

ChargingProfileType

ChargingSessionType

ConsumptionCostType

EVChargeParameterType

EVPowerDeliveryParameterType

EVSEChargeParameterType

EVSEStatusCodeType

138 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

EVSEStatusType 5

EVErrorCodeType

KindType

Type

ChargingSequenceStateType

ChargingSequenceSubStateType

EVSEChargeParameterType

ISO15118Chrg

EVSEStatusType

ProtocolType

**Number Heading**

[\[CP\\_SWS\\_ISO15118Chrg\\_00152\]](#page-117-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00153\]](#page-52-4)

[\[CP\\_SWS\\_ISO15118Chrg\\_00154\]](#page-53-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00155\]](#page-54-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00156\]](#page-55-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00157\]](#page-56-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00158\]](#page-56-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00159\]](#page-57-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00160\]](#page-58-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00161\]](#page-59-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00162\]](#page-59-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00163\]](#page-60-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00164\]](#page-61-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00165\]](#page-61-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00166\]](#page-62-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00167\]](#page-63-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00168\]](#page-63-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00169\]](#page-65-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00170\]](#page-66-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00171\]](#page-66-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00172\]](#page-67-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00173\]](#page-68-1)

Definition of ImplementationDataType ISO15118Chrg\_DC\_

Definition of ImplementationDataType ISO15118Chrg\_e

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_Pmax

Definition of ImplementationDataType ISO15118Chrg\_PMax

Definition of ImplementationDataType ISO15118Chrg\_PMax

Definition of ImplementationDataType ISO15118Chrg\_Profile

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_Sales

Definition of ImplementationDataType ISO15118Chrg\_Meter

Definition of ImplementationDataType ISO15118Chrg\_Entry

4

EnergyTransferModeType

EVSENotificationType

IsolationLevelType

ParameterSetType

ParameterType

PaymentOptionListType

PaymentOptionType

PhysicalValueType

ScheduleEntryType

ScheduleTypePtr

EntryType

ScheduleType\_ArrayType

ProtocolNameSpaceType

RelativeTimeIntervalType

ResponseCodeType

5

139 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

TariffEntryType

ParameterSetType\_ArrayType

EVStatusType

MAIDType

EVSEIdType

InfoType

Type

**Number Heading**

[\[CP\\_SWS\\_ISO15118Chrg\\_00174\]](#page-69-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00175\]](#page-70-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00176\]](#page-70-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00177\]](#page-71-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00178\]](#page-71-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00179\]](#page-72-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00180\]](#page-72-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00181\]](#page-73-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00182\]](#page-74-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00183\]](#page-74-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00184\]](#page-75-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00185\]](#page-76-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00186\]](#page-76-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00187\]](#page-77-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00188\]](#page-77-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00189\]](#page-78-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00190\]](#page-79-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00191\]](#page-79-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00192\]](#page-80-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00193\]](#page-80-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00194\]](#page-81-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00195\]](#page-83-2)

Definition of ImplementationDataType ISO15118Chrg\_Sales

Definition of ImplementationDataType ISO15118Chrg\_Sales

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_State

Definition of ImplementationDataType ISO15118Chrg\_String

Definition of ImplementationDataType ISO15118Chrg\_Sub

Definition of ImplementationDataType ISO15118Chrg\_Tariff

Definition of ImplementationDataType ISO15118Chrg\_Unit

Definition of ImplementationDataType ISO15118Chrg\_Unit

Definition of ImplementationDataType ISO15118Chrg\_

Definition of ImplementationDataType ISO15118Chrg\_

SupportedEnergyTransferModeType

4

TariffEntryType\_ArrayType

SAScheduleListType

SAScheduleTupleType

SelectedServiceType

ServiceCategoryType

ServiceParameterListTypePtr

ServiceListType

ServiceScopeType

MachineControlType

CertificatesType

DescriptionType

MultiplierType

SymbolType

SelectedServiceListType

**Table A.1: Added Specification Items in R24-11**

140 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

Type

TariffType

**Number Heading**

[\[CP\\_SWS\\_ISO15118Chrg\\_00196\]](#page-83-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00197\]](#page-84-1)

[\[CP\\_SWS\\_ISO15118Chrg\\_00198\]](#page-85-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00199\]](#page-85-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00201\]](#page-87-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00202\]](#page-87-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00203\]](#page-88-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00204\]](#page-88-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00205\]](#page-89-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00206\]](#page-89-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00207\]](#page-90-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00208\]](#page-90-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00209\]](#page-91-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00210\]](#page-91-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00211\]](#page-92-2)

[\[CP\\_SWS\\_ISO15118Chrg\\_00212\]](#page-92-3)

[\[CP\\_SWS\\_ISO15118Chrg\\_00214\]](#page-86-1)

[\[SWS\\_ISO15118Chrg\\_00092\]](#page-48-1) DRAFT

[\[CP\\_SWS\\_ISO15118Chrg\\_00215\]](#page-29-2) General Requirement [\[CP\\_SWS\\_ISO15118Chrg\\_00216\]](#page-29-3) General Requirement [\[CP\\_SWS\\_ISO15118Chrg\\_00217\]](#page-22-1) General Requirement [\[CP\\_SWS\\_ISO15118Chrg\\_00218\]](#page-22-2) General Requirement [\[CP\\_SWS\\_ISO15118Chrg\\_00219\]](#page-22-0) General Requirement [\[CP\\_SWS\\_ISO15118Chrg\\_00220\]](#page-29-4) General Requirement

<span id="page-140-0"></span>**A.2.2 Changed Specification Items in R24-11**

<span id="page-140-1"></span>**A.2.3 Deleted Specification Items in R24-11**

[CP\_SWS\_ISO15118Chrg\_00136] Definition of API function

[CP\_SWS\_ISO15118Chrg\_00117] Definition of datatype ChrgM\_ResponseCodeType [CP\_SWS\_ISO15118Chrg\_00118] Definition of datatype ChrgM\_ErrorHandlerType [CP\_SWS\_ISO15118Chrg\_00123] Definition of API function ChrgM\_StartProcess

[CP\_SWS\_ISO15118Chrg\_00135] Definition of API function ChrgM\_SessionSetupIndication

[CP\_SWS\_ISO15118Chrg\_00137] Definition of API function ChrgM\_SessionStopIndication

**Table A.2: Deleted Specification Items in R24-11**

141 of 141 Document ID 1095: AUTOSAR\_CP\_SWS\_ISO15118Charging

[CP\_SWS\_ISO15118Chrg\_00138] Definition of API function ChrgM\_ErrorIndication [CP\_SWS\_ISO15118Chrg\_00139] Definition of API function ChrgM\_CpLineStatus

ChrgM\_PaymentServiceSelectionIndication

**Number Heading**

none