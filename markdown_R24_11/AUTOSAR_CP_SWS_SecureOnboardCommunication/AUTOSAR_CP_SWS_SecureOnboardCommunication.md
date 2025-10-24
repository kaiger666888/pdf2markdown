• Minor corrections / clarifications / editorial changes; For details please refer to the Change Documentation

• Minor corrections / clarifications / editorial changes; For details please refer to the Change Documentation

• Minor corrections / clarifications / editorial changes; For details please refer to the Change Documentation

• Minor corrections / clarifications / editorial changes; For details please refer to the Change Documentation

• Added Security Events for IdsM

• Minor corrections / clarifications / editorial changes; For details please refer to the Change Documentation

• Added additional freshness value use

• Added separate Mainfunction container

• Changed Document Status from Final to

• Updated naming of Security Events for

<span id="page-0-0"></span>**Document Title** Specification of Secure Onboard

**Document Change History**

IdsM

case

for multi core

published

5

1 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 654

Communication

• Added option to send default authentication information

verification status

published

application.

manager

5

2 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

additional message

AuthInfoTxLength to 1

keyID of the interface

• Added an authentic PDU length header

• Changed Document Status from Final to

• Added new options to override the

• Minor corrections / clarifications / editorial changes; For details please refer to the Change Documentation

• Handle Dynamic length PDUs

• Added option to send wrong Authentication Information

• Provide failed verification status to

• Minor corrections / clarifications / editorial changes; For details please refer to the Change Documentation.

with optional parameters.

Value Manager (Section 11).

• Minor corrections / clarifications / editorial changes; For details please refer to the Change Documentation.

• Clarify new authentication data layout

• Clarified the details for SW-C Freshness

• Handle freshness in external freshness

• New feature to send authenticator in an

• Secured diagnostic communication

• Changed the type of the parameter

SecOC\_AssociateKey() to uint16

• Increase minimum value of parameter

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

• Minor corrections / clarifications / editorial changes; For details please refer to the Change Documentation

• Initial Release

4

3 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

AUTOSAR Release Management

AUTOSAR Release Management

2015-07-31 4.2.2

2014-10-31 4.2.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms, abbreviations and definitions](#page-11-0) 12

[3 Related documentation](#page-13-0) 14

[4 Constraints and assumptions](#page-14-0) 15

[5 Dependencies to other modules](#page-15-0) 16

[6 Requirements Tracing](#page-17-0) 18

[7 Functional specification](#page-22-0) 23

5 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

[7.1 Specification of the security solution](#page-22-1) . . . . . . . . . . . . . . . . . . . 23 [7.1.1 Basic entities of the security solution](#page-23-0) . . . . . . . . . . . . . . 24 [7.1.1.1 Authentic I-PDU and Secured I-PDU](#page-23-1) . . . . . . . . . 24 [7.1.1.2 Data covered by Authenticator](#page-26-0) . . . . . . . . . . . . . 27 [7.1.1.3 Freshness Values](#page-26-1) . . . . . . . . . . . . . . . . . . . . 27 [7.1.2 Authentication of I-PDUs](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [7.1.3 Verification of I-PDUs](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36 [7.1.3.1 Successful verification of I-PDUs](#page-39-0) . . . . . . . . . . . 40 [7.1.4 Adaptation in case of asymmetric approach](#page-39-1) . . . . . . . . . . 40 [7.2 Relationship to PduR](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.3 Initialization](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.4 Authentication of outgoing PDUs](#page-41-1) . . . . . . . . . . . . . . . . . . . . . 42 [7.4.1 Authentication during direct transmission](#page-44-0) . . . . . . . . . . . 45 [7.4.2 Authentication during triggered transmission](#page-46-0) . . . . . . . . . 47 [7.4.3 Authentication during transport protocol transmission](#page-48-0) . . . . 49 [7.4.4 Error handling and cancelation of transmission](#page-51-0) . . . . . . . . 52 [7.5 Verification of incoming PDUs](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . 53 [7.5.1 Verification during bus interface reception](#page-55-0) . . . . . . . . . . . 56 [7.5.2 Verification during transport protocol reception](#page-57-0) . . . . . . . . 58 [7.5.3 Skipping Authentication for Secured I-PDUs at SecOC](#page-59-0) . . . 60 [7.5.4 Error handling and discarding of reception](#page-59-1) . . . . . . . . . . 60 [7.6 Gateway functionality](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.7 Multicore Distribution](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62

[2.1 Acronyms and abbreviations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2 Definitions](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[3.1 Input documents & related standards and norms](#page-13-1) . . . . . . . . . . . . 14 [3.2 Related specification](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[4.1 Applicability to car domains](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2 SomeIpTp constraints](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[5.1 Dependencies to PduR](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.2 Dependencies to CSM](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3 Dependencies to the RTE](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . 16

**Contents**

[7.8 Security Events](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.9 Error Classification](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.9.1 Development Errors](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . 64 [7.9.2 Runtime Errors](#page-63-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.9.3 Production Errors](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.9.4 Extended Production Errors](#page-64-1) . . . . . . . . . . . . . . . . . . . 65 [7.10 Security Profiles](#page-64-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.10.1 Secured area within a Pdu](#page-64-3) . . . . . . . . . . . . . . . . . . . 65 [7.10.2 Overview of security profiles](#page-65-0) . . . . . . . . . . . . . . . . . . 66 [7.10.3 SecOC Profile 1 \(or 24Bit-CMAC-8Bit-FV\)](#page-65-1) . . . . . . . . . . . 66 [7.10.4 SecOC Profile 2 \(or 24Bit-CMAC-No-FV\)](#page-66-0) . . . . . . . . . . . 67 [7.10.5 SecOC Profile 3 \(or JASPAR\)](#page-66-1) . . . . . . . . . . . . . . . . . . 67

[8 API specification](#page-68-0) 69

6 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

[8.1 Imported types](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.2 Type definitions](#page-68-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.2.1 SecOC\\_ConfigType](#page-68-3) . . . . . . . . . . . . . . . . . . . . . . . 69 [8.2.2 SecOC\\_StateType](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.3 Function definitions](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.3.1 SecOC\\_Init](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.3.2 SecOC\\_DeInit](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [8.3.3 SecOC\\_GetVersionInfo](#page-71-0) . . . . . . . . . . . . . . . . . . . . . 72 [8.3.4 SecOC\\_IfTransmit](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.3.5 SecOC\\_TpTransmit](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . 73 [8.3.6 SecOC\\_IfCancelTransmit](#page-73-0) . . . . . . . . . . . . . . . . . . . . 74 [8.3.7 SecOC\\_TpCancelTransmit](#page-73-1) . . . . . . . . . . . . . . . . . . . 74 [8.3.8 SecOC\\_TpCancelReceive](#page-74-0) . . . . . . . . . . . . . . . . . . . 75 [8.3.9 SecOC\\_VerifyStatusOverride](#page-75-0) . . . . . . . . . . . . . . . . . . 76 [8.3.10 SecOC\\_SendDefaultAuthenticationInformation](#page-76-0) . . . . . . . . 77 [8.4 Callback notifications](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.4.1 SecOC\\_RxIndication](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . 78 [8.4.2 SecOC\\_TpRxIndication](#page-77-2) . . . . . . . . . . . . . . . . . . . . . 78 [8.4.3 SecOC\\_TxConfirmation](#page-78-0) . . . . . . . . . . . . . . . . . . . . . 79 [8.4.4 SecOC\\_TpTxConfirmation](#page-79-0) . . . . . . . . . . . . . . . . . . . 80 [8.4.5 SecOC\\_TriggerTransmit](#page-79-1) . . . . . . . . . . . . . . . . . . . . . 80 [8.4.6 SecOC\\_CopyRxData](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . 81 [8.4.7 SecOC\\_CopyTxData](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . 82 [8.4.8 SecOC\\_StartOfReception](#page-82-0) . . . . . . . . . . . . . . . . . . . . 83 [8.4.9 CSM callback interfaces](#page-83-0) . . . . . . . . . . . . . . . . . . . . . 84 [8.5 Callout Definitions](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.5.1 SecOC\\_GetRxFreshness](#page-83-2) . . . . . . . . . . . . . . . . . . . . 84 [8.5.2 SecOC\\_GetRxFreshnessAuthData](#page-84-0) . . . . . . . . . . . . . . . 85 [8.5.3 SecOC\\_GetTxFreshness](#page-85-0) . . . . . . . . . . . . . . . . . . . . 86 [8.5.4 SecOC\\_GetTxFreshnessTruncData](#page-86-0) . . . . . . . . . . . . . . 87 [8.5.5 SecOC\\_SPduTxConfirmation](#page-87-0) . . . . . . . . . . . . . . . . . . 88 [8.6 Scheduled functions](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88

[8.6.1 SecOC\\_MainFunctionRx](#page-87-2) . . . . . . . . . . . . . . . . . . . . 88 [8.6.2 SecOC\\_MainFunctionTx](#page-88-0) . . . . . . . . . . . . . . . . . . . . 89 [8.7 Expected interfaces](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [8.7.1 Mandatory interfaces](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . 90 [8.7.2 Optional interfaces](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . 91 [8.7.3 Configurable interfaces](#page-91-0) . . . . . . . . . . . . . . . . . . . . . 92 [8.7.3.1 SecOC\\_VerificationStatusCallout](#page-91-1) . . . . . . . . . . . 92 [8.7.3.2 SecOC\\_VerifyStatus](#page-93-0) . . . . . . . . . . . . . . . . . . 94

[8.8 Service Interfaces](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.8.1 Overview](#page-93-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.8.2 Sender-Receiver-Interfaces](#page-94-0) . . . . . . . . . . . . . . . . . . . 95 [8.8.2.1 Verification Status Service](#page-94-1) . . . . . . . . . . . . . . . 95 [8.8.3 Client-Server-Interfaces](#page-95-0) . . . . . . . . . . . . . . . . . . . . . 96 [8.8.3.1 Verification Status Configuration Service](#page-95-1) . . . . . . . 96 [8.8.3.2 FreshnessManagement](#page-96-0) . . . . . . . . . . . . . . . . 97

[8.8.3.3 Sending Default Authentication Information configu-](#page-100-0)

[9 Sequence diagrams](#page-107-0) 108

[10 Configuration specification](#page-117-0) 118

7 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

[10.1 How to read this chapter](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [10.2 Containers and configuration parameters](#page-117-2) . . . . . . . . . . . . . . . . . 118 [10.2.1 SecOC](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [10.2.2 SecOCGeneral](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [10.2.3 SecOCSecurityEventRefs](#page-129-0) . . . . . . . . . . . . . . . . . . . . 130 [10.2.4 SecOCMainFunctionRx](#page-131-0) . . . . . . . . . . . . . . . . . . . . . 132 [10.2.5 SecOCMainFunctionTx](#page-133-0) . . . . . . . . . . . . . . . . . . . . . 134

[9.1 Authentication of outgoing PDUs](#page-108-0) . . . . . . . . . . . . . . . . . . . . . 109 [9.1.1 Authentication during direct transmission](#page-108-1) . . . . . . . . . . . 109 [9.1.2 Authentication during triggered transmission](#page-109-0) . . . . . . . . . 110 [9.1.3 Authentication during transport protocol transmission](#page-110-0) . . . . 111 [9.1.4 Authentication with upper layer transport protocol](#page-111-0) . . . . . . 112 [9.2 Verification of incoming PDUs](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . 113 [9.2.1 Verification during direct reception](#page-112-1) . . . . . . . . . . . . . . . 113 [9.2.2 Verification during transport protocol reception](#page-113-0) . . . . . . . . 114 [9.2.3 Verification with upper layer transport protocol](#page-114-0) . . . . . . . . 115 [9.3 Re-authentication Gateway](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . 116 [9.4 Freshness Handling](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 117

[8.8.3.4 Verification Status Provision Service](#page-101-0) . . . . . . . . . 102 [8.8.4 Implementation Data Types](#page-102-0) . . . . . . . . . . . . . . . . . . . 103 [8.8.4.1 SecOC\\_FreshnessArrayType](#page-102-1) . . . . . . . . . . . . . 103 [8.8.4.2 SecOC\\_VerificationResultType](#page-102-2) . . . . . . . . . . . . 103 [8.8.4.3 SecOC\\_VerificationStatusType](#page-103-0) . . . . . . . . . . . . 104 [8.8.4.4 SecOC\\_OverrideStatusType](#page-104-0) . . . . . . . . . . . . . . 105 [8.8.5 Ports](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [8.8.5.1 Freshness Management](#page-105-1) . . . . . . . . . . . . . . . . 106

[ration service](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . 101

[10.2.6 SecOCSameBufferPduCollection](#page-134-0) . . . . . . . . . . . . . . . 135 [10.2.7 SecOCRxPduProcessing](#page-135-0) . . . . . . . . . . . . . . . . . . . . 136 [10.2.8 SecOCRxSecuredPduLayer](#page-144-0) . . . . . . . . . . . . . . . . . . 145 [10.2.9 SecOCRxSecuredPdu](#page-144-1) . . . . . . . . . . . . . . . . . . . . . . 145 [10.2.10 SecOCRxAuthenticPduLayer](#page-146-0) . . . . . . . . . . . . . . . . . . 147 [10.2.11 SecOCRxSecuredPduCollection](#page-148-0) . . . . . . . . . . . . . . . . 149 [10.2.12 SecOCRxCryptographicPdu](#page-149-0) . . . . . . . . . . . . . . . . . . 150 [10.2.13 SecOCRxAuthenticPdu](#page-150-0) . . . . . . . . . . . . . . . . . . . . . 151 [10.2.14 SecOCTxPduProcessing](#page-152-0) . . . . . . . . . . . . . . . . . . . . 153 [10.2.15 SecOCTxAuthenticPduLayer](#page-155-0) . . . . . . . . . . . . . . . . . . 156 [10.2.16 SecOCTxSecuredPduLayer](#page-157-0) . . . . . . . . . . . . . . . . . . . 158 [10.2.17 SecOCTxSecuredPdu](#page-157-1) . . . . . . . . . . . . . . . . . . . . . . 158 [10.2.18 SecOCTxSecuredPduCollection](#page-158-0) . . . . . . . . . . . . . . . . 159 [10.2.19 SecOCTxAuthenticPdu](#page-159-0) . . . . . . . . . . . . . . . . . . . . . 160 [10.2.20 SecOCTxCryptographicPdu](#page-160-0) . . . . . . . . . . . . . . . . . . 161 [10.2.21 SecOCUseMessageLink](#page-162-0) . . . . . . . . . . . . . . . . . . . . 163 [10.2.22 SecOCTxPduSecuredArea](#page-163-0) . . . . . . . . . . . . . . . . . . . 164 [10.2.23 SecOCRxPduSecuredArea](#page-164-0) . . . . . . . . . . . . . . . . . . . 165 [10.3 Published Information](#page-166-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 167

[A Annex A: Application hints for the development of SW-C Freshness Value Man-](#page-167-0)

[A.4 Freshness Value Based on Multiple Freshness Counters \(Prerequisite:](#page-170-0)

[A.5 Freshness Value Based on Multiple Freshness Counters \(Prerequisite:](#page-183-0)

8 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

[ager](#page-167-0) 168

[A.1 Overview of freshness value construction](#page-167-1) . . . . . . . . . . . . . . . . 168 [A.2 Freshness Value Based on Single Freshness Counter](#page-167-2) . . . . . . . . . 168 [A.3 Freshness Value Based on Single Freshness Timestamp](#page-168-0) . . . . . . . . 169

[Truncated Freshness Value\)](#page-170-0) . . . . . . . . . . . . . . . . . . . . . . . . 171 [A.4.1 Definition of Freshness Value](#page-172-0) . . . . . . . . . . . . . . . . . . 173 [A.4.1.1 Structure of Freshness Value](#page-172-1) . . . . . . . . . . . . . 173

[A.4.1.2 Specification of counters used to construct Fresh-](#page-173-0)

[A.4.2 Synchronization Message Format](#page-176-0) . . . . . . . . . . . . . . . 177 [A.4.3 Processing of FV Management Master](#page-176-1) . . . . . . . . . . . . 177 [A.4.3.1 Processing of Initialization](#page-176-2) . . . . . . . . . . . . . . . 177 [A.4.3.2 Sending of Synchronization Message](#page-177-0) . . . . . . . . 178 [A.4.4 Processing of Slave ECUs](#page-177-1) . . . . . . . . . . . . . . . . . . . 178 [A.4.4.1 Processing of Initialization](#page-178-0) . . . . . . . . . . . . . . . 179 [A.4.4.2 Receiving of Synchronization Message](#page-179-0) . . . . . . . . 180 [A.4.4.3 Construction of Freshness Value for Transmission](#page-180-0) . 181 [A.4.4.4 Construction of Freshness Value for Reception](#page-180-1) . . . 181

[Complete Freshness Value\)](#page-183-0) . . . . . . . . . . . . . . . . . . . . . . . . 184 [A.5.1 Definition of Freshness Value](#page-184-0) . . . . . . . . . . . . . . . . . . 185 [A.5.1.1 Structure of Freshness Value](#page-184-1) . . . . . . . . . . . . . 185

[A.5.1.2 Specification of counters used to construct Fresh-](#page-185-0)

[ness Value](#page-173-0) . . . . . . . . . . . . . . . . . . . . . . . 174

[ness Value](#page-185-0) . . . . . . . . . . . . . . . . . . . . . . . 186

[A.5.2 Processing of Sender ECU and FV Management Master ECU](#page-186-0) 187 [A.5.2.1 Processing of Initialization](#page-187-0) . . . . . . . . . . . . . . . 188 [A.5.2.2 Construction of Freshness Value for Transmission](#page-187-1) . 188 [A.5.3 Processing of Receiver ECU](#page-188-0) . . . . . . . . . . . . . . . . . . 189 [A.5.3.1 Processing of Initialization](#page-188-1) . . . . . . . . . . . . . . . 189 [A.5.3.2 Verification of I-PDUs](#page-189-0) . . . . . . . . . . . . . . . . . 190 [A.5.3.3 Successful verification of I-PDUs](#page-190-0) . . . . . . . . . . . 191

[B Not applicable requirements](#page-192-0) 193

[C Mentioned Class Tables](#page-193-0) 194

9 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-9-0"></span>**1 Introduction and functional overview**

can be used.

This specification is the AUTOSAR Secure Onboard Communication (SecOC) module Software Specification. It is based on AUTOSAR SecOC [\[1\]](#page-13-3) and specifies how the requirements of the AUTOSAR SecOC SRS shall be realized. It describes the basic

The SecOC module aims for resource-efficient and practicable authentication mechanisms for critical data on the level of PDUs. The authentication mechanisms shall be seamlessly integrated with the current AUTOSAR communication systems. The impact with respect to resource consumption should be as small as possible in order to allow protection as add-on for legacy systems. The specification is based on the assumption that mainly symmetric authentication approaches with message authentication codes (MACs) are used. They achieve the same level of security with much smaller keys than asymmetric approaches and can be implemented compactly and efficiently in software and in hardware. However, the specification provides the necessary level of abstraction so that both, symmetric approaches as well as asymmetric authentication approaches

The SecOC module integrates on the level of the AUTOSAR PduR. Figure [1.1](#page-9-1) shows the integration of the SecOC module as part of the Autosar communication stack.

<span id="page-9-1"></span>**Figure 1.1: Integration of the SecOC BSW**

In this setting,PduR is responsible to route incoming and outgoing security related I-PDUs to the SecOC module. The SecOC module shall then add or process the security relevant information and shall propagate the results in the form of an I-PDU back to the PduR. PduR is then responsible to further route the I-PDUs.Moreover, the SecOC module makes use of the cryptographic services provided by the CSM and interacts with the Rte to allow key and counter management. The SecOC module shall support all kind of communication paradigms and principles that are supported by PduR, es-

10 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

security features, the functionality and the API of the AUTOSAR SecOC module.

pecially Multicast communications, Transport Protocols and the PduR Gateway. The following sections provide a detailed specification of SecOC interfaces, functionality

11 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

and configuration.

<span id="page-11-0"></span>**2 Acronyms, abbreviations and definitions**

The glossary below includes acronyms and abbreviations relevant to the SecOC mod-

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

For this document the definitions of data integrity, authentication, entity authentication, data origin, message authentication and transaction authentication from [\[3\]](#page-13-5) are used:

Authentic I-PDU An Authentic I-PDU is an arbitrary AUTOSAR I-PDU the content of which is

Authentication Authentication is a service related to identification. This function applies to both

Authentication Information The Authentication Information consists of a Freshness Value (or a part thereof)

Authenticator Authenticator is data that is used to provide message authentication. In general,

Data integrity Data integrity is the property whereby data has not been altered in an

Data origin authentication Data origin authentication is a type of authentication whereby a party is

data integrity.

having different properties and constraints.

things as insertion, deletion, and substitution.

5

12 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

I-PDU

secured during network transmission by means of the Secured I-PDU. The secured content comprises the complete I-PDU or a part of the I-PDU.

entities and information itself. Two parties entering into a communication should identify each other. Information delivered over a channel should be authenticated as to origin, date of origin, data content, time sent, etc. For these reasons, this aspect of cryptography is usually subdivided into two major classes: entity authentication and data origin authentication. Data origin authentication implicitly provides data integrity (for if a message is modified, the source has changed).

and an Authenticator (or a part thereof). Authentication Information are the additional pieces of information that are added by SecOC to realize the Secured

the term Message Authentication Code (MAC) is used for symmetric approaches while the term Signature or Digital Signature refers to asymmetric approaches

unauthorized manner since the time it was created, transmitted, or stored by an authorized source. To assure data integrity, one should have the ability to detect data manipulation by unauthorized parties. Data manipulation includes such

corroborated as the (original) source of specified data created at some (typically unspecified) time in the past. By definition, data origin authentication includes

<span id="page-11-1"></span>**2.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

FV Freshness Value FM Freshness Manager

**Term: Description:**

<span id="page-11-2"></span>**2.2 Definitions**

ule that are not included in the [\[2,](#page-13-4) AUTOSAR glossary].

CSM The AUTOSAR Crypto Service Manager SecOC Secure Onboard Communication MAC Message Authentication Code

In unilateral authentication, one side proves identity. The requesting side is not even authenticated to the extent of proving that it is allowed to request authentication. In bilateral authentication, the requester is also authenticated at least (see below) to prove the privilege of requesting. There is an efficient and more secure way to authenticate both endpoints, based on the bilateral authentication described above. Along with the authentication (in the second message) requested initially by the receiver (in the first message), the sender also requests an authentication. The receiver sends a third message providing the authentication requested by the sender. This is only three messages (in

acquisition of corroborative evidence) of the identity of a second party involved in a protocol, and that the second has actually participated (i.e., is active at, or

Note: Entity authentication means to prove presence and operational readiness of a communication endpoint. This is for example often done by proving access to a cryptographic key and knowledge of a secret.It is necessary to do this without disclosing either key or secret.Entity authentication can be used to prevent record-and-replay attacks. Freshness of messages only complicates them by the need to record a lifetime and corrupt either senders or receivers (real-time) clock.Entity authentication is triggered by the receiver, i.e. the one to

Record and replay attacks on entity authentication are usually prevented by allowing the receiver some control over the authentication process.In order to prevent the receiver from using this control for steering the sender to malicious purposes or from determining a key or a secret ("oracle attack"), the sender can add more randomness.If not only access to a key (implying membership to a privileged group) but also individuality is to be proven, the sender additionally

authentication. It provides data origin authentication with respect to the original message source (and data integrity, but no uniqueness and timeliness

4

contrast to four with two unilateral messages).

immediately prior to, the time the evidence is acquired).

be convinced, while the sender has to react by convincing.

I-PDU supplemented by additional Authentication Information.

additionally provide uniqueness and timeliness guarantees on data (thus

adds and authenticates its unique identification.

Message authentication Message authentication is a term used analogously with data origin

Secured I-PDU A Secured I-PDU is an AUTOSAR I-PDU that contains Payload of an Authentic

preventing undetectable message replay). **Table 2.2: Definitions used in the scope of this Document**

13 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

Transaction authentication Transaction authentication denotes message authentication augmented to

guarantees).

Entity authentication Entity authentication is the process whereby one party is assured (through

**Term: Description:**

Distinction unilateral/ bilateral

authentication

<span id="page-13-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-13-5"></span>[3] Handbook of Applied Cryptography

<http://www.cacr.math.uwaterloo.ca/hac/>

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-13-2"></span>**3.2 Related specification**

<span id="page-13-6"></span>[4] General Specification of Basic Software Modules

<span id="page-13-7"></span>[5] General Requirements on Basic Software Modules

Operation: The CMAC Mode for Authentication

General], which is also valid for the SecOC module.

quired specification for the SecOC module.

<span id="page-13-8"></span>[6] NIST Special Publication 800-38B: Recommendation for Block Cipher Modes of

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-13-6) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

14 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

[http://csrc.nist.gov/publications/nistpubs/800-38B/SP\\\_800-38B.pdf](http://csrc.nist.gov/publications/nistpubs/800-38B/SP_800-38B.pdf)

<span id="page-13-9"></span>[7] NIST: Announcing the Advanced Encryption Standard (AES) <http://csrc.nist.gov/publications/fips/fips197/fips-197.pdf>

<span id="page-13-4"></span>[2] Glossary

<span id="page-13-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-13-3"></span>[1] Requirements on Secure Onboard Communication

AUTOSAR\_CP\_RS\_SecureOnboardCommunication

<span id="page-14-0"></span>**4 Constraints and assumptions**

<span id="page-14-1"></span>**4.1 Applicability to car domains**

and telematic car domains may be limited.

<span id="page-14-2"></span>**4.2 SomeIpTp constraints**

SecOC -> PduR -> SomeIpTp

SomeIpTp -> PduR -> SecOC

sage segments is the following one:

Transmit from the upper layer.

This document is applicable for AUTOSAR release 4.3.

The SecOC module is used in all ECUs where secure communication is necessary.

The SecOC module has not been specified to work with MOST and LIN communication networks. With MOST not being specifically supported, the applicability to multimedia

The SecOC module can only be used to secure the whole SomeIpTp message and

The main reason why the SecOC cannot be used to secure SomeIpTp individual mes-

15 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

• The SomeIpTp requires a call of SomeIpTp\_TriggerTransmit to create the SomIpTp header. The SecOC does not support the data provision via Trigger-

cannot be used to secure individual segments of a SomeIpTp message.

Following module sequence on transmission side is allowed:

Following module sequence on transmission side is not allowed:

<span id="page-15-0"></span>**5 Dependencies to other modules**

items are consistent between the modules.

<span id="page-15-1"></span>**5.1 Dependencies to PduR**

This chapter lists all the features from other modules that are used by the AUTOSAR SecOC module and functionalities that are provided by the AUTOSAR SecOC module to other modules. Because the SecOC module deals with I-PDUs that are either sourced or sunk by other modules, care should be taken that shared configuration

The SecOC module depends on the API and capabilities of the PduR. It provides the

• the API of the upper layer modules which use transport protocol modules,

• the API of the upper layer modules which process I-PDUs originating from com-

To serve the PduR with the results of the security processing, the SecOC module

The SecOC module depends on cryptographic algorithms that are provided in AU-TOSAR by the CSM module. The SecOC module requires API functions to generate

The SecOC module provides an API with management functions. This API contains

16 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

the following API functions that are provided as Service Interfaces by the RTE.

and verify Cryptographic Signatures or Message Authentication Codes, namely

• the Signature-generate interface (Csm\_SignatureGenerate),

• the Signature-verify interface (Csm\_SignatureVerify),

upper and lower layer API functions required by the PDU Router, namely

• the API of the communication interface modules,

• the API of the Transport Protocol Modules,

requires the respective API function of the PduR.

• the MAC-generate interface (Csm\_MacGenerate),

• the MAC-verify interface (Csm\_MacVerify),

munication interface modules.

<span id="page-15-2"></span>**5.2 Dependencies to CSM**

<span id="page-15-3"></span>**5.3 Dependencies to the RTE**

• [VerificationStatus](#page-94-2)

• [SecOC\\_VerifyStatusOverride](#page-75-1).

[MainFunctionPeriodTx](#page-133-1).

• [VerificationStatusIndication](#page-101-1)

The API functions are specified in more detail in Section [8.](#page-68-0)

The Rte includes the BSW-Scheduler. The SecOC module relies on the BSWscheduler calling the functions [SecOC\\_MainFunctionRx](#page-87-3) and [SecOC\\_MainFunc](#page-88-1)[tionTx](#page-88-1) at a period as configured in [SecOCMainFunctionPeriodRx](#page-132-0) and [SecOC-](#page-133-1)

17 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

[\[SWS\\_SecOC\\_92000\]](#page-62-3)

[\[SWS\\_SecOC\\_00107\]](#page-71-2)

[\[SWS\\_SecOC\\_00153\]](#page-40-1)

[\[SWS\\_SecOC\\_00103\]](#page-68-4)

[\[SWS\\_SecOC\\_91009\]](#page-73-3)

[\[SWS\\_SecOC\\_91009\]](#page-73-3)

[\[SWS\\_SecOC\\_00106\]](#page-69-3)

[\[SWS\\_SecOC\\_91008\]](#page-72-1)

[\[SWS\\_SecOC\\_00106\]](#page-69-3) [\[SWS\\_SecOC\\_00269\]](#page-41-2)

[\[SWS\\_SecOC\\_00106\]](#page-69-3) [\[SWS\\_SecOC\\_00107\]](#page-71-2) [\[SWS\\_SecOC\\_00112\]](#page-71-3) [\[SWS\\_SecOC\\_00113\]](#page-73-2) [\[SWS\\_SecOC\\_00122\]](#page-75-2) [\[SWS\\_SecOC\\_00124\]](#page-77-3) [\[SWS\\_SecOC\\_00125\]](#page-77-4) [\[SWS\\_SecOC\\_00126\]](#page-78-1) [\[SWS\\_SecOC\\_00127\]](#page-79-2) [\[SWS\\_SecOC\\_00128\]](#page-80-1) [\[SWS\\_SecOC\\_00129\]](#page-81-1) [\[SWS\\_SecOC\\_00130\]](#page-82-1) [\[SWS\\_SecOC\\_00152\]](#page-79-3) [\[SWS\\_SecOC\\_00157\]](#page-70-1) [\[SWS\\_SecOC\\_00161\]](#page-70-2) [\[SWS\\_SecOC\\_91008\]](#page-72-1)

[\[SWS\\_SecOC\\_00112\]](#page-71-3) [\[SWS\\_SecOC\\_00113\]](#page-73-2) [\[SWS\\_SecOC\\_00122\]](#page-75-2) [\[SWS\\_SecOC\\_00127\]](#page-79-2) [\[SWS\\_SecOC\\_00128\]](#page-80-1) [\[SWS\\_SecOC\\_00129\]](#page-81-1) [\[SWS\\_SecOC\\_00130\]](#page-82-1) [\[SWS\\_SecOC\\_91008\]](#page-72-1)

[\[SWS\\_SecOC\\_00106\]](#page-69-3) [\[SWS\\_SecOC\\_00107\]](#page-71-2) [\[SWS\\_SecOC\\_00119\]](#page-92-0) [\[SWS\\_SecOC\\_00124\]](#page-77-3) [\[SWS\\_SecOC\\_00125\]](#page-77-4) [\[SWS\\_SecOC\\_00126\]](#page-78-1) [\[SWS\\_SecOC\\_00152\]](#page-79-3) [\[SWS\\_SecOC\\_00161\]](#page-70-2)

[\[SWS\\_SecOC\\_00107\]](#page-71-2) [\[SWS\\_SecOC\\_00112\]](#page-71-3)

[\[SWS\\_SecOC\\_00171\]](#page-87-4) [\[SWS\\_SecOC\\_00176\]](#page-88-2)

[\[SWS\\_SecOC\\_00137\]](#page-90-1) [\[SWS\\_SecOC\\_00138\]](#page-90-2)

The following tables reference the requirements specified in [\[5\]](#page-13-7) and [\[1\]](#page-13-3) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

<span id="page-17-3"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_SecOC\\_00115\]](#page-62-1) [\[SWS\\_SecOC\\_00273\]](#page-62-2)

<span id="page-17-4"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_SecOC\\_00101\]](#page-63-3) [\[SWS\\_SecOC\\_00114\]](#page-63-4)

**Requirement Description Satisfied by**

version and identification information

component that is not required in the ECU shall be configurable at

able to initialize variables and hardware in a separate initialization

Modules shall only import the necessary information

Modules shall check passed API

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

Modules shall not return specific development error codes via the API

AUTOSAR Basic Software Module shall be named according the defined

specifications shall specify at least in the description which other modules

5

18 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

parameters for validity

<span id="page-17-0"></span>**6 Requirements Tracing**

<span id="page-17-10"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-17-2"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-17-1"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-17-5"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-17-6"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-17-11"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-17-7"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-17-8"></span>**[SRS\_BSW\_00359]** Callback Function Return Types for AUTOSAR BSW

<span id="page-17-12"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

they require

<span id="page-17-9"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-17-13"></span>**[SRS\_BSW\_00384]** The Basic Software Module

pre-compile-time

[\[SWS\\_SecOC\\_00101\]](#page-63-3) [\[SWS\\_SecOC\\_00108\]](#page-52-1) [\[SWS\\_SecOC\\_00109\]](#page-60-0) [\[SWS\\_SecOC\\_00114\]](#page-63-4) [\[SWS\\_SecOC\\_00121\]](#page-59-3) [\[SWS\\_SecOC\\_00151\]](#page-51-2) [\[SWS\\_SecOC\\_00155\]](#page-51-3) [\[SWS\\_SecOC\\_00181\]](#page-83-3) [\[SWS\\_SecOC\\_00213\]](#page-58-0) [\[SWS\\_SecOC\\_00256\]](#page-31-0) [\[SWS\\_SecOC\\_00260\]](#page-52-2) [\[SWS\\_SecOC\\_00263\]](#page-60-1) [\[SWS\\_SecOC\\_00264\]](#page-60-2) [\[SWS\\_SecOC\\_00265\]](#page-59-4)

[\[SWS\\_SecOC\\_00101\]](#page-63-3) [\[SWS\\_SecOC\\_00114\]](#page-63-4)

[\[SWS\\_SecOC\\_00171\]](#page-87-4) [\[SWS\\_SecOC\\_00176\]](#page-88-2)

[\[SWS\\_SecOC\\_00274\]](#page-62-4) [\[SWS\\_SecOC\\_00276\]](#page-62-5)

[\[SWS\\_SecOC\\_00112\]](#page-71-3) [\[SWS\\_SecOC\\_00113\]](#page-73-2) [\[SWS\\_SecOC\\_00122\]](#page-75-2) [\[SWS\\_SecOC\\_00125\]](#page-77-4) [\[SWS\\_SecOC\\_00127\]](#page-79-2) [\[SWS\\_SecOC\\_00152\]](#page-79-3) [\[SWS\\_SecOC\\_91008\]](#page-72-1) [\[SWS\\_SecOC\\_91009\]](#page-73-3)

[\[SWS\\_SecOC\\_00047\]](#page-37-0) [\[SWS\\_SecOC\\_00094\]](#page-26-2) [\[SWS\\_SecOC\\_00232\]](#page-30-0) [\[SWS\\_SecOC\\_00233\]](#page-30-1)

[\[SWS\\_SecOC\\_00266\]](#page-52-3)

[\[SWS\\_SecOC\\_00107\]](#page-71-2)

[\[SWS\\_SecOC\\_00107\]](#page-71-2)

[\[SWS\\_SecOC\\_00106\]](#page-69-3)

[\[SWS\\_SecOC\\_00110\]](#page-44-1)

[\[SWS\\_SecOC\\_00012\]](#page-83-4)

[\[SWS\\_SecOC\\_91005\]](#page-87-5)

4

<span id="page-18-1"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_SecOC\\_00077\]](#page-51-1) [\[SWS\\_SecOC\\_00089\]](#page-59-2)

**Requirement Description Satisfied by**

configuration and conditions for

function to read out the version information of a dedicated module

configuration structure as single

template shall provide means to model the defined trigger conditions

consistency of data which is shared

processing functions for read/receive and write/transmit data path

Application Software shall return a

software components shall be invoked by the Basis SW

<span id="page-18-5"></span>**[SRS\_SecOC\_00001]** Selection of Authentic I-PDU [\[SWS\\_SecOC\\_00104\]](#page-68-5)

5

19 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

of schedulable objects

between BSW modules

detecting an error

implementation

<span id="page-18-4"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-18-8"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-18-7"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-18-6"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-18-11"></span>**[SRS\_BSW\_00425]** The BSW module description

<span id="page-18-2"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

<span id="page-18-3"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-18-9"></span>**[SRS\_BSW\_00449]** BSW Service APIs used by Autosar

<span id="page-18-10"></span>**[SRS\_BSW\_00457]** Callback functions of Application

<span id="page-18-0"></span>**[SRS\_SecOC\_00002]** Range of verification retry by the receiver

Std\_ReturnType

[\[SWS\\_SecOC\\_00012\]](#page-83-4) [\[SWS\\_SecOC\\_00104\]](#page-68-5) [\[SWS\\_SecOC\\_00190\]](#page-65-2) [\[SWS\\_SecOC\\_00191\]](#page-65-3) [\[SWS\\_SecOC\\_00192\]](#page-65-4) [\[SWS\\_SecOC\\_00193\]](#page-66-2) [\[SWS\\_SecOC\\_00194\]](#page-66-3) [\[SWS\\_SecOC\\_00230\]](#page-29-0) [\[SWS\\_SecOC\\_00231\]](#page-30-2) [\[SWS\\_SecOC\\_00232\]](#page-30-0) [\[SWS\\_SecOC\\_00244\]](#page-32-0) [\[SWS\\_SecOC\\_00245\]](#page-33-0) [\[SWS\\_SecOC\\_00246\]](#page-33-1) [\[SWS\\_SecOC\\_00247\]](#page-33-2) [\[SWS\\_SecOC\\_00249\]](#page-33-3) [\[SWS\\_SecOC\\_00250\]](#page-34-1) [\[SWS\\_SecOC\\_00311\]](#page-64-4) [\[SWS\\_SecOC\\_00312\]](#page-64-5) [\[SWS\\_SecOC\\_00313\]](#page-64-6) [\[SWS\\_SecOC\\_00314\]](#page-64-7) [\[SWS\\_SecOC\\_91001\]](#page-105-2) [\[SWS\\_SecOC\\_91002\]](#page-96-1) [\[SWS\\_SecOC\\_91003\]](#page-86-1) [\[SWS\\_SecOC\\_91004\]](#page-85-1) [\[SWS\\_SecOC\\_91005\]](#page-87-5) [\[SWS\\_SecOC\\_91006\]](#page-84-1) [\[SWS\\_SecOC\\_91007\]](#page-83-5) [\[SWS\\_SecOC\\_91010\]](#page-74-1) [\[SWS\\_SecOC\\_91012\]](#page-102-3) [\[SWS\\_SecOC\\_91014\]](#page-93-3) [\[SWS\\_SecOC\\_91015\]](#page-106-0) [\[SWS\\_SecOC\\_91016\]](#page-101-2) [\[SWS\\_SecOC\\_91020\]](#page-105-3) [\[SWS\\_SecOC\\_91021\]](#page-106-1)

[\[SWS\\_SecOC\\_00172\]](#page-88-3) [\[SWS\\_SecOC\\_00177\]](#page-89-2) [\[SWS\\_SecOC\\_00226\]](#page-28-0) [\[SWS\\_SecOC\\_00235\]](#page-30-3)

[\[SWS\\_SecOC\\_00011\]](#page-25-0) [\[SWS\\_SecOC\\_00031\]](#page-34-2) [\[SWS\\_SecOC\\_00033\]](#page-34-3) [\[SWS\\_SecOC\\_00034\]](#page-34-4) [\[SWS\\_SecOC\\_00035\]](#page-35-1) [\[SWS\\_SecOC\\_00036\]](#page-35-2) [\[SWS\\_SecOC\\_00037\]](#page-35-3) [\[SWS\\_SecOC\\_00040\]](#page-35-4) [\[SWS\\_SecOC\\_00042\]](#page-36-0) [\[SWS\\_SecOC\\_00046\]](#page-37-1) [\[SWS\\_SecOC\\_00057\]](#page-43-0) [\[SWS\\_SecOC\\_00058\]](#page-44-2) [\[SWS\\_SecOC\\_00106\]](#page-69-3) [\[SWS\\_SecOC\\_00146\]](#page-43-1) [\[SWS\\_SecOC\\_00157\]](#page-70-1) [\[SWS\\_SecOC\\_00161\]](#page-70-2) [\[SWS\\_SecOC\\_00219\]](#page-27-0) [\[SWS\\_SecOC\\_00230\]](#page-29-0) [\[SWS\\_SecOC\\_00231\]](#page-30-2) [\[SWS\\_SecOC\\_00243\]](#page-32-1) [\[SWS\\_SecOC\\_00261\]](#page-25-1) [\[SWS\\_SecOC\\_00262\]](#page-44-3) [\[SWS\\_SecOC\\_91003\]](#page-86-1) [\[SWS\\_SecOC\\_91004\]](#page-85-1)

[\[SWS\\_SecOC\\_00234\]](#page-30-4) [\[SWS\\_SecOC\\_00235\]](#page-30-3) [\[SWS\\_SecOC\\_00236\]](#page-30-5) [\[SWS\\_SecOC\\_00237\]](#page-31-1) [\[SWS\\_SecOC\\_00238\]](#page-31-2) [\[SWS\\_SecOC\\_00239\]](#page-31-3) [\[SWS\\_SecOC\\_00240\]](#page-31-4) [\[SWS\\_SecOC\\_00241\]](#page-32-2) [\[SWS\\_SecOC\\_00242\]](#page-32-3) [\[SWS\\_SecOC\\_00243\]](#page-32-1)

[\[SWS\\_SecOC\\_00060\]](#page-45-0) [\[SWS\\_SecOC\\_00061\]](#page-45-1) [\[SWS\\_SecOC\\_00062\]](#page-45-2) [\[SWS\\_SecOC\\_00063\]](#page-45-3) [\[SWS\\_SecOC\\_00064\]](#page-45-4) [\[SWS\\_SecOC\\_00065\]](#page-46-1) [\[SWS\\_SecOC\\_00066\]](#page-46-2) [\[SWS\\_SecOC\\_00067\]](#page-47-0) [\[SWS\\_SecOC\\_00068\]](#page-47-1) [\[SWS\\_SecOC\\_00069\]](#page-48-1) [\[SWS\\_SecOC\\_00070\]](#page-49-0) [\[SWS\\_SecOC\\_00071\]](#page-49-1) [\[SWS\\_SecOC\\_00072\]](#page-49-2) [\[SWS\\_SecOC\\_00073\]](#page-50-0) [\[SWS\\_SecOC\\_00074\]](#page-50-1) [\[SWS\\_SecOC\\_00075\]](#page-50-2) [\[SWS\\_SecOC\\_00078\]](#page-55-1) [\[SWS\\_SecOC\\_00079\]](#page-56-0) [\[SWS\\_SecOC\\_00080\]](#page-56-1) [\[SWS\\_SecOC\\_00081\]](#page-56-2) [\[SWS\\_SecOC\\_00082\]](#page-57-1) [\[SWS\\_SecOC\\_00083\]](#page-57-2) [\[SWS\\_SecOC\\_00084\]](#page-57-3) [\[SWS\\_SecOC\\_00085\]](#page-58-1) [\[SWS\\_SecOC\\_00086\]](#page-58-2) [\[SWS\\_SecOC\\_00088\]](#page-58-3) [\[SWS\\_SecOC\\_00150\]](#page-47-2) [\[SWS\\_SecOC\\_00253\]](#page-48-2) [\[SWS\\_SecOC\\_00254\]](#page-49-3) [\[SWS\\_SecOC\\_00257\]](#page-54-0) [\[SWS\\_SecOC\\_00258\]](#page-55-2) [\[SWS\\_SecOC\\_00259\]](#page-55-3) [\[SWS\\_SecOC\\_00267\]](#page-61-2) [\[SWS\\_SecOC\\_00268\]](#page-55-4)

[\[SWS\\_SecOC\\_91022\]](#page-106-2)

4

<span id="page-19-2"></span>**[SRS\_SecOC\_00005]** Initialisation of security information [\[SWS\\_SecOC\\_00054\]](#page-41-3) [\[SWS\\_SecOC\\_00162\]](#page-69-4)

<span id="page-19-1"></span>**[SRS\_SecOC\_00007]** Verification retry by the receiver [\[SWS\\_SecOC\\_00047\]](#page-37-0) [\[SWS\\_SecOC\\_00094\]](#page-26-2)

5

20 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Requirement Description Satisfied by**

properties / requirements

<span id="page-19-3"></span>**[SRS\_SecOC\_00003]** Configuration of different security

<span id="page-19-0"></span>**[SRS\_SecOC\_00006]** Creation of a Secured I-PDU from an Authentic I-PDU

<span id="page-19-4"></span>**[SRS\_SecOC\_00010]** Communication security is available

AUTOSAR

for all communication paradigms of

[\[SWS\\_SecOC\\_00062\]](#page-45-2) [\[SWS\\_SecOC\\_00063\]](#page-45-3) [\[SWS\\_SecOC\\_00064\]](#page-45-4) [\[SWS\\_SecOC\\_00065\]](#page-46-1) [\[SWS\\_SecOC\\_00066\]](#page-46-2) [\[SWS\\_SecOC\\_00067\]](#page-47-0) [\[SWS\\_SecOC\\_00068\]](#page-47-1) [\[SWS\\_SecOC\\_00069\]](#page-48-1) [\[SWS\\_SecOC\\_00070\]](#page-49-0) [\[SWS\\_SecOC\\_00071\]](#page-49-1) [\[SWS\\_SecOC\\_00072\]](#page-49-2) [\[SWS\\_SecOC\\_00073\]](#page-50-0) [\[SWS\\_SecOC\\_00074\]](#page-50-1) [\[SWS\\_SecOC\\_00075\]](#page-50-2) [\[SWS\\_SecOC\\_00078\]](#page-55-1) [\[SWS\\_SecOC\\_00079\]](#page-56-0) [\[SWS\\_SecOC\\_00080\]](#page-56-1) [\[SWS\\_SecOC\\_00081\]](#page-56-2) [\[SWS\\_SecOC\\_00082\]](#page-57-1) [\[SWS\\_SecOC\\_00083\]](#page-57-2) [\[SWS\\_SecOC\\_00084\]](#page-57-3) [\[SWS\\_SecOC\\_00085\]](#page-58-1) [\[SWS\\_SecOC\\_00086\]](#page-58-2) [\[SWS\\_SecOC\\_00088\]](#page-58-3) [\[SWS\\_SecOC\\_00113\]](#page-73-2) [\[SWS\\_SecOC\\_00124\]](#page-77-3) [\[SWS\\_SecOC\\_00125\]](#page-77-4) [\[SWS\\_SecOC\\_00126\]](#page-78-1) [\[SWS\\_SecOC\\_00127\]](#page-79-2) [\[SWS\\_SecOC\\_00128\]](#page-80-1) [\[SWS\\_SecOC\\_00129\]](#page-81-1) [\[SWS\\_SecOC\\_00130\]](#page-82-1) [\[SWS\\_SecOC\\_00150\]](#page-47-2) [\[SWS\\_SecOC\\_00152\]](#page-79-3) [\[SWS\\_SecOC\\_00181\]](#page-83-3) [\[SWS\\_SecOC\\_00253\]](#page-48-2) [\[SWS\\_SecOC\\_00254\]](#page-49-3) [\[SWS\\_SecOC\\_00257\]](#page-54-0) [\[SWS\\_SecOC\\_00258\]](#page-55-2) [\[SWS\\_SecOC\\_00259\]](#page-55-3) [\[SWS\\_SecOC\\_00267\]](#page-61-2) [\[SWS\\_SecOC\\_00268\]](#page-55-4) [\[SWS\\_SecOC\\_00270\]](#page-43-2) [\[SWS\\_SecOC\\_91009\]](#page-73-3)

[\[SWS\\_SecOC\\_91010\]](#page-74-1)

[\[SWS\\_SecOC\\_00268\]](#page-55-4)

[\[SWS\\_SecOC\\_00161\]](#page-70-2)

[\[SWS\\_SecOC\\_00060\]](#page-45-0) [\[SWS\\_SecOC\\_00061\]](#page-45-1) [\[SWS\\_SecOC\\_00062\]](#page-45-2) [\[SWS\\_SecOC\\_00063\]](#page-45-3) [\[SWS\\_SecOC\\_00064\]](#page-45-4) [\[SWS\\_SecOC\\_00065\]](#page-46-1) [\[SWS\\_SecOC\\_00066\]](#page-46-2) [\[SWS\\_SecOC\\_00067\]](#page-47-0) [\[SWS\\_SecOC\\_00068\]](#page-47-1) [\[SWS\\_SecOC\\_00069\]](#page-48-1) [\[SWS\\_SecOC\\_00070\]](#page-49-0) [\[SWS\\_SecOC\\_00071\]](#page-49-1) [\[SWS\\_SecOC\\_00072\]](#page-49-2) [\[SWS\\_SecOC\\_00073\]](#page-50-0) [\[SWS\\_SecOC\\_00074\]](#page-50-1) [\[SWS\\_SecOC\\_00075\]](#page-50-2) [\[SWS\\_SecOC\\_00078\]](#page-55-1) [\[SWS\\_SecOC\\_00079\]](#page-56-0) [\[SWS\\_SecOC\\_00080\]](#page-56-1) [\[SWS\\_SecOC\\_00081\]](#page-56-2) [\[SWS\\_SecOC\\_00082\]](#page-57-1) [\[SWS\\_SecOC\\_00083\]](#page-57-2) [\[SWS\\_SecOC\\_00084\]](#page-57-3) [\[SWS\\_SecOC\\_00085\]](#page-58-1) [\[SWS\\_SecOC\\_00086\]](#page-58-2) [\[SWS\\_SecOC\\_00088\]](#page-58-3) [\[SWS\\_SecOC\\_00150\]](#page-47-2) [\[SWS\\_SecOC\\_00253\]](#page-48-2) [\[SWS\\_SecOC\\_00254\]](#page-49-3) [\[SWS\\_SecOC\\_00257\]](#page-54-0) [\[SWS\\_SecOC\\_00258\]](#page-55-2) [\[SWS\\_SecOC\\_00259\]](#page-55-3)

[\[SWS\\_SecOC\\_00142\]](#page-95-2) [\[SWS\\_SecOC\\_00991\]](#page-104-1)

[\[SWS\\_SecOC\\_00002\]](#page-100-1) [\[SWS\\_SecOC\\_00076\]](#page-51-4) [\[SWS\\_SecOC\\_00087\]](#page-58-4) [\[SWS\\_SecOC\\_00151\]](#page-51-2) [\[SWS\\_SecOC\\_00214\]](#page-53-0) [\[SWS\\_SecOC\\_00215\]](#page-53-1) [\[SWS\\_SecOC\\_00216\]](#page-54-1) [\[SWS\\_SecOC\\_00217\]](#page-52-4) [\[SWS\\_SecOC\\_00225\]](#page-28-1) [\[SWS\\_SecOC\\_00226\]](#page-28-0) [\[SWS\\_SecOC\\_00227\]](#page-28-2) [\[SWS\\_SecOC\\_00228\]](#page-29-1) [\[SWS\\_SecOC\\_00229\]](#page-29-2) [\[SWS\\_SecOC\\_91002\]](#page-96-1) [\[SWS\\_SecOC\\_91012\]](#page-102-3) [\[SWS\\_SecOC\\_91013\]](#page-76-1)

4

<span id="page-20-1"></span>**[SRS\_SecOC\_00012]** Support of Automotive BUS Systems [\[SWS\\_SecOC\\_00060\]](#page-45-0) [\[SWS\\_SecOC\\_00061\]](#page-45-1)

<span id="page-20-4"></span>**[SRS\_SecOC\_00017]** PDU security information override [\[SWS\\_SecOC\\_00119\]](#page-92-0) [\[SWS\\_SecOC\\_00122\]](#page-75-2)

5

21 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Requirement Description Satisfied by**

<span id="page-20-2"></span>**[SRS\_SecOC\_00013]** Support for end-to-end and

<span id="page-20-3"></span>**[SRS\_SecOC\_00020]** Security operational information persistency

<span id="page-20-0"></span>**[SRS\_SecOC\_00021]** Transmitted PDU authentication

failure handling

point-to-point protection

[\[SWS\\_SecOC\\_00047\]](#page-37-0) [\[SWS\\_SecOC\\_00048\]](#page-38-0) [\[SWS\\_SecOC\\_00050\]](#page-39-2) [\[SWS\\_SecOC\\_00087\]](#page-58-4) [\[SWS\\_SecOC\\_00121\]](#page-59-3) [\[SWS\\_SecOC\\_00141\]](#page-94-3) [\[SWS\\_SecOC\\_00148\]](#page-94-4) [\[SWS\\_SecOC\\_00149\]](#page-102-4) [\[SWS\\_SecOC\\_00160\]](#page-103-1) [\[SWS\\_SecOC\\_00214\]](#page-53-0) [\[SWS\\_SecOC\\_00215\]](#page-53-1) [\[SWS\\_SecOC\\_00216\]](#page-54-1) [\[SWS\\_SecOC\\_00236\]](#page-30-5) [\[SWS\\_SecOC\\_00237\]](#page-31-1) [\[SWS\\_SecOC\\_00238\]](#page-31-2) [\[SWS\\_SecOC\\_00239\]](#page-31-3) [\[SWS\\_SecOC\\_00240\]](#page-31-4) [\[SWS\\_SecOC\\_00241\]](#page-32-2) [\[SWS\\_SecOC\\_00248\]](#page-33-4) [\[SWS\\_SecOC\\_00256\]](#page-31-0) [\[SWS\\_SecOC\\_00271\]](#page-39-3) [\[SWS\\_SecOC\\_00272\]](#page-39-4) [\[SWS\\_SecOC\\_91002\]](#page-96-1) [\[SWS\\_SecOC\\_91012\]](#page-102-3)

[\[SWS\\_SecOC\\_00173\]](#page-88-4) [\[SWS\\_SecOC\\_00174\]](#page-88-5) [\[SWS\\_SecOC\\_00175\]](#page-88-6) [\[SWS\\_SecOC\\_00178\]](#page-89-3) [\[SWS\\_SecOC\\_00179\]](#page-89-4) [\[SWS\\_SecOC\\_00180\]](#page-89-5)

[\[SWS\\_SecOC\\_00201\]](#page-42-0) [\[SWS\\_SecOC\\_00202\]](#page-43-3) [\[SWS\\_SecOC\\_00203\]](#page-36-1) [\[SWS\\_SecOC\\_00204\]](#page-53-2) [\[SWS\\_SecOC\\_00205\]](#page-54-2) [\[SWS\\_SecOC\\_00206\]](#page-54-3) [\[SWS\\_SecOC\\_00207\]](#page-54-4) [\[SWS\\_SecOC\\_00208\]](#page-60-3)

[\[SWS\\_SecOC\\_00203\]](#page-36-1) [\[SWS\\_SecOC\\_00209\]](#page-43-4) [\[SWS\\_SecOC\\_00210\]](#page-43-5) [\[SWS\\_SecOC\\_00211\]](#page-36-2)

[\[SWS\\_SecOC\\_00221\]](#page-27-2) [\[SWS\\_SecOC\\_00222\]](#page-28-3) [\[SWS\\_SecOC\\_00223\]](#page-28-4) [\[SWS\\_SecOC\\_00224\]](#page-28-5) [\[SWS\\_SecOC\\_00225\]](#page-28-1) [\[SWS\\_SecOC\\_00226\]](#page-28-0) [\[SWS\\_SecOC\\_00227\]](#page-28-2) [\[SWS\\_SecOC\\_00228\]](#page-29-1) [\[SWS\\_SecOC\\_00229\]](#page-29-2) [\[SWS\\_SecOC\\_00230\]](#page-29-0) [\[SWS\\_SecOC\\_00231\]](#page-30-2) [\[SWS\\_SecOC\\_00232\]](#page-30-0) [\[SWS\\_SecOC\\_00233\]](#page-30-1) [\[SWS\\_SecOC\\_00234\]](#page-30-4) [\[SWS\\_SecOC\\_00235\]](#page-30-3) [\[SWS\\_SecOC\\_00236\]](#page-30-5) [\[SWS\\_SecOC\\_00237\]](#page-31-1) [\[SWS\\_SecOC\\_00238\]](#page-31-2) [\[SWS\\_SecOC\\_00239\]](#page-31-3) [\[SWS\\_SecOC\\_00240\]](#page-31-4) [\[SWS\\_SecOC\\_00241\]](#page-32-2) [\[SWS\\_SecOC\\_00242\]](#page-32-3) [\[SWS\\_SecOC\\_00243\]](#page-32-1) [\[SWS\\_SecOC\\_00244\]](#page-32-0) [\[SWS\\_SecOC\\_00245\]](#page-33-0) [\[SWS\\_SecOC\\_00246\]](#page-33-1) [\[SWS\\_SecOC\\_00247\]](#page-33-2) [\[SWS\\_SecOC\\_00248\]](#page-33-4) [\[SWS\\_SecOC\\_00249\]](#page-33-3) [\[SWS\\_SecOC\\_00250\]](#page-34-1) [\[SWS\\_SecOC\\_00256\]](#page-31-0) [\[SWS\\_SecOC\\_91014\]](#page-93-3) [\[SWS\\_SecOC\\_91015\]](#page-106-0) [\[SWS\\_SecOC\\_91016\]](#page-101-2) [\[SWS\\_SecOC\\_91021\]](#page-106-1) [\[SWS\\_SecOC\\_91022\]](#page-106-2)

[\[SWS\\_SecOC\\_00252\]](#page-42-1) [\[SWS\\_SecOC\\_00255\]](#page-59-5)

[\[SWS\\_SecOC\\_00277\]](#page-51-5)

4

**Requirement Description Satisfied by**

<span id="page-21-1"></span>**[SRS\_SecOC\_00022]** Received PDU verification failure handling

<span id="page-21-6"></span>**[SRS\_SecOC\_00025]** Authentication and verification

<span id="page-21-2"></span>**[SRS\_SecOC\_00026]** Capability to transmit data and

<span id="page-21-3"></span>**[SRS\_SecOC\_00028]** Properly match up data and

verifying

<span id="page-21-5"></span>**[SRS\_SecOC\_00032]** Interaction decoupling between upper

and lower layer modules

<span id="page-21-4"></span>**[SWS\_BSW\_00242]** Access to *Meta Data* [\[SWS\\_SecOC\\_00212\]](#page-40-2)

**Table 6.1: Requirements Tracing**

22 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

processing time

authentication information separately

authentication information when

<span id="page-21-0"></span>**[SRS\_SecOC\_00029]** Flexible freshness construction [\[SWS\\_SecOC\\_00219\]](#page-27-0) [\[SWS\\_SecOC\\_00220\]](#page-27-1)

Authentication and integrity protection of sensitive data is necessary to protect correct and safe functionality of the vehicle systems - this ensures that received data comes

The SecOC module aims for resource-efficient and practicable authentication mechanisms of sensitive data on the level of PDUs. The approach proposed in this specification generally supports the use of symmetric and asymmetric methods for authenticity and integrity protection. Both methods roughly aim at the same goal and show major similarities in the concept, but there are also some differences due to differing technical properties of the underlying primitives. In addition, the commonly used terms for Authenticator are different. In general, the term Message Authentication Code (MAC) is used for symmetric approaches while the term signature or digital signature refers to

In order to ease presentation and improve legibility, the following approach is taken: The subsequent section describes the technical approach using symmetric mechanisms in some detail. Here also the common terms for symmetric primitives are used. The adaptations that need to be done in case of an asymmetric approach are sepa-

The SecOC module as described in this document provides functionality necessary to verify the authenticity and freshness of PDU based communication between ECUs within the vehicle architecture. The approach requires both the sending ECU and the receiving ECU to implement a SecOC module. Both SecOC modules are integrated providing the upper and lower layer PduR APIs on the sender and receiver side. The

To provide message freshness, the SecOC module on the sending and receiving side get freshness from an external Freshness Manager for each uniquely identifiable Se-

On the sender side, the SecOC module creates a Secured I-PDU by adding authentication information to the outgoing Authentic I-PDU. The authentication information comprises of an Authenticator (e.g. Message Authentication Code) and optionally a Freshness Value. Regardless if the Freshness Value is or is not included in the Secure I-PDU payload, the Freshness Value is considered during generation of the Authenticator. When using a Freshness Counter instead of a Timestamp, the Freshness Counter should be incremented by the Freshness Manager prior to providing the authentication

On the receiver side, the SecOC module checks the freshness and authenticity of the Authentic I-PDU by verifying the authentication information that has been appended by the sending side SecOC module. To verify the authenticity and freshness of an Authen-

23 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

SecOC modules on both sides generally interact with the PduR module.

asymmetric approaches having different properties and constraints.

<span id="page-22-1"></span>**7.1 Specification of the security solution**

cured I-PDU, i.e. for each secured communication link.

<span id="page-22-0"></span>**7 Functional specification**

from the right ECU and has the correct value.

rately given in section [7.1.4.](#page-39-1)

information to the receiver side.

tic I-PDU, the Secured I-PDU provided to the receiving side SecOC should be the same Secured I-PDU provided by the sending side SecOC and the receiving side SecOC should have knowledge of the Freshness Value used by the sending side SecOC dur-

**Figure 7.1: Simplified View of Message Authentication and Freshness Verification flow**

The main purpose of the SecOC module is the realization of the security functionality

The term Authentic I-PDU refers to an AUTOSAR I-PDU that requires protection

The payload of a Secured I-PDU consists of the Authentic I-PDU and an Authenticator (e.g. Message Authentication Code). The payload of a Secured I-PDU may optionally include the Freshness Value used to create the Authenticator (e.g. MAC). The order in

24 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

which the contents are structured in the Secured I-PDU is compliant with [7.2.](#page-24-0)

ing creation of the Authenticator.

described throughout this specification.

<span id="page-23-0"></span>**7.1.1 Basic entities of the security solution**

<span id="page-23-1"></span>**7.1.1.1 Authentic I-PDU and Secured I-PDU**

against unauthorized manipulation and replay attacks.

<span id="page-24-0"></span>**Figure 7.2: Secured I-PDU contents**

The length of the Authentic I-PDU, the Freshness Value and the Authenticator within a Secured I-PDU may vary from one uniquely indefinable Secured I-PDU to another.

The Authenticator (e.g. MAC) refers to a unique authentication data string generated using a Key, Data Identifier of the Secured I-PDU, Authentic Payload, and Freshness Value. The Authenticator provides a high level of confidence that the data in an Authentic I-PDU is generated by a legitimate source and is provided to the receiving ECU

Depending on the authentication algorithm(parameter [SecOCTxAuthServiceCon](#page-155-1)[figRef](#page-155-1) or [SecOCRxAuthServiceConfigRef](#page-143-0)) used to generate the Authenticator, it may be possible to truncate the resulting Authenticator (e.g. in case of a MAC) generated by the authentication algorithm. Truncation may be desired when the message payload is limited in length and does not have sufficient space to include the full Au-

The Authenticator length contained in a Secured I-PDU (parameter [SecOCAuthIn](#page-152-1)[foTruncLength](#page-152-1)) is specific to a uniquely identifiable Secured I-PDU. This allows provision of flexibility across the system (i.e. two independent unique Secured I-PDUs may have different Authenticator lengths included in the payload of the Secure I-PDU) by providing fine grain configuration of the MAC truncation length for each Secured

If truncation is possible, the Authenticator should only be truncated down to the most significant bits of the resulting Authenticator generated by the authentication algorithm. Figure [7.3](#page-25-2) shows an example of the truncation of the Authenticator and the Freshness Values respecting the parameter [SecOCFreshnessValueTruncLength](#page-153-0) and [SecO-](#page-152-1)

25 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

at the time in which it is intended for.

thenticator.

I-PDU.

[CAuthInfoTruncLength](#page-152-1).

<span id="page-25-2"></span>**Figure 7.3: An example of Secured I-PDU contents with truncated Freshness Counter**

Note: For the resource constraint embedded use case with static participants, we propose using Message Authentication Codes (MACs) as a basis for authentication (e.g.

Note: In case a MAC is used, it is possible to transmit and compare only parts of the MAC. This is known as MAC truncation. However, this results in a lower security level at least for forgery of single MACs. While we propose to always use a key length of at least 128 bit, a MAC truncation can be beneficial. Of course, the actual length of the MAC for each use case has to be chosen carefully. For some guidance, we refer to appendix A of [\[6\]](#page-13-8). In general, MAC sizes of 64 bit and above are considered to provide sufficient protection against guessing attacks by NIST. Depending on the use case, different MAC sizes can be appropriate, but this requires careful judgment by a

dAll SecOC data (e.g. Freshness Value, Authenticator, Data Identifier, SecOC message link data,...) that is directly or indirectly transmitted to the other side of a communication link shall be encoded in Big Endian byte order so that each SecOC module

dThe Secured I-PDU Header shall indicate the length of the Authentic I-PDU in bytes. The length of the Header shall be configurable by the parameter [SecOCAuthPdu-](#page-158-1)

26 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**and truncated Authenticator (without Secured I-PDU Header)**

a CMAC [\[6\]](#page-13-8) based on AES [\[7\]](#page-13-9) with an adequate key length).

security expert.

<span id="page-25-0"></span>**[SWS\_SecOC\_00011]**

<span id="page-25-1"></span>**[SWS\_SecOC\_00261]**

[HeaderLength](#page-158-1).

*Upstream requirements:* [SRS\\_SecOC\\_00006](#page-19-0)

*Upstream requirements:* [SRS\\_SecOC\\_00006](#page-19-0)

interprets the data in the same way.c

Note: the SecOC supports combined usage of authentication data in a separate message (secured PDU collection) and Secured I-PDU Header. Also the SecOC covers

The data, on which the Authenticator is calculated, consists of the Data Identifier of the Secured I-PDU (parameter [SecOCDataId](#page-152-2)), Authentic I-PDU data, and the Complete Freshness Value. These are concatenated together respectively to make up the bit array that is passed into the authentication algorithm for Authenticator generation/veri-

<span id="page-26-3"></span>**DataToAuthenticator** = Data Identifier | secured part of the Authentic I-PDU | Com-

Each Secured I-PDU is configured with at least one Freshness Value. The Freshness Value refers to a monotonic counter that is used to ensure freshness of the Secured I-PDU. Such a monotonic counter could be realized by means of individual message counters, called Freshness Counter, or by a time stamp value called Freshness Times-

dIf the parameter [SecOCFreshnessValueTruncLength](#page-153-0) is configured to a smaller length than the actual freshness value, SecOC shall include only the least significant bits of the freshness value up to [SecOCFreshnessValueTruncLength](#page-153-0) within the

If the parameter [SecOCFreshnessValueTruncLength](#page-153-0) is configured to 0, the fresh-

Note: The larger number of bits of the complete Freshness Value included in the authenticated message payload results in a larger window where the receiver remains synchronized with the transmitters Freshness Value without executing a synchroniza-

Note: When including part of the Freshness Value in the authenticated message payload, the Freshness Value is referred to as two parts, the most significant bits and the least significant bits. The part of the counter included in the Secured I-PDU payload is

27 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

tamp. Freshness Values are to be derived from a Freshness Manager.

*Upstream requirements:* [SRS\\_SecOC\\_00002,](#page-18-0) [SRS\\_SecOC\\_00007](#page-19-1)

ness value shall not be included in the secured I-PDU.c

dynamic length Authentic I-PDU.c

fication.

plete Freshness Value

Note: "|" denotes concatenation

<span id="page-26-1"></span>**7.1.1.3 Freshness Values**

<span id="page-26-2"></span>**[SWS\_SecOC\_00094]**

secured I-PDU.

tion strategy.

<span id="page-26-0"></span>**7.1.1.2 Data covered by Authenticator**

referred to as the least significant bits of the Freshness Value and the remaining part

dIf [SecOCUseAuthDataFreshness](#page-142-0) is set to TRUE, SecOC shall use a part of the Authentic I-PDU as freshness. In this case, [SecOCAuthDataFreshnessStartPo](#page-136-0)[sition](#page-136-0) determines the start position in bits of the freshness inside the Authentic I-PDU

Note: This allows reusing existing freshness values from the payload which are guaranteed to be unique within the validity period of a Freshness Timestamp, e.g. a 4 bit E2E counter. In this case SecOC does not need to generate any additional counter

If [SecOCUseAuthDataFreshness](#page-142-0) is set to TRUE, [SecOCAuthDataFresh](#page-136-0)[nessStartPosition](#page-136-0) is set to '11' and [SecOCAuthDataFreshnessLen](#page-136-1) is set to

of the counter is referred to as the most significant bits of the Freshness Value.

*Upstream requirements:* [SRS\\_SecOC\\_00006,](#page-19-0) [SRS\\_SecOC\\_00029](#page-21-0)

'4', the following part of the PDU would be extracted:

sponds to the value: "35 80" (hex). The length value is 10.

*Upstream requirements:* [SRS\\_SecOC\\_00029](#page-21-0)

*Upstream requirements:* [SRS\\_SecOC\\_00029](#page-21-0)

and [SecOCAuthDataFreshnessLen](#page-136-1) determines its length in bits.c

Byte index of the PDU 0 1 ... Start bit numbering scheme 7 6 5 4 3 2 1 0 15 14 13 12 **11 10 9 8** ...

For a PDU "AB CD" (hex), the authentic data freshness would be "1101" (bin).

dThe Freshness Manager provides or receives freshness information in interface functions as byte arrays. The freshness is always aligned to the MSB of the first byte in the array. The 15th bit of the freshness is the MSB of the 2nd byte and so on. Unused bits of the freshness array must be set to 0. The associated length information must

The 10-bit freshness "001101011" (bin) can be located in a 2 byte array and corre-

dIf [SecOCQueryFreshnessValue](#page-128-0) = [CFUNC](#page-128-1) AND [SecOCProvideTxTruncated-](#page-153-1)[FreshnessValue](#page-153-1)= TRUE for a PDU configuration, the SecOC calls the interface func-

28 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-27-0"></span>**[SWS\_SecOC\_00219]**

values.

Example:

<span id="page-27-1"></span>**[SWS\_SecOC\_00220]**

be given in bits.c

<span id="page-27-2"></span>**[SWS\_SecOC\_00221]**

Example:

tion [SecOC\\_GetTxFreshnessTruncData](#page-86-2) whenever the [DataToAuthenticator](#page-26-3) is

dIf [SecOCQueryFreshnessValue](#page-128-0) = [CFUNC](#page-128-1) AND [SecOCProvideTxTruncated-](#page-153-1)[FreshnessValue](#page-153-1)= FALSE for a PDU configuration, the SecOC calls the interface function [SecOC\\_GetTxFreshness](#page-85-2) whenever the [DataToAuthenticator](#page-26-3) is con-

dIf [SecOCQueryFreshnessValue](#page-128-0) = [RTE](#page-128-2) AND [SecOCProvideTxTruncated-](#page-153-1)[FreshnessValue](#page-153-1)= TRUE for a PDU configuration, the SecOC calls the service operation [FreshnessManagement](#page-96-2).[GetTxFreshnessTruncData](#page-98-0) whenever the [Data-](#page-26-3)

dIf [SecOCQueryFreshnessValue](#page-128-0) = [RTE](#page-128-2) AND [SecOCProvideTxTruncated-](#page-153-1)[FreshnessValue](#page-153-1)= FALSE for a PDU configuration, the SecOC calls the service operation [FreshnessManagement](#page-96-2).[GetTxFreshness](#page-98-1) whenever the [DataToAuthen-](#page-26-3)

dFor every transmission request that is queued to SecOC an authentication build

dUpon the initial processing of a transmission request of a secured I-PDU SecOC shall

dIf either the query of the freshness function (e.g. [SecOC\\_GetTxFreshness](#page-85-2)()) returns E\_BUSY or the calculation of the authenticator (e.g. Csm\_MacGenerate()) returns E\_- BUSY, QUEUE\_FULL or any other recoverable error, the authentication build counter

29 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Upstream requirements:* [SRS\\_SecOC\\_00005,](#page-19-2) [SRS\\_SecOC\\_00021,](#page-20-0) [SRS\\_SecOC\\_00029](#page-21-0)

constructed for the respective PDU.c

structed for the respective PDU.c

*Upstream requirements:* [SRS\\_SecOC\\_00029](#page-21-0)

*Upstream requirements:* [SRS\\_SecOC\\_00029](#page-21-0)

*Upstream requirements:* [SRS\\_SecOC\\_00029](#page-21-0)

[ticator](#page-26-3) is constructed for the respective PDU.c

[ToAuthenticator](#page-26-3) is constructed for the respective PDU.c

*Upstream requirements:* [SRS\\_SecOC\\_00021,](#page-20-0) [SRS\\_SecOC\\_00029](#page-21-0)

*Upstream requirements:* [SRS\\_SecOC\\_00021,](#page-20-0) [SRS\\_SecOC\\_00029](#page-21-0)

<span id="page-28-3"></span>**[SWS\_SecOC\_00222]**

<span id="page-28-4"></span>**[SWS\_SecOC\_00223]**

<span id="page-28-5"></span>**[SWS\_SecOC\_00224]**

<span id="page-28-1"></span>**[SWS\_SecOC\_00225]**

<span id="page-28-0"></span>**[SWS\_SecOC\_00226]**

<span id="page-28-2"></span>**[SWS\_SecOC\_00227]**

shall be incremented.c

counter shall be maintained.c

set the authentication build counter to 0.c

Note: The return value E\_NOT\_OK is not considered as a recoverable error.

dIf building the authentication has failed and the authentication build counter has not yet reached the configuration value [SecOCAuthenticationBuildAttempts](#page-152-3), the freshness attempt and authenticator calculation shall be retried in the next call to the

dIf the authentication build counter has reached the configuration value [SecOCAu](#page-152-3)[thenticationBuildAttempts](#page-152-3), or the query of the freshness function returns E\_- NOT\_OK or the calculation of the authenticator has returned a non-recoverable error such as returning E\_NOT\_OK or KEY\_FAILURE, the SecOC module shall use [RTE](#page-128-2) for all the bytes of Freshness Value and Authenticator to build the Authentication Information if sending [RTE](#page-128-2) is enabled by service [SecOC\\_SendDefaultAuthentication-](#page-76-2)[Information](#page-76-2) . If sending [RTE](#page-128-2) is not enabled, the SecOc module shall remove the

The resulting default Authentication Information within the secured PDU would be 0x05 (Truncated Freshness Value) | 0xA5 0xA5 0xA0 (Truncated Authenticator). "|" denotes

dIf [SecOCQueryFreshnessValue](#page-128-0) = [CFUNC](#page-128-1) AND [SecOCProvideTxTruncated-](#page-153-1)[FreshnessValue](#page-153-1)= TRUE for a PDU configuration, SecOC calls a function named [SecOC\\_GetTxFreshnessTruncData](#page-86-2), to get the current freshness for TX mes-

30 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00006,](#page-19-0) [SRS\\_SecOC\\_00029](#page-21-0)

Authentic I-PDU from its internal buffer and cancel the transmission request.c

*Upstream requirements:* [SRS\\_SecOC\\_00021,](#page-20-0) [SRS\\_SecOC\\_00029](#page-21-0)

*Upstream requirements:* [SRS\\_SecOC\\_00021,](#page-20-0) [SRS\\_SecOC\\_00029](#page-21-0)

<span id="page-29-1"></span>**[SWS\_SecOC\_00228]**

Tx main function.c

Note:

Example:

concatenation.

sages.c

<span id="page-29-0"></span>**[SWS\_SecOC\_00230]**

SecOCFreshnessValueTxLength = 4bits

SecOCDefaultAuthenticatorValue = 0xA5

SecOCAuthInfoTxLength = 20 bits

<span id="page-29-2"></span>**[SWS\_SecOC\_00229]**

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00006,](#page-19-0) [SRS\\_SecOC\\_00029](#page-21-0)

[SecOC\\_GetTxFreshness](#page-85-2), to get the current freshness for TX messages.c

*Upstream requirements:* [SRS\\_SecOC\\_00002,](#page-18-0) [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00029](#page-21-0)

Secured I-PDU has been successfully initiated for transmission.c

*Upstream requirements:* [SRS\\_SecOC\\_00002,](#page-18-0) [SRS\\_SecOC\\_00029](#page-21-0)

*Upstream requirements:* [SRS\\_SecOC\\_00007,](#page-19-1) [SRS\\_SecOC\\_00029](#page-21-0)

and an authentication verify attempt counter shall be maintained.c

the Secured I-PDU has been successfully initiated for transmission.c

dIf [SecOCQueryFreshnessValue](#page-128-0) = [CFUNC](#page-128-1) AND [SecOCProvideTxTruncated-](#page-153-1)[FreshnessValue](#page-153-1)= FALSE for a PDU configuration, SecOC calls a function named

dIf [SecOCQueryFreshnessValue](#page-128-0) = [CFUNC](#page-128-1) for a PDU configuration, SecOC calls a function with the signature described in [\[SWS\\_SecOC\\_91005\]](#page-87-5) to indicate that the

Note: It is not intended, that this function is called after the message has appeared on the bus. It is considered to be more secure calling this function after the successful

dIf [SecOCQueryFreshnessValue](#page-128-0) = [RTE](#page-128-2) for a PDU configuration, SecOC calls the service operation [FreshnessManagement](#page-96-2).[SPduTxConfirmation](#page-99-0) to indicate that

dFor every processed secured I-PDU within SecOC an authentication build counter

dUpon the initial processing of a received secured I-PDU, the authentication build

dIf the query of the freshness function (e.g. [SecOC\\_GetRxFreshness](#page-83-6)()) returns E\_- BUSY the authentication build counter shall be incremented and no attempt for verifica-

31 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Upstream requirements:* [SRS\\_SecOC\\_00005,](#page-19-2) [SRS\\_SecOC\\_00007,](#page-19-1) [SRS\\_SecOC\\_00029](#page-21-0)

*Upstream requirements:* [SRS\\_SecOC\\_00007,](#page-19-1) [SRS\\_SecOC\\_00022,](#page-21-1) [SRS\\_SecOC\\_00029](#page-21-0)

counter and the authentication verify attempt counter shall be set to 0.c

<span id="page-30-2"></span>**[SWS\_SecOC\_00231]**

<span id="page-30-0"></span>**[SWS\_SecOC\_00232]**

<span id="page-30-1"></span>**[SWS\_SecOC\_00233]**

<span id="page-30-4"></span>**[SWS\_SecOC\_00234]**

<span id="page-30-3"></span>**[SWS\_SecOC\_00235]**

<span id="page-30-5"></span>**[SWS\_SecOC\_00236]**

tion of authentication shall be executed.c

transmission request to the PduR.

*Upstream requirements:* [SRS\\_SecOC\\_00007,](#page-19-1) [SRS\\_SecOC\\_00022,](#page-21-1) [SRS\\_SecOC\\_00029](#page-21-0)

Note: The return value E\_NOT\_OK is not considered as a recoverable error.

*Upstream requirements:* [SRS\\_SecOC\\_00007,](#page-19-1) [SRS\\_SecOC\\_00022,](#page-21-1) [SRS\\_SecOC\\_00029](#page-21-0)

*Upstream requirements:* [SRS\\_SecOC\\_00007,](#page-19-1) [SRS\\_SecOC\\_00022,](#page-21-1) [SRS\\_SecOC\\_00029](#page-21-0)

dIf the verification of the authenticator could be successfully executed but the verification failed (e.g. the MAC verification has failed or the key was invalid), the authentication verify attempt counter shall be incremented and the authentication build counter

Note: Resetting the authentication build counter shall prevent to drop the authentication

dIf the authentication build counter has reached the configuration value [SecOCAu](#page-152-3)[thenticationBuildAttempts](#page-152-3) the SecOC module shall remove the Authentic I-PDU from its internal buffer and shall drop the received message. The [SecOC\\_Veri](#page-102-5)[ficationResultType](#page-102-5) shall be set to [SECOC\\_AUTHENTICATIONBUILDFAILURE](#page-102-6).

if [SecOC\\_VerifyStatusOverride](#page-75-1) is used, the verification result and I-PDU are han-

dIf the query of the freshness function returns E\_NOT\_OK the SecOC module shall remove the Authentic I-PDU from its internal buffer and shall drop the received message. The [SecOC\\_VerificationResultType](#page-102-5) shall be set to [SECOC\\_FRESHNESSFAIL-](#page-102-7)

32 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

process too early even though authentication verify attempts are still possible.

*Upstream requirements:* [SRS\\_SecOC\\_00007,](#page-19-1) [SRS\\_SecOC\\_00022,](#page-21-1) [SRS\\_SecOC\\_00029](#page-21-0)

*Upstream requirements:* [SRS\\_BSW\\_00385,](#page-18-1) [SRS\\_SecOC\\_00022,](#page-21-1) [SRS\\_SecOC\\_00029](#page-21-0)

dIf the authentication build attempts have failed and the authentication build counter has not yet reached the configuration value [SecOCAuthenticationBuildAt](#page-152-3)[tempts](#page-152-3), the freshness attempt and the authenticator verification shall be retried in

dIf the verification of the authenticator (e.g. Csm\_MacVerify()) returns E\_BUSY, QUEUE\_FULL or any other recoverable error, the authentication build counter shall be

<span id="page-31-1"></span>**[SWS\_SecOC\_00237]**

<span id="page-31-2"></span>**[SWS\_SecOC\_00238]**

<span id="page-31-3"></span>**[SWS\_SecOC\_00239]**

shall be set to 0.c

<span id="page-31-4"></span>**[SWS\_SecOC\_00240]**

<span id="page-31-0"></span>**[SWS\_SecOC\_00256]**

[URE](#page-102-7).c

dled according to overrideStatus value.c

the next call to the Rx main function.c

incremented.c

*Upstream requirements:* [SRS\\_SecOC\\_00007,](#page-19-1) [SRS\\_SecOC\\_00022,](#page-21-1) [SRS\\_SecOC\\_00029](#page-21-0)

dIf the authentication verify attempt counter has reached the configuration value [Sec-](#page-137-0)[OCAuthenticationVerifyAttempts](#page-137-0) or the verification of the authenticator has returned a non-recoverable error such as returning E\_NOT\_OK or KEY\_FAILURE, the SecOC module shall remove the Authentic I-PDU from its internal buffer and shall drop the received message. The [SecOC\\_VerificationResultType](#page-102-5) shall be set to

If [SecOC\\_VerifyStatusOverride](#page-75-1) is used, the verification result and I-PDU are han-

dIf the verification of the authenticator was successful, the [SecOC\\_Verification-](#page-102-5)

dThe Freshness Management shall use the verification status callout function ([\[SWS\\_SecOC\\_00119\]](#page-92-0)) to get the result of the verification of a secured I-PDU. This notification can be used as example to synchronize additional freshness attempts or

Note: SecOC allows to overwrite the status (see [\[SWS\\_SecOC\\_00142\]](#page-95-2)). Therefore, care must be taken if the Freshness Management relies on the status callout while status overwrite function is also used. This can lead to conflicts in the Freshness

dIf [SecOCQueryFreshnessValue](#page-128-0) = [RTE](#page-128-2) AND [SecOCUseAuthDataFreshness](#page-142-0) = TRUE for a PDU configuration and the secured PDU is received completely, the SecOC calls the Rte service [FreshnessManagement](#page-96-2).[GetRxFreshnessAuthData](#page-97-0) to query the current freshness. A part of the received PDU data are passed to this service operation as configured by the configuration [SecOCAuthDataFreshnessStartPo-](#page-136-0)

33 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Upstream requirements:* [SRS\\_SecOC\\_00006,](#page-19-0) [SRS\\_SecOC\\_00007,](#page-19-1) [SRS\\_SecOC\\_00029](#page-21-0)

<span id="page-32-2"></span>**[SWS\_SecOC\_00241]**

<span id="page-32-3"></span>**[SWS\_SecOC\_00242]**

<span id="page-32-1"></span>**[SWS\_SecOC\_00243]**

<span id="page-32-0"></span>**[SWS\_SecOC\_00244]**

can be used for counter increments.c

[SECOC\\_VERIFICATIONFAILURE](#page-102-8).

dled according to overrideStatus value.c

Note: The sequence diagram in [9.4](#page-116-0) illustrates this behavior.

*Upstream requirements:* [SRS\\_SecOC\\_00007,](#page-19-1) [SRS\\_SecOC\\_00029](#page-21-0)

Management and may lead to incorrect freshness values.

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00029](#page-21-0)

[sition](#page-136-0) and [SecOCAuthDataFreshnessLen](#page-136-1).c

[ResultType](#page-102-5) shall be set to [SECOC\\_VERIFICATIONSUCCESS](#page-102-9).c

<span id="page-33-0"></span>**[SWS\_SecOC\_00245]**

current freshness.c

<span id="page-33-1"></span>**[SWS\_SecOC\_00246]**

<span id="page-33-2"></span>**[SWS\_SecOC\_00247]**

<span id="page-33-4"></span>**[SWS\_SecOC\_00248]**

reported to the DET module.c

<span id="page-33-3"></span>**[SWS\_SecOC\_00249]**

freshness.c

[SecOCAuthDataFreshnessLen](#page-136-1).c

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00029](#page-21-0)

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00029](#page-21-0)

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00029](#page-21-0)

*Upstream requirements:* [SRS\\_SecOC\\_00022,](#page-21-1) [SRS\\_SecOC\\_00029](#page-21-0)

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00029](#page-21-0)

dIf [SecOCQueryFreshnessValue](#page-128-0) = [RTE](#page-128-2) AND [SecOCUseAuthDataFreshness](#page-142-0) = FALSE for a PDU configuration and the secured PDU is received completely, the SecOC calls the Rte service [FreshnessManagement](#page-96-2).[GetRxFreshness](#page-96-3) to query the

dIf [SecOCQueryFreshnessValue](#page-128-0) = [CFUNC](#page-128-1) AND [SecOCUseAuthDataFreshness](#page-142-0) = TRUE for a PDU configuration and the secured PDU is received completely, the SecOC calls the interface function [SecOC\\_GetRxFreshnessAuthData](#page-84-2) to query the current freshness. A part of the received PDU data are passed to this function as configured by the configuration [SecOCAuthDataFreshnessStartPosition](#page-136-0) and

dIf [SecOCQueryFreshnessValue](#page-128-0) = [CFUNC](#page-128-1) AND [SecOCUseAuthDataFreshness](#page-142-0) = FALSE for a PDU configuration and the secured PDU is received completely, the SecOC calls the interface function [SecOC\\_GetRxFreshness](#page-83-6) to query the current

dIf the Rx freshness request function returns E\_NOT\_OK, the verification of an Authentic I-PDU is considered to be failed and the authentication retry counter for this PDU shall be incremented. If the number of authentication attempts has reached [SecO-](#page-137-0)[CAuthenticationVerifyAttempts](#page-137-0), the SecOC module shall remove the Authentic I-PDU from its internal buffer. The failure [SECOC\\_E\\_FRESHNESS\\_FAILURE](#page-63-5) shall be

dIf [SecOCQueryFreshnessValue](#page-128-0) = [CFUNC](#page-128-1) AND [SecOCUseAuthDataFreshness](#page-142-0) = TRUE for a PDU configuration, SecOC queries a function named [SecOC\\_-](#page-84-2)

34 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

[GetRxFreshnessAuthData](#page-84-2), to get the current freshness for RX messages.c

<span id="page-34-1"></span>**[SWS\_SecOC\_00250]**

<span id="page-34-2"></span>**[SWS\_SecOC\_00031]**

<span id="page-34-0"></span>**7.1.2 Authentication of I-PDUs**

*Upstream requirements:* [SRS\\_SecOC\\_00006](#page-19-0)

PDUconsists of the following six steps:

2. Construct Data for Authenticator

1. Prepare Secured I-PDU

3. Generate Authenticator

4. Construct Secured I-PDU

6. Broadcast Secured I-PDU

<span id="page-34-3"></span>**[SWS\_SecOC\_00033]**

authentication process.c

<span id="page-34-4"></span>**[SWS\_SecOC\_00034]**

c

5. Increment Freshness Counter

*Upstream requirements:* [SRS\\_SecOC\\_00006](#page-19-0)

*Upstream requirements:* [SRS\\_SecOC\\_00006](#page-19-0)

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00029](#page-21-0)

[GetRxFreshness](#page-83-6), to get the current freshness for RX messages.c

dIf [SecOCQueryFreshnessValue](#page-128-0) = [CFUNC](#page-128-1) AND [SecOCUseAuthDataFreshness](#page-142-0) = FALSE for a PDU configuration, SecOC queries a function named [SecOC\\_-](#page-83-6)

dThe creation of a Secured I-PDU and thus the authentication of an Authentic I-

dThe SecOC module shall prepare the Secured I-PDU. During preparation,SecOC shall allocate the necessary buffers to hold the intermediate and final results of the

dThe SecOC module shall construct the [DataToAuthenticator](#page-26-3), i.e. the data that is used to calculate the Authenticator. [DataToAuthenticator](#page-26-3) is formed by concatenating the full 16 bit representation of the Data Id (parameter [SecOCDataId](#page-152-2)), the secured part of the Authentic I-PDU and the complete Freshness Value corresponding to [SecOCFreshnessValueId](#page-153-2) in the given order. The Data Id and the Freshness

35 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

Value shall be encoded in Big Endian byte order for that purpose.c

dThe SecOC module shall generate the Authenticator by passing [DataToAuthen](#page-26-3)[ticator](#page-26-3), length of [DataToAuthenticator](#page-26-3) into the Authentication Algorithm corre-

dThe SecOC module shall truncate the resulting Authenticator down to the number of

dThe SecOC module shall construct the Secured I-PDU by adding the Secured I-PDU Header (optional), the Freshness Value (optional) and the Authenticator to the Authen-

The scheme for the Secured I-PDU (includes the order in which the contents are struc-

SecuredPDU = SecuredIPDUHeader (optional) | AuthenticIPDU | FreshnessValue [\[](#page-153-0) [SecOCFreshnessValueTruncLength](#page-153-0)] (optional) | Authenticator [[SecOCAuthIn-](#page-152-1)

Note: The Freshness Counter and the Authenticator included as part of the Secured I-PDU may be truncated per configuration specific to the identifier of the Secured I-PDU. Also, Freshness Value may be a part of Authentic I-PDU (see [[\[SWS\\_SecOC\\_00219\]](#page-27-0)]).

36 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

dThe verification of a Secured I-PDU consists of the following six steps:

• Parse Authentic I-PDU, Freshness Value and Authenticator

• Get Freshness Value from Freshness Manager

• Send Confirmation to Freshness Manager

<span id="page-35-1"></span>**[SWS\_SecOC\_00035]**

<span id="page-35-2"></span>**[SWS\_SecOC\_00036]**

<span id="page-35-3"></span>**[SWS\_SecOC\_00037]**

[foTruncLength](#page-152-1)]c

<span id="page-35-0"></span>**7.1.3 Verification of I-PDUs**

*Upstream requirements:* [SRS\\_SecOC\\_00006](#page-19-0)

• Construct Data to Authentication

• Verify Authentication Information

<span id="page-35-4"></span>**[SWS\_SecOC\_00040]**

tic I-PDU.

*Upstream requirements:* [SRS\\_SecOC\\_00006](#page-19-0)

*Upstream requirements:* [SRS\\_SecOC\\_00006](#page-19-0)

*Upstream requirements:* [SRS\\_SecOC\\_00006](#page-19-0)

sponding to [SecOCTxAuthServiceConfigRef](#page-155-1).c

bits specified by [SecOCAuthInfoTruncLength](#page-152-1).c

tured in the Secured I-PDU) shall be compliant with below:

• Pass Authentic I-PDU to upper layer

*Upstream requirements:* [SRS\\_SecOC\\_00026,](#page-21-2) [SRS\\_SecOC\\_00028](#page-21-3)

dIf [SecOCRxSecuredPduCollection](#page-148-1) is used then SecOC shall not perform any verification until it has received both the Authentic I-PDU and Cryptographic I-PDU which make up the Secured I-PDU. Only after both have been received SecOC shall attempt to verify the resulting Secure I-PDU. If [SecOC\\_VerifyStatusOverride](#page-75-1) is used, the

Note: This applies to all instances when a Secured I-PDU is received by SecOC from the PduR, which happens in parts as described above when [SecOCRxSecuredP](#page-148-1)[duCollection](#page-148-1) is used. There is no further distinction made throughout this document

dIf [SecOCRxSecuredPduCollection](#page-148-1) is used then SecOC shall not attempt to verify the Secured I-PDU until it has received and buffered an Authentic I-PDU and Cryptographic I-PDU with matching Message Linker values. If [SecOC\\_VerifyStatusOver](#page-75-1)[ride](#page-75-1) is used, the verification result and I-PDU are handled according to overrideStatus

Note: If [SecOCUseMessageLink](#page-162-1) has 0 multiplicity, it means [SecOCMessageLin-](#page-162-2)

dUpon reception of a secured I-PDU, SecOC shall parse the Authentic I-PDU, the

37 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

[kLen](#page-162-2) is 0 and that Message Linker Values are always matching.

verification result and I-PDU are handled according to overrideStatus value.c

c

<span id="page-36-1"></span>**[SWS\_SecOC\_00203]**

to avoid duplication and clutter.

*Upstream requirements:* [SRS\\_SecOC\\_00028](#page-21-3)

*Upstream requirements:* [SRS\\_SecOC\\_00006](#page-19-0)

Freshness Value and the Authenticator from it.c

<span id="page-36-2"></span>**[SWS\_SecOC\_00211]**

<span id="page-36-0"></span>**[SWS\_SecOC\_00042]**

value.c

**Figure 7.4: Construction of Freshness Value**

dThe SecOC module shall construct the data that is used to calculate the Authenticator ([DataToAuthenticator](#page-26-3)) on the receiver side. This data is comprised of

dThe SecOC module shall verify the Authenticator by passing [DataToAuthenti](#page-26-3)[cator](#page-26-3), length of [DataToAuthenticator](#page-26-3), the Authenticator parsed from Secured I-PDU, and [SecOCAuthInfoTruncLength](#page-152-1) into the authentication algorithm corre-

38 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Upstream requirements:* [SRS\\_SecOC\\_00002,](#page-18-0) [SRS\\_SecOC\\_00007,](#page-19-1) [SRS\\_SecOC\\_00022](#page-21-1)

<span id="page-37-1"></span>**[SWS\_SecOC\_00046]**

<span id="page-37-0"></span>**[SWS\_SecOC\_00047]**

*Upstream requirements:* [SRS\\_SecOC\\_00006](#page-19-0)

[SecOCDataId](#page-152-2)| AuthenticIPDU | FreshnessVerifyValuec

sponding to [SecOCRxAuthServiceConfigRef](#page-143-0).

The verification process is repeated as outlined in the sequence diagrams of this doc-

If [SecOC\\_VerifyStatusOverride](#page-75-1) is used, the verification result and I-PDU are han-

**Figure 7.5: Verification of MAC**

dThe SecOC module shall report the verification status of the corresponding secured

If [SecOCRxPduProcessing](#page-135-1)/[SecOCVerificationStatusPropagationMode](#page-142-1) is set to [BOTH](#page-142-2) or [FAILURE\\_ONLY](#page-142-3), the verification status shall be served through the call out function [SecOC\\_VerificationStatusCallout](#page-92-1) and the [Verification-](#page-94-2)[Status](#page-94-2) interface according to its current configuration. No report will be provided if

Note: If the Freshness Manager requires the status of a secured PDU if it was verified successfully or not, e.g. to synchronize time or counter, then this status shall be taken

39 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

ument.

dled according to overrideStatus value.c

<span id="page-38-0"></span>**[SWS\_SecOC\_00048]**

Rx-PDU as follows:

*Upstream requirements:* [SRS\\_SecOC\\_00022](#page-21-1)

from the VerificationStatus service provided by SecOC.

the configuration is set to [NONE](#page-142-4).c

dThe SecOC module shall report the verification status of the corresponding secured

If [SecOCRxPduProcessing](#page-135-1)/[SecOCClientServerVerificationStatusPropa](#page-138-0)[gationMode](#page-138-0) is set to [BOTH](#page-138-1) or [FAILURE\\_ONLY](#page-138-2), the verification status shall be served through the service interface [VerificationStatusIndication](#page-101-1) according to its current configuration. No report will be provided if the configuration is set to [NONE](#page-138-3).c

dIf the configuration item [SecOCGeneral](#page-123-1)/[SecOCPropagateOnlyFinalVerifica](#page-128-3)[tionStatus](#page-128-3) is set to TRUE, then only the final status shall be reported. If this item is set to FALSE, then each individual verification status (the final one as well as all previous failed ones) shall be reported according to [\[SWS\\_SecOC\\_00048\]](#page-38-0) and

dIf the verification of a Secured I-PDU was successful or the status override was set accordingly, the SecOC module shall pass the Authentic I-PDU to the upper layer com-

Although this document consequently uses the terms and concepts from symmetric cryptography, the SecOC module can be configured to use both,symmetric as well as asymmetric cryptographic algorithms.In case of an asymmetric approach using digital signatures instead of the MAC-approach described throughout the whole document,

1. Instead of a shared secret between sender and (all) receivers, a key pair consisting of public key and secret key is used. The secret (or private) key is used by the sender to generate the signature, the corresponding public keys is used by (all) receiver(s) to verify the signature. The private key must not be feasibly computable from the public key and it shall not be assessable by the receivers.

40 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

munication modules using the lower layer interfaces of the PduR.c

<span id="page-39-1"></span>**7.1.4 Adaptation in case of asymmetric approach**

<span id="page-39-3"></span>**[SWS\_SecOC\_00271]**

Rx-PDU as follows:

<span id="page-39-4"></span>**[SWS\_SecOC\_00272]**

[\[SWS\\_SecOC\\_00271\]](#page-39-3).c

<span id="page-39-2"></span>**[SWS\_SecOC\_00050]**

*Upstream requirements:* [SRS\\_SecOC\\_00022](#page-21-1)

*Upstream requirements:* [SRS\\_SecOC\\_00022](#page-21-1)

<span id="page-39-0"></span>**7.1.3.1 Successful verification of I-PDUs**

*Upstream requirements:* [SRS\\_SecOC\\_00022](#page-21-1)

some adaptations have to be made:

2. In order to verify a message, the receiver needs access to the complete signature /output of the signature generation algorithm. Therefore, a truncation of the signature as proposed in the MAC case is NOT possible. The parameter [SecO-](#page-152-1)[CAuthInfoTruncLength](#page-152-1) has to be set to the complete length of the signature.

3. The signature verification uses a different algorithm then the signature generation. So instead of "rebuilding" the MAC on receiver side and comparing it with the received (truncated) MAC as given above, the receiver / verifier performs the verification algorithm using the [DataToAuthenticator](#page-26-3) (including full counter) and the signature as inputs and getting a Boolean value as output, determining

The SecOC module is arranged next to the PDU-Router in the layered architecture of

<span id="page-40-3"></span>**Figure 7.6: Transformation of an Authentic I-PDU in a Secured I-PDU by SecOC**

dThe SecOC module shall be implemented so that no other modules depend on it and that it is possible to build a system without the SecOC module if it is not needed.c

dSecOC shall ensure that MetaData received in an authentic PDU will be present un-

41 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

whether the verification passed or failed.

<span id="page-40-0"></span>**7.2 Relationship to PduR**

AUTOSAR; see Figure [7.6.](#page-40-3)

<span id="page-40-1"></span>**[SWS\_SecOC\_00153]**

<span id="page-40-2"></span>**[SWS\_SecOC\_00212]**

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-17-1)

*Upstream requirements:* [SWS\\_BSW\\_00242](#page-21-4)

changed in the corresponding secured PDU, and vice versa.c

The SecOC module provides an initialization function ([SecOC\\_Init](#page-69-5)) as defined in [\[SWS\\_SecOC\\_00106\]](#page-69-3). This function initializes all internal global variables and the buffers to store the SecOC I-PDUs and all intermediate results. The environment of the SecOC shall call [SecOC\\_Init](#page-69-5) before calling any other function of the SecOC module except [SecOC\\_GetVersionInfo](#page-71-4). The implementer has to ensure that [SECOC\\_E\\_-](#page-63-6) [UNINIT](#page-63-6) is returned in development mode in case an API function is called before the

For the I-PDU data transmission pathway through the SecOC module, a buffer is allocated inside the SecOC module. This buffer needs to be initialized because it might be transmitted before it has been fully populated with data by the upper layer of lower

dWithin [SecOC\\_Init](#page-69-5), the module shall initialize all internal global variables and the

dThe AUTOSAR SecOC module shall fill not used areas of a transmitted Secured or a transmitted Cryptographic Pdu with a value determined by configuration parameter

The term authentication describes the creation of a Secured I-PDU by adding Authentication Information to an Authentic I-PDU. This process is described in general terms in Section [7.1.2.](#page-34-0) This section refines the general description with respect to requirements arising from the integration with the PduR module considering different bus interfaces and transport protocols. In general, the interaction with the PduR module and the authentication of Authentic I-PDUs are organized according to the following scheme:

1. For each transmission request of an Authentic I-PDU, the upper layer communication module shall call the PduR module through PduR\_<User:Up>Transmit.

2. The PduR routes this request to the SecOC module and calls [SecOC\\_IfTrans-](#page-71-5)

3. The SecOC module copies the Authentic I-PDU to its own memory and returns.

42 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

[SecOCTxPduUnusedAreasDefault](#page-154-0) ([\[ECUC\\_SecOC\\_00101\]](#page-154-1)) e.g. 0xFF.c

<span id="page-41-0"></span>**7.3 Initialization**

module is initialized.

layer communication modules.

buffers of the SecOC I-PDUs.c

*Upstream requirements:* [SRS\\_SecOC\\_00005](#page-19-2)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-17-2)

[mit](#page-71-5)|[SecOC\\_TpTransmit](#page-72-2).

<span id="page-41-1"></span>**7.4 Authentication of outgoing PDUs**

<span id="page-41-3"></span>**[SWS\_SecOC\_00054]**

<span id="page-41-2"></span>**[SWS\_SecOC\_00269]**

4. During the next scheduled call of its main function, the SecOC module creates the Secured I-PDU by calculating the Authentication Information and initiates the transmission of the Secured I-PDU by notifying the respective lower layer module

5. Thereafter, the SecOC module takes the role of an upper layer communication module and thus serves all lower layer requests to provide information on or to

6. Finally, the confirmation of the successful or unsuccessful transmission of the Secured I-PDU are provided to the upper layer communication module as confirmation of the successful or unsuccessful transmission of the Authentic I-PDU

Note: For each Authentic I-PDU, the upper layer communication module shall be configured in such a way that it calls the PduR module as it normally does for a direct transmission request. In this case, the upper layer is decoupled from TriggerTransmit

To initiate the transmission of an Authentic I-PDU, the upper layer module always (and independent of the bus interface that is used for the concrete transmission) calls the PduR module through PduR\_<User:Up>Transmit. The PduR routes this request to the SecOC module so that the SecOC module has immediate access to the Authentic

dThe SecOC module shall copy the complete Authentic I-PDU to its internal memory

Note: This means there is no dependency between the IF/TP configuration of Up ver-

dIf [SecOCTxSecuredPduCollection](#page-159-1) is used, then SecOC shall transmit the Secured I-PDU as two messages: The original Authentic I-PDU and a separate Cryptographic I-PDU. The Cryptographic I-PDU shall contain all Authentication Information of the Secured I-PDU, so that the Authentic I-PDU and the Cryptographic I-PDU contain

Note: This applies to all instances when a Secured I-PDU is transmitted by SecOC to the PduR. There is no further distinction made throughout this document to avoid

43 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

via the PduR module.

<span id="page-42-1"></span>**[SWS\_SecOC\_00252]**

sus Lower PDU interfaces.

<span id="page-42-0"></span>**[SWS\_SecOC\_00201]**

duplication and clutter.

copy data of the Secured I-PDU.

and TP behavior by means of the SecOC module.

*Upstream requirements:* [SRS\\_SecOC\\_00032](#page-21-5)

*Upstream requirements:* [SRS\\_SecOC\\_00026](#page-21-2)

I-PDU in the buffer of the upper layer communication module.

before starting transmission of the corresponding Secured I-PDU.c

all information necessary to reconstruct the Secured I-PDU.c

dSecOC shall transmit an Authentic I-PDU and its corresponding Cryptographic I-PDU

dIf [SecOCTxSecuredPduCollection](#page-159-1) is used then SecOC shall repeat a part of the Authentic I-PDU inside the Cryptographic I-PDU as Message Linker and the Crypto-

dIf [SecOCUseMessageLink](#page-162-1) is used then SecOC shall use the value at bit position [SecOCMessageLinkPos](#page-163-1) of length [SecOCMessageLinkLen](#page-162-2) bits inside the Authentic

dIf [SecOCTxSecuredPduCollection](#page-159-1) is used, the SecOC shall forward the TxConfirmation to the upper layer if the [SecOC\\_TxConfirmation](#page-78-2) was called for the Authentic I-PDU and the Cryptographic I-PDU. The reult parameter of the upper layer TxConfirmation call shall only be E\_OK if the result parameters for both TxConfirmation calls

dThe SecOC module shall provide sufficient buffer capacities to store the incoming Authentic I-PDU, the outgoing Secured I-PDU and all intermediate data of the authen-

dThe SecOC module shall provide separate buffers for the Authentic I-PDU and the

44 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

tication process according to the process described in [\[SWS\\_SecOC\\_00031\]](#page-34-2).c

<span id="page-43-3"></span>**[SWS\_SecOC\_00202]**

<span id="page-43-4"></span>**[SWS\_SecOC\_00209]**

<span id="page-43-5"></span>**[SWS\_SecOC\_00210]**

<span id="page-43-2"></span>**[SWS\_SecOC\_00270]**

<span id="page-43-0"></span>**[SWS\_SecOC\_00057]**

<span id="page-43-1"></span>**[SWS\_SecOC\_00146]**

Secured I-PDU.c

*Upstream requirements:* [SRS\\_SecOC\\_00026](#page-21-2)

*Upstream requirements:* [SRS\\_SecOC\\_00028](#page-21-3)

*Upstream requirements:* [SRS\\_SecOC\\_00028](#page-21-3)

*Upstream requirements:* [SRS\\_SecOC\\_00012](#page-20-1)

*Upstream requirements:* [SRS\\_SecOC\\_00006](#page-19-0)

*Upstream requirements:* [SRS\\_SecOC\\_00006](#page-19-0)

Cryptographic I-PDU =Authentication Data | Message Linkerc

were E\_OK, Otherwise the result parameter shall be E\_NOT\_OK.c

graphic I-PDU shall be constructed as

Note: "|" denotes concatenation.

I-PDU as the Message Linker.c

within the same main function cycle.c

dAny transmission request from the upper layer communication module shall overwrite the buffer that contains the Authentic I-PDU without affecting the buffer of the respec-

Thus, upper layer updates for Authentic I-PDUs could be processed without affecting ongoing transmission activities of Secured I-PDUs with the lower layer communication

dFor a Tx Secured I-PDU with [SecOCAuthPduHeaderLength](#page-158-1) > 0, the SecOC module shall add the Secured I-PDU Header to the Secured I-PDU with the length of the

Note: Primary purpose of this Header is to indicate the position of Freshness Value and Authenticator in Secured I-PDUs with dynamic length Authentic I-PDU.Also some buses which cannot select arbitrary length of L-PDU (e.g. CAN FD and FlexRay) require this Header, because the position of Freshness Value and Authenticator is not always at the end of the Secured I-PDU, as lower layer modules (e.g. CanIf and FrIf) may add bus-specific padding bytes after processing at SecOC (then the L-PDU containing the Secured I-PDU with padding will be: Secured I-PDU = Secured I-PDU Header |

For transmission of an Authentic I-PDU using bus interfaces that allow ad-hoc transmission (e.g. CanIf), the PDU Router module triggers the transmit operation of the SecOC module for an Authentic I-PDU.In this case, the SecOC module prepares the creation of aSecured I-PDUon basis of the Authentic I-PDU by allocating internal buffer capacities and by copying the Authentic I-PDU to a local buffer location. Afterwards it

dThe SecOC module shall allocate internal buffer capacities to store the Authentic I-

The actual creation of the Secured I-PDU is processed during the next subsequent call of the scheduled main function. This includes calculating the Authentication Infor-

45 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

PDU and the Authentication Information in a consecutive memory location.c

Authentic I-PDU within the Secured I-PDU, to handle dynamic Authentic I-PDU.

Authentic I-PDU | Freshness Value | Authenticator | Bus-specific padding).c

<span id="page-44-0"></span>**7.4.1 Authentication during direct transmission**

returns from [SecOC\\_IfTransmit](#page-71-5)|[SecOC\\_TpTransmit](#page-72-2).

*Upstream requirements:* [SRS\\_SecOC\\_00006](#page-19-0)

<span id="page-44-1"></span>**[SWS\_SecOC\_00110]**

tive Secured I-PDU.c

<span id="page-44-3"></span>**[SWS\_SecOC\_00262]**

<span id="page-44-2"></span>**[SWS\_SecOC\_00058]**

module.

*Upstream requirements:* [SRS\\_BSW\\_00426](#page-18-2)

*Upstream requirements:* [SRS\\_SecOC\\_00006](#page-19-0)

mation according to [\[SWS\\_SecOC\\_00031\]](#page-34-2) and adding the Authentication Information (i.e. the Authenticator and the possibly truncated Freshness Value) consecutively to the buffer location directly behind the Authentic I-PDU. Thereafter, SecOC module triggers the transmission of the Secured I-PDU to the destination lower layer module by

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

I-PDU if [SecOC\\_TxConfirmation](#page-78-2) is called for the Secured I-PDU.c

dFor transmission of Authentic I-PDUs using bus interfaces that allow ad-hoc communication (e.g. CanIf), the SecOC module shall free the buffer that contains the Secured

46 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

dFor transmission of Authentic I-PDUs using bus interfaces that allow ad-hoc transmission (e.g. CanIf), the SecOC module shall calculate the Authenticator in the scheduled main function according to the overall approach specified in [\[SWS\\_SecOC\\_00031\]](#page-34-2).c

dFor transmission of Authentic I-PDUs using bus interfaces that allow ad-hoc communication (e.g. CanIf), the SecOC module shall create the Secured I-PDU in the scheduled

dThe SecOC module shall provide the complete Secured I-PDU for further transmission to the destination lower layer module by triggering PduR\_SecOCTransmit.c

dIf the PDU Router module notifies the SecOC module that the destination lower layer module has either confirmed the transmission of the Secured I-PDU or reported an error during transmission by calling [SecOC\\_TxConfirmation](#page-78-2)|[SecOC\\_TpTxConfir](#page-79-4)[mation](#page-79-4), the SecOC module shall pass the received result of the respective Authentic I-PDU to the upper layer module by calling PduR\_SecOCTxConfirmation|PduR\_-

calling PduR\_SecOCTransmit at the PduR.

<span id="page-45-0"></span>**[SWS\_SecOC\_00060]**

<span id="page-45-1"></span>**[SWS\_SecOC\_00061]**

<span id="page-45-2"></span>**[SWS\_SecOC\_00062]**

<span id="page-45-3"></span>**[SWS\_SecOC\_00063]**

SecOCTpTxConfirmation.c

<span id="page-45-4"></span>**[SWS\_SecOC\_00064]**

main function.c

<span id="page-46-0"></span>**7.4.2 Authentication during triggered transmission**

is called and no data can be provided E\_NOT\_OK is returned.

[\[SWS\\_SecOC\\_00057\]](#page-43-0), [\[SWS\\_SecOC\\_00058\]](#page-44-2)).

PduR\_SecOCTransmit at the PduR.

<span id="page-46-1"></span>**[SWS\_SecOC\_00065]**

[\[SWS\\_SecOC\\_00031\]](#page-34-2).c

<span id="page-46-2"></span>**[SWS\_SecOC\_00066]**

main function.c

Triggered transmission in mode AlwaysTransmit shall not be used.

For transmission of an Authentic I-PDU using bus interfaces that allow triggered transmission (e.g. FrIf), the upper layer is configured in such a way that it calls the PduR module like it normally does for a direct transmission. Thus, the upper layer module immediately provides access to the Authentic I-PDU by providing the required buffer information through PduR\_<User:Up>Transmit. The PduR forwards this transmission request to the SecOC module by calling [SecOC\\_IfTransmit](#page-71-5). Before the SecOC can provide data to the lower layer through the triggered transmission interface at least one previous call of [SecOC\\_IfTransmit](#page-71-5) is required. If [SecOC\\_TriggerTransmit](#page-79-5)

Note: Authentication for triggered transmission is only supported, if the upper layer initiates the transmission by explicitly calling PduR\_<User:Up>Transmit in before.

In turn, the SecOC module allocates sufficient buffer capacities to store the Authentic I-PDU, the Secured I-PDU and all intermediate data of the authentication process. The SecOC module copies the Authentic I-PDU into its own buffer and returns (see

The actual creation of the Secured I-PDU is processed during the subsequent call of the scheduled main function. This includes calculating the Authentication Information according to [\[SWS\\_SecOC\\_00031\]](#page-34-2) and adding the Authentication Information (i.e. the Authenticator and the possibly truncated Freshness Value) consecutively to the buffer location directly behind the Authentic I-PDU. Thereafter, SecOC module triggers the transmission of the Secured I-PDU to the destination lower layer module by calling

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

dFor transmission of Authentic I-PDUs using bus interfaces that allow triggered transmission (e.g. FrIf), the SecOC module shall create the Secured I-PDU in the scheduled

In the following, the SecOC module serves as a data provider for the subsequent transmission request from the lower layer module. Thus, the SecOC module holds the complete Secured I-PDU and acts as the upper layer module. The upper layer module does

47 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

dFor transmission of Authentic I-PDUs using bus interfaces that allow triggered transmission (e.g. FrIf), the SecOC module shall calculate the Authenticator in the scheduled main function according to the overall approach specified in

not expect any further call back that request the copying of the Authentic I-PDU to the

dFor transmission of Authentic I-PDUs using bus interfaces that allow triggered transmission (e.g. FrIf), the SecOC module shall indicate the transmission request for the complete Secured I-PDU by triggering PduR\_SecOCTransmit at the PduR. The PduR is responsible to further process the request and to notify the respective lower layer

The destination lower layer module calls PduR\_<User:Lo>TriggerTransmit when it is ready to transmit the Secured I-PDU. PduR forwards this request to the SecOC module and the SecOC module copies the complete Secured I-PDU to the lower layer.

Note: The SecOc module must not forward the trigger transmit call to the upper layer but takes itself the role of the upper layer and copies the complete Secured I-PDU to

dWhen [SecOC\\_TriggerTransmit](#page-79-5) is called by the PduR module, the SecOC module

dWhen [SecOC\\_TriggerTransmit](#page-79-5) is called by the PduR module and the SecOC module is not able to provide a Secured I-PDU to the lower layer (no Secured I-PDU

Finally, when the lower layer confirms the processing of the Secured I-PDU via PduR\_- <User:Lo>TxConfirmation (the result can be positive, if the PDU was successfully sent or negative if a transmission was not possible), the confirmation is forwarded to the SecOC module by calling [SecOC\\_TxConfirmation](#page-78-2). In turn, the SecOC module passes the result of the transmission process of the Authentic I-PDU at the PduR module so that the PduR module could forward the result via <Up>\_TxConfirmation to the upper layer module which was the source of the origi-

During triggered transmission, the update rates of the upper layer modules and the lower layer modules might be different. Thus, the lower layer module might request a new transmission of a Secured I-PDU while the upper layer has not updated the Authentic I-PDU. In this case, the SecOC module supports the repeated transmission

48 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

shall copy the Secured I-PDU to the lower layer destination module.c

available), the SecOC module shall return the call with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

lower layer module.

module.c

<span id="page-47-0"></span>**[SWS\_SecOC\_00067]**

Afterwards it returns.

<span id="page-47-1"></span>**[SWS\_SecOC\_00068]**

<span id="page-47-2"></span>**[SWS\_SecOC\_00150]**

nal I-PDU (see [\[SWS\\_SecOC\\_00063\]](#page-45-3)).

the lower layer.

of the Authentic I-PDU by means of an updated Secure I-PDU. Thus, it has to preserve the Authentic I-PDU until the Secured I-PDU has been sent and its transmission has been confirmed by a means of [SecOC\\_TxConfirmation](#page-78-2). In this case, the SecOC module treats the existing Authentic I-PDU as new and re-authenticates it during the

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

<span id="page-48-0"></span>**7.4.3 Authentication during transport protocol transmission**

from [SecOC\\_IfTransmit](#page-71-5)|[SecOC\\_TpTransmit](#page-72-2).

location directly behind the Authentic I-PDU.

<span id="page-48-2"></span>**[SWS\_SecOC\_00253]**

dFor transmission of Authentic I-PDUs using bus interfaces that allow triggered transmission (e.g. FrIf) and the transmission of the Secured I-PDU was confirmed by [SecOC\\_TxConfirmation](#page-78-2) (successfully sent), the SecOC module shall free the buffer that contain Authentication Information and preserve the buffer that contain the Authentic I-PDU. If the parameter [SecOCReAuthenticateAfterTriggerTransmit](#page-153-3) is set to true, the Authentic I-PDU shall be treated as if it has been set by the upper layer and thus shall undergo a new authentication procedure with the subsequent call of the [SecOC\\_MainFunctionTx](#page-88-1). Otherwise no reauthentication of the Authentic I-PDU is

For transmission of an Authentic I-PDU using transport protocol transmission (e.g. CanTP, FrTp), the PDU Router module triggers the transmit operation of the SecOC module for an Authentic I-PDU.In this case, the SecOC module prepares the creation of a Secured I-PDU on basis of the Authentic I-PDU by allocation internal buffer capacities and by copying the Authentic I-PDU to a local buffer location. Afterwards it returns

The actual creation of the Secured I-PDU is processed during the next following call of the scheduled main function. This includes calculating the Authentication Information according to [\[SWS\\_SecOC\\_00031\]](#page-34-2) and adding the Authentication Information(i.e. the Authenticator and the possibly truncated Freshness Value) consecutively to the buffer

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

[Transmit](#page-72-2) shall trigger the transmit operation for an Authentic I-PDU.c

dIn case [SecOCPduType](#page-156-0) is configured to [SECOC\\_TPPDU](#page-147-0), then function [SecOC\\_Tp-](#page-72-2)

49 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

subsequent call to the [SecOC\\_MainFunctionTx](#page-88-1).

<span id="page-48-1"></span>**[SWS\_SecOC\_00069]**

required.c

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

time when this part of the message will be transmitted next to the bus.c

shall create the Secured I-PDU in the scheduled main function.c

request and to notify the respective lower layer module.c

SecOC buffer by calling PduR\_SecOCTpCopyTxData.c

the case that the TP transmission took a while

dAfter a transmit operation for [SecOCPduType](#page-156-0) of [SECOC\\_TPPDU](#page-147-0) was triggered, the SecOC shall instruct the upper layer to copy the next part of the I-PDU to a local

Note: The call to PduR\_SecOCTpCopyTxData may happen in the context of [SecOC\\_-](#page-72-2)

dFor transmission of Authentic I-PDUs using transport protocol, the SecOC module shall calculate the Authenticator in the scheduled main function according to the overall approach specified in [\[SWS\\_SecOC\\_00031\]](#page-34-2). In case [SecOCPduType](#page-156-0) is configured to [SECOC\\_TPPDU](#page-147-0) the freshness value shall be retrieved as late as possible i.e. just in

Note: The late freshness value retrieval is necessary to have an up-to-date value for

dFor transmission of Authentic I-PDUs using transport protocol, the SecOC module

Thereafter, SecOC module triggers the transmission of the Secured I-PDU to the destination lower layer module by calling PduR\_SecOCTpStartOfReception at the PduR. Thus, it notifies the lower level module about its transmission request for the

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

dFor transmission of Authentic I-PDUs using transport protocol, the SecOC module shall indicate the transmission request for the complete Secured I-PDU by triggering PduR\_SecOCTransmit at the PduR. The PduR is responsible to further process the

In the following, the SecOC module serves as a data provider for the subsequent transmission request from the lower layer module. Thus, the SecOC module holds the complete Secured I-PDU and acts as the upper layer module. The upper layer module does

50 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-49-3"></span>**[SWS\_SecOC\_00254]**

<span id="page-49-0"></span>**[SWS\_SecOC\_00070]**

<span id="page-49-1"></span>**[SWS\_SecOC\_00071]**

Secured I-PDU.

<span id="page-49-2"></span>**[SWS\_SecOC\_00072]**

[TpTransmit](#page-72-2).

not expect any further call back that request the copying of the Authentic I-PDU to the

When the PduR iteratively polls the SecOC module by means of [SecOC\\_CopyTxData](#page-81-2) to effectively transmit the Secured I-PDU to a lower layer module, the SecOC module copies the NPDUs for the Secured I-PDU to the lower layer transport protocol module.

dFor transmission of Authentic I-PDUs using transport protocol, the SecOC module shall copy the NPDUs addressed by [SecOC\\_CopyTxData](#page-81-2) into the buffer of the transport protocol module. After each copy process, it returns from [SecOC\\_CopyTxData](#page-81-2).c

Finally, when the lower layer confirms the processing of the Secured I-PDU via PduR\_- <User:Lo>TxConfirmation (the result can be positive, if the PDU was successfully sent or negative if a transmission was not possible), the result is forwarded to the SecOC module and the SecOC module in turn confirms the processing of the Authentic I-PDU, so that the PduR module could forward the result via <Up>\_TxConfirmation to

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

dFor transmission of Authentic I-PDUs using transport protocol, the SecOC module shall free the buffer that contains the Secured I-PDU only, if [SecOC\\_TpTxConfirma-](#page-79-4)

51 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

dFor transmission of Authentic I-PDUs using transport protocol and when the lower Layer either confirms the transmission of the Secured I-PDU or signals an error during transmission by calling [SecOC\\_TpTxConfirmation](#page-79-4), the SecOC module shall in turn pass the received result of the Authentic I-PDU either by PduR\_SecOCIfTxConfirmation in case [SecOCPduType](#page-156-0) is configured to [SECOC\\_IFPDU](#page-147-1) or by PduR\_Sec-OCTpTxConfirmation in case [SecOCPduType](#page-156-0) is configured to [SECOC\\_TPPDU](#page-147-0).c

lower layer module.

<span id="page-50-0"></span>**[SWS\_SecOC\_00073]**

the upper layer.

<span id="page-50-1"></span>**[SWS\_SecOC\_00074]**

<span id="page-50-2"></span>**[SWS\_SecOC\_00075]**

[tion](#page-79-4) is called for the Secured I-PDU.c

<span id="page-51-0"></span>**7.4.4 Error handling and cancelation of transmission**

related to the Authentic I-PDU, and free all related buffers.c

the corresponding Authentic I-PDU to the upper layer module.c

*Upstream requirements:* [SRS\\_SecOC\\_00021,](#page-20-0) [SRS\\_BSW\\_00385](#page-18-1)

attempts for that Authentic I-PDU has reached its limits.c

dIf the upper layer module requests a cancelation of an ongoing transmission of the Authentic I-PDU by calling [SecOC\\_IfCancelTransmit](#page-73-4)|[SecOC\\_TpCancelTransmit](#page-73-5), the SecOC module shall immediately inform the lower layer transport protocol module to cancel the ongoing transmission of the Secured I-PDU, stop all internal actions

dWhen PduR\_SecOCTransmit returns anything but E\_OK, the SecOC shall retry the failed transmission from the next main function up to [SecOCMaxTransmitRetries](#page-127-0)

dIf the lower layer transport protocol module reports an error during transmission of a Secured I-PDU using the return value E\_NOT\_OK, the SecOC module shall not perform any error handling other than skipping the confirmation of the transmission request for

dIf the CSM module reports a recoverable error (example: E\_BUSY, QUEUE\_FULL) during authentication of an Authentic I-PDU , the SecOC module shall not provide a Secured I-PDU to the lower layer. It shall keep that Authentic I-PDU (if not overwritten by an incoming Authentic I-PDU of the same type) to start the authentication with the next call of the scheduled main function until the number of additional authentication

dIf the number of attempts for an Authentic I-PDU has reached the limit [SecOCAu](#page-152-3)[thenticationBuildAttempts](#page-152-3) that defines the maximum number of freshness values provided by the freshness manager, the SecOC module shall report [SECOC\\_E\\_-](#page-63-7)

52 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Upstream requirements:* [SRS\\_SecOC\\_00021](#page-20-0)

*Upstream requirements:* [SRS\\_SecOC\\_00026](#page-21-2)

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-18-1)

<span id="page-51-4"></span>**[SWS\_SecOC\_00076]**

<span id="page-51-5"></span>**[SWS\_SecOC\_00277]**

<span id="page-51-1"></span>**[SWS\_SecOC\_00077]**

<span id="page-51-2"></span>**[SWS\_SecOC\_00151]**

<span id="page-51-3"></span>**[SWS\_SecOC\_00155]**

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-18-1)

[CRYPTO\\_FAILURE](#page-63-7) to the DET module.c

times.c

dIf the SecOC module is not able to serve any upper layer or lower layer request during transmission of an Authentic I-PDU due to an arbitrary internal error, it shall return this

dIf the upper layer module requests a cancelation of an ongoing reception of the Authentic I-PDU by calling [SecOC\\_TpCancelReceive](#page-74-2), the SecOC module shall immediately inform the lower layer transport protocol module to cancel the ongoing reception of the Secured I-PDU, stop all internal actions related to the Authentic I-PDU, and free

dIf the upper layer transport protocol module reports BUFREQ\_E\_BUSY in a call to PduR\_SecOCTpCopyTxData then SecOC shall retry the call in the next subsequent

dIf the upper layer transport protocol module reports BUFREQ\_E\_NOT\_OK in a call to PduR\_SecOCTpCopyTxData then SecOC shall immediately abort the transmission via calling PduR\_SecOCTpTxConfirmation with E\_NOT\_OK result, shall stop all in-

The term verification describes the process of comparing the Authentication Information contained in a Secured I-PDU with the Authentication Information calculated on basis of the local Data Identifier, the local Freshness Value and the Authentic I-PDU

The process of verifying incoming Secured I-PDUs is described in general terms in Section [7.1.3.](#page-35-0) This section refines the general description with respect to requirements arising from the integration with the PduR module considering different bus interfaces and transport protocols. The overall interaction with the PduR module and the verifica-

53 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

tion of Secured I-PDUs is organized as described in the following scheme:

ternal actions related to the Authentic I-PDU, and shall free all related buffers.c

<span id="page-52-1"></span>**[SWS\_SecOC\_00108]**

request with E\_NOT\_OK.c

<span id="page-52-4"></span>**[SWS\_SecOC\_00217]**

all related buffers.c

<span id="page-52-2"></span>**[SWS\_SecOC\_00260]**

<span id="page-52-3"></span>**[SWS\_SecOC\_00266]**

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-18-1)

*Upstream requirements:* [SRS\\_SecOC\\_00021](#page-20-0)

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-18-1)

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-18-1)

<span id="page-52-0"></span>**7.5 Verification of incoming PDUs**

contained in the Secured I-PDU.

call of its scheduled main function.c

1. For each indication of an incoming Secured I-PDU from a lower layer bus interface or transport protocol module, the SecOC module takes the role of an upper layer communication module and thus serves all lower layer requests that are

3. Thereafter, when the complete Secured I-PDU is available and during the next scheduled call of its main function, the SecOC module verifies the contents of the

4. If the verification fails and the parameter [SecOCIgnoreVerificationResult](#page-126-0)

5. If the verification succeeds or the verification fails and the parameter [SecOCIg](#page-126-0)[noreVerificationResult](#page-126-0) is configured to TRUE, the SecOC module takes the role of a lower layer communication module and calls PduR\_SecOC[If|Tp]

6. The SecOC reports the verification results according to [\[SWS\\_SecOC\\_00048\]](#page-38-0).

Thus, SecOC decouples the interaction between upper layer modules and lower layer modules. The SecOC module manages the interaction with lower layer module until it has copied the complete Secured I-PDU into its own buffer. It does so without affecting the upper layer module. Thereafter, it verifies the contents of the Secured I-PDU and, dependent on the verification results, initiates the transmission of the Authentic I-PDU

dIn case the [SecOCReceptionOverflowStrategy](#page-141-0) is set to [REPLACE](#page-141-1), the SecOC module shall free all buffer related to a Secured I-PDU if the reception of a Secured

dIn case the [SecOCReceptionOverflowStrategy](#page-141-0) is set to [REJECT](#page-141-2) and SecOC is currently busy with the same Secured I-PDU, the SecOC module shall ignore any subsequent call of [SecOC\\_RxIndication](#page-77-5) and return BUFREQ\_E\_NOT\_OK for any sub-

dSecOC shall provide separate buffers for the incoming Secured I-PDU, Cryptographic

54 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

is configured to FALSE, the SecOC module drops the Secured I-PDU.

necessary to receive the complete Secured I-PDU.

Secured I-PDU according to [\[SWS\\_SecOC\\_00040\]](#page-35-4).

RxIndication for the Authentic I-PDU.

*Upstream requirements:* [SRS\\_SecOC\\_00021,](#page-20-0) [SRS\\_SecOC\\_00022](#page-21-1)

*Upstream requirements:* [SRS\\_SecOC\\_00021,](#page-20-0) [SRS\\_SecOC\\_00022](#page-21-1)

I-PDU with the same Pdu Identifier has been initiated.c

sequent call of [SecOC\\_StartOfReception](#page-82-2).c

*Upstream requirements:* [SRS\\_SecOC\\_00026](#page-21-2)

I-PDU and the resulting Authentic I-PDU.c

to the upper layer communication module.

<span id="page-53-0"></span>**[SWS\_SecOC\_00214]**

<span id="page-53-1"></span>**[SWS\_SecOC\_00215]**

<span id="page-53-2"></span>**[SWS\_SecOC\_00204]**

2. The SecOC module copies the Secured I-PDU into its own memory.

Note: Thus, lower layer updates of Secured I-PDUs could be processed without affecting ongoing deliveries of an Authentic I-PDU to the upper layer communication

dIn case the [SecOCReceptionOverflowStrategy](#page-141-0) is set to [QUEUE](#page-141-3) and SecOC is currently busy with the same Secured I-PDU, the SecOC module shall additionally receive the Secured I-PDU and queue them for a subsequent processing after the currently processed Secured I-PDU is finalized. In case the limit which is given by [SecOCReceptionQueueSize](#page-141-4) is reach any further reception shall be rejected.c

dFor each Secured I-PDU having [SecOCRxSecuredPduCollection](#page-148-1) present in the corresponding [SecOCRxSecuredPduLayer](#page-144-2) SecOC shall buffer only the last Authentic I-PDU and Cryptographic I-PDU it has received. If a buffer has already been filled

Note: An Authentic I-PDU and its corresponding Cryptographic I-PDU must be received in direct succession but their order does not matter. This can be realized for example

dSecOC shall construct and the Secured I-PDU immediately after it has received both the respective Authentic I-PDU and Cryptographic I-PDU. If [SecOC\\_VerifyS](#page-75-1)[tatusOverride](#page-75-1) is used, the verification result and I-PDU are handled according to

dIf the subsequent verification of the resulting Secured I-PDU is successful, then

dFor a Secured Rx I-PDU with [SecOCAuthPduHeaderLength](#page-158-1) = 0 or not configured and [SecOCDynamicRuntimeLengthHandling](#page-139-0) set to FALSE, the SecOC module shall extract the Authentic I-PDU by using the configured length of the corresponding

55 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

SecOC shall clear the buffers of both the Authentic and Cryptographic I-PDU.c

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

*Upstream requirements:* [SRS\\_SecOC\\_00021,](#page-20-0) [SRS\\_SecOC\\_00022](#page-21-1)

with a previous I-PDU, the previous I-PDU is overwritten.c

via priority handling dependent on the underlying bus system.

modules.

<span id="page-54-1"></span>**[SWS\_SecOC\_00216]**

<span id="page-54-2"></span>**[SWS\_SecOC\_00205]**

<span id="page-54-3"></span>**[SWS\_SecOC\_00206]**

overrideStatus value.c

<span id="page-54-4"></span>**[SWS\_SecOC\_00207]**

<span id="page-54-0"></span>**[SWS\_SecOC\_00257]**

global PDU.c

*Upstream requirements:* [SRS\\_SecOC\\_00026](#page-21-2)

*Upstream requirements:* [SRS\\_SecOC\\_00026](#page-21-2)

*Upstream requirements:* [SRS\\_SecOC\\_00026](#page-21-2)

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

dFor a Secured Rx I-PDU with [SecOCAuthPduHeaderLength](#page-158-1) = 0 or not configured and [SecOCDynamicRuntimeLengthHandling](#page-139-0) set to TRUE, the SecOC module shall extract the Authentic I-PDU by using the length provided by the lower layer.c

dFor a Secured Rx I-PDU with [SecOCAuthPduHeaderLength](#page-158-1) > 0, the SecOC module shall extract the Authentic I-PDU using the length provided at runtime within the

When a Secured I-PDU is received by means of a lower layer bus interface(e.g. CanIf, FrIf), the PduR module calls [SecOC\\_RxIndication](#page-77-5) to inform the SecOC module for each incoming Secured I-PDU. During the processing of [SecOC\\_RxIndication](#page-77-5), the

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

dDuring reception of a static length (Secured / Authentic / Cryptographic) I-PDU, i.e. [SecOCDynamicRuntimeLengthHandling](#page-139-0) set to FALSE, by means of a lower layer bus interface and when [SecOC\\_RxIndication](#page-77-5) has been called, the SecOC module shall silently discard this I-PDU in case of the received length is smaller than the

Note: Static PDUs will normally be sent with configured length, therefore a mismatch between received length and configured length is seen as an error scenario. Also as static PDUs do not contain header length Information it could lead to errors in case of

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

dDuring reception of an (Secured / Authentic / Cryptographic) I-PDU by means of a lower layer bus interface and when [SecOC\\_RxIndication](#page-77-5) has been called, the SecOC module shall copy the I-PDU into the according buffer according to the minimum of received length and configured length of this I-PDU. The copied length shall

56 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-55-2"></span>**[SWS\_SecOC\_00258]**

<span id="page-55-3"></span>**[SWS\_SecOC\_00259]**

Secured I-PDU Header.c

<span id="page-55-4"></span>**[SWS\_SecOC\_00268]**

configured length.c

<span id="page-55-1"></span>**[SWS\_SecOC\_00078]**

<span id="page-55-0"></span>**7.5.1 Verification during bus interface reception**

a shorter length in combination with padding bytes.

then be used for all further reception processings.c

SecOC module copies the Authentic I-PDU to its own buffer.

Note: Copying only minimum of configured and passed length ensures that buffer cannot be overwritten and that non-expected data (which was maybe added due to padding) is discarded. For reception from TP this restriction is not needed as TP ensures a valid length value passed. For dynamic length PDUs with a shorter length than configured only the length provided will be copied. Also for dynamic length PDUs

Thereafter, the actual verification of anincoming Secured I-PDU is initiated during the next call of the scheduled main function. The SecOC module extracts the Authentic I-PDU, the Authentication Information from the Secured I-PDU. The SecOC module verifies the authenticity and freshness of the Authentic I-PDU according to [\[SWS\\_SecOC\\_00040\]](#page-35-4). If the verification is successful, the SecOC indicates the reception of the Authentic I-PDU by calling PduR\_SecOC[If|Tp]RxIndication for the Authentic I-PDU. If the verification fails, the SecOC drops the PDU and does not call

[TPS\_SYST\_02189] ensures that a reliable length information is available.

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

tion referencing the Authentic I-PDU that is contained in the Secured I-PDU.c

dDuring reception of a Secured I-PDU that is received by means of a lower layer bus interface and if the verification fails and the [SecOCIgnoreVerificationResult](#page-126-0) is configured to TRUE, the SecOC module shall call PduR\_SecOC[If|Tp]RxIndica-

Note: If the verification eventually fails, the SecOC module does not call PduR\_SecOC [If|Tp]RxIndication for the Authentic I-PDU that is contained in the Secured I-

57 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

dDuring reception of a Secured I-PDU that is received by means of a lower layer bus interface and if the verification eventually succeeds, the SecOC module shall call PduR\_- SecOC[If|Tp]RxIndication referencing the Authentic I-PDU that is contained in

dDuring reception of a Secured I-PDU that is received by means of a lower layer bus interface, the SecOC module shall verify the Authenticator according to the overall approach specified in [\[SWS\\_SecOC\\_00040\]](#page-35-4). The verification shall be processed in

PduR\_SecOC[If|Tp]RxIndication.

<span id="page-56-0"></span>**[SWS\_SecOC\_00079]**

<span id="page-56-1"></span>**[SWS\_SecOC\_00080]**

the Secured I-PDU.c

<span id="page-56-2"></span>**[SWS\_SecOC\_00081]**

PDU.

the scheduled main function.c

<span id="page-57-0"></span>**7.5.2 Verification during transport protocol reception**

will start.

<span id="page-57-1"></span>**[SWS\_SecOC\_00082]**

the reception as well.

<span id="page-57-2"></span>**[SWS\_SecOC\_00083]**

module copies the NPDUs to its own buffer.

it returns from [SecOC\\_CopyRxData](#page-80-2).c

scheduled call of its main function.

<span id="page-57-3"></span>**[SWS\_SecOC\_00084]**

When a Secured I-PDU is received by means of a lower layer transport protocol interface (e.g. CanTp, FrTp), the PduR module calls [SecOC\\_StartOfReception](#page-82-2) to notify the SecOC module that the reception process of the respective Secured I-PDU

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

StartOfReception in case [SecOCPduType](#page-156-0) is configured to [SECOC\\_TPPDU](#page-147-0).c

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

dDuring reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when [SecOC\\_StartOfReception](#page-82-2) is called, the SecOC module shall provide buffer capacities to store the complete Secured I-PDU. Further it shall forward the [SecOC\\_StartOfReception](#page-82-2) call by calling PduR\_SecOCTp-

Note: In case the upper layer does not accept the reception, SecOC should not accept

When the lower layer iteratively indicates the reception of the individual NPDUs that constitute the Secured I-PDU (i.e. when [SecOC\\_CopyRxData](#page-80-2) is called), the SecOC

dDuring reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when [SecOC\\_CopyRxData](#page-80-2) is called, the SecOC module shall copy the NPDUs addressed by [SecOC\\_CopyRxData](#page-80-2) into its own buffers. Finally,

Finally, when the lower layer confirms the complete reception of the Secured I-PDU via [SecOC\\_TpRxIndication](#page-77-6) and thus the complete Secured I-PDU is available in the buffer of the SecOC module for further processing, the SecOC module starts the verification of the Authentication Information according to Section [7.1.3](#page-35-0) during its next

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

ule shall returns [SecOC\\_TpRxIndication](#page-77-6) without any further processing.c

dDuring reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when [SecOC\\_TpRxIndication](#page-77-6) is called, the SecOC mod-

58 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

dDuring reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when the verification eventually succeeds, the SecOC module shall call PduR\_SecOCIfRxIndication with references to the Authentic I-PDU contained in the Secured I-PDU in case [SecOCPduType](#page-156-0) is configured to [SECOC\\_IF-](#page-147-1)

In case [SecOCPduType](#page-156-0) is configured to [SECOC\\_TPPDU](#page-147-0) SecOC shall forward in advance all data to the upper layer by first calling PduR\_SecOCTpCopyRxData and afterwards PduR\_SecOCTpRxIndication with references to the Authentic I-PDU con-

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012,](#page-20-1) [SRS\\_SecOC\\_00013](#page-20-2)

I-PDU in case [SecOCPduType](#page-156-0) is configured to [SECOC\\_IFPDU](#page-147-1).

*Upstream requirements:* [SRS\\_SecOC\\_00021,](#page-20-0) [SRS\\_SecOC\\_00022](#page-21-1)

dThe SecOC module shall free all buffer related to a Secured I-PDU either if

dDuring reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when the verification fails and the [SecOCIgnoreVerifi](#page-126-0)[cationResult](#page-126-0) is configured to TRUE, the SecOC module shall call PduR\_SecO-CIfRxIndication with references to the Authentic I-PDU contained in the Secured

In case [SecOCPduType](#page-156-0) is configured to [SECOC\\_TPPDU](#page-147-0) SecOC shall forward in advance all data to the upper layer by first calling PduR\_SecOCTpCopyRxData and afterwards PduR\_SecOCTpRxIndication with references to the Authentic I-PDU con-

dIn case the SecOC frees buffers related to a Secured I-PDU (see [\[SWS\\_SecOC\\_00087\]](#page-58-4)) and [SecOCPduType](#page-156-0) is configured to [SECOC\\_TPPDU](#page-147-0) the SecOC shall cancel the reception in the upper layer (negative PduR\_SecOCT-

59 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

dDuring reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when [SecOC\\_TpRxIndication](#page-77-6) has been called, the SecOC module shall verify the contents of the Secured I-PDU according to the process

<span id="page-58-1"></span>**[SWS\_SecOC\_00085]**

<span id="page-58-2"></span>**[SWS\_SecOC\_00086]**

tained in the Secured I-PDU.c

tained in the Secured I-PDU.c

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-18-1)

<span id="page-58-0"></span>**[SWS\_SecOC\_00213]**

pRxIndication).c

<span id="page-58-4"></span>**[SWS\_SecOC\_00087]**

<span id="page-58-3"></span>**[SWS\_SecOC\_00088]**

[PDU](#page-147-1).

described in [\[SWS\\_SecOC\\_00040\]](#page-35-4).c

1. it has passed the respective authenticated I-PDU to the PduR via PduR\_SecO-

3. the transmission of a Secured I-PDU has been canceled by the upper or lower

dThe SecOC module shall receive the complete Secured I-PDU in its internal memory

dFor a Rx Secured I-PDU with [SecOCSecuredRxPduVerification](#page-145-0)=false, the

dIf the lower layer transport protocol module reports an error by returning something else than E\_OK during reception of a Secured I-PDU using [SecOC\\_TpRxIndication](#page-77-6), the SecOC module shall drop the Secured I-PDU and free all corresponding buffers.c

dIf the CSM module reports an error during verification (verification attempt returns E\_NOT\_OK) of a Secured I-PDU, the SecOC module shall not provide the Authentic I-PDU. It shall keep the Secured I-PDU (if not overwritten by an incoming Secured I-PDU of the same type) and start the verification with the next call of the scheduled

60 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

SecOC module shall extract the Authentic I-PDU without Authentication.c

CIfRxIndication or PduR\_SecOCTpRxIndication,

before starting any copying of the corresponding Authentic I-PDU.c

<span id="page-59-0"></span>**7.5.3 Skipping Authentication for Secured I-PDUs at SecOC**

2. the verification of a Secured I-PDU eventually failed,

layer.

<span id="page-59-5"></span>**[SWS\_SecOC\_00255]**

<span id="page-59-4"></span>**[SWS\_SecOC\_00265]**

<span id="page-59-2"></span>**[SWS\_SecOC\_00089]**

<span id="page-59-3"></span>**[SWS\_SecOC\_00121]**

main function.c

*Upstream requirements:* [SRS\\_SecOC\\_00032](#page-21-5)

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-18-1)

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-18-1)

<span id="page-59-1"></span>**7.5.4 Error handling and discarding of reception**

*Upstream requirements:* [SRS\\_SecOC\\_00022,](#page-21-1) [SRS\\_BSW\\_00385](#page-18-1)

c

dIf SecOC has received both an Authentic I-PDU and a Cryptographic PDU and the verification of the resulting Secured I-PDU fails, both the Authentic and Cryptographic I-PDU shall remain buffered and verification shall be reattempted each time new data

Note: This and the above requirement ensure that even if either an Authentic I-PDU or a Cryptographic I-PDU is lost in transit, SecOC will still function as expected as soon as an Authentic I-PDU and its corresponding Cryptographic I-PDU are received in direct

dIf the SecOC module is not able to serve any upper layer or lower layer request during reception of A Secured I-PDU due to an arbitrary internal error, it shall return this

dFor a Rx Secured I-PDU with [SecOCAuthPduHeaderLength](#page-158-1) > 0 and the length of Authentic I-PDU in the Header is longer than configured length (in case of dynamic length IPdus (containing a dynamical length signal), this value indicates the maximum data length) of the Authentic I-PDU, the SecOC module shall discard the I-PDU. In such case with [SecOC\\_StartOfReception](#page-82-2), BUFREQ\_E\_NOT\_OK shall be returned

dFor a Rx Secured I-PDU with [SecOCAuthPduHeaderLength](#page-158-1) > 0, the SecOC module shall process Secured I-PDU Header, Authentic I-PDU (with the length specified by the Header), Freshness Value and Authenticator of the Rx Secured I-PDU. The rest of

Note: In case of static PDUs (e.g. if [SecOCDynamicRuntimeLengthHandling](#page-139-0) set to FALSE) having no header part for secured I-PDU and originating from a bus which does add padding (CANFD and Flexray), the configured SduLength should be taken to

61 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-60-3"></span>**[SWS\_SecOC\_00208]**

for any of them is received.c

succession.

<span id="page-60-0"></span>**[SWS\_SecOC\_00109]**

request with E\_NOT\_OK.c

<span id="page-60-1"></span>**[SWS\_SecOC\_00263]**

<span id="page-60-2"></span>**[SWS\_SecOC\_00264]**

*Upstream requirements:* [SRS\\_SecOC\\_00026](#page-21-2)

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-18-1)

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-18-1)

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-18-1)

determine Freshness / MAC position.

bytes in the Secured I-PDU shall be discarded.c

Note: [SecOC\\_RxIndication](#page-77-5) has no return value.c

(see [SWS\_COMTYPE\_00012]).

<span id="page-61-2"></span>**[SWS\_SecOC\_00267]**

<span id="page-61-0"></span>**7.6 Gateway functionality**

*Upstream requirements:* [SRS\\_SecOC\\_00010,](#page-19-4) [SRS\\_SecOC\\_00012](#page-20-1)

need to be configured separately. This functionality includes:

Note: "Gatewaying-on-the-fly" is not supported by SecOC

driver instances shall be locatable onto different distinct partitions.

• authentication of outgoing I-PDUs,

• verification of incoming I-PDUs,

lower layer module.

<span id="page-61-1"></span>**7.7 Multicore Distribution**

pable means.

its time base individually.

actions related to the Secured I-PDU, and shall free all related buffers.c

dIf the upper layer transport protocol module reports BUFREQ\_E\_NOT\_OK in a call to PduR\_SecOCTpCopyRxData then SecOC shall immediately abort the reception via calling PduR\_SecOCTpRxIndication with E\_NOT\_OK result, shall stop all internal

The SecOC module supports authentication and verification for I-PDUs that are routed from one source bus to one or more destination busses. This allows for the realization of re-authentication gateways that can be used to realize networks with different security zones or properties. The actions necessary to support the required gateway functionality can be simply derived from the authentication and verification scenarios in Sections [7.4](#page-41-1) and [7.5.](#page-52-0) Each authentication or verification process for a given I-PDU

• re-authentication gateways, i.e. the verification of incoming I-PDUs in combination of their immediate re-authentication, when the I-PDU is routed to another

In order to provide a load distribution amongst different partitions, the different parts of the Crypto-Stack shall be allocated to the different partitions. Hereby it shall be supported that such a partitioning happens on a crypto instance basis, i.e., the crypto

In order to support such a flexible allocation the main threads of execution in the SecOC module (namely the respective MainFunctions) can be split into different MainFunctions (at least one per partition). This way the flow through the crypto stack stays within the scope of a single partition and therefore does not require special multi-partition ca-

The inter-partition communication between SecOC and PduR is managed by PduR.

In order to manage different timing requirements each MainFunction instance defines

62 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

d[SecOCTxPduProcessing](#page-152-4)s shall be processed within the MainFunction, which is ref-

dIf security event reporting has been enabled for the SecOC module ([SecOCEn](#page-125-0)[ableSecurityEventReporting](#page-125-0) = true) the respective security events shall be re-

dThe table [\[SWS\\_SecOC\\_00115\]](#page-62-1) lists the security events which are standardized for

*Name Description ID* SEV\_SECOC\_MAC\_VERIFICATION\_FAILED MAC verification of a received PDU failed. 44 SEV\_SECOC\_FRESHNESS\_NOT\_AVAILABLE Failed to get freshness value from FvM. 45

<span id="page-62-3"></span>**[SWS\_SecOC\_92000] Security event context data definition: SEV\_SECOC\_MAC\_**

63 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

erenced via [SecOCTxPduMainFunctionRef](#page-155-2) (see [\[ECUC\\_SecOC\\_00111\]](#page-155-3)).c

<span id="page-62-5"></span>**[SWS\_SecOC\_00276]**

<span id="page-62-0"></span>**7.8 Security Events**

<span id="page-62-2"></span>**[SWS\_SecOC\_00273]**

<span id="page-62-4"></span>**[SWS\_SecOC\_00274]**

d

c

d

*Upstream requirements:* [SRS\\_BSW\\_00432](#page-18-3)

*Upstream requirements:* [RS\\_Ids\\_00810](#page-17-3)

*Upstream requirements:* [SRS\\_BSW\\_00432](#page-18-3)

*Status:* DRAFT

**VERIFICATION\_FAILED**

*ID* 44

*Context Data Version* 1

DataId uint16

*Status:* DRAFT

*Upstream requirements:* [RS\\_Ids\\_00810](#page-17-3)

*SEV Name SEV\_SECOC\_MAC\_VERIFICATION\_FAILED*

*Context Data Data Type Allowed Values*

*Description* MAC verification of a received PDU failed.

*Upstream requirements:* [RS\\_Ids\\_00810](#page-17-3)

ported to the IdsM via the interfaces defined in [\[4\]](#page-13-6).c

the SecOC together with their trigger conditions.c

<span id="page-62-1"></span>**[SWS\_SecOC\_00115] Security events for SecOc**

Section "Error Handling" of the document [\[4\]](#page-13-6) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-63-3"></span>**[SWS\_SecOC\_00101] Definiton of development errors in module SecOC** *Upstream requirements:* [SRS\\_BSW\\_00337,](#page-17-4) [SRS\\_BSW\\_00385,](#page-18-1) [SRS\\_BSW\\_00386](#page-18-4)

<span id="page-63-4"></span>**[SWS\_SecOC\_00114] Definiton of runtime errors in module SecOC** *Upstream requirements:* [SRS\\_BSW\\_00337,](#page-17-4) [SRS\\_BSW\\_00385,](#page-18-1) [SRS\\_BSW\\_00386](#page-18-4)

*Type of error Related error code Error value*

64 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-63-7"></span><span id="page-63-6"></span><span id="page-63-5"></span>SECOC\_E\_FRESHNESS\_FAILURE 0x08

*Type of error Related error code Error value* An API service was called with a NULL pointer SECOC\_E\_PARAM\_POINTER 0x01 API service used without module initialization SECOC\_E\_UNINIT 0x02 Invalid I-PDU identifier SECOC\_E\_INVALID\_PDU\_SDU\_ID 0x03 Crypto service failed SECOC\_E\_CRYPTO\_FAILURE 0x04 initialization of SecOC failed SECOC\_E\_INIT\_FAILED 0x07

c

d

c

d

c

Manager

<span id="page-63-0"></span>**7.9 Error Classification**

the respective subsections below.

<span id="page-63-1"></span>**7.9.1 Development Errors**

<span id="page-63-2"></span>**7.9.2 Runtime Errors**

NO freshness value available from the Freshness

BSW modules.

<span id="page-64-0"></span>**7.9.3 Production Errors**

There are no production errors.

<span id="page-64-2"></span>**7.10 Security Profiles**

<span id="page-64-4"></span>**[SWS\_SecOC\_00311]**

configured offset.c

<span id="page-64-5"></span>**[SWS\_SecOC\_00312]**

<span id="page-64-6"></span>**[SWS\_SecOC\_00313]**

NOT\_OK shall be returned.c

<span id="page-64-7"></span>**[SWS\_SecOC\_00314]**

carded.c

<span id="page-64-1"></span>**7.9.4 Extended Production Errors**

<span id="page-64-3"></span>**7.10.1 Secured area within a Pdu**

*Upstream requirements:* [SRS\\_SecOC\\_00003](#page-19-3)

*Upstream requirements:* [SRS\\_SecOC\\_00003](#page-19-3)

*Upstream requirements:* [SRS\\_SecOC\\_00003](#page-19-3)

*Upstream requirements:* [SRS\\_SecOC\\_00003](#page-19-3)

dIf the parameter [SecOCSecuredTxPduOffset](#page-164-1) or [SecOCSecuredRxPduOffset](#page-165-0) is available, the applied Security Profile shall only consider the bytes starting with the

dIf the parameter [SecOCSecuredTxPduLength](#page-164-2) or [SecOCSecuredRxPduLength](#page-165-1) is

dIf the sum of configured value of [SecOCSecuredTxPduLength](#page-164-2) and [SecOCSe](#page-164-1)[curedTxPduOffset](#page-164-1) is longer than the [PduInfoPtr](#page-71-6)->SduLength provided to [SecOC\\_IfTransmit](#page-71-5) or [SecOC\\_TpTransmit](#page-72-2), this Pdu shall be discarded and E\_-

dIf the sum of configured value of [SecOCSecuredRxPduLength](#page-165-1) and [SecOCSecure](#page-165-0)[dRxPduOffset](#page-165-0) are longer than the received Pdu length itself, this Pdu shall be dis-

65 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

available, the applied Security Profile shall only consider the configured length.c

There are no extended production errors.

The specification of the module Secure Onboard Communication allows different configurations for which cryptographic algorithms and modes to use for the MAC calculation and how the truncation of the MAC and freshness value (if applicable) shall be done. The security profiles provide a consistent set of values for a subset of configuration parameters that are relevant for the configuration of Secure Onboard Communi-

dEach Security Profile shall provide the configuration values for the authentication algorithm (parameter [algorithmFamily](#page-193-1), [algorithmMode](#page-193-2) and [algorithmSec](#page-193-3)[ondaryFamily](#page-193-3) in [CryptoServicePrimitive](#page-193-4)), length of freshness Value, if applicable (parameter [SecOCFreshnessValueLength](#page-153-4)), length of truncated Freshness Value (parameter [SecOCFreshnessValueTruncLength](#page-153-0)), length of truncated MAC

dA security profile shall be defined by the following mandatory parameters in the Sys-

dUsing the CMAC algorithm based on AES-128 according to NIST SP 800-38B to calculate the MAC, use the eight least significant bit of the freshness value as truncated freshness value and use the 24 most significant bits of the MAC as truncated MAC.c

66 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

(parameter [SecOCAuthInfoTruncLength](#page-152-1)), and a description of the profile.c

<span id="page-65-0"></span>**7.10.2 Overview of security profiles**

*Upstream requirements:* [SRS\\_SecOC\\_00003](#page-19-3)

*Upstream requirements:* [SRS\\_SecOC\\_00003](#page-19-3)

+ [algorithmSecondaryFamily](#page-193-3) :String [0..1]

+ [freshnessValueLength](#page-194-0) :PositiveInteger

*Upstream requirements:* [SRS\\_SecOC\\_00003](#page-19-3)

+ [freshnessValueTxLength](#page-194-1) :PositiveIntegerc

<span id="page-65-1"></span>**7.10.3 SecOC Profile 1 (or 24Bit-CMAC-8Bit-FV)**

+ [authInfoTxLength](#page-193-5) :PositiveInteger

+ [algorithmFamily](#page-193-1):String [0..1]

+ [algorithmMode](#page-193-2) :String [0..1]

cation.

<span id="page-65-2"></span>**[SWS\_SecOC\_00190]**

<span id="page-65-3"></span>**[SWS\_SecOC\_00191]**

<span id="page-65-4"></span>**[SWS\_SecOC\_00192]**

tem Template:

CRYPTO\_ALGOMODE\_CMAC

Not Specified

8 bits

24 bits

dUsing the CMAC algorithm based on AES-128 according to NIST SP 800-38B to calculate the MAC, don't use any freshness value at all and use the 24 most significant

The profile shall only be used if no synchronized freshness value is established. There

0

dThis profile depicts one configuration and usage of the JasPar counter base FV with

67 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

0 bits

24 bits

CRYPTO\_ALGOMODE\_CMAC

CRYPTO\_ALGOFAM\_NOT\_SET

CRYPTO\_ALGOFAM\_NOT\_SET

Parameter Configuration value The algorithm for the MAC (parameter [algorithmFamily](#page-193-1)) CRYPTO\_ALGOFAM\_AES

<span id="page-66-0"></span>**7.10.4 SecOC Profile 2 (or 24Bit-CMAC-No-FV)**

Parameter Configuration value The algorithm for the MAC (parameter [algorithmFamily](#page-193-1)) CRYPTO\_ALGOFAM\_AES

*Upstream requirements:* [SRS\\_SecOC\\_00003](#page-19-3)

bits of the MAC as truncated MAC.

is no restriction to a special bus.c

The algorithm mode for the MAC (parameter

Length of Freshness Value (parameter [SecOCFreshnessValueLength](#page-153-4))SecOC

length of truncated MAC (parameter [SecOCAuthInfoTruncLength](#page-152-1))

<span id="page-66-3"></span>**[SWS\_SecOC\_00194]**

Additional algorithm family configuration (parameter [algorithmSecondaryFamily](#page-193-3), not used in this profile)

length of truncated Freshness Value (parameter [SecOCFreshnessValueTruncLength](#page-153-0)

<span id="page-66-1"></span>**7.10.5 SecOC Profile 3 (or JASPAR)**

*Upstream requirements:* [SRS\\_SecOC\\_00003](#page-19-3)

Master-Slave Synchronization method.

[algorithmMode](#page-193-2))

The algorithm mode for the MAC (parameter

Length of Freshness Value (parameter [SecOCFreshnessValueLength](#page-153-4))

length of truncated MAC (parameter [SecOCAuthInfoTruncLength](#page-152-1))

<span id="page-66-2"></span>**[SWS\_SecOC\_00193]**

Additional algorithm family configuration (parameter [algorithmSecondaryFamily](#page-193-3), not used in this profile)

length of truncated Freshness Value (parameter [SecOCFreshnessValueTruncLength](#page-153-0)

[algorithmMode](#page-193-2))

It uses the CMAC algorithm based on AES-128 according to NIST SP 800-38B Appendix-A to calculate the MAC. Use the 4 least significant bits of the freshness value as truncated freshness value and use the 28 most significant bits of the MAC as

Freshness Value provided to SecOC shall be constructed as described in the

64 bits

4 bits

28 bits

68 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

CRYPTO\_ALGOMODE\_CMAC

CRYPTO\_ALGOFAM\_NOT\_SET

[\[UC\\_SecOC\\_00202\]](#page-170-1). The profile shall be used for CAN.c

Parameter Configuration value The algorithm for the MAC (parameter [algorithmFamily](#page-193-1)) CRYPTO\_ALGOFAM\_AES

truncated MAC.

[algorithmMode](#page-193-2))

The algorithm mode for the MAC (parameter

Length of Freshness Value (parameter [SecOCFreshnessValueLength](#page-153-4))

length of truncated MAC (parameter [SecOCAuthInfoTruncLength](#page-152-1))

Additional algorithm family configuration (parameter [algorithmSecondaryFamily](#page-193-3), not used in this profile)

length of truncated Freshness Value (parameter [SecOCFreshnessValueTruncLength](#page-153-0)

<span id="page-68-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-17-5)

*Module Header File Imported Type*

In this chapter all types included from the following files are listed.

<span id="page-68-4"></span>**[SWS\_SecOC\_00103] Definition of imported datatypes of module SecOC**

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

Std\_Types.h Std\_VersionInfoType

<span id="page-68-5"></span>**[SWS\_SecOC\_00104] Definition of datatype SecOC\_ConfigType**

*Comment* The content of the configuration data structure is implementation

<span id="page-68-6"></span>specific.

5

69 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Upstream requirements:* [SRS\\_SecOC\\_00001,](#page-18-5) [SRS\\_SecOC\\_00003](#page-19-3)

implementation specific *Type* –

*Description* Configuration data structure of SecOC module

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

Csm Rte\_Csm\_Type.h Crypto\_OperationModeType

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-68-1"></span>**8.1 Imported types**

<span id="page-68-2"></span>**8.2 Type definitions**

<span id="page-68-3"></span>**8.2.1 SecOC\_ConfigType**

*Name* SecOC\_ConfigType

*Kind* Structure

d

c

d

*Elements*

Comtype

4

<span id="page-69-4"></span>**[SWS\_SecOC\_00162] Definition of datatype SecOC\_StateType**

<span id="page-69-3"></span>**[SWS\_SecOC\_00106] Definition of API function SecOC\_Init**

<span id="page-69-5"></span>[const SecOC\\_ConfigType\\*](#page-68-6) config

*Parameters (in)* config Pointer to a selected configuration structure

*Range* SECOC\_UNINIT – SecOC module is not initialized

SECOC\_INIT – SecOC module is initialized

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-17-2) [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_BSW\\_00358,](#page-17-7) [SRS\\_BSW\\_-](#page-17-8) [00359,](#page-17-8) [SRS\\_BSW\\_00414,](#page-18-6) [SRS\\_SecOC\\_00006](#page-19-0)

5

70 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Available via* SecOC.h

<span id="page-69-0"></span>**8.2.2 SecOC\_StateType**

*Upstream requirements:* [SRS\\_SecOC\\_00005](#page-19-2)

*Description* States of the SecOC module

*Name* SecOC\_StateType *Kind* Enumeration

<span id="page-69-1"></span>**8.3 Function definitions**

*Service Name* SecOC\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void SecOC\_Init (

)

<span id="page-69-2"></span>**8.3.1 SecOC\_Init**

*Available via* SecOC.h

c

d

c

d

4

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_BSW\\_00359,](#page-17-8) [SRS\\_SecOC\\_00006,](#page-19-0) [SRS\\_-](#page-20-3)

*Description* This service stops the secure onboard communication. All buffered I-PDU are removed and

dWithin [SecOC\\_DeInit](#page-70-3) the module shall clear all internal global variables and the

71 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

have to be obtained again, if needed, after SecOC\_Init has been called. By a call to SecOC\_De

Init the AUTOSAR SecOC module is put into a not initialized state (SecOC\_UNINIT).

configurations, in which SecOC is assigned to more than one partition (i.e. SecOC\_Main Functions are mapped to partitions), SecOC may provide one init function per partition. The decision on whether a single SecOC\_Init() function or one per partition is provided is implementation-specific. In case a given implementation provides one SecOC\_Init() function per partition, it is up to the implementation to devise a naming pattern that prevents name clashes among the different SecOC\_Init() functions (e.g., by adding a suffix containing short

*Description* Initializes the the SecOC module. Successful initialization leads to state SecOC\_INIT. In

name the EcucPartition.

<span id="page-70-2"></span>**[SWS\_SecOC\_00161] Definition of API function SecOC\_DeInit**

[SecOC\\_00020](#page-20-3)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_SecOC\\_00006](#page-19-0)

*Available via* SecOC.h

<span id="page-70-0"></span>**8.3.2 SecOC\_DeInit**

*Service Name* SecOC\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x05

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SecOC.h

buffers of the SecOC I-PDUs.c

<span id="page-70-1"></span>**[SWS\_SecOC\_00157]**

*Syntax* void SecOC\_DeInit (

<span id="page-70-3"></span>void )

c

d

c

<span id="page-71-0"></span>**8.3.3 SecOC\_GetVersionInfo**

*Service Name* SecOC\_GetVersionInfo

*Service ID [hex]* 0x02

*Return value* None

*Available via* SecOC.h

<span id="page-71-1"></span>**8.3.4 SecOC\_IfTransmit**

*Service Name* SecOC\_IfTransmit

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void SecOC\_GetVersionInfo (

*Description* Returns the version information of this module.

[00449](#page-18-9)

*Syntax* Std\_ReturnType SecOC\_IfTransmit (

)

<span id="page-71-5"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

)

d

c

d

<span id="page-71-2"></span>**[SWS\_SecOC\_00107] Definition of API function SecOC\_GetVersionInfo**

<span id="page-71-4"></span>Std\_VersionInfoType\* versioninfo

<span id="page-71-3"></span>**[SWS\_SecOC\_00112] Definition of API function SecOC\_IfTransmit**

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

5

72 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_BSW\\_00359,](#page-17-8) [SRS\\_BSW\\_00407,](#page-18-7) [SRS\\_BSW\\_-](#page-17-9) [00369,](#page-17-9) [SRS\\_BSW\\_00003,](#page-17-10) [SRS\\_BSW\\_00402](#page-18-8)

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_BSW\\_00357,](#page-17-11) [SRS\\_BSW\\_00369,](#page-17-9) [SRS\\_BSW\\_-](#page-18-9)

<span id="page-71-6"></span>PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

4

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_BSW\\_00357,](#page-17-11) [SRS\\_BSW\\_00369,](#page-17-9) [SRS\\_BSW\\_-](#page-18-9)

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

<span id="page-72-1"></span>**[SWS\_SecOC\_91008] Definition of API function SecOC\_TpTransmit**

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

73 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Description* Requests transmission of a PDU.

For detailed description, see Section [7.4.](#page-41-1)

[00449](#page-18-9)

*Syntax* Std\_ReturnType SecOC\_TpTransmit (

<span id="page-72-2"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

*Available via* SecOC.h

<span id="page-72-0"></span>**8.3.5 SecOC\_TpTransmit**

*Service Name* SecOC\_TpTransmit

*Service ID [hex]* 0x53

*Parameters (inout)* None *Parameters (out)* None

*Available via* SecOC.h

*Sync/Async* Synchronous

)

*Description* Requests transmission of a PDU.

For detailed description, see Section [7.4.](#page-41-1)

c

d

c

E\_NOT\_OK: Cancellation was rejected by the destination module.

<span id="page-73-0"></span>**8.3.6 SecOC\_IfCancelTransmit**

*Service Name* SecOC\_IfCancelTransmit

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Available via* SecOC.h

<span id="page-73-1"></span>**8.3.7 SecOC\_TpCancelTransmit**

*Service Name* SecOC\_TpCancelTransmit

*Service ID [hex]* 0x54

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

)

*Sync/Async* Synchronous

)

module.

d

c

d

<span id="page-73-2"></span>**[SWS\_SecOC\_00113] Definition of API function SecOC\_IfCancelTransmit**

<span id="page-73-4"></span>[SecOC\\_00012](#page-20-1)

*Syntax* Std\_ReturnType SecOC\_IfCancelTransmit ( PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_BSW\\_00357,](#page-17-11) [SRS\\_BSW\\_00449,](#page-18-9) [SRS\\_-](#page-20-1)

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

<span id="page-73-3"></span>**[SWS\_SecOC\_91009] Definition of API function SecOC\_TpCancelTransmit**

<span id="page-73-5"></span>[SecOC\\_00012](#page-20-1)

*Syntax* Std\_ReturnType SecOC\_TpCancelTransmit ( PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_BSW\\_00357,](#page-17-11) [SRS\\_BSW\\_00449,](#page-18-9) [SRS\\_-](#page-20-1)

5

74 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

E\_NOT\_OK: Cancellation was rejected by the destination module.

E\_NOT\_OK: Cancellation was rejected by the destination module.

4 *Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

<span id="page-74-1"></span>**[SWS\_SecOC\_91010] Definition of API function SecOC\_TpCancelReceive**

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00012](#page-20-1)

*Syntax* Std\_ReturnType SecOC\_TpCancelReceive ( PduIdType RxPduId

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

75 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Description* Requests cancellation of an ongoing reception of a PDU in a lower layer transport protocol

module.

*Available via* SecOC.h

<span id="page-74-0"></span>**8.3.8 SecOC\_TpCancelReceive**

*Service Name* SecOC\_TpCancelReceive

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Available via* SecOC.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-74-2"></span>)

module.

c

d

c

<span id="page-75-0"></span>**8.3.9 SecOC\_VerifyStatusOverride**

*Service Name* SecOC\_VerifyStatusOverride

)

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Available via* SecOC.h

c

*Parameters (in)*

*Sync/Async* Synchronous

d

[SecOC\\_00017](#page-20-4)

*Syntax* Std\_ReturnType SecOC\_VerifyStatusOverride ( uint16 ValueID,

numberOfMessagesTo

*Return value* Std\_ReturnType E\_OK: request successful

ForcedPassOverride is set to TRUE.

Override

<span id="page-75-2"></span>**[SWS\_SecOC\_00122] Definition of API function SecOC\_VerifyStatusOverride** *Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_BSW\\_00357,](#page-17-11) [SRS\\_BSW\\_00449,](#page-18-9) [SRS\\_-](#page-20-4)

<span id="page-75-1"></span>[SecOC\\_OverrideStatusType](#page-104-2) overrideStatus,

*Reentrancy* Non Reentrant for the same FreshnessValueID. Reentrant for different FreshnessValueIDs

ValueID If SecOCOverrideStatusWithDataId is configured to FALSE,

ValueID is the ID of the Freshness Value used to control the verification behaviour of all assigned Secured I-PDUs according to the overrideStatus. If SecOCOverrideStatusWithDataId is configured to TRUE, ValueID is the DataID of a Secured I-PDU

that shall be controlled by the overrideStatus.

passed on, and for how long the override is active.

Number of sequential verification to override when using a specific counter for authentication verification. This is only considered when OverrideStatus is equal to SECOC\_

OVERRIDE\_DROP\_UNTIL\_LIMIT, SECOC\_OVERRIDE\_SKIP\_ UNTIL\_LIMIT or SECOC\_OVERRIDE\_PASS\_UNTIL\_LIMIT.

overrideStatus Defines whether verification is executed and whether the I-PDU is

E\_NOT\_OK: request failed

with or without performing the verification of authenticator or independent of the authenticator verification result, and to force a specific result for SecOC\_VerificationResultType allowing additional fault handling in the application. Option SECOC\_OVERRIDE\_PASS\_UNTIL\_ NOTICE, SECOC\_OVERRIDE\_SKIP\_UNTIL\_LIMIT, SECOC\_OVERRIDE\_PASS\_UNTIL\_ LIMIT or SECOC\_OVERRIDE\_SKIP\_UNTIL\_NOTICE are available only if SecOCEnable

*Description* This service provides the ability to force specific behaviour of SecOc: accept or drop an I-PDU

76 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

uint8 numberOfMessagesToOverride

<span id="page-76-0"></span>**8.3.10 SecOC\_SendDefaultAuthenticationInformation**

*Service Name* SecOC\_SendDefaultAuthenticationInformation

sendDefault

AuthenticationInformation

*Return value* Std\_ReturnType E\_OK: request successful

the transmission request.

*Upstream requirements:* [SRS\\_SecOC\\_00021](#page-20-0)

)

**tionInformation**

*Parameters (in)*

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* SecOC.h

c

*Sync/Async* Synchronous

d

<span id="page-76-1"></span>**[SWS\_SecOC\_91013] Definition of API function SecOC\_SendDefaultAuthentica-**

boolean sendDefaultAuthenticationInformation

*Reentrancy* Non Reentrant for the same FreshnessValueID. Reentrant for different FreshnessValueIDs

*Description* The service provides the ability to enable the sending of un-authenticated PDU to lower layer.

77 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

FreshnessValueID ID of the Freshness Value for which sending SecOCDefault

for given FreshnessValueID

E\_NOT\_OK: request failed

(example: in case authentication build counter has reached the configuration value Sec OCAuthenticationBuildAttempts or the query of the freshness function returns E\_NOT\_OK or the calculation of the authenticator has returned a non-recoverable error such as returning E\_ NOT\_OK or KEY\_FAILURE). This service is optional (the service is available only if Sec OCDefaultAuthenticationInformationPattern is configured). If the service is not available or the service is available but the service was called with sendDefaultAuthenticationInformation as FALSE for a given FreshnessValueID , SecOC module shall remove the Authentic I-PDU from its internal buffer and cancel the transmission request in case the building of authentication Information failed. If the service is available and the service was called with sendDefault AuthenticationInformation as TRUE for a given FreshnessValueID , SecOc will use Sec OCDefaultAuthenticationInformationPattern as authentication Information and will not cancel

<span id="page-76-2"></span>AuthenticationInformationPattern should be enabled.

FALSE - sending SecOCDefaultAuthenticationInformationPattern shall be disabled for given FreshnessValueID TRUE - sending SecOCDefaultAuthenticationInformationPattern shall be enabled

*Syntax* Std\_ReturnType SecOC\_SendDefaultAuthenticationInformation (

uint16 FreshnessValueID,

<span id="page-77-0"></span>**8.4 Callback notifications**

*Service Name* SecOC\_RxIndication

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SecOC.h

<span id="page-77-2"></span>**8.4.2 SecOC\_TpRxIndication**

*Service Name* SecOC\_TpRxIndication

*Service ID [hex]* 0x45

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void SecOC\_TpRxIndication (

)

*Sync/Async* Synchronous

*Syntax* void SecOC\_RxIndication (

)

<span id="page-77-5"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

[SecOC\\_00012](#page-20-1)

<span id="page-77-6"></span>PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

<span id="page-77-4"></span>**[SWS\_SecOC\_00125] Definition of callback function SecOC\_TpRxIndication** *Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_BSW\\_00359,](#page-17-8) [SRS\\_BSW\\_00449,](#page-18-9) [SRS\\_-](#page-20-1)

5

78 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-77-3"></span>**[SWS\_SecOC\_00124] Definition of callback function SecOC\_RxIndication** *Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_BSW\\_00359,](#page-17-8) [SRS\\_SecOC\\_00012](#page-20-1)

<span id="page-77-1"></span>**8.4.1 SecOC\_RxIndication**

d

c

d

4

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

<span id="page-78-1"></span>**[SWS\_SecOC\_00126] Definition of callback function SecOC\_TxConfirmation**

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_BSW\\_00359,](#page-17-8) [SRS\\_SecOC\\_00012](#page-20-1)

transmission was successful or not.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SecOC.h

<span id="page-78-0"></span>**8.4.3 SecOC\_TxConfirmation**

*Service Name* SecOC\_TxConfirmation

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SecOC.h

*Sync/Async* Synchronous

*Syntax* void SecOC\_TxConfirmation (

)

<span id="page-78-2"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

c

d

c

PDU failed.

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

79 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-79-3"></span>**[SWS\_SecOC\_00152] Definition of callback function SecOC\_TpTxConfirmation** *Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_BSW\\_00359,](#page-17-8) [SRS\\_BSW\\_00449,](#page-18-9) [SRS\\_-](#page-20-1)

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates

<span id="page-79-2"></span>**[SWS\_SecOC\_00127] Definition of callback function SecOC\_TriggerTransmit** *Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_BSW\\_00357,](#page-17-11) [SRS\\_BSW\\_00449,](#page-18-9) [SRS\\_-](#page-20-1)

whether the transmission was successful or not.

<span id="page-79-0"></span>**8.4.4 SecOC\_TpTxConfirmation**

*Service Name* SecOC\_TpTxConfirmation

)

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SecOC.h

<span id="page-79-1"></span>**8.4.5 SecOC\_TriggerTransmit**

*Service Name* SecOC\_TriggerTransmit

*Service ID [hex]* 0x41

*Sync/Async* Synchronous

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void SecOC\_TpTxConfirmation (

d

c

d

[SecOC\\_00012](#page-20-1)

<span id="page-79-4"></span>PduIdType id,

<span id="page-79-5"></span>[SecOC\\_00012](#page-20-1)

*Syntax* Std\_ReturnType SecOC\_TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

5

80 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

4 *Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

<span id="page-80-1"></span>**[SWS\_SecOC\_00128] Definition of callback function SecOC\_CopyRxData** *Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_BSW\\_00357,](#page-17-11) [SRS\\_SecOC\\_00012](#page-20-1)

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

*Parameters (out)* None

*Available via* SecOC.h

<span id="page-80-0"></span>**8.4.6 SecOC\_CopyRxData**

*Service Name* SecOC\_CopyRxData

*Service ID [hex]* 0x44

*Parameters (inout)* None

*Available via* SecOC.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* BufReq\_ReturnType SecOC\_CopyRxData ( PduIdType id,

> <span id="page-80-2"></span>const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Parameters (in)* id Identification of the received I-PDU.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

81 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

c

d

c

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

info Provides the source buffer (SduDataPtr) and the number of bytes

layer. Each call to this function provides the next part of the I-PDU data. The size of the

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

<span id="page-81-1"></span>**[SWS\_SecOC\_00129] Definition of callback function SecOC\_CopyTxData** *Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_BSW\\_00357,](#page-17-11) [SRS\\_SecOC\\_00012](#page-20-1)

id Identification of the transmitted I-PDU.

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

to determine the size of the following CFs.

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

5

82 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

retransmit data after transmission problems.

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

<span id="page-81-0"></span>**8.4.7 SecOC\_CopyTxData**

*Service Name* SecOC\_CopyTxData

*Service ID [hex]* 0x43

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* BufReq\_ReturnType SecOC\_CopyTxData ( PduIdType id,

> <span id="page-81-2"></span>const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

d

4 *Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

<span id="page-82-1"></span>**[SWS\_SecOC\_00130] Definition of callback function SecOC\_StartOfReception**

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-6) [SRS\\_BSW\\_00357,](#page-17-11) [SRS\\_SecOC\\_00012](#page-20-1)

id Identification of the I-PDU.

<span id="page-82-3"></span>TpSduLength Total length of the N-SDU to be received.

protocol module.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

83 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

info Pointer to a PduInfoType structure containing the payload data

shall be indicated by bufferSizePtr.

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF).

aborted. bufferSizePtr remains unchanged.

(without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

will be used to compute the Block Size (BS) in the transport

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

*Syntax* BufReq\_ReturnType SecOC\_StartOfReception ( PduIdType id,

> <span id="page-82-2"></span>const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

the position indicated by availableDataPtr.

*Available via* SecOC.h

<span id="page-82-0"></span>**8.4.8 SecOC\_StartOfReception**

*Service Name* SecOC\_StartOfReception

)

*Service ID [hex]* 0x46

*Parameters (inout)* None

*Available via* SecOC.h

c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

c

d

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

<span id="page-83-3"></span>**[SWS\_SecOC\_00181]**

<span id="page-83-4"></span>**[SWS\_SecOC\_00012]**

<span id="page-83-0"></span>**8.4.9 CSM callback interfaces**

<span id="page-83-1"></span>**8.5 Callout Definitions**

<span id="page-83-2"></span>**8.5.1 SecOC\_GetRxFreshness**

d

*Upstream requirements:* [SRS\\_SecOC\\_00003](#page-19-3)

*Service Name* SecOC\_GetRxFreshness

)

*Service ID [hex]* 0x4f

*Syntax* Std\_ReturnType SecOC\_GetRxFreshness (

*Upstream requirements:* [SRS\\_BSW\\_00385,](#page-18-1) [SRS\\_SecOC\\_00012](#page-20-1)

*Upstream requirements:* [SRS\\_BSW\\_00457,](#page-18-10) [SRS\\_SecOC\\_00003](#page-19-3)

get notification about the result of the asynchronous job.c

The content of most callouts is hand-written code.

dIn case [SecOC\\_StartOfReception](#page-82-2) is called with [TpSduLength](#page-82-3) equal to 0, the SecOC module shall return BUFREQ\_E\_NOT\_OK and no further action shall be taken.c

dIf the SecOC module uses the Csm module asynchronously to calculate or verify the authenticator, SecOC shall provide adequate callback functions for every CsmJob to

Note: CSM jobs can run synchronously or asynchronously, which depends on its configuration. For asynchronous jobs a callback is needed to get notified when the operation is finished. This callback is not defined in this document. They are vendor specific and shall be configured accordingly in the CSM as documented in [SWS\_Csm\_00971].

Callouts are pieces of code that have to be added to the SecOC during ECU integration.

<span id="page-83-5"></span>**[SWS\_SecOC\_91007] Definition of API function SecOC\_GetRxFreshness**

<span id="page-83-6"></span>uint16 SecOCFreshnessValueID,

uint16 SecOCAuthVerifyAttempts, uint8\* SecOCFreshnessValue, uint32\* SecOCFreshnessValueLength

const uint8\* SecOCTruncatedFreshnessValue, uint32 SecOCTruncatedFreshnessValueLength,

5

84 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

Holds the truncated freshness value that was contained in the

Holds the number of authentication verify attempts of this PDU since the last reception. The value is 0 for the first attempt and incremented on every unsuccessful verification attempt.

E\_NOT\_OK: request failed, a freshness value cannot be provided due to general issues for freshness or this FreshnessValueId. E\_BUSY: The freshness information can temporarily not be

Holds the truncated freshness value that was contained in the

Holds the length in bits of the truncated freshness value.

Holds the length in bits of the freshness value.

4

*Parameters (out)* SecOCFreshnessValue Holds the freshness value to be used for the calculation of the

authenticator.

provided.

<span id="page-84-1"></span>**[SWS\_SecOC\_91006] Definition of API function SecOC\_GetRxFreshnessAuth**

const uint8\* SecOCTruncatedFreshnessValue, uint32 SecOCTruncatedFreshnessValueLength, const uint8\* SecOCAuthDataFreshnessValue, uint16 SecOCAuthDataFreshnessValueLength,

Secured I-PDU.

5

85 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

SecOCFreshnessValueID Holds the identifier of the freshness value.

Secured I-PDU.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* SecOCFreshnessValue

*Available via* SecOC.h

c

**Data**

d

Length

<span id="page-84-0"></span>**8.5.2 SecOC\_GetRxFreshnessAuthData**

*Upstream requirements:* [SRS\\_SecOC\\_00003](#page-19-3)

*Service Name* SecOC\_GetRxFreshnessAuthData

)

SecOCTruncated FreshnessValue

*Service ID [hex]* 0x4e

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType SecOC\_GetRxFreshnessAuthData (

<span id="page-84-2"></span>uint16 SecOCFreshnessValueID,

uint16 SecOCAuthVerifyAttempts, uint8\* SecOCFreshnessValue, uint32\* SecOCFreshnessValueLength

*Parameters (in)* SecOCFreshnessValueID Holds the identifier of the freshness value.

*Parameters (in)*

SecOCTruncated FreshnessValue

SecOCTruncated FreshnessValueLength

SecOCAuthVerify Attempts

*Return value* Std\_ReturnType E\_OK: request successful

*Description* This interface is used by the SecOC to obtain the current freshness value.

Holds the length in bits of the truncated freshness value.

PDU. The parameter is optional (see description)

Holds the length in bits of the freshness value.

Holds the length of the provided freshness in bits.

E\_NOT\_OK: request failed, a freshness value cannot be provided due to general issues for freshness or this FreshnessValueId. E\_BUSY: The freshness information can temporarily not be

The parameter holds a part of the received, not yet authenticated

This is the length value in bits that holds the freshness from the authentic PDU. The parameter is optional (see description).

Holds the number of authentication verify attempts of this PDU since the last reception. The value is 0 for the first attempt and incremented on every unsuccessful verification attempt.

E\_NOT\_OK: request failed, a freshness value cannot be provided due to general issues for freshness or this FreshnessValueId. E\_BUSY: The freshness information can temporarily not be

4

*Parameters (out)* SecOCFreshnessValue Holds the freshness value to be used for the calculation of the

authenticator.

provided.

SecOCTruncated FreshnessValueLength

SecOCAuthData FreshnessValue

SecOCAuthData FreshnessValueLength

SecOCAuthVerify Attempts

*Return value* Std\_ReturnType E\_OK: request successful

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00006](#page-19-0)

*Syntax* Std\_ReturnType SecOC\_GetTxFreshness (

*Description* This interface is used by the SecOC to obtain the current freshness value.

<span id="page-85-1"></span>**[SWS\_SecOC\_91004] Definition of API function SecOC\_GetTxFreshness**

<span id="page-85-2"></span>uint16 SecOCFreshnessValueID, uint8\* SecOCFreshnessValue, uint32\* SecOCFreshnessValueLength

*Parameters (in)* SecOCFreshnessValueID Holds the identifier of the freshness value.

provided. 5

86 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Parameters (out)* SecOCFreshnessValue Holds the current freshness value

*Return value* Std\_ReturnType E\_OK: request successful

*Parameters (inout)* SecOCFreshnessValue

*Available via* SecOC.h

<span id="page-85-0"></span>**8.5.3 SecOC\_GetTxFreshness**

*Service Name* SecOC\_GetTxFreshness

*Service ID [hex]* 0x52

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* SecOCFreshnessValue

Length

)

c

d

Length

Provides the truncated freshness length configured for this freshness. The function may adapt the value if needed or can leave it unchanged if the configured length and provided length is

Holds the truncated freshness to be included into the Secured

E\_NOT\_OK: request failed, a freshness value cannot be provided due to general issues for freshness or this FreshnessValueId. E\_BUSY: The freshness information can temporarily not be

4 *Description* This API returns the freshness value from the Most Significant Bits in the first byte in the array

<span id="page-86-1"></span>**[SWS\_SecOC\_91003] Definition of API function SecOC\_GetTxFreshnessTrunc**

(SecOCFreshnessValue), in big endian format.

*Available via* SecOC.h

<span id="page-86-0"></span>**8.5.4 SecOC\_GetTxFreshnessTruncData**

*Service Name* SecOC\_GetTxFreshnessTruncData

)

Length

*Service ID [hex]* 0x51

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* SecOC.h

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00006](#page-19-0)

*Syntax* Std\_ReturnType SecOC\_GetTxFreshnessTruncData (

<span id="page-86-2"></span>uint16 SecOCFreshnessValueID, uint8\* SecOCFreshnessValue, uint32\* SecOCFreshnessValueLength, uint8\* SecOCTruncatedFreshnessValue, uint32\* SecOCTruncatedFreshnessValueLength

*Parameters (in)* SecOCFreshnessValueID Holds the identifier of the freshness value.

*Parameters (out)* SecOCFreshnessValue Holds the current freshness value.

*Parameters (inout)* Holds the length of the provided freshness in bits.

the same.

provided.

87 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

function provides also the truncated freshness transmitted in the secured I-PDU.

*Description* This interface is used by the SecOC to obtain the current freshness value. The interface

I-PDU. The parameter is optional.

SecOCFreshnessValue

SecOCTruncated FreshnessValueLength

SecOCTruncated FreshnessValue

*Return value* Std\_ReturnType E\_OK: request successful

c

**Data**

d

c

<span id="page-87-0"></span>**8.5.5 SecOC\_SPduTxConfirmation**

*Service Name* SecOC\_SPduTxConfirmation

)

*Service ID [hex]* 0x4d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SecOC.h

<span id="page-87-1"></span>**8.6 Scheduled functions**

<span id="page-87-2"></span>**8.6.1 SecOC\_MainFunctionRx**

*Service Name* SecOC\_MainFunctionRx

*Service ID [hex]* 0x06

*Available via* SchM\_SecOC.h

*Syntax* void SecOC\_MainFunctionRx ( void )

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void SecOC\_SPduTxConfirmation (

transmission.

*Upstream requirements:* [SRS\\_BSW\\_00373,](#page-17-12) [SRS\\_BSW\\_00425](#page-18-11)

d

c

d

c

<span id="page-87-5"></span>**[SWS\_SecOC\_91005] Definition of API function SecOC\_SPduTxConfirmation**

*Description* This interface is used by the SecOC to indicate that the Secured I-PDU has been initiated for

<span id="page-87-4"></span>**[SWS\_SecOC\_00171] Definition of scheduled function SecOC\_MainFunctionRx**

*Description* This function performs the processing of the SecOC module's authentication and verification

88 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

the SecOCMainFunctionRx configuration container in the ECU configuration.

<span id="page-87-3"></span>processing for the Rx path. Per configured SecOCMainFunctionRx instance one SecOC\_Main FunctionRx\_<shortName> shall be implemented. Hereby <shortName> is the short name of

*Upstream requirements:* [SRS\\_SecOC\\_00002,](#page-18-0) [SRS\\_SecOC\\_00003](#page-19-3)

<span id="page-87-6"></span>uint16 SecOCFreshnessValueID

*Parameters (in)* SecOCFreshnessValueID Holds the identifier of the freshness value.

dIf the SecOC module was not previously initialized with a call to [SecOC\\_Init](#page-69-5), then a

dThe cycle time of the [SecOC\\_MainFunctionRx](#page-87-3) is configured by the parameter [Sec-](#page-132-0)

dIf [SecOC\\_MainFunctionRx](#page-87-3) is scheduled, the SecOC shall firstly check if there are new Secured I-PDUs to be verified. If yes the SecOC module shall process the verification of each of the IPDUs identified as new subsequently in the very same main

dFor each newly successfully verified Secured I-PDU, the SecOC module shall immediately pass the Authentic I-PDU to the upper layer communication module by calling

<span id="page-88-2"></span>**[SWS\_SecOC\_00176] Definition of scheduled function SecOC\_MainFunctionTx**

*Description* This function performs the processing of the SecOC module's authentication and verification

89 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

the SecOCMainFunctionTx configuration container in the ECU configuration.

<span id="page-88-1"></span>processing for the Tx path. Per configured SecOCMainFunctionTx instance one SecOC\_Main FunctionTx\_<shortName> shall be implemented. Hereby <shortName> is the short name of

PduR\_SecOC[If|Tp]RxIndication for the Authentic I-PDU.c

*Upstream requirements:* [SRS\\_BSW\\_00373,](#page-17-12) [SRS\\_BSW\\_00425](#page-18-11)

<span id="page-88-3"></span>**[SWS\_SecOC\_00172]**

<span id="page-88-4"></span>**[SWS\_SecOC\_00173]**

<span id="page-88-5"></span>**[SWS\_SecOC\_00174]**

<span id="page-88-6"></span>**[SWS\_SecOC\_00175]**

function call.c

d

c

[OCMainFunctionPeriodRx](#page-132-0).c

*Upstream requirements:* [SRS\\_SecOC\\_00005](#page-19-2)

*Upstream requirements:* [SRS\\_SecOC\\_00025](#page-21-6)

*Upstream requirements:* [SRS\\_SecOC\\_00025](#page-21-6)

*Upstream requirements:* [SRS\\_SecOC\\_00025](#page-21-6)

<span id="page-88-0"></span>**8.6.2 SecOC\_MainFunctionTx**

*Service Name* SecOC\_MainFunctionTx

*Service ID [hex]* 0x03

*Available via* SchM\_SecOC.h

*Syntax* void SecOC\_MainFunctionTx ( void )

call to [SecOC\\_MainFunctionRx](#page-87-3) shall simply return.c

dIf the SecOC module was not previously initialized with a call to [SecOC\\_Init](#page-69-5), then a

dThe cycle time of the [SecOC\\_MainFunctionTx](#page-88-1) is configured by the parameter [Sec-](#page-133-1)

dIf [SecOC\\_MainFunctionTx](#page-88-1) is scheduled, the SecOC shall firstly check if there are new Authentic I-PDUs to be authenticated. If yes the SecOC module shall process the authentication of each of the IPDUs identified as new subsequently in the very same

dFor each newly authenticated Authentic I-PDU, the SecOC module shall immediately trigger the transmission of the Secured I-PDU at the lower layer module by calling the

Note: This section defines all interfaces, which are required to fulfill the core function-

90 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

In this chapter all interfaces required from other modules are listed.

<span id="page-89-2"></span>**[SWS\_SecOC\_00177]**

<span id="page-89-3"></span>**[SWS\_SecOC\_00178]**

<span id="page-89-4"></span>**[SWS\_SecOC\_00179]**

main function call.c

PduR.c

<span id="page-89-5"></span>**[SWS\_SecOC\_00180]**

[OCMainFunctionPeriodTx](#page-133-1).c

*Upstream requirements:* [SRS\\_SecOC\\_00005](#page-19-2)

*Upstream requirements:* [SRS\\_SecOC\\_00025](#page-21-6)

*Upstream requirements:* [SRS\\_SecOC\\_00025](#page-21-6)

*Upstream requirements:* [SRS\\_SecOC\\_00025](#page-21-6)

<span id="page-89-0"></span>**8.7 Expected interfaces**

<span id="page-89-1"></span>**8.7.1 Mandatory interfaces**

ality of the module.

call to [SecOC\\_MainFunctionTx](#page-88-1) shall simply return.c

been configured then this callout shall be called.

a PDU in a lower layer communication module.

confirms the transmission of a PDU, or the failure to

and stores the MAC in the memory location pointed

calculation and stores the signature in the memory

to by the MAC pointer.

generated with the given data.

generated with the given data.

security events to the IdsM. **Tags:** atp.Status=obsolete

location pointed by the result pointer.

communication interface module.

transmit a PDU.

<span id="page-90-1"></span>**[SWS\_SecOC\_00137] Definition of mandatory interfaces required by module Sec**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

PduR\_SecOCIfRxIndication PduR\_SecOC.h Indication of a received PDU from a lower layer

PduR\_SecOCIfTxConfirmation PduR\_SecOC.h The lower layer communication interface module

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-90-2"></span>**[SWS\_SecOC\_00138] Definition of optional interfaces requested by module Sec**

Csm\_MacGenerate Csm.h Uses the given data to perform a MAC generation

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature

Csm\_SignatureVerify Csm.h Verifies the given signature by checking if it was

5

91 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

Det\_ReportError Det.h Service to report development errors. IdsM\_SetSecurityEvent (obsolete) IdsM.h This API is the application interface to report

PduR\_SecOCTransmit PduR\_SecOC.h Requests transmission of a PDU.

PduR\_SecOCCancelTransmit PduR\_SecOC.h Requests cancellation of an ongoing transmission of

**OC**

d

c

**OC**

d

<span id="page-90-0"></span>**8.7.2 Optional interfaces**

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-17-13)

*API Function Header File Description*

of the module.

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-17-13)

*API Function Header File Description*

security events with context data to the IdsM.

PDU in a lower layer transport protocol module.

an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by

API, the result indicates whether the transmission

N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

transmitted on its network, the result indicates whether the transmission was successful or not.

an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

IdsM.h This API is the application interface to report

availableDataPtr.

was successful or not.

Length equal to 0.

**Tags:** atp.Status=obsolete

4

PduR\_SecOCCancelReceive PduR\_SecOC.h Requests cancellation of an ongoing reception of a

PduR\_SecOCTpCopyRxData PduR\_SecOC.h This function is called to provide the received data of

PduR\_SecOCTpCopyTxData PduR\_SecOC.h This function is called to acquire the transmit data of

PduR\_SecOCTpRxIndication PduR\_SecOC.h Called after an I-PDU has been received via the TP

PduR\_SecOCTpStartOfReception PduR\_SecOC.h This function is called at the start of receiving an

PduR\_SecOCTpTxConfirmation PduR\_SecOC.h This function is called after the I-PDU has been

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

If configured by [SecOCVerificationStatusCallout](#page-129-1) (see [\[ECUC\\_SecOC\\_00004\]](#page-129-2)), the SecOC module shall invoke a callout function to notify other modules on the verification status of the most recently received Secured

92 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*API Function Header File Description*

IdsM\_SetSecurityEventWithContext

Data (obsolete)

c

I-PDU.

<span id="page-91-0"></span>**8.7.3 Configurable interfaces**

are not fixed because they are configurable.

<span id="page-91-1"></span>**8.7.3.1 SecOC\_VerificationStatusCallout**

<span id="page-92-0"></span>**[SWS\_SecOC\_00119] Definition of configurable interface SecOC\_VerificationSta-**

[SecOC\\_VerificationStatusType](#page-103-2) verificationStatus

<span id="page-92-1"></span>specific Freshness Value and Data ID

*Reentrancy* Non Reentrant for the same FreshnessValueID. Reentrant for different FreshnessValueIDs *Parameters (in)* verificationStatus Data structure to bundle the status of a verification attempt for a

*Description* Service is used to propagate the status of each verification attempt from the SecOC module to other modules. This service can be configured such that: • Only: "False" Verification Status is propagated to modules

Note: The argument freshnessValueID allows for unambiguously identifying the Secured I-PDU that was subject of the verification attempt. Since each Secured I-PDU has at least one but possibly two related Freshness Value IDs (i.e. a Secured I-PDU may have a Secondary Freshness Value ID), [SecOC\\_VerificationStatusCall](#page-92-1)[out](#page-92-1) is able to indicate for which of the freshness values the verification attempt has

Note: Any module that is configured to be notified by the means of [SecOC\\_Verifi](#page-92-1)[cationStatusCallout](#page-92-1) has to implement a target function that is conforming to the above signature. The name of the target function listed above are not fixed. The name could be configured by means of the parameter [SecOCVerificationStatusCall-](#page-129-1)

93 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

• None: No Verification Status is propagated

• Both: "True" and "False" Verification Status are propagated to modules

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-17-8) [SRS\\_SecOC\\_00017](#page-20-4)

*Syntax* void SecOC\_VerificationStatusCallout (

*Service Name* SecOC\_VerificationStatusCallout

)

*Service ID [hex]* 0x50

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Available via* SecOC\_Externals.h

**tusCallout**

d

c

[out](#page-129-1).

been carried out.

the verification status and on which DataId and FreshnessValueId

<span id="page-93-0"></span>**8.7.3.2 SecOC\_VerifyStatus**

*Service Name* SecOC\_VerifyStatus

*Service ID [hex]* 0x55

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Available via* SecOC\_Externals.h

<span id="page-93-1"></span>**8.8 Service Interfaces**

*Syntax* void SecOC\_VerifyStatus (

)

d

c

vices/<MA>.

<span id="page-93-2"></span>**8.8.1 Overview**

and the SecOC module.

<span id="page-93-3"></span>**[SWS\_SecOC\_91014] Definition of API function SecOC\_VerifyStatus**

<span id="page-93-4"></span>[SecOC\\_VerificationStatusType](#page-103-2) verificationStatus

the verification was performed.

*Reentrancy* Non Reentrant for the same FreshnessValueID. Reentrant for different FreshnessValueIDs *Parameters (in)* verificationStatus The verificationStatus is a structure that provides details about

*Description* This service provides the ability to inform the application about the result of the verification

attempt of a received PDU by the SecOC module.

This chapter defines the AUTOSAR Interfaces of the SecOC Service (<MA>).

The definitions in this section are interpreted to be in ARPackage AUTOSAR/Ser-

This chapter is an addition to the specification of the SecOC module. Whereas the other parts of the specification define the behavior and the C-interfaces of the corresponding basic software module, this chapter formally specifies the corresponding AUTOSAR service in terms of the SWC template. The interfaces described here will be visible on the VFB and are used to generate the Rte between application software

94 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00029](#page-21-0)

<span id="page-94-3"></span>**[SWS\_SecOC\_00141] Definition of SenderReceiverInterface VerificationStatus**

*Comment* This service realizes a notification service that is used to propagate the status of each

• Only "False" Verification Status is propagated to the application layer

• No Verification Status is propagated to the application layer

Note: The [VerificationStatus](#page-94-2) is used to propagate the status of each verification attempt from the SecOC module to an arbitrary number of application software components. It can be used to continuously monitor the number of failed verification attempts and would allow setting up a security management system/intrusion detection system that is able to detect an attack flood and react with adequate dynamic countermea-

dSecOC shall define a provide port for the [VerificationStatus](#page-94-2) interface and call the generated Rte function as configured by the parameter [SecOCVerification-](#page-142-1)[StatusPropagationMode](#page-142-1). The sender/receiver interface shall be defined as stan-

95 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Type* [SecOC\\_VerificationStatusType](#page-103-2)

<span id="page-94-2"></span>authentication attempt from the SecOC module to the application layer. This service can be

• Both "True" and "False" Verification Status are propagated to the application layer

<span id="page-94-0"></span>**8.8.2 Sender-Receiver-Interfaces**

<span id="page-94-1"></span>**8.8.2.1 Verification Status Service**

*Name* VerificationStatus

*IsService* true *Variation* –

<span id="page-94-4"></span>**[SWS\_SecOC\_00148]**

dard interface.c

*Upstream requirements:* [SRS\\_SecOC\\_00022](#page-21-1)

*Data Elements*

d

c

sures.

*Upstream requirements:* [SRS\\_SecOC\\_00022](#page-21-1)

configured such that:

verificationStatus

*Variation* –

<span id="page-95-0"></span>**8.8.3 Client-Server-Interfaces**

**tion**

d

<span id="page-95-1"></span>**8.8.3.1 Verification Status Configuration Service**

*Comment* Verify Status Configuration Service of SecOC

*Possible Errors* 0 E\_OK Operation successful

additional fault handling in the application.

*Type* [SecOC\\_OverrideStatusType](#page-104-2)

*Upstream requirements:* [SRS\\_SecOC\\_00017](#page-20-4)

*Name* VerifyStatusConfiguration

*Operation* VerifyStatusOverride

*Mapped to API* [SecOC\\_VerifyStatusOverride](#page-75-1)

ValueId

*Type* uint16 *Direction* IN

*Variation* – overrideStatus

*Direction* IN

*Variation* –

*Variation* –

*Type* uint8 *Direction* IN

numberOfMessagesToOverride

*IsService* true *Variation* –

*Variation* –

*Parameters*

<span id="page-95-2"></span>**[SWS\_SecOC\_00142] Definition of ClientServerInterface VerifyStatusConfigura-**

<span id="page-95-5"></span><span id="page-95-4"></span><span id="page-95-3"></span>1 E\_NOT\_OK Operation failed

*Comment* This service provides the ability to force specific behaviour of SecOc: accept or drop an I-PDU

with or without performing the verification of authenticator or independent of the authenticator verification result, and to force a specific result for SecOC\_VerificationResultType allowing

Option SECOC\_OVERRIDE\_PASS\_UNTIL\_NOTICE, SECOC\_OVERRIDE\_SKIP\_UNTIL\_ LIMIT, SECOC\_OVERRIDE\_PASS\_UNTIL\_LIMIT or SECOC\_OVERRIDE\_SKIP\_UNTIL\_ NOTICE are available only if SecOCEnableForcedPassOverride is set to TRUE.

*Comment* Identifier of the Value ID where override shall be applied to. If configuration

*Comment* Defines whether verification is executed and whether the I-PDU is passed on,

*Comment* Number of sequential VerifyStatus to override when using a specific counter

for authentication verification. This is only considered when OverrideStatus is equal to SECOC\_OVERRIDE\_DROP\_UNTIL\_LIMIT, SECOC\_OVERRIDE\_ SKIP\_UNTIL\_LIMIT or SECOC\_OVERRIDE\_PASS\_UNTIL\_LIMIT.

and for how long the override is active.

5

96 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

option SecOCOverrideStatusWithDataId is set to TRUE, this value shall provide the DataID of the secured I-PDU. If SecOCOverrideStatusWithDataId is set to FALSE, this parameter shall provide the freshness value ID.

4

<span id="page-96-1"></span>**[SWS\_SecOC\_91002] Definition of ClientServerInterface FreshnessManagement**

<span id="page-96-4"></span><span id="page-96-2"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Comment* This interface is used by the SecOC to obtain the current freshness value. This operation provides also a part of the Authentic-PDU data if configured.

*Variation* ({ecuc(SecOC/SecOCRxPduProcessing/SecOCUseAuthDataFreshness)} == FALSE)

*Comment* Identifier of the freshness

*Type* [SecOC\\_FreshnessArrayType](#page-102-10)

<span id="page-96-6"></span><span id="page-96-3"></span>2 E\_BUSY Operation temporary failed, a freshness cannot be

*Comment* The truncated freshness value from the received Secured-IPDU

*Comment* Length in bits of the truncated freshness value

5

97 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-96-5"></span>provided at the moment.

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00021,](#page-20-0) [SRS\\_SecOC\\_00022](#page-21-1)

*Possible Errors* [E\\_OK](#page-95-3)

<span id="page-96-0"></span>**8.8.3.2 FreshnessManagement**

*Name* FreshnessManagement

*Operation* GetRxFreshness

*Mapped to API* [SecOC\\_GetRxFreshness](#page-83-6)

freshnessValueId *Type* uint16 *Direction* IN

*Variation* – truncatedFreshnessValue

*Direction* IN

*Variation* –

*Variation* – authVerifyAttempts *Type* uint16

*Direction* IN

*Type* uint32 *Direction* IN

truncatedFreshnessValueLength

*IsService* true *Variation* –

*Possible Errors*

*Parameters*

*Comment* Freshness Management for SecOC

c

d

[E\\_NOT\\_OK](#page-95-4)

4

*Type* [SecOC\\_FreshnessArrayType](#page-102-10)

*Comment* The freshness value for this PDU

*Comment* The freshness value length in bits.

*Comment* This interface is used by the SecOC to obtain the current freshness value. This operation provides also a part of the Authentic-PDU data if configured.

*Variation* ({ecuc(SecOC/SecOCRxPduProcessing/SecOCUseAuthDataFreshness)} == TRUE)

*Comment* Identifier of the freshness

*Type* [SecOC\\_FreshnessArrayType](#page-102-10)

*Type* [SecOC\\_FreshnessArrayType](#page-102-10)

*Comment* The selected part of the authentic data.

*Comment* The length in bits of the authentic data part.

5

98 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Comment* The truncated freshness value from the received Secured-IPDU

*Comment* Length in bits of the truncated freshness value

*Variation* – freshnessValue

*Direction* OUT

*Variation* – freshnessValueLength *Type* uint32 *Direction* INOUT

*Variation* –

freshnessValueId *Type* uint16 *Direction* IN

*Variation* – truncatedFreshnessValue

*Direction* IN

*Variation* –

*Variation* –

*Direction* IN

*Variation* –

*Variation* –

authVerifyAttempts

*Type* uint16 *Direction* IN

*Type* uint32 *Direction* IN

truncatedFreshnessValueLength

authenticDataFreshnessValue

authenticDataFreshnessValueLength

<span id="page-97-0"></span>[E\\_NOT\\_OK](#page-96-5) [E\\_BUSY](#page-96-6)

*Operation* GetRxFreshnessAuthData

*Mapped to API* [SecOC\\_GetRxFreshnessAuthData](#page-84-2)

*Possible Errors* [E\\_OK](#page-96-4)

*Parameters*

*Comment* The number of authentication verify attempts for the current PDU

4

*Type* [SecOC\\_FreshnessArrayType](#page-102-10)

*Comment* The freshness value for this PDU

*Comment* The freshness value length in bits.

<span id="page-98-1"></span>OCFreshnessValue), in big endian format.

*Comment* Identifier of the freshness

*Type* [SecOC\\_FreshnessArrayType](#page-102-10)

*Comment* Length in bits of the freshness value

*Comment* This operation is used by the SecOC to obtain the freshness that corresponds to the freshness

<span id="page-98-0"></span>5

99 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

ValueId. The operation provides the freshness and also the truncated freshness that shall be

*Comment* Returns the freshness value from the Most Significant Bits in the first byte in the array (Sec

*Variation* ({ecuc(SecOC/SecOCTxPduProcessing/SecOCProvideTxTruncatedFreshnessValue)} ==

*Comment* The number of authentication verify attempts for this PDU

*Type* uint16 *Direction* IN

*Variation* – freshnessValue

*Direction* OUT

*Variation* – freshnessValueLength *Type* uint32 *Direction* INOUT

*Variation* –

[E\\_NOT\\_OK](#page-96-5) [E\\_BUSY](#page-96-6)

*Possible Errors* [E\\_OK](#page-96-4)

*Possible Errors* [E\\_OK](#page-96-4)

*Parameters*

*Operation* GetTxFreshness

*Mapped to API* [SecOC\\_GetTxFreshness](#page-85-2)

FALSE)

freshnessValueId *Type* uint16 *Direction* IN

*Variation* – freshnessValue

*Direction* OUT

*Variation* – freshnessValueLength *Type* uint32 *Direction* INOUT

*Variation* –

[E\\_NOT\\_OK](#page-96-5) [E\\_BUSY](#page-96-6)

*Operation* GetTxFreshnessTruncData

*Mapped to API* [SecOC\\_GetTxFreshnessTruncData](#page-86-2)

*Comment* Freshness value

placed into the Secured-IPDU.

4 *Variation* ({ecuc(SecOC/SecOCTxPduProcessing/SecOCProvideTxTruncatedFreshnessValue)} ==

TRUE)

*Parameters*

freshnessValueId *Type* uint16 *Direction* IN

*Variation* – freshnessValue

*Direction* OUT

*Variation* – freshnessValueLength *Type* uint32 *Direction* INOUT

*Variation* – truncatedFreshnessValue

*Direction* OUT

*Type* uint32 *Direction* INOUT

truncatedFreshnessValueLength

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-96-5) [E\\_BUSY](#page-96-6)

<span id="page-99-0"></span>transmission.

freshnessValueId *Type* uint16 *Direction* IN

*Variation* –

*Comment* Identifier of the freshness

*Possible Errors* [E\\_OK](#page-96-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-96-4)

*Parameters*

c

*Operation* SPduTxConfirmation

*Mapped to API* [SecOC\\_SPduTxConfirmation](#page-87-6)

*Comment* Freshness value

*Comment* Identifier of the freshness

*Type* [SecOC\\_FreshnessArrayType](#page-102-10)

*Comment* Length in bits of the freshness value

*Comment* The length in bits for the truncated freshness.

*Comment* This operation is used by the SecOC to indicate that the Secured I-PDU has been initiated for

100 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Comment* The truncated freshness value that has to be placed into the Secured-IPDU

*Type* [SecOC\\_FreshnessArrayType](#page-102-10)

<span id="page-100-0"></span>**8.8.3.3 Sending Default Authentication Information configuration service**

*Variation* ({ecuc(SecOC/SecOCGeneral/SecOCDefaultAuthenticationInformationPattern.value !=

<span id="page-100-3"></span>1 E\_NOT\_OK Operation failed

*Comment* The service provides the ability to enable the sending of un-authenticated PDU to lower layer.

(example: in case authentication build counter has reached the configuration value Sec OCAuthenticationBuildAttempts or the query of the freshness function returns E\_NOT\_OK or the calculation of the authenticator has returned a non-recoverable error such as returning E\_

This service is optional (the service is available only if SecOCDefaultAuthenticationInformation

If the service is available and the service was called with sendDefaultAuthenticationInformation

as TRUE for a given FreshnessValueID, SecOc will use SecOCDefaultAuthentication InformationPattern as authentication Information and will not cancel the transmission request.

*Comment* ID of the Freshness Value for which sending SecOCDefaultAuthentication

*Comment* FALSE - sending SecOCDefaultAuthenticationInformationPattern shall be

TRUE - sending SecOCDefaultAuthenticationInformationPattern shall be

InformationPattern should be enabled.

disabled for given FreshnessValueID

enabled for given FreshnessValueID

101 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

If the service is not available or the service is available but the service was called with send DefaultAuthenticationInformation as FALSE for a given FreshnessValueID, SecOC module shall remove the Authentic I-PDU from its internal buffer and cancel the transmission request in case

**tionInformation**

*Parameters*

c

*Possible Errors* [E\\_OK](#page-100-2)

*IsService* true

d

*Upstream requirements:* [SRS\\_SecOC\\_00021](#page-20-0)

*Name* SendDefaultAuthenticationInformation

<span id="page-100-4"></span><span id="page-100-2"></span>NULL)})

*Operation* SendDefaultAuthenticationInformation

*Comment* Sending Default Authentication Information configuration service.

*Possible Errors* 0 E\_OK Operation successful

NOT\_OK or KEY\_FAILURE).

the building of authentication Information failed.

*Variation* ({ecuc(SecOC/SecOCRxPduProcessing/SecOCUseAuthDataFreshness)} == FALSE)

Pattern is configured).

*Mapped to API* [SecOC\\_SendDefaultAuthenticationInformation](#page-76-2)

FreshnessValueID *Type* uint16 *Direction* IN

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-100-3)

*Type* boolean *Direction* IN

sendDefaultAuthenticationInformation

<span id="page-100-1"></span>**[SWS\_SecOC\_00002] Definition of ClientServerInterface SendDefaultAuthentica-**

<span id="page-101-0"></span>**8.8.3.4 Verification Status Provision Service**

*Name* VerificationStatusIndication

*IsService* true *Variation* –

*Variation* –

*Possible Errors* [E\\_OK](#page-101-3)

dynamic countermeasures.

*Parameters*

c

*Operation* VerifyStatus

*Mapped to API* [SecOC\\_VerifyStatus](#page-93-4)

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00029](#page-21-0)

configured such that:

verificationStatus

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-101-4)

*Possible Errors* 0 E\_OK Operation successful

**cation**

d

<span id="page-101-2"></span>**[SWS\_SecOC\_91016] Definition of ClientServerInterface VerificationStatusIndi-**

• Only "False" Verification Status is propagated to the application layer

• No Verification Status is propagated to the application layer

<span id="page-101-4"></span><span id="page-101-3"></span>1 E\_NOT\_OK Operation failed

*Comment* This service provides the ability to inform the application about the result of the verification

Note: The [VerificationStatusIndication](#page-101-1) service is used to propagate the status of a verification attempt for a secured PDU from the SecOC module to an application software component. It can be used to continuously monitor the number of failed verification attempts and would allow setting up a security management system/intrusion detection system that is able to detect an attack flood and react with adequate

102 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

attempt of a received PDU by the SecOC module.

*Type* [SecOC\\_VerificationStatusType](#page-103-2)

performed.

<span id="page-101-1"></span>authentication attempt from the SecOC module to an SW-C through RTE. This service can be

*Comment* The verificationStatus is a structure that provides details about the verification status and on which DataId and FreshnessValueId the verification was

• Both "True" and "False" Verification Status are propagated to the application layer

*Comment* This service realizes a notification service that is used to propagate the status of an

<span id="page-102-3"></span>**[SWS\_SecOC\_91012] Definition of ImplementationDataType SecOC\_Freshness**

<span id="page-102-4"></span>**[SWS\_SecOC\_00149] Definition of ImplementationDataType SecOC\_Verification**

5

103 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-102-9"></span><span id="page-102-5"></span>0x00 Verification successful

<span id="page-102-8"></span>0x01 Verification not successful

<span id="page-102-7"></span>0x02 Verification not successful

<span id="page-102-6"></span>0x03 Verification not successful

value.

0x04 Verification has been skipped and

because of wrong freshness

the data has been provided to upper layer "as is". (only possible when SecOC\_VerifyStatus Override is used)

because of wrong build authentication codes

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00021,](#page-20-0) [SRS\\_SecOC\\_00022](#page-21-1)

<span id="page-102-0"></span>**8.8.4 Implementation Data Types**

**ArrayType**

*Description* – *Variation* –

d

c

d

*Range*

**ResultType**

*Kind* Type *Derived from* uint8

<span id="page-102-1"></span>**8.8.4.1 SecOC\_FreshnessArrayType**

<span id="page-102-10"></span>*Name* SecOC\_FreshnessArrayType

<span id="page-102-2"></span>**8.8.4.2 SecOC\_VerificationResultType**

*Upstream requirements:* [SRS\\_SecOC\\_00022](#page-21-1)

*Name* SecOC\_VerificationResultType

SECOC\_

SECOC\_

SECOC\_

SECOC\_NO\_ VERIFICATION

VERIFICATIONSUCCESS

VERIFICATIONFAILURE

FRESHNESSFAILURE

SECOC\_AUTHENTICA-TIONBUILDFAILURE

*Available via* Rte\_SecOC\_Type.h

*Kind* Array *Element type* uint8

*Size* SECOC\_MAX\_FRESHNESS\_SIZE Elements

0x05 Verification failed, but the I-PDU

4

<span id="page-103-1"></span>**[SWS\_SecOC\_00160] Definition of ImplementationDataType SecOC\_Verification**

<span id="page-103-2"></span>Status

*Type* [SecOC\\_VerificationResultType](#page-102-5)

this PDU.

*Description* Data structure to bundle the status of a verification attempt for a specific Freshness Value and

104 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Comment* Data ID of SecOCDataId

*Comment* Identifier of the Freshness Value which resulted in the Verification

*Comment* Result of verification attempt: SECOC\_VERIFICATIONSUCCESS =

Verification successful SECOC\_VERIFICATIONFAILURE = Verification not successful SECOC\_FRESHNESSFAILURE = Verification not successful because of wrong freshness value SECOC\_ AUTHENTICATIONBUILDFAILURE = Verification not successful because of wrong build authentication codes SECOC\_NO\_

VERIFICATION = No verification attempt was performed on this I-PDU and the I-PDU was passed on to the upper layer "as is". SECOC\_ VERIFICATIONFAILURE\_OVERWRITTEN = Verification failed, but the I-PDU was passed on to the upper layer due to the override status for

SECOC\_

<span id="page-103-0"></span>**8.8.4.3 SecOC\_VerificationStatusType**

*Upstream requirements:* [SRS\\_SecOC\\_00022](#page-21-1)

*Name* SecOC\_VerificationStatusType

freshnessValueID

verificationStatus

secOCDataId

Data ID

*Available via* Rte\_SecOC\_Type.h

*Variation* –

c

*Type* uint16

*Type* uint16

*Kind* Structure

*Variation* –

c

d

**StatusType**

*Elements*

*Available via* Rte\_SecOC\_Type.h

*Description* Enumeration to indicate verification results.

VERIFICATIONFAILURE\_ OVERWRITTEN

AUTOSAR CP R24-11

was passed on to the upper layer due to the override status for this PDU. ( only possible when Sec OC\_VerifyStatusOverride is used)

<span id="page-104-2"></span>0x00 Until further notice, authenticator

0x01 Until NumberOfMessagesTo

0x02 Cancel Override of VerifyStatus.

0x40 Until further notice, authenticator

0x41 Until NumberOfMessagesTo

0x42 Until NumberOfMessagesTo

verification.

CryptographicPdu.

verification.

<span id="page-104-1"></span>**[SWS\_SecOC\_00991] Definition of ImplementationDataType SecOC\_Override**

<span id="page-104-0"></span>**8.8.4.4 SecOC\_OverrideStatusType**

*Upstream requirements:* [SRS\\_SecOC\\_00017](#page-20-4)

*Name* SecOC\_OverrideStatusType

SECOC\_OVERRIDE\_ DROP\_UNTIL\_NOTICE

SECOC\_OVERRIDE\_ DROP\_UNTIL\_LIMIT

SECOC\_OVERRIDE\_

SECOC\_OVERRIDE\_ PASS\_UNTIL\_NOTICE

SECOC\_OVERRIDE\_ SKIP\_UNTIL\_LIMIT

SECOC\_OVERRIDE\_ PASS\_UNTIL\_LIMIT

5

105 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

CANCEL

*Kind* Type *Derived from* uint8

**StatusType**

d

*Range*

AUTOSAR CP R24-11

verification is not performed (no CSM call) I-PDU is dropped, verification result is set to SECOC\_NO\_VERIFICATION.

Override is reached, authenticator verification is not performed (no CSM call) I-PDU is dropped, verification result is set to SECOC\_NO\_VERIFICATION.

verification is performed, I-PDU is sent to upper layer independent of verification result, verification result is set to SECOC\_ VERIFICATIONFAILURE\_ OVERWRITTEN in case of failed

Override is reached, authenticator verification is not performed, I-PDU is sent to upper layer, verification result is set to SECOC\_NO\_VERIFICATION. If SecOCRxSecuredPduCollection is configured, SecOc shall process the SecOCRxAuthentic Pdu without waiting for SecOCRx

Override is reached, authenticator verification is performed, I-PDU is sent to upper layer independent of verification result, verification result is set to SECOC\_ VERIFICATIONFAILURE\_ OVERWRITTEN in case of failed

0x43 Until further notice, authenticator

4

<span id="page-105-2"></span>**[SWS\_SecOC\_91001] Definition of Port FreshnessManagement required by mod-**

<span id="page-105-3"></span>**[SWS\_SecOC\_91020] Definition of Port SendDefaultAuthenticationInformation**

*Variation* ({ecuc(SecOC/SecOCGeneral/SecOCDefaultAuthenticationInformationPattern.value != NULL)})

106 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

SECOC\_OVERRIDE\_ SKIP\_UNTIL\_NOTICE

*Description* Defines possibilities to override the verification status.

*Variation* –

<span id="page-105-0"></span>**8.8.5 Ports**

**ule SecOC**

d

c

d

c

c

*Available via* Rte\_SecOC\_Type.h

<span id="page-105-1"></span>**8.8.5.1 Freshness Management**

*Name* FreshnessManagement

**provided by module SecOC**

*Description* –

*Upstream requirements:* [SRS\\_SecOC\\_00003](#page-19-3)

*Upstream requirements:* [SRS\\_SecOC\\_00003](#page-19-3)

*Name* SendDefaultAuthenticationInformation

*Description* Port for the provision of freshness for SecOC.

*Kind* RequiredPort *Interface* [FreshnessManagement](#page-96-2)

*Variation* ({ecuc(SecOC/SecOCGeneral/SecOCQueryFreshnessValue)} == RTE)

*Kind* ProvidedPort *Interface* [SendDefaultAuthenticationInformation](#page-100-4)

AUTOSAR CP R24-11

verification is not performed, I-PDU is sent to upper layer, verification result is set to SECOC\_NO\_VERIFICATION. If SecOCRxSecuredPduCollection is configured, SecOc shall process the SecOCRxAuthentic Pdu without waiting for SecOCRx

CryptographicPdu.

<span id="page-106-1"></span>**[SWS\_SecOC\_91021] Definition of Port VerificationStatus provided by module**

<span id="page-106-2"></span>**[SWS\_SecOC\_91022] Definition of Port VerifyStatusConfiguration provided by**

<span id="page-106-0"></span>**[SWS\_SecOC\_91015] Definition of Port VerificationStatusNotification required**

Note: Only one port is provided for the verification status. Hence, only one SW-C is

107 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00029](#page-21-0)

*Kind* ProvidedPort *Interface* [VerificationStatus](#page-94-2)

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00029](#page-21-0)

*Kind* ProvidedPort *Interface* [VerifyStatusConfiguration](#page-95-5)

*Upstream requirements:* [SRS\\_SecOC\\_00003,](#page-19-3) [SRS\\_SecOC\\_00029](#page-21-0)

*Kind* RequiredPort *Interface* [VerificationStatusIndication](#page-101-1)

able to receive and process the status with this client-server interface.

*Description* Port definition for the notification of the verification status for a client-Server interface.

**SecOC**

*Name* VerificationStatus

*Name* VerifyStatusConfiguration

*Name* VerificationStatusNotification

*Description* – *Variation* –

**module SecOC**

*Description* – *Variation* –

**by module SecOC**

*Variation* –

d

c

d

c

d

c

The sequence diagrams in the following sections show interactions between the SecOC module, the PduR and the upper layer and lower layer communication modules. These sequences serve as examples to express the different kinds of interactions

Note: The examples show the interaction with distinct bus interface (e.g FrIf), transport protocol module (e.g. CanTp) or upper layer communication module (e.g. COM) only. However, they are valid for other bus interfaces, transport protocol modules and upper

108 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

that are served by the SecOC module for authentication and verification.

<span id="page-107-0"></span>**9 Sequence diagrams**

layer communication modules as well.

scheduled main task

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanIfTxConfirmation(PduIdType, Std\_ReturnType)

copyBuffer()

authenticate()

prepare()

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

SecOC\_TxConfirmation(PduIdType, Std\_ReturnType) PduR\_SecOCIfTxConfirmation(PduIdType,

**Figure 9.1: Authentication during direct transmission**

109 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

Std\_ReturnType)

SecOC\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

«module» SecOC

<span id="page-108-0"></span>**9.1 Authentication of outgoing PDUs**

«module» Com

-

 

 ! " # \$%

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

<span id="page-108-1"></span>**9.1.1 Authentication during direct transmission**

«module» PduR

AUTOSAR CP R24-11

copyBuffer()

«module» CanIf

scheduled main task

FrIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType \*)

PduR\_FrIfTriggerTransmit(Std\_ReturnType,

PduR\_FrIfTxConfirmation(PduIdType, Std\_ReturnType)

PduIdType, PduInfoType\*)

authenticate()

copyBuffer()

copyBuffer()

prepare()

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

SecOC\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

SecOC\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

SecOC\_TxConfirmation(PduIdType, Std\_ReturnType)

**Figure 9.2: Authentication during Triggered Transmission**

110 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

PduR\_SecOCIfTxConfirmation(PduIdType,

Std\_ReturnType)

«module» SecOC

<span id="page-109-0"></span>**9.1.2 Authentication during triggered transmission**

«module» PduR

«module» Com

-

 

 ! " # \$%

 

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

AUTOSAR CP R24-11

«module» FrIf

& ' # ' \$ '"% () \$ \$ \* ++ , -\$ ' "

()

prepare()

copy()

authenticate()

copyData()

scheduled main task

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*,

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

«module» SecOC

<span id="page-110-0"></span>**9.1.3 Authentication during transport protocol transmission**

«module» PduR

«module» Com

-

 \$%

 

 ! " #

 

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

loop

SecOC\_TpTxConfirmation(PduIdType,

PduR\_SecOCIfTxConfirmation(PduIdType,

**Figure 9.3: Authentication during TP transmission**

111 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

SecOC\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*,

SecOC\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduLengthType\*)

Std\_ReturnType)

Std\_ReturnType)

PduLengthType\*)

AUTOSAR CP R24-11

«module» CanTp

prepare()

authenticate()

copyData()

scheduled main task

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*,

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

SecOC\_TpTxConfirmation(PduIdType, Std\_ReturnType)

**Figure 9.4: Authentication with upper layer TP**

112 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

PduR\_SecOCTpTxConfirmation(PduIdType, Std\_ReturnType)

PduLengthType\*)

SecOC\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*,

PduLengthType\*)

PduR\_SecOCTpCopyTxData()

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

«module» SecOC

<span id="page-111-0"></span>**9.1.4 Authentication with upper layer transport protocol**

PduIdType, const PduInfoType\*) SecOC\_TpTransmit()

«module» PduR

«module» Com

loop

-

 

Copy()

PduR\_ComTransmit(Std\_ReturnType,

Com\_CopyTxData()

 ! " # \$%

 

loop

Com\_TpTxConfirmation(PduIdType, Std\_ReturnType)

AUTOSAR CP R24-11

«module» CanTp

copy()

prepare()

«module» SecOC

PduR\_CanIfRxIndication(PduIdType,

const PduInfoType\*)

<span id="page-112-0"></span>**9.2 Verification of incoming PDUs**

<span id="page-112-1"></span>**9.2.1 Verification during direct reception**

«module» Com

opt verification successful

-

 

Com\_RxIndication(PduIdType, const PduInfoType\*)

copyData()

 ! " #

 

scheduled main task

SecOC\_RxIndication(PduIdType, const PduInfoType\*)

\$% verify()

const PduInfoType\*)

PduR\_SecOCIfRxIndication(PduIdType,

**Figure 9.5: Verification during direct reception**

113 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

«module» PduR

AUTOSAR CP R24-11

«module» CanIf

prepare()

copyData()

«module» SecOC

PduR\_CanTpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

SecOC\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

SecOC\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

SecOC\_TpRxIndication(PduIdType,

Std\_ReturnType)

<span id="page-113-0"></span>**9.2.2 Verification during transport protocol reception**

loop

«module» PduR

«module» Com

opt verification successful

copyData()

Com\_RxIndication(PduIdType, const PduInfoType\*)

scheduled main task

const PduInfoType\*)

**Figure 9.6: Verification during transport protocol reception**

114 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

AUTOSAR CP R24-11

«module» CanTp

-

\$% PduR\_SecOCIfRxIndication(PduIdType,

verify()

PduR\_CanTpRxIndication(PduIdType, Std\_ReturnType)

 

 ! " #

 

prepare()

copyData()

«module» SecOC

PduR\_CanTpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

SecOC\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

PduR\_CanTpRxIndication(PduIdType, Std\_ReturnType)

BUFREQ\_OK()

<span id="page-114-0"></span>**9.2.3 Verification with upper layer transport protocol**

loop

Com\_StartOfReception()

opt

Com\_CopyRxData()

«module» PduR

«module» Com

opt

loop

opt [all data copied]

[successful verification]

[while all data copied]

BUFREQ\_OK

copyData()

Com\_TpRxIndication()

scheduled main task

BUFREQ\_OK

Std\_ReturnType)

PduR\_SecOCTpCopyRxData()

PduR\_SecOCTpRxIndication()

**Figure 9.7: Verification with upper layer TP**

115 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

SecOC\_TpRxIndication(PduIdType,

BUFREQ\_OK()

SecOC\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_SecOCTpStartOfReception()

AUTOSAR CP R24-11

«module» CanTp

-

verify()

 

 ! " # \$%

 

scheduled main task

verify()

copyBuffer()

authenticate()

prepare()

copyBuffer()

prepare()

PduR\_SecOCIfRxIndication(PduIdType,

(Std\_ReturnType, PduIdType, const

SecOC\_RxIndication(PduIdType, const PduInfoType\*)

const PduInfoType\*)

SecOC\_TpTransmit

PduInfoType\*)

«module» SecOC

PduR\_CanIfRxIndication(PduIdType,

const PduInfoType\*)

scheduled main task

**Figure 9.8: Verification and authentication in a gateway situation**

116 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

<span id="page-115-0"></span>**9.3 Re-authentication Gateway**

«module» PduR

«module» Com

opt verification successful

copyBuffer()

Com\_RxIndication(PduIdType, const PduInfoType\*)

AUTOSAR CP R24-11

copyBuffer()

«module» CanIf

FreshnessManager

<span id="page-116-0"></span>**9.4 Freshness Handling**

SecOC\_RxIndication()

«module» PduR

«module» SecOC

loop Authentication verify attempts [MAC verification failed]

loop authentication build attempts

SecOC\_MainFunctionRx()

[GetRxFreshness()==E\_BUSY || CsmMacVerify()==E\_BUSY]

«module» SchM

GetRxFreshness()

VerificationStatus()

**Figure 9.9: Freshness Handling**

117 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

Csm\_MacVerify()

AUTOSAR CP R24-11

«module» Csm

<span id="page-117-0"></span>**10 Configuration specification**

<span id="page-117-1"></span>**10.1 How to read this chapter**

SecOC.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-117-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-117-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[4\]](#page-13-6).

The following chapters summarize all configuration parameters. The detailed meanings

118 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

intend to leave Chapter [10.1](#page-117-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-166-0) specifies published information of the module SecOC.

<span id="page-117-2"></span>**10.2 Containers and configuration parameters**

For an overview of the AUTOSAR SecOC module's configuration, see

of the parameters describe Chapter [7](#page-22-0) and Chapter [8.](#page-68-0)

+container

SecOCTxPduProcessing: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

SecOCSameBufferPduRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+container

+reference

SecOCEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

SecOCSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.1: The AUTOSAR SecOC module's Configuration Overview**

119 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

+subContainer

+parameter

SecOCSameBufferPduCollection: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+container +destination

SecOCRxPduProcessing: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+container

SecOCBufferLength: EcucIntegerParamDef

min = 0 max = 4294967295

+parameter

SecOC: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

AUTOSAR CP R24-11

SecOCGeneral: EcucParamConfContainerDef

SecOCFreshnessValueLength: EcucIntegerParamDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EcucIntegerParamDef min = 1 max = 65535

SecOCRxAuthenticLayerPduRef: EcucReferenceDef

NONE: EcucEnumerationLiteralDef

+parameter

+literal

+literal

BOTH: EcucEnumerationLiteralDef

FAILURE\_ONLY: EcucEnumerationLiteralDef

+parameter

+parameter

+parameter

+reference

SecOCPduType: EcucEnumerationParamDef

+reference

+parameter

**Figure 10.2: The AUTOSAR SecOC Rx Pdu Configuration Part 1**

120 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

min = 0 max = 64

max = 64 SecOCAuthInfoTruncLength:

+parameter

+parameter

+destination

SecOCRxSecuredPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

SecOCRxSecuredPduCollection: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+literal

+literal

+literal

SecOCFreshnessValueId: EcucIntegerParamDef

SecOCFreshnessValueTruncLength: EcucIntegerParamDef

SecOCRxSecuredPduLayer: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

SecOCRxAuthServiceConfigRef: EcucReferenceDef requiresSymbolicNameValue = true

SecOCRxAuthenticPduLayer: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

SecOCClientServerVerificationStatusPropagationMode: EcucEnumerationParamDef

+choice

+choice

SecOCDataId: EcucIntegerParamDef min = 0 max = 65535

SecOCRxPduProcessing: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

> min = 0 max = 65535

+subContainer

+parameter

+subContainer

min = 0

+parameter

+parameter

+parameter

+reference

AUTOSAR CP R24-11

SecOCRxSecuredLayerPduRef: EcucReferenceDef

CsmJobId: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true

+parameter

SecOCRxSecuredLayerPduId: EcucIntegerParamDef

SecOCSecuredRxPduVerification: EcucBooleanParamDef defaultValue = false

> SECOC\_IFPDU: EcucEnumerationLiteralDef SECOC\_TPPDU: EcucEnumerationLiteralDef

SecOCRxAuthenticLayerPduId: EcucIntegerParamDef

> min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

REPLACE: EcucEnumerationLiteralDef

REJECT: EcucEnumerationLiteralDef

QUEUE: EcucEnumerationLiteralDef

SecOCAuthenticationBuildAttempts: EcucIntegerParamDef

SecOCAuthDataFreshnessStartPosition: EcucIntegerParamDef

> min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 SecOCSecuredRxPduLength: EcucIntegerParamDef

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

SecOCSecuredRxPduOffset: EcucIntegerParamDef

SecOCDynamicRuntimeLengthHandling: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0

+literal

+literal

+literal

min = 0 max = 65535 lowerMultiplicity = 0

+parameter

+parameter

+parameter

SecOCAuthenticationVerifyAttempts: upperMultiplicity = 1

+parameter

SecOCAuthDataFreshnessLen: upperMultiplicity = 1

+parameter

NONE: EcucEnumerationLiteralDef

FAILURE\_ONLY: EcucEnumerationLiteralDef

BOTH: EcucEnumerationLiteralDef

+literal

+literal

+literal

SecOCVerificationStatusPropagationMode: EcucEnumerationParamDef

**Figure 10.3: The AUTOSAR SecOC Rx Pdu Configuration Part 2**

121 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

SecOCReceptionOverflowStrategy: EcucEnumerationParamDef

SecOCReceptionQueueSize: EcucIntegerParamDef

EcucIntegerParamDef

EcucIntegerParamDef

SecOCRxPduSecuredArea: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SecOCUseAuthDataFreshness: EcucBooleanParamDef defaultValue = false

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

SecOCRxPduProcessing: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

SecOCTxAuthenticPduLayer: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

SecOCPduType: EcucEnumerationParamDef

+parameter

SecOCTxSecuredLayerPduRef: EcucReferenceDef

**Figure 10.4: The AUTOSAR SecOC Tx Pdu Configuration Part 1**

122 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

SecOCTxSecuredLayerPduId: EcucIntegerParamDef

SecOCAuthPduHeaderLength: EcucIntegerParamDef

> min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+parameter

+reference

min = 0 max = 4 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1 Pdu: EcucParamConfContainerDef

SecOCTxAuthenticLayerPduRef: EcucReferenceDef

SecOCTxAuthenticLayerPduId: EcucIntegerParamDef

> min = 0 max = 65535 withAuto = true symbolicNameValue = true

(from EcucPdu)

PduLength: EcucIntegerParamDef min = 0 max = 4294967295 (from EcucPdu)

+parameter

lowerMultiplicity = 0 upperMultiplicity = \*

SECOC\_IFPDU: EcucEnumerationLiteralDef

+parameter

+reference

+literal

+literal

SECOC\_TPPDU: EcucEnumerationLiteralDef

+destination

SecOCTxPduProcessing: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

SecOCTxSecuredPduLayer: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

SecOCTxSecuredPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

AUTOSAR CP R24-11

+destination

lowerMultiplicity = 0 SecOCFreshnessValueLength:

SecOCFreshnessValueTruncLength: EcucIntegerParamDef

SecOCDataId: EcucIntegerParamDef min = 0 max = 65535

SecOCFreshnessValueId: EcucIntegerParamDef

SecOCAuthenticationBuildAttempts: EcucIntegerParamDef

> SecOCTxAuthServiceConfigRef: EcucReferenceDef requiresSymbolicNameValue = true

SecOCProvideTxTruncatedFreshnessValue: EcucBooleanParamDef

SecOCReAuthenticateAfterTriggerTransmit: EcucBooleanParamDef

**Figure 10.5: The AUTOSAR SecOC Tx Pdu Configuration Part 2**

123 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**[ECUC\_SecOC\_00001] Definition of EcucModuleDef SecOC** d

<span id="page-122-0"></span>**10.2.1 SecOC**

+subContainer

defaultValue = false

SecOCTxPduSecuredArea: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SecOCUseTxConfirmation: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535

min = 0

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

SecOCTxPduProcessing: EcucParamConfContainerDef upperMultiplicity = \*

AUTOSAR CP R24-11

EcucIntegerParamDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Csm)

SecOCTxPduUnusedAreasDefault: EcucIntegerParamDef

> SecOCSecuredTxPduOffset: EcucIntegerParamDef

min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 SecOCSecuredTxPduLength: EcucIntegerParamDef

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

CsmJobId: EcucIntegerParamDef

EcucIntegerParamDef min = 1 max = 65535

min = 0 max = 4294967295 symbolicNameValue = true (from Csm)

+parameter

min = 0 max = 64

max = 64 SecOCAuthInfoTruncLength:

+parameter

+parameter

+destination

**Module Name** SecOC

**Post-Build Variant Support** true

**Included Containers**

<span id="page-123-0"></span>**10.2.2 SecOCGeneral**

**Configuration Parameters**

**Included Parameters**

**Container Name** SecOCGeneral **Parent Container** [SecOC](#page-123-2)

c

**eral** d

**Description** Configuration of the SecOC (SecureOnboardCommunication) module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[SecOCGeneral](#page-123-1) 1 Contains the general configuration parameters of the SecOC module. [SecOCMainFunctionRx](#page-132-1) 0..\* Each element of this container defines one instance of SecOC\_

[SecOCMainFunctionTx](#page-133-2) 0..\* Each element of this container defines one instance of SecOC\_

[SecOCRxPduProcessing](#page-135-1) 0..\* Contains the parameters to configure the RxPdus to be verified

[SecOCSameBufferPduCollection](#page-134-1) 0..\* SecOCBuffer configuration that may be used by a collection of Pdus. [SecOCTxPduProcessing](#page-152-4) 0..\* Contains the parameters to configure the TxPdus to be secured

**[ECUC\_SecOC\_00002] Definition of EcucParamConfContainerDef SecOCGen-**

124 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Description** Contains the general configuration parameters of the SecOC module.

[SecOCDefaultAuthenticationInformationPattern](#page-124-0) 0..1 [\[ECUC\\_SecOC\\_00098\]](#page-124-1) [SecOCDevErrorDetect](#page-124-2) 1 [\[ECUC\\_SecOC\\_00007\]](#page-124-3) [SecOCEnableForcedPassOverride](#page-125-1) 1 [\[ECUC\\_SecOC\\_00051\]](#page-125-2) [SecOCEnableSecurityEventReporting](#page-125-0) 1 [\[ECUC\\_SecOC\\_00114\]](#page-125-3) [SecOCIgnoreVerificationResult](#page-126-0) 1 [\[ECUC\\_SecOC\\_00052\]](#page-126-1) [SecOCMaxAlignScalarType](#page-126-2) 1 [\[ECUC\\_SecOC\\_00047\]](#page-126-3) [SecOCMaxTransmitRetries](#page-127-0) 1 [\[ECUC\\_SecOC\\_00119\]](#page-127-1) [SecOCOverrideStatusWithDataId](#page-127-2) 0..1 [\[ECUC\\_SecOC\\_00099\]](#page-127-3) [SecOCPropagateOnlyFinalVerificationStatus](#page-128-3) 1 [\[ECUC\\_SecOC\\_00112\]](#page-128-4) [SecOCQueryFreshnessValue](#page-128-0) 1 [\[ECUC\\_SecOC\\_00078\]](#page-128-5) [SecOCVerificationStatusCallout](#page-129-1) 0..\* [\[ECUC\\_SecOC\\_00004\]](#page-129-2) [SecOCVersionInfoApi](#page-129-3) 1 [\[ECUC\\_SecOC\\_00003\]](#page-129-4)

**Parameter Name Multiplicity ECUC ID**

<span id="page-123-2"></span>MainFunctionRx.

MainFunctionTx.

by the SecOC module.

<span id="page-123-1"></span>by the SecOC module.

**Container Name Multiplicity Scope / Dependency**

the security events that the SecOC module shall report to the Ids M in case the coresponding security related event occurs (and if SecOCEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended

by vendor-specific security events.

has reached the configuration value SecOCAuthenticationBuildAttempts, or the query of the freshness function returns E\_NOT\_OK or the calculation of the authenticator has returned a non-recoverable error such as returning E\_NOT\_OK or KEY\_FAILURE. If the configuration parameter is not present, SecOC module shall remove the Authentic I-PDU from its internal buffer and cancel the transmission request If the configuration parameter is present, SecOC will use this value for each byte of Freshness Value and Authenticator when building the Authentication Information, and will not cancel the

<span id="page-124-0"></span>**Tags:** atp.Status=draft

**Included Containers**

**ticationInformationPattern** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**tect** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** SecOCDevErrorDetect **Parent Container** [SecOCGeneral](#page-123-1)

**Type** EcucIntegerParamDef

**Parent Container** [SecOCGeneral](#page-123-1)

c

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** SecOCDefaultAuthenticationInformationPattern

transmission request.

[SecOCSecurityEventRefs](#page-130-0) 0..1 Container for the references to IdsMEvent elements representing

<span id="page-124-1"></span>**[ECUC\_SecOC\_00098] Definition of EcucIntegerParamDef SecOCDefaultAuthen-**

**Description** The parameter describes the behaviour of SecOC when authentication build counter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

<span id="page-124-3"></span>**[ECUC\_SecOC\_00007] Definition of EcucBooleanParamDef SecOCDevErrorDe-**

<span id="page-124-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled. 5

125 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

4

**Link time** –

**Post-build time** –

<span id="page-125-2"></span>**[ECUC\_SecOC\_00051] Definition of EcucBooleanParamDef SecOCEnableForced**

**Description** When this configuration option is set to TRUE then the functionality inside the function

**Pre-compile time** X All Variants

verification result is enabled.

**Link time** –

**Post-build time** –

<span id="page-125-3"></span>**[ECUC\_SecOC\_00114] Definition of EcucBooleanParamDef SecOCEnableSecu-**

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

5

126 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-125-0"></span>false: reporting is disabled. **Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-125-1"></span>SecOC\_VerifyStatusOverride to send I-PDUs to upper layer independent of the

**Pre-compile time** X All Variants

**Multiplicity** 1

**Value Configuration Class**

**PassOverride** d

c

c

d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [SecOCGeneral](#page-123-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**rityEventReporting**

*Status:* DRAFT

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [SecOCGeneral](#page-123-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Type** EcucBooleanParamDef

**Parameter Name** SecOCEnableForcedPassOverride

**Parameter Name** SecOCEnableSecurityEventReporting

4

<span id="page-126-1"></span>**[ECUC\_SecOC\_00052] Definition of EcucBooleanParamDef SecOCIgnoreVerifi-**

**Description** The result of the authentication process (e.g. MAC Verify) is ignored after the first try

• true: enabled (verification result is ignored). • false: disabled (verification result is NOT ignored).

**Link time** –

<span id="page-126-2"></span>**Post-build time** –

<span id="page-126-3"></span>**[ECUC\_SecOC\_00047] Definition of EcucStringParamDef SecOCMaxAlignScalar**

**Description** The scalar type which has the maximum alignment restrictions on the given platform. This type can be e.g. uint8, uint16 or uint32.

**Link time** –

**Post-build time** –

127 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

authenticator is still done, only its result will be ignored.

**Pre-compile time** X All Variants

<span id="page-126-0"></span>and the SecOC proceeds like the result was a success. The calculation of the

**Post-build time** –

**Scope / Dependency** scope: ECU

**Parent Container** [SecOCGeneral](#page-123-1)

**Type** EcucBooleanParamDef

**Parameter Name** SecOCMaxAlignScalarType

**Parent Container** [SecOCGeneral](#page-123-1)

**Scope / Dependency** scope: local

**Type** EcucStringParamDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** SecOCIgnoreVerificationResult

c

c

c

**Type** d

**cationResult** d

<span id="page-127-1"></span>**[ECUC\_SecOC\_00119] Definition of EcucIntegerParamDef SecOCMaxTransmit**

**Description** Maximum number of retries to send a secured I-PDU in case PduR\_SecOCTransmit

**Link time** –

**Post-build time** –

<span id="page-127-3"></span>**[ECUC\_SecOC\_00099] Definition of EcucBooleanParamDef SecOCOverrideSta-**

**Description** This option defines if the parameter "ValueId" of the function SecOC\_VerifyStatus

**Link time** –

**Post-build time** –

128 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

to freshness) or the dataID for individual Secured I-PDUs.

**Pre-compile time** X All Variants

<span id="page-127-2"></span>Override() accepts the freshness value (as a collection of one or more Secured I-PDUs

• true: Function SecOC\_VerifyStatusOverride accepts SecOCDataId as parameter. • false: Function SecOC\_VerifyStatusOverride accepts SecOCFreshnessValueId as

**Pre-compile time** X All Variants

<span id="page-127-0"></span>returns E\_NOT\_OK.

**Retries** d

c

c

**Parameter Name** SecOCMaxTransmitRetries

**Type** EcucIntegerParamDef

**Parent Container** [SecOCGeneral](#page-123-1)

**Multiplicity** 1

**Value Configuration Class**

**tusWithDataId** d

**Range** 0 .. 255 **Default value** 10 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [SecOCGeneral](#page-123-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** SecOCOverrideStatusWithDataId

parameter.

<span id="page-128-3"></span>the final determination of the verification status (TRUE) or on every verification attempt

<span id="page-128-1"></span>CFUNC The SecOC queries the freshness for every PDU

<span id="page-128-2"></span>RTE The SecOC queries the freshness for every PDU

Management

<span id="page-128-0"></span>to process using C function API

to process using the Rte service port Freshness

<span id="page-128-4"></span>**[ECUC\_SecOC\_00112] Definition of EcucBooleanParamDef SecOCPropagate**

**Description** This parameter Is used to specify if the verification status shall be reported only after

**Link time** –

**Post-build time** –

**Description** This parameter specifies if the freshness value shall be determined through a

**Link time** –

**Post-build time** –

129 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-128-5"></span>**[ECUC\_SecOC\_00078] Definition of EcucEnumerationParamDef SecOCQuery**

C-function (CD) or a software component (SW-C).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**OnlyFinalVerificationStatus** d

**Multiplicity** 1

**Value Configuration Class**

**FreshnessValue** d

c

**Range**

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [SecOCGeneral](#page-123-1)

**Type** EcucBooleanParamDef

**Parameter Name** SecOCQueryFreshnessValue

**Type** EcucEnumerationParamDef

**Parent Container** [SecOCGeneral](#page-123-1)

**Multiplicity** 1

**Default value** [CFUNC](#page-128-1) **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency**

**Parameter Name** SecOCPropagateOnlyFinalVerificationStatus

(FALSE).

<span id="page-129-2"></span>**[ECUC\_SecOC\_00004] Definition of EcucFunctionNameDef SecOCVerification**

**Description** Entry address of the customer specific call out routine which shall be invoked in case of

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-129-4"></span>**[ECUC\_SecOC\_00003] Definition of EcucBooleanParamDef SecOCVersionInfo**

<span id="page-129-3"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_SecOC\_00115] Definition of EcucParamConfContainerDef SecOCSecu-**

130 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-129-1"></span>a verification attempt.

**StatusCallout** d

**Parameter Name** SecOCVerificationStatusCallout

**Parent Container** [SecOCGeneral](#page-123-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..\*

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** SecOCVersionInfoApi **Parent Container** [SecOCGeneral](#page-123-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**rityEventRefs** *Status:* DRAFT

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-129-0"></span>**10.2.3 SecOCSecurityEventRefs**

**Description** If true the SecOC\_GetVersionInfo API is available.

**Value Configuration Class**

c

c

d

**Api** d

<span id="page-130-0"></span>that the SecOC module shall report to the IdsM in case the coresponding security related event occurs (and if SecOCEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

**Container Name** SecOCSecurityEventRefs

security events. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** SEV\_SECOC\_FRESHNESS\_NOT\_AVAILABLE

<span id="page-130-1"></span>**Tags:** atp.Status=draft

**Description** Failed to get freshness value from FvM.

**Type** Symbolic name reference to IdsMEvent

**Parent Container** [SecOCSecurityEventRefs](#page-130-0)

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

[SEV\\_SECOC\\_FRESHNESS\\_NOT\\_AVAILABLE](#page-130-1) 0..1 [\[ECUC\\_SecOC\\_00117\]](#page-130-2) [SEV\\_SECOC\\_MAC\\_VERIFICATION\\_FAILED](#page-131-1) 0..1 [\[ECUC\\_SecOC\\_00116\]](#page-131-2)

<span id="page-130-2"></span>**[ECUC\_SecOC\_00117] Definition of EcucReferenceDef SEV\_SECOC\_FRESH-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

131 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

**Parent Container** [SecOCGeneral](#page-123-1)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**NESS\_NOT\_AVAILABLE**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

<span id="page-131-2"></span>**[ECUC\_SecOC\_00116] Definition of EcucReferenceDef SEV\_SECOC\_MAC\_VER-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

SecOCEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

SEV\_SECOC\_MAC\_VERIFICATION\_FAILED: EcucReferenceDef

SEV\_SECOC\_FRESHNESS\_NOT\_AVAILABLE: EcucReferenceDef

**Figure 10.6: SecOCSecurityEventRefs configuration**

**[ECUC\_SecOC\_00104] Definition of EcucParamConfContainerDef SecOCMain**

132 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Parameter Name** SEV\_SECOC\_MAC\_VERIFICATION\_FAILED

**Tags:** atp.Status=draft

**Description** MAC verification of a received PDU failed.

**Type** Symbolic name reference to IdsMEvent

+parameter

+reference

+reference

**Parent Container** [SecOCSecurityEventRefs](#page-130-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

SecOCGeneral: EcucParamConfContainerDef

SecOCSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-131-0"></span>**10.2.4 SecOCMainFunctionRx**

+subContainer

**FunctionRx** d

**IFICATION\_FAILED**

*Status:* DRAFT

d

c

<span id="page-131-1"></span>AUTOSAR CP R24-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

+destination

(from IdsM)

<span id="page-132-1"></span>**Container Name** SecOCMainFunctionRx

**Parameter Name** SecOCMainFunctionPeriodRx **Parent Container** [SecOCMainFunctionRx](#page-132-1)

**Parameter Name** SecOCMainFunctionRxPartitionRef

<span id="page-132-3"></span>assigned to.

**Parent Container** [SecOCMainFunctionRx](#page-132-1)

**Type** Reference to EcucPartition

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucFloatParamDef

**Description** Each element of this container defines one instance of SecOC\_MainFunctionRx.

<span id="page-132-2"></span>**[ECUC\_SecOC\_00106] Definition of EcucFloatParamDef SecOCMainFunctionPe-**

**Description** Allows to configure the time for the respective MainFunction instance of the Rx path (as

**Link time** –

**Post-build time** –

<span id="page-132-4"></span>**[ECUC\_SecOC\_00107] Definition of EcucReferenceDef SecOCMainFunctionRx**

**Description** Reference to EcucPartition, where the according SecOC\_MainFunction instance is

**Link time** –

**Post-build time** –

133 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

<span id="page-132-0"></span>float in seconds).

[SecOCMainFunctionPeriodRx](#page-132-0) 1 [\[ECUC\\_SecOC\\_00106\]](#page-132-2) [SecOCMainFunctionRxPartitionRef](#page-132-3) 1 [\[ECUC\\_SecOC\\_00107\]](#page-132-4)

**Parent Container** [SecOC](#page-123-2)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

**PartitionRef** d

**Range** ]0 .. INF[ **Default value** –

**Scope / Dependency** scope: local

c

c

c

**riodRx** d

**[ECUC\_SecOC\_00105] Definition of EcucParamConfContainerDef SecOCMain**

**Description** Each element of this container defines one instance of SecOC\_MainFunctionTx.

<span id="page-133-3"></span>**[ECUC\_SecOC\_00108] Definition of EcucFloatParamDef SecOCMainFunctionPe-**

**Description** Allows to configure the time for the respective MainFunction instance of the Tx path (as

**Link time** –

**Post-build time** –

<span id="page-133-5"></span>**[ECUC\_SecOC\_00109] Definition of EcucReferenceDef SecOCMainFunctionTx**

**Description** Reference to EcucPartition, where the according SecOC\_MainFunction instance is

<span id="page-133-4"></span>5

134 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

[SecOCMainFunctionPeriodTx](#page-133-1) 1 [\[ECUC\\_SecOC\\_00108\]](#page-133-3) [SecOCMainFunctionTxPartitionRef](#page-133-4) 1 [\[ECUC\\_SecOC\\_00109\]](#page-133-5)

**Parameter Name Multiplicity ECUC ID**

<span id="page-133-1"></span>float in seconds).

<span id="page-133-0"></span>**10.2.5 SecOCMainFunctionTx**

**Parent Container** [SecOC](#page-123-2)

<span id="page-133-2"></span>**Container Name** SecOCMainFunctionTx

**Parameter Name** SecOCMainFunctionPeriodTx **Parent Container** [SecOCMainFunctionTx](#page-133-2)

**Parameter Name** SecOCMainFunctionTxPartitionRef

assigned to.

**Parent Container** [SecOCMainFunctionTx](#page-133-2)

**Type** Reference to EcucPartition

**Multiplicity** 1

**Type** EcucFloatParamDef

**FunctionTx** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

**PartitionRef** d

**Range** ]0 .. INF[ **Default value** –

**Scope / Dependency** scope: local

c

c

**riodTx** d

4

**[ECUC\_SecOC\_00009] Definition of EcucParamConfContainerDef SecOCSame**

<span id="page-134-1"></span>**Pre-compile time** X All Variants

**Description** SecOCBuffer configuration that may be used by a collection of Pdus.

**Parameter Name Multiplicity ECUC ID**

**Link time** –

**Post-build time** –

[SecOCBufferLength](#page-134-2) 1 [\[ECUC\\_SecOC\\_00008\]](#page-134-3)

<span id="page-134-3"></span>**[ECUC\_SecOC\_00008] Definition of EcucIntegerParamDef SecOCBufferLength** d

<span id="page-134-2"></span>**Pre-compile time** X All Variants

**Description** This parameter defines the Buffer in bytes that is used by the SecOC module.

**Link time** –

**Post-build time** –

5

135 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Link time** –

**Post-build time** –

**Value Configuration Class**

**BufferPduCollection** d

**Parent Container** [SecOC](#page-123-2)

**Post-Build Variant Multiplicity** false

**Parameter Name** SecOCBufferLength

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parent Container** [SecOCSameBufferPduCollection](#page-134-1)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Scope / Dependency** scope: local

<span id="page-134-0"></span>**10.2.6 SecOCSameBufferPduCollection**

**Container Name** SecOCSameBufferPduCollection

**Pre-compile time** X All Variants

<span id="page-135-1"></span>4

**[ECUC\_SecOC\_00011] Definition of EcucParamConfContainerDef SecOCRxPdu**

**Description** Contains the parameters to configure the RxPdus to be verified by the SecOC module.

136 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Parameter Name Multiplicity ECUC ID**

[SecOCAuthDataFreshnessLen](#page-136-1) 0..1 [\[ECUC\\_SecOC\\_00082\]](#page-136-2) [SecOCAuthDataFreshnessStartPosition](#page-136-0) 0..1 [\[ECUC\\_SecOC\\_00081\]](#page-136-3) [SecOCAuthenticationBuildAttempts](#page-137-1) 0..1 [\[ECUC\\_SecOC\\_00079\]](#page-137-2) [SecOCAuthenticationVerifyAttempts](#page-137-0) 0..1 [\[ECUC\\_SecOC\\_00080\]](#page-137-3) [SecOCAuthInfoTruncLength](#page-138-4) 1 [\[ECUC\\_SecOC\\_00095\]](#page-138-5) [SecOCClientServerVerificationStatusPropagationMode](#page-138-0) 1 [\[ECUC\\_SecOC\\_00113\]](#page-138-6) [SecOCDataId](#page-138-7) 1 [\[ECUC\\_SecOC\\_00014\]](#page-138-8) [SecOCDynamicRuntimeLengthHandling](#page-139-0) 0..1 [\[ECUC\\_SecOC\\_00118\]](#page-139-1) [SecOCFreshnessValueId](#page-139-2) 1 [\[ECUC\\_SecOC\\_00021\]](#page-139-3) [SecOCFreshnessValueLength](#page-140-0) 1 [\[ECUC\\_SecOC\\_00015\]](#page-140-1) [SecOCFreshnessValueTruncLength](#page-140-2) 1 [\[ECUC\\_SecOC\\_00094\]](#page-140-3) [SecOCReceptionOverflowStrategy](#page-141-0) 1 [\[ECUC\\_SecOC\\_00076\]](#page-141-5) [SecOCReceptionQueueSize](#page-141-4) 0..1 [\[ECUC\\_SecOC\\_00077\]](#page-141-6) [SecOCUseAuthDataFreshness](#page-142-0) 1 [\[ECUC\\_SecOC\\_00083\]](#page-142-5) [SecOCVerificationStatusPropagationMode](#page-142-1) 1 [\[ECUC\\_SecOC\\_00046\]](#page-142-6) [SecOCRxAuthServiceConfigRef](#page-143-0) 1 [\[ECUC\\_SecOC\\_00048\]](#page-143-1) [SecOCRxPduMainFunctionRef](#page-143-2) 0..1 [\[ECUC\\_SecOC\\_00110\]](#page-143-3) [SecOCSameBufferPduRef](#page-143-4) 0..1 [\[ECUC\\_SecOC\\_00010\]](#page-143-5)

**Scope / Dependency** scope: local

<span id="page-135-0"></span>**10.2.7 SecOCRxPduProcessing**

**Parent Container** [SecOC](#page-123-2)

**Container Name** SecOCRxPduProcessing

c

**Processing** d

**Configuration Parameters**

**Included Parameters**

OC module to the PduR after the Mac was verified.

be the input to the Authenticator verification algorithm. If this container does not exist in the configuration the complete Authentic I-Pdu will be the input to the Authenticator verification

module from the PduR. For this Pdu the Mac verification is

**Included Containers**

**FreshnessLen** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**FreshnessStartPosition** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

c

c

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** SecOCAuthDataFreshnessLen **Parent Container** [SecOCRxPduProcessing](#page-135-1)

**Parameter Name** SecOCAuthDataFreshnessStartPosition

**Parent Container** [SecOCRxPduProcessing](#page-135-1)

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

[SecOCRxAuthenticPduLayer](#page-146-1) 1 This container specifies the Pdu that is transmitted by the Sec

[SecOCRxPduSecuredArea](#page-165-2) 0..1 This container specifies an area in the Authentic I-Pdu that will

algorithm. [SecOCRxSecuredPduLayer](#page-144-2) 1 This container specifies the Pdu that is received by the SecOC

<span id="page-136-1"></span>provided.

<span id="page-136-2"></span>**[ECUC\_SecOC\_00082] Definition of EcucIntegerParamDef SecOCAuthData**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-136-3"></span>**[ECUC\_SecOC\_00081] Definition of EcucIntegerParamDef SecOCAuthData**

**Description** This value determines the start position in bits (uint16) of the Authentic PDU that shall

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

137 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-136-0"></span>be passed on to the Freshness SWC. The bit counting is done according to TPS\_ SYST\_01068 and the bit ordering is done according to TPS\_SYST\_01069.

**Description** The length of the external authentic PDU data in bits (uint16).

<span id="page-137-1"></span>4

<span id="page-137-2"></span>**[ECUC\_SecOC\_00079] Definition of EcucIntegerParamDef SecOCAuthentication**

**Pre-compile time** X All Variants

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**VerifyAttempts** d

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** SecOCAuthenticationBuildAttempts

**Parameter Name** SecOCAuthenticationVerifyAttempts

**Parent Container** [SecOCRxPduProcessing](#page-135-1)

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

**Parent Container** [SecOCRxPduProcessing,](#page-135-1) [SecOCTxPduProcessing](#page-152-4)

**Description** This parameter specifies the number of authentication build attempts.

**Link time** –

**Post-build time** –

<span id="page-137-3"></span>**[ECUC\_SecOC\_00080] Definition of EcucIntegerParamDef SecOCAuthentication**

**Description** This parameter specifies the number of authentication verify attempts that are to be

**Link time** –

**Post-build time** –

138 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

<span id="page-137-0"></span>carried out when the verification of the authentication information failed for a given Secured I-PDU. If zero is set, then only one authentication verification attempt is done.

c

c

c

**BuildAttempts** d

<span id="page-138-5"></span>**[ECUC\_SecOC\_00095] Definition of EcucIntegerParamDef SecOCAuthInfoTrunc**

**Description** This parameter defines the length in bits of the authentication code to be included in

<span id="page-138-6"></span>**[ECUC\_SecOC\_00113] Definition of EcucEnumerationParamDef SecOCClient**

**Description** This parameter is used to determine the propagation of the verification status through the client/server interface to an SW-C.

<span id="page-138-8"></span>**[ECUC\_SecOC\_00014] Definition of EcucIntegerParamDef SecOCDataId** d

**Description** This parameter defines a unique numerical identifier for the Secured I-PDU.

<span id="page-138-7"></span>5

139 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Parent Container** [SecOCRxPduProcessing,](#page-135-1) [SecOCTxPduProcessing](#page-152-4)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-138-1"></span>BOTH Both "TRUE" and "FALSE" AuthenticationStatus

<span id="page-138-3"></span>NONE No Authentication Status for this PDU is provided to SW-C

<span id="page-138-2"></span>FAILURE\_ONLY Only "FALSE" Authentication Status is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-138-0"></span>is propagated to SW-C

propagated to SW-C

<span id="page-138-4"></span>the payload of the Secured I-PDU.

**Length** d

c

**Range**

c

**Parameter Name** SecOCAuthInfoTruncLength

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** SecOCDataId

**Multiplicity** 1

**Value Configuration Class**

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**ServerVerificationStatusPropagationMode** d

**Parent Container** [SecOCRxPduProcessing](#page-135-1)

**Type** EcucEnumerationParamDef

**Parameter Name** SecOCClientServerVerificationStatusPropagationMode

**Parent Container** [SecOCRxPduProcessing,](#page-135-1) [SecOCTxPduProcessing](#page-152-4)

4

<span id="page-139-1"></span>**[ECUC\_SecOC\_00118] Definition of EcucBooleanParamDef SecOCDynamicRun-**

**Description** Defines whether the length information for handling this received Pdu is taken from the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-139-3"></span>**[ECUC\_SecOC\_00021] Definition of EcucIntegerParamDef SecOCFreshness**

**Description** This parameter defines the Id of the Freshness Value. The Freshness Value might be a

<span id="page-139-2"></span>5

140 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

normal counter or a time value.

information during runtime.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-139-0"></span>configuration or from the actually provided length information during runtime. true: SecuredIPdu length information is taken from the actually provided length

false: SecuredIPdu length information is taken from parameter PduLength of the Pdu.

**Type** EcucIntegerParamDef

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** SecOCDynamicRuntimeLengthHandling

**Parent Container** [SecOCRxPduProcessing](#page-135-1)

**Type** EcucBooleanParamDef

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**timeLengthHandling** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 65535

**Parameter Name** SecOCFreshnessValueId

**Type** EcucIntegerParamDef

**Parent Container** [SecOCRxPduProcessing,](#page-135-1) [SecOCTxPduProcessing](#page-152-4)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**ValueId** d

c

4

<span id="page-140-1"></span>**[ECUC\_SecOC\_00015] Definition of EcucIntegerParamDef SecOCFreshness**

**Description** This parameter defines the complete length in bits of the Freshness Value. As long as

<span id="page-140-3"></span>**[ECUC\_SecOC\_00094] Definition of EcucIntegerParamDef SecOCFreshness**

**Description** This parameter defines the length in bits of the Freshness Value to be included in the

5

141 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-140-0"></span>the key doesn't change the counter shall not overflow. The length of the counter shall be determined based on the expected life time of the corresponding key and frequency

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-140-2"></span>payload of the Secured I-PDU. This length is specific to the least significant bits of the complete Freshness Counter. If the parameter is 0 no Freshness Value is included in

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**ValueTruncLength** d

**Value Configuration Class**

**Multiplicity** 1

**Range** 0 .. 64 **Default value** – **Post-Build Variant Value** true

**Type** EcucIntegerParamDef

**Range** 0 .. 64 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** SecOCFreshnessValueTruncLength

**Parent Container** [SecOCRxPduProcessing,](#page-135-1) [SecOCTxPduProcessing](#page-152-4)

the Secured I-PDU.

**Scope / Dependency** scope: local

**Parameter Name** SecOCFreshnessValueLength

**Type** EcucIntegerParamDef

**Parent Container** [SecOCRxPduProcessing,](#page-135-1) [SecOCTxPduProcessing](#page-152-4)

of usage of the counter.

**Value Configuration Class**

**ValueLength** d

c

c

dependency: SecOCFreshnessCounterTxLength <= SecOCFreshnessCounterLength

<span id="page-141-3"></span><span id="page-141-2"></span>QUEUE Subsequent received message will be queued REJECT Subsequent received message will be discarded

<span id="page-141-1"></span>REPLACE Subsequent received message will replace the

<span id="page-141-0"></span>currently processed message

4

<span id="page-141-5"></span>**[ECUC\_SecOC\_00076] Definition of EcucEnumerationParamDef SecOCRecep-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-141-6"></span>**[ECUC\_SecOC\_00077] Definition of EcucIntegerParamDef SecOCReception**

**Description** This parameter defines the queue size in case the overflow strategy for receiving PDUs

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

142 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Description** This parameter defines the overflow strategy for receiving PDUs

**Scope / Dependency** scope: local

**Parameter Name** SecOCReceptionOverflowStrategy

**Parent Container** [SecOCRxPduProcessing](#page-135-1)

**Type** EcucEnumerationParamDef

**Parameter Name** SecOCReceptionQueueSize **Parent Container** [SecOCRxPduProcessing](#page-135-1)

**Type** EcucIntegerParamDef

<span id="page-141-4"></span>is set to QUEUE.

**tionOverflowStrategy** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Range**

c

c

**QueueSize** d

<span id="page-142-5"></span>**[ECUC\_SecOC\_00083] Definition of EcucBooleanParamDef SecOCUseAuthData**

**Description** A Boolean value that indicates if a part of the Authentic-PDU shall be passed on to the

specify the bit position and length within the Authentic-PDU.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-142-6"></span>**[ECUC\_SecOC\_00046] Definition of EcucEnumerationParamDef SecOCVerifica-**

**Description** This parameter is used to describe the propagation of the status of each verification attempt from the SecOC module to SWCs.

143 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-142-0"></span>SWC that verifies and generates the Freshness. If it is set to TRUE, the values Sec OCAuthDataFreshnessStartPosition and SecOCAuthDataFreshnessLen must be set to

<span id="page-142-2"></span>BOTH Both "True" and "False" AuthenticationStatus is

<span id="page-142-3"></span>FAILURE\_ONLY Only "False" AuthenticationStatus is propagated to SWC

<span id="page-142-4"></span>NONE No AuthenticationStatus is propagated to SWC

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-142-1"></span>propagated to SWC

**Freshness** d

**Multiplicity** 1

**Value Configuration Class**

c

**Range**

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**tionStatusPropagationMode** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** SecOCVerificationStatusPropagationMode

**Parent Container** [SecOCRxPduProcessing](#page-135-1)

**Type** EcucEnumerationParamDef

**Parameter Name** SecOCUseAuthDataFreshness **Parent Container** [SecOCRxPduProcessing](#page-135-1)

**Type** EcucBooleanParamDef

<span id="page-143-1"></span>**[ECUC\_SecOC\_00048] Definition of EcucReferenceDef SecOCRxAuthService**

<span id="page-143-3"></span>**[ECUC\_SecOC\_00110] Definition of EcucReferenceDef SecOCRxPduMainFunc-**

**Description** Reference to the SecOC\_MainFunctionRx this PDU belongs to. Mandatory, if multiple

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This reference is used to collect Pdus that are using the same SecOC buffer.

**Link time** –

**Post-build time** –

<span id="page-143-4"></span>5

144 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-143-5"></span>**[ECUC\_SecOC\_00010] Definition of EcucReferenceDef SecOCSameBufferPdu**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-143-2"></span>main functions are defined.

<span id="page-143-0"></span>authentication. If PDUs with a dynamic length are used (e.g. CanTP or Dynamic Length PDUs) a MAC algorithm has to be chosen, that is not vulnerable to length

**Description** This reference is used to define which crypto service function is called for

extension attack (e.g. CMAC/HMAC).

**ConfigRef** d

**Multiplicity** 1

**Scope / Dependency**

c

c

**Ref** d

**tionRef** d

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parameter Name** SecOCSameBufferPduRef

**Parent Container** [SecOCRxPduProcessing,](#page-135-1) [SecOCTxPduProcessing](#page-152-4)

**Type** Reference to [SecOCSameBufferPduCollection](#page-134-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SecOCRxAuthServiceConfigRef **Parent Container** [SecOCRxPduProcessing](#page-135-1)

**Type** Symbolic name reference to CsmJob

**Parameter Name** SecOCRxPduMainFunctionRef **Parent Container** [SecOCRxPduProcessing](#page-135-1)

**Type** Reference to [SecOCMainFunctionRx](#page-132-1)

<span id="page-144-2"></span>module from the PduR. For this Pdu the Mac verification is

OC module from the PduR and a message linking between them. SecOCRxAuthenticPdu contains the original Authentic I-PDU, i.e. the secured data, and the SecOCRxCryptographicPdu contains the Authenticator, i.e. the actual Authentication

4

**[ECUC\_SecOC\_00041] Definition of EcucChoiceContainerDef SecOCRxSecured**

**Description** This container specifies the Pdu that is received by the SecOC module from the PduR. For this Pdu the Mac verification is provided.

[SecOCRxSecuredPdu](#page-144-3) 0..1 This container specifies the Pdu that is received by the SecOC

provided. [SecOCRxSecuredPduCollection](#page-148-1) 0..1 This container specifies two Pdus that are received by the Sec

<span id="page-144-3"></span>Information.

**[ECUC\_SecOC\_00069] Definition of EcucParamConfContainerDef SecOCRxSe-**

**Description** This container specifies the Pdu that is received by the SecOC module from the PduR. For this Pdu the Mac verification is provided.

145 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

**PduLayer** d

**No Included Parameters**

<span id="page-144-1"></span>**10.2.9 SecOCRxSecuredPdu**

**Container Name** SecOCRxSecuredPdu **Parent Container** [SecOCRxSecuredPduLayer](#page-144-2)

**Container Choices**

c

**curedPdu** d

**Configuration Parameters**

**Scope / Dependency** scope: local

<span id="page-144-0"></span>**10.2.8 SecOCRxSecuredPduLayer**

**Choice Container Name** SecOCRxSecuredPduLayer **Parent Container** [SecOCRxPduProcessing](#page-135-1)

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X All Variants

**Included Parameters**

**No Included Containers**

**LayerPduId** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**PduVerification** d

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** true

**Range** 0 .. 65535

**Scope / Dependency** scope: local

c

c

**Parameter Name Multiplicity ECUC ID**

nition below container [SecOCRxAuthenticPdu.](#page-150-3)

**Parameter Name** SecOCRxSecuredLayerPduId **Parent Container** [SecOCRxSecuredPdu](#page-144-3)

<span id="page-145-2"></span>Indication.

withAuto = true

**Parent Container** [SecOCRxSecuredPdu,](#page-144-3) [SecOCRxSecuredPduCollection](#page-148-1)

**Value Configuration Class Pre-compile time** X All Variants

**Parameter Name** SecOCSecuredRxPduVerification

**Type** EcucBooleanParamDef

[SecOCAuthPduHeaderLength](#page-145-1) 0..1 [\[ECUC\\_SecOC\\_00093\]](#page-150-1) [SecOCRxSecuredLayerPduId](#page-145-2) 1 [\[ECUC\\_SecOC\\_00043\]](#page-145-3) [SecOCSecuredRxPduVerification](#page-145-0) 1 [\[ECUC\\_SecOC\\_00092\]](#page-145-4) [SecOCRxSecuredLayerPduRef](#page-146-2) 1 [\[ECUC\\_SecOC\\_00042\]](#page-146-3)

<span id="page-145-1"></span>For parameter table [\[ECUC\\_SecOC\\_00093\]](#page-150-1) [SecOCAuthPduHeaderLength,](#page-150-2) see defi-

<span id="page-145-3"></span>**[ECUC\_SecOC\_00043] Definition of EcucIntegerParamDef SecOCRxSecured**

**Pre-compile time** X All Variants

**Description** PDU identifier assigned by SecOC module. Used by PduR for SecOC\_[If|Tp]Rx

**Link time** –

**Post-build time** –

<span id="page-145-4"></span>**[ECUC\_SecOC\_00092] Definition of EcucBooleanParamDef SecOCSecuredRx**

**Description** This parameter defines whether the signature authentication or MAC verification shall

5

146 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

Authentic I-PDU from the Secured I-PDU without verification.

<span id="page-145-0"></span>be performed on this Secured I-PDU. If set to false, the SecOC module extracts the

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

4

<span id="page-146-3"></span>**[ECUC\_SecOC\_00042] Definition of EcucReferenceDef SecOCRxSecuredLayer**

**[ECUC\_SecOC\_00044] Definition of EcucParamConfContainerDef SecOCRxAu-**

**Description** This container specifies the Pdu that is transmitted by the SecOC module to the PduR

147 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-146-1"></span>after the Mac was verified.

[SecOCPduType](#page-147-2) 1 [\[ECUC\\_SecOC\\_00075\]](#page-147-3) [SecOCRxAuthenticLayerPduId](#page-147-4) 1 [\[ECUC\\_SecOC\\_00102\]](#page-147-5) [SecOCRxAuthenticLayerPduRef](#page-147-6) 1 [\[ECUC\\_SecOC\\_00045\]](#page-147-7)

**Parameter Name Multiplicity ECUC ID**

<span id="page-146-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** SecOCRxSecuredLayerPduRef

**Parent Container** [SecOCRxSecuredPdu](#page-144-3) **Description** Reference to the global Pdu.

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-146-0"></span>**10.2.10 SecOCRxAuthenticPduLayer**

**Container Name** SecOCRxAuthenticPduLayer **Parent Container** [SecOCRxPduProcessing](#page-135-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**thenticPduLayer** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

c

**PduRef** d

<span id="page-147-3"></span>**[ECUC\_SecOC\_00075] Definition of EcucEnumerationParamDef SecOCPduType**

**Range** SECOC\_IFPDU SECOC\_IFPDU Interface communication API

**Link time** –

**Post-build time** –

<span id="page-147-5"></span>**[ECUC\_SecOC\_00102] Definition of EcucIntegerParamDef SecOCRxAuthentic**

**Description** PDU identifier assigned by SecOC module. Used by PduR for SecOC\_TpCancel

**Link time** –

**Post-build time** –

<span id="page-147-7"></span>**[ECUC\_SecOC\_00045] Definition of EcucReferenceDef SecOCRxAuthenticLayer**

<span id="page-147-6"></span>5

148 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-147-2"></span><span id="page-147-1"></span><span id="page-147-0"></span>SECOC\_TPPDU SECOC\_TPPDU Transport Protocol

communication API

**Parent Container** [SecOCRxAuthenticPduLayer,](#page-146-1) [SecOCTxAuthenticPduLayer](#page-155-4)

**Description** This parameter defines API Type to use for communication with PduR.

d

c

c

**PduRef** d

**Parameter Name** SecOCPduType

**Type** EcucEnumerationParamDef

**Parameter Name** SecOCRxAuthenticLayerPduId **Parent Container** [SecOCRxAuthenticPduLayer](#page-146-1)

**Parameter Name** SecOCRxAuthenticLayerPduRef **Parent Container** [SecOCRxAuthenticPduLayer](#page-146-1) **Description** Reference to the global Pdu.

**Type** EcucIntegerParamDef

<span id="page-147-4"></span>Receive.

withAuto = true

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** –

**Multiplicity** 1

**Post-Build Variant Value** true

**Type** Reference to Pdu

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

**LayerPduId** d

4

**[ECUC\_SecOC\_00067] Definition of EcucParamConfContainerDef SecOCRxSe-**

**Description** This container specifies two Pdus that are received by the SecOC module from the Pdu R and a message linking between them.

[SecOCRxAuthenticPdu](#page-150-3) 1 This container specifies the PDU (that is received by the SecOC

[SecOCRxCryptographicPdu](#page-149-1) 1 This container specifies the Cryptographic Pdu that is received

<span id="page-148-2"></span>For parameter table [\[ECUC\\_SecOC\\_00092\]](#page-145-4) [SecOCSecuredRxPduVerification,](#page-145-0) see

**[SWS\_SecOC\_CONSTR\_00265]** dWithin the same configured [SecOCRxPduPro](#page-135-1)[cessing](#page-135-1), if [SecOCReceptionOverflowStrategy](#page-141-0) is set to [QUEUE](#page-141-3), then [Sec-](#page-148-1)

149 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

[SecOCUseMessageLink](#page-162-1) 0..1 SecOC links an Authentic I-PDU and Cryptographic I-PDU

Authentication Information.

[SecOCSecuredRxPduVerification](#page-148-2) 1 [\[ECUC\\_SecOC\\_00092\]](#page-145-4)

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

definition below container [SecOCRxSecuredPdu.](#page-144-3)

[OCRxSecuredPduCollection](#page-148-1) shall have multiplicity of 0.c

<span id="page-148-1"></span>SecOCRxAuthenticPdu contains the original Authentic I-PDU, i.e. the secured data, and the SecOCRxCryptographicPdu contains the Authenticator, i.e. the actual

Header and the Authentic I-PDU.

by the SecOC module from the PduR.

Authentic I-PDU in the Cryptographic I-PDU.

module from the PduR) which contains the Secured I-PDU

together by repeating a specific part (Message Linker) of the

**Value Configuration Class**

**curedPduCollection** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Scope / Dependency** scope: local

<span id="page-148-0"></span>**10.2.11 SecOCRxSecuredPduCollection**

**Container Name** SecOCRxSecuredPduCollection **Parent Container** [SecOCRxSecuredPduLayer](#page-144-2)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_SecOC\_00064] Definition of EcucParamConfContainerDef SecOCRx**

**Description** This container specifies the Cryptographic Pdu that is received by the SecOC module

<span id="page-149-3"></span>**[ECUC\_SecOC\_00065] Definition of EcucIntegerParamDef SecOCRxCrypto-**

**Description** PDU identifier of the Cryptographic I-PDU assigned by SecOC module. Used by PduR

**Pre-compile time** X All Variants

<span id="page-149-2"></span>for SecOC\_IfRxIndication.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-149-5"></span>**[ECUC\_SecOC\_00066] Definition of EcucReferenceDef SecOCRxCryptographic**

<span id="page-149-4"></span>5

150 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-149-0"></span>**10.2.12 SecOCRxCryptographicPdu**

**Container Name** SecOCRxCryptographicPdu **Parent Container** [SecOCRxSecuredPduCollection](#page-148-1)

**Parameter Name** SecOCRxCryptographicPduId **Parent Container** [SecOCRxCryptographicPdu](#page-149-1)

**Parameter Name** SecOCRxCryptographicPduRef **Parent Container** [SecOCRxCryptographicPdu](#page-149-1) **Description** Reference to the global Pdu.

<span id="page-149-1"></span>from the PduR.

**Parameter Name Multiplicity ECUC ID**

[SecOCRxCryptographicPduId](#page-149-2) 1 [\[ECUC\\_SecOC\\_00065\]](#page-149-3) [SecOCRxCryptographicPduRef](#page-149-4) 1 [\[ECUC\\_SecOC\\_00066\]](#page-149-5)

**CryptographicPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**graphicPduId** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

c

c

**PduRef** d

4

**[ECUC\_SecOC\_00061] Definition of EcucParamConfContainerDef SecOCRxAu-**

**Description** This container specifies the PDU (that is received by the SecOC module from the Pdu

<span id="page-150-1"></span>**[ECUC\_SecOC\_00093] Definition of EcucIntegerParamDef SecOCAuthPdu**

**Parent Container** [SecOCRxAuthenticPdu,](#page-150-3) [SecOCRxSecuredPdu,](#page-144-3) [SecOCTxAuthenticPdu,](#page-159-2) [SecOCTx](#page-157-2)

**Description** This parameter indicates the length (in bytes) of the Secured I-PDU Header in the

5

151 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

Secured I-PDU. The length of zero means there's no header in the PDU.

<span id="page-150-3"></span>R) which contains the Secured I-PDU Header and the Authentic I-PDU.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

c

**thenticPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**HeaderLength** d

**Multiplicity** 0..1

**Range** 0 .. 4 **Default value** 0

c

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-150-0"></span>**10.2.13 SecOCRxAuthenticPdu**

**Container Name** SecOCRxAuthenticPdu

**Parent Container** [SecOCRxSecuredPduCollection](#page-148-1)

**Parameter Name** SecOCAuthPduHeaderLength

**Type** EcucIntegerParamDef

<span id="page-150-2"></span>[SecuredPdu](#page-157-2)

**Parameter Name Multiplicity ECUC ID**

[SecOCAuthPduHeaderLength](#page-150-2) 0..1 [\[ECUC\\_SecOC\\_00093\]](#page-150-1) [SecOCRxAuthenticPduId](#page-151-0) 1 [\[ECUC\\_SecOC\\_00062\]](#page-151-1) [SecOCRxAuthenticPduRef](#page-151-2) 1 [\[ECUC\\_SecOC\\_00063\]](#page-151-3)

4

<span id="page-151-1"></span>**[ECUC\_SecOC\_00062] Definition of EcucIntegerParamDef SecOCRxAuthentic**

**Description** PDU identifier of the Authentic I-PDU assigned by SecOC module. Used by PduR for

**Pre-compile time** X All Variants

<span id="page-151-0"></span>SecOC\_IfRxIndication.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-151-3"></span>**[ECUC\_SecOC\_00063] Definition of EcucReferenceDef SecOCRxAuthenticPdu**

152 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-151-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** SecOCRxAuthenticPduRef **Parent Container** [SecOCRxAuthenticPdu](#page-150-3) **Description** Reference to the global Pdu.

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parameter Name** SecOCRxAuthenticPduId **Parent Container** [SecOCRxAuthenticPdu](#page-150-3)

**Value Configuration Class**

c

c

c

**Ref** d

**PduId** d

module from the PduR. For this Pdu the Mac generation is

be the input to the Authenticator generation algorithm. If this container does not exist in the configuration the complete Authentic I-Pdu will be the input to the Authenticator generation

OC module to the PduR after the Mac was generated.

**[ECUC\_SecOC\_00012] Definition of EcucParamConfContainerDef SecOCTxPdu**

**Description** Contains the parameters to configure the TxPdus to be secured by the SecOC module.

[SecOCTxAuthenticPduLayer](#page-155-4) 1 This container specifies the Pdu that is received by the SecOC

provided. [SecOCTxPduSecuredArea](#page-163-2) 0..1 This container specifies an area in the Authentic I-Pdu that will

algorithm.

[SecOCTxSecuredPduLayer](#page-157-3) 1 This container specifies the Pdu that is transmitted by the Sec

<span id="page-152-3"></span>For parameter table [\[ECUC\\_SecOC\\_00079\]](#page-137-2) [SecOCAuthenticationBuildAttempts,](#page-137-1) see

<span id="page-152-1"></span>For parameter table [\[ECUC\\_SecOC\\_00095\]](#page-138-5) [SecOCAuthInfoTruncLength,](#page-138-4) see defini-

<span id="page-152-2"></span>For parameter table [\[ECUC\\_SecOC\\_00014\]](#page-138-8) [SecOCDataId,](#page-138-7) see definition below con-

153 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

definition below container [SecOCRxPduProcessing.](#page-135-1)

tion below container [SecOCRxPduProcessing.](#page-135-1)

tainer [SecOCRxPduProcessing.](#page-135-1)

[SecOCAuthenticationBuildAttempts](#page-152-3) 0..1 [\[ECUC\\_SecOC\\_00079\]](#page-137-2) [SecOCAuthInfoTruncLength](#page-152-1) 1 [\[ECUC\\_SecOC\\_00095\]](#page-138-5) [SecOCDataId](#page-152-2) 1 [\[ECUC\\_SecOC\\_00014\]](#page-138-8) [SecOCFreshnessValueId](#page-153-2) 1 [\[ECUC\\_SecOC\\_00021\]](#page-139-3) [SecOCFreshnessValueLength](#page-153-4) 1 [\[ECUC\\_SecOC\\_00015\]](#page-140-1) [SecOCFreshnessValueTruncLength](#page-153-0) 1 [\[ECUC\\_SecOC\\_00094\]](#page-140-3) [SecOCProvideTxTruncatedFreshnessValue](#page-153-1) 1 [\[ECUC\\_SecOC\\_00084\]](#page-153-5) [SecOCReAuthenticateAfterTriggerTransmit](#page-153-3) 1 [\[ECUC\\_SecOC\\_00103\]](#page-153-6) [SecOCTxPduUnusedAreasDefault](#page-154-0) 1 [\[ECUC\\_SecOC\\_00101\]](#page-154-1) [SecOCUseTxConfirmation](#page-154-2) 0..1 [\[ECUC\\_SecOC\\_00085\]](#page-154-3) [SecOCSameBufferPduRef](#page-154-4) 0..1 [\[ECUC\\_SecOC\\_00010\]](#page-143-5) [SecOCTxAuthServiceConfigRef](#page-155-1) 1 [\[ECUC\\_SecOC\\_00013\]](#page-155-5) [SecOCTxPduMainFunctionRef](#page-155-2) 0..1 [\[ECUC\\_SecOC\\_00111\]](#page-155-3)

<span id="page-152-0"></span>**10.2.14 SecOCTxPduProcessing**

**Parent Container** [SecOC](#page-123-2)

<span id="page-152-4"></span>**Container Name** SecOCTxPduProcessing

**Processing** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

<span id="page-153-2"></span>For parameter table [\[ECUC\\_SecOC\\_00021\]](#page-139-3) [SecOCFreshnessValueId,](#page-139-2) see definition

<span id="page-153-4"></span>For parameter table [\[ECUC\\_SecOC\\_00015\]](#page-140-1) [SecOCFreshnessValueLength,](#page-140-0) see defi-

<span id="page-153-0"></span>For parameter table [\[ECUC\\_SecOC\\_00094\]](#page-140-3) [SecOCFreshnessValueTruncLength,](#page-140-2) see

<span id="page-153-5"></span>**[ECUC\_SecOC\_00084] Definition of EcucBooleanParamDef SecOCProvideTx**

**Description** This parameter specifies if the Tx query freshness function provides the truncated

**Link time** –

**Post-build time** –

<span id="page-153-6"></span>**[ECUC\_SecOC\_00103] Definition of EcucBooleanParamDef SecOCReAuthenti-**

**Description** This parameter specifies if the authentication information of the Secured PDU is

<span id="page-153-1"></span>freshness info instead of generating this by SecOC In this case, SecOC shall add this

<span id="page-153-3"></span>updated after the successful transmission of a triggered transmission was confirmed. TRUE if the authentication information shall be updated after triggered transmission. FALSE if the authentication information shall not be updated after triggered

Note: This parameter should only be set to FALSE if the upper layer SecOC\_IfTransmit

have the same or a higher frequency than the SecOC\_TriggerTransmit calls.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

154 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

data to the Authentic PDU instead of truncating the freshness value.

**Pre-compile time** X All Variants

below container [SecOCRxPduProcessing.](#page-135-1)

**TruncatedFreshnessValue** d

**Multiplicity** 1

**cateAfterTriggerTransmit** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

c

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

nition below container [SecOCRxPduProcessing.](#page-135-1)

definition below container [SecOCRxPduProcessing.](#page-135-1)

**Parameter Name** SecOCProvideTxTruncatedFreshnessValue

**Parameter Name** SecOCReAuthenticateAfterTriggerTransmit

transmission.

**Parent Container** [SecOCTxPduProcessing](#page-152-4)

**Type** EcucBooleanParamDef

**Parent Container** [SecOCTxPduProcessing](#page-152-4)

**Type** EcucBooleanParamDef

VARIANT-POST-BUILD

<span id="page-154-1"></span>**[ECUC\_SecOC\_00101] Definition of EcucIntegerParamDef SecOCTxPduUnused**

**Description** The AUTOSAR SecOC module fills not used areas of a transmitted Secured Pdu or a

**Post-build time** –

<span id="page-154-3"></span>**[ECUC\_SecOC\_00085] Definition of EcucBooleanParamDef SecOCUseTxConfir-**

**Description** A Boolean value that indicates if the function SecOC\_SPduTxConfirmation shall be

**Link time** –

**Post-build time** –

<span id="page-154-4"></span>For parameter table [\[ECUC\\_SecOC\\_00010\]](#page-143-5) [SecOCSameBufferPduRef,](#page-143-4) see definition

155 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

<span id="page-154-2"></span>called for this PDU.

avoid undefined behavior.

<span id="page-154-0"></span>transmitted Cryptographic Pdu with this byte pattern. This attribute is mandatory to

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**AreasDefault** d

**Multiplicity** 1

**Value Configuration Class**

c

c

**mation** d

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

below container [SecOCRxPduProcessing.](#page-135-1)

**Value Configuration Class**

**Parameter Name** SecOCUseTxConfirmation **Parent Container** [SecOCTxPduProcessing](#page-152-4)

**Type** EcucBooleanParamDef

**Parameter Name** SecOCTxPduUnusedAreasDefault

**Parent Container** [SecOCTxPduProcessing](#page-152-4)

**Type** EcucIntegerParamDef

<span id="page-155-5"></span>**[ECUC\_SecOC\_00013] Definition of EcucReferenceDef SecOCTxAuthService**

<span id="page-155-3"></span>**[ECUC\_SecOC\_00111] Definition of EcucReferenceDef SecOCTxPduMainFunc-**

**Description** Reference to the SecOC\_MainFunctionTx this PDU belongs to. Mandatory, if multiple

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-155-4"></span>**Post-build time** –

**[ECUC\_SecOC\_00023] Definition of EcucParamConfContainerDef SecOCTxAu-**

**Description** This container specifies the Pdu that is received by the SecOC module from the PduR. For this Pdu the Mac generation is provided.

156 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-155-2"></span>main functions are defined.

<span id="page-155-1"></span>authentication. If PDUs with a dynamic length are used (e.g. CanTP or Dynamic Length PDUs) a MAC algorithm has to be chosen, that is not vulnerable to length

**Description** This reference is used to define which crypto service function is called for

extension attack (e.g. CMAC/HMAC).

**ConfigRef** d

**Multiplicity** 1

**Scope / Dependency**

c

c

**tionRef** d

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Scope / Dependency** scope: local

<span id="page-155-0"></span>**10.2.15 SecOCTxAuthenticPduLayer**

**Container Name** SecOCTxAuthenticPduLayer **Parent Container** [SecOCTxPduProcessing](#page-152-4)

**Multiplicity Configuration Class**

**Value Configuration Class**

**thenticPduLayer** d

**Configuration Parameters**

**Parameter Name** SecOCTxAuthServiceConfigRef **Parent Container** [SecOCTxPduProcessing](#page-152-4)

**Type** Symbolic name reference to CsmJob

**Parameter Name** SecOCTxPduMainFunctionRef **Parent Container** [SecOCTxPduProcessing](#page-152-4)

**Type** Reference to [SecOCMainFunctionTx](#page-133-2)

**Included Parameters**

**No Included Containers**

**LayerPduId** d

tainer [SecOCRxAuthenticPduLayer.](#page-146-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** SecOCTxAuthenticLayerPduId **Parent Container** [SecOCTxAuthenticPduLayer](#page-155-4)

**Parameter Name** SecOCTxAuthenticLayerPduRef **Parent Container** [SecOCTxAuthenticPduLayer](#page-155-4) **Description** Reference to the global Pdu.

c

c

c

**PduRef** d

**Parameter Name Multiplicity ECUC ID**

[SecOCPduType](#page-156-0) 1 [\[ECUC\\_SecOC\\_00075\]](#page-147-3) [SecOCTxAuthenticLayerPduId](#page-156-1) 1 [\[ECUC\\_SecOC\\_00026\]](#page-156-2) [SecOCTxAuthenticLayerPduRef](#page-156-3) 1 [\[ECUC\\_SecOC\\_00025\]](#page-156-4)

<span id="page-156-0"></span>For parameter table [\[ECUC\\_SecOC\\_00075\]](#page-147-3) [SecOCPduType,](#page-147-2) see definition below con-

<span id="page-156-2"></span>**[ECUC\_SecOC\_00026] Definition of EcucIntegerParamDef SecOCTxAuthentic**

**Description** PDU identifier assigned by SecOC module. Used by PduR for SecOC\_[If|Tp]Transmit.

<span id="page-156-1"></span>**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-156-4"></span>**[ECUC\_SecOC\_00025] Definition of EcucReferenceDef SecOCTxAuthenticLayer**

157 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-156-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

withAuto = true

OC module to the PduR after the Mac was generated. This Pdu

OC module to the PduR after the Mac was generated. Two separate Pdus are transmitted to the PduR: Authentic I-PDU and

contains the cryptographic information.

Cryptographic I-PDU.

**[ECUC\_SecOC\_00024] Definition of EcucChoiceContainerDef SecOCTxSecured**

**Description** This container specifies the Pdu that is transmitted by the SecOC module to the PduR

[SecOCTxSecuredPdu](#page-157-2) 0..1 This container specifies one Pdu that is transmitted by the Sec

[SecOCTxSecuredPduCollection](#page-159-1) 0..1 This container specifies the Pdu that is transmitted by the Sec

**[ECUC\_SecOC\_00070] Definition of EcucParamConfContainerDef SecOCTxSe-**

**Description** This container specifies one Pdu that is transmitted by the SecOC module to the PduR

158 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Parameter Name Multiplicity ECUC ID**

[SecOCAuthPduHeaderLength](#page-158-1) 0..1 [\[ECUC\\_SecOC\\_00093\]](#page-150-1) [SecOCTxSecuredLayerPduId](#page-158-2) 1 [\[ECUC\\_SecOC\\_00028\]](#page-158-3) [SecOCTxSecuredLayerPduRef](#page-158-4) 1 [\[ECUC\\_SecOC\\_00027\]](#page-158-5)

<span id="page-157-2"></span>after the Mac was generated. This Pdu contains the cryptographic information.

<span id="page-157-3"></span>after the Mac was generated.

<span id="page-157-0"></span>**10.2.16 SecOCTxSecuredPduLayer**

**Choice Container Name** SecOCTxSecuredPduLayer **Parent Container** [SecOCTxPduProcessing](#page-152-4)

**Container Name Multiplicity Scope / Dependency**

**PduLayer** d

**No Included Parameters**

<span id="page-157-1"></span>**10.2.17 SecOCTxSecuredPdu**

**Container Name** SecOCTxSecuredPdu **Parent Container** [SecOCTxSecuredPduLayer](#page-157-3)

**Container Choices**

c

**curedPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-158-1"></span>For parameter table [\[ECUC\\_SecOC\\_00093\]](#page-150-1) [SecOCAuthPduHeaderLength,](#page-150-2) see defi-

<span id="page-158-3"></span>**[ECUC\_SecOC\_00028] Definition of EcucIntegerParamDef SecOCTxSecured**

**Description** PDU identifier assigned by SecOC module. Used by PduR for confirmation (Sec OC\_[If|Tp]TxConfirmation) and for TriggerTransmit.

**Link time** –

**Post-build time** –

<span id="page-158-5"></span>**[ECUC\_SecOC\_00027] Definition of EcucReferenceDef SecOCTxSecuredLayer**

**[ECUC\_SecOC\_00071] Definition of EcucParamConfContainerDef SecOCTxSe-**

159 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-158-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

withAuto = true

<span id="page-158-2"></span>**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

nition below container [SecOCRxAuthenticPdu.](#page-150-3)

**Parameter Name** SecOCTxSecuredLayerPduId **Parent Container** [SecOCTxSecuredPdu](#page-157-2)

**LayerPduId** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**PduRef** d

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** SecOCTxSecuredLayerPduRef

**Parent Container** [SecOCTxSecuredPdu](#page-157-2) **Description** Reference to the global Pdu.

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-158-0"></span>**10.2.18 SecOCTxSecuredPduCollection**

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**curedPduCollection** d

OC module to the PduR) which contains the Secured I-PDU

together by repeating a specific part (Message Linker) of the

Authentic I-PDU in the Cryptographic I-PDU.

transmitted by the SecOC module to the PduR after the Mac was

**Container Name** SecOCTxSecuredPduCollection **Parent Container** [SecOCTxSecuredPduLayer](#page-157-3)

**Container Name Multiplicity Scope / Dependency**

**Configuration Parameters**

**No Included Parameters**

<span id="page-159-0"></span>**10.2.19 SecOCTxAuthenticPdu**

**Container Name** SecOCTxAuthenticPdu

**Parent Container** [SecOCTxSecuredPduCollection](#page-159-1)

nition below container [SecOCRxAuthenticPdu.](#page-150-3)

**Parameter Name Multiplicity ECUC ID**

[SecOCAuthPduHeaderLength](#page-159-3) 0..1 [\[ECUC\\_SecOC\\_00093\]](#page-150-1) [SecOCTxAuthenticPduId](#page-160-2) 1 [\[ECUC\\_SecOC\\_00055\]](#page-160-3) [SecOCTxAuthenticPduRef](#page-160-4) 1 [\[ECUC\\_SecOC\\_00056\]](#page-160-5)

**Included Containers**

c

**thenticPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Description** This container specifies the Pdu that is transmitted by the SecOC module to the PduR

[SecOCTxAuthenticPdu](#page-159-2) 1 This container specifies the PDU (that is transmitted by the Sec

generated.

[SecOCTxCryptographicPdu](#page-160-1) 1 This container specifies the Cryptographic Pdu that is

[SecOCUseMessageLink](#page-162-1) 0..1 SecOC links an Authentic I-PDU and Cryptographic I-PDU

**[ECUC\_SecOC\_00072] Definition of EcucParamConfContainerDef SecOCTxAu-**

**Description** This container specifies the PDU (that is transmitted by the SecOC module to the Pdu

<span id="page-159-3"></span>For parameter table [\[ECUC\\_SecOC\\_00093\]](#page-150-1) [SecOCAuthPduHeaderLength,](#page-150-2) see defi-

160 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-159-2"></span>R) which contains the Secured I-PDU Header and the Authentic I-PDU.

Authentic I-PDU and Cryptographic I-PDU.

<span id="page-159-1"></span>after the Mac was generated. Two separate Pdus are transmitted to the PduR:

Header and the Authentic I-PDU.

<span id="page-160-3"></span>**[ECUC\_SecOC\_00055] Definition of EcucIntegerParamDef SecOCTxAuthentic**

**Description** PDU identifier of the Authentic I-PDU assigned by SecOC module. Used by PduR for

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-160-5"></span>**[ECUC\_SecOC\_00056] Definition of EcucReferenceDef SecOCTxAuthenticPdu**

**[ECUC\_SecOC\_00073] Definition of EcucParamConfContainerDef SecOCTx**

**Description** This container specifies the Cryptographic Pdu that is transmitted by the SecOC module to the PduR after the Mac was generated.

161 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-160-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-160-1"></span>**Post-build time** X VARIANT-POST-BUILD

withAuto = true

<span id="page-160-2"></span>confirmation (SecOC\_IfTxConfirmation) and for TriggerTransmit.

**Pre-compile time** X All Variants

**PduId** d

c

c

**Ref** d

**Parameter Name** SecOCTxAuthenticPduId **Parent Container** [SecOCTxAuthenticPdu](#page-159-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**CryptographicPdu** d

**Configuration Parameters**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** SecOCTxAuthenticPduRef **Parent Container** [SecOCTxAuthenticPdu](#page-159-2) **Description** Reference to the global Pdu.

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-160-0"></span>**10.2.20 SecOCTxCryptographicPdu**

**Container Name** SecOCTxCryptographicPdu **Parent Container** [SecOCTxSecuredPduCollection](#page-159-1)

**Included Parameters**

**No Included Containers**

**graphicPduId** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** SecOCTxCryptographicPduRef **Parent Container** [SecOCTxCryptographicPdu](#page-160-1) **Description** Reference to the global Pdu.

c

c

c

**PduRef** d

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** SecOCTxCryptographicPduId **Parent Container** [SecOCTxCryptographicPdu](#page-160-1)

[SecOCTxCryptographicPduId](#page-161-0) 1 [\[ECUC\\_SecOC\\_00057\]](#page-161-1) [SecOCTxCryptographicPduRef](#page-161-2) 1 [\[ECUC\\_SecOC\\_00058\]](#page-161-3)

<span id="page-161-1"></span>**[ECUC\_SecOC\_00057] Definition of EcucIntegerParamDef SecOCTxCrypto-**

**Description** PDU identifier of the Cryptographic I-PDU assigned by SecOC module. Used by PduR

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-161-3"></span>**[ECUC\_SecOC\_00058] Definition of EcucReferenceDef SecOCTxCryptographic**

162 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-161-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

withAuto = true

<span id="page-161-0"></span>for confirmation (SecOC\_IfTxConfirmation) and for TriggerTransmit.

**Pre-compile time** X All Variants

**[ECUC\_SecOC\_00074] Definition of EcucParamConfContainerDef SecOCUse**

**Description** SecOC links an Authentic I-PDU and Cryptographic I-PDU together by repeating a

<span id="page-162-3"></span>**[ECUC\_SecOC\_00060] Definition of EcucIntegerParamDef SecOCMessageLink**

<span id="page-162-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

163 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-162-1"></span>specific part (Message Linker) of the Authentic I-PDU in the Cryptographic I-PDU.

**Parent Container** [SecOCRxSecuredPduCollection,](#page-148-1) [SecOCTxSecuredPduCollection](#page-159-1)

**Parameter Name Multiplicity ECUC ID**

[SecOCMessageLinkLen](#page-162-2) 1 [\[ECUC\\_SecOC\\_00060\]](#page-162-3) [SecOCMessageLinkPos](#page-163-1) 1 [\[ECUC\\_SecOC\\_00059\]](#page-163-3)

**Description** Length of the Message Linker inside the Authentic I-PDU in bits.

<span id="page-162-0"></span>**10.2.21 SecOCUseMessageLink**

**Container Name** SecOCUseMessageLink

**Parameter Name** SecOCMessageLinkLen **Parent Container** [SecOCUseMessageLink](#page-162-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**MessageLink** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Len** d

<span id="page-163-1"></span>The bit counting is done according to 01068 and the bit ordering is done according to

<span id="page-163-2"></span>Authenticator generation algorithm. If this container does not exist in the configuration the complete Authentic I-Pdu will be the input to the Authenticator generation algorithm.

<span id="page-163-3"></span>**[ECUC\_SecOC\_00059] Definition of EcucIntegerParamDef SecOCMessageLink**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_SecOC\_00086] Definition of EcucParamConfContainerDef SecOCTxPdu**

**Description** This container specifies an area in the Authentic I-Pdu that will be the input to the

**Parameter Name Multiplicity ECUC ID**

[SecOCSecuredTxPduLength](#page-164-2) 1 [\[ECUC\\_SecOC\\_00088\]](#page-164-3) [SecOCSecuredTxPduOffset](#page-164-1) 1 [\[ECUC\\_SecOC\\_00087\]](#page-164-4)

164 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Description** The position of the Message Linker inside the Authentic I-PDU in bits.

TPS\_SYST\_01069.

**Pos** d

c

**Parameter Name** SecOCMessageLinkPos **Parent Container** [SecOCUseMessageLink](#page-162-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SecuredArea** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

<span id="page-163-0"></span>**10.2.22 SecOCTxPduSecuredArea**

**Container Name** SecOCTxPduSecuredArea **Parent Container** [SecOCTxPduProcessing](#page-152-4)

<span id="page-164-3"></span>**[ECUC\_SecOC\_00088] Definition of EcucIntegerParamDef SecOCSecuredTxPdu**

**Description** This parameter defines the length (in bytes) of the area within the Pdu which shall be

<span id="page-164-4"></span>**[ECUC\_SecOC\_00087] Definition of EcucIntegerParamDef SecOCSecuredTxPdu**

**Description** This parameter defines the start position (offset in bytes) of the area within the Pdu

**[ECUC\_SecOC\_00089] Definition of EcucParamConfContainerDef SecOCRxPdu**

165 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-164-1"></span>which shall be secured

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Length** d

c

c

**Offset** d

**Parameter Name** SecOCSecuredTxPduLength **Parent Container** [SecOCTxPduSecuredArea](#page-163-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-164-0"></span>**10.2.23 SecOCRxPduSecuredArea**

**Value Configuration Class**

**SecuredArea** d

**Scope / Dependency** scope: local

**Parameter Name** SecOCSecuredTxPduOffset **Parent Container** [SecOCTxPduSecuredArea](#page-163-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

<span id="page-164-2"></span>secured

<span id="page-165-2"></span>Authenticator verification algorithm. If this container does not exist in the configuration the complete Authentic I-Pdu will be the input to the Authenticator verification algorithm.

**Container Name** SecOCRxPduSecuredArea **Parent Container** [SecOCRxPduProcessing](#page-135-1)

**Parameter Name** SecOCSecuredRxPduLength **Parent Container** [SecOCRxPduSecuredArea](#page-165-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** SecOCSecuredRxPduOffset **Parent Container** [SecOCRxPduSecuredArea](#page-165-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

c

c

**Offset** d

**Length** d

**Description** This container specifies an area in the Authentic I-Pdu that will be the input to the

**Parameter Name Multiplicity ECUC ID**

[SecOCSecuredRxPduLength](#page-165-1) 1 [\[ECUC\\_SecOC\\_00091\]](#page-165-3) [SecOCSecuredRxPduOffset](#page-165-0) 1 [\[ECUC\\_SecOC\\_00090\]](#page-165-4)

<span id="page-165-3"></span>**[ECUC\_SecOC\_00091] Definition of EcucIntegerParamDef SecOCSecuredRxPdu**

**Description** This parameter defines the length (in bytes) of the area within the Pdu which is secured

<span id="page-165-4"></span>**[ECUC\_SecOC\_00090] Definition of EcucIntegerParamDef SecOCSecuredRxPdu**

**Description** This parameter defines the start position (offset in bytes) of the area within the Pdu

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

166 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-165-0"></span>which is secured

<span id="page-165-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

167 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Scope / Dependency** scope: local

<span id="page-166-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in [\[4\]](#page-13-6).

c

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-167-0"></span>**A Annex A: Application hints for the development of**

The freshness value is provided to SecOC either by a SW-C or CD. SecOC specification provides the required interfaces to request the freshness value either for transmission or for reception of a Secured I-PDU and the required interfaces to propagate the information of a failed or successful transmission or reception. There are several ways

This chapter specifies four use cases ([\[UC\\_SecOC\\_00200\]](#page-167-3), [\[UC\\_SecOC\\_00201\]](#page-168-1), [\[UC\\_SecOC\\_00202\]](#page-170-1), [\[UC\\_SecOC\\_00203\]](#page-183-1)) that describe different ways how a fresh-

<span id="page-167-3"></span>**[UC\_SecOC\_00200]** dThe Software Component Freshness Value Manager (FVM)

The FV construction is based on Freshness Counters realized by means of individual

The FVM shall provide a Freshness Counter for each configured Freshness Value ID

When using a Freshness Counter instead of a Timestamp, the Freshness Counter is incremented prior to providing the authentication information to SecOC on the receiver

To properly ensure freshness, the Freshness Counter on both sides of the communi-

The Freshness Counter has to be incremented for each outgoing message that is intended to be recognized as an individual incoming message on the receiver side. On the receiver side, the MAC verification of each received message including the counter

The FVM shall increment the Freshness Counter corresponding to [SecOCFreshness-](#page-153-2)[ValueId](#page-153-2) by 1 (CNT ++) only if SecOC has started the transmission of the Secured

168 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-167-2"></span>**A.2 Freshness Value Based on Single Freshness Counter**

**SW-C Freshness Value Manager**

<span id="page-167-1"></span>**A.1 Overview of freshness value construction**

to construct and synchronize freshness value across ECUs.

shall provide the Freshness Value (FV) to SecOC.

cation channel should be incremented synchronically.

(parameter [SecOCFreshnessValueId](#page-153-2).

update shall be performed exactly once.

I-PDU by calling the PduR for further routing.

ness value shall be constructed.

message counters.c

**Construction**

side.

If the transmission of the Secured I-PDU has been cancelled before, FVM should not increment the Freshness Counter corresponding to [SecOCFreshnessValueId](#page-153-2).

Please note that when Freshness Counters are used as a FV, the FVM may allow the

The FVM module shall construct Freshness Verify Value (i.e. the Freshness Value to be used for Verification) and provide it to SecOC. In the event the complete Freshness Value is transmitted in the secured I-PDU, it needs to be verified that the constructed FreshnessVerifyValue is larger than the last stored notion of the Freshness Value. If it is not larger than the last stored notion of the Freshness Value, the FVM shall stop the

Otherwise, constructing the Authentication Verify Counter is defined as outlined by the

If (FreshnessValue parsed from Secured I-PDU > least significant bits of

If (SecOCFreshnessValueTruncLength = FreshnessValueLength)

FreshnessVerifyValue = FreshnessValue parsed from Secured I-PDU;

FreshnessValue corresponding to SecOCFreshnessValueId)

FreshnessVerifyValue = most significant bits of FreshnessValue corresponding to SecOCFreshnessValueId | FreshnessValue parsed

FreshnessVerifyValue = most significant bits of FreshnessValue corresponding to SecOCFreshnessValueId + 1 | FreshnessValue parsed

<span id="page-168-0"></span>**A.3 Freshness Value Based on Single Freshness Timestamp**

shall provide the Freshness Value (FV) to SecOC.

<span id="page-168-1"></span>**[UC\_SecOC\_00201]** dThe Software Component Freshness Value Manager (FVM)

The FV construction is based on Freshness Counters realized by means of Times-

169 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

usage of second Freshness Values.

verification and drop the Secured I-PDU.

**Verification of I-PDUs**

following pseudo code.

Attempts = 0;

Attempts = 0;

from payload;

from Secured I-PDU;

{

} Else {

{

} Else {

} }

tamps.c

The global synchronized time can be used as base for the Freshness Timestamp,. This global synchronized time will have the same value at the sender and all receivers. Therefore its value can be used as Freshness Value with the advantage that it does not necessarily need to be transmitted within the Secured PDU itself and it does not need

The FVM has to consider the resolution and precision of the used global time values.

Please note that when Freshness Timestamps are used as a FV, the FVM may allow

The SecOC module shall construct Freshness Verify Value (i.e. the Freshness Value to be used for Verification) and provide it to SecOC. In case of complete Freshness Value transmission, it needs to be verified that the constructed FreshnessVerifyValue is within the acceptance window defined by SecOCRxAcceptanceWindow. If it is not in that window, the SecOC module shall stop the verification and drop the Secured

Otherwise, constructing the Authentication Verify Value is defined as outlined by the

SecOCFreshnessValueId | FreshnessValue parsed from Secured I-PDU) < (max(0: (most significant bits of FreshnessValue corresponding to SecOCFreshnessValueId | least significant bits of FreshnessValue corresponding to SecOCFreshnessValueId) - SecOCRxAcceptanceWindow)))

FreshnessVerifyBaseValue = most significant bits of FreshnessValue

FreshnessVerifyBaseValue = most significant bits of FreshnessValue

170 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

If (SecOCFreshnessValueTruncLength = FreshnessValueLength)

corresponding to SecOCFreshnessValueId + 1;

corresponding to SecOCFreshnessValueId;

FreshnessVerifyValue = FreshnessValue parsed from Secured I-PDU;

If ((most significant bits of FreshnessValue corresponding to

to be transmitted for every sender and receiver individually.

**Resolution and precision of global time values**

the usage of an Acceptance Window mechanism.

**Source of global time values**

**Verification of I-PDUs**

following pseudo code.

Attempts = 0;

Attempts = 0;

I-PDU.

{

} Else {

{

} Else {

}

FreshnessVerifyValue = FreshnessVerifyUpperValue =

**requisite: Truncated Freshness Value)**

the precondition of truncated freshness value.c

slave (Sender / Receiver) ECU.

*Entity Description*

Sender ECU (Sender)

Receiver ECU (Receiver)

(FvMaster)

FV management master ECU

ment master methods.

parsed from Secured I-PDU;

}

FreshnessVerifyLowerValue = FreshnessVerifyBaseValue | FreshnessValue

<span id="page-170-0"></span>**A.4 Freshness Value Based on Multiple Freshness Counters (Pre-**

The Freshness Value Manager (FVM) (SW-C or CDD) provide the Freshness Value (FV) to SecOC. FVM supports a master-slave synchronization mechanism for FV in

The figure below shows the relationship between FV management master ECU and

<span id="page-170-2"></span>**Figure A.1: FvMaster Relationship Sender/Receiver ECU**

**Table A.1: FvMaster Relationship Sender/Receiver ECU**

FVM shall have a master synchronization function and a slave-transmission synchronization function. This will make it possible to implement the following two FV manage-

171 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

Receives the synchronization message (TripResetSyncMsg) from the FV management master ECU and constructs the freshness value required to send the Secured I-PDU.

Receives the synchronization message (TripResetSyncMsg) from the FV management master ECU and constructs the freshness value required to verify the received Secured

Sends the synchronization message (TripResetSyncMsg) to all of the sender and receiver

Sends a Secured I-PDU to the receiver ECU.

Receives a Secured I-PDU.

I-PDU.

ECUs.

<span id="page-170-1"></span>**[UC\_SecOC\_00202]** dConstruction of Freshness value from decoupled counters.

In this configuration, the system has only one FV management master ECU. For the system configuration and the entity list, see Figure [A.1](#page-170-2) and Table [A.1,](#page-0-0) respectively.

In this configuration, the system has multiple FV management master ECUs for the same number of sender ECUs. It means that a Sender ECU doubles as the FV management master entity ECU for secured I-PDUs which the Sender ECU manages. The system configuration and the entity list of the multi FV management master method are

<span id="page-171-0"></span>**Figure A.2: System Configuration for Multi FV Manager Master Method**

Receives the synchronization message(TripResetSyncMsg). **Table A.2: Entity List for Multi FV Manager Master Method**

A receiver ECU receives a synchronization message from a Sender ECU which sends secured I-PDUs which the receiver wants to get. If it receives messages from multiple sender ECUs, then it receives synchronization messages from the multiple sender

172 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

Sends the synchronization message (TripResetSyncMsg) to the receiver ECU.

Sends a Secured I-PDU to the receiver ECU.

Receives a Secured I-PDU.

1. Single FV management master method

2. Multi FV management master method

*Entity Description*

Sender ECU and FV management master ECU (Sender&FvMaster)

Receiver ECU (Receiver)

Note:

ECUs.

as follows.

Software Component FVM provides the FV to SecOC constructed from separate coun-

<span id="page-172-2"></span>**Figure A.3: Structure of FreshnessValue**

ECU. All of the sender and receiver ECUs maintain this value.

Counter transmission (inside SecOCFreshnessValueTxLength).

Message Counter transmission (outside SecOCFreshnessValueTxLength).

**Table A.3: Structure of Freshness Value**

173 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

for each secure message by the sender ECU.

from the lower end of the reset counter.

receiver ECU maintains this value.

configured by ResetCycle.

This counter is incremented in units of trips by the FV management master ECU. With the single FV management master method, the FV management master ECU sends a new TripCnt as the synchronization message (TripResetSyncMsg) to the sender ECU and receiver ECU. All the sender and receiver ECUs maintain this value. With the multi FV management master method, the sender ECU sends a new TripCnt as the synchronization message to the receiver ECU. The

This counter is incremented periodically by the FV management master ECU on the cycle

With the single FV management master method, the FV management master ECU sends a new ResetCnt as the synchronization message (TripResetSyncMsg) to the sender ECU and receiver

With the multi FV management master method, the sender ECU sends a new ResetCnt as the synchronization message to the receiver ECU. The receiver ECU maintains this value.

This counter is incremented with every message transmission by the sender ECU. It is managed

"MsgCntLower" refers to the range that is included in the truncated freshness value for Message

This flag is updated in synchronization with the reset counter. It is the ResetFlagLength(bit) value

"MsgCntUpper" refers to the range that is not included in the truncated freshness value for

<span id="page-172-0"></span>**A.4.1 Definition of Freshness Value**

<span id="page-172-1"></span>**A.4.1.1 Structure of Freshness Value**

ters in the following structure:

*Data Description*

Trip Counter (TripCnt)

Reset counter (ResetCnt)

Message counter

(MsgCnt)

Reset Flag (ResetFlag)

*Initial value Counter length*

Slave ECU: 0 MsgCntLength

TripCntLength Max 24 bit

ResetCntLength Max 24bit

ResetFlagLength

Max 48 bit

Max 2bit

maximum value. Under the erroneous situation such as miss-synchronous counter between FV master and slave around upper limit of trip counter, this window parameter would work effectively to recover the situation as a robustness. To understand further mechanism, see clause [A.4.1.2.](#page-173-0)

> FV management master ECU: 1 Slave ECU: 0

> FV management master ECU: 1 Slave ECU: 0

*Abbreviation Description*

ResetCycle Reset counter increment cycle TripCntLength Full length of the trip counter (bit) ResetCntLength Full length of the reset counter (bit) MsgCntLength Full length of the message counter (bit)

ResetFlagLength Length of the reset flag (bit)

*Counter Increment condition Initialization*

- When the FV management master ECU starts - On wakeup - On reset - When the power status changes: "IG-OFF=>IG-ON", incremented by 1

Incremented by 1 at regular time intervals (ResetCycle)

Increment 1 value for each message transmission

that their total length does not exceed 64 bits.

the lower end of the reset counter.)

-

Trip counter (TripCnt)

Reset counter (ResetCnt )

Message counter

(MsgCnt)

Reset Flag (ResetFlag)

ClearAcceptanceWindow Permissible range for a counter initialization when the trip counter reaches the

**Table A.4: Abbreviation of FVM variable**

<span id="page-173-0"></span>**A.4.1.2 Specification of counters used to construct Freshness Value**

*condition*

The increment conditions occur at the maximum value of the trip counter.

The trip counter is incremented or initialized.

The reset counter is incremented or initialized.

(It follows the reset counter, as it is the ResetFlagLength(bit) value from

**Table A.5: Behavior of counters used to construct freshness value**

Note: The Length of Freshness Value (SecOCFreshnessValueLength) cannot exceed 64 bits, so the lengths of each of the three counters (Trip Counter, Reset Counter, Message Counter) and reset flag must be adopted individually, to match this requirement

174 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-174-0"></span>**Figure A.4: Behavior example of freshness value (TripCnt, RstCnt, MsgCnt, ResetFlag)**

Figure [A.4](#page-174-0) shows an example of the case where "ResetFlagLength is 2 bits, and MsgCntLower is 2 bits". Be careful to design the counter values whose maximum is never

If each of the counters that constitute the freshness value reaches its maximum value, the following procedures are taken. In addition, the slave ECU notifies the upstream

[Reason] Even when one of the counters that constitute the freshness value reaches

[Reason] When any counter reaches its maximum value, replay attacks can no longer

When an increment condition of the trip counter occurs at the maximum value of the trip counter, the trip counter and the reset counter are returned to their initial values. The synchronization message is sent even after the trip counter is

When an increment condition of the reset counter occurs at the maximum value

of the reset counter, the reset counter is fixed to the maximum value.

175 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

module that the message counter value has reached the maximum value.

its maximum value, it may still be desirable to continue the communication.

reached in order to prevent attacks such as replay.

• At the maximum value of the trip counter

• At the maximum value of the reset counter

Note:

be detected.

1. FV management master ECU

returned to the initial value.

The synchronization message is sent even at the maximum value of the reset counter. Even though FV is still overflowed notifying to upper layer application or diagnostic system, there are some use case which wants to continue to communicate with other ECUs under limited circumstance. For the purpose of synchronization with the Slave ECU, FV Master is fixing the counter value on the upper limit to wait for re-sync from Slave ECU side, thus master ECU periodically try to

If both Conditions 1 and 2 below are established, the synchronization message

If the verification result is OK, the latest values of the trip counter and reset counter are updated with the received trip counter and reset counter values.

In addition, the previously sent value and previously received value of each

[Reason] This is to provide a permissible range (ClearAcceptanceWindow), taking into consideration cases where the trip counters of the FV management master ECU and slave ECU deviate from each other around the maximum value. The initial value of the trip counter in Condition 2 refers to the initial value of the FV

The sender ECU generates an authenticator by fixing the message counter to the

The receiver ECU verifies the authenticator by overwriting the message counter

The sender ECU generates an authenticator by fixing the message counter to the

176 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

send TripResetSyncMsg with fixed RstCnt until re-sync succeeds.

"Maximum value of the trip counter" - "ClearAcceptanceWindow"

≤ "Latest value of the trip counter maintained by the slave ECU"

≤ "Initial value of the trip counter" + "ClearAcceptanceWindow"

≤ "Trip counter value in the synchronization message"

is received and authenticator verification is performed.

• At the maximum value of the trip counter

counter are returned to the initial values.

≤ "Maximum value of the trip counter"

"Initial value of the trip counter"

management master ECU.

with the maximum value.

maximum value.

maximum value.

• At the maximum value of the reset counter

• At the maximum value of the message counter

2. Slave ECU

Condition 1:

Condition 2:

The receiver ECU verifies the authenticator by overwriting the message counter

The FV management master ECU and slave ECU handle the synchronization mes-

The message used to synchronize the trip counter with the reset counter is sent from the FV management master ECU to the slave ECU. It is desirable to use the same

**Figure A.5: Format of the synchronization message (TripResetSyncMsg)**

The FV management master ECU performs the following processes at ECU startup,

When the trip counter value cannot be read from the non-volatile memory, any failsafe value can be used as the trip counter and reset counter until the next trip counter

When the trip counter is incremented, the FV management master ECU stores the incremented value to the nonvolatile memory. It might be better that the trip counter is stored in secure flash to prevent from malicious manipulation as an option, using RAM buffering. However, storing the failsafe value into the non-volatile memory shall not be

177 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

• Obtain the trip counter value that is stored in the nonvolatile memory.

Set the trip counter to the initial value at the first startup.

with the maximum value.

Note:

<span id="page-176-0"></span>**A.4.2 Synchronization Message Format**

sages that comply with the following format.

message for the trip counter and reset counter.

<span id="page-176-1"></span>**A.4.3 Processing of FV Management Master**

• Set the reset counter to the initial value.

<span id="page-176-2"></span>**A.4.3.1 Processing of Initialization**

on wakeup or ECU reset.

update.

implemented.

Note:

Even when the trip counter changes from the maximum value to the initial value (see clause [A.4.1.2\)](#page-173-0), it is treated as an increment and is stored in the non-volatile memory.

The FV management master ECU sends the trip counter and reset counter that it manages to the slaveECU periodically (every ResetCycle). However, if they can be

**Figure A.6: Transmission Timing of Synchronization Message**

Software Component Freshness Value Manager [FVM] shall implement and store the

Latest Trip Counter value received successfully from FV

Latest Reset Counter value received successfully from FV

Before a Secured I-PDU is sent (when SecOC requests FV to be provided), it holds the value used in the transmission of the previous Secured I-PDU. After it is sent (when SecOC sends a notification of the transmission of the Secured I-PDU), the value is updated with the value

Freshness Value maintained for each message to be

The structure of FV is according to Figure [A.3.](#page-172-2)

Before a Secured I-PDU is received (when SecOC requests FV to be provided), it holds the value used for verification at the reception of the previous Secured I-PDU. After it is received (when SecOC sends a notification of successful MAC verification), the value is updated with the

**Table A.6: Design Value for Counter**

178 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

provided to SecOC for transmission.

value provided to SecOC for reception.

*Design Value Description Update condition*

management master ECU.

management master

Transmission message:

Reception message:

ECU

secured.

<span id="page-177-0"></span>**A.4.3.2 Sending of Synchronization Message**

sent at startup, it sends them immediately.

<span id="page-177-1"></span>**A.4.4 Processing of Slave ECUs**

following design values for counters:

Trip Counter (TripCnt)

Reset Counter (ResetCnt)

Freshness Value

(FV)

AUTOSAR CP R24-11

Successful reception of TripResetSyncMsg

Successful reception of TripResetSyncMsg

SecOC notification of the start of Secured I-PDU transmission or, SecOC notification of successful MAC verification

• Latest Trip Counter or Reset Counter refers to the values received from FV man-

• Previous Trip Counter, Reset Counter, Message Counter and Reset Flag refers to the individual freshness values used for previous authentication generation or

• Received Reset Flag or Message Counter refers to truncated freshness value

Reset Counter [ResetCnt] **Latest**

Message Counter [MsgCnt] **Previous**

Trip Counter and Reset Counter provided by FV management master ECU and stored

**Table A.7: Trip Counter and Reset Counter**

Freshness Value for each secured I-PDU that is provided to SecOC by FVM and it

Freshness Value [FV] For each secured message. It holds the value used for previous transmission or reception of a secured

**Table A.8: Freshness Value for each secured message**

The slave ECU performs the following processes at ECU startup, on wakeup or ECU

• Obtain the trip counter value that is stored in the non-volatile memory, and then

Set the initial value to the latest value of the trip counter at the first startup, or

• Set all the previously sent values and previously received values to the initial

The latest value of the trip counter has been saved in the non-volatile memory. Both latest and previous trip value in volatile memory are initialized based on the trip counter

179 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

when the trip counter value cannot be read from the non-volatile memory.

• Set the latest value of the reset counter to the initial value.

consists of Trip Counter, Reset Counter, Message Counter, Reset Flag.

used to build the Authentication Information as described by SecOC.

Trip Counter [TripCnt] **Latest**

Reset Counter [ResetCntPdu] **Previous**

<span id="page-178-0"></span>**A.4.4.1 Processing of Initialization**

set it to the latest value.

Explanation:

by FVM.

Trip Counter [TripCntPdu] **Previous**

I-PDU.

reset.

Note:

values.

agement master ECU

verification.

AUTOSAR CP R24-11

Reset Flag [ResetFlag] **Previous**

in the non-volatile memory. In this context, the previous value refers to the previously sent value for the sender ECU, or the previously received value for the receiver ECU.

When the synchronization message is received, the slave ECU performs the following

1. SecOC obtains the freshness value for verification from FVM. FVM compares the freshness value in the method described in [\[UC\\_SecOC\\_00200\]](#page-167-3), and constructs the freshness value for verification, because it is assumed that the trip counter value and reset counter value in the synchronization message (TripReset-

2. SecOC constructs the authentication data, which consists of "Message ID |

**Figure A.7: Example of Authentication Data Structure of Synchronization Message**

3. SecOC verifies the authenticator and notifies FVM of the verification result. If the verification result is OK, FVM updates the received trip counter value and reset counter value as the latest values. SecOC also notifies the application of the

4. If the verification result fails (NG), SecOC does not perform re-verification, but

When the trip counter is incremented, the application stores the incremented value to the non-volatile memory. It is preferable that the value is stored securely. However, storing the failsafe value into the non-volatile memory shall not be implemented. Even when the trip counter changes from the maximum value to the initial value (see clause

180 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

[A.4.1.2\)](#page-173-0), it is treated as an increment and is stored in the non-volatile memory.

received trip counter value and reset counter value.

notifies the application and discards the reception message.

<span id="page-179-0"></span>**A.4.4.2 Receiving of Synchronization Message**

processes to complete the synchronization process.

SyncMsg) are sent and received at full length.

Freshness value".

**(TripResetSyncMsg)**

Note:

<span id="page-180-0"></span>**A.4.4.3 Construction of Freshness Value for Transmission**

the freshness value for transmission according to Table [A.9.](#page-0-0)

<span id="page-180-1"></span>**A.4.4.4 Construction of Freshness Value for Reception**

1. Reset flag comparison (see Figure [A.10\)](#page-183-2)

2. Trip counter and reset counter comparison

3. Message counter (lower end) comparison

(2) Trip counter | reset counter comparison

Latest value = Previously received value

Trip Counter | Reset Construction of Freshness Value for Transmission

Counter comparison

Latest value= Previously sent value

Latest value 6= Previously sent value

connection.

previously sent value.

(1) Reset flag comparison

value = Received value

three results.

Format 1 Latest

tion Format

(\*1)

When SecOC requests to obtain the freshness value for transmission, FVM constructs

Previously sent value Previously sent value Previously sent value

\*1 - Compare the latest values and previously sent values of the trip counter and reset counter. The "|" symbol means a

**Table A.9: Construction of Freshness Value (FV) for Tx**

When SecOC sends a transmission start notification, FVM maintains the constructed freshness value for transmission (trip counter, reset counter, message counter) as the

When SecOC requests to obtain the freshness value for verification, FVM constructs the freshness value for verification according to Table [A.10,](#page-0-0) based on the following

Construc- Condition Construction of freshness value for verification

Trip Counter

Previously Received value

Reset Counter

Previously Received value

Message Counter (Upper) (\*1)

Previously Received value

Message Counter (Lower) (\*2)

Received value

(3) Message counter (lower end) comparison (\*3)

Previously received value < Received value (no carry)

5

181 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

Latest value Latest value Inittial Value +1 The

Trip Counter Reset Counter Message Counter Reset Flag

+1

AUTOSAR CP R24-11

The

ResetFlagLength(bit) value from the lower end of the reset counter (previously sent value)

ResetFlagLength(bit) value from the lower end of the reset counter (latest value)

Reset Counter

Previously Received value

Previously Received value

Previously Received value

Previously Received value

Previously Received value

Previously Received value

Previously Received value

Previously Received value

Previously Received value

Latest value+2

Latest value-2

Latest value+1

Latest value-1

Latest value

4

Trip Counter

Previously Received value

Previously Received value

Previously Received value

Previously Received value

Previously Received value

Previously Received value

Previously Received value

Previously Received value

Previously Received value

value

value

value

value

value

Construc- Condition Construction of freshness value for verification

(3) Message counter (lower end) comparison (\*3)

value >= Received value (with carry)

value < Received value (no carry)

value >= Received value (with carry)

value < Received value (no carry)

value >= Received value (with carry)

value < Received value (no carry)

value >= Received value (with carry)

value < Received value (no carry)

value >= Received value (with carry)

value Previously received

value Previously received

value Previously received

value Previously received

- Latest

- Latest

- Latest

- Latest

- Latest

(\*1) "Message counter (Upper)" refers to the range that is not included in the freshness value of the message counter for

(\*3) Compare the previously received value of the "message counter (Lower)" with the received value, and determine if carry

182 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

**Table A.10: Construction of Freshness Value (FV) for Rx**

(\*2) "Message counter (Lower)" refers to the range that is included in the freshness value of the message counter for

tion Format

Format 2

Format 3

Format 2

Format 3

Format 2

Format 3

Format 2

Format 3

Note:

transmission.

transmission.

was produced.

(1) Reset flag comparison

Format 3 Latest

Latest value-1 = Received value

Latest value+1 = Received value

Latest value-2 = Received value

Latest value+2 = Received value

(2) Trip counter | reset counter comparison

Format 2 Previously received

value > Previously received value

Format 1 Previously received

Latest value-1 = Previously received

Latest value-1 > Previously received value

Format 1 Previously received

Latest value+1 = Previously received

Latest value+1 > Previously received value

Format 1 Previously received

Latest value-2 = Previously received

Latest value-2 > Previously received value

Format 1 Previously received

Latest value+2 = Previously received

Latest value+2 > Previously received value

AUTOSAR CP R24-11

Message Counter (Lower) (\*2)

Received value

value

Received value

Received value

value

Received value

Received value

value

Received value

Received value

value

Received value

Received value

value

Message Counter (Upper) (\*1)

Previously received value+1

Previously Received value

Previously received value+1

Previously Received value

Previously received value+1

Previously Received value

Previously received value+1

Previously Received value

Previously received value+1

0 Received

0 Received

0 Received

0 Received

0 Received

The sequence for constructing the freshness value for verification, and the reset flag

<span id="page-182-0"></span>**Figure A.8: Construction Order of Freshness Value for Verification 1**

**Figure A.9: Construction Order of Freshness Value for Verification 2**

183 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

comparison method are as follows.

<span id="page-183-2"></span>**Figure A.10: Reset Flag Comparison Method**

SecOC uses the obtained freshness value for verification to construct authentication data and perform authenticator verification. If the verification result fails (NG), SecOC

re-constructs the freshness value for verification and performs re-verification.

value.

For the method of constructing the freshness value for verification, see Figure [A.8.](#page-182-0)

When SecOC sends a notification of the verification result (verification = OK), FVM maintains the constructed freshness value for verification as the previously received

<span id="page-183-0"></span>**A.5 Freshness Value Based on Multiple Freshness Counters (Pre-**

The Freshness Value Manager (FVM) (SW-C or CDD) provide the Freshness Value (FV) to SecOC. FVM supports a master-slave synchronization mechanism for FV in

The relationship between Sender ECU (and FV management master ECU) and Re-

**Table A.11: Entity List for Multi FV Manager Master Method**

The system has multiple FV management master ECUs for the same number of sender ECUs. It means that a Sender ECU doubles as the FV management master entity ECU

184 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

Sends a Secured I-PDU to the receiver ECU.

<span id="page-183-1"></span>**[UC\_SecOC\_00203]** dConstruction of Freshness value from decoupled counters.

**requisite: Complete Freshness Value)**

the precondition of complete freshness value.c

Receiver ECU Receives a Secured I-PDU.

for secured I-PDUs which the Sender ECU manages.

ceiver ECU is same as Figure [A.2.](#page-171-0)

Entity Description

Sender ECU and FV management master ECU

Compared with the Section [A.4,](#page-170-0) the synchronization message is not necessary be-

Software Component FVM provides the FV to SecOC constructed from separate coun-

Compared with the Section [A.4,](#page-170-0) the reset counter and the reset flag are not necessary because these are the measure against the gap of freshness value between Sender

<span id="page-184-2"></span>**Figure A.11: Structure of FreshnessValue**

Trip Counter This counter is incremented in units of trips by sender ECU as the FV management master

Message counter This counter is incremented with every message transmission by the sender ECU. It is managed for each secure message by the sender ECU. **Table A.12: Structure of Freshness Value**

ClearAcceptanceWindow Permissible range for a counter initialization when the trip counter reaches the

**Table A.13: Abbreviation of FVM variable**

185 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

ECU. It is managed by the sender ECU as the FV management master ECU and set for

maximum value. Under the erroneous situation such as miss-synchronous counter between sender ECU and receiver ECU around upper limit of trip counter, this window parameter would work effectively to recover the situation as

a robustness. To understand further mechanism, see clause [A.5.1.2.](#page-185-0)

cause the complete freshness value is transmitted and received.

ECU and Receiver ECU caused by the freshness value truncation.

each sender ECU.

TripCntLength Full length of the trip counter (bit) MsgCntLength Full length of the message counter (bit)

<span id="page-184-0"></span>**A.5.1 Definition of Freshness Value**

<span id="page-184-1"></span>**A.5.1.1 Structure of Freshness Value**

ters in the following structure:

*Data Description*

*Abbreviation Description*

Note:

Note:

Sender ECU: 1 Receiver ECU: 0

Sender ECU: 0 Receiver ECU: 0

<span id="page-185-0"></span>**A.5.1.2 Specification of counters used to construct Freshness Value**

The increment conditions occur at the maximum value of the

trip counter.

The trip counter is incremented or initialized.

**Table A.14: Behavior of counters used to construct freshness value**

Note: The Length of Freshness Value ([SecOCFreshnessValueLength](#page-153-4)) cannot exceed 64 bits, so the lengths of each of the two counters (Trip Counter, Message Counter) must be adopted individually, to match this requirement that their total length

If each of the counters that constitute the freshness value reaches its maximum value,

• Even when one of the counters that constitute the freshness value reaches its

• When any counter reaches its maximum value, replay attacks can no longer be

When the trip counter has reached the maximum value, notification is sent to the application that the counter value has reached the maximum. Also when the increment condition for the trip counter is met, the trip counter returns to its initial

A Secured I-PDU is sent even after the trip counter is returned to the initial value.

When the message counter has reached the maximum value, notification is sent to the application that the counter value has reached the maximum. Also, the

A Secured I-PDU is sent even after the message counter has reached the maxi-

message counter is fixed at the maximum value, and a MAC be generated.

186 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

maximum value, it may still be desirable to continue the communication.

Trip counter - When the sender ECU starts - On wakeup - On reset - When the power status changes: "IG-OFF=>IG-ON", incremented by 1

does not exceed 64 bits.

detected.

1. Sender ECU

value.

mum.

2. Receiver ECU

the following procedures are taken.

• At the maximum value of the trip counter

• At the maximum value of the message counter

Increment 1 value for each message transmission

Message counter

[Reason]

*Counter Increment condition Initialization condition Initial value Counter length*

AUTOSAR CP R24-11

TripCntLength Max 24 bit

MsgCntLength Max 48 bit

When the trip counter has reached the maximum value, notification is sent to the application that the counter value has reached the maximum. Also, if both conditions 1 and 2 below are met, when a Secured I-PDU is received, skip the

≤ "Trip counter (previously received value) corresponding to the [SecOCFresh-](#page-153-2)

[Reason] This is to provide a permissible range (ClearAcceptanceWindow), taking into consideration cases where the trip counters of the sender ECU and receiver ECU deviate from each other around the maximum value. The initial value of the trip counter in Condition 2 refers to the initial value of the sender ECU.

When the message counter has reached the maximum value, notification is sent to the application that the counter value has reached the maximum. Also, the message counter is overwritten with the maximum value, and the MAC be veri-

Software Component FVM on the sender ECU and the FV Management Master ECU

187 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

• At the maximum value of the trip counter

≤ "Maximum value of the trip counter"

≤ "Trip counter value in the Secured I-PDU"

• At the maximum value of the message counter

"Initial value of the trip counter"

Condition 1:

Condition 2:

fied.

verification of freshness value (see clause [A.5.3.2\)](#page-189-0).

"Maximum value of the trip counter" - "ClearAcceptanceWindow"

[nessValueId](#page-153-2) that was received and is stored by receiver ECU

≤ "Initial value of the trip counter" + "ClearAcceptanceWindow"

<span id="page-186-0"></span>**A.5.2 Processing of Sender ECU and FV Management Master ECU**

implements and stores the following design values for counters:

*Design Value Description Update condition*

The structure of FV is according to Figure [A.11.](#page-184-2)

Freshness Value maintained for each message to be

Before a Secured I-PDU is sent (when SecOC requests FV to be provided), it holds the value used in the transmission of the previous Secured I-PDU. After it is sent (when SecOC sends a notification of the transmission of the Secured I-PDU), the value is updated with the value

**Table A.15: Design Value for Counter**

The sender ECU performs the following processes at ECU startup, on wakeup or ECU

At initial startup, the latest value of the trip counter is set to the initial value.

When the trip counter value cannot be read from the non-volatile memory, any failsafe

When the trip counter is incremented, the sender ECU stores the incremented value to the non-volatile memory. It might be better that the trip counter is stored in secure flash to prevent from malicious manipulation as an option, using RAM buffering. However, storing the failsafe value into the non-volatile memory should not be implemented.

Compared with the Section [A.4,](#page-170-0) the Sender ECU itself manage the trip counter be-

Even when the trip counter changes from the maximum value to the initial value ( see clause [A.5.1.2\)](#page-185-0), it is treated as an increment and is stored in the non-volatile memory.

When SecOC requests to obtain the freshness value for transmission, FVM constructs

188 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

value can be used as the trip counter until the next trip counter update.

cause the Sender ECU doubles as the FV management master ECU.

<span id="page-187-1"></span>**A.5.2.2 Construction of Freshness Value for Transmission**

the freshness value for transmission according to Table [A.16.](#page-0-0)

• The trip counter stored in the non-volatile memory is retrieved and set as the

Trip Counter (latest value) Latest Trip Counter value that is incremented each initialization process.

Transmission message:

• Set the initial value to all previously sent values.

provided to SecOC for transmission.

secured.

<span id="page-187-0"></span>**A.5.2.1 Processing of Initialization**

Freshness Value (previously

sent value)

reset.

Note:

latest value.

AUTOSAR CP R24-11

Processing of initialization

SecOC notification of the start of Secured I-PDU

transmission

Trip Counter Message Counter

Latest value Inittial Value +1

**Table A.16: Construction of Freshness Value (FV) for Tx**

When SecOC sends a transmission start notification, FVM maintains the constructed freshness value for transmission (trip counter, message counter) as the previously sent

Software Component FVM on the Receiver ECU implements and stores the following

*Design Value Description Update condition*

The structure of FV is according to Figure [A.11.](#page-184-2)

Before a Secured I-PDU is received (when SecOC requests FV to be provided), it holds the value used for verification at the reception of the previous Secured I-PDU. After it is received (when SecOC sends a notification of successful MAC verification), the value is updated with the

**Table A.17: Design Value for Counter**

The receiver ECU performs the following processes at ECU startup, on wakeup or ECU

obtained in the corresponding trip counter (previously received value).

• Set all message counters (previously received value) to the initial value.

189 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

• The trip counter stored in the non-volatile memory is retrieved and set to the value

If not storing the trip counter into the non-volatile memory, the trip counter (previ-

At initial startup or when the trip counter cannot be read from the non-volatile memory, the trip counter (previously received value) is set to the initial value.

value provided to SecOC for reception.

Freshness Value maintained for each message to be

Previously sent value Previously sent value +1

*Trip Counter comparison Construction of Freshness Value for Transmission*

Latest value

Latest value

value.

= Previously sent value

6= Previously sent value

<span id="page-188-0"></span>**A.5.3 Processing of Receiver ECU**

<span id="page-188-1"></span>**A.5.3.1 Processing of Initialization**

secured.

Reception message:

ously received value) is set to the initial value.

design values for counters:

Freshness Value (previously

received value)

reset.

AUTOSAR CP R24-11

SecOC notification of successful MAC verification

• If using the list of previously-received freshness values, the above previously received value is treated as reference value and set tolerance value according to

It is assumed that the freshness value is initialized including the non-volatile memory

FVM constructs the freshness value for verification and compares the freshness value in the method described in [\[UC\\_SecOC\\_00200\]](#page-167-3), because the complete freshness

If there are multiple communication paths in using Ethernet communications, etc, the message frames may arrive out of sequence. The alternative method shown bellows

The freshness values that were stored up to this point are included in the list of previously-received freshness values. The reference value refers to the largest value among the freshness values that were stored up to this point. The tolerance value refers to the value for allowing reduction of the freshness value by taking into account

The receiver ECU checks its stored reference values and tolerance values for the list of previously-received freshness values against the freshness value (received value) of the Secured I-PDU to be verified, and perform the following procedures according

the verification of freshness value fails. The receiver ECU stops the verification

The receiver ECU checks its stored the list of previously-received freshness values against the freshness value (received value) of the Secured I-PDU to be verified, and

190 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

value (trip counter and message counter) is transmitted and received.

may be used, which is to prevent discarding if out of sequence.

the out of sequence. For details, refer to clause [A.5.3.3.](#page-190-0)

• When "reference value < received value",

• When "received value < tolerance value",

proceed to the Prosedure 2.

and drop the Secured I-PDU.

the verification of freshness value is successful.

• When "tolerance value ≤ received value ≤ reference value",

perform the following procedures according to the comparison result.

clause [A.5.3.3.](#page-190-0)

<span id="page-189-0"></span>**A.5.3.2 Verification of I-PDUs**

when key updating.

Prosedure 1:

Prosedure 2:

to the comparison result.

Note:

• When the received value is not found in the list of previously-received freshness

• When the received value is found in the list of previously-received freshness val-

the verification of freshness value fails. The receiver ECU stops the verification

**Figure A.12: Verification of freshness value**

When SecOC sends a notification of the verification result (verification is successful), the receiver ECU maintains the constructed freshness value for verification as the pre-

In case that the alternative method, which is to prevent discarding if out of sequence, is used, refers to the following specifications. There are two ways about list of previously-

When SecOC sends a notification of the verification result (verification is successful), the receiver ECU stores the freshness values used for MAC verification (trip counter and message counter) and updates the list of previously-received freshness values

The freshness values that were stored up to this point are included in the list of previously-received freshness values up to a quantity of ReceivedFreshnessValueList-Size by counting from the largest value. Among the values in the list of previouslyreceived freshness values, the largest value is used as the reference value, and the smallest value is used as the tolerance value. The list of previously-received freshness

191 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

the verification of freshness value is successful.

and drop the Secured I-PDU.

<span id="page-190-0"></span>**A.5.3.3 Successful verification of I-PDUs**

corresponding to the [SecOCFreshnessValueId](#page-153-2).

values does not store duplicate freshness values.

viously received value.

Specification 1:

received freshness values.

values,

ues,

When SecOC sends a notification of the verification result (verification is successful), the receiver ECU stores the freshness values used for MAC verification (trip counter and message counter) and updates the list of previously-received freshness values

Freshness values stored up to this point that are the tolerance values or more and reference value or less are included in the list of previously-received freshness values. Among the freshness values that were stored up to this point, the largest value is used as the reference value, and the "reference value - FreshnessValueToleranceWindow" is used as the tolerance value. The list of previously-received freshness values does

ReceivedFreshnessValueListSize is number of freshness values stored as previouslyreceived freshness values and its value range is from 1 to 255. FreshnessValueToleranceWindow is value for allowing reduction in freshness value and its value range is from 0 to 255. In principle, for the same freshness value occurs, it is treated as an error message in "Freshness value comparison", but cases where the same freshness

When the trip counter is incremented, the application may store the incremented value to the non-volatile memory. It is preferable that the value is stored securely. However, storing the failsafe value into the non-volatile memory should not be implemented.

Even when the trip counter changes from the maximum value to the initial value ( see clause [A.5.1.2](#page-185-0) ), it is treated as an increment and is stored in the non-volatile memory.

192 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

value is handled could occur when the message count is at the maximum value.

corresponding to the [SecOCFreshnessValueId](#page-153-2).

not store duplicate freshness values.

Specification 2:

Note:

Note:

<span id="page-192-0"></span>**B Not applicable requirements**

00472

These requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00004, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_-

193 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

00170, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00375, SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_BSW\_00388, SRS\_BSW\_- 00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_- 00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00405, SRS\_BSW\_00406, SRS\_BSW\_00409, SRS\_BSW\_- 00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00427, SRS\_BSW\_- 00428, SRS\_BSW\_00429, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00451, SRS\_BSW\_00452, SRS\_BSW\_- 00458, SRS\_BSW\_00461, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_-

**[SWS\_SecOC\_NA\_00999]**

d

AES) of crypto algorithm implemented by the crypto

crypto algorithm implemented by the crypto primitive.

secondary family of crypto algorithm implemented by the

The secondary family is needed for the specification of the hash algorithm for a signature check, e.g. using RSA.

authentication code to be included in the payload of the

re-synchronization attempts when a verification failed for a Secured I-PDU. If the value is zero, there will be no additional verification attempt to synchronize with a potentially better fitting Freshness Counter value. This attribute is only applicable if useFreshnessTimestamp is

<span id="page-193-0"></span>**C Mentioned Class Tables**

*Package* M2::AUTOSARTemplates::SystemTemplate::SecureCommunication *Note* This meta-class has the ability to represent a crypto primitive.

*Attribute Type Mult. Kind Note*

*Class* **SecureCommunicationAuthenticationProps**

*Class* **SecureCommunicationFreshnessProps**

*Note* Freshness properties used to configure SecuredIPdus. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Aggregated by* SecureCommunicationPropsSet.freshnessProps *Attribute Type Mult. Kind Note*

*Note* Authentication properties used to configure SecuredIPdus. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Aggregated by* SecureCommunicationPropsSet.authenticationProps *Attribute Type Mult. Kind Note*

<span id="page-193-4"></span>**Tags:** atp.recommendedPackage=CryptoPrimitives

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-193-1"></span>algorithmFamily String 0..1 attr This attribute represents a description of the family (e.g.

algorithmMode String 0..1 attr This attribute represents a description of the mode of the

**Table C.1: CryptoServicePrimitive**

PositiveInteger 0..1 attr This attribute defines the length in bits of the

**Table C.2: SecureCommunicationAuthenticationProps**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

primitive.

crypto primitive.

authenticated Pdu.

PositiveInteger 0..1 attr This attribute defines the number of Freshness Counter

FALSE.

5

194 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

<span id="page-193-2"></span>String 0..1 attr This attribute represents a further description of the

*Class* **CryptoServicePrimitive**

*Aggregated by* ARPackage.element

<span id="page-193-3"></span>algorithm Secondary Family

<span id="page-193-5"></span>authInfoTx Length

freshness CounterSync Attempts

period for the Freshness Timestamp. It holds a multiplication factor that specifies the concrete meaning of a Freshness Timestamp increment by one on basis of

Freshness Value. As long as the key doesn't change the counter shall not overflow. The length of the counter shall be determined based on the expected life time of the corresponding key and frequency of usage of the counter.

Value to be included in the payload of the Secured I-PDU. This length is specific to the least significant bits of the complete Freshness Counter. If the attribute is 0 no Freshness Value is included in the Secured I-PDU.

generated through individual Freshness Counters or by a Timestamps. The value is set to TRUE when Timestamps

4

PositiveInteger 0..1 attr This attribute defines a factor that specifies the time

PositiveInteger 0..1 attr This attribute defines the complete length in bits of the

PositiveInteger 0..1 attr This attribute defines the length in bits of the Freshness

Boolean 0..1 attr This attribute specifies whether the Freshness Value is

are used.

**Table C.3: SecureCommunicationFreshnessProps**

195 of 195 Document ID 654: AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

microseconds.

*Class* **SecureCommunicationFreshnessProps**

freshness TimestampTime PeriodFactor

<span id="page-194-0"></span>freshnessValue Length

<span id="page-194-1"></span>freshnessValue TxLength

useFreshness Timestamp