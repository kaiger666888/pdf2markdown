• Configurable interface added

• 2 Jobs Reference to Csm Encrypt added

• Editorial changes

changed

([\[ECUC\\_Mka\\_00074\]](#page-97-0), [\[ECUC\\_Mka\\_00075\]](#page-98-0))

• [\[CP\\_SWS\\_Mka\\_91019\]](#page-52-0), [\[CP\\_SWS\\_Mka\\_91024\]](#page-53-0), [\[CP\\_SWS\\_Mka\\_91031\]](#page-55-0), [\[CP\\_SWS\\_Mka\\_91032\]](#page-56-0), [\[CP\\_SWS\\_Mka\\_91033\]](#page-57-0), [\[CP\\_SWS\\_Mka\\_91001\]](#page-45-0), [\[CP\\_SWS\\_Mka\\_91014\]](#page-45-1),

[\[CP\\_SWS\\_Mka\\_91008\]](#page-38-0) revised

• [CP\_SWS\_Mka\_00303] removed

tables incorporated

8) incorporated

5

1 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

• Titles added to TraceItems

• CONC 710 (Deterministic

• Security event context data definition

Communication with TSN - Concept Part

• Description of return values modified

• Description of callback notifications is

**Document Title** Specification of MACsec Key

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1066

Agreement

**Document Change History**

• MKA Security Events incorporated

• Initial release

4

2 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

AUTOSAR Release Management

AUTOSAR Release Management

2023-11-23 R23-11

2022-11-24 R22-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[5.2 Indirect connection to EthDriver, EthSwitchDriver and EthTransceiver-](#page-11-0)

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Connection to Ethernet Interface \(EthIf\)](#page-10-1) . . . . . . . . . . . . . . . . . 11

[5.3 Connection to Crypto Service Manager \(CSM\)](#page-11-1) . . . . . . . . . . . . . . 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-14-0) 15

[7.1 Background and rationale](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Motivation](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.1 Functional components](#page-16-0) . . . . . . . . . . . . . . . . . . . . . 17 [7.2.1.1 Port Access Entity \(PAE\)](#page-16-1) . . . . . . . . . . . . . . . . 17 [7.2.1.2 MACsec Key Agreement Entity \(KaY\)](#page-17-0) . . . . . . . . . 18

[7.3 General Requirements](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.4 Limitations](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.4.1 Limitations on MKA Entity](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22 [7.5 Cryptographic requirements](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.6 Communication with MACsec Entity \(SecY\)](#page-23-0) . . . . . . . . . . . . . . . 24 [7.7 Configurable behavior of MKA](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . 25 [7.7.1 MKA behavior](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.7.2 MKA Error Handling](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27 [7.8 Error Classification](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.8.1 Development Errors](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . 28 [7.8.2 Runtime Errors](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.8.3 Production Errors](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.8.4 Extended Production Errors](#page-28-0) . . . . . . . . . . . . . . . . . . . 29 [7.8.4.1 MKA\\_E\\_TIMEOUT\\_INSTANCE](#page-28-1) . . . . . . . . . . . . 29 [7.8.4.2 MKA\\_E\\_KEY\\_NOT\\_PRESENT\\_INSTANCE](#page-29-0) . . . . . 30 [7.8.4.3 MKA\\_E\\_KEY\\_MISMATCH\\_INSTANCE](#page-29-1) . . . . . . . . 30 [7.8.4.4 MKA\\_E\\_ALGO\\_MISMATCH\\_INSTANCE](#page-30-0) . . . . . . . 31

[7.9 Security Events](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32

4 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

[Driver](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[8 API specification](#page-35-0) 36

[9 Sequence diagrams](#page-62-0) 63

5 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

[9.1 Communication initialization with MACsec](#page-63-0) . . . . . . . . . . . . . . . . 64 [9.2 Communication initialization with MACsec and Switch](#page-64-0) . . . . . . . . . 65

[8.1 Imported types](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2 Type definitions](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2.1 Mka\\_MacSecConfigType](#page-35-3) . . . . . . . . . . . . . . . . . . . . 36 [8.2.2 Mka\\_ValidateFramesType](#page-37-0) . . . . . . . . . . . . . . . . . . . . 38 [8.2.3 Mka\\_ConfidentialityOffsetType](#page-37-1) . . . . . . . . . . . . . . . . . 38 [8.2.4 Mka\\_Stats\\_Tx\\_SecYType](#page-38-1) . . . . . . . . . . . . . . . . . . . . 39 [8.2.5 Mka\\_Stats\\_Rx\\_SecYType](#page-38-2) . . . . . . . . . . . . . . . . . . . 39 [8.2.6 Mka\\_Stats\\_Tx\\_ScType](#page-39-0) . . . . . . . . . . . . . . . . . . . . . 40 [8.2.7 Mka\\_Stats\\_Rx\\_ScType](#page-40-0) . . . . . . . . . . . . . . . . . . . . . 41 [8.2.8 Mka\\_SakKeyPtrType](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . 42 [8.2.9 Mka\\_PermissiveModeType](#page-42-0) . . . . . . . . . . . . . . . . . . . 43 [8.2.10 Mka\\_Stats\\_SecYType](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . 43 [8.2.11 Mka\\_PaeStatusType](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.12 Mka\\_MkaStatusType](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . 45 [8.2.13 Mka\\_ConfigType](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.3 Function definitions](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.1 Mka\\_Init](#page-45-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.2 Mka\\_GetVersionInfo](#page-45-4) . . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.3 Mka\\_SetCknStatus](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . 47 [8.3.4 Mka\\_GetCknStatus](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.5 Mka\\_SetEnable](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.3.6 Mka\\_GetEnable](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.7 Mka\\_GetPaeStatus](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.8 Mka\\_SetPaePermissiveMode](#page-50-0) . . . . . . . . . . . . . . . . . . 51 [8.3.9 Mka\\_StartPae](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.3.10 Mka\\_GetMacSecStatistics](#page-52-1) . . . . . . . . . . . . . . . . . . . 53 [8.3.11 Mka\\_LinkStateChange](#page-52-2) . . . . . . . . . . . . . . . . . . . . . 53 [8.4 Callback notifications](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.4.1 Mka\\_GetMacSecStatisticsNotification](#page-53-2) . . . . . . . . . . . . . 54 [8.4.2 Mka\\_RxIndication](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.4.3 Mka\\_TxConfirmation](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . 56 [8.4.4 Mka\\_MacSecUpdateSecYNotification](#page-55-2) . . . . . . . . . . . . . 56 [8.4.5 Mka\\_MacSecAddTxSaNotification](#page-56-1) . . . . . . . . . . . . . . . 57 [8.4.6 Mka\\_MacSecAddRxSaNotification](#page-57-1) . . . . . . . . . . . . . . . 58 [8.5 Scheduled functions](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.5.1 Mka\\_MainFunction](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . 60 [8.6 Expected interfaces](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.6.1 Mandatory interfaces](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . 60 [8.6.2 Optional interfaces](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.6.3 Configurable interfaces](#page-61-0) . . . . . . . . . . . . . . . . . . . . . 62 [8.7 Service Interfaces](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62

[10 Configuration specification](#page-65-0) 66

[A Not applicable requirements](#page-110-0) 111

[B Change history of AUTOSAR traceable items](#page-111-0) 112

[lease R23-11](#page-111-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [B.1.1 Added Specification Items in R23-11](#page-111-2) . . . . . . . . . . . . . . 112 [B.1.2 Changed Specification Items in R23-11](#page-111-3) . . . . . . . . . . . . 112 [B.1.3 Deleted Specification Items in R23-11](#page-112-0) . . . . . . . . . . . . . 113 [B.1.4 Added Constraints in R23-11](#page-112-1) . . . . . . . . . . . . . . . . . . 113 [B.1.5 Changed Constraints in R23-11](#page-112-2) . . . . . . . . . . . . . . . . 113 [B.1.6 Deleted Constraints in R23-11](#page-112-3) . . . . . . . . . . . . . . . . . 113

[lease R24-11](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [B.2.1 Added Constraints in R24-11](#page-113-1) . . . . . . . . . . . . . . . . . . 114 [B.2.2 Changed Constraints in R24-11](#page-113-2) . . . . . . . . . . . . . . . . 114 [B.2.3 Deleted Constraints in R24-11](#page-113-3) . . . . . . . . . . . . . . . . . 114 [B.2.4 Added Specification Items in R24-11](#page-113-4) . . . . . . . . . . . . . . 114 [B.2.5 Changed Specification Items in R24-11](#page-120-0) . . . . . . . . . . . . 121 [B.2.6 Deleted Specification Items in R24-11](#page-120-1) . . . . . . . . . . . . . 121

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-111-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-113-0)

6 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

[10.1 How to read this chapter](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [10.2 Containers and configuration parameters](#page-65-2) . . . . . . . . . . . . . . . . . 66 [10.2.1 Mka](#page-65-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [10.2.2 MkaGeneral](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [10.2.3 MkaPaeConfiguration](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . 72 [10.2.4 MkaCryptoAlgoConfig](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . 77 [10.2.5 MkaCipherSuites](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . 82 [10.2.6 MkaPaeInstance](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . 83 [10.2.7 MkaPaeRxPdu](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [10.2.8 MkaPaeTxPdu](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [10.2.9 MkaKay](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [10.2.10 MkaKayParticipant](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . 96 [10.2.11 MkaKayDemEventParameterRefs](#page-103-0) . . . . . . . . . . . . . . . 104 [10.2.12 MkaSecurityEventRefs](#page-105-0) . . . . . . . . . . . . . . . . . . . . . 106 [10.3 Published Information](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 110

<span id="page-6-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module MKA.

This specification describes the functionality, API and the configuration for the AU-

7 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-8-3) AUTOSAR glossary].

CA Secure Connectivity Association CAK Secure Connectivity Association Key

KaY MAC Security Key Agreement Entity MACsec Media Access Control Security

MPDU MACsec Protocol Data Unit

SAI Secure Association Identifier SAK Secure Association Key SC Secure Channel

SCI Secure Channel Identifier SecTAG MAC Security TAG SecY MAC Security Entity SL Short Length

SSCI Short Secure Channel Identifier

TLV Tag-Length-Value

PAE Port Access Entity PN Packet Number

MKA MACsec Key Agreement protocol (IEEE Std 802.1X)

SA Secure Association or Source Address, as applicable

MKPDU MACsec Key Agreement Protocol Data Unit

**Abbreviation / Acronym: Description:** AN Association Number

DA Destination Address ICV Integrity Check Value

The glossary below includes acronyms and abbreviations relevant to the MKA module

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

8 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_MACsec

<https://tools.ietf.org/html/rfc3394>

<span id="page-8-2"></span>**3.2 Related specification**

which is also valid for MKA.

required specification for MKA.

<span id="page-8-5"></span>[3] Requirements on MACsec

(MAC) Security

Access Control

AUTOSAR provides

MKA.

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-8-4"></span>[2] General Specification of Basic Software Modules

<https://ieeexplore.ieee.org/document/8585421>

<https://ieeexplore.ieee.org/document/9018454>

<span id="page-8-8"></span>[6] Advanced Encryption Standard (AES) Key Wrap Algorithm

<span id="page-8-3"></span>[1] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-6"></span>[4] IEEE Standard for Local and metropolitan area networks-Media Access Control

<span id="page-8-7"></span>[5] IEEE Standard for Local and Metropolitan Area Networks–Port-Based Network

• a General Specification on Basic Software modules [\[2,](#page-8-4) SWS BSW General],

• a MACsec Requirements Specification [\[3,](#page-8-5) RS MACsec] which is also valid for

Thus, the specification [\[2,](#page-8-4) SWS BSW General] shall be considered as additional and

9 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-9-0"></span>**4 Constraints and assumptions**

This document does not cover the integration neither requirements of the MACsec

• Only participants authentication based on Connectivity Association pre-shared keys (CAKs) is supported. (EAP-TLS, EAP-IKEv2, and other variants are not

• Only MACsec between direct peers is supported (e.g. Point-to-Point configura-

• MACsec Cipher Suites is the only currently supported EAPoL-Announcement

• Dynamic Key Server election based on Key Server priority is not supported (Roles

Automotive systems require quicker start-up times for the devices connected to the on-board network, hence the protocol convergence time must be tuned accordingly.

10 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

The AUTOSAR MACsec implementation currently has the following limitations:

protocol as it is an IEEE published standard [\[4,](#page-8-6) IEEE 802.1AE-2018].

• Point-to-Multipoint configurations are not supported.

**–** Access Information → TLV Type 111

**–** NID → TLV Type 114

are set per configuration and fixed).

**–** KMD → Parameter set type 6

<span id="page-9-2"></span>**4.2 Applicability to car domains**

**–** Key Management Domain → TLV Type 113

**–** Distributed CAK → Parameter set type 5

**–** ICV Indicator → Parameter set type 255

• In-service upgrades with EAPoL-MKA frames are not supported.

The following EAPoL Announcements are currently not required:

• The following MKPDU Parameter sets are currently not required:

• Temporary suspension of MKA operation is not supported.

<span id="page-9-1"></span>**4.1 Limitations**

supported).

tions).

TLV.

<span id="page-10-0"></span>**5 Dependencies to other modules**

<span id="page-10-1"></span>**5.1 Connection to Ethernet Interface (EthIf)**

The MKA module and the EthIf are connected in order to:

• Provide MACsec specific parameters to the lower layers.

• Receive and send MKA messages.

ers (i.e. through the EthSM).

layers (e.g. through the Ethernet State Manager).

(e.g., in TCP/IP) are not started yet).

2. CSM:

SW Entity).

The MACsec Key Agreement (MKA) Module has interfaces with the following modules:

1. EthIf → To configure, control, and monitor the MACsec Entity (per SW or HW).

• Generate, encrypt, and decrypt session keys (SAKs).

• Protect outgoing MKA messages and validate incoming MKA messages.

• Orchestrate the Link-Up and Link-Down signaling of the interfaces for upper lay-

In case an Ethernet Interface is MACsec protected, it will use a specific MKA module instance to configure the MACsec Entities (HW or SW) for transmission and reception.

In case the MACsec protected Ethernet Interface is required to be ACTIVE by the EthSM, after the signaling of the physical Link-up from the specific transceiver or Switch port(*ETH\_MODE\_ACTIVE*), the EthIf will delegate the establishment of at least one Secure Channel with the communication peers, to the referred MKA instance. Once the MACsec Secure Channel is established and both participants can successfully receive and transmit, the Ethernet Interface will signal the Link-Up to the upper

During the lifetime of the established SCs, the MKA module will maintain them alive by communicating with the MACsec Entities through the Ethernet Interface module. That means, updating the SC specific parameters in the MACsec Entities (Phy, Switch, or

Detailed information: The trigger to the MKA module to start the MACsec SC establishment is done after the EthTrcv or EthSwt mode indication to ACTIVE and before indicating this state to the EthSM (that means, the EthSM will stay in the *ETHSM\_STATE\_WAIT\_TRCVLINK* state, as in this state the EthSM and the underlying EthIf is starting up the physical network interface, but the upper layer protocols

Once triggered, the MKA module can start the needed actions to establish a MACsec

11 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Secure Channel through the provided port. If MACsec is not configured in the port, the

<span id="page-11-0"></span>**5.2 Indirect connection to EthDriver, EthSwitchDriver and Eth-**

In case the MACsec Entity is offloaded to a HW device, the MKA module is indirectly connected to the EthDriver, EthSwitchDriver, and EthTranceiverDriver through the EthInterface. This connection is needed in order to establish, configure, and manage the needed MACsec Secure Channels. There are functions in the interface of the

Establishing a Secure Channel is done via the MACsec Key Agreement protocol, the MKA module will handle all protocol steps. These specific protocol datagrams are setup and organized by the MKA module. Thus, the MKA module provides via the existing function call the datagram to the Ethernet Interface, which then sends the datagram to the communication peer. This behavior is handled via a specific pair EtherType and message type, and is set via the interface. With this EtherType, the Ethernet Interface

The MKA module requires a connection to the cryptographic BSW modules of AU-TOSAR. This allows the MKA module to derive and use the needed keys and to interact with the cryptographic algorithms as specified in [\[5,](#page-8-7) IEEE-802.1X-2020] and [\[4,](#page-8-6)

For cryptographic usage, the MKA module needs following support from the BSW

• KDF (as described in [\[5,](#page-8-7) IEEE-802.1AE-2018] chapter 6.2.1) to derive ICK and

• AES-CMAC, which uses AES CMAC with 128bits, using ICK to generate and

• A function to generate random data (for SAK and Member Identifier).

• AES-KEYWRAP based on [\[6,](#page-8-8) RFC 3394] to encrypt keys for transmission.

12 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

EthDriver, EthSwitchDriver and EthTransceiverDriver for that purpose.

<span id="page-11-1"></span>**5.3 Connection to Crypto Service Manager (CSM)**

MKA module call will be skipped.

**TransceiverDriver**

will handle the datagram on Rx and Tx trace.

IEEE-802.1AE-2018].

KEK from CAK.

validate MKA message ICVs.

crypto:

[\[CP\\_SWS\\_Mka\\_00001\]](#page-17-2) [\[CP\\_SWS\\_Mka\\_00002\]](#page-17-3) [\[CP\\_SWS\\_Mka\\_00003\]](#page-18-0) [\[CP\\_SWS\\_Mka\\_00004\]](#page-18-1) [\[CP\\_SWS\\_Mka\\_00005\]](#page-18-2) [\[CP\\_SWS\\_Mka\\_00006\]](#page-18-3) [\[CP\\_SWS\\_Mka\\_00007\]](#page-19-0) [\[CP\\_SWS\\_Mka\\_00008\]](#page-19-1) [\[CP\\_SWS\\_Mka\\_00009\]](#page-19-2) [\[CP\\_SWS\\_Mka\\_00011\]](#page-20-0) [\[CP\\_SWS\\_Mka\\_00015\]](#page-21-2) [\[CP\\_SWS\\_Mka\\_00016\]](#page-21-3) [\[CP\\_SWS\\_Mka\\_00017\]](#page-21-4) [\[CP\\_SWS\\_Mka\\_00024\]](#page-23-1) [\[CP\\_SWS\\_Mka\\_00031\]](#page-25-1) [\[CP\\_SWS\\_Mka\\_00032\]](#page-25-2)

[\[CP\\_SWS\\_Mka\\_00001\]](#page-17-2) [\[CP\\_SWS\\_Mka\\_00002\]](#page-17-3) [\[CP\\_SWS\\_Mka\\_00006\]](#page-18-3) [\[CP\\_SWS\\_Mka\\_00008\]](#page-19-1) [\[CP\\_SWS\\_Mka\\_00011\]](#page-20-0) [\[CP\\_SWS\\_Mka\\_00024\]](#page-23-1)

[\[CP\\_SWS\\_Mka\\_00028\]](#page-24-4) [\[CP\\_SWS\\_Mka\\_00029\]](#page-25-3) [\[CP\\_SWS\\_Mka\\_00030\]](#page-25-4) [\[CP\\_SWS\\_Mka\\_00036\]](#page-26-1)

[\[CP\\_SWS\\_Mka\\_00003\]](#page-18-0) [\[CP\\_SWS\\_Mka\\_00004\]](#page-18-1)

[\[CP\\_SWS\\_Mka\\_00003\]](#page-18-0) [\[CP\\_SWS\\_Mka\\_00004\]](#page-18-1)

[\[CP\\_SWS\\_Mka\\_00304\]](#page-33-0) [\[CP\\_SWS\\_Mka\\_00305\]](#page-33-1) [\[CP\\_SWS\\_Mka\\_00306\]](#page-33-2) [\[CP\\_SWS\\_Mka\\_00307\]](#page-34-0)

<span id="page-12-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

Using MACsec on external communication links

Configure which Ethernet ports use

MACsec support for Adaptive AUTOSAR Platform

Configuration of unprotected traffic (for Software-based MACsec)

Configuration of unprotected traffic (for Hardware-based MACsec)

Support of Extended Packet Number

Validation function in software

support

MACsec

(XPN)

solution

MACsec Key Agreement Protocol

by this document.

<span id="page-12-9"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-1"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-2"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-3"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-10"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-12"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-4"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-5"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-8"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-6"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-13"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-14"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-7"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-15"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-16"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-11"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-17"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-18"></span>**[FO\_RS\_MACsec\_-**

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

**00017]**

**00018]**

**00019]**

**00020]**

**00021]**

**00022]**

The following tables reference the requirements specified in the documents listed in [Section](#page-8-2) [3.2](#page-8-2) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled

MACsec Protocol support [\[CP\\_SWS\\_Mka\\_00037\]](#page-24-1) [\[CP\\_SWS\\_Mka\\_00999\]](#page-110-1)

MACsec status control [\[CP\\_SWS\\_Mka\\_00026\]](#page-24-2) [\[CP\\_SWS\\_Mka\\_00027\]](#page-24-3)

MACsec Security Events [\[CP\\_SWS\\_Mka\\_00025\]](#page-23-2) [\[CP\\_SWS\\_Mka\\_00301\]](#page-31-1)

Support of integrity and confidentiality [\[CP\\_SWS\\_Mka\\_00008\]](#page-19-1)

MAC Security TAG [\[CP\\_SWS\\_Mka\\_00999\]](#page-110-1)

MACsec EtherType [\[CP\\_SWS\\_Mka\\_00999\]](#page-110-1)

Secure Channel Identifier (SCI) [\[CP\\_SWS\\_Mka\\_00999\]](#page-110-1)

Secure Data [\[CP\\_SWS\\_Mka\\_00999\]](#page-110-1)

Integrity Check Value (ICV) [\[CP\\_SWS\\_Mka\\_00034\]](#page-26-2)

Protect function in software solution [\[CP\\_SWS\\_Mka\\_00999\]](#page-110-1)

5

13 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

[\[CP\\_SWS\\_Mka\\_00037\]](#page-24-1)

[\[CP\\_SWS\\_Mka\\_00002\]](#page-17-3)

[\[CP\\_SWS\\_Mka\\_00036\]](#page-26-1)

[\[CP\\_SWS\\_Mka\\_00308\]](#page-34-1)

[\[CP\\_SWS\\_Mka\\_00008\]](#page-19-1)

[\[CP\\_SWS\\_Mka\\_00999\]](#page-110-1)

[\[CP\\_SWS\\_Mka\\_00016\]](#page-21-3) [\[CP\\_SWS\\_Mka\\_00033\]](#page-26-3)

[\[CP\\_SWS\\_Mka\\_00022\]](#page-23-3) [\[CP\\_SWS\\_Mka\\_00023\]](#page-23-4)

[\[CP\\_SWS\\_Mka\\_00006\]](#page-18-3) [\[CP\\_SWS\\_Mka\\_00022\]](#page-23-3)

[\[CP\\_SWS\\_Mka\\_00009\]](#page-19-2) [\[CP\\_SWS\\_Mka\\_00035\]](#page-26-4)

[\[CP\\_SWS\\_Mka\\_00309\]](#page-31-3) [\[CP\\_SWS\\_Mka\\_00310\]](#page-32-0) [\[CP\\_SWS\\_Mka\\_00311\]](#page-32-1) [\[CP\\_SWS\\_Mka\\_00312\]](#page-32-2)

[\[CP\\_SWS\\_Mka\\_00202\]](#page-29-3) [\[CP\\_SWS\\_Mka\\_00203\]](#page-30-1)

[\[CP\\_SWS\\_Mka\\_00202\]](#page-29-3) [\[CP\\_SWS\\_Mka\\_00203\]](#page-30-1)

4

Support of MKA Packets [\[CP\\_SWS\\_Mka\\_00001\]](#page-17-2) [\[CP\\_SWS\\_Mka\\_00008\]](#page-19-1)

Pre-shared key support [\[CP\\_SWS\\_Mka\\_00001\]](#page-17-2) [\[CP\\_SWS\\_Mka\\_00005\]](#page-18-2)

Key selection via CKN [\[CP\\_SWS\\_Mka\\_00001\]](#page-17-2) [\[CP\\_SWS\\_Mka\\_00005\]](#page-18-2)

Support of Key Encryption Key (KEK) [\[CP\\_SWS\\_Mka\\_00001\]](#page-17-2) [\[CP\\_SWS\\_Mka\\_00006\]](#page-18-3)

Validation function for ICVs [\[CP\\_SWS\\_Mka\\_00001\]](#page-17-2) [\[CP\\_SWS\\_Mka\\_00006\]](#page-18-3)

MKA rekey conditions [\[CP\\_SWS\\_Mka\\_00013\]](#page-20-2) [\[CP\\_SWS\\_Mka\\_00014\]](#page-20-3)

Generation function for ICVs [\[CP\\_SWS\\_Mka\\_00999\]](#page-110-1)

MACsec participants per link [\[CP\\_SWS\\_Mka\\_00015\]](#page-21-2)

MKA SC establishment retry phase [\[CP\\_SWS\\_Mka\\_00012\]](#page-20-1)

<span id="page-13-17"></span>**[RS\_Ids\_00810]** Basic SW security events [\[CP\\_SWS\\_Mka\\_00301\]](#page-31-1) [\[CP\\_SWS\\_Mka\\_00302\]](#page-31-2)

<span id="page-13-14"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[CP\\_SWS\\_Mka\\_00200\]](#page-28-2) [\[CP\\_SWS\\_Mka\\_00201\]](#page-29-2)

<span id="page-13-15"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[CP\\_SWS\\_Mka\\_00200\]](#page-28-2) [\[CP\\_SWS\\_Mka\\_00201\]](#page-29-2)

**Table 6.1: Requirements Tracing**

14 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

[\[CP\\_SWS\\_Mka\\_00006\]](#page-18-3)

[\[CP\\_SWS\\_Mka\\_00009\]](#page-19-2)

[\[CP\\_SWS\\_Mka\\_00009\]](#page-19-2)

[\[CP\\_SWS\\_Mka\\_00007\]](#page-19-0)

[\[CP\\_SWS\\_Mka\\_00034\]](#page-26-2)

[\[CP\\_SWS\\_Mka\\_00023\]](#page-23-4)

[\[CP\\_SWS\\_Mka\\_00999\]](#page-110-1)

[\[CP\\_SWS\\_Mka\\_00313\]](#page-33-3)

[\[CP\\_SWS\\_Mka\\_91035\]](#page-27-4)

[\[CP\\_SWS\\_Mka\\_91035\]](#page-27-4)

[\[CP\\_SWS\\_Mka\\_91035\]](#page-27-4)

**Requirement Description Satisfied by**

128 bits of key length

of key length

(ICK)

(KDF)

suites

<span id="page-13-16"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

Support of AES ciphers with at least

Support of AES ciphers with 256 bits

Support of Integrity Check Value Key

Support of Key Derivation Function

List of minimal supported cipher

Key Handling with combined HSM and MACsec functionality

Interframe gap configuration of

Modules shall check passed API

parameters for validity

Ethernet controller

<span id="page-13-0"></span>**[FO\_RS\_MACsec\_-**

<span id="page-13-1"></span>**[FO\_RS\_MACsec\_-**

<span id="page-13-2"></span>**[FO\_RS\_MACsec\_-**

<span id="page-13-7"></span>**[FO\_RS\_MACsec\_-**

<span id="page-13-8"></span>**[FO\_RS\_MACsec\_-**

<span id="page-13-3"></span>**[FO\_RS\_MACsec\_-**

<span id="page-13-5"></span>**[FO\_RS\_MACsec\_-**

<span id="page-13-6"></span>**[FO\_RS\_MACsec\_-**

<span id="page-13-9"></span>**[FO\_RS\_MACsec\_-**

<span id="page-13-4"></span>**[FO\_RS\_MACsec\_-**

<span id="page-13-18"></span>**[FO\_RS\_MACsec\_-**

<span id="page-13-13"></span>**[FO\_RS\_MACsec\_-**

<span id="page-13-19"></span>**[FO\_RS\_MACsec\_-**

<span id="page-13-12"></span>**[FO\_RS\_MACsec\_-**

<span id="page-13-10"></span>**[FO\_RS\_MACsec\_-**

<span id="page-13-11"></span>**[FO\_RS\_MACsec\_-**

**00023]**

**00024]**

**00025]**

**00027]**

**00028]**

**00029]**

**00030]**

**00031]**

**00032]**

**00033]**

**00034]**

**00035]**

**00036]**

**00037]**

**00038]**

**00039]**

<span id="page-14-0"></span>**7 Functional specification**

<span id="page-14-1"></span>**7.1 Background and rationale**

cluded in [\[3,](#page-8-5) RS\_MACsec] chapter 4.1.

MKA Module is responsible for:

sociation (CA).

established.

mation updated.

The MKA module supports:

tion.

(KaYs) which belong to an specific PAE.

<span id="page-14-2"></span>**7.2 Motivation**

A detailed description of the MACsec and MACsec Key Agreement protocols is in-

The aim of this document is to specify how to integrate the MKA Module in the

The purpose of the MACsec Key Agreement Module is to provide a method for discovering MACsec peers and negotiate the security keys needed to secure the link. The

• Identify and authenticate other partners belonging to the same Connectivity As-

• Configure and supply the parameters and cryptographic data to the MACsec Entity (per SW or HW) for the respective Secure Channel and Secure Associations

• Keep the established Secure Channel (SC) and Secure Association (SA) infor-

• Refresh keys for an specific Secure Channel to allow exchanging Secure Asso-

• The configuration, initialization, and maintenance of Port Access Entities (PAEs).

• The configuration, initialization, shutdown, and maintenance of MKA Entities

• The communication with other AUTOSAR Modules to initialize, update, and shut-

[Figure](#page-15-0) [7.1](#page-15-0) depicts the MACsec Key Agreement protocol parameter sets exchanged to establish a Secure Channel and finally enable MACsec protected secure communica-

15 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

ciation Keys (SAKs) without disrupting the communication channel.

down MACsec related parameters into the MACsec Entity (SecY).

The limitations of the referred IEEE standards are included in [Chapter](#page-9-0) [4.](#page-9-0)

Software Layered Architecture of the AUTOSAR Classic Platform.

• Generating (outgoing) and processing (incoming) MKPDUs.

<span id="page-15-0"></span>**Figure 7.1: fig: MACsec Key Agreement sequence with pre-shared key**

[Figure](#page-15-1) [7.2](#page-15-1) provides an architecture overview of the AUTOSAR MKA module in the

<span id="page-15-1"></span>**Figure 7.2: MKA module in the SW Architecture of AUTOSAR CP**

16 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Layered Software Architecture.

Based on the IEEE standards ([\[4,](#page-8-6) IEEE-802.1AE-2018] and [\[5,](#page-8-7) IEEE-802.1X-2020]), the system allows to configure, setup, and run integrity protected and/or encrypted data communication per Ethernet port. This implies that the architecture, specification, and the later implementation enables MACsec on each port when this is configured via AUTOSAR configuration. Additionally, this configuration is not only restricted towards ports. MACsec allows to "bypass" traffic based on EtherType or VLAN-ID. This means

The usage of MACsec will be statically configured in advance for the entities supporting the protocol, the configuration will be based on rules. This includes rules for determining the bypassed traffic. Since the bypassed traffic can be based on VLAN IDs, the handling of MACsec protected networks interacts with VLAN-based communication. Bypassed traffic is available as soon as a link-up of the transceiver occurs, while protected traffic needs to wait for MACsec and its Key-Agreement sequence to finish first.

The Ethernet Interface will behave different for protected and unprotected traffic. The Ethernet Interface (EthIf) sequence is modified in case the controller (and therefore

After receiving a Link-up indication from a MACsec protected port (which could be after a Switch), the Ethernet Interface will trigger the MKA Module to start the MKA Sequence for the corresponding port. Once the MKA module signals the success of the MKA sequence and therefore the proper configuration of MACsec on the port, the Link-Up is propagated to the upper layers (i.e., EthSM or others through the corresponding UL\_LinkStateChg method). This is essential to start the upper layer protocols (e.g.,

This applies as well in case Groups of Ports are defined for the respective network.

In the [\[5,](#page-8-7) IEEE-802.1X-2020] standard the Port Access Entity (PAE) describes the (SW) entity that controls an Ethernet port. This includes allowing traffic to flow or not to flow but also controlling the MACsec functionality based on the MACsec Key

[\[5,](#page-8-7) IEEE-802.1X-2020] defines port based authentication over EAP and, as a particular use case, the MACsec Key Agreement protocol over EAP. In the current version of this document, authentication over EAP is not supported and therefore only authentication

The PAE will take care of orchestrating the initialization and shutdown of MKA instances (defined in next section) and setting the status (enabled/disabled) of the physical or

17 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

virtual controlled port based on the feedback provided by the underlying KaYs.

EthSwt and/or EthTrcv) has to deal with a MACsec protected port.

SOME/IP-SD) as soon as the MACsec protected link is ready to be used.

that MACsec lets selected traffic pass unprotected.

<span id="page-16-0"></span>**7.2.1 Functional components**

Agreement protocol (MKA).

<span id="page-16-1"></span>**7.2.1.1 Port Access Entity (PAE)**

based on pre-shared CA Keys (CAKs) is relevant.

For a better understanding of the PAE structure, refer to [\[5,](#page-8-7) IEEE-802.1X-2020] chapter

Each PAE can have one or multiple MACsec Key Agreement participants (KaY partici-

Each KaY is responsible of recognizing peers which belong to the same CA, distribute and/or install SAKs, and keep the MACsec information up to date during the SC life-

The KaY handles the MKA protocol behavior, including the generation and process of MKPDUs, the control of the cipher suites to use and, the maintenance of the MACsec

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002,](#page-12-1) [FO\\_RS\\_MACsec\\_00003,](#page-12-2) [FO\\_RS\\_MACsec\\_-](#page-13-0)

dThe MKA Module shall implement the EAP-MKA protocol version 3 as specified in [\[5,](#page-8-7)

Note: The MKA Module should be modeled as described in [\[5,](#page-8-7) IEEE-802.1X-2020]

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002,](#page-12-1) [FO\\_RS\\_MACsec\\_00003,](#page-12-2) [FO\\_RS\\_MACsec\\_-](#page-12-3)

dThe MKA Module shall support 1 to n independent Port Access Entities (PAEs) run-

Note: Each physical (Switch port or transceiver) or virtual (MACsec per SW) port will

18 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

[MACsec\\_00029,](#page-13-3) [FO\\_RS\\_MACsec\\_00033](#page-13-4)

IEEE-802.1X-2020] chapter 9 and AUTOSAR Foundation [\[3,](#page-8-5) RS\_MACsec].c

[00023,](#page-13-0) [FO\\_RS\\_MACsec\\_00024,](#page-13-1) [FO\\_RS\\_MACsec\\_00025,](#page-13-2) [FO\\_RS\\_-](#page-13-3)

pants) depending on the CKNs assigned to the Port Access Entity.

related parameters of the MACsec Entity (SecY), including Keys (SAKs).

<span id="page-17-0"></span>**7.2.1.2 MACsec Key Agreement Entity (KaY)**

<span id="page-17-1"></span>**7.3 General Requirements**

<span id="page-17-2"></span>**[CP\_SWS\_Mka\_00001]**

<span id="page-17-3"></span>**[CP\_SWS\_Mka\_00002]**

*Status:* DRAFT

support 0 (No MACsec) or 1 PAE.

chapter 12.

*Status:* DRAFT

For the excluded parts please refer to [Section](#page-9-1) [4.1.](#page-9-1)

[00004](#page-12-3)

ning at the same time through different ports.c

12.

time.

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002,](#page-12-1) [FO\\_RS\\_MACsec\\_00007,](#page-12-4) [FO\\_RS\\_MACsec\\_-](#page-12-5)

dThe MKA Module shall support a list of VLANs to get MACsec bypassed per PAE (i.e.

The list of bypassed VLANs shall be provided per configuration ([MkaBypassVlan](#page-92-0)).c

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002,](#page-12-1) [FO\\_RS\\_MACsec\\_00007,](#page-12-4) [FO\\_RS\\_MACsec\\_-](#page-12-5)

dThe MKA Module shall support a list of EtherTypes to get MACsec bypassed per PAE

The list of bypassed EtherTypes shall be provided per configuration ([MkaBypas-](#page-91-0)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002,](#page-12-1) [FO\\_RS\\_MACsec\\_00024,](#page-13-1) [FO\\_RS\\_MACsec\\_-](#page-13-2)

dThe MKA Module shall support configuring 1 to n CKNs in an specific Port Access

Each configured CKN will start a parallel MACsec participant entity (i.e. [MkaKayPar-](#page-96-0)

Note: It is recommended to implement a configuration check to avoid duplicated CKNs

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002,](#page-12-1) [FO\\_RS\\_MACsec\\_00003,](#page-12-2) [FO\\_RS\\_MACsec\\_-](#page-13-2)

dAn MKA KaY participant ([MkaKayParticipant](#page-96-0)) shall not start transmitting or processing MKPDUs until its respective CAK is available and the derived keys (ICK and

19 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

[00025,](#page-13-2) [FO\\_RS\\_MACsec\\_00029,](#page-13-3) [FO\\_RS\\_MACsec\\_00030,](#page-13-5) [FO\\_RS\\_-](#page-13-4)

(i.e. per physical (Switch port or transceiver) or virtual (MACsec per SW) port).

Note: The MACsec bypassed traffic will be unprotected traffic through the port.

Note: The MACsec by-passed traffic will be unprotected traffic through the port.

per physical (Switch port or transceiver) or virtual (MACsec per SW) port).

<span id="page-18-0"></span>**[CP\_SWS\_Mka\_00003]**

<span id="page-18-1"></span>**[CP\_SWS\_Mka\_00004]**

<span id="page-18-2"></span>**[CP\_SWS\_Mka\_00005]**

<span id="page-18-3"></span>**[CP\_SWS\_Mka\_00006]**

KEK) are ready.c

*Status:* DRAFT

*Status:* DRAFT

[sEtherType](#page-91-0)).c

Entity (PAE).

*Status:* DRAFT

*Status:* DRAFT

[00008](#page-12-5)

[00008](#page-12-5)

[00025](#page-13-2)

Repeated CKNs shall be treated as one for an specific PAE.c

[MACsec\\_00033](#page-13-4)

[ticipant](#page-96-0)) through the mentioned PAE.

referred under the same [MkaKay](#page-91-1) instance.

<span id="page-19-0"></span>**[CP\_SWS\_Mka\_00007]**

<span id="page-19-1"></span>**[CP\_SWS\_Mka\_00008]**

*Status:* DRAFT

• Basic Parameter Set

c

c

2020].

*Status:* DRAFT

• Random Number Generator (RNG)

• Live Peer List → Parameter set type 1

• Potential Peer List → Parameter set type 2

• MACsec SAK Use → Parameter set type 3

• Distributed SAK → Parameter set type 4

• Announcement → Parameter set type 7

• XPN → Parameter set type 8

the ciphers supported by the other end.

<span id="page-19-2"></span>**[CP\_SWS\_Mka\_00009]**

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002,](#page-12-1) [FO\\_RS\\_MACsec\\_00031](#page-13-6)

dThe MKA Module shall support the following MKPDU Parameter sets:

• Key Derivation Function (KDF), see [\[5,](#page-8-7) IEEE-802.1X-2020] chapter 9.8.1.

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002,](#page-12-1) [FO\\_RS\\_MACsec\\_00003,](#page-12-2) [FO\\_RS\\_MACsec\\_-](#page-12-6)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002,](#page-12-1) [FO\\_RS\\_MACsec\\_00027,](#page-13-7) [FO\\_RS\\_MACsec\\_-](#page-13-8)

dThe MKA Module shall implement the EAPoL-MKA-Announcement with TLV type 112

Note: The MACsec cipher suite announcement serves for the Key Server to recognize

The EAPoL-Announcement TLV shall be transmitted as a parameter on an EAPoL-MKA Announcement Parameter Set as defined in Figure 11-15 of [\[5,](#page-8-7) IEEE-802.1X-

20 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

(MACsec cipher suites) as specified in [\[5,](#page-8-7) IEEE-802.1X-2020] chapter 11.12.3.c

[00028,](#page-13-8) [FO\\_RS\\_MACsec\\_00032](#page-13-9)

[00010,](#page-12-6) [FO\\_RS\\_MACsec\\_00017,](#page-12-7) [FO\\_RS\\_MACsec\\_00023](#page-13-0)

dThe MKA Module shall support generation of SAKs based on:

<span id="page-20-0"></span>**[CP\_SWS\_Mka\_00011]**

• Key Server = 0

<span id="page-20-1"></span>**[CP\_SWS\_Mka\_00012]**

<span id="page-20-2"></span>**[CP\_SWS\_Mka\_00013]**

*Status:* DRAFT

[MkaSakRekeyTimeSpan](#page-75-0)).c

<span id="page-20-3"></span>**[CP\_SWS\_Mka\_00014]**

receiving) exceeds:

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00038](#page-13-10)

40ms, 80ms, 160ms, 320ms, 500ms, 500ms, ...

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00039](#page-13-11)

Note: The time span is set per configuration.

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00039](#page-13-11)

dThe MKA Module shall support retry for the MKA sequence.

• Peer = 255

c

[lay](#page-74-1)).c

*Status:* DRAFT

[SERVER](#page-93-0) or [MKA\\_PEER](#page-93-1)) ([MkaRole](#page-93-2)).

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002,](#page-12-1) [FO\\_RS\\_MACsec\\_00003](#page-12-2)

dThe role of an MKA instance ([MkaKay](#page-91-1)) shall be set per configuration (i.e. [MKA\\_KEY\\_-](#page-93-0)

The Key Server priority shall be configurable ([MkaKeyServerPriority](#page-93-3)), in case it is

If an MKA KaY participant ([MkaKayParticipant](#page-96-0)) cannot successfully identify or successfully establish a SC with any participant in the link , it should retry the MKA sequence following a per configuration parametrized *retry base delay with Exponential Back-off* ([MkaRetryBaseDelay](#page-74-0)) until a *retry cyclic delay* ([MkaRetryCyclicDe-](#page-74-1)

Note: As an example, in case [MkaRetryBaseDelay](#page-74-0) = 0.02 and [MkaRetryCyclicDelay](#page-74-1) = 0.5, the retry sequence will be as follows 20ms,

dThe MKA Instances ([MkaKay](#page-91-1)) configured with the Key Server ([MKA\\_KEY\\_SERVER](#page-93-0)) role shall support re-keying distributed SAKs after a configurable time span [\(](#page-75-0)

dThe MKA Instances configured with the Key Server ([MKA\\_KEY\\_SERVER](#page-93-0)) role shall rekey distributed SAKs in case the packet number space of one direction (sending or

21 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

not specifically provided in configuration the following values shall be used:

• 0xC000 0000 for 32-bit PNs.

<span id="page-21-2"></span>**[CP\_SWS\_Mka\_00015]**

exactly one peer.c

<span id="page-21-0"></span>**7.4 Limitations**

<span id="page-21-3"></span>**[CP\_SWS\_Mka\_00016]**

802.1X-2020] chapter 8.c

<span id="page-21-4"></span>**[CP\_SWS\_Mka\_00017]**

*Status:* DRAFT

*Status:* DRAFT

<span id="page-21-1"></span>**7.4.1 Limitations on MKA Entity**

*Status:* DRAFT

c

• 0xC000 0000 0000 0000 for 64-bit PNs (XPN mode).

Note: This is required in the [\[5,](#page-8-7) IEEE-802.1X-2020] standard, chapter 9.8.

dEach MKA instance shall assume exactly two participants per link. Therefore, having

Note: This implies, that one must take the Key Server role and the other the peer role. This requirement permits a MKA instance to immediately continue with the MKA sequence after detecting and successfully authenticating another participant in the link

dThe MKA Module may support authentication based on EAP as detailed in [\[5,](#page-8-7) IEEE-

Note: Authentication based on EAP is not required as the mutual authentication of

dThe MKA Module shall support only one MKA Participant ([MkaKayParticipant](#page-96-0)) to

If one KaY participant is able to correctly establish a SC, the other started participants

22 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002,](#page-12-1) [FO\\_RS\\_MACsec\\_00037](#page-13-12)

An overview of non-supported features can be found in [Chapter](#page-9-0) [4.](#page-9-0)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002,](#page-12-1) [FO\\_RS\\_MACsec\\_00024](#page-13-1)

participants is achieved based on pre-shared Keys.

success per port (i.e. per PAE [MkaPaeInstance](#page-82-1)).

([MkaKayParticipant](#page-96-0)) of the same PAE shall give up.c

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002](#page-12-1)

which belongs to the same CA, avoiding start-up delays.

Note: As specified in [\[CP\\_SWS\\_Mka\\_00005\]](#page-18-2), a PAE instance can initiate 1 to n MKA participant instances ([MkaKayParticipant](#page-96-0)) but only one of them shall succeed configuring a Secure Channel in the port (Point-to-Multipoint architecture is not supported).

dThe MKA Module shall support the following Cipher suites to be configured in the

Note: The MKA Module shall support announcing and configuring the listed ciphers [\(](#page-81-1)

Detailed information can be found in [\[5,](#page-8-7) IEEE-802.1X-2020] Figure 11-12 and [\[4,](#page-8-6) IEEE-

dThe MKA Module shall support configuring 1 to 4 cipher suites per [MkaCryptoAl-](#page-76-1)

The [MkaMacSecCipherSuitePrio](#page-82-2) shall accept the value 1 to 4, being 1 the higher

Note: The [MkaMacSecCipherSuitePrio](#page-82-2) parameter shall be used by a [MkaKay-](#page-96-0)[Participant](#page-96-0) with [MkaRole](#page-93-2) = [MKA\\_KEY\\_SERVER](#page-93-0) to select the cipher suite to use for MACsec with the other participant within the common cipher suites supported (shared

The cryptographic operations like the derivation of MACsec keys and authentication

23 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

[goConfig](#page-76-1), each of them with an unique [MkaMacSecCipherSuitePrio](#page-82-2).

based on CAK pre-shared keys should be delegated to the CSM Module.

Note: For detailed information, refer to [\[5,](#page-8-7) IEEE-802.1X-2020] chapter 9.3.

with the EAPoL-MKA-Announcement "MACsec cipher suites").

<span id="page-22-0"></span>**7.5 Cryptographic requirements**

<span id="page-22-1"></span>**[CP\_SWS\_Mka\_CONSTR\_00019]**

MACsec Entity (either per SW or HW):

*Status:* DRAFT

c

• GCM-AES-128

• GCM-AES-256

• GCM-AES-XPN-128

• GCM-AES-XPN-256

[MkaMacSecCipherSuite](#page-81-1)).

802.1AE-2018] chapter 14.3.

*Status:* DRAFT

<span id="page-22-2"></span>**[CP\_SWS\_Mka\_CONSTR\_00020]**

priority and 4 the lowest priority.c

<span id="page-23-3"></span>**[CP\_SWS\_Mka\_00022]**

<span id="page-23-4"></span>**[CP\_SWS\_Mka\_00023]**

<span id="page-23-1"></span>**[CP\_SWS\_Mka\_00024]**

by means of the EthIf API.

related parameters.c

<span id="page-23-2"></span>**[CP\_SWS\_Mka\_00025]**

means of the EthIf API.c

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00009](#page-12-8)

answer to Diagnostics, and for monitoring.

*Status:* DRAFT

*Status:* DRAFT

from a HSM to a MACsec Entity (SecY).c

neither reused.c

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00029,](#page-13-3) [FO\\_RS\\_MACsec\\_00030](#page-13-5)

per proof manner to optimize the initialization time of the module.

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00029,](#page-13-3) [FO\\_RS\\_MACsec\\_00035](#page-13-13)

<span id="page-23-0"></span>**7.6 Communication with MACsec Entity (SecY)**

in lower layers or a HW implementation in a Phy or Switch.

This shall be achieved with the API specified in [Chapter](#page-35-0) [8.](#page-35-0)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002,](#page-12-1) [FO\\_RS\\_MACsec\\_00003](#page-12-2)

dDerived keys (specifically ICKs and KEKs) may get pre-calculated and stored in tam-

SAKs are implicitly excluded from this requirement. SAKs must not be pre-calculated

dIt shall be supported that Secure Association Keys (SAKs) can directly be installed

The MKA Module, and particularly a specific MKA Entity (KaY) running over a PAE, shall initialize and maintain a Secure Channel for MACsec over an specific MACsec Entity (SecY). The mentioned MACsec Entity can be a SW implementation of MACsec

dThe MKA Module shall propagate the MACsec Entity specific parameters as needed

This requirement applies for the initialization, shutdown and, maintenance of MACsec

dThe MKA Module shall collect the MACsec Entity (SecY) statistics when requested by

Note: Other modules may request port specific MACsec statistics in order to set DTCs,

24 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-24-1"></span>**[CP\_SWS\_Mka\_00037]**

<span id="page-24-2"></span>**[CP\_SWS\_Mka\_00026]**

initial configuration.c

<span id="page-24-3"></span>**[CP\_SWS\_Mka\_00027]**

<span id="page-24-4"></span>**[CP\_SWS\_Mka\_00028]**

*Status:* DRAFT

MKA module API.

*Status:* DRAFT

to *Never*).

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00001,](#page-12-9) [FO\\_RS\\_MACsec\\_00002](#page-12-1)

MacSecStatisticsCallbackNotification.([\[CP\\_SWS\\_Mka\\_91036\]](#page-61-2))c

<span id="page-24-0"></span>**7.7 Configurable behavior of MKA**

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00005](#page-12-10)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00005](#page-12-10)

The change shall apply in the next power cycle.

used from the next power cycle onwards.c

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00005](#page-12-10)

which the SAK is installed for Rx and Tx.

dWhen [Mka\\_GetMacSecStatistics](#page-52-3) is requested, it shall call the EthIf\_Mac-SecGetMacSecStatistics and it shall wait for the notification of [Mka\\_GetMacSec-](#page-53-3)[StatisticsNotification](#page-53-3), then it shall trigger the callback configured by MkaGet-

dThe status and behavior of a specific [MkaPaeInstance](#page-82-1) shall be configurable per

Note: In case the proposal from [\[5,](#page-8-7) IEEE-802.1X-2020] chapter 12.5 is used, the variable *useEAP* is currently not supported (that means, the value shall be per default set

dIt shall be possible to set the configuration of a specific PAE dynamically through the

If a configuration parameter (e.g. through [Mka\\_SetPaePermissiveMode](#page-50-1), [Mka\\_-](#page-46-1) [SetCknStatus](#page-46-1), or [Mka\\_SetEnable](#page-48-1)) is changed by means of the API, the original per configuration set value shall be ignored and the in NVRAM persisted value shall be

dIn case [MkaOnFailPermissiveMode](#page-83-0) == [MKA\\_PERMISSIVE\\_MODE\\_TIMEOUT](#page-83-1) and [MkaParticipantActivate](#page-96-1) == TRUE for a specific [MkaKayParticipant](#page-96-0), it shall

• MKA sequence did not succeed → The participants could not reach the state in

25 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

determine that the MKA has failed when all these conditions are met:

• MKA timeout ([MkaOnFailPermissiveModeTimeout](#page-84-0)) is exceeded.

If all these conditions are met, the error MKA\_E\_TIMEOUT shall be triggered.c

[siveModeTimeout](#page-84-0) parameter.

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00005](#page-12-10)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00005](#page-12-10)

<span id="page-25-3"></span>**[CP\_SWS\_Mka\_00029]**

<span id="page-25-4"></span>**[CP\_SWS\_Mka\_00030]**

ing conditions is met:

• After start up.

<span id="page-25-0"></span>**7.7.1 MKA behavior**

<span id="page-25-1"></span>**[CP\_SWS\_Mka\_00031]**

<span id="page-25-2"></span>**[CP\_SWS\_Mka\_00032]**

Operational function.c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002](#page-12-1)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002](#page-12-1)

the [Mka\\_LinkStateChange](#page-52-4) function.c

c

Note: The MKA timeout value is set per configuration with the [MkaOnFailPermis-](#page-84-0)

dThe MKA timer for [MkaOnFailPermissiveModeTimeout](#page-84-0) shall start counting after

dThe [MkaOnFailPermissiveModeTimeout](#page-84-0) value shall be reset if any of the follow-

• On the transition from LinkDown (*ETH\_MODE\_DOWN*) to LinkUp

dA MKA Entity (KaY) shall start the MKA sequence(s) through the referred EthIf [\(](#page-85-0) [MkaEthIfControllerRef](#page-85-0)) immediately after receiving the port link-up signal with

dA MKA Entity (KaY) shall signal the successful configuration of the MACsec protected port to the EthIf with the EthIf\_MacSecOperational or EthIf\_SwitchMacSec-

26 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

LinkUp (*ETH\_MODE\_ACTIVE*) of the referred physical or virtual port.c

(*ETH\_MODE\_ACTIVE*) of the referred physical or virtual port.

Note: A MKA Entity determines that the MACsec protected port is successfully configured as soon as MACsec protected frames can be transmitted and received from both

To ease complexity of the implementation, the MKA module may heal certain extended

dIf one or more CAKs referenced by [MkaCryptoCknCakKeyRef](#page-97-1) is/are not initialized,

dIf the verification of the ICV of MKPDUs or the unwrapping of keys fails for one or more CKNs because of a wrong key, MKA\_E\_KEY\_MISMATCH\_INSTANCE shall be

dIf the MKA peer only supports incompatible cipher suites,

dMKA\_E\_TIMEOUT\_INSTANCE, MKA\_E\_KEY\_NOT\_PRESENT\_INSTANCE, MKA\_E\_KEY\_MISMATCH\_INSTANCE, and MKA\_E\_ALGO\_MISMATCH\_INSTANCE shall be healed (set to "Pass"), when the error condition is not applicable anymore.c

Note: If an implementer chooses to not implement [\[CP\\_SWS\\_Mka\\_00036\]](#page-26-1), the men-

27 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

MKA\_E\_KEY\_NOT\_PRESENT\_INSTANCE shall be set to "Fail".c

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00020,](#page-12-11) [FO\\_RS\\_MACsec\\_00033](#page-13-4)

MKA\_E\_ALGO\_MISMATCH\_INSTANCE shall be set to "Fail".c

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00005,](#page-12-10) [FO\\_RS\\_MACsec\\_00006](#page-12-12)

tioned errors shall be healed on start-up of the MKA module.

Note: Also see CSM Return Code CRYPTO\_E\_KEY\_NOT\_AVAILABLE.

participants.

<span id="page-26-0"></span>**7.7.2 MKA Error Handling**

<span id="page-26-3"></span>**[CP\_SWS\_Mka\_00033]**

<span id="page-26-2"></span>**[CP\_SWS\_Mka\_00034]**

<span id="page-26-4"></span>**[CP\_SWS\_Mka\_00035]**

<span id="page-26-1"></span>**[CP\_SWS\_Mka\_00036]**

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00032](#page-13-9)

set to "Fail".c

*Status:* DRAFT

*Status:* DRAFT

production errors automatically at start-up.

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00024](#page-13-1)

Section "Error Handling" of the document [\[2\]](#page-8-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-27-4"></span>**[CP\_SWS\_Mka\_91035] Definiton of development errors in module Mka**

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-14) [SRS\\_BSW\\_00385,](#page-13-15) [SRS\\_BSW\\_00323](#page-13-16)

*Type of error Related error code Error value* MKA Component initiated with null configuration MKA\_E\_CFG\_NULL\_PTR 0x01 API called with invalid parameter value. MKA\_E\_INVALID\_PARAMETER 0x04 API called with a NULL pointer. MKA\_E\_PARAM\_POINTER 0x05 API called prior module is initialized. MKA\_E\_UNINIT 0x06

28 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-27-0"></span>**7.8 Error Classification**

the respective subsections below.

<span id="page-27-1"></span>**7.8.1 Development Errors**

*Status:* DRAFT

<span id="page-27-2"></span>**7.8.2 Runtime Errors**

There are no runtime errors.

<span id="page-27-3"></span>**7.8.3 Production Errors**

There are no production errors.

BSW modules.

d

c

<span id="page-28-0"></span>**7.8.4 Extended Production Errors**

<span id="page-28-2"></span>**[CP\_SWS\_Mka\_00200]**

*Detection Criteria:*

*Secondary Parameters:*

c

d

<span id="page-28-1"></span>**7.8.4.1 MKA\_E\_TIMEOUT\_INSTANCE**

*Upstream requirements:* [SRS\\_BSW\\_00385,](#page-13-15) [SRS\\_BSW\\_00337](#page-13-14)

*Error Name:* MKA\_E\_TIMEOUT\_INSTANCE

will be set.

Not Applicable

*Time Required:* The time to detect the error is linked to the

*Monitor Frequency:* Once after port's link-up per port.

*MIL illumination:* Not Applicable

*Short Description:* MKA timeout while negotiating with remote peer. *Long Description:* MKA timeout while negotiating with remote peer.

> In case [MkaOnFailPermissiveMode](#page-83-0) == [MKA\\_PERMISSIVE\\_MODE\\_TIMEOUT](#page-83-1) and

Fail If the PAE instance's

Pass If the PAE instance's

reached,

[MkaOnFailPermissiveMode](#page-83-0) and [MkaOnFailPermissiveModeTimeout](#page-84-0).

29 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

or

[MkaOnFailPermissiveModeTimeout](#page-84-0) is overflowed, the error

[MkaOnFailPermissiveMode](#page-83-0) ==

overflowed, the error will be set.

If the PAE instance's

the error is not set.

[MkaOnFailPermissiveMode](#page-83-0) == [MKA\\_PERMISSIVE\\_MODE\\_NEVER](#page-83-2)

[MkaOnFailPermissiveMode](#page-83-0) ==

reception SC with a peer before

[MKA\\_PERMISSIVE\\_MODE\\_TIMEOUT](#page-83-1), and the MkaKay could establish a transmission and

[MkaOnFailPermissiveModeTimeout](#page-84-0) is

[MKA\\_PERMISSIVE\\_MODE\\_TIMEOUT](#page-83-1) and [MkaOnFailPermissiveModeTimeout](#page-84-0) is

<span id="page-29-0"></span>**7.8.4.2 MKA\_E\_KEY\_NOT\_PRESENT\_INSTANCE**

*Upstream requirements:* [SRS\\_BSW\\_00385,](#page-13-15) [SRS\\_BSW\\_00337](#page-13-14)

*Error Name:* MKA\_E\_KEY\_NOT\_PRESENT\_INSTANCE

Kay Participants.

Not Applicable

*Short Description:* Necessary keys not present to initiate MKA negotiation. *Long Description:* Pre-shared keys (i.e. CAK, ICK or KEK) to start the MKA

sequence are not present in at least one of the active configured

Pass All Kay participants have the needed pre-shared

[MkaKayParticipant](#page-96-0) are not present.

Fail The pre-shared keys of an active

keys present.

<span id="page-29-2"></span>**[CP\_SWS\_Mka\_00201]**

*Detection Criteria:*

*Time Required:* 0.5

<span id="page-29-3"></span>**[CP\_SWS\_Mka\_00202]**

*Monitor Frequency:* once-per-trip *MIL illumination:* Not Applicable.

<span id="page-29-1"></span>**7.8.4.3 MKA\_E\_KEY\_MISMATCH\_INSTANCE**

*Upstream requirements:* [SRS\\_BSW\\_00385,](#page-13-15) [SRS\\_BSW\\_00337](#page-13-14)

*Error Name:* MKA\_E\_KEY\_MISMATCH\_INSTANCE

*Short Description:* MKA negotiation failed due to key mismatch with remote peer

*Long Description:* MKA negotiation failed due to key mismatch with remote peer

*Detection Criteria:* Fail A received MKPDU with matching CKN cannot

5

30 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

MKPDUs which distribute a matching CKN.

Triggered in case MKPDU cannot be validated for received

be successfully validated.

(MKPDUs ICV mismatch).

(MKPDUs ICV mismatch).

*Secondary Parameters:*

c

d

d

4

Not Applicable

*Time Required:* Not Applicable. *Monitor Frequency:* Continuous *MIL illumination:* Not Applicable.

<span id="page-30-0"></span>**7.8.4.4 MKA\_E\_ALGO\_MISMATCH\_INSTANCE**

*Upstream requirements:* [SRS\\_BSW\\_00385,](#page-13-15) [SRS\\_BSW\\_00337](#page-13-14)

*Error Name:* MKA\_E\_ALGO\_MISMATCH\_INSTANCE

remote peer.

remote peer.

Not Applicable

*Time Required:* Not Applicable. *Monitor Frequency:* Continuous *MIL illumination:* Not Applicable.

*Short Description:* MKA negotiation failed due to incompatible cipher suite with

*Long Description:* MKA Negotiation failed due to incompatible cipher suite with

cannot distribute neither install a valid SAK.

cipher suite.

31 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Secondary Parameters:*

<span id="page-30-1"></span>**[CP\_SWS\_Mka\_00203]**

*Detection Criteria:*

*Secondary Parameters:*

c

c

d

Pass All received MKPDUs with matching CKN are

Triggered in case the participants in the MKA communication do not support any MACsec cipher suite in common and therefore

Fail The KaY participants of a communication (local

Pass The KaY participants of a communication (local

MACsec cipher suites.

and remote) do not support a common MACsec

and remote) support one or more common

successfully validated.

<span id="page-31-0"></span>**7.9 Security Events**

*Status:* DRAFT

SEV\_MKA\_CIPHER\_SUITE\_NOT\_

**THENTICATION\_FAILURE** *Status:* DRAFT

*ID* 78

*Context Data Version* 1

PortId uint8 [2] CKN uint8 [32] MACAdressOfPeer uint8 [6]

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-17)

*SEV Name SEV\_MKA\_AUTHENTICATION\_FAILURE*

CKN/CAK).

*Context Data Data Type Allowed Values*

SUPPORTED

d

c

d

c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-17)

<span id="page-31-1"></span>**[CP\_SWS\_Mka\_00301] Security event report**

the interfaces defined in [\[2,](#page-8-4) CP-SWS-BSWGeneral]c

<span id="page-31-2"></span>**[CP\_SWS\_Mka\_00302] Security events for Mka**

*Upstream requirements:* [RS\\_Ids\\_00810,](#page-13-17) [FO\\_RS\\_MACsec\\_00009](#page-12-8)

dIf security event reporting has been enabled for the MKA module ([MkaEnableSecu](#page-68-0)[rityEventReporting](#page-68-0) = true) the security events shall be reported to the IdsM via

*Name Description ID*

communication has failed (wrong CKN/CAK).

Event triggered when there is no Cipher Suite supported. 81

communication has expired.

communication is not enable.

port number has changed.

<span id="page-31-3"></span>**[CP\_SWS\_Mka\_00309] Security event context data definition: SEV\_MKA\_AU-**

*Description* Event triggered when the authentication during the MKA communication has failed (wrong

32 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

SEV\_MKA\_AUTHENTICATION\_FAILURE Event triggered when the authentication during the MKA

SEV\_MKA\_TIMEOUT Event triggered when the timeout for the MKA

SEV\_MKA\_PORT\_NOT\_ENABLED Event triggered when the indicated port for the MKA

SEV\_MKA\_PORT\_NUMBER\_CHANGE Event triggered when during the MKA communication the

AUTOSAR CP R24-11

78

79

80

82

<span id="page-32-0"></span>**[CP\_SWS\_Mka\_00310] Security event context data definition: SEV\_MKA\_TIME-**

<span id="page-32-1"></span>**[CP\_SWS\_Mka\_00311] Security event context data definition: SEV\_MKA\_PORT\_**

*Description* Event triggered when the indicated port for the MKA communication is not enable.

<span id="page-32-2"></span>**[CP\_SWS\_Mka\_00312] Security event context data definition: SEV\_MKA\_CI-**

5

33 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Description* Event triggered when the timeout for the MKA communication has expired.

*Context Data Data Type Allowed Values*

**OUT**

d

c

d

c

d

*Status:* DRAFT

*ID* 79

*Context Data Version* 1

**NOT\_ENABLED**

PortId uint8 [2] CKN uint8 [32] MACAdressOfPeer uint8 [6]

*Status:* DRAFT

*ID* 80

*Context Data Version* 1

PortId uint8 [2] CKN uint8 [32] MACAdressOfPeer uint8 [6]

**PHER\_SUITE\_NOT\_SUPPORTED** *Status:* DRAFT

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-17)

*ID* 81

*Context Data Version* 1

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-17)

*SEV Name SEV\_MKA\_PORT\_NOT\_ENABLED*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_MKA\_CIPHER\_SUITE\_NOT\_SUPPORTED*

*Context Data Data Type Allowed Values*

*Description* Event triggered when there is no Cipher Suite supported.

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-17)

*SEV Name SEV\_MKA\_TIMEOUT*

4

<span id="page-33-3"></span>**[CP\_SWS\_Mka\_00313] Security event context data definition: SEV\_MKA\_PORT\_**

*Description* Event triggered when during the MKA communication the port number has changed.

<span id="page-33-0"></span>**[CP\_SWS\_Mka\_00304] Description of security event**

dMKA shall raise the SEv [SEV\\_MKA\\_AUTHENTICATION\\_FAILURE](#page-106-0) to the IdsM ([\[RS\\_Ids\\_00810\]](#page-13-17)), when MKA module dropped a packet, because of authentication

dMKA module shall raise the SEv [SEV\\_MKA\\_TIMEOUT](#page-108-0) to the IdsM ([\[RS\\_Ids\\_00810\]](#page-13-17)), when [MkaOnFailPermissiveModeTimeout](#page-84-0) has expired without receiving an MKA

<span id="page-33-2"></span>**[CP\_SWS\_Mka\_00306] Description of security event**

dMKA module shall raise the SEv [SEV\\_MKA\\_PORT\\_NOT\\_ENABLED](#page-107-0) to the IdsM ([\[RS\\_Ids\\_00810\]](#page-13-17)), when MKA module cannot communicate with the assigned port any-

34 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-33-1"></span>**[CP\_SWS\_Mka\_00305] Description of security event SEV\_MKA\_TIMEOUT**

*SEV Name SEV\_MKA\_CIPHER\_SUITE\_NOT\_SUPPORTED*

PortId uint8 [2] CKN uint8 [32] MACAdressOfPeer uint8 [6]

*Status:* DRAFT

*ID* 82

*Context Data Version* 1

PortId uint8 [2] CKN uint8 [32] MACAdressOfPeer uint8 [6]

**SEV\_MKA\_AUTHENTICATION\_FAILURE** *Upstream requirements:* [FO\\_RS\\_MACsec\\_00009](#page-12-8)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00009](#page-12-8)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00009](#page-12-8)

**SEV\_MKA\_PORT\_NOT\_ENABLED**

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-17)

*SEV Name SEV\_MKA\_PORT\_NUMBER\_CHANGE*

*Context Data Data Type Allowed Values*

**NUMBER\_CHANGE**

c

d

c

failure.c

packet.c

more.c

<span id="page-34-0"></span>**[CP\_SWS\_Mka\_00307] Description of security event**

dMKA module shall raise the SEv [SEV\\_MKA\\_CIPHER\\_SUITE\\_NOT\\_SUPPORTED](#page-107-1) to the IdsM ([\[RS\\_Ids\\_00810\]](#page-13-17)), when during the MKA communication, the MKA module de-

<span id="page-34-1"></span>**[CP\_SWS\_Mka\_00308] Description of security event**

dMKA module shall raise the SEv [SEV\\_MKA\\_PORT\\_NUMBER\\_CHANGE](#page-108-1) to the IdsM ([\[RS\\_Ids\\_00810\]](#page-13-17)), when during an established MKA communication, the MKA mod-

35 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**SEV\_MKA\_CIPHER\_SUITE\_NOT\_SUPPORTED**

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00009](#page-12-8)

tects a usage of a non supported Cipher Suite.c

**SEV\_MKA\_PORT\_NUMBER\_CHANGE**

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00009](#page-12-8)

ule detects that the used port from the peer has changed.c

<span id="page-35-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Std\_Types.h Std\_VersionInfoType

<span id="page-35-4"></span>**[CP\_SWS\_Mka\_91002] Definition of datatype Mka\_MacSecConfigType**

*Comment* Indicates status if the MACsec protection of the frames is active or not

*Comment* Indicates status if replay protection is enable or disable

5

36 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Module Header File Imported Type*

EthSwt Eth\_GeneralTypes.h EthSwt\_MgmtInfoType EthTrcv Eth\_GeneralTypes.h EthTrcv\_LinkStateType IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

NvM Rte\_NvM\_Type.h NvM\_BlockIdType Std Std\_Types.h Std\_ReturnType

<span id="page-35-5"></span>**[CP\_SWS\_Mka\_91005] Definition of imported datatypes of module Mka**

<span id="page-35-1"></span>**8.1 Imported types**

<span id="page-35-2"></span>**8.2 Type definitions**

*Kind* Structure

*Status:* DRAFT

<span id="page-35-3"></span>**8.2.1 Mka\_MacSecConfigType**

*Name* Mka\_MacSecConfigType (draft)

ProtectFrames

ReplayProtect

ReplayWindow

*Type* boolean

*Type* boolean

*Status:* DRAFT

d

c

d

*Elements*

Comtype

4

for possible values

possible values

*Comment* Pointer to the list of bypassed VLANs

*Comment* Length of the list of bypassed VLANs

*Comment* Status if the controlled port is enabled or disabled

*Comment* Pointer to the list of the bypassed Ethernet Types

*Comment* Length of the list of the bypassed Ethernet Types

37 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Type* [Mka\\_ValidateFramesType](#page-37-2)

*Type* [Mka\\_ConfidentialityOffsetType](#page-37-3)

*Comment* If ReplayProtect is enable, indicates the used replay protect window

*Comment* Status of the validation of the frames. See Mka\_ValidateFramesType

*Comment* Set the Confidentiality Offset. See Mka\_ConfidentialityOffsetType for

*Comment* Indicates which cipher suite is used in the SecY to update.

*Type* uint32

*Type* uint64

*Type* boolean

*Type* const uint16\*

*Type* const uint16\*

ValidateFrames

CurrentCipherSuite

ConfidentialityOffset

ControlledPortEnabled

BypassedVlanPtrs

BypassedVlansLength

BypassedEtherTypesPtr

BypassedEtherTypesLength *Type* uint8

**Tags:** atp.Status=draft

*Description* Structure to configure a referred SecY

*Available via* Mka.h

c

*Type* uint8

<span id="page-37-2"></span>0 Disable validation, remove SecTAGs and

1 Enable validation, do not discard invalid

frames

<span id="page-37-3"></span>0 Confidentiality protection disabled

1 Zero initial octets of each user data without confidentiality protection

2 30 initial octets of each user data without confidentiality protection

3 50 initial octets of each user data without confidentiality protection

MKA\_VALIDATE\_STRICT 2 Enable validation and discard invalid frames

ICVs (if present) from received frames.

<span id="page-37-0"></span>**8.2.2 Mka\_ValidateFramesType**

*Name* Mka\_ValidateFramesType (draft)

MKA\_VALIDATE\_ DISABLED

MKA\_VALIDATE\_ CHECKED

**Tags:** atp.Status=draft

*Description* Controls validation of received frames

<span id="page-37-1"></span>**8.2.3 Mka\_ConfidentialityOffsetType**

*Name* Mka\_ConfidentialityOffsetType (draft)

OFFSET\_0

OFFSET\_30

OFFSET\_50

NONE

MKA\_CONFIDENTIALITY\_

MKA\_CONFIDENTIALITY\_

MKA\_CONFIDENTIALITY\_

MKA\_CONFIDENTIALITY\_

*Description* Indicates the offset in case of integrity with confidentiality **Tags:** atp.Status=draft

*Kind* Enumeration

*Available via* Mka.h

*Status:* DRAFT

*Kind* Enumeration

*Available via* Mka.h

*Status:* DRAFT

d

c

d

c

*Range*

*Range*

<span id="page-37-5"></span>**[CP\_SWS\_Mka\_91004] Definition of datatype Mka\_ValidateFramesType**

<span id="page-37-4"></span>**[CP\_SWS\_Mka\_91003] Definition of datatype Mka\_ConfidentialityOffsetType**

38 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-38-1"></span>**8.2.4 Mka\_Stats\_Tx\_SecYType**

*Name* Mka\_Stats\_Tx\_SecYType (draft)

<span id="page-38-3"></span>OutPkts\_Untagged

OutPkts\_TooLong

OutOctets\_Protected

OutOctets\_Encrypted

*Description* MACsec Entity (SecY) transmission statistics **Tags:** atp.Status=draft

*Type* uint64

*Type* uint64

*Type* uint64

*Type* uint64

*Status:* DRAFT

*Kind* Structure

*Available via* Mka.h

*Status:* DRAFT

*Kind* Structure

<span id="page-38-2"></span>**8.2.5 Mka\_Stats\_Rx\_SecYType**

*Name* Mka\_Stats\_Rx\_SecYType (draft)

InPkts\_Untagged

InPkts\_NoTag

*Type* uint64

d

c

d

*Elements*

*Elements*

<span id="page-38-0"></span>**[CP\_SWS\_Mka\_91008] Definition of datatype Mka\_Stats\_Tx\_SecYType**

*Comment* The number of packets transmitted without a SecTAG because secy ProtectFramesEnable is configured false

*Comment* The number of transmitted packets discarded because their length is

*Comment* The number of plain text octets integrity protected but not encrypted in

*Comment* The number of plain text octets integrity protected and encrypted in

*Comment* The number of packets without the MACsec tag (SecTAG) received if

5

39 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-38-4"></span>Mka\_ValidateFrames was not 'MKA\_VALIDATE\_STRICT'

transmitted frames

transmitted frames

<span id="page-38-5"></span>**[CP\_SWS\_Mka\_91010] Definition of datatype Mka\_Stats\_Rx\_SecYType**

greater than the accepted maximum length (mtu) of the Port

4

*Comment* The number of received packets without a SecTAG discarded because

*Comment* The number of received packets discarded with an invalid SecTAG,

*Comment* The number of received packets with an unknown SCI or for an unused SA by the security entity

*Comment* The number of packets discarded because the received SCI is unknown or the SA is not in use

*Comment* The number of packets discarded because they exceeded cryptographic performance capabilities

*Comment* The number of plaintext octets recovered from packets that were integrity protected but not encrypted

*Comment* The number of plaintext octets recovered from packets that were integrity protected and encrypted

zero value PN, or invalid ICV

Mka\_ValidateFrames was 'MKA\_VALIDATE\_STRICT'

*Type* uint64

*Type* uint64

*Type* uint64

*Type* uint64

*Type* uint64

*Type* uint64

*Type* uint64

<span id="page-39-2"></span>**[CP\_SWS\_Mka\_91009] Definition of datatype Mka\_Stats\_Tx\_ScType**

<span id="page-39-1"></span>5

40 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Type* uint64

InPkts\_BadTag

InPkts\_NoSa

InPkts\_NoSaError

InPkts\_Overrun

InOctets\_Validated

InOctets\_Decrypted

*Description* MACsec Entity (SecY) reception statistics

*Available via* Mka.h

*Status:* DRAFT

<span id="page-39-0"></span>**8.2.6 Mka\_Stats\_Tx\_ScType**

*Kind* Structure

*Elements* OutPkts\_Protected

*Name* Mka\_Stats\_Tx\_ScType (draft)

c

d

**Tags:** atp.Status=draft

4

transmit SC

transmit SC

<span id="page-40-2"></span>**[CP\_SWS\_Mka\_91011] Definition of datatype Mka\_Stats\_Rx\_ScType**

OutPkts\_Encrypted

**Tags:** atp.Status=draft

*Description* Secure Channel transmission statistics

*Available via* Mka.h

*Status:* DRAFT

<span id="page-40-0"></span>**8.2.7 Mka\_Stats\_Rx\_ScType**

*Kind* Structure

*Name* Mka\_Stats\_Rx\_ScType (draft)

<span id="page-40-1"></span>InPkts\_Ok

InPkts\_Unchecked

InPkts\_Delayed

InPkts\_Late

InPkts\_Invalid

InPkts\_NotValid

*Type* uint64

*Type* uint64

*Type* uint64

*Type* uint64

*Type* uint64

c

d

*Elements*

*Type* uint64

*Comment* The number of integrity protected but not encrypted packets for this

*Comment* The number of integrity protected and encrypted packets for this

*Comment* The number of packets received for this secure channel successfully validated and within the replay window

*Comment* The number of packets received for this secure channel, if Mka\_

*Comment* The number of received packets, for this secure channel, with packet

*Comment* The number of packets discarded, for this secure channel, because

*Comment* The number of packets, for this secure channel, that failed validation

could be recovered)

5

41 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Pn) and ReplayProtect was false

ValidateFrames was 'MKA\_VALIDATE\_DISABLED'

number (PN) lower than the lowest acceptable packet number (Lowest

the received packet number (PN) was lower than the lowest acceptable

but could be received because ValidateFrames was 'MKA\_VALIDATE\_ CHECKED' and the data was not encrypted (so the original frame

packet number (LowestPn) and ReplayProtect was true

validation failed and ValidateFrames was 'MKA\_VALIDATE\_STRICT' or the data was encrypted (so the original frame could not be recovered)

4

*Comment* The number of packets discarded, for this secure channel, because

*Type* uint64

<span id="page-41-1"></span>**[CP\_SWS\_Mka\_91013] Definition of datatype Mka\_SakKeyPtrType**

*Type* const uint8\*

*Type* const uint8\* *Comment* Pointer to the SAK

*Type* const uint8\*

*Comment* Pointer to the Salt

42 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Comment* Pointer to the Hash Key

*Description* Secure Channel reception statistics

*Available via* Mka.h

<span id="page-41-0"></span>**8.2.8 Mka\_SakKeyPtrType**

*Kind* Structure

*Name* Mka\_SakKeyPtrType (draft)

HashKeyPtr

SakKeyPtr

SaltKeyPtr

**Tags:** atp.Status=draft

*Description* SAK key reference

*Available via* Mka.h

*Status:* DRAFT

c

d

c

*Elements*

**Tags:** atp.Status=draft

<span id="page-42-2"></span>0 The controlled port will never be set to

1 The controlled port will be set to enabled and

Channel.

enabled if the participants cannot establish and successfully use a MACsec Secure

MACsec will not be used in the referred port if the timeout value (MkaOnFailPermissive Mode Timeout) is reached and none MKA instance under the PAE instance could success the following conditions: - A participant belonging to the same CA was recognized and authenticated. - A secure channel could be established. - Both participants can transmit and receive MACsec protected traffic through the SC.

<span id="page-42-0"></span>**8.2.9 Mka\_PermissiveModeType**

*Name* Mka\_PermissiveModeType (draft)

*Description* Permissive modes of MKA

*Available via* Mka.h

*Status:* DRAFT

<span id="page-42-1"></span>**8.2.10 Mka\_Stats\_SecYType**

*Kind* Structure

*Name* Mka\_Stats\_SecYType (draft)

<span id="page-42-3"></span>StatsTxPhy

StatsRxPhy

StatsTxSc

MKA\_PERMISSIVE\_ MODE\_NEVER

MKA\_PERMISSIVE\_ MODE\_TIMEOUT

**Tags:** atp.Status=draft

<span id="page-42-5"></span>**[CP\_SWS\_Mka\_91028] Definition of datatype Mka\_Stats\_SecYType**

*Type* [Mka\\_Stats\\_Tx\\_SecYType](#page-38-3)

*Type* [Mka\\_Stats\\_Rx\\_SecYType](#page-38-4)

*Type* [Mka\\_Stats\\_Tx\\_ScType](#page-39-1)

*Comment* Set of statistics in the Security Entity Phy by transmision

*Comment* Set of statistics in the Security Entity Phy by reception

5

43 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Kind* Enumeration

*Status:* DRAFT

d

c

d

*Elements*

*Range*

<span id="page-42-4"></span>**[CP\_SWS\_Mka\_91012] Definition of datatype Mka\_PermissiveModeType**

4

*Type* [Mka\\_Stats\\_Rx\\_ScType](#page-40-1)

<span id="page-43-2"></span>**[CP\_SWS\_Mka\_91027] Definition of datatype Mka\_PaeStatusType**

*Type* [Mka\\_MkaStatus](#page-44-2) *Comment* Status of the MKA

*Comment* SCI includes the peer's MAC and port

44 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Comment* CKN used for the establishment of the MACsec Secure Channel

*Type* Array of unsigned char[32]

*Type* uint64

*Size* 32

*Description* Structure with the specific information of a PAE **Tags:** atp.Status=draft

StatsRxSc

**Tags:** atp.Status=draft

*Description* Security Entity statistics

*Available via* Mka.h

<span id="page-43-0"></span>**8.2.11 Mka\_PaeStatusType**

*Kind* Structure

*Available via* Mka.h

*Name* Mka\_PaeStatusType (draft)

<span id="page-43-1"></span>ConnectionStatus

PeerSci

CknInUse

*Status:* DRAFT

c

d

c

*Elements*

*Comment* Set of statistics in the Security Entity's Secure Channel by reception

*Comment* Set of statistics in the Security Entity's Secure Channel by reception

<span id="page-44-2"></span>0 MKA session key has been agreed and MACsec link is currently up

1 MKA is waiting for a link up of the underlying device to begin negotiation

2 MKA is waiting for a remote peer to transmit MKPDU's to begin negotiation

4 MKA negotiation is not possible because

0xFF Undefined state, reported when the given bus

ICV's of remote peer are invalid (ICK and therefore CAK keys are different)

3 MKA negotiation is ongoing

is disabled

<span id="page-44-0"></span>**8.2.12 Mka\_MkaStatusType**

*Name* Mka\_MkaStatus (draft)

*Kind* Enumeration

*Status:* DRAFT

d

c

d

c

*Range*

<span id="page-44-4"></span>**[CP\_SWS\_Mka\_91025] Definition of datatype Mka\_MkaStatus**

MKA\_STATUS\_MACSEC\_

MKA\_STATUS\_WAITING\_

MKA\_STATUS\_WAITING\_

MKA\_STATUS\_IN\_ PROGRESS

MKA\_STATUS\_ UNDEFINED

MKA\_STATUS\_AUTH\_ FAIL\_UNKNOWN\_PEER

**Tags:** atp.Status=draft

<span id="page-44-5"></span>**[CP\_SWS\_Mka\_91026] Definition of datatype Mka\_ConfigType**

*Description* Implementation specific structure of the post build configuration

45 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-44-3"></span>**Tags:** atp.Status=draft

RUNNING

PEER\_LINK

PEER

*Description* Status of the MKA instance.

*Available via* Mka.h

<span id="page-44-1"></span>**8.2.13 Mka\_ConfigType**

*Kind* Structure

*Available via* Mka.h

*Name* Mka\_ConfigType (draft)

*Status:* DRAFT

<span id="page-45-2"></span>**8.3 Function definitions**

*Service Name* Mka\_Init (draft) *Syntax* void Mka\_Init (

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x1

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mka.h

<span id="page-45-4"></span>**8.3.2 Mka\_GetVersionInfo**

*Status:* DRAFT

*Service ID [hex]* 0x2

*Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

)

*Description* Initializes the MKA module

*Service Name* Mka\_GetVersionInfo (draft) *Syntax* void Mka\_GetVersionInfo (

)

**Tags:** atp.Status=draft

<span id="page-45-0"></span>**[CP\_SWS\_Mka\_91001] Definition of API function Mka\_Init**

[const Mka\\_ConfigType\\*](#page-44-3) ConfigPtr

*Parameters (in)* ConfigPtr Points to the implementation specific structure

<span id="page-45-1"></span>**[CP\_SWS\_Mka\_91014] Definition of API function Mka\_GetVersionInfo**

Std\_VersionInfoType\* VersionInfoPtr

5

46 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Parameters (out)* VersionInfoPtr Version information of this module

<span id="page-45-3"></span>**8.3.1 Mka\_Init**

*Status:* DRAFT

d

c

d

4

<span id="page-46-4"></span>**[CP\_SWS\_Mka\_91015] Definition of API function Mka\_SetCknStatus**

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

<span id="page-46-3"></span>MkaPaeIdx Index of the PAE within the context of the MKA module Enable Boolean to control the Mka Participant Activate status.

CknLength Length of the CKN parameter provided

*Return value* Std\_ReturnType E\_OK: The request has been accepted and the Status of the CKN

dThe function [Mka\\_SetCknStatus](#page-46-1) shall set the activation status of the [MkaKayPar-](#page-96-0)

The new activation status shall be persistently stored in NVM and used from next power

47 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

[ticipant](#page-96-0) which contains the provided [Ckn](#page-46-2) under the provided [MkaPaeIdx](#page-46-3).

<span id="page-46-2"></span>Ckn Connectivity Association Key Name to identify the KaY participant

because call to lower layer failed.

True -> The MKA Participant exchanges MKPDUs.

False -> The MKA Participant does not exchange MKPDUs.

from a PAE has been set. E\_NOT\_OK: The status could not be set

*Description* Returns the version information of this module **Tags:** atp.Status=draft

*Available via* Mka.h

<span id="page-46-0"></span>**8.3.3 Mka\_SetCknStatus**

*Service ID [hex]* 0x3

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mka.h

<span id="page-46-5"></span>**[CP\_SWS\_Mka\_01001]**

*Status:* DRAFT

*Parameters (in)*

*Sync/Async* Synchronous

*Service Name* Mka\_SetCknStatus (draft)

)

*Description* Set status of a CKN from a PAE

**Tags:** atp.Status=draft

cycle onwards (as required in [\[CP\\_SWS\\_Mka\\_00030\]](#page-25-4)).

*Syntax* Std\_ReturnType Mka\_SetCknStatus (

<span id="page-46-1"></span>uint8 MkaPaeIdx, boolean Enable, const uint8\* Ckn, uint8 CknLength

*Status:* DRAFT

c

d

c

The per configuration provided activation status ([MkaParticipantActivate](#page-96-1)) of the

[MkaKayParticipant](#page-96-0) shall not be used if a valid value is stored on the NVM.c

<span id="page-47-1"></span>**[CP\_SWS\_Mka\_91016] Definition of API function Mka\_GetCknStatus**

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Parameters (out)* EnablePtr Pointer to the Mka Participant activation status

MkaPaeIdx Index of the PAE within the context of the MKA module

CknLength Length of the CKN parameter provided

*Return value* Std\_ReturnType E\_OK: The request has been accepted and EnablePtr is returned

48 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Ckn Connectivity Association Key Name to identify the KaY participant

retrieved because call to lower layer failed

(see Parameters (out)) E\_NOT\_OK: The status could not be

<span id="page-47-0"></span>**8.3.4 Mka\_GetCknStatus**

*Service ID [hex]* 0x4

*Parameters (inout)* None

*Available via* Mka.h

*Parameters (in)*

*Sync/Async* Synchronous

*Service Name* Mka\_GetCknStatus (draft)

)

*Description* Get Status of a CKN from a PAE

**Tags:** atp.Status=draft

*Syntax* Std\_ReturnType Mka\_GetCknStatus (

uint8 MkaPaeIdx, const uint8\* Ckn, uint8 CknLength, boolean\* EnablePtr

*Status:* DRAFT

d

c

has been set E\_NOT\_OK: MKA activation status could not be set

<span id="page-48-0"></span>**8.3.5 Mka\_SetEnable**

*Service ID [hex]* 0x8

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mka.h

<span id="page-48-4"></span>**[CP\_SWS\_Mka\_01002]**

provided [MkaPaeIdx](#page-48-2).

*Status:* DRAFT

*Sync/Async* Synchronous

*Service Name* Mka\_SetEnable (draft)

*Syntax* Std\_ReturnType Mka\_SetEnable (

*Description* Set the MKA activation status of a PAE

**Tags:** atp.Status=draft

cycle onwards (as required in [\[CP\\_SWS\\_Mka\\_00030\]](#page-25-4)).c

)

<span id="page-48-1"></span>uint8 MkaPaeIdx, boolean Enable

*Status:* DRAFT

d

c

<span id="page-48-3"></span>**[CP\_SWS\_Mka\_91020] Definition of API function Mka\_SetEnable**

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

<span id="page-48-2"></span>Enable Boolean to control the Mka activation of a PAE.

because call to lower layer failed

*Return value* Std\_ReturnType E\_OK: The request has been accepted and MKA activation status

dThe function [Mka\\_SetEnable](#page-48-1) shall set the activation status of the [MkaKay](#page-91-1) of the

The new activation status shall be persistently stored in NVM and used from next power

49 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

(see Parameters (out)) E\_NOT\_OK: MKA activation status could

not be retrieved because call to lower layer failed

<span id="page-49-0"></span>**8.3.6 Mka\_GetEnable**

*Service ID [hex]* 0x5

*Parameters (inout)* None

*Available via* Mka.h

<span id="page-49-1"></span>**8.3.7 Mka\_GetPaeStatus**

*Service ID [hex]* 0x6

*Parameters (inout)* None

*Sync/Async* Synchronous

*Service Name* Mka\_GetPaeStatus (draft)

)

*Syntax* Std\_ReturnType Mka\_GetPaeStatus (

uint8 MkaPaeIdx,

*Status:* DRAFT

*Sync/Async* Synchronous

*Service Name* Mka\_GetEnable (draft)

*Syntax* Std\_ReturnType Mka\_GetEnable (

*Description* Get the MKA activation status of a PAE

**Tags:** atp.Status=draft

)

uint8 MkaPaeIdx, boolean\* EnablePtr

*Status:* DRAFT

d

c

d

<span id="page-49-2"></span>**[CP\_SWS\_Mka\_91017] Definition of API function Mka\_GetEnable**

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

<span id="page-49-3"></span>**[CP\_SWS\_Mka\_91018] Definition of API function Mka\_GetPaeStatus**

[Mka\\_PaeStatusType\\*](#page-43-1) PaeStatusPtr

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

*Parameters (out)* PaeStatusPtr Pointer to the status structure, which includes detailed

5

50 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

information of a PAE.

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

*Parameters (out)* EnablePtr Pointer to the Mka Participant activation status of a PAE

*Return value* Std\_ReturnType E\_OK: The request has been accepted and EnablePtr is returned

returned (see Parameters (out)) E\_NOT\_OK: The status could not

KaY has been set E\_NOT\_OK: The Permissive mode of KaY

could not be set because call to lower layer failed

be retrieved because call to lower layer failed

4 *Return value* Std\_ReturnType E\_OK: The request has been accepted and PaeStatusPtr is

<span id="page-50-4"></span>**[CP\_SWS\_Mka\_91021] Definition of API function Mka\_SetPaePermissiveMode**

<span id="page-50-1"></span>[Mka\\_PermissiveModeType](#page-42-2) PermissiveMode

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

<span id="page-50-3"></span><span id="page-50-2"></span>PermissiveMode Permissive mode to set in the PAE.

*Return value* Std\_ReturnType E\_OK: The request has been accepted and Permissive mode of

dThe function [Mka\\_SetPaePermissiveMode](#page-50-1) shall set the [PermissiveMode](#page-50-2) of the

The new [PermissiveMode](#page-50-2) shall be persistently stored in NVM and used from next

The per configuration provided [MkaOnFailPermissiveMode](#page-83-0) of the [MkaPaeIn-](#page-82-1)

51 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Description* Get detailed information of a PAE

<span id="page-50-0"></span>**8.3.8 Mka\_SetPaePermissiveMode**

*Service Name* Mka\_SetPaePermissiveMode (draft)

)

*Description* Set Permissive Mode of a KaY

**Tags:** atp.Status=draft

[MkaPaeInstance](#page-82-1) referred with the [MkaPaeIdx](#page-50-3).

power cycle onwards (as required in [\[CP\\_SWS\\_Mka\\_00030\]](#page-25-4)).

[stance](#page-82-1) shall not be used if a valid value is stored on the NVM.c

*Syntax* Std\_ReturnType Mka\_SetPaePermissiveMode ( uint8 MkaPaeIdx,

*Available via* Mka.h

*Status:* DRAFT

*Service ID [hex]* 0x9

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mka.h

<span id="page-50-5"></span>**[CP\_SWS\_Mka\_01003]**

*Status:* DRAFT

*Sync/Async* Synchronous

c

d

c

**Tags:** atp.Status=draft

been started (In case MkaPaeConfiguration.Autostart = False this method, the PAE operation has been started) E\_NOT\_OK: PAE instance could not be started because call to lower layer failed

<span id="page-51-0"></span>**8.3.9 Mka\_StartPae**

*Service Name* Mka\_StartPae (draft)

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mka.h

<span id="page-51-4"></span>**[CP\_SWS\_Mka\_01004]**

*Status:* DRAFT

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Mka\_StartPae (

<span id="page-51-2"></span>)

<span id="page-51-1"></span>uint8 MkaPaeIdx

starts the PAE operation) **Tags:** atp.Status=draft

any effect on the referred [MkaPaeInstance](#page-82-1).c

*Status:* DRAFT

d

c

<span id="page-51-3"></span>**[CP\_SWS\_Mka\_91022] Definition of API function Mka\_StartPae**

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

*Return value* Std\_ReturnType E\_OK: The request has been accepted and PAE instance has

*Description* Manual start of the PAE instace. (In case MkaPaeConfiguration.Autostart = False this method

dThe function [Mka\\_StartPae](#page-51-1) shall start the operation of the [MkaPaeInstance](#page-82-1) referred with the [MkaPaeIdx](#page-51-2) if the [MkaAutoStart](#page-72-0) configuration parameter is TRUE. If the [MkaAutoStart](#page-72-0) configuration parameter is FALSE, [Mka\\_StartPae](#page-51-1) will not have

52 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

been returned. E\_NOT\_OK: MacSec Statistics could not be

retrieved because call to lower layer failed

<span id="page-52-1"></span>**8.3.10 Mka\_GetMacSecStatistics**

*Service Name* Mka\_GetMacSecStatistics (draft)

)

*Syntax* Std\_ReturnType Mka\_GetMacSecStatistics ( uint8 MkaPaeIdx,

**Tags:** atp.Status=draft

*Status:* DRAFT

*Service ID [hex]* 0x7

*Parameters (inout)* None

*Available via* Mka.h

*Status:* DRAFT

*Service ID [hex]* 0x1d

*Parameters (inout)* None

*Sync/Async* Synchronous

<span id="page-52-2"></span>**8.3.11 Mka\_LinkStateChange**

*Service Name* Mka\_LinkStateChange (draft)

)

*Syntax* Std\_ReturnType Mka\_LinkStateChange ( uint8 MkaPaeIdx,

*Sync/Async* Asynchronous

*Description* Get Statistics of a PAE

d

c

d

<span id="page-52-0"></span>**[CP\_SWS\_Mka\_91019] Definition of API function Mka\_GetMacSecStatistics**

<span id="page-52-3"></span>[Mka\\_Stats\\_SecYType\\*](#page-42-3) MacSecStatsPtr

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

<span id="page-52-5"></span>**[CP\_SWS\_Mka\_91023] Definition of API function Mka\_LinkStateChange**

<span id="page-52-4"></span>EthTrcv\_LinkStateType TransceiverLinkState

5

53 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

TransceiverLinkState The Ethernet link state of a physical Ethernet connection.

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

*Parameters (out)* MacSecStatsPtr Pointer to a structure including the MACsec statistics of an MKA participant *Return value* Std\_ReturnType E\_OK: The request has been accepted and MacSec Statistics has

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

been informed that a dedicated Trcv/Switch proteced port link state has changed and can start with the MKA sequence. E\_NOT\_OK: MKA didn't start the MKA sequence.

4

<span id="page-53-0"></span>**[CP\_SWS\_Mka\_91024] Definition of callback function Mka\_GetMacSecStatistics**

*Return value* Std\_ReturnType E\_OK: The request has been accepted and MKA module has

*Description* To inform MKA that a dedicated Trcv/Switch/PAC port link state has changed

**Tags:** atp.Status=draft

This is a list of functions provided for other modules.

*Service Name* Mka\_GetMacSecStatisticsNotification (draft)

)

*Syntax* void Mka\_GetMacSecStatisticsNotification ( uint8 MkaPaeIdx, Std\_ReturnType Result

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

finished and provide the requested statistics.

**Tags:** atp.Status=draft

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

*Description* Callback to notify that EthIf\_GetMacSecStatistics or EthIf\_SwitchGetMacSecStatistics has

54 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Result E\_OK:MacSecStatistics have been received

<span id="page-53-3"></span>E\_NOT\_OK:MacSecStatistics have not been received

<span id="page-53-2"></span>**8.4.1 Mka\_GetMacSecStatisticsNotification**

*Parameters (out)* None

*Available via* Mka.h

<span id="page-53-1"></span>**8.4 Callback notifications**

c

**Notification**

d

c

*Status:* DRAFT

*Service ID [hex]* 0x1e

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mka.h

*Sync/Async* Synchronous

dIf the function [Mka\\_GetMacSecStatisticsNotification](#page-53-3) is called with Result =

dIf the function [Mka\\_GetMacSecStatisticsNotification](#page-53-3) is called with Result =

E\_OK, Mka shall assert that MacSec Statistics was successfully provided.c

<span id="page-54-3"></span>**[CP\_SWS\_Mka\_91029] Definition of callback function Mka\_RxIndication**

E\_NOT\_OK, Mka should retry providing MacSec Statistics.c

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

**Tags:** atp.Status=draft

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

55 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-54-1"></span>**[CP\_SWS\_Mka\_01006]**

<span id="page-54-2"></span>**[CP\_SWS\_Mka\_01007]**

<span id="page-54-0"></span>**8.4.2 Mka\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mka.h

*Sync/Async* Synchronous

*Service Name* Mka\_RxIndication (draft) *Syntax* void Mka\_RxIndication (

)

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

d

c

<span id="page-55-1"></span>**8.4.3 Mka\_TxConfirmation**

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mka.h

*Sync/Async* Synchronous

*Service Name* Mka\_TxConfirmation (draft) *Syntax* void Mka\_TxConfirmation (

)

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

> failure to transmit a PDU. **Tags:** atp.Status=draft

<span id="page-55-2"></span>**8.4.4 Mka\_MacSecUpdateSecYNotification**

*Service Name* Mka\_MacSecUpdateSecYNotification (draft)

)

*Syntax* void Mka\_MacSecUpdateSecYNotification ( uint8 MkaPaeIdx, Std\_ReturnType Result

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

<span id="page-55-3"></span>5

56 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Status:* DRAFT

d

c

d

**YNotification**

*Status:* DRAFT

*Service ID [hex]* 0x21

*Sync/Async* Synchronous

<span id="page-55-4"></span>**[CP\_SWS\_Mka\_91030] Definition of callback function Mka\_TxConfirmation**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

<span id="page-55-0"></span>**[CP\_SWS\_Mka\_91031] Definition of callback function Mka\_MacSecUpdateSec**

UpdateSecY has finished and SecY is updated with the provided parameters of EthIf\_MacSecUpdateSecY or EthIf\_SwitchMacSec

E\_NOT\_OK:SecY has not been updated with the provided parameters of EthIf\_MacSecUpdateSecY or EthIf\_SwitchMacSec

4

UpdateSecY

UpdateSecY

*Description* Callback to notify that EthIf\_MacSecUpdateSecY or EthIf\_SwitchMacSecUpdateSecY has

dIf the function [Mka\\_MacSecUpdateSecYNotification](#page-55-3) is called with Result = E\_OK, Mka shall assert that the MacSec Entity (SecY) is updated with the provided parameters of EthIf\_MacSecUpdateSecY or EthIf\_SwitchMacSecUpdateSecY.c

dIf the function [Mka\\_MacSecUpdateSecYNotification](#page-55-3) is called with Result = E\_NOT\_OK, Mka should retry again EthIf\_MacSecUpdateSecY or EthIf\_-

<span id="page-56-0"></span>**[CP\_SWS\_Mka\_91032] Definition of callback function Mka\_MacSecAddTxSaNo-**

<span id="page-56-2"></span>5

57 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mka.h

<span id="page-56-3"></span>**[CP\_SWS\_Mka\_01008]**

<span id="page-56-4"></span>**[CP\_SWS\_Mka\_01009]**

SwitchMacSecUpdateSecY.c

<span id="page-56-1"></span>**8.4.5 Mka\_MacSecAddTxSaNotification**

*Service Name* Mka\_MacSecAddTxSaNotification (draft) *Syntax* void Mka\_MacSecAddTxSaNotification ( uint8 MkaPaeIdx, Std\_ReturnType Result

)

*Status:* DRAFT

*Status:* DRAFT

**tification**

d

*Status:* DRAFT

*Service ID [hex]* 0x22

c

finished.

**Tags:** atp.Status=draft

Result E\_OK: TEthIf\_MacSecUpdateSecY or EthIf\_SwitchMacSec

4

created

*Description* Callback to notify that EthIf\_MacSecAddTxSa or EthIf\_SwitchMacSecAddTxSa has finished.

dIf the function [Mka\\_MacSecAddTxSaNotification](#page-56-2) is called with Result = E\_OK, Mka shall assert that the Transmission Secure Association has been created in the Transceiver through EthIf\_MacSecAddTxSa or EthIf\_SwitchMacSecAddTxSa.c

dIf the function [Mka\\_MacSecAddTxSaNotification](#page-56-2) is called with Result = E\_NOT\_OK, Mka should retry again EthIf\_MacSecAddTxSa or EthIf\_Switch-

<span id="page-57-0"></span>**[CP\_SWS\_Mka\_91033] Definition of callback function Mka\_MacSecAddRxSaNo-**

<span id="page-57-2"></span>5

58 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Result E\_OK: E\_OK: EthIf\_MacSecAddTxSa or EthIf\_SwitchMacSecAdd

TxSa has finished and Transmission Secure Association is

E\_NOT\_OK:The Transmission Secure Association is not created through EthIf\_MacSecAddTxSa or EthIf\_SwitchMacSecAddTxSa

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

**Tags:** atp.Status=draft

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mka.h

<span id="page-57-3"></span>**[CP\_SWS\_Mka\_01010]**

<span id="page-57-4"></span>**[CP\_SWS\_Mka\_01011]**

*Status:* DRAFT

*Status:* DRAFT

MacSecAddTxSa.c

**tification**

d

*Status:* DRAFT

<span id="page-57-1"></span>**8.4.6 Mka\_MacSecAddRxSaNotification**

*Service Name* Mka\_MacSecAddRxSaNotification (draft) *Syntax* void Mka\_MacSecAddRxSaNotification ( uint8 MkaPaeIdx, Std\_ReturnType Result

)

c

4

Result E\_OK: EthIf\_MacSecAddRxSa or EthIf\_SwitchMacSecAddRxSa

has finished and Reception Secure Association is created E\_NOT\_OK:The Reception Secure Association is not created through EthIf\_MacSecAddRxSa or EthIf\_SwitchMacSecAddRxSa

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

**Tags:** atp.Status=draft

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

*Description* Callback to notify that EthIf\_MacSecAddRxSa or EthIf\_SwitchMacSecAddRxSa has finished.

dIf the function [Mka\\_MacSecAddRxSaNotification](#page-57-2) is called with Result = E\_OK, Mka shall assert that the Reception Secure Association has been created in the Transceiver through EthIf\_MacSecAddRxSa or EthIf\_SwitchMacSecAddRxSa.c

dIf the function [Mka\\_MacSecAddRxSaNotification](#page-57-2) is called with Result = E\_NOT\_OK, Mka should retry again EthIf\_MacSecAddRxSa or EthIf\_Switch-

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

59 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mka.h

<span id="page-58-1"></span>**[CP\_SWS\_Mka\_01012]**

<span id="page-58-2"></span>**[CP\_SWS\_Mka\_01013]**

*Status:* DRAFT

*Status:* DRAFT

MacSecAddRxSa.c

<span id="page-58-0"></span>**8.5 Scheduled functions**

c

*Sync/Async* Synchronous

<span id="page-59-0"></span>**8.5.1 Mka\_MainFunction**

*Service ID [hex]* 0x24

*Available via* Mka.h

<span id="page-59-4"></span>**[CP\_SWS\_Mka\_01005]**

<span id="page-59-1"></span>**8.6 Expected interfaces**

<span id="page-59-2"></span>**8.6.1 Mandatory interfaces**

ality of the module.

*Status:* DRAFT

*Service Name* Mka\_MainFunction (draft) *Syntax* void Mka\_MainFunction ( void )

*Description* Main function for cyclic call.

ration parameter [MkaMainFunctionPeriod](#page-69-0).c

<span id="page-59-3"></span>**Tags:** atp.Status=draft

In this chapter all interfaces required from other modules are listed.

*Status:* DRAFT

d

c

<span id="page-59-5"></span>**[CP\_SWS\_Mka\_91034] Definition of scheduled function Mka\_MainFunction**

dThe frequency of invocations of [Mka\\_MainFunction](#page-59-3) is determined by the configu-

Note: This section defines all interfaces, which are required to fulfill the core function-

60 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

been configured then this callout shall be called.

to an Ethernet frame that requires special treatment within the Switch. For direct data provision, it has to be called before the transmit request is called. For indirect data provision, it can also be called in the

context of the TriggerTransmit API.

security events to the IdsM. **Tags:** atp.Status=obsolete

indexed controller

corresponding RAM block.

corresponding NV block.

<span id="page-60-1"></span>**[CP\_SWS\_Mka\_91006] Definition of mandatory interfaces required by module**

*API Function Header File Description*

*API Function Header File Description*

LSduR\_MkaTransmit (draft) LSduR\_<module>.h Requests transmission of a PDU. NvM\_EraseNvBlock NvM.h Service to erase a NV block.

NvM\_ReadBlock NvM.h Service to copy the data of the NV block to its

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-60-2"></span>**[CP\_SWS\_Mka\_91007] Definition of optional interfaces requested by module Mka**

Det\_ReportError Det.h Service to report development errors.

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

EthIf\_GetPhysAddr EthIf.h Obtains the physical source address used by the

EthIf\_SetSwitchMgmtInfo EthIf.h Provides additional management information along

IdsM\_SetSecurityEvent (obsolete) IdsM.h This API is the application interface to report

61 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Mka**

d

c

d

c

*Status:* DRAFT

<span id="page-60-0"></span>**8.6.2 Optional interfaces**

of the module.

*Status:* DRAFT

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

<span id="page-61-2"></span>**[CP\_SWS\_Mka\_91036] Definition of configurable interface <User\_GetMacSec**

<span id="page-61-0"></span>**8.6.3 Configurable interfaces**

**StatisticsCallbackNotification>** d

*Sync/Async* Synchronous

*Available via* Mka\_Externals.h

<span id="page-61-1"></span>**8.7 Service Interfaces**

There are no service interfaces defined.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

are not fixed because they are configurable.

)

*Service Name* <User\_GetMacSecStatisticsCallbackNotification>

uint8 MkaPaeIdx

*Syntax* void <User\_GetMacSecStatisticsCallbackNotification> (

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

Statistics [\[CP\\_SWS\\_Mka\\_91019\]](#page-52-0)

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

*Description* Indicates and provides MacSecStatistics which were requested through Mka\_GetMacSec

62 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-62-0"></span>**9 Sequence diagrams**

munication stack at a glance.

The sequence diagrams show the basic operations carried out during operation.

The purpose of the sequence diagrams is to depict the expected behavior of the com-

The communication initialization sequence diagrams illustrate how the MKA module gets involved in the Ethernet stack start-up including upper and lower layer modules.

63 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

«module» Eth

Eth\_SetControllerMode(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

EthIf\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

<span id="page-63-0"></span>**9.1 Communication initialization with MACsec**

EthSM\_RequestComMode(NetworkHandle, ComM\_Mode := COMM\_FULL\_COMMUNICATION)

«module» EthSM

EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

«module» EthIf

EthIf\_SetControllerMode(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

> opt Protected Network [MACsec Protected EthIf (VLAN)]

EthSM\_TrcvLinkStateChg(CtrlIdx, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_ACTIVE)

**Figure 9.1: Communication initialization with MACsec protected EthIf**

64 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

«module» ComM

BswM\_EthSM\_CurrentState(Network, CurrentState :=

ETHSM\_STATE\_WAIT\_TRCVLINK)

«module» TcpIp

--- 

-----

----  «module» BswM

 

 

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_ONLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_WAIT\_ONLINE)

 

AUTOSAR CP R24-11

"& ' (

"& ' (

 ! "# \$\$## % -

 ! "# \$\$## % -

\*

% ' (

!\$ %

Mka\_LinkStateChange(MkaPaeIdx, TransceiverLinkState := ETH\_MODE\_ACTIVE)

EthIf\_TrcvModeIndication(TrcvIdx, TrcvMode := ETH\_MODE\_ACTIVE)

EthTrcv\_TransceiverLinkStateRequest(TrcvIdx, LinkState := ETHTRCV\_LINK\_STAT\_ACTIVE)

EthTrcv\_SetTransceiverMode(TrcvIdx, TrcvMode := ETH\_MODE\_ACTIVE)

"\$# -

-)-

EthIf\_MacSecOperational(CtrlIdx, MacSecOperational := TRUE)

> -)-

«module» Mka

«module» EthTrcv

«module» EthSwt

<span id="page-64-0"></span>**9.2 Communication initialization with MACsec and Switch**

-----(

---- 

**Figure 9.2: Communication initialization with MACsec protected EthIf and Switch**

65 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

EthSM\_TrcvLinkStateChg(CtrlIdx, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_ACTIVE)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_WAIT\_ONLINE)

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_ONLINE)

 

EthIf\_MacSecOperational(CtrlIdx, MacSecOperational := TRUE)

EthIf\_SwitchPortModeIndication(SwitchIdx, SwitchPortIdx, PortMode := ETH\_MODE\_ACTIVE)

opt Protected VLANs/Networks

#\$ % -&-

#\$ % -&-

!

Mka\_LinkStateChange(MkaPaeIdx, TransceiverLinkState := ETH\_MODE\_ACTIVE)

> ! -

EthIf\_TrcvModeIndication(TrcvIdx, TrcvMode := ETH\_MODE\_ACTIVE)

! ' #\$ % -

 ! -

' \*\$

EthTrcv\_TransceiverLinkStateRequest(TrcvIdx, LinkState := ETHTRCV\_LINK\_STAT\_ACTIVE)

EthTrcv\_SetTransceiverMode(TrcvIdx, TrcvMode := ETH\_MODE\_ACTIVE)

"

"

()

«module» EthIf

EthIf\_SetControllerMode(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

«module» Eth

'

EthSwt\_SetSwitchPortMode(SwitchIdx, SwitchPortIdx, PortMode := ETH\_MODE\_ACTIVE)

EthIf\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

Eth\_SetControllerMode(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

«module» EthSM

EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

«module» TcpIp

---  «module» BswM

 

«module» ComM

EthSM\_RequestComMode(NetworkHandle, ComM\_Mode := COMM\_FULL\_COMMUNICATION)

BswM\_EthSM\_CurrentState(Network, CurrentState :=

ETHSM\_STATE\_WAIT\_TRCVLINK)

AUTOSAR CP R24-11

«module» Mka

«module» EthTrcv

<span id="page-65-0"></span>**10 Configuration specification**

<span id="page-65-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral.

<span id="page-65-3"></span>**10.2.1 Mka**

*Status:* DRAFT

**Included Containers**

**Module Name** Mka

**Post-Build Variant Support** false

**Supported Config Variants** VARIANT-PRE-COMPILE

d

MKA.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-65-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-65-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

intend to leave Chapter [10.1](#page-65-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-109-0) specifies published information of the module MKA.

<span id="page-65-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-14-0) and Chapter [8.](#page-35-0)

<span id="page-65-5"></span>**[ECUC\_Mka\_00001] Definition of EcucModuleDef Mka**

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the MACsec Key Agreement module.

[MkaCryptoAlgoConfig](#page-76-1) 1..255 Cryptography configuration for MACsec.

<span id="page-65-4"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

which apply to ports that are referencing this container.

[MkaGeneral](#page-66-1) 1 This container holds the general parameters of the MKA protocol

5

66 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

MkaPaeConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

4

Mka: EcucModuleDef

**Figure 10.1: Mka**

<span id="page-66-2"></span>**[ECUC\_Mka\_00002] Definition of EcucParamConfContainerDef MkaGeneral**

**Description** This container holds the general parameters of the MKA protocol which apply to ports

67 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-66-1"></span>that are referencing this container.

**Tags:** atp.Status=draft

+module

MkaPaeInstance: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

AUTOSARParameterDefinition: EcucDefinitionCollection

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

MkaCryptoAlgoConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

+container +container

**Container Name Multiplicity Scope / Dependency**

[MkaPaeConfiguration](#page-72-1) 1..255 Common MKA configuration for a PAE.

[MkaPaeInstance](#page-82-1) 1..255 MKA configuration of a controlled port.

**Included Containers**

lowerMultiplicity = 0 upperMultiplicity = 1

MkaGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Container Name** MkaGeneral **Parent Container** [Mka](#page-65-4)

<span id="page-66-0"></span>**10.2.2 MkaGeneral**

*Status:* DRAFT

**Configuration Parameters**

d

+container +container

c

the security events that the Mka module shall report to the IdsM in case the corresponding security related event occurs (and if MkaEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended

by vendor-specific security events.

**Tags:** atp.Status=draft

<span id="page-67-0"></span>and notification is enabled. . false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Included Parameters**

**Included Containers**

*Status:* DRAFT

**Parameter Name** MkaDevErrorDetect **Parent Container** [MkaGeneral](#page-66-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false

**Scope / Dependency** scope: local

c

d

c

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[MkaDevErrorDetect](#page-67-0) 1 [\[ECUC\\_Mka\\_00034\]](#page-67-1) [MkaEnableSecurityEventReporting](#page-68-0) 1 [\[ECUC\\_Mka\\_00061\]](#page-68-1) [MkaHelloTime](#page-68-2) 1 [\[ECUC\\_Mka\\_00007\]](#page-68-3) [MkaLifeTime](#page-69-1) 1 [\[ECUC\\_Mka\\_00009\]](#page-69-2) [MkaMainFunctionPeriod](#page-69-0) 1 [\[ECUC\\_Mka\\_00035\]](#page-69-3) [MkaSakRetireTime](#page-70-0) 1 [\[ECUC\\_Mka\\_00010\]](#page-70-1) [MkaVersionInfoApi](#page-70-2) 1 [\[ECUC\\_Mka\\_00036\]](#page-70-3)

[MkaSecurityEventRefs](#page-106-1) 0..1 Container for the references to IdsMEvent elements representing

<span id="page-67-1"></span>**[ECUC\_Mka\_00034] Definition of EcucBooleanParamDef MkaDevErrorDetect**

**Description** Switches the development error detection and notification on or off. - true: detection

**Link time** –

**Post-build time** –

68 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Tags:** atp.Status=draft

<span id="page-68-1"></span>**[ECUC\_Mka\_00061] Definition of EcucBooleanParamDef MkaEnableSecurity**

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

**Post-build time** –

<span id="page-68-3"></span>**[ECUC\_Mka\_00007] Definition of EcucFloatParamDef MkaHelloTime**

**Description** Interval [s] between MKPDUs when two participants have an active MKA

**Link time** –

**Post-build time** –

69 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

<span id="page-68-2"></span>communication (the participants are included in the Live Peer list of each other).

**Pre-compile time** X All Variants

<span id="page-68-0"></span>false: reporting is disabled **Tags:** atp.Status=draft

**EventReporting** *Status:* DRAFT

**Parameter Name** MkaEnableSecurityEventReporting

**Parent Container** [MkaGeneral](#page-66-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** MkaHelloTime **Parent Container** [MkaGeneral](#page-66-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** 2

**Scope / Dependency** scope: local

d

c

d

c

<span id="page-69-2"></span>**[ECUC\_Mka\_00009] Definition of EcucFloatParamDef MkaLifeTime**

**Tags:** atp.Status=draft

**Description** Time span [s] since last MKPDU was received from the other participant, to consider it

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

LifeTime, the Secure Channel is shut down.

**Link time** –

**Post-build time** –

<span id="page-69-3"></span>**[ECUC\_Mka\_00035] Definition of EcucFloatParamDef MkaMainFunctionPeriod**

**Description** The cycle time of the periodic main function of MKA. Defined in seconds.

**Link time** –

**Post-build time** –

70 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-69-0"></span>**Tags:** atp.Status=draft

<span id="page-69-1"></span>alive. \newline In case no valid MKPDU from the other participant is received after Mka

*Status:* DRAFT

**Parameter Name** MkaLifeTime **Parent Container** [MkaGeneral](#page-66-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Range** [0 .. INF] **Default value** 6

**Scope / Dependency** scope: local

**Parameter Name** MkaMainFunctionPeriod

**Type** EcucFloatParamDef

**Parent Container** [MkaGeneral](#page-66-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** –

**Scope / Dependency** scope: local

d

c

d

c

<span id="page-70-1"></span>**[ECUC\_Mka\_00010] Definition of EcucFloatParamDef MkaSakRetireTime**

<span id="page-70-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

71 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Link time** –

**Post-build time** –

<span id="page-70-3"></span>**[ECUC\_Mka\_00036] Definition of EcucBooleanParamDef MkaVersionInfoApi**

**Description** During an SAK rekey, time [s] to retire the previous SAK in use. **Tags:** atp.Status=draft

*Status:* DRAFT

**Parameter Name** MkaSakRetireTime **Parent Container** [MkaGeneral](#page-66-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Range** [0 .. INF] **Default value** 3

**Scope / Dependency** scope: local

**Parameter Name** MkaVersionInfoApi **Parent Container** [MkaGeneral](#page-66-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false

**Scope / Dependency** scope: local

**Description** Enables / Disables version info API.

<span id="page-70-2"></span>**Tags:** atp.Status=draft

d

c

d

c

MkaLifeTime: EcucFloatParamDef min = 0 max = INF defaultValue = 6 lowerMultiplicity = 1 upperMultiplicity = 1

MkaSakRetireTime: EcucFloatParamDef min = 0 max = INF defaultValue = 3 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+subContainer

**Figure 10.2: MkaGeneral**

<span id="page-71-1"></span>**[ECUC\_Mka\_00033] Definition of EcucParamConfContainerDef MkaPaeConfigu-**

72 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-71-0"></span>**10.2.3 MkaPaeConfiguration**

**ration**

d

*Status:* DRAFT

MkaEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

MkaSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MkaHelloTime: EcucFloatParamDef min = 0 max = INF defaultValue = 2 lowerMultiplicity = 1 upperMultiplicity = 1

MkaVersionInfoApi: EcucBooleanParamDef defaultValue = false

MkaDevErrorDetect: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+parameter

+parameter

MkaMainFunctionPeriod: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

MkaGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Container Name** MkaPaeConfiguration

**Description** Common MKA configuration for a PAE.

<span id="page-72-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[MkaAutoStart](#page-72-0) 1 [\[ECUC\\_Mka\\_00012\]](#page-72-2) [MkaGetMacSecStatisticsCallbackNotification](#page-72-3) 0..1 [\[ECUC\\_Mka\\_00076\]](#page-72-4) [MkaPaeConfigurationIdx](#page-73-0) 1 [\[ECUC\\_Mka\\_00037\]](#page-73-1) [MkaRetryBaseDelay](#page-74-0) 1 [\[ECUC\\_Mka\\_00004\]](#page-74-2) [MkaRetryCyclicDelay](#page-74-1) 1 [\[ECUC\\_Mka\\_00005\]](#page-74-3) [MkaSakRekeyTimeSpan](#page-75-0) 1 [\[ECUC\\_Mka\\_00024\]](#page-75-1)

<span id="page-72-2"></span>**[ECUC\_Mka\_00012] Definition of EcucBooleanParamDef MkaAutoStart**

**Tags:** atp.Status=draft

**Parameter Name** MkaGetMacSecStatisticsCallbackNotification

**Description** Autostart or manual start of the PAE Instance. True := Autostart False := Manual Start If

**Link time** –

**Post-build time** –

**Description** Defines the full function name for the <User>\_GetMacSecStatisticsCallback

Notification() callback.

<span id="page-72-4"></span>**[ECUC\_Mka\_00076] Definition of EcucFunctionNameDef MkaGetMacSecStatis-**

<span id="page-72-3"></span>5

73 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Pre-compile time** X All Variants

<span id="page-72-0"></span>Autostart = False, the method Mka\_StartPae is used to start the PAE instance.

**Parent Container** [Mka](#page-65-4)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** MkaAutoStart **Parent Container** [MkaPaeConfiguration](#page-72-1)

**Type** EcucBooleanParamDef

**Parent Container** [MkaPaeConfiguration](#page-72-1)

**Multiplicity** 1

**Default value** true

**ticsCallbackNotification** d

**Scope / Dependency** scope: local

**Value Configuration Class**

c

d

c

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-73-1"></span>**[ECUC\_Mka\_00037] Definition of EcucIntegerParamDef MkaPaeConfigurationIdx**

**Pre-compile time** X All Variants

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** MkaPaeConfigurationIdx **Parent Container** [MkaPaeConfiguration](#page-72-1)

**Description** Instance ID of the MkaPaeConfiguration.

<span id="page-73-0"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

74 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Value Configuration Class**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** –

**Scope / Dependency** scope: local

c

d

c

**Type** EcucFunctionNameDef

<span id="page-74-2"></span>**[ECUC\_Mka\_00004] Definition of EcucFloatParamDef MkaRetryBaseDelay**

**Description** The base delay in seconds for the retry phase of MKA. The retry have an exponential

**Pre-compile time** X All Variants

overflows the MkaRetryCyclicDelay value.

**Link time** –

**Post-build time** –

<span id="page-74-3"></span>**[ECUC\_Mka\_00005] Definition of EcucFloatParamDef MkaRetryCyclicDelay**

**Description** Interval in seconds between retries after base delay with exponential back off.

**Link time** –

**Post-build time** –

75 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Pre-compile time** X All Variants

<span id="page-74-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-74-0"></span>back off delay (1x base delay, 2x base delay, 4x base delay, ...) until the retry delay

*Status:* DRAFT

**Parameter Name** MkaRetryBaseDelay **Parent Container** [MkaPaeConfiguration](#page-72-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Range** [0 .. INF] **Default value** –

**Scope / Dependency** scope: local

**Parameter Name** MkaRetryCyclicDelay **Parent Container** [MkaPaeConfiguration](#page-72-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** –

**Scope / Dependency** scope: local

d

c

d

c

<span id="page-75-1"></span>**[ECUC\_Mka\_00024] Definition of EcucFloatParamDef MkaSakRekeyTimeSpan**

**Description** Time [s] to trigger the rekey of an in use SAK. If set to 0, the rekey will not be triggered

**Pre-compile time** X All Variants

MkaRetryBaseDelay: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1 MkaRetryCyclicDelay: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

MkaSakRekeyTimeSpan: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

MkaAutoStart: EcucBooleanParamDef defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

> lowerMultiplicity = 0 upperMultiplicity = 1

MkaGetMacSecStatisticsCallbackNotification: EcucFunctionNameDef

MkaPaeConfigurationIdx: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 10.3: MkaPaeConfiguration**

76 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

+parameter

**Link time** –

**Post-build time** –

<span id="page-75-0"></span>after a time span. **Tags:** atp.Status=draft

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** –

**Scope / Dependency** scope: local

MkaPaeConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

**Parameter Name** MkaSakRekeyTimeSpan **Parent Container** [MkaPaeConfiguration](#page-72-1)

**Type** EcucFloatParamDef

d

c

Prio is present in case the MKA instance acts as a Key Server to

select the cipher suite to use for MACsec.

<span id="page-76-4"></span>**[ECUC\_Mka\_00021] Definition of EcucParamConfContainerDef MkaCryptoAlgo**

<span id="page-76-0"></span>**10.2.4 MkaCryptoAlgoConfig**

**Parent Container** [Mka](#page-65-4)

**Container Name** MkaCryptoAlgoConfig

**Description** Cryptography configuration for MACsec.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** MkaCryptoAlgoConfigIdx **Parent Container** [MkaCryptoAlgoConfig](#page-76-1)

**Description** Instance ID of the configured Crypto configuration.

<span id="page-76-2"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

77 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-76-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[MkaCryptoAlgoConfigIdx](#page-76-2) 1 [\[ECUC\\_Mka\\_00053\]](#page-76-3) [MkaMacSecCapability](#page-77-0) 1 [\[ECUC\\_Mka\\_00025\]](#page-77-1) [MkaMacSecConfidentialityOffset](#page-77-2) 0..1 [\[ECUC\\_Mka\\_00026\]](#page-77-3) [MkaMacSecReplayProtection](#page-78-0) 1 [\[ECUC\\_Mka\\_00027\]](#page-78-1) [MkaMacSecReplayProtectionWindow](#page-78-2) 0..1 [\[ECUC\\_Mka\\_00028\]](#page-78-3)

[MkaCipherSuites](#page-81-2) 1..4 Cipher Suite configuration to use with MACsec. MkaCipherSuite

<span id="page-76-3"></span>**[ECUC\_Mka\_00053] Definition of EcucIntegerParamDef MkaCryptoAlgoConfig**

**Pre-compile time** X All Variants

**Config**

d

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**Included Containers**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** –

c

**Idx**

d

4

<span id="page-77-1"></span>**[ECUC\_Mka\_00025] Definition of EcucEnumerationParamDef MkaMacSecCapa-**

–

<span id="page-77-4"></span>–

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-77-5"></span><span id="page-77-2"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Parameter Name** MkaMacSecCapability **Parent Container** [MkaCryptoAlgoConfig](#page-76-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Value Configuration Class**

**dentialityOffset** *Status:* DRAFT

**Scope / Dependency** scope: local

**Description** MACsec capability to use for MACsec.

<span id="page-77-0"></span>**Tags:** atp.Status=draft

INTEGRITY\_AND\_ CONFIDENTIALITY

**Default value** [INTEGRITY\\_WITHOUT\\_CONFIDENTIALITY](#page-77-4)

**Parameter Name** MkaMacSecConfidentialityOffset

**Parent Container** [MkaCryptoAlgoConfig](#page-76-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

INTEGRITY\_WITHOUT\_ CONFIDENTIALITY

**Link time** –

**Post-build time** –

<span id="page-77-3"></span>**[ECUC\_Mka\_00026] Definition of EcucEnumerationParamDef MkaMacSecConfi-**

**Description** The confidentiality Offset is only applicable if "Integrity and confidentiality" with a non-XPN cipher suite is selected.

CONFIDENTIALITY\_OFFSET\_0 –

CONFIDENTIALITY\_OFFSET\_30 –

5

78 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Tags:** atp.Status=draft

c

d

**bility**

**Range**

c

d

**Range**

*Status:* DRAFT

**Tags:** atp.Status=draft

<span id="page-78-0"></span>parameter is defined in the IEEE 802.1AE-2018 document, on chapter 10.4. It enables the replay protection if a packet is received with PacketNumber outside of the Window

4

<span id="page-78-1"></span>**[ECUC\_Mka\_00027] Definition of EcucBooleanParamDef MkaMacSecReplayPro-**

**Description** MACsec replay protection parameter for MACsec.\newline The Replay Protection

**Link time** –

**Post-build time** –

<span id="page-78-3"></span>**[ECUC\_Mka\_00028] Definition of EcucIntegerParamDef MkaMacSecReplayPro-**

**Description** In case replay protection is active, replay protection window.The Protection Window is a

<span id="page-78-2"></span>5

79 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

positive integer between 0 and 2ˆ32-1 (No XPN) or 2ˆ30-1 (XPN).

**Pre-compile time** X All Variants

= PN - ProtectionWindow. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

CONFIDENTIALITY\_OFFSET\_50 –

**Link time** –

**Post-build time** –

**Default value** [CONFIDENTIALITY\\_OFFSET\\_0](#page-77-5)

**Parameter Name** MkaMacSecReplayProtection **Parent Container** [MkaCryptoAlgoConfig](#page-76-1)

**Type** EcucBooleanParamDef

**Parameter Name** MkaMacSecReplayProtectionWindow

**Tags:** atp.Status=draft

**Parent Container** [MkaCryptoAlgoConfig](#page-76-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Value Configuration Class**

c

d

c

d

**tection**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**tectionWindow** *Status:* DRAFT

**Default value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

4

80 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Range** 0 .. 18446744073709551615

**Default value** –

**Scope / Dependency** scope: local

**Value Configuration Class**

c

MkaCryptoAlgoConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

MkaCipherSuites: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 4

+subContainer

MkaMacSecCipherSuite: EcucEnumerationParamDef defaultValue = GCM\_AES\_128 lowerMultiplicity = 1 upperMultiplicity = 1

MkaMacSecCipherSuitePrio: EcucIntegerParamDef

**Figure 10.4: MkaCryptoAlgoConfig**

81 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

min = 1 max = 4 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

MkaMacSecCapability: EcucEnumerationParamDef defaultValue = INTEGRITY\_WITHOUT\_CONFIDENTIALITY

MkaMacSecConfidentialityOffset: EcucEnumerationParamDef defaultValue = CONFIDENTIALITY\_OFFSET\_0

+parameter +literal

lowerMultiplicity = 1 upperMultiplicity = 1

MkaMacSecReplayProtection: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

min = 0

+parameter

+parameter

+parameter

+parameter

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

MkaMacSecReplayProtectionWindow: EcucIntegerParamDef

MkaCryptoAlgoConfigIdx: EcucIntegerParamDef

max = 18446744073709551615 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R24-11

GCM\_AES\_128: EcucEnumerationLiteralDef

INTEGRITY\_WITHOUT\_CONFIDENTIALITY: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

INTEGRITY\_AND\_CONFIDENTIALITY: EcucEnumerationLiteralDef

CONFIDENTIALITY\_OFFSET\_0: EcucEnumerationLiteralDef

CONFIDENTIALITY\_OFFSET\_30: EcucEnumerationLiteralDef

CONFIDENTIALITY\_OFFSET\_50: EcucEnumerationLiteralDef

> GCM\_AES\_256: EcucEnumerationLiteralDef

> GCM\_AES\_XPN\_128: EcucEnumerationLiteralDef

> GCM\_AES\_XPN\_256: EcucEnumerationLiteralDef

<span id="page-81-5"></span>**[ECUC\_Mka\_00050] Definition of EcucParamConfContainerDef MkaCipherSuites**

**Description** Cipher Suite configuration to use with MACsec. MkaCipherSuitePrio is present in case

<span id="page-81-3"></span>**[ECUC\_Mka\_00052] Definition of EcucEnumerationParamDef MkaMacSecCipher**

**Parameter Name Multiplicity ECUC ID**

[MkaMacSecCipherSuite](#page-81-1) 1 [\[ECUC\\_Mka\\_00052\]](#page-81-3) [MkaMacSecCipherSuitePrio](#page-82-2) 1 [\[ECUC\\_Mka\\_00051\]](#page-82-3)

<span id="page-81-2"></span>the MKA instance acts as a Key Server to select the cipher suite to use for MACsec.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-81-0"></span>**10.2.5 MkaCipherSuites**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Multiplicity** 1

**Container Name** MkaCipherSuites **Parent Container** [MkaCryptoAlgoConfig](#page-76-1)

**Parameter Name** MkaMacSecCipherSuite **Parent Container** [MkaCipherSuites](#page-81-2)

**Description** Cipher Suite to use for MACsec.

**Type** EcucEnumerationParamDef

**Default value** [GCM\\_AES\\_128](#page-81-4)

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-81-1"></span>**Tags:** atp.Status=draft

<span id="page-81-4"></span>GCM\_AES\_128 –

GCM\_AES\_256 –

GCM\_AES\_XPN\_128 –

GCM\_AES\_XPN\_256 –

**Link time** –

**Post-build time** –

82 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Pre-compile time** X All Variants

d

c

d

**Suite**

**Range**

c

<span id="page-82-3"></span>**[ECUC\_Mka\_00051] Definition of EcucIntegerParamDef MkaMacSecCipherSuite**

**Description** In case the MKA instance acts as a Key Server, the priority is used to select the Cipher

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-82-4"></span>**[ECUC\_Mka\_00003] Definition of EcucParamConfContainerDef MkaPaeInstance**

**Tags:** atp.Status=draft

<span id="page-82-2"></span>Suite to use with MACsec from the common supported Ciphers (with the client in the link). Value of 1 means the highest priority. Value of 4 means the lowest priority.

**Prio**

d

c

d

*Status:* DRAFT

**Parameter Name** MkaMacSecCipherSuitePrio

**Parent Container** [MkaCipherSuites](#page-81-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

<span id="page-82-0"></span>**10.2.6 MkaPaeInstance**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**Range** 1 .. 4 **Default value** –

**Scope / Dependency** scope: local

**Container Name** MkaPaeInstance

**Description** MKA configuration of a controlled port.

<span id="page-82-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[MkaOnFailPermissiveMode](#page-83-0) 1 [\[ECUC\\_Mka\\_00018\]](#page-83-3) [MkaOnFailPermissiveModeTimeout](#page-84-0) 1 [\[ECUC\\_Mka\\_00019\]](#page-84-1) [MkaPaeIdx](#page-84-2) 1 [\[ECUC\\_Mka\\_00011\]](#page-84-3) [MkaEthIfControllerRef](#page-85-0) 1 [\[ECUC\\_Mka\\_00013\]](#page-85-1) [MkaPaeConfRef](#page-85-2) 1 [\[ECUC\\_Mka\\_00054\]](#page-85-3) [MkaSwitchPortRef](#page-85-4) 0..1 [\[ECUC\\_Mka\\_00014\]](#page-85-5)

83 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Parent Container** [Mka](#page-65-4)

<span id="page-83-0"></span>The controlled port will never be set to enabled if

The controlled port will be set to enabled and MACsec will not be used in the referred port if the timeout value (MkaOnFailPermissiveMode Timeout) is reached and none MKA instance under the PAE instance could success the following conditions: - A participant belonging to the same CA was recognized and authenticated. - A secure channel could be established. - Both participants can transmit and receive MACsec

the participants cannot establish and successfully use a MACsec Secure Channel.

protected traffic through the SC.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Included Containers**

c

d

**Range**

c

**siveMode**

*Status:* DRAFT

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** MkaOnFailPermissiveMode

**Type** EcucEnumerationParamDef

<span id="page-83-2"></span>NEVER

<span id="page-83-1"></span>TIMEOUT

**Parent Container** [MkaPaeInstance](#page-82-1)

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency** scope: local

[MkaKay](#page-91-1) 1 MKA instance (KaY) for a controlled port (PaE).

[MkaPaeRxPdu](#page-88-1) 1 PDU used for reception of Ethernet frames.

[MkaPaeTxPdu](#page-89-1) 1 PDU used for transmission of Ethernet frames.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-83-3"></span>**[ECUC\_Mka\_00018] Definition of EcucEnumerationParamDef MkaOnFailPermis-**

**Description** Sets the behavior of the PAE in case MKA does not succeed when MKA is enabled.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

84 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Tags:** atp.Status=draft

MKA\_PERMISSIVE\_MODE\_

MKA\_PERMISSIVE\_MODE\_

<span id="page-84-1"></span>**[ECUC\_Mka\_00019] Definition of EcucFloatParamDef MkaOnFailPermissive**

**Description** Timeout in seconds to enable the controlled port in case MkaOnFailPermissiveMode is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-84-3"></span>**[ECUC\_Mka\_00011] Definition of EcucIntegerParamDef MkaPaeIdx**

<span id="page-84-2"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

85 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Parameter Name** MkaOnFailPermissiveModeTimeout

<span id="page-84-0"></span>set to Timeout. **Tags:** atp.Status=draft

**Parent Container** [MkaPaeInstance](#page-82-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Range** [0 .. INF] **Default value** 255

**Scope / Dependency** scope: local

**Parameter Name** MkaPaeIdx **Parent Container** [MkaPaeInstance](#page-82-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** –

**Scope / Dependency** scope: local

**Description** Instance ID of the configured PAE.

**ModeTimeout** *Status:* DRAFT

d

c

d

c

<span id="page-85-1"></span>**[ECUC\_Mka\_00013] Definition of EcucReferenceDef MkaEthIfControllerRef**

**Description** A reference to the EthIfController which is used for transmitting / receiving EAP frames

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-85-5"></span>**[ECUC\_Mka\_00014] Definition of EcucReferenceDef MkaSwitchPortRef**

**Description** A reference to the EthSwtPort enabled and set only in case PAE is attached to a switch

5

86 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-85-0"></span>(to configure the controlled port).

**Link time** –

**Post-build time** –

<span id="page-85-3"></span>**[ECUC\_Mka\_00054] Definition of EcucReferenceDef MkaPaeConfRef**

**Tags:** atp.Status=draft

**Type** Symbolic name reference to EthIfController

**Description** Reference to the applicable PAE configuration.

**Type** Reference to [MkaPaeConfiguration](#page-72-1)

<span id="page-85-2"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

**Parameter Name** MkaEthIfControllerRef **Parent Container** [MkaPaeInstance](#page-82-1)

**Multiplicity** 1

**Scope / Dependency** scope: local

**Parameter Name** MkaPaeConfRef **Parent Container** [MkaPaeInstance](#page-82-1)

**Scope / Dependency** scope: local

**Parameter Name** MkaSwitchPortRef **Parent Container** [MkaPaeInstance](#page-82-1)

**Multiplicity** 0..1

<span id="page-85-4"></span>port.

**Tags:** atp.Status=draft

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Value Configuration Class**

*Status:* DRAFT

d

c

d

c

d

4

87 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Type** Symbolic name reference to EthSwtPort

**Value Configuration Class**

c

**Scope / Dependency** scope: local

EthIfCtrlIdx: EcucIntegerParamDef

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortIdx: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

MKA\_PERMISSIVE\_MODE\_TIMEOUT: EcucEnumerationLiteralDef

> MkaPaeTxPduRef: EcucReferenceDef MkaPaeTxPduId: EcucIntegerParamDef

> MkaPaeRxPduRef: EcucReferenceDef MkaPaeRxPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference

+parameter

**Figure 10.5: MkaPaeInstance**

88 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

+reference

+parameter

MkaPaeConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

+destination

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

MKA\_PERMISSIVE\_MODE\_NEVER: EcucEnumerationLiteralDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

+destination

MkaPaeInstance: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

MkaPaeIdx: EcucIntegerParamDef

MkaEthIfControllerRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaSwitchPortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference +destination

MkaOnFailPermissiveMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

MkaOnFailPermissiveModeTimeout: EcucFloatParamDef

MkaPaeTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

MkaPaeRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

MkaPaeConfRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference +destination

+literal

+literal

min = 0 max = INF defaultValue = 255 lowerMultiplicity = 1 upperMultiplicity = 1

MkaKay: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

+reference

+subContainer

+parameter

+parameter

+subContainer

+subContainer

<span id="page-88-4"></span>**[ECUC\_Mka\_00071] Definition of EcucParamConfContainerDef MkaPaeRxPdu**

<span id="page-88-0"></span>**10.2.7 MkaPaeRxPdu**

**Container Name** MkaPaeRxPdu **Parent Container** [MkaPaeInstance](#page-82-1)

**Parameter Name** MkaPaeRxPduId **Parent Container** [MkaPaeRxPdu](#page-88-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Description** PDU used for reception of Ethernet frames.

<span id="page-88-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Description** The PDU identifier used for RxIndication from LSduR. **Tags:** atp.Status=draft

withAuto = true

[MkaPaeRxPduId](#page-88-2) 1 [\[ECUC\\_Mka\\_00073\]](#page-88-3) [MkaPaeRxPduRef](#page-89-2) 1 [\[ECUC\\_Mka\\_00072\]](#page-89-3)

<span id="page-88-3"></span>**[ECUC\_Mka\_00073] Definition of EcucIntegerParamDef MkaPaeRxPduId**

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

89 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-88-2"></span>**Pre-compile time** X All Variants

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

d

c

d

c

<span id="page-89-3"></span>**[ECUC\_Mka\_00072] Definition of EcucReferenceDef MkaPaeRxPduRef**

<span id="page-89-2"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-89-4"></span>**[ECUC\_Mka\_00068] Definition of EcucParamConfContainerDef MkaPaeTxPdu**

*Status:* DRAFT

**Parameter Name** MkaPaeRxPduRef **Parent Container** [MkaPaeRxPdu](#page-88-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Container Name** MkaPaeTxPdu **Parent Container** [MkaPaeInstance](#page-82-1)

**Description** PDU used for transmission of Ethernet frames.

<span id="page-89-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[MkaPaeTxPduId](#page-90-1) 1 [\[ECUC\\_Mka\\_00070\]](#page-90-2) [MkaPaeTxPduRef](#page-90-3) 1 [\[ECUC\\_Mka\\_00069\]](#page-90-4)

90 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Multiplicity** 1

**Value Configuration Class**

<span id="page-89-0"></span>**10.2.8 MkaPaeTxPdu**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Post-Build Variant Value** false

**Description** Reference to the global PDU.

d

c

d

c

<span id="page-90-2"></span>**[ECUC\_Mka\_00070] Definition of EcucIntegerParamDef MkaPaeTxPduId**

**Description** The PDU identifier used for TxConfirmation from LSduR. **Tags:** atp.Status=draft

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-90-4"></span>**[ECUC\_Mka\_00069] Definition of EcucReferenceDef MkaPaeTxPduRef**

<span id="page-90-3"></span>**Tags:** atp.Status=draft

<span id="page-90-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-90-5"></span>**[ECUC\_Mka\_00017] Definition of EcucParamConfContainerDef MkaKay**

91 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Status:* DRAFT

**Parameter Name** MkaPaeTxPduId **Parent Container** [MkaPaeTxPdu](#page-89-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** MkaPaeTxPduRef **Parent Container** [MkaPaeTxPdu](#page-89-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

<span id="page-90-0"></span>**10.2.9 MkaKay**

*Status:* DRAFT

**Post-Build Variant Value** false

**Description** Reference to the global PDU.

d

c

d

c

d

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

**Container Name** MkaKay

**Configuration Parameters**

**Included Parameters**

**Included Containers**

*Status:* DRAFT

**Parameter Name** MkaBypassEtherType

**Type** EcucIntegerParamDef

**Parent Container** [MkaKay](#page-91-1)

**Multiplicity** 0..255

**Default value** –

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

c

d

c

**Parent Container** [MkaPaeInstance](#page-82-1)

**Description** MKA instance (KaY) for a controlled port (PaE).

**Container Name Multiplicity Scope / Dependency**

[MkaKayParticipant](#page-96-0) 1..255 MKA participant configuration.

<span id="page-91-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[MkaBypassEtherType](#page-91-0) 0..255 [\[ECUC\\_Mka\\_00016\]](#page-91-2) [MkaBypassVlan](#page-92-0) 0..255 [\[ECUC\\_Mka\\_00015\]](#page-92-1) [MkaDstMacAddress](#page-92-2) 1 [\[ECUC\\_Mka\\_00032\]](#page-92-3) [MkaKeyServerPriority](#page-93-3) 0..1 [\[ECUC\\_Mka\\_00022\]](#page-93-4) [MkaRole](#page-93-2) 1 [\[ECUC\\_Mka\\_00029\]](#page-93-5) [MkaSrcMacAddress](#page-94-0) 1 [\[ECUC\\_Mka\\_00031\]](#page-94-1)

[MkaKayDemEventParameterRefs](#page-103-1) 1 Container for the references to DemEventParameter elements

<span id="page-91-2"></span>**[ECUC\_Mka\_00016] Definition of EcucIntegerParamDef MkaBypassEtherType**

**Description** Bypassed EtherType. The EtherTypes included will not be MACsec protected.

**Link time** –

**Post-build time** –

92 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Pre-compile time** X All Variants

<span id="page-91-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-92-1"></span>**[ECUC\_Mka\_00015] Definition of EcucIntegerParamDef MkaBypassVlan**

<span id="page-92-0"></span>**Tags:** atp.Status=draft

**Description** Bypassed VLAN-ID. The VLAN-IDs included will not be MACsec protected. (VLAN-ID 0 is interpreted as no-VLAN --> Bypass untagged traffic)

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-92-3"></span>**[ECUC\_Mka\_00032] Definition of EcucStringParamDef MkaDstMacAddress**

**Description** Destination MAC address to use by the MKA instance. The destination MAC addresses

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

93 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Tags:** atp.Status=draft

<span id="page-92-2"></span>to use are defined in the IEEE 802.1X-2020 chapter 11.1.1 (Table 11-1).

*Status:* DRAFT

**Parameter Name** MkaBypassVlan **Parent Container** [MkaKay](#page-91-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..255

**Range** 0 .. 4094 **Default value** –

**Scope / Dependency** scope: local

**Parameter Name** MkaDstMacAddress

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parent Container** [MkaKay](#page-91-1)

**Multiplicity** 1

**Default value** – **Regular Expression** –

**Value Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

d

c

d

c

<span id="page-93-4"></span>**[ECUC\_Mka\_00022] Definition of EcucIntegerParamDef MkaKeyServerPriority**

**Description** Key Server Priority of the MKA participants. In case it is not provided, the default value

**Tags:** atp.Status=draft

<span id="page-93-3"></span>is 0 for an MKA\_KEY\_SERVER and 255 for an MKA\_PEER.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-93-5"></span>**[ECUC\_Mka\_00029] Definition of EcucEnumerationParamDef MkaRole**

<span id="page-93-2"></span>**Tags:** atp.Status=draft

MKA\_KEY\_SERVER –

<span id="page-93-1"></span>MKA\_PEER –

**Link time** –

**Post-build time** –

94 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Pre-compile time** X All Variants

<span id="page-93-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

*Status:* DRAFT

**Parameter Name** MkaKeyServerPriority

**Type** EcucIntegerParamDef

**Parent Container** [MkaKay](#page-91-1)

**Multiplicity** 0..1

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 255 **Default value** –

**Scope / Dependency** scope: local

**Parameter Name** MkaRole **Parent Container** [MkaKay](#page-91-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Description** Role of the MKA instance.

**Type** EcucEnumerationParamDef

d

c

d

**Range**

c

<span id="page-94-1"></span>**[ECUC\_Mka\_00031] Definition of EcucStringParamDef MkaSrcMacAddress**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

95 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Status:* DRAFT

**Parameter Name** MkaSrcMacAddress

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Description** Source MAC address to use by the MKA instance.

<span id="page-94-0"></span>**Tags:** atp.Status=draft

**Parent Container** [MkaKay](#page-91-1)

**Multiplicity** 1

**Default value** – **Regular Expression** –

**Value Configuration Class**

d

c

MKA\_PEER: EcucEnumerationLiteralDef

+literal

+literal

MKA\_KEY\_SERVER: EcucEnumerationLiteralDef

MkaRole: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

MkaKayParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

MkaSrcMacAddress: EcucStringParamDef lowerMultiplicity = 1 upperMultiplicity = 1

MkaDstMacAddress: EcucStringParamDef lowerMultiplicity = 1 upperMultiplicity = 1

MkaKeyServerPriority: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

MkaBypassEtherType: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 255

**Figure 10.6: MkaKay**

<span id="page-95-1"></span>**[ECUC\_Mka\_00038] Definition of EcucParamConfContainerDef MkaKayPartici-**

96 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

MkaBypassVlan: EcucIntegerParamDef min = 0 max = 4094 lowerMultiplicity = 0 upperMultiplicity = 255

MkaKay: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-95-0"></span>**10.2.10 MkaKayParticipant**

**pant**

d

*Status:* DRAFT

**Container Name** MkaKayParticipant

**Description** MKA participant configuration.

<span id="page-96-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[MkaParticipantActivate](#page-96-1) 1 [\[ECUC\\_Mka\\_00049\]](#page-96-2) [MkaCryptoAlgoRef](#page-97-2) 1 [\[ECUC\\_Mka\\_00048\]](#page-97-3) [MkaCryptoCknCakKeyRef](#page-97-1) 1 [\[ECUC\\_Mka\\_00040\]](#page-97-4) [MkaCryptoHashKey128DerivationJobRef](#page-97-5) 0..1 [\[ECUC\\_Mka\\_00074\]](#page-97-0) [MkaCryptoHashKey256DerivationJobRef](#page-98-1) 0..1 [\[ECUC\\_Mka\\_00075\]](#page-98-0) [MkaCryptoIckDeriveJobRef](#page-98-2) 1 [\[ECUC\\_Mka\\_00042\]](#page-98-3) [MkaCryptoIcvGenerateJobRef](#page-99-0) 1 [\[ECUC\\_Mka\\_00043\]](#page-99-1) [MkaCryptoIcvVerifyJobRef](#page-99-2) 1 [\[ECUC\\_Mka\\_00044\]](#page-99-3) [MkaCryptoKekDeriveJobRef](#page-100-0) 1 [\[ECUC\\_Mka\\_00045\]](#page-100-1) [MkaCryptoKeyUnwrapJobRef](#page-100-2) 1 [\[ECUC\\_Mka\\_00060\]](#page-100-3) [MkaCryptoKeyWrapJobRef](#page-100-4) 1 [\[ECUC\\_Mka\\_00047\]](#page-100-5) [MkaCryptoRandomJobRef](#page-101-0) 1 [\[ECUC\\_Mka\\_00041\]](#page-101-1) [MkaCryptoSakKeyRef](#page-101-2) 1 [\[ECUC\\_Mka\\_00046\]](#page-101-3)

<span id="page-96-2"></span>**[ECUC\_Mka\_00049] Definition of EcucBooleanParamDef MkaParticipantActivate**

**Description** Enabled/Disabled status of the MKA participant. - True = The MKA Participant

**Link time** –

**Post-build time** –

97 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

<span id="page-96-1"></span>exchanges MKPDUs - False = The MKA participant does not exchange MKPDUs.

**Parent Container** [MkaKay](#page-91-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** MkaParticipantActivate **Parent Container** [MkaKayParticipant](#page-96-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false

**Scope / Dependency** scope: local

c

d

c

<span id="page-97-3"></span>**[ECUC\_Mka\_00048] Definition of EcucReferenceDef MkaCryptoAlgoRef**

**Description** Reference to the cryptography to use (MkaAlgoConfiguration Container).

**Link time** –

**Post-build time** –

<span id="page-97-4"></span>**[ECUC\_Mka\_00040] Definition of EcucReferenceDef MkaCryptoCknCakKeyRef**

**Description** Reference to the CKN (min. 1 & max. 32 characters) assigned to the KaY Participant in

**Link time** –

**Post-build time** –

<span id="page-97-0"></span>**[ECUC\_Mka\_00074] Definition of EcucReferenceDef MkaCryptoHash**

**Description** Reference to a CsmEncrypt job for AES-128 cipher suites HashKey Derivation.

<span id="page-97-5"></span>5

98 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-97-2"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

**Parameter Name** MkaCryptoAlgoRef **Parent Container** [MkaKayParticipant](#page-96-0)

**Type** Reference to [MkaCryptoAlgoConfig](#page-76-1)

**Multiplicity** 1

**Multiplicity** 1

**Key128DerivationJobRef**

*Status:* DRAFT

**Scope / Dependency** scope: local

**Parent Container** [MkaKayParticipant](#page-96-0)

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** MkaCryptoCknCakKeyRef **Parent Container** [MkaKayParticipant](#page-96-0)

<span id="page-97-1"></span>the CSM.

**Type** Symbolic name reference to CsmKey

**Parameter Name** MkaCryptoHashKey128DerivationJobRef

**Tags:** atp.Status=draft

**Value Configuration Class**

*Status:* DRAFT

d

c

d

c

d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-98-0"></span>**[ECUC\_Mka\_00075] Definition of EcucReferenceDef MkaCryptoHash**

**Description** Reference to a CsmEncrypt job for AES-256 cipher suites HashKey Derivation

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-98-3"></span>**[ECUC\_Mka\_00042] Definition of EcucReferenceDef MkaCryptoIckDeriveJobRef**

<span id="page-98-2"></span>5

99 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-98-1"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Scope / Dependency** scope: local

**Parent Container** [MkaKayParticipant](#page-96-0)

**Multiplicity Configuration Class**

**Key256DerivationJobRef**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Scope / Dependency** scope: local

**Parameter Name** MkaCryptoIckDeriveJobRef

**Description** Reference to a CSM job for ICK Derivation.

**Tags:** atp.Status=draft

**Parent Container** [MkaKayParticipant](#page-96-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

*Status:* DRAFT

**Value Configuration Class**

c

d

c

d

**Type** Symbolic name reference to CsmJob

**Parameter Name** MkaCryptoHashKey256DerivationJobRef

**Type** Symbolic name reference to CsmJob

4

<span id="page-99-1"></span>**[ECUC\_Mka\_00043] Definition of EcucReferenceDef MkaCryptoIcvGenerateJob**

**Description** Reference to a CSM job for ICV generation (according to IEEE\_802.x ICV is always

**Link time** –

**Post-build time** –

<span id="page-99-3"></span>**[ECUC\_Mka\_00044] Definition of EcucReferenceDef MkaCryptoIcvVerifyJobRef**

**Description** Reference to a CSM job for ICV verification (according to IEEE\_802.x ICV is always

**Link time** –

**Post-build time** –

100 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

*Status:* DRAFT

c

**Ref**

d

c

d

c

**Type** Symbolic name reference to CsmJob

**Parameter Name** MkaCryptoIcvGenerateJobRef

<span id="page-99-0"></span>128 bits).

**Type** Symbolic name reference to CsmJob

**Tags:** atp.Status=draft

**Parent Container** [MkaKayParticipant](#page-96-0)

**Multiplicity** 1

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** MkaCryptoIcvVerifyJobRef **Parent Container** [MkaKayParticipant](#page-96-0)

<span id="page-99-2"></span>128 bits).

**Type** Symbolic name reference to CsmJob

**Tags:** atp.Status=draft

**Value Configuration Class**

*Status:* DRAFT

<span id="page-100-1"></span>**[ECUC\_Mka\_00045] Definition of EcucReferenceDef MkaCryptoKekDeriveJobRef**

**Description** Reference to a CSM job for KEK Derivation. (Note: CAK needs to be set as the KEK

**Link time** –

**Post-build time** –

<span id="page-100-3"></span>**[ECUC\_Mka\_00060] Definition of EcucReferenceDef MkaCryptoKeyUnwrapJob**

**Description** Reference to a CSM job for SAK unwrap (to perform the Decrypt part of RFC3394 ).

**Link time** –

**Post-build time** –

<span id="page-100-5"></span>**[ECUC\_Mka\_00047] Definition of EcucReferenceDef MkaCryptoKeyWrapJobRef**

**Description** Reference to a CSM job for SAK wrap (to perform the Encrypt part of RFC3394 ).

<span id="page-100-4"></span>5

101 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

<span id="page-100-2"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

<span id="page-100-0"></span>Derive job CsmJobKeyRef ) **Tags:** atp.Status=draft

*Status:* DRAFT

**Parameter Name** MkaCryptoKekDeriveJobRef

**Type** Symbolic name reference to CsmJob

**Parameter Name** MkaCryptoKeyUnwrapJobRef

**Type** Symbolic name reference to CsmJob

**Parent Container** [MkaKayParticipant](#page-96-0)

**Multiplicity** 1

**Scope / Dependency** scope: local

**Parameter Name** MkaCryptoKeyWrapJobRef

**Parent Container** [MkaKayParticipant](#page-96-0)

**Value Configuration Class**

*Status:* DRAFT

**Parent Container** [MkaKayParticipant](#page-96-0)

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

*Status:* DRAFT

d

c

**Ref**

d

c

d

4

**Link time** –

**Post-build time** –

<span id="page-101-1"></span>**[ECUC\_Mka\_00041] Definition of EcucReferenceDef MkaCryptoRandomJobRef**

<span id="page-101-0"></span>**Pre-compile time** X All Variants

<span id="page-101-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-101-3"></span>**[ECUC\_Mka\_00046] Definition of EcucReferenceDef MkaCryptoSakKeyRef**

**Link time** –

**Post-build time** –

102 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Pre-compile time** X All Variants

**Multiplicity** 1

**Multiplicity** 1

**Scope / Dependency** scope: local

**Parameter Name** MkaCryptoSakKeyRef **Parent Container** [MkaKayParticipant](#page-96-0)

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Scope / Dependency** scope: local

**Parameter Name** MkaCryptoRandomJobRef **Parent Container** [MkaKayParticipant](#page-96-0)

**Type** Symbolic name reference to CsmJob

**Description** Reference to a CSM job for random number generation. **Tags:** atp.Status=draft

**Description** Reference to a CSM key where SAK shall be stored. **Tags:** atp.Status=draft

**Type** Symbolic name reference to CsmKey

**Value Configuration Class**

*Status:* DRAFT

c

d

c

d

c

**Type** Symbolic name reference to CsmJob

MkaCryptoCknCakKeyRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+reference

+reference

+reference

+reference

+reference

MkaCryptoSakKeyRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaCryptoRandomJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaCryptoIckDeriveJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaCryptoIcvGenerateJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaCryptoIcvVerifyJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaCryptoKekDeriveJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaCryptoKeyWrapJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaCryptoKeyUnwrapJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true MkaCryptoHashKey128DerivationJobRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true MkaCryptoHashKey256DerivationJobRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Figure 10.7: MkaKayParticipant**

103 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

+reference

+reference

+reference

MkaKayParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

AUTOSAR CP R24-11

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from Csm)

(from Csm)

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

<span id="page-103-0"></span>**10.2.11 MkaKayDemEventParameterRefs**

**Container Name** MkaKayDemEventParameterRefs

**EventParameterRefs**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parent Container** [MkaKay](#page-91-1)

*Status:* DRAFT

d

c

d

**INSTANCE**

*Status:* DRAFT

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

<span id="page-103-4"></span>**[ECUC\_Mka\_00055] Definition of EcucParamConfContainerDef MkaKayDem**

**Description** Container for the references to DemEventParameter elements which shall be invoked

<span id="page-103-3"></span>**[ECUC\_Mka\_00059] Definition of EcucReferenceDef MKA\_E\_ALGO\_MISMATCH\_**

**Description** Reference to the DemEventParameter which shall be issued when the MkaKay

**Link time** –

**Post-build time** –

5

104 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Tags:** atp.Status=draft

**Type** Symbolic name reference to DemEventParameter

<span id="page-103-2"></span>Instance does not successfully agree on MACsec keys and at least one MkaKay

Participant does not support a common MACsec cipher suite.

**Pre-compile time** X All Variants

vendor-specific error references.

[MKA\\_E\\_ALGO\\_MISMATCH\\_INSTANCE](#page-103-2) 0..1 [\[ECUC\\_Mka\\_00059\]](#page-103-3) [MKA\\_E\\_KEY\\_MISMATCH\\_INSTANCE](#page-104-0) 0..1 [\[ECUC\\_Mka\\_00058\]](#page-104-1) [MKA\\_E\\_KEY\\_NOT\\_PRESENT\\_INSTANCE](#page-104-2) 0..1 [\[ECUC\\_Mka\\_00057\]](#page-104-3) [MKA\\_E\\_TIMEOUT\\_INSTANCE](#page-105-1) 0..1 [\[ECUC\\_Mka\\_00056\]](#page-105-2)

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** MKA\_E\_ALGO\_MISMATCH\_INSTANCE **Parent Container** [MkaKayDemEventParameterRefs](#page-103-1)

<span id="page-103-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

4

<span id="page-104-1"></span>**[ECUC\_Mka\_00058] Definition of EcucReferenceDef MKA\_E\_KEY\_MISMATCH\_**

**Description** Reference to the DemEventParameter which shall be issued when the MkaKay

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-104-3"></span>**[ECUC\_Mka\_00057] Definition of EcucReferenceDef MKA\_E\_KEY\_NOT\_**

**Description** Reference to the DemEventParameter which shall be issued when the MkaKay

**Tags:** atp.Status=draft

**Type** Symbolic name reference to DemEventParameter

(CAK) for this MkaKay Instance is not present.

<span id="page-104-2"></span>5

105 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Tags:** atp.Status=draft

**Type** Symbolic name reference to DemEventParameter

**Parameter Name** MKA\_E\_KEY\_NOT\_PRESENT\_INSTANCE

**Parent Container** [MkaKayDemEventParameterRefs](#page-103-1)

this MkaKay Instance encounters an ICV validation failure.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-104-0"></span>Instance does not successfully agree on MACsec keys and at least one exchange for

Instance does not successfully agree on MACsec keys and at least one of the keys

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

d

c

d

**INSTANCE**

*Status:* DRAFT

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**PRESENT\_INSTANCE**

**Multiplicity** 0..1

*Status:* DRAFT

**Parameter Name** MKA\_E\_KEY\_MISMATCH\_INSTANCE **Parent Container** [MkaKayDemEventParameterRefs](#page-103-1)

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-105-2"></span>**[ECUC\_Mka\_00056] Definition of EcucReferenceDef MKA\_E\_TIMEOUT\_IN-**

**Description** Reference to the DemEventParameter which shall be issued when the MkaKay

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-105-3"></span>**[ECUC\_Mka\_00062] Definition of EcucParamConfContainerDef MkaSecurity**

106 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Tags:** atp.Status=draft

**Type** Symbolic name reference to DemEventParameter

this MkaKay Instance encounters a timeout.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-105-1"></span>Instance does not successfully agree on MACsec keys and at least one exchange for

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-105-0"></span>**10.2.12 MkaSecurityEventRefs**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** MKA\_E\_TIMEOUT\_INSTANCE **Parent Container** [MkaKayDemEventParameterRefs](#page-103-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

d

**EventRefs**

*Status:* DRAFT

**STANCE**

*Status:* DRAFT

**Container Name** MkaSecurityEventRefs

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

<span id="page-106-2"></span>**[ECUC\_Mka\_00063] Definition of EcucReferenceDef SEV\_MKA\_AUTHENTICA-**

**Description** Event triggered when the authentication during the MKA communication has failed

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

107 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

security events. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** SEV\_MKA\_AUTHENTICATION\_FAILURE

**Type** Symbolic name reference to IdsMEvent

<span id="page-106-0"></span>(wrong CKN/CAK) **Tags:** atp.Status=draft

**Parent Container** [MkaSecurityEventRefs](#page-106-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

[SEV\\_MKA\\_AUTHENTICATION\\_FAILURE](#page-106-0) 0..1 [\[ECUC\\_Mka\\_00063\]](#page-106-2) [SEV\\_MKA\\_CIPHER\\_SUITE\\_NOT\\_SUPPORTED](#page-107-1) 0..1 [\[ECUC\\_Mka\\_00066\]](#page-107-2) [SEV\\_MKA\\_PORT\\_NOT\\_ENABLED](#page-107-0) 0..1 [\[ECUC\\_Mka\\_00065\]](#page-107-3) [SEV\\_MKA\\_PORT\\_NUMBER\\_CHANGE](#page-108-1) 0..1 [\[ECUC\\_Mka\\_00067\]](#page-108-2) [SEV\\_MKA\\_TIMEOUT](#page-108-0) 0..1 [\[ECUC\\_Mka\\_00064\]](#page-108-3)

<span id="page-106-1"></span>that the Mka module shall report to the IdsM in case the corresponding security related

event occurs (and if MkaEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

**Parent Container** [MkaGeneral](#page-66-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**TION\_FAILURE** *Status:* DRAFT

c

d

<span id="page-107-1"></span>4

<span id="page-107-2"></span>**[ECUC\_Mka\_00066] Definition of EcucReferenceDef SEV\_MKA\_CIPHER\_SUITE\_**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-107-3"></span>**[ECUC\_Mka\_00065] Definition of EcucReferenceDef SEV\_MKA\_PORT\_NOT\_EN-**

**Description** Event triggered when the indicated port for the MKA communication is not enabled

**Link time** –

**Post-build time** –

5

108 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Pre-compile time** X All Variants

<span id="page-107-0"></span>**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Parameter Name** SEV\_MKA\_CIPHER\_SUITE\_NOT\_SUPPORTED

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_MKA\_PORT\_NOT\_ENABLED

**Type** Symbolic name reference to IdsMEvent

**Parent Container** [MkaSecurityEventRefs](#page-106-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Description** Event triggered when there is no Cipher Suite supported **Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Parent Container** [MkaSecurityEventRefs](#page-106-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**NOT\_SUPPORTED**

*Status:* DRAFT

c

d

c

d

**ABLED**

*Status:* DRAFT

4

<span id="page-108-2"></span>**[ECUC\_Mka\_00067] Definition of EcucReferenceDef SEV\_MKA\_PORT\_NUM-**

**Description** Event triggered when during the MKA communication the port number has changed

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-108-3"></span>**[ECUC\_Mka\_00064] Definition of EcucReferenceDef SEV\_MKA\_TIMEOUT**

**Description** Event triggered when the timeout for the MKA communication has expired

**Link time** –

**Post-build time** –

5

109 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-108-0"></span>**Tags:** atp.Status=draft

**Type** Symbolic name reference to IdsMEvent

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-108-1"></span>**Tags:** atp.Status=draft

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** SEV\_MKA\_PORT\_NUMBER\_CHANGE

**Type** Symbolic name reference to IdsMEvent

**Parent Container** [MkaSecurityEventRefs](#page-106-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** SEV\_MKA\_TIMEOUT **Parent Container** [MkaSecurityEventRefs](#page-106-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

c

d

c

d

**BER\_CHANGE** *Status:* DRAFT

+destination

+destination

+destination

+destination

+destination

4

**Link time** –

**Post-build time** –

SEV\_MKA\_AUTHENTICATION\_FAILURE: EcucReferenceDef

> SEV\_MKA\_TIMEOUT: EcucReferenceDef

SEV\_MKA\_PORT\_NOT\_ENABLED: EcucReferenceDef

SEV\_MKA\_CIPHER\_SUITE\_NOT\_SUPPORTED: EcucReferenceDef

SEV\_MKA\_PORT\_NUMBER\_CHANGE: EcucReferenceDef

**Figure 10.8: MkaSecurityEventRefs**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

110 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+reference

+reference

<span id="page-109-0"></span>**10.3 Published Information**

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Value Configuration Class**

c

**Scope / Dependency** scope: local

MkaSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Pre-compile time** X All Variants

AUTOSAR CP R24-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

(from IdsM)

<span id="page-110-0"></span>**A Not applicable requirements**

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00001,](#page-12-9) [FO\\_RS\\_MACsec\\_00011,](#page-12-13) [FO\\_RS\\_MACsec\\_-](#page-12-14)

111 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

[FO\\_RS\\_MACsec\\_00036](#page-13-19)

dThese requirements are not applicable to this specification.c

[00012,](#page-12-14) [FO\\_RS\\_MACsec\\_00018,](#page-12-15) [FO\\_RS\\_MACsec\\_00019,](#page-12-16) [FO\\_RS\\_-](#page-12-17) [MACsec\\_00021,](#page-12-17) [FO\\_RS\\_MACsec\\_00022,](#page-12-18) [FO\\_RS\\_MACsec\\_00034,](#page-13-18)

<span id="page-110-1"></span>**[CP\_SWS\_Mka\_00999]**

<span id="page-111-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**TOSAR Release R23-11**

**Number Heading**

[\[CP\\_SWS\\_Mka\\_-](#page-31-1)

[\[CP\\_SWS\\_Mka\\_-](#page-31-2)

[CP\_SWS\_Mka\_-

[\[CP\\_SWS\\_Mka\\_-](#page-33-0)

[\[CP\\_SWS\\_Mka\\_-](#page-33-1)

[\[CP\\_SWS\\_Mka\\_-](#page-33-2)

[\[CP\\_SWS\\_Mka\\_-](#page-34-0)

[\[CP\\_SWS\\_Mka\\_-](#page-34-1)

[\[CP\\_SWS\\_Mka\\_-](#page-45-0)

[\[CP\\_SWS\\_Mka\\_-](#page-45-1)

[\[CP\\_SWS\\_Mka\\_-](#page-46-4)

[91001\]](#page-45-0)

[91014\]](#page-45-1)

[91015\]](#page-46-4)

[00301\]](#page-31-1)

[00302\]](#page-31-2)

[00304\]](#page-33-0)

[00305\]](#page-33-1)

[00306\]](#page-33-2)

[00307\]](#page-34-0)

[00308\]](#page-34-1)

<span id="page-111-2"></span>**B.1.1 Added Specification Items in R23-11**

Security event report

00303] Context data of security events for MKA

<span id="page-111-3"></span>**B.1.2 Changed Specification Items in R23-11**

**Number Heading**

Security events for Mka

Description of security event

Definition of API function Mka\_Init

Definition of API function Mka\_GetVersionInfo

Definition of API function Mka\_SetCknStatus

5

112 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-111-1"></span>**B.1 Traceable item history of this document according to AU-**

Description of security event SEV\_MKA\_TIMEOUT

SEV\_MKA\_CIPHER\_SUITE\_NOT\_SUPPORTED

**Table B.1: Added Specification Items in R23-11**

Description of security event SEV\_MKA\_AUTHENTICATION\_FAILURE

Description of security event SEV\_MKA\_PORT\_NOT\_ENABLED

Description of security event SEV\_MKA\_PORT\_NUMBER\_CHANGE

4

Definition of API function Mka\_GetCknStatus

Definition of API function Mka\_GetPaeStatus

Definition of API function Mka\_GetMacSecStatistics

Definition of API function Mka\_SetPaePermissiveMode

Definition of API function Mka\_GetEnable

Definition of API function Mka\_SetEnable

Definition of API function Mka\_StartPae

Definition of API function Mka\_LinkStateChange

**Table B.2: Changed Specification Items in R23-11**

113 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Number Heading**

[\[CP\\_SWS\\_Mka\\_-](#page-47-1)

[\[CP\\_SWS\\_Mka\\_-](#page-49-2)

[\[CP\\_SWS\\_Mka\\_-](#page-49-3)

[\[CP\\_SWS\\_Mka\\_-](#page-52-0)

[\[CP\\_SWS\\_Mka\\_-](#page-48-3)

[\[CP\\_SWS\\_Mka\\_-](#page-50-4)

[\[CP\\_SWS\\_Mka\\_-](#page-51-3)

[\[CP\\_SWS\\_Mka\\_-](#page-52-5)

<span id="page-112-0"></span>**B.1.3 Deleted Specification Items in R23-11**

<span id="page-112-1"></span>**B.1.4 Added Constraints in R23-11**

<span id="page-112-2"></span>**B.1.5 Changed Constraints in R23-11**

<span id="page-112-3"></span>**B.1.6 Deleted Constraints in R23-11**

[91016\]](#page-47-1)

[91017\]](#page-49-2)

[91018\]](#page-49-3)

[91019\]](#page-52-0)

[91020\]](#page-48-3)

[91021\]](#page-50-4)

[91022\]](#page-51-3)

[91023\]](#page-52-5)

none

none

none

none

<span id="page-113-0"></span>**B.2 Traceable item history of this document according to AU-**

**Table B.3: Added Constraints in R24-11**

5

114 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**TOSAR Release R24-11**

<span id="page-113-1"></span>**B.2.1 Added Constraints in R24-11**

<span id="page-113-2"></span>**B.2.2 Changed Constraints in R24-11**

<span id="page-113-3"></span>**B.2.3 Deleted Constraints in R24-11**

**Number Heading**

[\[CP\\_SWS\\_Mka\\_-](#page-17-2)

[\[CP\\_SWS\\_Mka\\_-](#page-17-3)

[\[CP\\_SWS\\_Mka\\_-](#page-18-0)

[\[CP\\_SWS\\_Mka\\_-](#page-18-1)

[\[CP\\_SWS\\_Mka\\_-](#page-18-2)

[\[CP\\_SWS\\_Mka\\_-](#page-18-3)

[00001\]](#page-17-2)

[00002\]](#page-17-3)

[00003\]](#page-18-0)

[00004\]](#page-18-1)

[00005\]](#page-18-2)

[00006\]](#page-18-3)

<span id="page-113-4"></span>**B.2.4 Added Specification Items in R24-11**

**Number Heading**

[\[CP\\_SWS\\_-](#page-22-1) [Mka\\_-](#page-22-1) [CONSTR\\_-](#page-22-1) [00019\]](#page-22-1) [\[CP\\_SWS\\_-](#page-22-2) [Mka\\_-](#page-22-2) [CONSTR\\_-](#page-22-2) [00020\]](#page-22-2)

none

none

4

5

115 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Number Heading**

[\[CP\\_SWS\\_Mka\\_-](#page-19-0)

[\[CP\\_SWS\\_Mka\\_-](#page-19-1)

[\[CP\\_SWS\\_Mka\\_-](#page-19-2)

[\[CP\\_SWS\\_Mka\\_-](#page-20-0)

[\[CP\\_SWS\\_Mka\\_-](#page-20-1)

[\[CP\\_SWS\\_Mka\\_-](#page-20-2)

[\[CP\\_SWS\\_Mka\\_-](#page-20-3)

[\[CP\\_SWS\\_Mka\\_-](#page-21-2)

[\[CP\\_SWS\\_Mka\\_-](#page-21-3)

[\[CP\\_SWS\\_Mka\\_-](#page-21-4)

[\[CP\\_SWS\\_Mka\\_-](#page-23-3)

[\[CP\\_SWS\\_Mka\\_-](#page-23-4)

[\[CP\\_SWS\\_Mka\\_-](#page-23-1)

[\[CP\\_SWS\\_Mka\\_-](#page-23-2)

[\[CP\\_SWS\\_Mka\\_-](#page-24-2)

[\[CP\\_SWS\\_Mka\\_-](#page-24-3)

[\[CP\\_SWS\\_Mka\\_-](#page-24-4)

[\[CP\\_SWS\\_Mka\\_-](#page-25-3)

[\[CP\\_SWS\\_Mka\\_-](#page-25-4)

[\[CP\\_SWS\\_Mka\\_-](#page-25-1)

[\[CP\\_SWS\\_Mka\\_-](#page-25-2)

[\[CP\\_SWS\\_Mka\\_-](#page-26-3)

[00007\]](#page-19-0)

[00008\]](#page-19-1)

[00009\]](#page-19-2)

[00011\]](#page-20-0)

[00012\]](#page-20-1)

[00013\]](#page-20-2)

[00014\]](#page-20-3)

[00015\]](#page-21-2)

[00016\]](#page-21-3)

[00017\]](#page-21-4)

[00022\]](#page-23-3)

[00023\]](#page-23-4)

[00024\]](#page-23-1)

[00025\]](#page-23-2)

[00026\]](#page-24-2)

[00027\]](#page-24-3)

[00028\]](#page-24-4)

[00029\]](#page-25-3)

[00030\]](#page-25-4)

[00031\]](#page-25-1)

[00032\]](#page-25-2)

[00033\]](#page-26-3)

4

Description of security event SEV\_MKA\_AUTHENTICATION\_FAILURE

Description of security event SEV\_MKA\_PORT\_NOT\_ENABLED

Description of security event SEV\_MKA\_CIPHER\_SUITE\_NOT\_

Security event context data definition: SEV\_MKA\_TIMEOUT

5

116 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Description of security event SEV\_MKA\_PORT\_NUMBER\_CHANGE

Security event context data definition: SEV\_MKA\_AUTHENTICATION\_

Security event context data definition: SEV\_MKA\_PORT\_NOT\_ENABLED

Security event context data definition: SEV\_MKA\_CIPHER\_SUITE\_NOT\_

Security event context data definition: SEV\_MKA\_PORT\_NUMBER\_

Description of security event SEV\_MKA\_TIMEOUT

Security event report

SUPPORTED

FAILURE

SUPPORTED

CHANGE

Security events for Mka

**Number Heading**

[\[CP\\_SWS\\_Mka\\_-](#page-26-2)

[\[CP\\_SWS\\_Mka\\_-](#page-26-4)

[\[CP\\_SWS\\_Mka\\_-](#page-26-1)

[\[CP\\_SWS\\_Mka\\_-](#page-24-1)

[\[CP\\_SWS\\_Mka\\_-](#page-28-2)

[\[CP\\_SWS\\_Mka\\_-](#page-29-2)

[\[CP\\_SWS\\_Mka\\_-](#page-29-3)

[\[CP\\_SWS\\_Mka\\_-](#page-30-1)

[\[CP\\_SWS\\_Mka\\_-](#page-31-1)

[\[CP\\_SWS\\_Mka\\_-](#page-31-2)

[\[CP\\_SWS\\_Mka\\_-](#page-33-0)

[\[CP\\_SWS\\_Mka\\_-](#page-33-1)

[\[CP\\_SWS\\_Mka\\_-](#page-33-2)

[\[CP\\_SWS\\_Mka\\_-](#page-34-0)

[\[CP\\_SWS\\_Mka\\_-](#page-34-1)

[\[CP\\_SWS\\_Mka\\_-](#page-31-3)

[\[CP\\_SWS\\_Mka\\_-](#page-32-0)

[\[CP\\_SWS\\_Mka\\_-](#page-32-1)

[\[CP\\_SWS\\_Mka\\_-](#page-32-2)

[\[CP\\_SWS\\_Mka\\_-](#page-33-3)

[\[CP\\_SWS\\_Mka\\_-](#page-110-1)

[\[CP\\_SWS\\_Mka\\_-](#page-46-5)

[00034\]](#page-26-2)

[00035\]](#page-26-4)

[00036\]](#page-26-1)

[00037\]](#page-24-1)

[00200\]](#page-28-2)

[00201\]](#page-29-2)

[00202\]](#page-29-3)

[00203\]](#page-30-1)

[00301\]](#page-31-1)

[00302\]](#page-31-2)

[00304\]](#page-33-0)

[00305\]](#page-33-1)

[00306\]](#page-33-2)

[00307\]](#page-34-0)

[00308\]](#page-34-1)

[00309\]](#page-31-3)

[00310\]](#page-32-0)

[00311\]](#page-32-1)

[00312\]](#page-32-2)

[00313\]](#page-33-3)

[00999\]](#page-110-1)

[01001\]](#page-46-5)

4

Definition of API function Mka\_Init

Definition of datatype Mka\_MacSecConfigType

Definition of datatype Mka\_ValidateFramesType

Definition of imported datatypes of module Mka

Definition of datatype Mka\_Stats\_Tx\_SecYType

Definition of datatype Mka\_Stats\_Rx\_SecYType

5

117 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Definition of datatype Mka\_Stats\_Tx\_ScType

Definition of mandatory interfaces required by module Mka

Definition of optional interfaces requested by module Mka

Definition of datatype Mka\_ConfidentialityOffsetType

**Number Heading**

[\[CP\\_SWS\\_Mka\\_-](#page-48-4)

[\[CP\\_SWS\\_Mka\\_-](#page-50-5)

[\[CP\\_SWS\\_Mka\\_-](#page-51-4)

[\[CP\\_SWS\\_Mka\\_-](#page-59-4)

[\[CP\\_SWS\\_Mka\\_-](#page-54-1)

[\[CP\\_SWS\\_Mka\\_-](#page-54-2)

[\[CP\\_SWS\\_Mka\\_-](#page-56-3)

[\[CP\\_SWS\\_Mka\\_-](#page-56-4)

[\[CP\\_SWS\\_Mka\\_-](#page-57-3)

[\[CP\\_SWS\\_Mka\\_-](#page-57-4)

[\[CP\\_SWS\\_Mka\\_-](#page-58-1)

[\[CP\\_SWS\\_Mka\\_-](#page-58-2)

[\[CP\\_SWS\\_Mka\\_-](#page-45-0)

[\[CP\\_SWS\\_Mka\\_-](#page-35-4)

[\[CP\\_SWS\\_Mka\\_-](#page-37-4)

[\[CP\\_SWS\\_Mka\\_-](#page-37-5)

[\[CP\\_SWS\\_Mka\\_-](#page-35-5)

[\[CP\\_SWS\\_Mka\\_-](#page-60-1)

[\[CP\\_SWS\\_Mka\\_-](#page-60-2)

[\[CP\\_SWS\\_Mka\\_-](#page-38-0)

[\[CP\\_SWS\\_Mka\\_-](#page-39-2)

[\[CP\\_SWS\\_Mka\\_-](#page-38-5)

[01002\]](#page-48-4)

[01003\]](#page-50-5)

[01004\]](#page-51-4)

[01005\]](#page-59-4)

[01006\]](#page-54-1)

[01007\]](#page-54-2)

[01008\]](#page-56-3)

[01009\]](#page-56-4)

[01010\]](#page-57-3)

[01011\]](#page-57-4)

[01012\]](#page-58-1)

[01013\]](#page-58-2)

[91001\]](#page-45-0)

[91002\]](#page-35-4)

[91003\]](#page-37-4)

[91004\]](#page-37-5)

[91005\]](#page-35-5)

[91006\]](#page-60-1)

[91007\]](#page-60-2)

[91008\]](#page-38-0)

[91009\]](#page-39-2)

[91010\]](#page-38-5)

4

Definition of datatype Mka\_Stats\_Rx\_ScType

Definition of datatype Mka\_SakKeyPtrType

Definition of API function Mka\_GetVersionInfo

Definition of API function Mka\_SetCknStatus

Definition of API function Mka\_GetCknStatus

Definition of API function Mka\_GetPaeStatus

Definition of API function Mka\_GetMacSecStatistics

Definition of API function Mka\_SetPaePermissiveMode

Definition of callback function Mka\_GetMacSecStatisticsNotification

Definition of callback function Mka\_MacSecUpdateSecYNotification

Definition of callback function Mka\_MacSecAddTxSaNotification

Definition of API function Mka\_GetEnable

Definition of API function Mka\_SetEnable

Definition of API function Mka\_StartPae

Definition of datatype Mka\_MkaStatus

Definition of datatype Mka\_ConfigType

Definition of datatype Mka\_PaeStatusType

Definition of datatype Mka\_Stats\_SecYType

Definition of callback function Mka\_RxIndication

Definition of callback function Mka\_TxConfirmation

5

118 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Definition of API function Mka\_LinkStateChange

Definition of datatype Mka\_PermissiveModeType

**Number Heading**

[\[CP\\_SWS\\_Mka\\_-](#page-40-2)

[\[CP\\_SWS\\_Mka\\_-](#page-42-4)

[\[CP\\_SWS\\_Mka\\_-](#page-41-1)

[\[CP\\_SWS\\_Mka\\_-](#page-45-1)

[\[CP\\_SWS\\_Mka\\_-](#page-46-4)

[\[CP\\_SWS\\_Mka\\_-](#page-47-1)

[\[CP\\_SWS\\_Mka\\_-](#page-49-2)

[\[CP\\_SWS\\_Mka\\_-](#page-49-3)

[\[CP\\_SWS\\_Mka\\_-](#page-52-0)

[\[CP\\_SWS\\_Mka\\_-](#page-48-3)

[\[CP\\_SWS\\_Mka\\_-](#page-50-4)

[\[CP\\_SWS\\_Mka\\_-](#page-51-3)

[\[CP\\_SWS\\_Mka\\_-](#page-52-5)

[\[CP\\_SWS\\_Mka\\_-](#page-53-0)

[\[CP\\_SWS\\_Mka\\_-](#page-44-4)

[\[CP\\_SWS\\_Mka\\_-](#page-44-5)

[\[CP\\_SWS\\_Mka\\_-](#page-43-2)

[\[CP\\_SWS\\_Mka\\_-](#page-42-5)

[\[CP\\_SWS\\_Mka\\_-](#page-54-3)

[\[CP\\_SWS\\_Mka\\_-](#page-55-4)

[\[CP\\_SWS\\_Mka\\_-](#page-55-0)

[\[CP\\_SWS\\_Mka\\_-](#page-56-0)

[91011\]](#page-40-2)

[91012\]](#page-42-4)

[91013\]](#page-41-1)

[91014\]](#page-45-1)

[91015\]](#page-46-4)

[91016\]](#page-47-1)

[91017\]](#page-49-2)

[91018\]](#page-49-3)

[91019\]](#page-52-0)

[91020\]](#page-48-3)

[91021\]](#page-50-4)

[91022\]](#page-51-3)

[91023\]](#page-52-5)

[91024\]](#page-53-0)

[91025\]](#page-44-4)

[91026\]](#page-44-5)

[91027\]](#page-43-2)

[91028\]](#page-42-5)

[91029\]](#page-54-3)

[91030\]](#page-55-4)

[91031\]](#page-55-0)

[91032\]](#page-56-0)

4

Definition of scheduled function Mka\_MainFunction

Definiton of development errors in module Mka

Notification> [\[ECUC\\_Mka\\_00001\]](#page-65-5) Definition of EcucModuleDef Mka

[\[ECUC\\_Mka\\_00002\]](#page-66-2) Definition of EcucParamConfContainerDef MkaGeneral [\[ECUC\\_Mka\\_00003\]](#page-82-4) Definition of EcucParamConfContainerDef MkaPaeInstance [\[ECUC\\_Mka\\_00004\]](#page-74-2) Definition of EcucFloatParamDef MkaRetryBaseDelay [\[ECUC\\_Mka\\_00005\]](#page-74-3) Definition of EcucFloatParamDef MkaRetryCyclicDelay

[\[ECUC\\_Mka\\_00007\]](#page-68-3) Definition of EcucFloatParamDef MkaHelloTime [\[ECUC\\_Mka\\_00009\]](#page-69-2) Definition of EcucFloatParamDef MkaLifeTime

[\[ECUC\\_Mka\\_00011\]](#page-84-3) Definition of EcucIntegerParamDef MkaPaeIdx [\[ECUC\\_Mka\\_00012\]](#page-72-2) Definition of EcucBooleanParamDef MkaAutoStart [\[ECUC\\_Mka\\_00013\]](#page-85-1) Definition of EcucReferenceDef MkaEthIfControllerRef [\[ECUC\\_Mka\\_00014\]](#page-85-5) Definition of EcucReferenceDef MkaSwitchPortRef [\[ECUC\\_Mka\\_00015\]](#page-92-1) Definition of EcucIntegerParamDef MkaBypassVlan

[\[ECUC\\_Mka\\_00010\]](#page-70-1) Definition of EcucFloatParamDef MkaSakRetireTime

[\[ECUC\\_Mka\\_00016\]](#page-91-2) Definition of EcucIntegerParamDef MkaBypassEtherType

[\[ECUC\\_Mka\\_00022\]](#page-93-4) Definition of EcucIntegerParamDef MkaKeyServerPriority [\[ECUC\\_Mka\\_00024\]](#page-75-1) Definition of EcucFloatParamDef MkaSakRekeyTimeSpan [\[ECUC\\_Mka\\_00025\]](#page-77-1) Definition of EcucEnumerationParamDef MkaMacSecCapability

[\[ECUC\\_Mka\\_00018\]](#page-83-3) Definition of EcucEnumerationParamDef MkaOnFailPermissiveMode [\[ECUC\\_Mka\\_00019\]](#page-84-1) Definition of EcucFloatParamDef MkaOnFailPermissiveModeTimeout [\[ECUC\\_Mka\\_00021\]](#page-76-4) Definition of EcucParamConfContainerDef MkaCryptoAlgoConfig

[\[ECUC\\_Mka\\_00026\]](#page-77-3) Definition of EcucEnumerationParamDef MkaMacSecConfidentialityOffset

[\[ECUC\\_Mka\\_00028\]](#page-78-3) Definition of EcucIntegerParamDef MkaMacSecReplayProtectionWindow

5

119 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

[\[ECUC\\_Mka\\_00027\]](#page-78-1) Definition of EcucBooleanParamDef MkaMacSecReplayProtection

[\[ECUC\\_Mka\\_00033\]](#page-71-1) Definition of EcucParamConfContainerDef MkaPaeConfiguration

[\[ECUC\\_Mka\\_00034\]](#page-67-1) Definition of EcucBooleanParamDef MkaDevErrorDetect [\[ECUC\\_Mka\\_00035\]](#page-69-3) Definition of EcucFloatParamDef MkaMainFunctionPeriod [\[ECUC\\_Mka\\_00036\]](#page-70-3) Definition of EcucBooleanParamDef MkaVersionInfoApi

[\[ECUC\\_Mka\\_00017\]](#page-90-5) Definition of EcucParamConfContainerDef MkaKay

[\[ECUC\\_Mka\\_00029\]](#page-93-5) Definition of EcucEnumerationParamDef MkaRole [\[ECUC\\_Mka\\_00031\]](#page-94-1) Definition of EcucStringParamDef MkaSrcMacAddress [\[ECUC\\_Mka\\_00032\]](#page-92-3) Definition of EcucStringParamDef MkaDstMacAddress

Definition of callback function Mka\_MacSecAddRxSaNotification

Definition of configurable interface <User\_GetMacSecStatisticsCallback

**Number Heading**

[\[CP\\_SWS\\_Mka\\_-](#page-57-0)

[\[CP\\_SWS\\_Mka\\_-](#page-59-5)

[\[CP\\_SWS\\_Mka\\_-](#page-27-4)

[\[CP\\_SWS\\_Mka\\_-](#page-61-2)

[91033\]](#page-57-0)

[91034\]](#page-59-5)

[91035\]](#page-27-4)

[91036\]](#page-61-2)

4

[\[ECUC\\_Mka\\_00037\]](#page-73-1) Definition of EcucIntegerParamDef MkaPaeConfigurationIdx [\[ECUC\\_Mka\\_00038\]](#page-95-1) Definition of EcucParamConfContainerDef MkaKayParticipant [\[ECUC\\_Mka\\_00040\]](#page-97-4) Definition of EcucReferenceDef MkaCryptoCknCakKeyRef [\[ECUC\\_Mka\\_00041\]](#page-101-1) Definition of EcucReferenceDef MkaCryptoRandomJobRef [\[ECUC\\_Mka\\_00042\]](#page-98-3) Definition of EcucReferenceDef MkaCryptoIckDeriveJobRef [\[ECUC\\_Mka\\_00043\]](#page-99-1) Definition of EcucReferenceDef MkaCryptoIcvGenerateJobRef [\[ECUC\\_Mka\\_00044\]](#page-99-3) Definition of EcucReferenceDef MkaCryptoIcvVerifyJobRef [\[ECUC\\_Mka\\_00045\]](#page-100-1) Definition of EcucReferenceDef MkaCryptoKekDeriveJobRef

[\[ECUC\\_Mka\\_00046\]](#page-101-3) Definition of EcucReferenceDef MkaCryptoSakKeyRef [\[ECUC\\_Mka\\_00047\]](#page-100-5) Definition of EcucReferenceDef MkaCryptoKeyWrapJobRef

[\[ECUC\\_Mka\\_00049\]](#page-96-2) Definition of EcucBooleanParamDef MkaParticipantActivate [\[ECUC\\_Mka\\_00050\]](#page-81-5) Definition of EcucParamConfContainerDef MkaCipherSuites [\[ECUC\\_Mka\\_00051\]](#page-82-3) Definition of EcucIntegerParamDef MkaMacSecCipherSuitePrio [\[ECUC\\_Mka\\_00052\]](#page-81-3) Definition of EcucEnumerationParamDef MkaMacSecCipherSuite [\[ECUC\\_Mka\\_00053\]](#page-76-3) Definition of EcucIntegerParamDef MkaCryptoAlgoConfigIdx

[\[ECUC\\_Mka\\_00055\]](#page-103-4) Definition of EcucParamConfContainerDef MkaKayDemEventParameterRefs

[\[ECUC\\_Mka\\_00057\]](#page-104-3) Definition of EcucReferenceDef MKA\_E\_KEY\_NOT\_PRESENT\_INSTANCE [\[ECUC\\_Mka\\_00058\]](#page-104-1) Definition of EcucReferenceDef MKA\_E\_KEY\_MISMATCH\_INSTANCE [\[ECUC\\_Mka\\_00059\]](#page-103-3) Definition of EcucReferenceDef MKA\_E\_ALGO\_MISMATCH\_INSTANCE

[\[ECUC\\_Mka\\_00061\]](#page-68-1) Definition of EcucBooleanParamDef MkaEnableSecurityEventReporting

[\[ECUC\\_Mka\\_00063\]](#page-106-2) Definition of EcucReferenceDef SEV\_MKA\_AUTHENTICATION\_FAILURE

Definition of EcucReferenceDef SEV\_MKA\_CIPHER\_SUITE\_NOT\_

[\[ECUC\\_Mka\\_00056\]](#page-105-2) Definition of EcucReferenceDef MKA\_E\_TIMEOUT\_INSTANCE

[\[ECUC\\_Mka\\_00060\]](#page-100-3) Definition of EcucReferenceDef MkaCryptoKeyUnwrapJobRef

[\[ECUC\\_Mka\\_00064\]](#page-108-3) Definition of EcucReferenceDef SEV\_MKA\_TIMEOUT

[\[ECUC\\_Mka\\_00068\]](#page-89-4) Definition of EcucParamConfContainerDef MkaPaeTxPdu

[\[ECUC\\_Mka\\_00071\]](#page-88-4) Definition of EcucParamConfContainerDef MkaPaeRxPdu

[\[ECUC\\_Mka\\_00069\]](#page-90-4) Definition of EcucReferenceDef MkaPaeTxPduRef [\[ECUC\\_Mka\\_00070\]](#page-90-2) Definition of EcucIntegerParamDef MkaPaeTxPduId

[\[ECUC\\_Mka\\_00072\]](#page-89-3) Definition of EcucReferenceDef MkaPaeRxPduRef [\[ECUC\\_Mka\\_00073\]](#page-88-3) Definition of EcucIntegerParamDef MkaPaeRxPduId

SUPPORTED

[\[ECUC\\_Mka\\_00062\]](#page-105-3) Definition of EcucParamConfContainerDef MkaSecurityEventRefs

[\[ECUC\\_Mka\\_00065\]](#page-107-3) Definition of EcucReferenceDef SEV\_MKA\_PORT\_NOT\_ENABLED

[\[ECUC\\_Mka\\_00067\]](#page-108-2) Definition of EcucReferenceDef SEV\_MKA\_PORT\_NUMBER\_CHANGE

[\[ECUC\\_Mka\\_00074\]](#page-97-0) Definition of EcucReferenceDef MkaCryptoHashKey128DerivationJobRef [\[ECUC\\_Mka\\_00075\]](#page-98-0) Definition of EcucReferenceDef MkaCryptoHashKey256DerivationJobRef 5

120 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

[\[ECUC\\_Mka\\_00048\]](#page-97-3) Definition of EcucReferenceDef MkaCryptoAlgoRef

[\[ECUC\\_Mka\\_00054\]](#page-85-3) Definition of EcucReferenceDef MkaPaeConfRef

**Number Heading**

[\[ECUC\\_Mka\\_00066\]](#page-107-2)

4

**Table B.4: Added Specification Items in R24-11**

121 of 121 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Definition of EcucFunctionNameDef MkaGetMacSecStatisticsCallback

**Number Heading**

Notification

<span id="page-120-0"></span>**B.2.5 Changed Specification Items in R24-11**

<span id="page-120-1"></span>**B.2.6 Deleted Specification Items in R24-11**

[\[ECUC\\_Mka\\_00076\]](#page-72-4)

none

none