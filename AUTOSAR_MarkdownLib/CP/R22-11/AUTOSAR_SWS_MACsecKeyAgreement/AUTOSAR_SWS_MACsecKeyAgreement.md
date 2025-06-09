**Document Title** Specification of MACsec Key

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1066

Agreement

**Document Change History**

1 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-9-0) 10

[5.2 Indirect connection to EthDriver, EthSwitchDriver and EthTransceiver-](#page-10-0)

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Connection to Ethernet Interface \(EthIf\)](#page-9-1) . . . . . . . . . . . . . . . . . 10

[5.3 Connection to Crypto Service Manager \(CSM\)](#page-10-1) . . . . . . . . . . . . . . 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-13-0) 14

[7.1 Background and rationale](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Motivation](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.1 Functional components](#page-15-0) . . . . . . . . . . . . . . . . . . . . . 16 [7.2.1.1 Port Access Entity \(PAE\)](#page-15-1) . . . . . . . . . . . . . . . . 16 [7.2.1.2 MACsec Key Agreement Entity \(KaY\)](#page-16-0) . . . . . . . . . 17

[7.3 General Requirements](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.4 Limitations](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4.1 Limitations on MKA Entity](#page-19-1) . . . . . . . . . . . . . . . . . . . . 20 [7.5 Cryptographic requirements](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6 Communication with MACsec Entity \(SecY\)](#page-20-0) . . . . . . . . . . . . . . . 21 [7.7 Configurable behavior of MKA](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [7.7.1 MKA behavior](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.7.2 MKA Error Handling](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . 23 [7.8 Error Classification](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.8.1 Development Errors](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . 24 [7.8.2 Runtime Errors](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.8.3 Transient Faults](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.8.4 Production Errors](#page-23-4) . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.8.5 Extended Production Errors](#page-24-0) . . . . . . . . . . . . . . . . . . . 25 [7.8.5.1 MKA\\_E\\_TIMEOUT\\_INSTANCE](#page-24-1) . . . . . . . . . . . . 25 [7.8.5.2 MKA\\_E\\_KEY\\_NOT\\_PRESENT\\_INSTANCE](#page-25-0) . . . . . 26 [7.8.5.3 MKA\\_E\\_KEY\\_MISMATCH\\_INSTANCE](#page-25-1) . . . . . . . . 26 [7.8.5.4 MKA\\_E\\_ALGO\\_MISMATCH\\_INSTANCE](#page-26-0) . . . . . . . 27

3 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

[Driver](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[8 API specification](#page-27-0) 28

[9 Sequence diagrams](#page-47-0) 48

4 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

[9.1 Communication initialization with MACsec](#page-48-0) . . . . . . . . . . . . . . . . 49 [9.2 Communication initialization with MACsec and Switch](#page-49-0) . . . . . . . . . 50

[8.1 Imported types](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2 Type definitions](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.1 Mka\\_MacSecConfigType](#page-27-3) . . . . . . . . . . . . . . . . . . . . 28 [8.2.2 Mka\\_ValidateFramesType](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [8.2.3 Mka\\_ConfidentialityOffsetType](#page-29-0) . . . . . . . . . . . . . . . . . 30 [8.2.4 Mka\\_Stats\\_Tx\\_SecYType](#page-29-1) . . . . . . . . . . . . . . . . . . . . 30 [8.2.5 Mka\\_Stats\\_Rx\\_SecYType](#page-30-0) . . . . . . . . . . . . . . . . . . . 31 [8.2.6 Mka\\_Stats\\_Tx\\_ScType](#page-31-0) . . . . . . . . . . . . . . . . . . . . . 32 [8.2.7 Mka\\_Stats\\_Rx\\_ScType](#page-31-1) . . . . . . . . . . . . . . . . . . . . . 32 [8.2.8 Mka\\_SakKeyPtrType](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.9 Mka\\_PermissiveModeType](#page-33-0) . . . . . . . . . . . . . . . . . . . 34 [8.2.10 Mka\\_Stats\\_SecYType](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.11 Mka\\_PaeStatusType](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.12 Mka\\_MkaStatusType](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.13 Mka\\_ConfigType](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3 Function definitions](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.1 Mka\\_Init](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.2 Mka\\_GetVersionInfo](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.3 Mka\\_SetCknStatus](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . 37 [8.3.4 Mka\\_GetCknStatus](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.5 Mka\\_SetEnable](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.6 Mka\\_GetEnable](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.3.7 Mka\\_GetPaeStatus](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . 39 [8.3.8 Mka\\_SetPaePermissiveMode](#page-39-0) . . . . . . . . . . . . . . . . . . 40 [8.3.9 Mka\\_StartPae](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.10 Mka\\_GetMacSecStatistics](#page-40-1) . . . . . . . . . . . . . . . . . . . 41 [8.3.11 Mka\\_LinkStateChange](#page-41-0) . . . . . . . . . . . . . . . . . . . . . 42 [8.4 Callback notifications](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.4.1 Mka\\_GetMacSecStatisticsNotification](#page-41-2) . . . . . . . . . . . . . 42 [8.4.2 Mka\\_RxIndication](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.4.3 Mka\\_TxConfirmation](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . 44 [8.4.4 Mka\\_MacSecUpdateSecYNotification](#page-43-1) . . . . . . . . . . . . . 44 [8.4.5 Mka\\_MacSecAddTxSaNotification](#page-44-0) . . . . . . . . . . . . . . . 45 [8.4.6 Mka\\_MacSecAddRxSaNotification](#page-44-1) . . . . . . . . . . . . . . . 45 [8.5 Scheduled functions](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.5.1 Mka\\_MainFunction](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . 46 [8.6 Expected interfaces](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.6.1 Mandatory interfaces](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . 46 [8.6.2 Optional interfaces](#page-45-3) . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.6.3 Configurable interfaces](#page-46-0) . . . . . . . . . . . . . . . . . . . . . 47 [8.7 Service Interfaces](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47

[10 Configuration specification](#page-50-0) 51

[A Not applicable requirements](#page-75-0) 76

5 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

[10.1 How to read this chapter](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [10.2 Containers and configuration parameters](#page-50-2) . . . . . . . . . . . . . . . . . 51 [10.2.1 Mka](#page-50-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [10.2.2 MkaGeneral](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.2.3 MkaPaeConfiguration](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . 55 [10.2.4 MkaCryptoAlgoConfig](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . 57 [10.2.5 MkaCipherSuites](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . 61 [10.2.6 MkaPaeInstance](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . 62 [10.2.7 MkaKay](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [10.2.8 MkaKayParticipant](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . 68 [10.2.9 MkaKayDemEventParameterRefs](#page-73-0) . . . . . . . . . . . . . . . 74 [10.3 Published Information](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 75

<span id="page-5-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module MKA.

This specification describes the functionality, API and the configuration for the AU-

6 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-7-3) AUTOSAR glossary].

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

7 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-7-5"></span>[3] Requirements on MACsec AUTOSAR\_RS\_MACsec

(MAC) Security

Access Control

AUTOSAR provides

MKA.

AUTOSAR\_SWS\_BSWGeneral

<https://tools.ietf.org/html/rfc3394>

<span id="page-7-2"></span>**3.2 Related specification**

which is also valid for MKA.

required specification for MKA.

<span id="page-7-3"></span>[1] Glossary

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-7-6"></span>[4] IEEE Standard for Local and metropolitan area networks-Media Access Control

<span id="page-7-7"></span>[5] IEEE Standard for Local and Metropolitan Area Networks–Port-Based Network

• a General Specification on Basic Software modules [\[2,](#page-7-4) SWS BSW General],

• a MACsec Requirements Specification [\[3,](#page-7-5) RS MACsec] which is also valid for

Thus, the specification [\[2,](#page-7-4) SWS BSW General] shall be considered as additional and

8 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-7-4"></span>[2] General Specification of Basic Software Modules

<https://ieeexplore.ieee.org/document/8585421>

<https://ieeexplore.ieee.org/document/9018454>

<span id="page-7-8"></span>[6] Advanced Encryption Standard (AES) Key Wrap Algorithm

<span id="page-8-0"></span>**4 Constraints and assumptions**

This document does not cover the integration neither requirements of the MACsec

• Only participants authentication based on Connectivity Association pre-shared keys (CAKs) is supported. (EAP-TLS, EAP-IKEv2, and other variants are not

• Only MACsec between direct peers is supported (e.g. Point-to-Point configura-

• MACsec Cipher Suites is the only currently supported EAPoL-Announcement

• Dynamic Key Server election based on Key Server priority is not supported (Roles

Automotive systems require quicker start-up times for the devices connected to the on-board network, hence the protocol convergence time must be tuned accordingly.

9 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

The AUTOSAR MACsec implementation currently has the following limitations:

protocol as it is an IEEE published standard [\[4,](#page-7-6) IEEE 802.1AE-2018].

• Point-to-Multipoint configurations are not supported.

**–** Access Information → TLV Type 111

**–** NID → TLV Type 114

are set per configuration and fixed).

**–** KMD → Parameter set type 6

<span id="page-8-2"></span>**4.2 Applicability to car domains**

**–** Key Management Domain → TLV Type 113

**–** Distributed CAK → Parameter set type 5

**–** ICV Indicator → Parameter set type 255

• In-service upgrades with EAPoL-MKA frames are not supported.

The following EAPoL Announcements are currently not required:

• The following MKPDU Parameter sets are currently not required:

• Temporary suspension of MKA operation is not supported.

<span id="page-8-1"></span>**4.1 Limitations**

supported).

tions).

TLV.

<span id="page-9-0"></span>**5 Dependencies to other modules**

<span id="page-9-1"></span>**5.1 Connection to Ethernet Interface (EthIf)**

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

10 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Secure Channel through the provided port. If MACsec is not configured in the port, the

<span id="page-10-0"></span>**5.2 Indirect connection to EthDriver, EthSwitchDriver and Eth-**

In case the MACsec Entity is offloaded to a HW device, the MKA module is indirectly connected to the EthDriver, EthSwitchDriver, and EthTranceiverDriver through the EthInterface. This connection is needed in order to establish, configure, and manage the needed MACsec Secure Channels. There are functions in the interface of the

Establishing a Secure Channel is done via the MACsec Key Agreement protocol, the MKA module will handle all protocol steps. These specific protocol datagrams are setup and organized by the MKA module. Thus, the MKA module provides via the existing function call the datagram to the Ethernet Interface, which then sends the datagram to the communication peer. This behavior is handled via a specific pair EtherType and message type, and is set via the interface. With this EtherType, the Ethernet Interface

The MKA module requires a connection to the cryptographic BSW modules of AU-TOSAR. This allows the MKA module to derive and use the needed keys and to interact with the cryptographic algorithms as specified in [\[5,](#page-7-7) IEEE-802.1X-2020] and [\[4,](#page-7-6)

For cryptographic usage, the MKA module needs following support from the BSW

• KDF (as described in [\[5,](#page-7-7) IEEE-802.1AE-2018] chapter 6.2.1) to derive ICK and

• AES-CMAC, which uses AES CMAC with 128bits, using ICK to generate and

• A function to generate random data (for SAK and Member Identifier).

• AES-KEYWRAP based on [\[6,](#page-7-8) RFC 3394] to encrypt keys for transmission.

11 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

EthDriver, EthSwitchDriver and EthTransceiverDriver for that purpose.

<span id="page-10-1"></span>**5.3 Connection to Crypto Service Manager (CSM)**

MKA module call will be skipped.

**TransceiverDriver**

will handle the datagram on Rx and Tx trace.

IEEE-802.1AE-2018].

KEK from CAK.

validate MKA message ICVs.

crypto:

[\[CP\\_SWS\\_Mka\\_00001\]](#page-16-2) [\[CP\\_SWS\\_Mka\\_00002\]](#page-16-3) [\[CP\\_SWS\\_Mka\\_00003\]](#page-16-4) [\[CP\\_SWS\\_Mka\\_00004\]](#page-16-5) [\[CP\\_SWS\\_Mka\\_00005\]](#page-17-0) [\[CP\\_SWS\\_Mka\\_00006\]](#page-17-1) [\[CP\\_SWS\\_Mka\\_00007\]](#page-17-2) [\[CP\\_SWS\\_Mka\\_00008\]](#page-17-3) [\[CP\\_SWS\\_Mka\\_00009\]](#page-17-4) [\[CP\\_SWS\\_Mka\\_00011\]](#page-18-0) [\[CP\\_SWS\\_Mka\\_00015\]](#page-19-3) [\[CP\\_SWS\\_Mka\\_00016\]](#page-19-4) [\[CP\\_SWS\\_Mka\\_00017\]](#page-19-5) [\[CP\\_SWS\\_Mka\\_00024\]](#page-21-1) [\[CP\\_SWS\\_Mka\\_00031\]](#page-22-2) [\[CP\\_SWS\\_Mka\\_00032\]](#page-22-3)

[\[CP\\_SWS\\_Mka\\_00001\]](#page-16-2) [\[CP\\_SWS\\_Mka\\_00002\]](#page-16-3) [\[CP\\_SWS\\_Mka\\_00006\]](#page-17-1) [\[CP\\_SWS\\_Mka\\_00008\]](#page-17-3) [\[CP\\_SWS\\_Mka\\_00011\]](#page-18-0) [\[CP\\_SWS\\_Mka\\_00024\]](#page-21-1)

[\[CP\\_SWS\\_Mka\\_00028\]](#page-21-4) [\[CP\\_SWS\\_Mka\\_00029\]](#page-21-5)

[\[CP\\_SWS\\_Mka\\_00003\]](#page-16-4) [\[CP\\_SWS\\_Mka\\_00004\]](#page-16-5)

[\[CP\\_SWS\\_Mka\\_00003\]](#page-16-4) [\[CP\\_SWS\\_Mka\\_00004\]](#page-16-5)

[\[CP\\_SWS\\_Mka\\_CONSTR\\_00019\]](#page-19-6) [\[CP\\_SWS\\_Mka\\_CONSTR\\_00020\]](#page-20-1)

[\[CP\\_SWS\\_Mka\\_00002\]](#page-16-3)

[\[CP\\_SWS\\_Mka\\_00030\]](#page-21-6)

[\[CP\\_SWS\\_Mka\\_00999\]](#page-75-1)

[\[CP\\_SWS\\_Mka\\_00008\]](#page-17-3)

[\[CP\\_SWS\\_Mka\\_00999\]](#page-75-1)

[\[CP\\_SWS\\_Mka\\_CONSTR\\_00020\]](#page-20-1)

MACsec status control [\[CP\\_SWS\\_Mka\\_00026\]](#page-21-2) [\[CP\\_SWS\\_Mka\\_00027\]](#page-21-3)

<span id="page-11-0"></span>**6 Requirements Tracing**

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

<span id="page-11-11"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-1"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-2"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-3"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-10"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-12"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-4"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-5"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-9"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-6"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-13"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-14"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-7"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-15"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-16"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-8"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-17"></span>**[FO\_RS\_MACsec\_-**

<span id="page-11-18"></span>**[FO\_RS\_MACsec\_-**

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

The following tables reference the requirements specified in the documents listed in [section](#page-7-2) [3.2](#page-7-2) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled

MACsec Protocol support [\[CP\\_SWS\\_Mka\\_00999\]](#page-75-1)

MACsec Security Events [\[CP\\_SWS\\_Mka\\_00025\]](#page-21-7)

Support of integrity and confidentiality [\[CP\\_SWS\\_Mka\\_00008\]](#page-17-3)

MAC Security TAG [\[CP\\_SWS\\_Mka\\_00999\]](#page-75-1)

MACsec EtherType [\[CP\\_SWS\\_Mka\\_00999\]](#page-75-1)

Secure Channel Identifier (SCI) [\[CP\\_SWS\\_Mka\\_00999\]](#page-75-1)

Secure Data [\[CP\\_SWS\\_Mka\\_00999\]](#page-75-1)

Protect function in software solution [\[CP\\_SWS\\_Mka\\_00999\]](#page-75-1)

5

12 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Integrity Check Value (ICV) [\[CP\\_SWS\\_Mka\\_CONSTR\\_00019\]](#page-19-6)

4

Support of MKA Packets [\[CP\\_SWS\\_Mka\\_00001\]](#page-16-2) [\[CP\\_SWS\\_Mka\\_00008\]](#page-17-3)

Pre-shared key support [\[CP\\_SWS\\_Mka\\_00001\]](#page-16-2) [\[CP\\_SWS\\_Mka\\_00005\]](#page-17-0)

Key selection via CKN [\[CP\\_SWS\\_Mka\\_00001\]](#page-16-2) [\[CP\\_SWS\\_Mka\\_00005\]](#page-17-0)

Support of Key Encryption Key (KEK) [\[CP\\_SWS\\_Mka\\_00001\]](#page-16-2) [\[CP\\_SWS\\_Mka\\_00006\]](#page-17-1)

Validation function for ICVs [\[CP\\_SWS\\_Mka\\_00001\]](#page-16-2) [\[CP\\_SWS\\_Mka\\_00006\]](#page-17-1)

MKA rekey conditions [\[CP\\_SWS\\_Mka\\_00013\]](#page-18-2) [\[CP\\_SWS\\_Mka\\_00014\]](#page-18-3)

Generation function for ICVs [\[CP\\_SWS\\_Mka\\_00999\]](#page-75-1)

MACsec participants per link [\[CP\\_SWS\\_Mka\\_00015\]](#page-19-3)

MKA SC establishment retry phase [\[CP\\_SWS\\_Mka\\_00012\]](#page-18-1)

<span id="page-12-15"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[CP\\_SWS\\_Mka\\_00200\]](#page-24-2) [\[CP\\_SWS\\_Mka\\_00201\]](#page-25-2)

<span id="page-12-16"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[CP\\_SWS\\_Mka\\_00200\]](#page-24-2) [\[CP\\_SWS\\_Mka\\_00201\]](#page-25-2)

**Table 6.1: RequirementsTracing**

13 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

GCM-based cipher support [\[CP\\_SWS\\_Mka\\_CONSTR\\_00019\]](#page-19-6)

[\[CP\\_SWS\\_Mka\\_00016\]](#page-19-4)

[\[CP\\_SWS\\_Mka\\_00006\]](#page-17-1)

[\[CP\\_SWS\\_Mka\\_00009\]](#page-17-4)

[\[CP\\_SWS\\_Mka\\_00009\]](#page-17-4)

[\[CP\\_SWS\\_Mka\\_00007\]](#page-17-2)

[\[CP\\_SWS\\_Mka\\_00009\]](#page-17-4)

[\[CP\\_SWS\\_Mka\\_00023\]](#page-20-3)

[\[CP\\_SWS\\_Mka\\_00999\]](#page-75-1)

[\[CP\\_SWS\\_Mka\\_91035\]](#page-23-5)

[\[CP\\_SWS\\_Mka\\_91035\]](#page-23-5)

[\[CP\\_SWS\\_Mka\\_91035\]](#page-23-5)

[\[CP\\_SWS\\_Mka\\_00202\]](#page-25-3) [\[CP\\_SWS\\_Mka\\_00203\]](#page-26-1)

[\[CP\\_SWS\\_Mka\\_00202\]](#page-25-3) [\[CP\\_SWS\\_Mka\\_00203\]](#page-26-1)

[\[CP\\_SWS\\_Mka\\_CONSTR\\_00020\]](#page-20-1)

[\[CP\\_SWS\\_Mka\\_CONSTR\\_00019\]](#page-19-6) [\[CP\\_SWS\\_Mka\\_CONSTR\\_00020\]](#page-20-1)

[\[CP\\_SWS\\_Mka\\_CONSTR\\_00019\]](#page-19-6) [\[CP\\_SWS\\_Mka\\_CONSTR\\_00020\]](#page-20-1)

[\[CP\\_SWS\\_Mka\\_CONSTR\\_00019\]](#page-19-6) [\[CP\\_SWS\\_Mka\\_CONSTR\\_00020\]](#page-20-1)

[\[CP\\_SWS\\_Mka\\_CONSTR\\_00019\]](#page-19-6) [\[CP\\_SWS\\_Mka\\_CONSTR\\_00020\]](#page-20-1)

[\[CP\\_SWS\\_Mka\\_00022\]](#page-20-2) [\[CP\\_SWS\\_Mka\\_00023\]](#page-20-3)

[\[CP\\_SWS\\_Mka\\_00006\]](#page-17-1) [\[CP\\_SWS\\_Mka\\_00022\]](#page-20-2)

**Requirement Description Satisfied by**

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

128 bits of key length

of key length

(ICK)

(KDF)

suites

<span id="page-12-17"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-12-0"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-1"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-2"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-13"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-7"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-8"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-3"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-5"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-6"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-9"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-4"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-18"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-14"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-19"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-12"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-10"></span>**[FO\_RS\_MACsec\_-**

<span id="page-12-11"></span>**[FO\_RS\_MACsec\_-**

**00023]**

**00024]**

**00025]**

**00026]**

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

<span id="page-13-0"></span>**7 Functional specification**

<span id="page-13-1"></span>**7.1 Background and rationale**

cluded in [\[3,](#page-7-5) RS\_MACsec] chapter 4.1.

MKA Module is responsible for:

sociation (CA).

established.

mation updated.

The MKA module supports:

tion.

(KaYs) which belong to an specific PAE.

<span id="page-13-2"></span>**7.2 Motivation**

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

[Figure](#page-14-0) [7.1](#page-14-0) depicts the MACsec Key Agreement protocol parameter sets exchanged to establish a Secure Channel and finally enable MACsec protected secure communica-

14 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

ciation Keys (SAKs) without disrupting the communication channel.

down MACsec related parameters into the MACsec Entity (SecY).

The limitations of the referred IEEE standards are included in [chapter](#page-8-0) [4.](#page-8-0)

Software Layered Architecture of the AUTOSAR Classic Platform.

• Generating (outgoing) and processing (incoming) MKPDUs.

<span id="page-14-0"></span>**Figure 7.1: fig: MACsec Key Agreement sequence with pre-shared key**

[Figure](#page-14-1) [7.2](#page-14-1) provides an architecture overview of the AUTOSAR MKA module in the

<span id="page-14-1"></span>**Figure 7.2: MKA module in the SW Architecture of AUTOSAR CP**

15 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Layered Software Architecture.

Based on the IEEE standards ([\[4,](#page-7-6) IEEE-802.1AE-2018] and [\[5,](#page-7-7) IEEE-802.1X-2020]), the system allows to configure, setup, and run integrity protected and/or encrypted data communication per Ethernet port. This implies that the architecture, specification, and the later implementation enables MACsec on each port when this is configured via AUTOSAR configuration. Additionally, this configuration is not only restricted towards ports. MACsec allows to "bypass" traffic based on EtherType or VLAN-ID. This means

The usage of MACsec will be statically configured in advance for the entities supporting the protocol, the configuration will be based on rules. This includes rules for determining the bypassed traffic. Since the bypassed traffic can be based on VLAN IDs, the handling of MACsec protected networks interacts with VLAN-based communication. Bypassed traffic is available as soon as a link-up of the transceiver occurs, while protected traffic needs to wait for MACsec and its Key-Agreement sequence to finish first.

The Ethernet Interface will behave different for protected and unprotected traffic. The Ethernet Interface (EthIf) sequence is modified in case the controller (and therefore

After receiving a Link-up indication from a MACsec protected port (which could be after a Switch), the Ethernet Interface will trigger the MKA Module to start the MKA Sequence for the corresponding port. Once the MKA module signals the success of the MKA sequence and therefore the proper configuration of MACsec on the port, the Link-Up is propagated to the upper layers (i.e., EthSM or others through the corresponding UL\_LinkStateChg method). This is essential to start the upper layer protocols (e.g.,

This applies as well in case Groups of Ports are defined for the respective network.

In the [\[5,](#page-7-7) IEEE-802.1X-2020] standard the Port Access Entity (PAE) describes the (SW) entity that controls an Ethernet port. This includes allowing traffic to flow or not to flow but also controlling the MACsec functionality based on the MACsec Key

[\[5,](#page-7-7) IEEE-802.1X-2020] defines port based authentication over EAP and, as a particular use case, the MACsec Key Agreement protocol over EAP. In the current version of this document, authentication over EAP is not supported and therefore only authentication

The PAE will take care of orchestrating the initialization and shutdown of MKA instances (defined in next section) and setting the status (enabled/disabled) of the physical or

16 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

virtual controlled port based on the feedback provided by the underlying KaYs.

EthSwt and/or EthTrcv) has to deal with a MACsec protected port.

SOME/IP-SD) as soon as the MACsec protected link is ready to be used.

that MACsec lets selected traffic pass unprotected.

<span id="page-15-0"></span>**7.2.1 Functional components**

Agreement protocol (MKA).

<span id="page-15-1"></span>**7.2.1.1 Port Access Entity (PAE)**

based on pre-shared CA Keys (CAKs) is relevant.

For a better understanding of the PAE structure, refer to [\[5,](#page-7-7) IEEE-802.1X-2020] chapter

Each PAE can have one or multiple MACsec Key Agreement participants (KaY partici-

Each KaY is responsible of recognizing peers which belong to the same CA, distribute and/or install SAKs, and keep the MACsec information up to date during the SC life-

The KaY handles the MKA protocol behavior, including the generation and process of MKPDUs, the control of the cipher suites to use and, the maintenance of the MACsec

<span id="page-16-2"></span>**[CP\_SWS\_Mka\_00001]**{DRAFT} dThe MKA Module shall implement the EAP-MKA protocol version 3 as specified in [\[5,](#page-7-7) IEEE-802.1X-2020] chapter 9 and AUTOSAR Foundation [\[3,](#page-7-5) RS\_MACsec].c*[\(FO\\_RS\\_MACsec\\_00002,](#page-11-1) [FO\\_RS\\_MACsec\\_00003,](#page-11-2) [FO\\_RS\\_MACsec\\_00023,](#page-12-0) [FO\\_RS\\_MACsec\\_00024,](#page-12-1) [FO\\_RS\\_MACsec\\_00025,](#page-12-2) [FO\\_-](#page-12-3)*

Note: The MKA Module should be modeled as described in [\[5,](#page-7-7) IEEE-802.1X-2020]

<span id="page-16-3"></span>**[CP\_SWS\_Mka\_00002]**{DRAFT} dThe MKA Module shall support 1 to n independent Port Access Entities (PAEs) running at the same time through different ports.c*[\(FO\\_-](#page-11-1)*

Note: Each physical (Switch port or transceiver) or virtual (MACsec per SW) port will

<span id="page-16-4"></span>**[CP\_SWS\_Mka\_00003]**{DRAFT} dThe MKA Module shall support a list of VLANs to get MACsec bypassed per PAE (i.e. per physical (Switch port or transceiver) or virtual

The list of bypassed VLANs shall be provided per configuration ([MkaBypassVlan](#page-64-1)).c

<span id="page-16-5"></span>**[CP\_SWS\_Mka\_00004]**{DRAFT} dThe MKA Module shall support a list of EtherTypes to get MACsec bypassed per PAE (i.e. per physical (Switch port or transceiver) or vir-

[T](#page-64-2)he list of bypassed EtherTypes shall be provided per configuration ([MkaBypas-](#page-64-2)

17 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*[\(FO\\_RS\\_MACsec\\_00002,](#page-11-1) [FO\\_RS\\_MACsec\\_00007,](#page-11-4) [FO\\_RS\\_MACsec\\_00008\)](#page-11-5)*

Note: The MACsec by-passed traffic will be unprotected traffic through the port.

*[RS\\_MACsec\\_00002,](#page-11-1) [FO\\_RS\\_MACsec\\_00003,](#page-11-2) [FO\\_RS\\_MACsec\\_00004\)](#page-11-3)*

pants) depending on the CKNs assigned to the Port Access Entity.

related parameters of the MACsec Entity (SecY), including Keys (SAKs).

<span id="page-16-0"></span>**7.2.1.2 MACsec Key Agreement Entity (KaY)**

<span id="page-16-1"></span>**7.3 General Requirements**

support 0 (No MACsec) or 1 PAE.

(MACsec per SW) port).

tual (MACsec per SW) port).

*[RS\\_MACsec\\_00029,](#page-12-3) [FO\\_RS\\_MACsec\\_00033\)](#page-12-4)*

For the excluded parts please refer to [section](#page-8-1) [4.1.](#page-8-1)

12.

time.

chapter 12.

[sEtherType](#page-64-2)).c*[\(FO\\_RS\\_MACsec\\_00002,](#page-11-1) [FO\\_RS\\_MACsec\\_00007,](#page-11-4) [FO\\_RS\\_MAC-](#page-11-5)*

<span id="page-17-0"></span>**[CP\_SWS\_Mka\_00005]**{DRAFT} dThe MKA Module shall support configuring 1 to n

Each configured CKN will start a parallel MACsec participant entity (i.e. [MkaKayPar-](#page-67-1)

Repeated CKNs shall be treated as one for an specific PAE.c*[\(FO\\_RS\\_MACsec\\_00002,](#page-11-1)*

Note: It is recommended to implement a configuration check to avoid duplicated CKNs

<span id="page-17-1"></span>**[CP\_SWS\_Mka\_00006]**{DRAFT} dAn MKA KaY participant ([MkaKayParticipant](#page-67-1)) shall not start transmitting or processing MKPDUs until its respective CAK is available and the derived keys (ICK and KEK) are ready.c*[\(FO\\_RS\\_MACsec\\_00002,](#page-11-1) [FO\\_RS\\_-](#page-11-2) [MACsec\\_00003,](#page-11-2) [FO\\_RS\\_MACsec\\_00025,](#page-12-2) [FO\\_RS\\_MACsec\\_00029,](#page-12-3) [FO\\_RS\\_MAC-](#page-12-5)*

<span id="page-17-2"></span>**[CP\_SWS\_Mka\_00007]**{DRAFT} dThe MKA Module shall support generation of SAKs

<span id="page-17-3"></span>**[CP\_SWS\_Mka\_00008]**{DRAFT} dThe MKA Module shall support the following

c*[\(FO\\_RS\\_MACsec\\_00002,](#page-11-1) [FO\\_RS\\_MACsec\\_00003,](#page-11-2) [FO\\_RS\\_MACsec\\_00010,](#page-11-6) [FO\\_-](#page-11-7)*

<span id="page-17-4"></span>**[CP\_SWS\_Mka\_00009]**{DRAFT} dThe MKA Module shall implement the EAPoL-MKA-Announcement with TLV type 112 (MACsec cipher suites) as specified in [\[5,](#page-7-7) IEEE-

18 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

• Key Derivation Function (KDF), see [\[5,](#page-7-7) IEEE-802.1X-2020] chapter 9.8.1.

Note: The MACsec bypassed traffic will be unprotected traffic through the port.

CKNs in an specific Port Access Entity (PAE).

*[FO\\_RS\\_MACsec\\_00024,](#page-12-1) [FO\\_RS\\_MACsec\\_00025\)](#page-12-2)*

[ticipant](#page-67-1)) through the mentioned PAE.

referred under the same [MkaKay](#page-64-3) instance.

*[sec\\_00030,](#page-12-5) [FO\\_RS\\_MACsec\\_00033\)](#page-12-4)*

• Random Number Generator (RNG)

• Live Peer List → Parameter set type 1

• Potential Peer List → Parameter set type 2

• MACsec SAK Use → Parameter set type 3

• Distributed SAK → Parameter set type 4

• Announcement → Parameter set type 7

*[RS\\_MACsec\\_00017,](#page-11-7) [FO\\_RS\\_MACsec\\_00023\)](#page-12-0)*

• XPN → Parameter set type 8

c*[\(FO\\_RS\\_MACsec\\_00002,](#page-11-1) [FO\\_RS\\_MACsec\\_00031\)](#page-12-6)*

*[sec\\_00008\)](#page-11-5)*

based on:

MKPDU Parameter sets:

• Basic Parameter Set

802.1X-2020] chapter 11.12.3.c*[\(FO\\_RS\\_MACsec\\_00002,](#page-11-1) [FO\\_RS\\_MACsec\\_00027,](#page-12-7)*

Note: The MACsec cipher suite announcement serves for the Key Server to recognize

The EAPoL-Announcement TLV shall be transmitted as a parameter on an EAPoL-MKA Announcement Parameter Set as defined in Figure 11-15 of [\[5,](#page-7-7) IEEE-802.1X-

<span id="page-18-0"></span>**[CP\_SWS\_Mka\_00011]**{DRAFT} dThe role of an MKA instance ([MkaKay](#page-64-3)) shall be set

The Key Server priority shall be configurable ([MkaKeyServerPriority](#page-65-3)), in case it is

<span id="page-18-1"></span>**[CP\_SWS\_Mka\_00012]**{DRAFT} dThe MKA Module shall support retry for the MKA

If an MKA KaY participant ([MkaKayParticipant](#page-67-1)) cannot successfully identify or successfully establish a SC with any participant in the link , it should retry the MKA sequence following a per configuration parametrized *retry base delay with Exponential Back-off* ([MkaRetryBaseDelay](#page-54-1)) until a *retry cyclic delay* ([MkaRetryCyclicDe-](#page-55-0)

Note: As an example, in case [MkaRetryBaseDelay](#page-54-1) = 0.02 and [MkaRetryCyclicDelay](#page-55-0) = 0.5, the retry sequence will be as follows 20ms,

<span id="page-18-2"></span>**[CP\_SWS\_Mka\_00013]**{DRAFT} dThe MKA Instances ([MkaKay](#page-64-3)) configured with the Key Server ([MKA\\_KEY\\_SERVER](#page-65-0)) role shall support re-keying distributed SAKs after a

<span id="page-18-3"></span>**[CP\_SWS\_Mka\_00014]**{DRAFT} dThe MKA Instances configured with the Key Server ([MKA\\_KEY\\_SERVER](#page-65-0)) role shall rekey distributed SAKs in case the packet number

19 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

configurable time span ([MkaSakRekeyTimeSpan](#page-55-1)).c*[\(FO\\_RS\\_MACsec\\_00039\)](#page-12-11)*

per configuration (i.e. [MKA\\_KEY\\_SERVER](#page-65-0) or [MKA\\_PEER](#page-65-1)) ([MkaRole](#page-65-2)).

not specifically provided in configuration the following values shall be used:

*[FO\\_RS\\_MACsec\\_00028,](#page-12-8) [FO\\_RS\\_MACsec\\_00032\)](#page-12-9)*

c*[\(FO\\_RS\\_MACsec\\_00002,](#page-11-1) [FO\\_RS\\_MACsec\\_00003\)](#page-11-2)*

40ms, 80ms, 160ms, 320ms, 500ms, 500ms, ...

Note: The time span is set per configuration.

• 0xC000 0000 for 32-bit PNs.

c*[\(FO\\_RS\\_MACsec\\_00039\)](#page-12-11)*

space of one direction (sending or receiving) exceeds:

• 0xC000 0000 0000 0000 for 64-bit PNs (XPN mode).

Note: This is required in the [\[5,](#page-7-7) IEEE-802.1X-2020] standard, chapter 9.8.

the ciphers supported by the other end.

2020].

• Key Server = 0

[lay](#page-55-0)).c*[\(FO\\_RS\\_MACsec\\_00038\)](#page-12-10)*

• Peer = 255

sequence.

<span id="page-19-3"></span>**[CP\_SWS\_Mka\_00015]**{DRAFT} dEach MKA instance shall assume exactly two participants per link. Therefore, having exactly one peer.c*[\(FO\\_RS\\_MACsec\\_00002,](#page-11-1) [FO\\_-](#page-12-12)*

Note: This implies, that one must take the Key Server role and the other the peer role. This requirement permits a MKA instance to immediately continue with the MKA sequence after detecting and successfully authenticating another participant in the link

<span id="page-19-4"></span>**[CP\_SWS\_Mka\_00016]**{DRAFT} dThe MKA Module may support authentication based on EAP as detailed in [\[5,](#page-7-7) IEEE-802.1X-2020] chapter 8.c*[\(FO\\_RS\\_MACsec\\_-](#page-11-1)*

Note: Authentication based on EAP is not required as the mutual authentication of

<span id="page-19-5"></span>**[CP\_SWS\_Mka\_00017]**{DRAFT} dThe MKA Module shall support only one MKA Participant ([MkaKayParticipant](#page-67-1)) to success per port (i.e. per PAE [MkaPaeInstance](#page-61-1)). If one KaY participant is able to correctly establish a SC, the other started participants ([MkaKayParticipant](#page-67-1)) of the same PAE shall give up.c*[\(FO\\_RS\\_MACsec\\_00002\)](#page-11-1)*

Note: As specified in [\[CP\\_SWS\\_Mka\\_00005\]](#page-17-0), a PAE instance can initiate 1 to n MKA participant instances ([MkaKayParticipant](#page-67-1)) but only one of them shall succeed configuring a Secure Channel in the port (Point-to-Multipoint architecture is not supported).

<span id="page-19-6"></span>**[CP\_SWS\_Mka\_CONSTR\_00019]**{DRAFT} dThe MKA Module shall support the following Cipher suites to be configured in the MACsec Entity (either per SW or HW):

20 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

which belongs to the same CA, avoiding start-up delays.

An overview of non-supported features can be found in [chapter](#page-8-0) [4.](#page-8-0)

*[RS\\_MACsec\\_00037\)](#page-12-12)*

<span id="page-19-0"></span>**7.4 Limitations**

<span id="page-19-1"></span>**7.4.1 Limitations on MKA Entity**

*[00002,](#page-11-1) [FO\\_RS\\_MACsec\\_00024\)](#page-12-1)*

participants is achieved based on pre-shared Keys.

<span id="page-19-2"></span>**7.5 Cryptographic requirements**

• GCM-AES-128

• GCM-AES-256

• GCM-AES-XPN-128

• GCM-AES-XPN-256

c*[\(FO\\_RS\\_MACsec\\_00002,](#page-11-1) [FO\\_RS\\_MACsec\\_00020,](#page-11-8) [FO\\_RS\\_MACsec\\_00026,](#page-12-13) [FO\\_-](#page-12-7) [RS\\_MACsec\\_00027,](#page-12-7) [FO\\_RS\\_MACsec\\_00028,](#page-12-8) [FO\\_RS\\_MACsec\\_00029,](#page-12-3) [FO\\_RS\\_-](#page-12-9)*

Note: The MKA Module shall support announcing and configuring the listed ciphers [\(](#page-60-1)

Detailed information can be found in [\[5,](#page-7-7) IEEE-802.1X-2020] Figure 11-12 and [\[4,](#page-7-6) IEEE-

<span id="page-20-1"></span>**[CP\_SWS\_Mka\_CONSTR\_00020]**{DRAFT} dThe MKA Module shall support configuring 1 to 4 cipher suites per [MkaCryptoAlgoConfig](#page-56-1), each of them with an unique

The [MkaMacSecCipherSuitePrio](#page-60-2) shall accept the value 1 to 4, being 1 the higher priority and 4 the lowest priority.c*[\(FO\\_RS\\_MACsec\\_00002,](#page-11-1) [FO\\_RS\\_MACsec\\_00020,](#page-11-8) [FO\\_RS\\_MACsec\\_00026,](#page-12-13) [FO\\_RS\\_MACsec\\_00027,](#page-12-7) [FO\\_RS\\_MACsec\\_00028,](#page-12-8) [FO\\_-](#page-12-3)*

Note: The [MkaMacSecCipherSuitePrio](#page-60-2) parameter shall be used by a [MkaKay-](#page-67-1)[Participant](#page-67-1) with [MkaRole](#page-65-2) = [MKA\\_KEY\\_SERVER](#page-65-0) to select the cipher suite to use for MACsec with the other participant within the common cipher suites supported (shared

The cryptographic operations like the derivation of MACsec keys and authentication

<span id="page-20-2"></span>**[CP\_SWS\_Mka\_00022]**{DRAFT} dDerived keys (specifically ICKs and KEKs) may get pre-calculated and stored in tamper proof manner to optimize the initialization time of

SAKs are implicitly excluded from this requirement. SAKs must not be pre-calculated

<span id="page-20-3"></span>**[CP\_SWS\_Mka\_00023]**{DRAFT} dIt shall be supported that Secure Association Keys (SAKs) can directly be installed from a HSM to a MACsec Entity (SecY).c*[\(FO\\_RS\\_-](#page-12-3)*

The MKA Module, and particularly a specific MKA Entity (KaY) running over a PAE, shall initialize and maintain a Secure Channel for MACsec over an specific MACsec Entity (SecY). The mentioned MACsec Entity can be a SW implementation of MACsec

21 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*[MACsec\\_00032\)](#page-12-9)*

the module.

[MkaMacSecCipherSuite](#page-60-1)).

802.1AE-2018] chapter 14.3.

[MkaMacSecCipherSuitePrio](#page-60-2).

*[RS\\_MACsec\\_00029,](#page-12-3) [FO\\_RS\\_MACsec\\_00032\)](#page-12-9)*

*[MACsec\\_00029,](#page-12-3) [FO\\_RS\\_MACsec\\_00035\)](#page-12-14)*

with the EAPoL-MKA-Announcement "MACsec cipher suites").

based on CAK pre-shared keys should be delegated to the CSM Module.

Note: For detailed information, refer to [\[5,](#page-7-7) IEEE-802.1X-2020] chapter 9.3.

neither reused.c*[\(FO\\_RS\\_MACsec\\_00029,](#page-12-3) [FO\\_RS\\_MACsec\\_00030\)](#page-12-5)*

<span id="page-20-0"></span>**7.6 Communication with MACsec Entity (SecY)**

in lower layers or a HW implementation in a Phy or Switch.

This shall be achieved with the API specified in [chapter](#page-27-0) [8.](#page-27-0)

<span id="page-21-1"></span>**[CP\_SWS\_Mka\_00024]**{DRAFT} dThe MKA Module shall propagate the MACsec En-

This requirement applies for the initialization, shutdown and, maintenance of MACsec

<span id="page-21-7"></span>**[CP\_SWS\_Mka\_00025]**{DRAFT} dThe MKA Module shall collect the MACsec Entity (SecY) statistics when requested by means of the EthIf API.c*[\(FO\\_RS\\_MACsec\\_00009\)](#page-11-9)*

Note: Other modules may request port specific MACsec statistics in order to set DTCs,

<span id="page-21-2"></span>**[CP\_SWS\_Mka\_00026]**{DRAFT} dThe status and behavior of a specific [MkaPaeIn](#page-61-1)[stance](#page-61-1) shall be configurable per initial configuration.c*[\(FO\\_RS\\_MACsec\\_00005\)](#page-11-10)*

Note: In case the proposal from [\[5,](#page-7-7) IEEE-802.1X-2020] chapter 12.5 is used, the variable *useEAP* is currently not supported (that means, the value shall be per default set

<span id="page-21-3"></span>**[CP\_SWS\_Mka\_00027]**{DRAFT} dIt shall be possible to set the configuration of a spe-

If a configuration parameter (e.g. through [Mka\\_SetPaePermissiveMode](#page-39-1), [Mka\\_-](#page-36-1) [SetCknStatus](#page-36-1), or [Mka\\_SetEnable](#page-37-2)) is changed by means of the API, the original per configuration set value shall be ignored and the in NVRAM persisted value shall be

<span id="page-21-4"></span>**[CP\_SWS\_Mka\_00028]**{DRAFT} dIn case [MkaOnFailPermissiveMode](#page-61-2) == [TIME-](#page-61-3)[OUT](#page-61-3) and [MkaParticipantActivate](#page-68-0) == TRUE for a specific [MkaKayParticipant](#page-67-1),

• MKA sequence did not succeed → The participants could not reach the state in

If all these conditions are met, the error MKA\_E\_TIMEOUT shall be triggered.c*[\(FO\\_-](#page-11-10)*

Note: The MKA timeout value is set per configuration with the [MkaOnFailPermis-](#page-61-4)

<span id="page-21-5"></span>**[CP\_SWS\_Mka\_00029]**{DRAFT} dThe MKA timer for [MkaOnFailPermissiveMode-](#page-61-4)[Timeout](#page-61-4) shall start counting after LinkUp (*ETH\_MODE\_ACTIVE*) of the referred phys-

<span id="page-21-6"></span>**[CP\_SWS\_Mka\_00030]**{DRAFT} dThe [MkaOnFailPermissiveModeTimeout](#page-61-4) value

22 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

used from the next power cycle onwards.c*[\(FO\\_RS\\_MACsec\\_00005\)](#page-11-10)*

it shall determine that the MKA has failed when all these conditions are met:

• MKA timeout ([MkaOnFailPermissiveModeTimeout](#page-61-4)) is exceeded.

related parameters.c*[\(FO\\_RS\\_MACsec\\_00002,](#page-11-1) [FO\\_RS\\_MACsec\\_00003\)](#page-11-2)*

tity specific parameters as needed by means of the EthIf API.

answer to Diagnostics, and for monitoring.

<span id="page-21-0"></span>**7.7 Configurable behavior of MKA**

cific PAE dynamically through the MKA module API. The change shall apply in the next power cycle.

which the SAK is installed for Rx and Tx.

to *Never*).

*[RS\\_MACsec\\_00005\)](#page-11-10)*

[siveModeTimeout](#page-61-4) parameter.

ical or virtual port.c*[\(FO\\_RS\\_MACsec\\_00005\)](#page-11-10)*

shall be reset if any of the following conditions is met:

• On the transition from LinkDown (*ETH\_MODE\_DOWN*) to LinkUp

<span id="page-22-2"></span>**[CP\_SWS\_Mka\_00031]**{DRAFT} dA MKA Entity (KaY) shall start the MKA sequence(s) through the referred EthIf ([MkaEthIfControllerRef](#page-62-0)) immediately after receiving the port link-up signal with the [Mka\\_LinkStateChange](#page-41-3) function.c*[\(FO\\_RS\\_-](#page-11-1)*

<span id="page-22-3"></span>**[CP\_SWS\_Mka\_00032]**{DRAFT} dA MKA Entity (KaY) shall signal the successful configuration of the MACsec protected port to the EthIf with the EthIf\_MacSecOperational or EthIf\_SwitchMacSecOperational function.c*[\(FO\\_RS\\_MACsec\\_-](#page-11-1)*

Note: A MKA Entity determines that the MACsec protected port is successfully configured as soon as MACsec protected frames can be transmitted and received from both

To ease complexity of the implementation, the MKA module may heal certain extended

**[CP\_SWS\_Mka\_00033]**{DRAFT} dIf one or more CAKs referenced by [MkaCryptoCk](#page-68-1)[nCakKeyRef](#page-68-1) is/are not initialized, MKA\_E\_KEY\_NOT\_PRESENT\_INSTANCE shall

**[CP\_SWS\_Mka\_00034]**{DRAFT} dIf the verification of the ICV of MKPDUs or the unwrapping of keys fails for one or more CKNs because of a wrong key,

**[CP\_SWS\_Mka\_00035]**{DRAFT} dIf the MKA peer only supports incompatible cipher

<span id="page-22-4"></span>**[CP\_SWS\_Mka\_00036]**{DRAFT} dMKA\_E\_TIMEOUT\_INSTANCE, MKA\_E\_KEY\_NOT\_PRESENT\_INSTANCE, MKA\_E\_KEY\_MISMATCH\_INSTANCE, and MKA\_E\_ALGO\_MISMATCH\_INSTANCE shall be healed (set to "Pass"), when the

23 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Note: Also see CSM Return Code CRYPTO\_E\_KEY\_NOT\_AVAILABLE.

suites, MKA\_E\_ALGO\_MISMATCH\_INSTANCE shall be set to "Fail".c*()*

MKA\_E\_KEY\_MISMATCH\_INSTANCE shall be set to "Fail".c*()*

(*ETH\_MODE\_ACTIVE*) of the referred physical or virtual port.

• After start up.

<span id="page-22-0"></span>**7.7.1 MKA behavior**

*[MACsec\\_00002\)](#page-11-1)*

*[00002\)](#page-11-1)*

participants.

be set to "Fail".c*()*

<span id="page-22-1"></span>**7.7.2 MKA Error Handling**

production errors automatically at start-up.

error condition is not applicable anymore.c*()*

c*[\(FO\\_RS\\_MACsec\\_00005\)](#page-11-10)*

Note: If an implementer chooses to not implement [\[CP\\_SWS\\_Mka\\_00036\]](#page-22-4), the men-

Section "Error Handling" of the document [\[2\]](#page-7-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* MKA Component initiated with null configuration MKA\_E\_CFG\_NULL\_PTR 0x01 API called with invalid parameter value. MKA\_E\_INVALID\_PARAMETER 0x04 API called with a NULL pointer. MKA\_E\_PARAM\_POINTER 0x05 API called prior module is initialized. MKA\_E\_UNINIT 0x06

24 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

tioned errors shall be healed on start-up of the MKA module.

c*[\(SRS\\_BSW\\_00337,](#page-12-15) [SRS\\_BSW\\_00385,](#page-12-16) [SRS\\_BSW\\_00323\)](#page-12-17)*

<span id="page-23-0"></span>**7.8 Error Classification**

the respective subsections below.

<span id="page-23-5"></span>**[CP\_SWS\_Mka\_91035]**{DRAFT} d

<span id="page-23-1"></span>**7.8.1 Development Errors**

<span id="page-23-2"></span>**7.8.2 Runtime Errors**

<span id="page-23-3"></span>**7.8.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-23-4"></span>**7.8.4 Production Errors**

There are no production errors.

BSW modules.

<span id="page-24-0"></span>**7.8.5 Extended Production Errors**

<span id="page-24-2"></span>**[CP\_SWS\_Mka\_00200]** d

*Detection Criteria:*

*Secondary Parameters:*

<span id="page-24-1"></span>**7.8.5.1 MKA\_E\_TIMEOUT\_INSTANCE**

*Error Name:* MKA\_E\_TIMEOUT\_INSTANCE

will be set.

Not Applicable

*Time Required:* The time to detect the error is linked to the

*Monitor Frequency:* Once after port's link-up per port.

*MIL illumination:* Not Applicable

c*[\(SRS\\_BSW\\_00385,](#page-12-16) [SRS\\_BSW\\_00337\)](#page-12-15)*

*Short Description:* MKA timeout while negotiating with remote peer. *Long Description:* MKA timeout while negotiating with remote peer.

Fail If the PAE instance's

Pass If the PAE instance's

reached,

[MkaOnFailPermissiveMode](#page-61-2) and [MkaOnFailPermissiveModeTimeout](#page-61-4).

25 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

or

In case [MkaOnFailPermissiveMode](#page-61-2) == [TIMEOUT](#page-61-3) and

[MkaOnFailPermissiveModeTimeout](#page-61-4) is overflowed, the error

overflowed, the error will be set.

If the PAE instance's

the error is not set.

[MkaOnFailPermissiveMode](#page-61-2) == [TIMEOUT](#page-61-3) and [MkaOnFailPermissiveModeTimeout](#page-61-4) is

[MkaOnFailPermissiveMode](#page-61-2) == [NEVER](#page-61-5)

[MkaOnFailPermissiveMode](#page-61-2) == [TIMEOUT](#page-61-3), and the MkaKay could establish a transmission

[MkaOnFailPermissiveModeTimeout](#page-61-4) is

and reception SC with a peer before

sequence are not present in at least one of the active configured

Pass All Kay participants have the needed pre-shared

[MkaKayParticipant](#page-67-1) are not present.

Fail The pre-shared keys of an active

keys present.

<span id="page-25-0"></span>**7.8.5.2 MKA\_E\_KEY\_NOT\_PRESENT\_INSTANCE**

*Error Name:* MKA\_E\_KEY\_NOT\_PRESENT\_INSTANCE

Kay Participants.

Not Applicable

*Error Name:* MKA\_E\_KEY\_MISMATCH\_INSTANCE

Not Applicable

*Short Description:* MKA negotiation failed due to key mismatch with remote peer

*Long Description:* MKA negotiation failed due to key mismatch with remote peer

26 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

MKPDUs which distribute a matching CKN.

Triggered in case MKPDU cannot be validated for received

be successfully validated.

successfully validated.

Fail A received MKPDU with matching CKN cannot

Pass All received MKPDUs with matching CKN are

(MKPDUs ICV mismatch).

(MKPDUs ICV mismatch).

*Short Description:* Necessary keys not present to initiate MKA negotiation. *Long Description:* Pre-shared keys (i.e. CAK, ICK or KEK) to start the MKA

<span id="page-25-2"></span>**[CP\_SWS\_Mka\_00201]** d

*Detection Criteria:*

*Time Required:* 0.5

<span id="page-25-3"></span>**[CP\_SWS\_Mka\_00202]** d

*Detection Criteria:*

*Secondary Parameters:*

*Monitor Frequency:* once-per-trip *MIL illumination:* Not Applicable.

c*[\(SRS\\_BSW\\_00385,](#page-12-16) [SRS\\_BSW\\_00337\)](#page-12-15)*

*Time Required:* Not Applicable. *Monitor Frequency:* Continuous *MIL illumination:* Not Applicable.

c*[\(SRS\\_BSW\\_00385,](#page-12-16) [SRS\\_BSW\\_00337\)](#page-12-15)*

<span id="page-25-1"></span>**7.8.5.3 MKA\_E\_KEY\_MISMATCH\_INSTANCE**

*Secondary Parameters:*

<span id="page-26-0"></span>**7.8.5.4 MKA\_E\_ALGO\_MISMATCH\_INSTANCE**

*Error Name:* MKA\_E\_ALGO\_MISMATCH\_INSTANCE

remote peer.

remote peer.

Not Applicable

*Time Required:* Not Applicable. *Monitor Frequency:* Continuous *MIL illumination:* Not Applicable.

c*[\(SRS\\_BSW\\_00385,](#page-12-16) [SRS\\_BSW\\_00337\)](#page-12-15)*

*Short Description:* MKA negotiation failed due to incompatible cipher suite with

*Long Description:* MKA Negotiation failed due to incompatible cipher suite with

cannot distribute neither install a valid SAK.

cipher suite.

27 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Triggered in case the participants in the MKA communication do not support any MACsec cipher suite in common and therefore

Fail The KaY participants of a communication (local

Pass The KaY participants of a communication (local

MACsec cipher suites.

and remote) do not support a common MACsec

and remote) support one or more common

<span id="page-26-1"></span>**[CP\_SWS\_Mka\_00203]** d

*Detection Criteria:*

*Secondary Parameters:*

<span id="page-27-0"></span>**8 API specification**

**[CP\_SWS\_Mka\_91005]**{DRAFT} d

In this chapter all types included from the following files are listed.

Eth\_GeneralTypes.h Eth\_FrameType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type* ComStack\_Types ComStack\_Types.h BufReq\_ReturnType Eth Eth\_GeneralTypes.h Eth\_BufIdxType

EthSwt Eth\_GeneralTypes.h EthSwt\_MgmtInfoType EthTrcv Eth\_GeneralTypes.h EthTrcv\_LinkStateType IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

NvM Rte\_NvM\_Type.h NvM\_BlockIdType Std Std\_Types.h Std\_ReturnType

<span id="page-27-1"></span>**8.1 Imported types**

<span id="page-27-2"></span>**8.2 Type definitions**

*Kind* Structure

*Elements*

<span id="page-27-3"></span>**8.2.1 Mka\_MacSecConfigType**

**[CP\_SWS\_Mka\_91002]**{DRAFT} d

*Name* Mka\_MacSecConfigType (DRAFT)

ProtectFrames

ReplayProtect

ReplayWindow

ValidateFrames

CurrentCipherSuite

*Type* boolean

*Type* boolean

*Type* uint32

*Type* uint64

*Type* [Mka\\_ValidateFramesType](#page-28-1)

*Comment* Indicates status if the MACsec protection of the frames is active or not

*Comment* If ReplayProtect is enable, indicates the used replay protect window

*Comment* Status of the validation of the frames. See Mka\_ValidateFramesType

*Comment* Indicates status if replay protection is enable or disable

for possible values

5

28 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

c*()*

4

possible values

*Comment* Pointer to the list of bypassed VLANs

*Comment* Length of the list of bypassed VLANs

*Comment* Status if the controlled port is enabled or disabled

*Comment* Pointer to the list of the bypassed Ethernet Types

*Comment* Length of the list of the bypassed Ethernet Types

<span id="page-28-1"></span>0 Disable validation, remove SecTAGs and

1 Enable validation, do not discard invalid

frames

MKA\_VALIDATE\_STRICT 2 Enable validation and discard invalid frames

29 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

ICVs (if present) from received frames.

*Type* [Mka\\_ConfidentialityOffsetType](#page-29-2)

ConfidentialityOffset

ControlledPortEnabled

BypassedVlanPtrs

BypassedVlansLength

BypassedEtherTypesPtr

BypassedEtherTypesLength *Type* uint8

**Tags:** atp.Status=DRAFT

*Description* Structure to configure a referred SecY

*Available via* Mka.h

<span id="page-28-0"></span>**8.2.2 Mka\_ValidateFramesType**

**[CP\_SWS\_Mka\_91004]**{DRAFT} d

*Kind* Enumeration

*Available via* Mka.h

*Name* Mka\_ValidateFramesType (DRAFT)

MKA\_VALIDATE\_ DISABLED

MKA\_VALIDATE\_ CHECKED

**Tags:** atp.Status=DRAFT

*Description* Controls validation of received frames

c*()*

*Range*

c*()*

*Type* uint8

*Type* boolean

*Type* const uint16\*

*Type* const uint16\*

*Comment* Indicates which cipher suite is used in the SecY to update.

*Comment* Set the Confidentiality Offset. See Mka\_ConfidentialityOffsetType for

<span id="page-29-2"></span>0 Confidentiality protection disabled

1 Zero initial octets of each user data without confidentiality protection

2 30 initial octets of each user data without confidentiality protection

3 50 initial octets of each user data without confidentiality protection

<span id="page-29-0"></span>**8.2.3 Mka\_ConfidentialityOffsetType**

*Name* Mka\_ConfidentialityOffsetType (DRAFT)

NONE

OFFSET\_0

OFFSET\_30

OFFSET\_50

MKA\_CONFIDENTIALITY\_

MKA\_CONFIDENTIALITY\_

MKA\_CONFIDENTIALITY\_

MKA\_CONFIDENTIALITY\_

*Description* Indicates the offset in case of integrity with confidentiality **Tags:** atp.Status=DRAFT

**[CP\_SWS\_Mka\_91003]**{DRAFT} d

*Kind* Enumeration

*Available via* Mka.h

<span id="page-29-1"></span>**8.2.4 Mka\_Stats\_Tx\_SecYType**

**[CP\_SWS\_Mka\_91008]**{DRAFT} d

*Kind* Structure

*Available via* Mka.h

c*()*

*Name* Mka\_Stats\_Tx\_SecYType (DRAFT)

OutPkts\_Untagged

OutPkts\_TooLong

OutOctets\_Protected

OutOctets\_Encrypted

*Description* MACsec Entity (SecY) transmission statistics **Tags:** atp.Status=DRAFT

*Type* uint64

*Type* uint64

*Type* uint64

*Type* uint64

*Comment* The number of packets transmitted without a SecTAG

transmitted frames

transmitted frames

30 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Comment* The number of transmitted packets discarded because their length is

*Comment* The number of plain text octets integrity protected but not encrypted in

*Comment* The number of plain text octets integrity protected and encrypted in

<span id="page-29-3"></span>greater than the accepted maximum length (mtu) of the Port

*Range*

c*()*

*Elements*

*Comment* The number of packets without the MACsec tag (SecTAG) received if

*Comment* The number of received packets without a SecTAG discarded because

*Comment* The number of received packets discarded with an invalid SecTAG,

*Comment* The number of received packets with an unknown SCI or for an unused SA by the security entity

*Comment* The number of packets discarded because the received SCI is unknown or the SA is not in use

*Comment* The number of packets discarded because they exceeded cryptographic performance capabilities

*Comment* The number of plaintext octets recovered from packets that were integrity protected but not encrypted

*Comment* The number of plaintext octets recovered from packets that were integrity protected and encrypted

31 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

zero value PN, or invalid ICV

<span id="page-30-1"></span>Mka\_ValidateFrames was not 'MKA\_VALIDATE\_STRICT'

Mka\_ValidateFrames was 'MKA\_VALIDATE\_STRICT'

<span id="page-30-0"></span>**8.2.5 Mka\_Stats\_Rx\_SecYType**

**[CP\_SWS\_Mka\_91010]**{DRAFT} d

*Kind* Structure

*Elements*

*Name* Mka\_Stats\_Rx\_SecYType (DRAFT)

InPkts\_Untagged

InPkts\_NoTag

InPkts\_BadTag

InPkts\_NoSa

InPkts\_NoSaError

InPkts\_Overrun

InOctets\_Validated

InOctets\_Decrypted

*Description* MACsec Entity (SecY) reception statistics

*Available via* Mka.h

c*()*

**Tags:** atp.Status=DRAFT

*Type* uint64

*Type* uint64

*Type* uint64

*Type* uint64

*Type* uint64

*Type* uint64

*Type* uint64

*Type* uint64

*Comment* The number of integrity protected but not encrypted packets for this

*Comment* The number of integrity protected and encrypted packets for this

*Comment* The number of packets received for this secure channel successfully validated and within the replay window

*Comment* The number of packets received for this secure channel, if Mka\_

*Comment* The number of received packets, for this secure channel, with packet

*Comment* The number of packets discarded, for this secure channel, because

Pn) and ReplayProtect was false

5

32 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

ValidateFrames was 'MKA\_VALIDATE\_DISABLED'

number (PN) lower than the lowest acceptable packet number (Lowest

the received packet number (PN) was lower than the lowest acceptable

packet number (LowestPn) and ReplayProtect was true

<span id="page-31-2"></span>transmit SC

transmit SC

<span id="page-31-0"></span>**8.2.6 Mka\_Stats\_Tx\_ScType**

*Kind* Structure

*Available via* Mka.h

<span id="page-31-1"></span>**8.2.7 Mka\_Stats\_Rx\_ScType**

*Kind* Structure

**[CP\_SWS\_Mka\_91011]**{DRAFT} d

*Name* Mka\_Stats\_Rx\_ScType (DRAFT)

<span id="page-31-3"></span>InPkts\_Ok

InPkts\_Unchecked

InPkts\_Delayed

InPkts\_Late

InPkts\_Invalid

*Type* uint64

*Type* uint64

*Type* uint64

*Type* uint64

*Type* uint64

*Elements*

c*()*

*Elements*

**[CP\_SWS\_Mka\_91009]**{DRAFT} d

*Name* Mka\_Stats\_Tx\_ScType (DRAFT)

OutPkts\_Protected

OutPkts\_Encrypted

**Tags:** atp.Status=DRAFT

*Description* Secure Channel transmission statistics

*Type* uint64

*Type* uint64

but could be received because ValidateFrames was 'MKA\_VALIDATE\_ CHECKED' and the data was not encrypted (so the original frame

validation failed and ValidateFrames was 'MKA\_VALIDATE\_STRICT' or the data was encrypted (so the original frame could not be recovered)

4

could be recovered)

InPkts\_NotValid

*Description* Secure Channel reception statistics

*Available via* Mka.h

<span id="page-32-0"></span>**8.2.8 Mka\_SakKeyPtrType**

*Kind* Structure

**[CP\_SWS\_Mka\_91013]**{DRAFT} d

*Description* SAK key reference

*Available via* Mka.h

*Name* Mka\_SakKeyPtrType (DRAFT)

HashKeyPtr

SakKeyPtr

SaltKeyPtr

*Type* const uint8\*

*Type* const uint8\* *Comment* Pointer to the SAK

*Type* const uint8\*

**Tags:** atp.Status=DRAFT

*Comment* Pointer to the Salt

33 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Comment* Pointer to the Hash Key

c*()*

*Elements*

c*()*

*Type* uint64

**Tags:** atp.Status=DRAFT

*Comment* The number of packets, for this secure channel, that failed validation

*Comment* The number of packets discarded, for this secure channel, because

<span id="page-33-2"></span>enabled if the participants cannot establish and successfully use a MACsec Secure

MACsec will not be used in the referred port if the timeout value (MkaOnFailPermissive Mode Timeout) is reached and none MKA instance under the PAE instance could success the following conditions: - A participant belonging to the same CA was recognized and authenticated. - A secure channel could be established. - Both participants can transmit and receive MACsec protected traffic through the SC.

NEVER 0 The controlled port will never be set to

TIMEOUT 1 The controlled port will be set to enabled and

Channel.

<span id="page-33-0"></span>**8.2.9 Mka\_PermissiveModeType**

**[CP\_SWS\_Mka\_91012]**{DRAFT} d

*Description* Permissive modes of MKA

*Available via* Mka.h

<span id="page-33-1"></span>**8.2.10 Mka\_Stats\_SecYType**

*Kind* Structure

**[CP\_SWS\_Mka\_91028]**{DRAFT} d

*Name* Mka\_Stats\_SecYType (DRAFT)

<span id="page-33-3"></span>StatsTxPhy

StatsRxPhy

StatsTxSc

StatsRxSc

**Tags:** atp.Status=DRAFT

*Description* Security Entity statistics

*Available via* Mka.h

*Type* [Mka\\_Stats\\_Tx\\_SecYType](#page-29-3)

*Type* [Mka\\_Stats\\_Rx\\_SecYType](#page-30-1)

*Type* [Mka\\_Stats\\_Tx\\_ScType](#page-31-2)

*Type* [Mka\\_Stats\\_Rx\\_ScType](#page-31-3)

*Comment* Set of statistics in the Security Entity Phy by transmision

*Comment* Set of statistics in the Security Entity Phy by reception

34 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Comment* Set of statistics in the Security Entity's Secure Channel by reception

*Comment* Set of statistics in the Security Entity's Secure Channel by reception

**Tags:** atp.Status=DRAFT

*Kind* Enumeration

*Range*

c*()*

*Elements*

c*()*

*Name* Mka\_PermisiveModeType (DRAFT)

<span id="page-34-0"></span>**8.2.11 Mka\_PaeStatusType**

*Kind* Structure

*Available via* Mka.h

<span id="page-34-1"></span>**8.2.12 Mka\_MkaStatusType**

*Kind* Enumeration

**[CP\_SWS\_Mka\_91025]**{DRAFT} d

*Name* Mka\_MkaStatus (DRAFT)

RUNNING

PEER\_LINK

PEER

*Description* Status of the MKA instance.

*Available via* Mka.h

*Elements*

c*()*

*Range*

c*()*

**[CP\_SWS\_Mka\_91027]**{DRAFT} d

*Name* Mka\_PaeStatusType (DRAFT)

PeerSci

CknInUse

<span id="page-34-3"></span>ConnectionStatus

*Type* [Mka\\_MkaStatus](#page-34-2) *Comment* Status of the MKA

*Comment* SCI includes the peer's MAC and port

*Comment* CKN used for the establishment of the MACsec Secure Channel

<span id="page-34-2"></span>0 MKA session key has been agreed and MACsec link is currently up

1 MKA is waiting for a link up of the underlying device to begin negotiation

2 MKA is waiting for a remote peer to transmit MKPDU's to begin negotiation

4 MKA negotiation is not possible because

0xFF Undefined state, reported when the given bus

ICV's of remote peer are invalid (ICK and therefore CAK keys are different)

3 MKA negotiation is ongoing

is disabled

*Type* Array of unsigned char[32]

*Type* uint64

*Size* 32

*Description* Structure with the specific information of a PAE **Tags:** atp.Status=DRAFT

MKA\_STATUS\_MACSEC\_

MKA\_STATUS\_WAITING\_

MKA\_STATUS\_WAITING\_

MKA\_STATUS\_IN\_ PROGRESS

MKA\_STATUS\_ UNDEFINED

MKA\_STATUS\_AUTH\_ FAIL\_UNKNOWN\_PEER

**Tags:** atp.Status=DRAFT

35 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-35-0"></span>**8.2.13 Mka\_ConfigType**

*Kind* Structure

*Available via* Mka.h

<span id="page-35-2"></span>**8.3.1 Mka\_Init**

<span id="page-35-1"></span>**8.3 Function definitions**

**[CP\_SWS\_Mka\_91001]**{DRAFT} d

*Service Name* Mka\_Init (DRAFT)

*Service ID [hex]* 0x1

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mka.h

<span id="page-35-3"></span>**8.3.2 Mka\_GetVersionInfo**

*Service ID [hex]* 0x2

**[CP\_SWS\_Mka\_91014]**{DRAFT} d

*Service Name* Mka\_GetVersionInfo (DRAFT)

)

*Syntax* Std\_ReturnType Mka\_GetVersionInfo (

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Mka\_Init (

)

*Description* Initializes the MKA module

c*()*

c*()*

**[CP\_SWS\_Mka\_91026]**{DRAFT} d

*Name* Mka\_ConfigType (DRAFT)

*Description* Implementation specific structure of the post build configuration

[const Mka\\_ConfigType\\*](#page-35-4) ConfigPtr

*Parameters (in)* ConfigPtr Points to the implementation specific structure

Std\_VersionInfoType\* VersionInfoPtr

5

36 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Tags:** atp.Status=DRAFT

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

has not been accepted

<span id="page-35-4"></span>**Tags:** atp.Status=DRAFT

4

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

has not been accepted

<span id="page-36-3"></span>MkaPaeIdx Index of the PAE within the context of the MKA module Enable Boolean to control the Mka Participant Activate status.

has not been accepted

CknLength Length of the CKN parameter provided

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

**[CP\_SWS\_Mka\_01001]**{DRAFT} dThe function [Mka\\_SetCknStatus](#page-36-1) shall set the activation status of the [MkaKayParticipant](#page-67-1) which contains the provided [Ckn](#page-36-2) under

The new activation status shall be persistently stored in NVM and used from next power

37 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-36-2"></span>Ckn Connectivity Association Key Name to identify the KaY participant

True -> The MKA Participant exchanges MKPDUs.

False -> The MKA Participant does not exchange MKPDUs.

*Parameters (out)* VersionInfoPtr Version information of this module

*Description* Returns the version information of this module

**Tags:** atp.Status=DRAFT

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Available via* Mka.h

<span id="page-36-0"></span>**8.3.3 Mka\_SetCknStatus**

*Service ID [hex]* 0x3

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mka.h

the provided [MkaPaeIdx](#page-36-3).

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

**[CP\_SWS\_Mka\_91015]**{DRAFT} d

*Service Name* Mka\_SetCknStatus (DRAFT)

)

*Description* Set status of a CKN from a PAE

**Tags:** atp.Status=DRAFT

cycle onwards (as required in [\[CP\\_SWS\\_Mka\\_00030\]](#page-21-6)).

*Syntax* Std\_ReturnType Mka\_SetCknStatus (

<span id="page-36-1"></span>uint8 MkaPaeIdx, boolean Enable, const uint8\* Ckn, uint8 CknLength

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

c*()*

The per configuration provided activation status ([MkaParticipantActivate](#page-68-0)) of the

[MkaKayParticipant](#page-67-1) shall not be used if a valid value is stored on the NVM.c*()*

<span id="page-37-0"></span>**8.3.4 Mka\_GetCknStatus**

*Service ID [hex]* 0x4

*Parameters (inout)* None

*Available via* Mka.h

<span id="page-37-1"></span>**8.3.5 Mka\_SetEnable**

*Service ID [hex]* 0x8

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

**[CP\_SWS\_Mka\_91020]**{DRAFT} d

*Service Name* Mka\_SetEnable (DRAFT)

)

*Syntax* Std\_ReturnType Mka\_SetEnable (

<span id="page-37-2"></span>uint8 MkaPaeIdx, boolean Enable

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

<span id="page-37-3"></span>Enable Boolean to control the Mka activation of a PAE.

5

38 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

**[CP\_SWS\_Mka\_91016]**{DRAFT} d

*Service Name* Mka\_GetCknStatus (DRAFT)

)

*Description* Get Status of a CKN from a PAE

*Syntax* Std\_ReturnType Mka\_GetCknStatus (

uint8 MkaPaeIdx, const uint8\* Ckn, uint8 CknLength, boolean\* EnablePtr

**Tags:** atp.Status=DRAFT

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Parameters (out)* EnablePtr Pointer to the Mka Participant activation status

MkaPaeIdx Index of the PAE within the context of the MKA module

has not been accepted

CknLength Length of the CKN parameter provided

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

Ckn Connectivity Association Key Name to identify the KaY participant

4 *Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

**[CP\_SWS\_Mka\_01002]**{DRAFT} dThe function [Mka\\_SetEnable](#page-37-2) shall set the activa-

The new activation status shall be persistently stored in NVM and used from next power

*Description* Set the MKA activation status of a PAE

*Available via* Mka.h

<span id="page-38-0"></span>**8.3.6 Mka\_GetEnable**

*Service ID [hex]* 0x5

*Parameters (inout)* None

*Available via* Mka.h

<span id="page-38-1"></span>**8.3.7 Mka\_GetPaeStatus**

**[CP\_SWS\_Mka\_91018]**{DRAFT} d

*Service Name* Mka\_GetPaeStatus (DRAFT)

)

*Syntax* Std\_ReturnType Mka\_GetPaeStatus (

uint8 MkaPaeIdx,

[Mka\\_PaeStatusType\\*](#page-34-3) PaeStatusPtr

5

39 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

c*()*

*Sync/Async* Synchronous

**[CP\_SWS\_Mka\_91017]**{DRAFT} d

*Service Name* Mka\_GetEnable (DRAFT)

)

*Syntax* Std\_ReturnType Mka\_GetEnable (

*Description* Get the MKA activation status of a PAE

**Tags:** atp.Status=DRAFT

uint8 MkaPaeIdx, boolean\* EnablePtr

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Parameters (out)* EnablePtr Pointer to the Mka activation status of a PAE.

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

has not been accepted

c*()*

**Tags:** atp.Status=DRAFT

tion status of the [MkaKay](#page-64-3) of the provided [MkaPaeIdx](#page-37-3).

cycle onwards (as required in [\[CP\\_SWS\\_Mka\\_00030\]](#page-21-6)).c*()*

has not been accepted

4

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

information of a PAE.

has not been accepted

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

*Parameters (out)* PaeStatusPtr Pointer to the status structure, which includes detailed

<span id="page-39-1"></span>[Mka\\_PermisiveModeType](#page-33-2) PermisiveMode

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

<span id="page-39-3"></span><span id="page-39-2"></span>PermisiveMode Permissive mode to set in the PAE.

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

**[CP\_SWS\_Mka\_01003]**{DRAFT} dThe function [Mka\\_SetPaePermissiveMode](#page-39-1) shall set the [PermisiveMode](#page-39-2) of the [MkaPaeInstance](#page-61-1) referred with the [MkaPaeIdx](#page-39-3). The new [PermisiveMode](#page-39-2) shall be persistently stored in NVM and used from next

The per configuration provided [MkaOnFailPermissiveMode](#page-61-2) of the [MkaPaeIn-](#page-61-1)

40 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

has not been accepted

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Service ID [hex]* 0x6

*Parameters (inout)* None

*Available via* Mka.h

*Service ID [hex]* 0x9

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mka.h

*Sync/Async* Synchronous

c*()*

c*()*

*Sync/Async* Synchronous

*Description* Get detailed information of a PAE

<span id="page-39-0"></span>**8.3.8 Mka\_SetPaePermissiveMode**

*Service Name* Mka\_SetPaePermissiveMode (DRAFT)

)

*Description* Set Permissive Mode of a KaY

**[CP\_SWS\_Mka\_91021]**{DRAFT} d

**Tags:** atp.Status=DRAFT

*Syntax* Std\_ReturnType Mka\_SetPaePermissiveMode ( uint8 MkaPaeIdx,

**Tags:** atp.Status=DRAFT

power cycle onwards (as required in [\[CP\\_SWS\\_Mka\\_00030\]](#page-21-6)).

[stance](#page-61-1) shall not be used if a valid value is stored on the NVM.c*()*

<span id="page-40-0"></span>**8.3.9 Mka\_StartPae**

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mka.h

configuration parameter is TRUE.

<span id="page-40-1"></span>**8.3.10 Mka\_GetMacSecStatistics**

**[CP\_SWS\_Mka\_91019]**{DRAFT} d

*Service ID [hex]* 0x7

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Asynchronous

any effect on the referred [MkaPaeInstance](#page-61-1).c*()*

*Service Name* Mka\_GetMacSecStatistics (DRAFT)

)

*Syntax* Std\_ReturnType Mka\_GetMacSecStatistics ( uint8 MkaPaeIdx, const uint8\* Ckn, uint8 CknLength

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

MkaPaeIdx Index of the PAE within the context of the MKA module

has not been accepted

CknLength Length of the CKN parameter provided

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

5

41 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Ckn Connectivity Association Key Name to identify the KaY participant

c*()*

*Sync/Async* Synchronous

**[CP\_SWS\_Mka\_91022]**{DRAFT} d

*Service Name* Mka\_StartPae (DRAFT)

*Syntax* Std\_ReturnType Mka\_StartPae (

<span id="page-40-3"></span>)

<span id="page-40-2"></span>uint8 MkaPaeIdx

starts the PAE operation) **Tags:** atp.Status=DRAFT

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Manual start of the PAE instace. (In case MkaPaeConfiguration.Autostart = False this method

**[CP\_SWS\_Mka\_01004]**{DRAFT} dThe function [Mka\\_StartPae](#page-40-2) shall start the operation of the [MkaPaeInstance](#page-61-1) referred with the [MkaPaeIdx](#page-40-3) if the [MkaAutoStart](#page-54-2)

If the [MkaAutoStart](#page-54-2) configuration parameter is FALSE, [Mka\\_StartPae](#page-40-2) will not have

has not been accepted

4

<span id="page-41-3"></span>EthTrcv\_LinkStateType TransceiverLinkState

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

TransceiverLinkState The Ethernet link state of a physical Ethernet connection.

has not been accepted

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Description* To inform MKA that a dedicated Trcv/Switch/PAC port link state has changed

**Tags:** atp.Status=DRAFT

This is a list of functions provided for other modules.

*Service Name* Mka\_GetMacSecStatisticsNotification (DRAFT)

*Syntax* void Mka\_GetMacSecStatisticsNotification ( uint8 MkaPaeIdx,

[const Mka\\_Stats\\_SecYType\\*](#page-33-3) MacSecStatsPtr

5

42 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-41-2"></span>**8.4.1 Mka\_GetMacSecStatisticsNotification**

)

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

*Description* Get Statistics of a PAE

*Available via* Mka.h

*Service ID [hex]* 0x1d

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mka.h

<span id="page-41-1"></span>**8.4 Callback notifications**

**[CP\_SWS\_Mka\_91024]**{DRAFT} d

*Sync/Async* Synchronous

<span id="page-41-0"></span>**8.3.11 Mka\_LinkStateChange**

**[CP\_SWS\_Mka\_91023]**{DRAFT} d

*Service Name* Mka\_LinkStateChange (DRAFT)

)

*Syntax* Std\_ReturnType Mka\_LinkStateChange ( uint8 MkaPaeIdx,

c*()*

c*()*

**Tags:** atp.Status=DRAFT

4

participant

*Description* Callback to notify that Mka\_GetMacSecStatistics finished and provide the requested statistics.

MacSecStatsPtr Pointer to a structure including the MACsec statistics of an MKA

CtrlIdx Index of the physical Ethernet controller within the context of the

PhysAddrPtr Pointer to Physical source address (MAC address in network byte order) of received Ethernet frame

Ethernet Interface

DataPtr Pointer to payload of received Ethernet frame.

LenByte Length (bytes) of the payload in received frame.

FrameType Frame type of received Ethernet frame IsBroadcast parameter to indicate a broadcast frame

43 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

**Tags:** atp.Status=DRAFT

uint8 CtrlIdx,

*Description* To inform Mka about the reception of MKA Frames **Tags:** atp.Status=DRAFT

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const uint8\* DataPtr, uint16 LenByte

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

*Service ID [hex]* 0x1e

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mka.h

<span id="page-42-0"></span>**8.4.2 Mka\_RxIndication**

*Service ID [hex]* 0x1f

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mka.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

**[CP\_SWS\_Mka\_91029]**{DRAFT} d

*Service Name* Mka\_RxIndication (DRAFT) *Syntax* void Mka\_RxIndication (

)

c*()*

*Sync/Async* Synchronous

CtrlIdx Index of the physical Ethernet controller within the context of the

Result E\_OK: The transmission was successful E\_NOT\_OK: The transmission failed.

Ethernet Interface

BufIdx Index of the transmitted buffer

<span id="page-43-0"></span>**8.4.3 Mka\_TxConfirmation**

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mka.h

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mka.h

*Sync/Async* Synchronous

*Parameters (in)*

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

**[CP\_SWS\_Mka\_91030]**{DRAFT} d

*Service Name* Mka\_TxConfirmation (DRAFT) *Syntax* void Mka\_TxConfirmation (

)

<span id="page-43-1"></span>**8.4.4 Mka\_MacSecUpdateSecYNotification**

)

*Service Name* Mka\_MacSecUpdateSecYNotification (DRAFT) *Syntax* void Mka\_MacSecUpdateSecYNotification ( uint8 MkaPaeIdx

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Description* Callback to notify that EhtIf\_MacSecUpdateSecY finished. **Tags:** atp.Status=DRAFT

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

44 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**[CP\_SWS\_Mka\_91031]**{DRAFT} d

uint8 CtrlIdx,

Eth\_BufIdxType BufIdx, Std\_ReturnType Result

*Description* To inform MKA about the correct transmition of MKA Frames. **Tags:** atp.Status=DRAFT

<span id="page-44-0"></span>**8.4.5 Mka\_MacSecAddTxSaNotification**

)

<span id="page-44-1"></span>**8.4.6 Mka\_MacSecAddRxSaNotification**

)

*Service Name* Mka\_MacSecAddRxSaNotification (DRAFT) *Syntax* void Mka\_MacSecAddRxSaNotification ( uint8 MkaPaeIdx

**[CP\_SWS\_Mka\_91033]**{DRAFT} d

*Service Name* Mka\_MacSecAddTxSaNotification (DRAFT) *Syntax* void Mka\_MacSecAddTxSaNotification ( uint8 MkaPaeIdx

*Description* Callback to notify that EthIf\_MacSecAddTxSa finished. **Tags:** atp.Status=DRAFT

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Reentrancy* Reentrant for different MkaPaeIdx, Non reentrant for the same MkaPaeIdx

*Description* Callback to notify that EthIf\_MacSecAddRxSa finished. **Tags:** atp.Status=DRAFT

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

45 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

*Parameters (in)* MkaPaeIdx Index of the PAE within the context of the MKA module

**[CP\_SWS\_Mka\_91032]**{DRAFT} d

*Service ID [hex]* 0x22

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mka.h

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mka.h

<span id="page-44-2"></span>**8.5 Scheduled functions**

*Sync/Async* Synchronous

c*()*

c*()*

*Sync/Async* Synchronous

<span id="page-45-0"></span>**8.5.1 Mka\_MainFunction**

*Service ID [hex]* 0x24

*Available via* Mka.h

<span id="page-45-1"></span>**8.6 Expected interfaces**

<span id="page-45-2"></span>**8.6.1 Mandatory interfaces**

**[CP\_SWS\_Mka\_91006]**{DRAFT} d

<span id="page-45-3"></span>**8.6.2 Optional interfaces**

of the module.

ality of the module.

c*()*

c*()*

**[CP\_SWS\_Mka\_91034]**{DRAFT} d

*Service Name* Mka\_MainFunction (DRAFT) *Syntax* void Mka\_MainFunction ( void )

*Description* Main function for cyclic call.

<span id="page-45-4"></span>**Tags:** atp.Status=DRAFT

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

NvM\_EraseNvBlock NvM.h Service to erase a NV block.

**[CP\_SWS\_Mka\_01005]**{DRAFT} dThe frequency of invocations of [Mka\\_MainFunc](#page-45-4)[tion](#page-45-4) is determined by the configuration parameter [MkaMainFunctionPeriod](#page-52-0).c*()*

Note: This section defines all interfaces, which are required to fulfill the core function-

EthIf\_ProvideTxBuffer EthIf.h Provides access to a transmit buffer of the specified

EthIf\_Transmit EthIf.h Triggers transmission of a previously filled transmit

NvM\_ReadBlock NvM.h Service to copy the data of the NV block to its

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its

This section defines all interfaces, which are required to fulfill an optional functionality

46 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

Ethernet controller.

corresponding RAM block.

corresponding NV block.

buffer

been configured then this callout shall be called.

to an Ethernet frame that requires special treatment within the Switch. It has to be called between EthIf\_ ProvideTxBuffer() and EthIf\_Transmit() of the related

indexed controller

security events to the IdsM.

frame.

**[CP\_SWS\_Mka\_91007]**{DRAFT} d

<span id="page-46-0"></span>**8.6.3 Configurable interfaces**

<span id="page-46-1"></span>**8.7 Service Interfaces**

There are no configurable interfaces defined.

There are no service interfaces defined.

c*()*

*API Function Header File Description*

Det\_ReportError Det.h Service to report development errors.

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

EthIf\_GetPhysAddr EthIf.h Obtains the physical source address used by the

EthIf\_SetSwitchMgmtInfo EthIf.h Provides additional management information along

47 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

IdsM\_SetSecurityEvent IdsM.h This API is the application interface to report

<span id="page-47-0"></span>**9 Sequence diagrams**

munication stack at a glance.

The sequence diagrams show the basic operations carried out during operation.

The purpose of the sequence diagrams is to depict the expected behavior of the com-

The communication initialization sequence diagrams illustrate how the MKA module gets involved in the Ethernet stack start-up including upper and lower layer modules.

48 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

«module» Eth

EthIf\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

Eth\_SetControllerMode(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

<span id="page-48-0"></span>**9.1 Communication initialization with MACsec**

EthSM\_RequestComMode(NetworkHandle, ComM\_Mode := COMM\_FULL\_COMMUNICATION)

«module» EthSM

EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

«module» EthIf

EthIf\_SetControllerMode(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

> opt Protected Network [MACsec Protected EthIf (VLAN)]

EthSM\_TrcvLinkStateChg(CtrlIdx, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_ACTIVE)

**Figure 9.1: Communication initialization with MACsec protected EthIf**

49 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

«module» ComM

BswM\_EthSM\_CurrentState(Network, CurrentState :=

ETHSM\_STATE\_WAIT\_TRCVLINK)

«module» TcpIp

--- 

-----

----  «module» BswM

 

 

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_WAIT\_ONLINE)

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_ONLINE)

 

AUTOSAR CP R22-11

"& ' (

"& ' (

 ! "# \$\$ ## % -

 ! "# \$\$ ## % -

\*

% ' (

!\$ %

Mka\_LinkStateChange(MkaPaeIdx, TransceiverLinkState := ETH\_MODE\_ACTIVE)

"\$# -

-)-

EthIf\_MacSecOperational(CtrlIdx, MacSecOperational := TRUE)

EthIf\_TrcvModeIndication(TrcvIdx, TrcvMode := ETH\_MODE\_ACTIVE)

EthTrcv\_SetTransceiverMode(TrcvIdx, TrcvMode := ETH\_MODE\_ACTIVE)

EthTrcv\_TransceiverLinkStateRequest(TrcvIdx, LinkState := ETHTRCV\_LINK\_STAT\_ACTIVE)

> -)-

«module» Mka

«module» EthTrcv

«module» EthSwt

<span id="page-49-0"></span>**9.2 Communication initialization with MACsec and Switch**

-----(

---- 

**Figure 9.2: Communication initialization with MACsec protected EthIf and Switch**

50 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_ONLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_WAIT\_ONLINE)

EthSM\_TrcvLinkStateChg(CtrlIdx, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_ACTIVE)

 

opt Protected VLANs/Networks

EthIf\_SwitchPortModeIndication(SwitchIdx, SwitchPortIdx, PortMode := ETH\_MODE\_ACTIVE)

EthIf\_MacSecOperational(CtrlIdx, MacSecOperational := TRUE)

#\$ % -&-

#\$ % -&-

!

Mka\_LinkStateChange(MkaPaeIdx, TransceiverLinkState := ETH\_MODE\_ACTIVE)

EthIf\_TrcvModeIndication(TrcvIdx, TrcvMode := ETH\_MODE\_ACTIVE)

 ! -

! ' #\$ % -

 ! -

' \*\$

EthTrcv\_SetTransceiverMode(TrcvIdx, TrcvMode := ETH\_MODE\_ACTIVE)

EthTrcv\_TransceiverLinkStateRequest(TrcvIdx, LinkState := ETHTRCV\_LINK\_STAT\_ACTIVE)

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

AUTOSAR CP R22-11

«module» Mka

«module» EthTrcv

<span id="page-50-0"></span>**10 Configuration specification**

<span id="page-50-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral.

<span id="page-50-3"></span>**10.2.1 Mka**

**Included Containers**

MKA.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-50-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-50-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-50-4"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

which apply to ports that are referencing this container.

[MkaGeneral](#page-51-1) 1 This container holds the general parameters of the MKA protocol

51 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

intend to leave Chapter [10.1](#page-50-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-74-0) specifies published information of the module MKA.

<span id="page-50-2"></span>**10.2 Containers and configuration parameters**

**Description** Configuration of the MACsec Key Agreement module.

[MkaCryptoAlgoConfig](#page-56-1) 1..255 Cryptography configuration for MACsec.

[MkaPaeConfiguration](#page-54-3) 1..255 Common MKA configuration for a PAE.

[MkaPaeInstance](#page-61-1) 1..255 MKA configuration of a controlled port.

of the parameters describe Chapter [7](#page-13-0) and Chapter [8.](#page-27-0)

**SWS Item [ECUC\_Mka\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Module Name** Mka

**Post-Build Variant Support** false

MkaPaeConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

Mka: EcucModuleDef

+module

+container +container +container

**Figure 10.1: Mka**

**Description** This container holds the general parameters of the MKA protocol which apply to ports

**Description** Switches the development error detection and notification on or off. - true: detection

**Link time** –

**Post-build time** –

**Description** Interval [s] between MKPDUs when two participants have an active MKA

5

52 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Tags:** atp.Status=draft

and notification is enabled. . false: detection and notification is disabled.

communication (the participants are included in the Live Peer list of each other).

**Pre-compile time** X All Variants

<span id="page-51-1"></span>that are referencing this container.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

MkaCryptoAlgoConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

+container

MkaPaeInstance: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

MkaGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**SWS Item [ECUC\_Mka\_00002]**

**SWS Item [ECUC\_Mka\_00034] Parameter Name** MkaDevErrorDetect **Parent Container** [MkaGeneral](#page-51-1)

**Type** EcucBooleanParamDef

**Container Name** MkaGeneral **Parent Container** [Mka](#page-50-4)

<span id="page-51-0"></span>**10.2.2 MkaGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00007] Parameter Name** MkaHelloTime **Parent Container** [MkaGeneral](#page-51-1)

AUTOSARParameterDefinition: EcucDefinitionCollection

4

**Link time** –

**Post-build time** –

**Description** Time span [s] since last MKPDU was received from the other participant, to consider it

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

LifeTime, the Secure Channel is shut down.

**Link time** –

**Post-build time** –

**Description** The cycle time of the periodic main function of MKA. Defined in seconds.

**Link time** –

**Post-build time** –

5

53 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-52-0"></span>**Tags:** atp.Status=draft

**Description** During an SAK rekey, time [s] to retire the previous SAK in use. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

alive. \newline In case no valid MKPDU from the other participant is received after Mka

**Pre-compile time** X All Variants

**Type** EcucFloatParamDef

**Range** [0 .. INF] **Default value** 2

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** 6

**Scope / Dependency** scope: local

**Parent Container** [MkaGeneral](#page-51-1)

**Multiplicity** 1

**Multiplicity** 1

**Range** [0 .. INF] **Default value** 3

**Value Configuration Class**

**Range** [0 .. INF] **Default value** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00010] Parameter Name** MkaSakRetireTime **Parent Container** [MkaGeneral](#page-51-1)

**Type** EcucFloatParamDef

**SWS Item [ECUC\_Mka\_00035] Parameter Name** MkaMainFunctionPeriod

**Type** EcucFloatParamDef

**SWS Item [ECUC\_Mka\_00009] Parameter Name** MkaLifeTime **Parent Container** [MkaGeneral](#page-51-1)

**Type** EcucFloatParamDef

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Default value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00036] Parameter Name** MkaVersionInfoApi **Parent Container** [MkaGeneral](#page-51-1)

**Type** EcucBooleanParamDef

**Description** Enables / Disables version info API.

**Tags:** atp.Status=draft

MkaGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

MkaLifeTime: EcucFloatParamDef min = 0 max = INF defaultValue = 6 lowerMultiplicity = 1 upperMultiplicity = 1

MkaSakRetireTime: EcucFloatParamDef min = 0 max = INF defaultValue = 3 lowerMultiplicity = 1 upperMultiplicity = 1

MkaHelloTime: EcucFloatParamDef min = 0 max = INF defaultValue = 2 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

**Figure 10.2: MkaGeneral**

54 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

+parameter

+parameter

+parameter

+parameter

MkaVersionInfoApi: EcucBooleanParamDef defaultValue = false

MkaDevErrorDetect: EcucBooleanParamDef defaultValue = false

MkaMainFunctionPeriod: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-54-0"></span>**10.2.3 MkaPaeConfiguration**

**Parent Container** [Mka](#page-50-4)

**Multiplicity** 1

**Default value** true

**Multiplicity** 1

**Multiplicity** 1

**Range** [0 .. INF]

**Value Configuration Class**

**Range** 0 .. 255 **Default value** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00004] Parameter Name** MkaRetryBaseDelay **Parent Container** [MkaPaeConfiguration](#page-54-3)

**Type** EcucFloatParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00037] Parameter Name** MkaPaeConfigurationIdx **Parent Container** [MkaPaeConfiguration](#page-54-3)

**Description** Instance ID of the MkaPaeConfiguration.

**Value Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Mka\_00033] Container Name** MkaPaeConfiguration

**SWS Item [ECUC\_Mka\_00012] Parameter Name** MkaAutoStart **Parent Container** [MkaPaeConfiguration](#page-54-3)

**Type** EcucBooleanParamDef

**Description** Common MKA configuration for a PAE.

<span id="page-54-3"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** The base delay in seconds for the retry phase of MKA. The retry have an exponential

5

55 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

overflows the MkaRetryCyclicDelay value.

**Tags:** atp.Status=draft

<span id="page-54-1"></span>back off delay (1x base delay, 2x base delay, 4x base delay, ...) until the retry delay

**Description** Autostart or manual start of the PAE Instance. True := Autostart False := Manual Start If

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-54-2"></span>Autostart = False, the method Mka\_StartPae is used to start the PAE instance.

4

**Link time** –

**Post-build time** –

**Description** Interval in seconds between retries after base delay with exponential back off.

**Link time** –

**Post-build time** –

**Description** Time [s] to trigger the rekey of an in use SAK. If set to 0, the rekey will not be triggered

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

56 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

<span id="page-55-0"></span>**Tags:** atp.Status=draft

<span id="page-55-1"></span>after a time span. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** –

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** [0 .. INF] **Default value** –

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** [0 .. INF] **Default value** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00024] Parameter Name** MkaSakRekeyTimeSpan **Parent Container** [MkaPaeConfiguration](#page-54-3)

**Type** EcucFloatParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00005] Parameter Name** MkaRetryCyclicDelay **Parent Container** [MkaPaeConfiguration](#page-54-3)

**Type** EcucFloatParamDef

**Value Configuration Class**

MkaRetryBaseDelay: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1 MkaRetryCyclicDelay: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

MkaSakRekeyTimeSpan: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

MkaAutoStart: EcucBooleanParamDef defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

MkaPaeConfigurationIdx: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

+parameter

+parameter

+parameter

**Figure 10.3: MkaPaeConfiguration**

+parameter

MkaPaeConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

<span id="page-56-0"></span>**10.2.4 MkaCryptoAlgoConfig**

**Parent Container** [Mka](#page-50-4)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** –

**Configuration Parameters**

**SWS Item [ECUC\_Mka\_00021] Container Name** MkaCryptoAlgoConfig

**SWS Item [ECUC\_Mka\_00053] Parameter Name** MkaCryptoAlgoConfigIdx **Parent Container** [MkaCryptoAlgoConfig](#page-56-1)

**Description** Cryptography configuration for MACsec.

<span id="page-56-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

5

57 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Description** Instance ID of the configured Crypto configuration.

4

–

<span id="page-57-0"></span>–

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-57-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00027]**

**Parameter Name** MkaMacSecReplayProtection **Parent Container** [MkaCryptoAlgoConfig](#page-56-1)

**SWS Item [ECUC\_Mka\_00026]**

**Parent Container** [MkaCryptoAlgoConfig](#page-56-1)

**Type** EcucEnumerationParamDef

**Default value** [CONFIDENTIALITY\\_OFFSET\\_0](#page-57-1)

**Parameter Name** MkaMacSecConfidentialityOffset

**Range**

**Range**

**SWS Item [ECUC\_Mka\_00025] Parameter Name** MkaMacSecCapability **Parent Container** [MkaCryptoAlgoConfig](#page-56-1)

**Description** MACsec capability to use for MACsec.

**Type** EcucEnumerationParamDef

**Tags:** atp.Status=draft

INTEGRITY\_AND\_ CONFIDENTIALITY

**Default value** [INTEGRITY\\_WITHOUT\\_CONFIDENTIALITY](#page-57-0)

INTEGRITY\_WITHOUT\_ CONFIDENTIALITY

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Description** The confidentiality Offset is only applicable if "Integrity and confidentiality" with a non-XPN cipher suite is selected.

CONFIDENTIALITY\_OFFSET\_0 –

CONFIDENTIALITY\_OFFSET\_30 –

CONFIDENTIALITY\_OFFSET\_50 –

**Link time** –

**Post-build time** –

5

58 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Pre-compile time** X All Variants

Prio is present in case the MKA instance acts as a Key Server to

select the cipher suite to use for MACsec.

parameter is defined in the IEEE 802.1AE-2018 document, on chapter 10.4. It enables the replay protection if a packet is received with PacketNumber outside of the Window

4 **Description** MACsec replay protection parameter for MACsec.\newline The Replay Protection

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** In case replay protection is active, replay protection window.The Protection Window is a

positive integer between 0 and 2ˆ32-1 (No XPN) or 2ˆ30-1 (XPN).

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[MkaCipherSuites](#page-60-3) 1..4 Cipher Suite configuration to use with MACsec. MkaCipherSuite

59 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

= PN - ProtectionWindow. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Multiplicity** 1

**Value Configuration Class**

**Default value** false

**Multiplicity** 0..1

**Default value** –

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00028]**

**Parent Container** [MkaCryptoAlgoConfig](#page-56-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parameter Name** MkaMacSecReplayProtectionWindow

**Container Name Multiplicity Scope / Dependency**

**Type** EcucBooleanParamDef

MkaCryptoAlgoConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

MkaCipherSuites: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 4

+subContainer

MkaMacSecCipherSuite: EcucEnumerationParamDef defaultValue = GCM\_AES\_128 lowerMultiplicity = 1 upperMultiplicity = 1

MkaMacSecCipherSuitePrio: EcucIntegerParamDef

**Figure 10.4: MkaCryptoAlgoConfig**

60 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

min = 1 max = 4 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

MkaMacSecCapability: EcucEnumerationParamDef defaultValue = INTEGRITY\_WITHOUT\_CONFIDENTIALITY

MkaMacSecConfidentialityOffset: EcucEnumerationParamDef defaultValue = CONFIDENTIALITY\_OFFSET\_0

lowerMultiplicity = 1 upperMultiplicity = 1

MkaMacSecReplayProtection: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

min = 0

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

+parameter

+parameter

+parameter

+parameter

MkaMacSecReplayProtectionWindow: EcucIntegerParamDef

MkaCryptoAlgoConfigIdx: EcucIntegerParamDef

max = 18446744073709551615 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R22-11

GCM\_AES\_128: EcucEnumerationLiteralDef

INTEGRITY\_WITHOUT\_CONFIDENTIALITY: EcucEnumerationLiteralDef

INTEGRITY\_AND\_CONFIDENTIALITY: EcucEnumerationLiteralDef

CONFIDENTIALITY\_OFFSET\_0: EcucEnumerationLiteralDef

CONFIDENTIALITY\_OFFSET\_30: EcucEnumerationLiteralDef

CONFIDENTIALITY\_OFFSET\_50: EcucEnumerationLiteralDef

> GCM\_AES\_256: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

GCM\_AES\_XPN\_128: EcucEnumerationLiteralDef

GCM\_AES\_XPN\_256: EcucEnumerationLiteralDef

<span id="page-60-0"></span>**10.2.5 MkaCipherSuites**

**Configuration Parameters**

**Range**

**Multiplicity** 1

**SWS Item [ECUC\_Mka\_00050] Container Name** MkaCipherSuites **Parent Container** [MkaCryptoAlgoConfig](#page-56-1)

**SWS Item [ECUC\_Mka\_00052] Parameter Name** MkaMacSecCipherSuite **Parent Container** [MkaCipherSuites](#page-60-3)

**Description** Cipher Suite to use for MACsec.

**Type** EcucEnumerationParamDef

**Default value** [GCM\\_AES\\_128](#page-60-4)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00051] Parameter Name** MkaMacSecCipherSuitePrio

**Type** EcucIntegerParamDef

**Parent Container** [MkaCipherSuites](#page-60-3)

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 1 .. 4 **Default value** –

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-60-1"></span>**Tags:** atp.Status=draft

<span id="page-60-4"></span>GCM\_AES\_128 –

GCM\_AES\_256 –

GCM\_AES\_XPN\_128 –

GCM\_AES\_XPN\_256 –

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Description** In case the MKA instance acts as a Key Server, the priority is used to select the Cipher

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

61 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Pre-compile time** X All Variants

**Description** Cipher Suite configuration to use with MACsec. MkaCipherSuitePrio is present in case

<span id="page-60-3"></span>the MKA instance acts as a Key Server to select the cipher suite to use for MACsec.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-60-2"></span>Suite to use with MACsec from the common supported Ciphers (with the client in the link). Value of 1 means the highest priority. Value of 4 means the lowest priority.

<span id="page-61-0"></span>**10.2.6 MkaPaeInstance**

**Configuration Parameters**

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00019]**

**Parent Container** [MkaPaeInstance](#page-61-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** 255

**Scope / Dependency** scope: local

**Parameter Name** MkaOnFailPermissiveModeTimeout

set to Timeout. **Tags:** atp.Status=draft

**Range**

**Parent Container** [Mka](#page-50-4)

**Multiplicity** 1

**SWS Item [ECUC\_Mka\_00003] Container Name** MkaPaeInstance

**SWS Item [ECUC\_Mka\_00018] Parameter Name** MkaOnFailPermissiveMode

**Type** EcucEnumerationParamDef

**Parent Container** [MkaPaeInstance](#page-61-1)

**Description** MKA configuration of a controlled port.

<span id="page-61-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** Sets the behavior of the PAE in case MKA does not succeed when MKA is enabled.

<span id="page-61-5"></span>NEVER The controlled port will never be set to enabled if

<span id="page-61-3"></span>TIMEOUT The controlled port will be set to enabled and

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

62 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Description** Timeout in seconds to enable the controlled port in case MkaOnFailPermissiveMode is

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

<span id="page-61-2"></span>the participants cannot establish and successfully use a MACsec Secure Channel.

protected traffic through the SC.

<span id="page-61-4"></span>**Tags:** atp.Status=draft

MACsec will not be used in the referred port if the timeout value (MkaOnFailPermissiveMode Timeout) is reached and none MKA instance under the PAE instance could success the following conditions: - A participant belonging to the same CA was recognized and authenticated. - A secure channel could be established. - Both participants can transmit and receive MACsec

**SWS Item [ECUC\_Mka\_00011]**

**Description** Instance ID of the configured PAE.

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-62-0"></span>(to configure the controlled port).

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A reference to the EthSwtPort enabled and set only in case PAE is attached to a switch

5

63 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Tags:** atp.Status=draft

**Type** Symbolic name reference to EthIfController

**Description** Reference to the applicable PAE configuration.

**Type** Reference to [MkaPaeConfiguration](#page-54-3)

port.

**Type** Symbolic name reference to EthSwtPort

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** A reference to the EthIfController which is used for transmitting / receiving EAP frames

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** MkaPaeIdx **Parent Container** [MkaPaeInstance](#page-61-1)

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_Mka\_00014] Parameter Name** MkaSwitchPortRef **Parent Container** [MkaPaeInstance](#page-61-1)

**SWS Item [ECUC\_Mka\_00054] Parameter Name** MkaPaeConfRef **Parent Container** [MkaPaeInstance](#page-61-1)

**Value Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00013] Parameter Name** MkaEthIfControllerRef **Parent Container** [MkaPaeInstance](#page-61-1)

4

**Link time** –

**Post-build time** –

[MkaKay](#page-64-3) 1 MKA instance (KaY) for a controlled port (PaE).

MkaPaeIdx: EcucIntegerParamDef

MkaEthIfControllerRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination +reference

MkaSwitchPortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaOnFailPermissiveMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

MkaOnFailPermissiveModeTimeout: EcucFloatParamDef

MkaPaeConfRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.5: MkaPaeInstance**

64 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

+reference +destination

min = 0 max = INF defaultValue = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+subContainer

+reference

MkaKay: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

**Value Configuration Class**

**Included Containers**

MkaPaeInstance: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

+parameter

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

AUTOSAR CP R22-11

EthIfCtrlIdx: EcucIntegerParamDef

symbolicNameValue = true

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPort: EcucParamConfContainerDef

EthSwtPortIdx: EcucIntegerParamDef

symbolicNameValue = true

MkaPaeConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

min = 0 max = 255

+parameter

TIMEOUT: EcucEnumerationLiteralDef

NEVER: EcucEnumerationLiteralDef

+literal

+destination

+literal

lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 255

+parameter

<span id="page-64-0"></span>**10.2.7 MkaKay**

**Configuration Parameters**

**SWS Item [ECUC\_Mka\_00017]**

**SWS Item [ECUC\_Mka\_00016] Parameter Name** MkaBypassEtherType

**Type** EcucIntegerParamDef

**Description** MKA instance (KaY) for a controlled port (PaE).

<span id="page-64-3"></span>**Tags:** atp.Status=draft

<span id="page-64-2"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** Bypassed EtherType. The EtherTypes included will not be MACsec protected.

**Link time** –

<span id="page-64-1"></span>**Post-build time** –

**Description** Bypassed VLAN-ID. The VLAN-IDs included will not be MACsec protected. (VLAN-ID 0 is interpreted as no-VLAN –> Bypass untagged traffic)

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Destination MAC address to use by the MKA instance. The destination MAC addresses

5

65 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

to use are defined in the IEEE 802.1X-2020 chapter 11.1.1 (Table 11-1).

**Pre-compile time** X All Variants

**Parent Container** [MkaPaeInstance](#page-61-1)

**Container Name** MkaKay

**Parent Container** [MkaKay](#page-64-3)

**Multiplicity** 0..255

**Default value** –

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..255

**Range** 0 .. 4094 **Default value** –

**Scope / Dependency** scope: local

**Parent Container** [MkaKay](#page-64-3)

**Multiplicity** 1

**Default value** –

**SWS Item [ECUC\_Mka\_00032] Parameter Name** MkaDstMacAddress

**Type** EcucStringParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Mka\_00015] Parameter Name** MkaBypassVlan **Parent Container** [MkaKay](#page-64-3)

**Type** EcucIntegerParamDef

4

**Description** Key Server Priority of the MKA participants. In case it is not provided, the default value

<span id="page-65-3"></span>is 0 for an MKA\_KEY\_SERVER and 255 for an MKA\_PEER.

**Pre-compile time** X All Variants

<span id="page-65-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

MKA\_KEY\_SERVER –

<span id="page-65-1"></span>MKA\_PEER –

**Link time** –

**Post-build time** –

5

66 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

<span id="page-65-2"></span>**Tags:** atp.Status=draft

**Description** Source MAC address to use by the MKA instance.

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Regular Expression** –

**Scope / Dependency** scope: local

**Parent Container** [MkaKay](#page-64-3)

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** –

**Scope / Dependency** scope: local

**Parameter Name** MkaRole **Parent Container** [MkaKay](#page-64-3)

**Scope / Dependency** scope: local

**Parent Container** [MkaKay](#page-64-3)

**Multiplicity** 1

**Default value** – **Regular Expression** –

**SWS Item [ECUC\_Mka\_00031] Parameter Name** MkaSrcMacAddress

**Type** EcucStringParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Mka\_00029]**

**Description** Role of the MKA instance.

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_Mka\_00022] Parameter Name** MkaKeyServerPriority

**Type** EcucIntegerParamDef

**Value Configuration Class**

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

4

**Link time** –

**Post-build time** –

[MkaKayDemEventParameterRefs](#page-73-1) 1 Container for the references to DemEventParameter elements

67 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Value Configuration Class**

**Included Containers**

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

[MkaKayParticipant](#page-67-1) 1..255 MKA participant configuration.

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

MKA\_PEER: EcucEnumerationLiteralDef

+literal

+literal

MKA\_KEY\_SERVER: EcucEnumerationLiteralDef

MkaRole: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

MkaKayParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

MkaSrcMacAddress: EcucStringParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+subContainer

+parameter

MkaDstMacAddress: EcucStringParamDef lowerMultiplicity = 1 upperMultiplicity = 1

MkaKeyServerPriority: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

<span id="page-67-1"></span>**Tags:** atp.Status=draft

MkaBypassEtherType: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 255

**Figure 10.6: MkaKay**

68 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

MkaBypassVlan: EcucIntegerParamDef min = 0 max = 4094 lowerMultiplicity = 0 upperMultiplicity = 255

MkaKay: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-67-0"></span>**10.2.8 MkaKayParticipant**

**Parent Container** [MkaKay](#page-64-3)

**Configuration Parameters**

**SWS Item [ECUC\_Mka\_00038] Container Name** MkaKayParticipant

**Description** MKA participant configuration.

**SWS Item [ECUC\_Mka\_00049] Parameter Name** MkaParticipantActivate **Parent Container** [MkaKayParticipant](#page-67-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00042] Parameter Name** MkaCryptoIckDeriveJobRef

**Parent Container** [MkaKayParticipant](#page-67-1)

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00040] Parameter Name** MkaCryptoCknCakKeyRef **Parent Container** [MkaKayParticipant](#page-67-1)

**Value Configuration Class**

**Value Configuration Class**

**Default value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00048] Parameter Name** MkaCryptoAlgoRef **Parent Container** [MkaKayParticipant](#page-67-1)

**Type** Reference to [MkaCryptoAlgoConfig](#page-56-1)

<span id="page-68-1"></span>the CSM.

**Type** Symbolic name reference to CsmKey

**Description** Reference to a CSM job for ICK Derivation.

**Type** Symbolic name reference to CsmJob

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** Enabled/Disabled status of the MKA participant. - True = The MKA Participant

**Link time** –

**Post-build time** –

**Description** Reference to the cryptography to use (MkaAlgoConfiguration Container).

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

69 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Description** Reference to the CKN (min. 1 & max. 32 characters) assigned to the KaY Participant in

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

<span id="page-68-0"></span>exchanges MKPDUs - False = The MKA participant does not exchange MKPDUs.

4

**Link time** –

**Post-build time** –

**Description** Reference to a CSM job for ICV generation (according to IEEE\_802.x ICV is always

**Link time** –

**Post-build time** –

**Description** Reference to a CSM job for ICV verification (according to IEEE\_802.x ICV is always

**Link time** –

**Post-build time** –

**Description** Reference to a CSM job for KEK Derivation. (Note: CAK needs to be set as the KEK

**Link time** –

**Post-build time** –

70 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Pre-compile time** X All Variants

Derive job CsmJobKeyRef ) **Tags:** atp.Status=draft

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00045] Parameter Name** MkaCryptoKekDeriveJobRef

**Parent Container** [MkaKayParticipant](#page-67-1)

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00044] Parameter Name** MkaCryptoIcvVerifyJobRef **Parent Container** [MkaKayParticipant](#page-67-1)

**Value Configuration Class**

**SWS Item [ECUC\_Mka\_00043]**

**Parent Container** [MkaKayParticipant](#page-67-1)

**Parameter Name** MkaCryptoIcvGenerateJobRef

128 bits).

128 bits).

**Type** Symbolic name reference to CsmJob

**Type** Symbolic name reference to CsmJob

**Tags:** atp.Status=draft

**Type** Symbolic name reference to CsmJob

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SWS Item [ECUC\_Mka\_00060]**

**Parent Container** [MkaKayParticipant](#page-67-1)

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00046] Parameter Name** MkaCryptoSakKeyRef **Parent Container** [MkaKayParticipant](#page-67-1)

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00041] Parameter Name** MkaCryptoRandomJobRef **Parent Container** [MkaKayParticipant](#page-67-1)

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mka\_00047] Parameter Name** MkaCryptoKeyWrapJobRef

**Parent Container** [MkaKayParticipant](#page-67-1)

**Value Configuration Class**

**Parameter Name** MkaCryptoKeyUnwrapJobRef

**Type** Symbolic name reference to CsmJob

**Type** Symbolic name reference to CsmJob

**Type** Symbolic name reference to CsmJob

**Type** Symbolic name reference to CsmKey

**Description** Reference to a CSM job for SAK unwrap (to perform the Decrypt part of RFC3394 ).

**Link time** –

**Post-build time** –

**Description** Reference to a CSM job for SAK wrap (to perform the Encrypt part of RFC3394 ).

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

71 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** Reference to a CSM job for random number generation. **Tags:** atp.Status=draft

**Description** Reference to a CSM key where SAK shall be stored. **Tags:** atp.Status=draft

4

72 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Scope / Dependency** scope: local

**No Included Containers**

+destination

+destination

MkaCryptoCknCakKeyRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaCryptoSakKeyRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaCryptoRandomJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaCryptoIckDeriveJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaCryptoIcvGenerateJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaCryptoIcvVerifyJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+reference

+reference

+reference

+reference

MkaCryptoKekDeriveJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaCryptoKeyWrapJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaCryptoKeyUnwrapJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

MkaCryptoAlgoRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

MkaParticipantActivate: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.7: MkaKayParticipant**

73 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

+parameter

+reference

+reference

+reference

MkaKayParticipant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

AUTOSAR CP R22-11

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from Csm)

MkaCryptoAlgoConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

(from Csm)

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

<span id="page-73-0"></span>**10.2.9 MkaKayDemEventParameterRefs**

**SWS Item [ECUC\_Mka\_00055]**

**SWS Item [ECUC\_Mka\_00059]**

**Parameter Name** MKA\_E\_ALGO\_MISMATCH\_INSTANCE **Parent Container** [MkaKayDemEventParameterRefs](#page-73-1)

**Parent Container** [MkaKay](#page-64-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Mka\_00058]**

**Parameter Name** MKA\_E\_KEY\_MISMATCH\_INSTANCE **Parent Container** [MkaKayDemEventParameterRefs](#page-73-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

**Container Name** MkaKayDemEventParameterRefs

**Description** Container for the references to DemEventParameter elements which shall be invoked

vendor-specific error references.

**Description** Reference to the DemEventParameter which shall be issued when the MkaKay

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the DemEventParameter which shall be issued when the MkaKay

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

74 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Tags:** atp.Status=draft

**Type** Symbolic name reference to DemEventParameter

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** Symbolic name reference to DemEventParameter

<span id="page-73-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

Instance does not successfully agree on MACsec keys and at least one MkaKay

Instance does not successfully agree on MACsec keys and at least one exchange for

Participant does not support a common MACsec cipher suite.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

this MkaKay Instance encounters an ICV validation failure.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

**Description** Reference to the DemEventParameter which shall be issued when the MkaKay

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the DemEventParameter which shall be issued when the MkaKay

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

75 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement

**Tags:** atp.Status=draft

**Type** Symbolic name reference to DemEventParameter

this MkaKay Instance encounters a timeout.

**Tags:** atp.Status=draft

**Type** Symbolic name reference to DemEventParameter

(CAK) for this MkaKay Instance is not present.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Instance does not successfully agree on MACsec keys and at least one of the keys

Instance does not successfully agree on MACsec keys and at least one exchange for

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-74-0"></span>**10.3 Published Information**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Mka\_00056]**

**Parameter Name** MKA\_E\_TIMEOUT\_INSTANCE **Parent Container** [MkaKayDemEventParameterRefs](#page-73-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Mka\_00057]**

**Parameter Name** MKA\_E\_KEY\_NOT\_PRESENT\_INSTANCE

**Parent Container** [MkaKayDemEventParameterRefs](#page-73-1)

<span id="page-75-0"></span>**A Not applicable requirements**

*[sec\\_00036\)](#page-12-19)*

<span id="page-75-1"></span>**[CP\_SWS\_Mka\_00999]** dThese requirements are not applicable to this specification.c *[\(FO\\_RS\\_MACsec\\_00001,](#page-11-11) [FO\\_RS\\_MACsec\\_00006,](#page-11-12) [FO\\_RS\\_MACsec\\_00011,](#page-11-13) [FO\\_-](#page-11-14) [RS\\_MACsec\\_00012,](#page-11-14) [FO\\_RS\\_MACsec\\_00018,](#page-11-15) [FO\\_RS\\_MACsec\\_00019,](#page-11-16) [FO\\_RS\\_-](#page-11-17) [MACsec\\_00021,](#page-11-17) [FO\\_RS\\_MACsec\\_00022,](#page-11-18) [FO\\_RS\\_MACsec\\_00034,](#page-12-18) [FO\\_RS\\_MAC-](#page-12-19)*

76 of 76 Document ID 1066: AUTOSAR\_CP\_SWS\_MACsecKeyAgreement