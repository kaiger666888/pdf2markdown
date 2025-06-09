• Figures are now at the begin of a

• Fixed text alignment of some

• Relaxed requirements on base address and memory alignment. • References to the Ethernet Driver substituted by their content.

• Operation for DCC Access queue

• Basic Software Multicore Distribution

• Partition handling released. • Changed Document Status from

Final to published.

• editorial changes ...

• Fixed some incorrect trace

• No content changes.

**Document Title** Specification of Wireless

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

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 798

Ethernet Driver

**Document Change History**

chapter.

artifacts.

references.

modified.

(DRAFT).

1 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

• Initial Release.

2 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

2016-11-30 4.3.0

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-13-0) 14

[8 API specification](#page-18-0) 19

4 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

[8.1 Imported types](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2 Type definitions](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.1 WEth\\_ConfigType](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.2 WEth\\_BufWRxParamIdType](#page-21-0) . . . . . . . . . . . . . . . . . . 22 [8.2.3 WEth\\_BufWTxParamIdType](#page-21-1) . . . . . . . . . . . . . . . . . . 22 [8.3 Function definitions](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.3.1 WEth\\_Init](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.2 WEth\\_SetControllerMode](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [8.3.3 WEth\\_GetControllerMode](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [8.3.4 WEth\\_GetPhysAddr](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.5 WEth\\_SetPhysAddr](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . 26

[7.1 Wireless Ethernet BSW stack](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.1 Indexing scheme](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.2 Transceiver configuration](#page-13-3) . . . . . . . . . . . . . . . . . . . . 14 [7.1.3 General Requirements](#page-14-0) . . . . . . . . . . . . . . . . . . . . . 15 [7.1.4 Controller on-packet-base parameters](#page-14-1) . . . . . . . . . . . . . 15 [7.1.5 Key/Value Parameter Mapping](#page-15-0) . . . . . . . . . . . . . . . . . 16 [7.1.6 V2X Specific Controller Requirements](#page-15-1) . . . . . . . . . . . . . 16 [7.2 Error Classification](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.1 Development Errors](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.2 Runtime Errors](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.3 Transient Faults](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.4 Production Errors](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.5 Extended Production Errors](#page-17-3) . . . . . . . . . . . . . . . . . . . 18 [7.3 Security Events](#page-17-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Driver Services](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[8.3.6 WEth\\_UpdatePhysAddrFilter](#page-26-0) . . . . . . . . . . . . . . . . . . 27 [8.3.7 WEth\\_ProvideTxBuffer](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [8.3.8 WEth\\_Transmit](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.9 WEth\\_TxConfirmation](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.10 WEth\\_Receive](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.11 WEth\\_GetWEtherStats32](#page-32-0) . . . . . . . . . . . . . . . . . . . . 33 [8.3.12 WEth\\_GetWEtherStats64](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [8.3.13 WEth\\_WriteTrcvRegs](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.14 WEth\\_ReadTrcvRegs](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . 37 [8.3.15 WEth\\_GetBufWRxParams](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [8.3.16 WEth\\_GetBufWTxParams](#page-38-0) . . . . . . . . . . . . . . . . . . . 39 [8.3.17 WEth\\_SetBufWTxParams](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [8.3.18 WEth\\_GetVersionInfo](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.19 WEth\\_TriggerPriorityQueueTransmit](#page-40-1) . . . . . . . . . . . . . . 41 [8.4 Callback notifications](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.5 Scheduled functions](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.5.1 WEth\\_MainFunction](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . 42 [8.6 Expected interfaces](#page-41-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.6.1 Mandatory Interfaces](#page-41-4) . . . . . . . . . . . . . . . . . . . . . . 42 [8.6.2 Optional Interfaces](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.6.3 Configurable interfaces](#page-42-1) . . . . . . . . . . . . . . . . . . . . . 43

[9 Sequence diagrams](#page-43-0) 44

[10 Configuration specification](#page-44-0) 45

5 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

[10.1 Containers and configuration parameters](#page-44-1) . . . . . . . . . . . . . . . . . 45 [10.1.1 Variants](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.2 WEth](#page-44-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.3 WEthConfigSet](#page-44-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.4 WEthCtrlConfig](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [10.5 WEthDemEventParameterRefs](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . 49 [10.6 WEthGeneral](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51

<span id="page-5-0"></span>**1 Introduction and functional overview**

This indicates the main task of the Wireless Ethernet driver:

Basic Software module Wireless Ethernet driver.

configuration parameter of the Ethernet Interface.

Drivers.

controller.

This specification specifies the functionality, API and the configuration of the AUTOSAR

In the AUTOSAR Layered Software Architecture, the Wireless Ethernet driver belongs to the Microcontroller Abstraction Layer, or more precisely, to the Communication

Provide to the upper layer (Ethernet Interface) a hardware independent interface comprising multiple equal controllers. This interface shall be uniform for all controllers. Thus, the upper layer (Ethernet Interface) may access the underlying bus system in a uniform manner. The interface provides functionality for initialization, configuration and data transmission. The configuration of the Wireless Ethernet Driver however is bus specific, since it takes into account the specific features of the communication

A single Wireless Ethernet driver module supports only one type of controller hardware. The Wireless Ethernet driver's prefix requires a unique namespace. The Ethernet Interface can access different controller types using different Wireless Ethernet drivers using this prefix. The decision which driver to use to access a particular controller is a

Figure [1.1](#page-5-1) depicts the lower part of the Wireless Ethernet stack. One Ethernet Interface can access several radios using several Wireless Ethernet Transceiver drivers. Each

<span id="page-5-1"></span>**Figure 1.1: Wireless Ethernet stack module overview**

6 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

radio may support multiple contexts i.e. multiple radio channel configurations.

Note: The Wireless Ethernet driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Wireless Ethernet driver can be carried out largely

7 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

without detailed knowledge of the Wireless Ethernet driver software.

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

that are not included in the AUTOSAR glossary [\[1\]](#page-8-3).

FCS Frame Check Sequence

ISR Interrupt Service Routine MCG Module Configuration Generator

EthIf Ethernet Interface (AUTOSAR BSW module) Eth Ethernet Driver (AUTOSAR BSW module)

WEth Wireless Ethernet Driver (AUTOSAR BSW module) WEthTrcv Wireless Ethernet Transceiver (AUTOSAR BSW module)

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the WEth module

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

8 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-8-4"></span>[2] IEC: The Basic Model, IEC Norm

AUTOSAR\_SWS\_BSWGeneral

<span id="page-8-5"></span>[4] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager

AUTOSAR\_SWS\_EthernetDriver

<span id="page-8-9"></span>[8] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-8-10"></span>[9] Specification of Ethernet Interface

<span id="page-8-2"></span>**3.2 Related specification**

AUTOSAR\_SWS\_EthernetInterface

<span id="page-8-7"></span>[6] Requirements on Vehicle-2-X Communication AUTOSAR\_SRS\_V2XCommunication

<span id="page-8-6"></span>[5] Specification of Ethernet Driver

[3] General Specification of Basic Software Modules

<span id="page-8-3"></span>[1] Glossary

band

<span id="page-8-11"></span>[10] IEEE 802.11-2012

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-8"></span>[7] TS 102 724 V1.1.1: Intelligent Transport Systems (ITS); Harmonized Channel Specifications for Intelligent Transport Systems operating in the 5 GHz frequency

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-8-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

General], which is also valid for SWS\_WirelessEthernetDriver.

quired specification for SWS\_WirelessEthernetDriver.

<span id="page-9-0"></span>**4 Constraints and assumptions**

releases of the AUTOSAR standard.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

BSW Modules (using a meshed network).

• It is not possible to transmit data which exceeds the available buffer size of the

• AUTOSAR supports currently only wireless communication using IEEE 802.11p. Other 802.11 standards (e.g. for infrastructure networks and integration with

• The V2X modules follow the guidance regarding the Day-1 scenarios defined by

• AUTOSAR R20-11 only focuses on the European version of car-to-car communication as defined by ETSI. Extension to other regions are planned for future

• The Microcontroller Abstraction Layer Multi-Core Distribution Concept is implemented as "draft" in this software specification. Refer to chapter 10 for more

The Wireless Ethernet Driver is intended to be used for wireless access of customer hardware (Access Point) and for wireless access of Vehicle-2-X (V2X) applications /

10 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

TCP/IP) can be extended in future releases of the AUTOSAR standard.

the Basic System Standards Profile from Car-2-Car-Consortium.

<span id="page-9-1"></span>**4.1 Limitations**

used controller.

information.

<span id="page-10-0"></span>**5 Dependencies to other modules**

Modules that use Wireless Ethernet Driver module:

• Wireless Ethernet Transceiver (WEthTrcv)

is partly specified in the [\[4,](#page-8-5) ECU State Manager].

Modules used by the Wireless Ethernet Driver module:

an existing communication driver such as SPI.

ernet Driver module shall not use any service of other drivers.c*()*

**[SWS\_WEth\_10003]** dIf an off-chip Wireless Ethernet controller is used[1](#page-10-2)

Ethernet driver shall use services of other MCAL drivers (e.g. SPI).c*()*

result of the action is reported by a corresponding 'confirm' callback.c*()*

• Ethernet Interface (EthIf)

<span id="page-10-1"></span>**5.1 Driver Services**

<span id="page-10-2"></span>1

it needs

This chapter lists the modules interacting with the Wireless Ethernet Driver module.

• Typically, the wireless radio hardware is an external device that is accessed by

**[SWS\_WEth\_10001]** dIf the Wireless Ethernet controller is on-chip, the Wireless Eth-

Implementation hint: If the Wireless Ethernet driver uses services of other MCAL drivers (e.g. SPI), it must be ensured that these drivers are up and running before initializing the Wireless Ethernet driver. The sequence of initialization of different drivers

**[SWS\_WEth\_10004]** dAll the Wireless Ethernet driver interfaces shall be implemented in a non-blocking manner. In cases where the action can be performed immediately and atomically, the confirmation is reported in the request function's return code. Alternatively, the initiation of an action is performed by a call to a 'request' function and the

In this case the Wireless Ethernet driver is not any more part of the µC abstraction layer but put part of the ECU abstraction layer. Therefore it is (theoretically) allowed to use any µC abstraction layer driver

11 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

AUTOSAR CP R22-11

, the Wireless

<span id="page-11-0"></span>**6 Requirements Tracing**

[\[5,](#page-8-6) SWS Ethernet Driver].

CC Basic System Profile

<span id="page-11-9"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-11-4"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

<span id="page-11-11"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

possible

<span id="page-11-1"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-11-6"></span>**[SRS\_V2X\_00010]** The implementation of the V2X

<span id="page-11-8"></span>**[SRS\_V2X\_00176]** The V2X system shall change

<span id="page-11-2"></span>**[SRS\_V2X\_00214]** The V2X system shall allow

<span id="page-11-12"></span>**[SRS\_BSW\_00487]** Errors for module initialization shall

follow a naming rule

requirements

pseudonyms

<span id="page-11-7"></span>**[SRS\_V2X\_00242]** The V2Xsystem shall manage CAM

control

<span id="page-11-5"></span>**[SRS\_V2X\_00245]** The V2X system shall support

system shall follow additional guidance given by C2C-CC

applications to deactivate transmission of CAMs

transmission in such a way, that no outdated CAM will be transmitted

5

12 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

per-packet transmission power

<span id="page-11-3"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software

context or not

**Requirement Description Satisfied by**

parameters for validity

Modules shall check passed API

<span id="page-11-10"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_WEth\\_00016\]](#page-16-3)

specified if it is called from interrupt

Modules callback functions shall avoid return types other than void if

instances of BSW modules shall be

Requirement IDs within this document have an encoding to state where each require-

• SWS items starting with a leading 0 (SWS\_WEth\_0xxxx) are inherited from the

• SWS items starting with a leading 1 (SWS\_WEth\_1xxxx) are module specific and

• SWS items starting with a leading 2 (SWS\_WEth\_2xxxx) are inherited from C2C-

[\[SWS\\_WEth\\_00008\]](#page-16-2)

[\[SWS\\_WEth\\_00244\]](#page-14-2)

[\[SWS\\_WEth\\_00173\]](#page-17-5)

[\[SWS\\_WEth\\_00243\]](#page-14-3)

[\[SWS\\_WEth\\_00003\]](#page-13-4)

[\[SWS\\_WEth\\_20235\]](#page-15-2)

[\[SWS\\_WEth\\_10073\]](#page-16-4)

[\[SWS\\_WEth\\_00004\]](#page-13-5)

[\[SWS\\_WEth\\_20242\]](#page-16-5)

[\[SWS\\_WEth\\_10051\]](#page-39-1)

[\[SWS\\_WEth\\_10039\]](#page-37-1) [\[SWS\\_WEth\\_10046\]](#page-38-1)

[\[SWS\\_WEth\\_10013\]](#page-21-3) [\[SWS\\_WEth\\_10037\]](#page-14-4)

Note:

ment has its origin:

not inherited.

[\[SWS\\_WEth\\_10005\]](#page-14-5) [\[SWS\\_WEth\\_10006\]](#page-14-6) [\[SWS\\_WEth\\_10009\]](#page-14-7) [\[SWS\\_WEth\\_10038\]](#page-14-8) [\[SWS\\_WEth\\_10045\]](#page-14-9) [\[SWS\\_WEth\\_10052\]](#page-14-10) [\[SWS\\_WEth\\_10064\]](#page-15-3) [\[SWS\\_WEth\\_10065\]](#page-15-4) [\[SWS\\_WEth\\_10066\]](#page-15-5) [\[SWS\\_WEth\\_10067\]](#page-15-6)

[\[SWS\\_WEth\\_10007\]](#page-13-6) [\[SWS\\_WEth\\_10008\]](#page-13-7)

[\[SWS\\_WEth\\_10068\]](#page-15-7)

[\[SWS\\_WEth\\_10069\]](#page-15-8)

4

**Table 6.1: RequirementsTracing**

13 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

**Requirement Description Satisfied by**

be compliant to the ETSI Harmonized

be ITS-G5 compliant

Channel Specifications

<span id="page-12-1"></span>**[SRS\_V2X\_00391]** The V2X system's access layer shall

<span id="page-12-0"></span>**[SRS\_V2X\_00451]** The V2X system's access layer shall

<span id="page-13-0"></span>**7 Functional specification**

<span id="page-13-1"></span>**7.1 Wireless Ethernet BSW stack**

scheme as described in the [\[5,](#page-8-6) Ethernet Driver].

ter.

mance.

*[00214\)](#page-11-2)*

<span id="page-13-2"></span>**7.1.1 Indexing scheme**

<span id="page-13-3"></span>**7.1.2 Transceiver configuration**

The Wireless Ethernet driver provides communications access to the radio for wireless communications. On transmission the driver writes the packet into an appropriate buffer inside the Wireless Ethernet driver, on packet reception the Wireless Ethernet driver calls the receive packet callback function with the packet contents as a parame-

As part of the AUTOSAR Layered Software Architecture (see Figure [1.1\)](#page-5-1), the Wireless Ethernet BSW modules also form a layered software stack. The Ethernet Interface (EthIf) module accesses several controllers using the Wireless Ethernet Driver layer,

The Wireless Ethernet Driver supports Multi Core distribution for improved perfor-

Users of the Wireless Ethernet Driver identify controller resources using an indexing

<span id="page-13-4"></span>**[SWS\_WEth\_00003]** dThe Wireless Ethernet Driver is using a zero-based index to abstract the access for upper software layers. The parameter WEth\_CtrlId within con-

<span id="page-13-5"></span>**[SWS\_WEth\_00004]** dA buffer index (BufId) indentifies a Wireless Ethernet buffer processed by Wireless Ethernet Driver API functions. Each controller's buffers are identified by buffer indexes 0 to (n-1) where n is the number of buffers processed by the corresponding controller. Buffer indexes are valid within a tuple <CtrlId, BufId> only. A BufId uniquely identifies the buffer used for a Wireless Ethernet Driver.c*[\(SRS\\_V2X\\_-](#page-11-2)*

<span id="page-13-6"></span>**[SWS\_WEth\_10007]** dThe Wireless Ethernet Driver shall provide an API that enables the Wireless Ethernet Transceiver to set the general radio specific parameters via an

<span id="page-13-7"></span>**[SWS\_WEth\_10008]** dThe Wireless Ethernet Driver shall provide an API that enables the Wireless Ethernet Transceiver to get the general radio specific parameters via an

14 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

API WEth\_WriteTrcvRegs to the transceiver.c*[\(SRS\\_V2X\\_00451\)](#page-12-0)*

API WEth\_ReadTrcvRegs from the transceiver.c*[\(SRS\\_V2X\\_00451\)](#page-12-0)*

figuration corresponds to parameter CtrlId used in the API.c*[\(SRS\\_BSW\\_00413\)](#page-11-1)*

which can be made up of several Wireless Ethernet Driver modules.

This chapter lists requirements that shall be fulfilled by Wireless Ethernet Driver module

The Wireless Ethernet Driver module environment comprises all modules which are

<span id="page-14-7"></span>**[SWS\_WEth\_10009]** dFor reception the Wireless Ethernet Controller shall enable hardware capabilities to discard frames with incorrect Frame Check Sequence (FCS).c

<span id="page-14-3"></span>**[SWS\_WEth\_00243]** dWireless Ethernet Driver shall call EthIf\_TxConfirmation to indicate a successful transmission from the Interrupt routine (if the notification has been

<span id="page-14-2"></span>**[SWS\_WEth\_00244]** dWireless Ethernet Driver shall call EthIf\_RxIndication to indicate

For the Wireless Ethernet Driver it is important to be able to configure the transmission and the reception parameters for a destined radio of the Wireless Ethernet Transceiver. This is not only needed as general configuration for the radio (e.g. for access points), it is also necessary to be able to configure the parameters on a per-packet-base (e.g.

<span id="page-14-5"></span>**[SWS\_WEth\_10005]** dThe Wireless Ethernet Driver shall provide an API WEth\_Get BufWRxParams that can provide a list of buffer based reception parameters.c*[\(SRS\\_-](#page-12-1)*

<span id="page-14-8"></span>**[SWS\_WEth\_10038]** dThe API WEth\_GetBufWRxParams shall read properties of type WEth\_BufWRxParamIdType of the access layer properties of a received packet.c

<span id="page-14-4"></span>**[SWS\_WEth\_10037]** dThe Wireless Ethernet Driver shall provide an API WEth\_GetBuf WTxParams that can provide a list of buffer based transmission parameters.c*[\(SRS\\_-](#page-11-5)*

<span id="page-14-9"></span>**[SWS\_WEth\_10045]** dThe API WEth\_GetBufWTxParams shall read properties of type WEth\_BufWTxParamIdType of the access layer properties of a received packet.c

<span id="page-14-6"></span>**[SWS\_WEth\_10006]** dThe Wireless Ethernet Driver shall provide an API WEth\_Set BufWTxParams that sets a list of buffer based transmission parameters.c*[\(SRS\\_V2X\\_-](#page-12-1)*

<span id="page-14-10"></span>**[SWS\_WEth\_10052]** dThe API WEth\_SetBufWTxParams shall set properties of type WEth\_BufWTxParamIdType of the access layer properties for a packet to be sent.c

15 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

a successful reception from the Interrupt routine.c*[\(SRS\\_BSW\\_00333\)](#page-11-4)*

calling interfaces of the Wireless Ethernet Driver module.

<span id="page-14-1"></span>**7.1.4 Controller on-packet-base parameters**

<span id="page-14-0"></span>**7.1.3 General Requirements**

enabled).c*[\(SRS\\_BSW\\_00359\)](#page-11-3)*

for 802.11p meshed networks).

*[V2X\\_00391\)](#page-12-1)*

*[V2X\\_00245\)](#page-11-5)*

*[00391\)](#page-12-1)*

*[\(SRS\\_V2X\\_00391\)](#page-12-1)*

*[\(SRS\\_V2X\\_00391\)](#page-12-1)*

*[\(SRS\\_V2X\\_00391\)](#page-12-1)*

implementations.

*[\(SRS\\_V2X\\_00391\)](#page-12-1)*

<span id="page-15-0"></span>**7.1.5 Key/Value Parameter Mapping**

module.c*[\(SRS\\_V2X\\_00391\)](#page-12-1)*

table above for the type mapping.

c*[\(SRS\\_V2X\\_00391\)](#page-12-1)*

<span id="page-15-7"></span>**[SWS\_WEth\_10068]** d

above for the type mapping.

• DP0, used for TC = 0

c*[\(SRS\\_V2X\\_00391\)](#page-12-1)*

<span id="page-15-5"></span>**[SWS\_WEth\_10066]** d

<span id="page-15-3"></span>**[SWS\_WEth\_10064]** dFor unique reference to transmission and reception parameters of a sent or received WEth packet, unique enumeration IDs shall be used within this

<span id="page-15-4"></span>**[SWS\_WEth\_10065]** dFunctions using the type WEth\_BufWRxParamIdType shall use

Functions using the type WEth\_BufWRxParamIdType shall use the corresponding values of the

<span id="page-15-6"></span>**[SWS\_WEth\_10067]** dFunctions using the type WEth\_BufWTxParamIdType shall use

Functions using the WEth\_BufWTxParamIdType shall use the corresponding values of the table

<span id="page-15-8"></span>**[SWS\_WEth\_10069]** dThe following requirements are only valid for WEth Controllers

<span id="page-15-2"></span>**[SWS\_WEth\_20235]** dThe WEth module shall support at least the following DCC-

16 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

used within the [\[6,](#page-8-7) V2X Communication Stack].c*[\(SRS\\_V2X\\_00451\)](#page-12-0)*

a list of uint32 values for the list of corresponding values.c*[\(SRS\\_V2X\\_00391\)](#page-12-1)*

a list of uint32 values for the list of corresponding values.c*[\(SRS\\_V2X\\_00391\)](#page-12-1)*

ParamId ParamValue Type

ParamId ParamValue Type

WETH\_BUFWTXPID\_POWER uint8 WETH\_BUFWTXPID\_CHANNEL\_ID uint16 WETH\_BUFWTXPID\_QUEUE\_ID uint8 WETH\_BUFWTXPID\_TRANSACTION\_ID\_16 uint16 WETH\_BUFWTXPID\_ANTENNA\_ID uint8

<span id="page-15-1"></span>**7.1.6 V2X Specific Controller Requirements**

Profiles defined inside [\[7\]](#page-8-8): DP0, DP1, DP2 and DP3.

WETH\_BUFWRXPID\_RSSI uint8 WETH\_BUFWRXPID\_CHANNEL\_ID uint16 WETH\_BUFWRXPID\_FREQ uint16 WETH\_BUFWRXPID\_TRANSACTION\_ID\_32 uint32 WETH\_BUFWRXPID\_ANTENNA\_ID uint8

• DP1: used for TC = 1

• DP2: used for TC = 2

<span id="page-16-0"></span>**7.2 Error Classification**

the respective subsections below.

<span id="page-16-1"></span>**7.2.1 Development Errors**

<span id="page-16-3"></span>**[SWS\_WEth\_00016]** d

c*[\(SRS\\_BSW\\_00327\)](#page-11-10)*

report detected errors to the DET.

BSW modules.

c*[\(SRS\\_V2X\\_00010\)](#page-11-6)*

• DP3: used for other low priority messages with TC > 2

arrives in the DCC\_Access queues.c*[\(SRS\\_V2X\\_00242\)](#page-11-7)*

with an old pseudonym.c*[\(SRS\\_V2X\\_00176\)](#page-11-8)*

<span id="page-16-5"></span>**[SWS\_WEth\_20242]** dThe WEth module shall discard a message with the DCC-Profile ID DP2 in the DCC\_Access queues if a new message with the DCC-Profile ID DP2

<span id="page-16-4"></span>**[SWS\_WEth\_10073]** dThe Wireless Ethernet Driver shall flush the transmit queues during a pseudonym change (call of WEth\_SetPhysAddr), to avoid transmitting packets

Section "Error Handling" of the document "General Specification of Basic Software Modules" [\[3\]](#page-8-4) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-16-2"></span>**[SWS\_WEth\_00008]** dIn case development error detection is enabled for the Wireless Ethernet Driver module: The Wireless Ethernet Driver module WEth shall check API parameters for validity and report detected errors to the Det [\[8\]](#page-8-9).c*[\(SRS\\_BSW\\_00323\)](#page-11-9)*

In case development error detection is enabled for the Wireless Ethernet Driver module: The Wireless Ethernet Driver module shall check API parameters for validity and

*Type of error Related error code Error value* Invalid controller index WETH\_E\_INV\_CTRL\_ID 0x01 WEth module was not initialized WETH\_E\_UNINIT 0x02 Invalid pointer in parameter list WETH\_E\_PARAM\_POINTER 0x03

17 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

<span id="page-17-0"></span>**7.2.2 Runtime Errors**

<span id="page-17-1"></span>**7.2.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-17-2"></span>**7.2.4 Production Errors**

the module via Dem.h.

<span id="page-17-5"></span>**[SWS\_WEth\_00173]** d

Detection Criteria:

There are no production errors.

<span id="page-17-3"></span>**7.2.5 Extended Production Errors**

Error Name: WETH\_E\_ACCESS

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

The module does not report security events.

c*[\(SRS\\_BSW\\_00339\)](#page-11-11)*

<span id="page-17-4"></span>**7.3 Security Events**

Short Description: Wireless Ethernet Controller Access Failure.

Extended production errors are handled as events of the Diagnostic Event Manager. The event IDs are defined in the following tables, while the actual values are assigned externally by the configuration of the Diagnostic Event Manager, and are included in

Long Description: Monitors the access to the Wireless Ethernet Controller in the context of the

18 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

Fail When polling for state changes of the

Pass When polling for state changes of the

to DEM.

to DEM.

Wireless Ethernet Controller fails the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

Wireless Ethernet Controller succeeds the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED

WEth\_MainFunction..

WEth\_Types

«realize»

EthIf\_GetVersionInfo

EthIf\_MainFunctionRx

EthIf\_MainFunctionTx

EthIf\_CtrlModeIndication

EthIf\_RxIndication

EthIf\_TxConfirmation

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«optional»

Dem\_SetEventStatus

Det\_ReportError

«module» WEth

<span id="page-18-0"></span>**8 API specification**

WEth\_GetWEtherStats32

WEth\_ProvideTxBuffer

WEth\_GetWEtherStats64

WEth\_WriteTrcvRegs

WEth\_ReadTrcvRegs

WEth\_SetBufWTxParams

WEth\_Init

WEth\_SetControllerMode

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

WEth\_GetControllerMode

WEth\_GetPhysAddr

WEth\_Transmit

WEth\_TxConfirmation

WEth\_TriggerPriorityQueueTransmit

WEth\_Receive

WEth\_GetBufWRxParams

WEth\_MainFunction

WEth\_UpdatePhysAddrFilter

WEth\_GetBufWTxParams

WEth\_GetVersionInfo

«realize»

**Figure 8.1: Module dependencies of the WEth module**

19 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

«realize»

«realize»

«realize»

«realize»

WEth\_SetPhysAddr

<span id="page-19-0"></span>**8.1 Imported types**

**[SWS\_WEth\_00026]** d

Eth

c*()*

In this chapter all types included from the following modules are listed:

Rte\_Dem\_Type.h Dem\_EventStatusType Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_FilterActionType Eth\_GeneralTypes.h Eth\_FrameType Eth\_GeneralTypes.h Eth\_ModeType

Eth\_GeneralTypes.h Eth\_RxStatusType

Std\_Types.h Std\_VersionInfoType

20 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Module Header File Imported Type* ComStack\_Types ComStack\_Types.h BufReq\_ReturnType Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

«enumeration» WEth\_Types::WEth\_BufWRxParamIdType

 WETH\_BUFWRXPID\_TRANSACTION\_ID\_32 = 0x03 WETH\_BUFWRXPID\_ANTENNA\_ID = 0x04

> «structure» WEth\_Types:: WEth\_ConfigType

 WETH\_BUFWRXPID\_RSSI = 0x00 WETH\_BUFWRXPID\_CHANNEL\_ID = 0x01 WETH\_BUFWRXPID\_FREQ = 0x02

<span id="page-20-2"></span>**Figure 8.2: Shared typedefs of the WEth component**

21 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

<span id="page-20-0"></span>**8.2 Type definitions**

+ 0x0000004..0xFFFFFFF: uint32

 WETH\_BUFWTXPID\_POWER = 0x00 WETH\_BUFWTXPID\_CHANNEL\_ID = 0x01 WETH\_BUFWTXPID\_QUEUE\_ID = 0x02 WETH\_BUFWTXPID\_TRANSACTION\_ID\_16 = 0x03 WETH\_BUFWTXPID\_ANTENNA\_ID = 0x04

> «enumeration» WEthTrcv\_Types:: WEthTrcv\_GetChanRxParamIdType WETHTRCV\_GETCHRXPID\_CBR = 0x00 WETHTRCV\_GETCHRXPID\_CIT = 0x01

<span id="page-20-1"></span>**8.2.1 WEth\_ConfigType**

*Kind* Structure

*Available via* WEth.h

c*()*

*Name* WEth\_ConfigType

*Description* Implementation specific structure of the post build configuration

**[SWS\_WEth\_10011]** d

«enumeration» WEthTrcv\_Types::WEthTrcv\_SetChanRxParamIdType WETHTRCV\_SETCHRXPID\_BITRATE = 0x00 WETHTRCV\_SETCHRXPID\_BANDWIDTH = 0x01 WETHTRCV\_SETCHRXPID\_FREQ = 0x02 WETHTRCV\_SETCHRXPID\_CSPWRTRESH = 0x03 WETHTRCV\_SETCHRXPID\_RADIO\_MODE = 0x04 WETHTRCV\_SETCHRXPID\_ANTENNA = 0x05

«enumeration» WEth\_Types::WEth\_BufWTxParamIdType

«range»

«type» WEthTrcv\_Types::WEthTrcv\_BandwidthType + WETHTRCV\_BW\_10MHz: uint32 = 0x01 + WETHTRCV\_BW\_20MHz: uint32 = 0x02 + WETHTRCV\_BW\_40MHz: uint32 = 0x03 + WETHTRCV\_BW\_5MHz: uint32 = 0x00

uint32

AUTOSAR CP R22-11

uint16

«type» WEthTrcv\_Types:: WEthTrcv\_TxPwrLvlType

«range» + 0..399: uint16 + 400..65535: uint16

«enumeration» WEthTrcv\_Types::WEthTrcv\_SetChanTxParamIdType

 WETHTRCV\_SETCHTXPID\_BITRATE = 0x00 WETHTRCV\_SETCHTXPID\_BANDWIDTH = 0x01 WETHTRCV\_SETCHTXPID\_TXPOWER = 0x02 WETHTRCV\_SETCHTXPID\_DCC\_CBR = 0x03 WETHTRCV\_SETCHTXPID\_TXQSEL = 0x04 WETHTRCV\_SETCHTXPID\_TXQCFG\_AIFSN = 0x05 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMIN = 0x06 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMAX = 0x07 WETHTRCV\_SETCHTXPID\_TXQCFG\_TXOP = 0x08 WETHTRCV\_SETCHTXPID\_RADIO\_MODE = 0x09 WETHTRCV\_SETCHTXPID\_ANTENNA = 0x0A WETHTRCV\_SETCHTXPID\_PACKET\_INTERVAL = 0x0C WETHTRCV\_SETCHTXPID\_DCC\_STATE = 0x0D

<span id="page-21-4"></span>0x01 Parameter Id for Channel Id. Channel Id

0x02 Frequency on the channel with that the packet has been received

0x03 Unique id of a frame that has been received

Annex E.

0x04 Index of the used antenna

<span id="page-21-5"></span>0x00 Parameter Id for transmit power

Annex E.

0x04 Index of the used antenna

0x01 Parameter Id for Channel Id. Channel Id

0x02 Queue index for ECDA / DCC queues

0x03 Unique id of a frame to be transmitted

values are specified within IEEE 802.11-2012

values are specified within IEEE 802.11-2012

WETH\_BUFWRXPID\_RSSI 0x00 Parameter Id for RSSI value

<span id="page-21-0"></span>**8.2.2 WEth\_BufWRxParamIdType**

*Name* WEth\_BufWRxParamIdType

FREQ

*Available via* WEth\_GeneralTypes.h

<span id="page-21-1"></span>**8.2.3 WEth\_BufWTxParamIdType**

*Name* WEth\_BufWTxParamIdType

POWER

QUEUE\_ID

*Available via* WEth\_GeneralTypes.h

<span id="page-21-2"></span>**8.3 Function definitions**

c*[\(SRS\\_V2X\\_00245\)](#page-11-5)*

<span id="page-21-3"></span>**[SWS\_WEth\_10013]** d

*Kind* Enumeration

WETH\_BUFWRXPID\_ CHANNEL\_ID

WETH\_BUFWRXPID\_

WETH\_BUFWRXPID\_ TRANSACTION\_ID\_32

WETH\_BUFWRXPID\_ ANTENNA\_ID

WETH\_BUFWTXPID\_

WETH\_BUFWTXPID\_ CHANNEL\_ID

WETH\_BUFWTXPID\_

WETH\_BUFWTXPID\_ TRANSACTION\_ID\_16

WETH\_BUFWTXPID\_ ANTENNA\_ID

*Description* Wireless radio parameters for a packet that has to be transmitted.

This is a list of functions provided for upper layer modules.

22 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Description* Wireless radio parameters for a packet that has been received.

**[SWS\_WEth\_10012]** d

*Range*

c*()*

*Range*

*Kind* Enumeration

<span id="page-22-0"></span>**8.3.1 WEth\_Init**

**[SWS\_WEth\_00027]** d

*Service Name* WEth\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* WEth.h

for subsequent API calls.c*()*

• Disable all controller

frame filter, ...)

trollers in the current WEthConfigSet:

c*()*

c*()*

ACCESS.c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void WEth\_Init (

)

*Description* Initializes the Wireless Ethernet Driver

• Clear pending Wireless Ethernet interrupts

• delete all pending transmit and receive requests

sources that are used by the Wireless Ethernet controller.c*()*

WETH\_STATE\_UNINIT to WETH\_STATE\_INIT.c*()*

[const WEth\\_ConfigType\\*](#page-20-2) CfgPtr

*Parameters (in)* CfgPtr Points to the implementation specific structure

**[SWS\_WEth\_00028]** dThe function shall store the access to the configuration structure

**[SWS\_WEth\_00034]** dThe function shall for all configured Wireless Ethernet con-

• Configure all controller configuration parameters (e.g. interrupts, frame length,

**[SWS\_WEth\_00029]** dThe function shall change the state of the component from

**[SWS\_WEth\_00039]** dThe function shall check the access to the Wirless Ethernet controller. If the check fails, the function shall raise the production error WETH\_E\_

**[SWS\_WEth\_10002]** dThe function WEth\_Init shall initialize all on-chip hardware re-

23 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

**[SWS\_WEth\_00031]** dCaveat: The API has to be called during initialization.c*()*

• Configure all transmit / receive resources (e.g. buffer initialization)

CtrlId Index of the controller within the context of the Wireless Ethernet

E\_NOT\_OK: controller mode could not be changed

CtrlMode ETH\_MODE\_DOWN: disable the controller ETH\_MODE\_ ACTIVE: enable the controller

∗ Reset all transmit and receive buffers (i.e. ignore all pending transmis-

Driver

• Put the controller in the specified mode given in the parameter 'CtrlMode'

**[SWS\_WEth\_00043]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00044]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00168]** dThe function shall check the access to the Wireless Ethernet controller. If the check fails, the function shall raise the production error WETH\_E\_

24 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

**–** Upon mode ETH\_MODE\_DOWN the driver shall:

∗ Disable the Wireless Ethernet controller

∗ Enable all transmit and receive buffers

∗ Enable the Wireless Ethernet controller

sion and reception requests)

**–** Upon mode ETH\_MODE\_ACTIVE:

shall raise the development error WETH\_E\_UNINIT.c*()*

the development error WETH\_E\_INV\_CTRL\_IDX.c*()*

ACCESS and return E\_NOT\_OK.c*()*

<span id="page-23-0"></span>**8.3.2 WEth\_SetControllerMode**

*Service Name* WEth\_SetControllerMode

)

*Syntax* Std\_ReturnType WEth\_SetControllerMode ( uint8 CtrlId,

*Return value* Std\_ReturnType E\_OK: success

*Description* Enables / disables the indexed controller

**[SWS\_WEth\_00042]** dThe function shall:

Eth\_ModeType CtrlMode

**[SWS\_WEth\_00041]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEth.h

*Parameters (in)*

c*()*

c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

**[SWS\_WEth\_00045]** dCaveat: The function requires previous controller initialization

*Parameters (in)* CtrlId Index of the controller within the context of the Wireless Ethernet Driver

*Parameters (out)* CtrlModePtr ETH\_MODE\_DOWN: the controller is disabled ETH\_MODE\_

**[SWS\_WEth\_00047]** dThe function shall read the current controller mode.c*()*

**[SWS\_WEth\_00048]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00049]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00050]** dIf development error detection is enabled: the function shall check the parameter CtrlModePtr for being valid. If the check fails, the function shall

**[SWS\_WEth\_00051]** dCaveat: The function requires previous controller initialization

25 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

ACTIVE: the controller is enabled

E\_NOT\_OK: controller mode could not be obtained

(WEth\_Init).c*()*

<span id="page-24-0"></span>**8.3.3 WEth\_GetControllerMode**

*Service Name* WEth\_GetControllerMode

)

*Syntax* Std\_ReturnType WEth\_GetControllerMode ( uint8 CtrlId,

*Return value* Std\_ReturnType E\_OK: success

shall raise the development error WETH\_E\_UNINIT.c*()*

the development error WETH\_E\_INV\_CTRL\_IDX.c*()*

raise the development error WETH\_E\_PARAM\_POINTER.c*()*

*Description* Obtains the state of the indexed controller

Eth\_ModeType\* CtrlModePtr

**[SWS\_WEth\_00046]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* WEth.h

c*()*

(WEth\_Init).c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-25-0"></span>**8.3.4 WEth\_GetPhysAddr**

*Service Name* WEth\_GetPhysAddr

*Syntax* void WEth\_GetPhysAddr (

)

*Return value* void None

shall raise the development error WETH\_E\_UNINIT.c*()*

the development error WETH\_E\_INV\_CTRL\_IDX.c*()*

raise the development error WETH\_E\_PARAM\_POINTER.c*()*

uint8 CtrlId, uint8\* PhysAddrPtr

*Parameters (in)* CtrlId Index of the controller within the context of the Wireless Ethernet Driver

*Parameters (out)* PhysAddrPtr Physical source address (MAC address) in network byte order.

**[SWS\_WEth\_00053]** dThe function shall read the source address used by the indexed

**[SWS\_WEth\_00054]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00055]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00056]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function shall

**[SWS\_WEth\_00057]** dCaveat: The function requires previous controller initialization

5

26 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Description* Obtains the physical source address used by the indexed controller

**[SWS\_WEth\_00052]** d

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* WEth.h

c*()*

controller.c*()*

(WEth\_Init).c*()*

<span id="page-25-1"></span>**8.3.5 WEth\_SetPhysAddr**

*Service Name* WEth\_SetPhysAddr

*Syntax* void WEth\_SetPhysAddr (

)

uint8 CtrlId,

const uint8\* PhysAddrPtr

**[SWS\_WEth\_00151]** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

Driver

**[SWS\_WEth\_00139]** dThe function shall update the source address used by the in-

**[SWS\_WEth\_00140]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00141]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00142]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function shall

**[SWS\_WEth\_00143]** dCaveat: The function requires previous controller initialization

CtrlId Index of the controller within the context of the Wireless Ethernet

PhysAddrPtr Pointer to memory containing the physical source address (MAC address) in network byte order.

*Reentrancy* Non Reentrant for the same CtrlId, reentrant for different

*Description* Sets the physical source address used by the indexed controller

shall raise the development error WETH\_E\_UNINIT.c*()*

the development error WETH\_E\_INV\_CTRL\_IDX.c*()*

<span id="page-26-0"></span>**8.3.6 WEth\_UpdatePhysAddrFilter**

*Service Name* WEth\_UpdatePhysAddrFilter

)

raise the development error WETH\_E\_PARAM\_POINTER.c*()*

*Syntax* Std\_ReturnType WEth\_UpdatePhysAddrFilter ( uint8 CtrlId,

*Reentrancy* Non Reentrant for the same CtrlId, reentrant for different

const uint8\* PhysAddrPtr, const uint8\* PhysMaskPtr, Eth\_FilterActionType Action

*Parameters (in)* CtrlId Index of the context within the Wireless Ethernet Driver

5

27 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* WEth.h

dexed controller.c*()*

(WEth\_Init).c*()*

**[SWS\_WEth\_00152]** d

*Service ID [hex]* 0x12

*Sync/Async* Synchronous

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

(MAC address) in network byte order. This is the multicast destination address of the layer 2 Ethernet packet.

4

order.

filter.

*Description* Update the physical source address to/from the indexed context filter. If the Wireless Ethernet Controller is not capable to do the filtering, the software has to do this.

**[SWS\_WEth\_00150]** dThe function shall update the physical address receive filter of

**[SWS\_WEth\_00245]** dThe Wireless Ethernet driver module will receive a frame when the destination Address match the PhyAddrPtr passed here. (e.g matching can be

Note: Underlying HW mechanism can be used if available. Otherwise the Ethernet

**[SWS\_WEth\_00246]** dIf the matching is positive, the upper layer shall be notified by

**[SWS\_WEth\_00164]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00165]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00166]** dIf development error detection is enabled the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function shall

**[SWS\_WEth\_00167]** dCaveat: The function requires previous controller initialization

**[SWS\_WEth\_00144]** dIf the physical source address (MAC address) is set to

**[SWS\_WEth\_00146]** dIf this API is used and the hardware does not support filtering,

28 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Return value* Std\_ReturnType E\_OK: filter was successfully changed

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEth.h

the indexed controller.c*()*

driver needs to do this by software.

calling RxIndication() callback.

(Eth\_Init).c*()*

done via hash table or simple pattern matching)c*()*

If the matching is negative, the frame shall be discarded.c*()*

shall raise the development error WETH\_E\_UNINIT.c*()*

the development error WETH\_E\_INV\_CTRL\_IDX.c*()*

raise the development error WETH\_E\_PARAM\_POINTER.c*()*

FF:FF:FF: FF:FF:FF, this shall completely open the filter.c*()*

promiscuous mode shall be enabled during initialization.c*()*

c*()*

PhysAddrPtr Pointer to memory containing the physical destination address

PhysMaskPtr Pointer to memory containing the mask value in network byte

Action Add or remove the address from the Wireless Ethernet controllers

E\_NOT\_OK: filter could not be changed

**[SWS\_WEth\_00147]** dIf the physical source address (MAC address) is set to 00:00:00: 00:00:00, this shall reduce the filter to the controllers unique unicast MAC address and

end promiscuous mode if it was turned on.c*()*

<span id="page-28-0"></span>**8.3.7 WEth\_ProvideTxBuffer**

*Service Name* WEth\_ProvideTxBuffer

)

*Syntax* BufReq\_ReturnType WEth\_ProvideTxBuffer ( uint8 CtrlId, uint8 Priority,

> uint8\*\* BufPtr, uint16\* LenBytePtr

*Return value* BufReq\_ReturnType BUFREQ\_OK: success

*Description* Provides access to a transmit buffer of the specified controller

Eth\_BufIdxType\* BufIdPtr,

*Parameters (in)* CtrlId Index of the context within the Wireless Ethernet Driver

*Parameters (inout)* LenBytePtr In: desired length in bytes, out: granted length in bytes

BufPtr Pointer to the granted buffer

queues

requests

**[SWS\_WEth\_00078]** dThe function shall provide a transmit buffer resource. The Wireless Ethernet Driver shall lock the buffer until it receives a subsequent call of WEth\_

**[SWS\_WEth\_00137]** dAll locked transmit buffers shall be released if the controller is

**[SWS\_WEth\_00079]** dIf a buffer requested with WEth\_ProvideTxBuffer that is larger than the available buffer length, the buffer shall not be locked but return the available

**[SWS\_WEth\_00080]** dIf all available buffers are in use the component shall return

**[SWS\_WEth\_00081]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

29 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

Transmit service with the buffer index returned in the BufIdxPtr parameter.c*()*

Priority Priority value used for selection of different wireless transmit

BufIdPtr Index to the granted buffer resource. To be used for subsequent

BUFREQ\_E\_NOT\_OK: default error detected BUFREQ\_E\_BUSY: all buffers in use BUFREQ\_E\_OVFL: requested buffer too large

**[SWS\_WEth\_00077]** d

*Service ID [hex]* 0x09

*Available via* WEth.h

disabled via WEth\_SetControllerMode.c*()*

shall raise the development error WETH\_E\_UNINIT.c*()*

length and BUFREQ\_E\_OVFL.c*()*

BUFREQ\_E\_BUSY.c*()*

*Parameters (out)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**[SWS\_WEth\_00082]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00083]** dIf development error detection is enabled: the function shall check the parameter BufIdxPtr for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00084]** dIf development error detection is enabled: the function shall check the parameter BufPtr for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00085]** dIf development error detection is enabled: the function shall check the parameter LenBytePtr for being valid. If the check fails, the function shall

**[SWS\_WEth\_00086]** dCaveat: The function requires previous controller initialization

CtrlId Index of the context within the Wireless Ethernet Driver

LenByte Data length in byte (802.11 Header + Body, not including FCS)

PhysAddrPtr Physical target address (MAC address) in network byte order

E\_NOT\_OK: transmission failed

the development error WETH\_E\_INV\_CTRL\_IDX.c*()*

the development error WETH\_E\_PARAM\_POINTER.c*()*

the development error WETH\_E\_PARAM\_POINTER.c*()*

(WEth\_Init).c*()*

<span id="page-29-0"></span>**8.3.8 WEth\_Transmit**

**[SWS\_WEth\_00087]** d

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEth.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* WEth\_Transmit

*Syntax* Std\_ReturnType WEth\_Transmit (

*Return value* Std\_ReturnType E\_OK: success

*Description* Triggers transmission of a previously filled transmit buffer

)

uint8 CtrlId,

uint16 LenByte,

Eth\_BufIdxType BufId, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

BufId Index of the buffer resource FrameType Ethernet frame type

TxConfirmation Activates transmission confirmation

30 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

raise the development error WETH\_E\_PARAM\_POINTER.c*()*

**[SWS\_WEth\_00088]** dThe function shall build the Ethernet header with the given physical target address (MAC address) and trigger the transmission of a previously filled

After transmission, the driver needs to release the allocated buffer. It is up to the implementation when the actual buffer release shall occur, e.g. within the context of the WEth\_TxConfirmation, the WEth\_MainFunction, or during the next WEth\_Provide

**[SWS\_WEth\_00138]** dAll pending transmit buffers shall be released if the controller is

**[SWS\_WEth\_00090]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00091]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00092]** dIf development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00093]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function shall

**[SWS\_WEth\_00129]** dIf development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails,

**[SWS\_WEth\_00094]** dCaveat: The function requires previous buffer request (WEth\_

*Parameters (in)* CtrlId Index of the controller within the context of the Wireless Ethernet Driver 5

31 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

transmit buffer.c*()*

ProvideTxBuffer).c*()*

**[SWS\_WEth\_00100]** d

*Service ID [hex]* 0x02

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-30-0"></span>**8.3.9 WEth\_TxConfirmation**

*Service Name* WEth\_TxConfirmation

*Syntax* void WEth\_TxConfirmation (

)

uint8 CtrlId

disabled via WEth\_SetControllerMode.c*()*

shall raise the development error WETH\_E\_UNINIT.c*()*

the development error WETH\_E\_INV\_CTRL\_IDX.c*()*

the development error WETH\_E\_INV\_PARAM.c*()*

raise the development error WETH\_E\_PARAM\_POINTER.c*()*

the function shall raise the development error WETH\_E\_INV\_MODE.c*()*

TxBuffer.

4

**[SWS\_WEth\_00101]** dThe function shall check all filled transmit buffers for successful transmission. The function issues transmit confirmation for each transmitted frame using the callback function WEthIf\_TxConfirmation if requested by the previous call of

**[SWS\_WEth\_00102]** dIf transmission confirmation was enabled by a previous call to

**[SWS\_WEth\_00103]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00104]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00134]** dIf development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails,

**[SWS\_WEth\_00105]** dCaveat: The function requires previous initialization (WEth\_

**[SWS\_WEth\_10063]** dThe module must ensure that within the interrupt/polling context of this function call, transmission parameters of the wireless channel for the current

5

32 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

WEth\_Transmit function the function shall release the buffer resource.c*()*

the function shall raise the development error WETH\_E\_INV\_MODE.c*()*

buffer could be retrieved by the function WEth\_GetBufWTxParams.c*()*

Eth\_RxStatusType\* RxStatusPtr

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* WEth.h

WEth\_Transmit service.c*()*

c*()*

Init).c*()*

<span id="page-31-0"></span>**8.3.10 WEth\_Receive**

**[SWS\_WEth\_00095]** d

*Service ID [hex]* 0x05

*Service Name* WEth\_Receive

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void WEth\_Receive (

)

uint8 CtrlId,

*Description* Triggers frame transmission confirmation

shall raise the development error WETH\_E\_UNINIT.c*()*

the development error WETH\_E\_INV\_CTRL\_IDX.c*()*

more frames are available or frames got lost.

4

*Parameters (out)* RxStatusPtr Indicates whether a frame has been received and if so, whether

**[SWS\_WEth\_00096]** dThe function shall read the next frame from the receive buffers. The function passes the received frame to the Ethernet interface using the callback function WEthIf\_RxIndication and indicates if there are more frames in the receive

**[SWS\_WEth\_00097]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00098]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00132]** dIf development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails,

**[SWS\_WEth\_00153]** dWhen calling the callback function WEthIf\_RxIndication broad-

**[SWS\_WEth\_00099]** dCaveat: The function requires previous controller initialization

**[SWS\_WEth\_10061]** dThe module must ensure that within the interrupt/polling context of this function call, reception parameters of the wireless channel for the current buffer

5

33 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

the function shall raise the development error WETH\_E\_INV\_MODE.c*()*

cast frames shall be indicated to the Ethernet Interface (see [\[9\]](#page-8-10)).c*()*

could be retrieved by the function WEth\_GetBufWRxParams.c*()*

*Syntax* Std\_ReturnType WEth\_GetWEtherStats32 ( uint8 CtrlId, uint32\* WEtherStats

*Parameters (in)* CtrlId Index of the context within the Wireless Ethernet Driver

*Parameters (inout)* None

*Available via* WEth.h

c*()*

buffers.c*()*

(WEth\_Init).c*()*

<span id="page-32-0"></span>**8.3.11 WEth\_GetWEtherStats32**

*Service Name* WEth\_GetWEtherStats32

)

**[SWS\_WEth\_10070]** d

*Service ID [hex]* 0x15

*Return value* void – *Description* Triggers frame reception.

shall raise the development error WETH\_E\_UNINIT.c*()*

the development error WETH\_E\_INV\_CTRL\_IDX.c*()*

E\_NOT\_OK: drop counter could not be obtained

shall denote an invalid value, e.g. if this counter is not available: 1. dot11STAStatistics TransmittedFragmentCount 2. dot11STAStatisticsGroupTransmittedFrameCount 3.

dot11STAStatisticsFailedCount 4. dot11STAStatisticsRetryCount 5. dot11STAStatisticsMultiple RetryCount 6. dot11STAStatisticsFrameDuplicateCount 7. dot11STAStatisticsRTSSuccess Count 8. dot11STAStatisticsRTSFailureCount 9. dot11STAStatisticsACKFailureCount 10. dot11STAStatisticsQosTransmittedFragmentCount 11. dot11STAStatisticsQosFailedCount 12. dot11STAStatisticsQosRetryCount 13. dot11STAStatisticsQosMultipleRetryCount 14.

dot11STAStatisticsQosFrameDuplicateCount 15. dot11STAStatisticsQosRTSSuccessCount 16. dot11STAStatisticsQosRTSFailureCount 17. dot11STAStatisticsQosACKFailureCount 18. dot11STAStatisticsQosReceivedFragmentCount 19. dot11STAStatisticsQosTransmittedFrame Count 20. dot11STAStatisticsQosDiscardedFrameCount 21. dot11STAStatisticsQosMPDUs ReceivedCount 22. dot11STAStatisticsQosRetriesReceivedCount 23. dot11STAStatistics ReceivedFragmentCount 24. dot11STAStatisticsGroupReceivedFrameCount 25. dot11STAStatisticsFCSErrorCount 26. dot11STAStatisticsTransmittedFrameCount 27. dot11STAStatisticsRSNAStatsCMACICVErrors 28. dot11STAStatisticsRSNAStats CMACReplays 29. dot11STAStatisticsRSNAStatsRobustMgmtCCMPReplays 30.

dot11STAStatisticsRSNAStatsTKIPICVErrors 31. dot11STAStatisticsRSNAStatsTKIPReplays 32. dot11STAStatisticsRSNAStatsCCMPDecryptErrors 33. dot11STAStatisticsRSNAStats CCMPReplays 34. dot11STAStatisticsTransmittedAMSDUCount 35. dot11STAStatisticsFailed AMSDUCount 36. dot11STAStatisticsRetryAMSDUCount 37. dot11STAStatisticsMultipleRetry AMSDUCount 38. dot11STAStatisticsAMSDUAckFailureCount 39. dot11STAStatisticsReceived AMSDUCount 40. dot11STAStatisticsTransmittedAMPDUCount 41. dot11STAStatistics TransmittedMPDUsInAMPDUCount 42. dot11STAStatisticsAMPDUReceivedCount 43. dot11STAStatisticsMPDUInReceivedAMPDUCount 44. dot11STAStatisticsAMPDUDelimiter CRCErrorCount 45. dot11STAStatisticsImplicitBARFailureCount 46. dot11STAStatisticsExplicit BARFailureCount 47. dot11STAStatisticsChannelWidthSwitchCount 48. dot11STAStatistics TwentyMHzFrameTransmittedCount 49. dot11STAStatisticsFortyMHzFrameTransmittedCount 50. dot11STAStatisticsTwentyMHzFrameReceivedCount 51. dot11STAStatisticsFortyMHz FrameReceivedCount 52. dot11STAStatisticsPSMPUTTGrantDuration 53. dot11STAStatistics

PSMPUTTUsedDuration 54. dot11STAStatisticsGrantedRDGUsedCount 55.

STBCCTSSuccessCount 63. dot11STAStatisticsSTBCCTSFailureCount 64.

c*()* Note: Only Counter32 values from the list Dot11STAStatisticsReportEntry in

**[SWS\_WEth\_00234]** dThe function shall read a list of values from the indexed con-

**[SWS\_WEth\_00235]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00236]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

34 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

dot11STAStatisticsGrantedRDGUnusedCount 56. dot11STAStatisticsTransmittedFramesIn GrantedRDGCount 57. dot11STAStatisticsDualCTSSuccessCount 58. dot11STAStatisticsDual CTSFailureCount 59. dot11STAStatisticsRTSLSIGSuccessCount 60. dot11STAStatistics RTSLSIGFailureCount 61. dot11STAStatisticsBeamformingFrameCount 62. dot11STAStatistics

dot11STAStatisticsnonSTBCCTSSuccessCount 65. dot11STAStatisticsnonSTBCCTSFailure

4

*Parameters (in)* CtrlId Index of the context within the Wireless Ethernet driver

*Description* Returns the following list according to IEEE 802.11-2012, where the maximal possible value

*Parameters (out)* WEtherStats List of values according to IEEE 802.11-2012

*Return value* Std\_ReturnType E\_OK: success

Count

shall raise the development error WETH\_E\_UNINIT.c*()*

the development error WETH\_E\_INV\_CTRL\_IDX.c*()*

*Available via* WEth.h

troller according to [\[10\]](#page-8-11).c*()*

802.11-2012 (C.3) are supported.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

**[SWS\_WEth\_00237]** dIf development error detection is enabled: the function shall check the parameter RxStats for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00238]** dThe function WEth\_GetWEthertStats32 shall be pre compile time configurable On/Off by the configuration parameter: WEthGetWEtherStatsApi.c

*Parameters (in)* CtrlId Index of the context within the Wireless Ethernet driver

*Description* Returns the following list according to IEEE 802.11-2012, where the maximal possible value

c*()* Note: Only Counter64 values from the list Dot11STAStatisticsReportEntry in

**[SWS\_WEth\_10026]** dThe function shall read a list of values from the indexed con-

**[SWS\_WEth\_10235]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_10236]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_10237]** dIf development error detection is enabled: the function shall check the parameter RxStats for being valid. If the check fails, the function shall raise

35 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

E\_NOT\_OK: drop counter could not be obtained

shall denote an invalid value, e.g. if this counter is not available: 1. dot11STAStatistics TransmittedOctetsInAMSDUCount 2. dot11STAStatisticsReceivedOctetsInAMSDUCount 3. dot11STAStatisticsTransmittedOctetsInAMPDUCount 4. dot11STAStatisticsReceivedOctetsIn

AMPDUCount 5. dot11STAStatisticsTransmittedOctetsInGrantedRDGCount

*Parameters (out)* WEtherStats List of values according to IEEE 802.11-2012

the development error WETH\_E\_PARAM\_POINTER.c*()*

*Syntax* Std\_ReturnType WEth\_GetWEtherStats64 ( uint8 CtrlId, uint64\* WEtherStats

*Return value* Std\_ReturnType E\_OK: success

shall raise the development error WETH\_E\_UNINIT.c*()*

the development error WETH\_E\_INV\_CTRL\_IDX.c*()*

the development error WETH\_E\_PARAM\_POINTER.c*()*

<span id="page-34-0"></span>**8.3.12 WEth\_GetWEtherStats64**

*Service Name* WEth\_GetWEtherStats64

)

**[SWS\_WEth\_10024]** d

*Service ID [hex]* 0xe0

*Parameters (inout)* None

*Available via* WEth.h

troller according to [\[10\]](#page-8-11).c*()*

802.11-2012 (C.3) are supported.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*()*

**[SWS\_WEth\_10027]** dThe function WEth\_GetWEthertStats64 shall be pre compile time configurable On/Off by the configuration parameter: WEthGetWEtherStatsApi.c

CtrlId Index of the controller within the context of the Ethernet Driver

E\_NOT\_OK: Service denied

TrcvId Index of the transceiver on the destined bus RadioId Index of the Transceiver's Radio Module RegIds List of Index of the transceiver registers RegVals Value to be written into the indexed register

NumRegs Number of Registers/Values

**[SWS\_WEth\_00059]** dThe function shall write the specified parameters in the transceivers registers for the indexed radio through a controller specific bus interface

**[SWS\_WEth\_00060]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00061]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00063]** dCaveat: The function requires previous controller initialization

36 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Description* Configures a transceivers registers or triggers a function offered by the receiver

*()*

<span id="page-35-0"></span>**8.3.13 WEth\_WriteTrcvRegs**

*Service Name* WEth\_WriteTrcvRegs

)

*Syntax* Std\_ReturnType WEth\_WriteTrcvRegs ( uint8 CtrlId, uint8 TrcvId, uint8 RadioId, const uint32\* RegIds, const uint32\* RegVals,

uint8 NumRegs

*Return value* Std\_ReturnType E\_OK: Service accepted

shall raise the development error WETH\_E\_UNINIT.c*()*

the development error WETH\_E\_INV\_CTRL\_IDX.c*()*

**[SWS\_WEth\_10028]** d

*Service ID [hex]* 0x30

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEth.h

of the indexed controller.c*()*

(WEth\_Init).c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**[SWS\_WEth\_10030]** dIf development error detection is enabled: the function shall check the parameter RegIds for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_10031]** dIf development error detection is enabled: the function shall check the parameter RegVals for being valid. If the check fails, the function shall raise

CtrlId Index of the controller within the context of the Ethernet Driver

E\_NOT\_OK: Service denied

TrcvId Index of the transceiver on the destined bus RadioId Index of the Transceiver's Radio Module RegIds Array of Index of the transceiver registers

NumRegs Number of Registers/Values

**[SWS\_WEth\_00065]** dThe function shall read the specified transceiver register

**[SWS\_WEth\_00066]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00067]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

37 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Parameters (out)* RegValsPtr Value to be written into the indexed register

*Return value* Std\_ReturnType E\_OK: Service accepted

shall raise the development error WETH\_E\_UNINIT.c*()*

the development error WETH\_E\_INV\_CTRL\_IDX.c*()*

the development error WETH\_E\_PARAM\_POINTER.c*()*

the development error WETH\_E\_PARAM\_POINTER.c*()*

*Syntax* Std\_ReturnType WEth\_ReadTrcvRegs ( uint8 CtrlId, uint8 TrcvId, uint8 RadioId, const uint32\* RegIds, uint32\* RegValsPtr, uint8 NumRegs

<span id="page-36-0"></span>**8.3.14 WEth\_ReadTrcvRegs**

*Service Name* WEth\_ReadTrcvRegs

)

*Description* Reads a transceiver register

through the MII of the indexed controller.c*()*

**[SWS\_WEth\_10032]** d

*Service ID [hex]* 0x31

*Parameters (inout)* None

*Available via* WEth.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**[SWS\_WEth\_00068]** dIf development error detection is enabled: the function shall check the parameter RegValPtr for being valid. If the check fails, the function shall

**[SWS\_WEth\_00070]** dCaveat: The function requires previous controller initialization

**[SWS\_WEth\_10034]** dIf development error detection is enabled: the function shall check the parameter RegIds for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_10035]** dIf development error detection is enabled: the function shall check the parameter RegVals for being valid. If the check fails, the function shall raise

[const WEth\\_BufWRxParamIdType\\*](#page-21-4) RxParamIds,

CtrlId Index of the Ethernet controller

*Description* Read out values related to the receive direction for a received packet. For example, this could

<span id="page-37-1"></span>**[SWS\_WEth\_10039]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_10040]** dIf development error detection is enabled: the function shall check the parameter CtrlId for being valid. If the check fails, the function shall raise the

38 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

shall raise the development error WETH\_E\_UNINIT.c*[\(SRS\\_BSW\\_00487\)](#page-11-12)*

RxParamIds IDs of the Parameter that are requested

NumParams Number of Parameters that are requested

E\_NOT\_OK: failed reading parameters

be RSSI or Channel belonging to one single packet.This API is valid only within the context of

raise the development error WETH\_E\_PARAM\_POINTER.c*()*

the development error WETH\_E\_PARAM\_POINTER.c*()*

the development error WETH\_E\_PARAM\_POINTER.c*()*

*Syntax* Std\_ReturnType WEth\_GetBufWRxParams ( uint8 CtrlId,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the Parameters requested

*Return value* Std\_ReturnType E\_OK: success

WEth\_Receive

development error WETH\_E\_INV\_CTRL\_ID.c*()*

<span id="page-37-0"></span>**8.3.15 WEth\_GetBufWRxParams**

*Service Name* WEth\_GetBufWRxParams

)

**[SWS\_WEth\_10062]** d

*Service ID [hex]* 0x34

*Parameters (inout)* None

*Available via* WEth.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

(WEth\_Init).c*()*

**[SWS\_WEth\_10041]** dIf development error detection is enabled: the function shall check the parameter RxParamIds for being valid. If the check fails, the function shall

**[SWS\_WEth\_10042]** dIf development error detection is enabled: the function shall check the parameter ParamValues for being valid. If the check fails, the function shall

[const WEth\\_BufWTxParamIdType\\*](#page-21-5) TxParamIds,

CtrlId Index of the Ethernet controller

*Description* Read out values related to the transmit direction for a transmitted packet. For example, this

<span id="page-38-1"></span>**[SWS\_WEth\_10046]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_10047]** dIf development error detection is enabled: the function shall check the parameter CtrlId for being valid. If the check fails, the function shall raise the

**[SWS\_WEth\_10048]** dIf development error detection is enabled: the function shall check the parameter TxParamIds for being valid. If the check fails, the function shall

**[SWS\_WEth\_10049]** dIf development error detection is enabled: the function shall check the parameter ParamValues for being valid. If the check fails, the function shall

39 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

shall raise the development error WETH\_E\_UNINIT.c*[\(SRS\\_BSW\\_00487\)](#page-11-12)*

TxParamIds IDs of the Parameter that are requested

NumParams Number of Parameters that are requested

E\_NOT\_OK: failed reading parameters

could be transaction ID belonging to one single packet.This API is valid only within the context

raise the development error WETH\_E\_PARAM\_POINTER.c*()*

raise the development error WETH\_E\_PARAM\_POINTER.c*()*

*Syntax* Std\_ReturnType WEth\_GetBufWTxParams ( uint8 CtrlId,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the Parameters requested

*Return value* Std\_ReturnType E\_OK: success

development error WETH\_E\_INV\_CTRL\_ID.c*()*

of WEth\_TxConfirmation.

raise the development error WETH\_E\_PARAM\_POINTER.c*()*

raise the development error WETH\_E\_PARAM\_POINTER.c*()*

<span id="page-38-0"></span>**8.3.16 WEth\_GetBufWTxParams**

*Service Name* WEth\_GetBufWTxParams

)

**[SWS\_WEth\_10044]** d

*Service ID [hex]* 0x35

*Parameters (inout)* None

*Available via* WEth.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-39-0"></span>**8.3.17 WEth\_SetBufWTxParams**

*Service Name* WEth\_SetBufWTxParams

)

*Syntax* Std\_ReturnType WEth\_SetBufWTxParams ( uint8 CtrlId,

uint8 NumParams

*Return value* Std\_ReturnType E\_OK: success

development error WETH\_E\_INV\_CTRL\_ID.c*()*

development error WETH\_E\_INV\_PARAM.c*()*

Eth\_BufIdxType BufId,

const uint32\* ParamValues,

[const WEth\\_BufWTxParamIdType\\*](#page-21-5) TxParamIds,

CtrlId Index of the Ethernet controller BufId Index of the buffer resource

*Description* Set values related to the transmit direction for a specific buffer (packet to be sent). For example,

**[SWS\_WEth\_10053]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_10054]** dIf development error detection is enabled: the function shall check the parameter CtrlId for being valid. If the check fails, the function shall raise the

**[SWS\_WEth\_10055]** dIf development error detection is enabled: the function shall check the parameter BufId for being valid. If the check fails, the function shall raise the

**[SWS\_WEth\_10056]** dIf development error detection is enabled: the function shall check the parameter TxParamIds for being valid. If the check fails, the function shall

**[SWS\_WEth\_10057]** dIf development error detection is enabled: the function shall check the parameter ParamValues for being valid. If the check fails, the function shall

40 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

shall raise the development error WETH \_E\_NOT\_INITIALIZED.c*()*

raise the development error WETH\_E\_PARAM\_POINTER.c*()*

raise the development error WETH\_E\_PARAM\_POINTER.c*()*

TxParamIds IDs of the Parameter that are provided to the transmit radio ParamValues Values of the Parameters that are provided to the transmit radio

NumParams Number of Parameters that are provided to the transmit radio

E\_NOT\_OK: failed setting parameter

this can be the desired transmit power or the channel belonging to one single packet.

<span id="page-39-1"></span>**[SWS\_WEth\_10051]** d

*Service ID [hex]* 0x36

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEth.h

c*[\(SRS\\_V2X\\_00245\)](#page-11-5)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-40-0"></span>**8.3.18 WEth\_GetVersionInfo**

*Service Name* WEth\_GetVersionInfo

*Syntax* void WEth\_GetVersionInfo (

*Description* Returns the version information of this module

<span id="page-40-1"></span>**8.3.19 WEth\_TriggerPriorityQueueTransmit**

*Service Name* WEth\_TriggerPriorityQueueTransmit

)

raise the development error WETH\_E\_PARAM\_POINTER.c*()*

*Syntax* Std\_ReturnType WEth\_TriggerPriorityQueueTransmit (

uint8 CtrlId, uint8 PriorityQueue, uint8 MaxTxPower

*Return value* Std\_ReturnType E\_OK: success

queue.

)

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

**[SWS\_WEth\_00136]** dIf development error detection is enabled: the function shall check the parameter VersionInfoPtr for being valid. If the check fails, the function shall

CtrlId Index of the context within the Wireless Ethernet Driver

E\_NOT\_OK: transmission failed

MaxTxPower Limit the Power of the packet in the Priority Queue

PriorityQueue Index of the Priority Queue

*Description* Triggers transmission of a previously filled transmit buffer that is waiting in a software priority

41 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

**[SWS\_WEth\_00106]** d

*Service ID [hex]* 0x0d

*Return value* None

*Available via* WEth.h

**[SWS\_WEth\_10071]** d

*Service ID [hex]* 0x37

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEth.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

out. Triggered by previous <EthDrv>\_SetController Mode call. Can directly be called within the trigger

<span id="page-41-0"></span>**8.4 Callback notifications**

<span id="page-41-1"></span>**8.5 Scheduled functions**

*Service Name* WEth\_MainFunction

*Syntax* void WEth\_MainFunction ( void )

<span id="page-41-2"></span>**8.5.1 WEth\_MainFunction**

**[SWS\_WEth\_00171]** d

*Service ID [hex]* 0x0a

c*()*

*Available via* SchM\_WEth.h

<span id="page-41-3"></span>**8.6 Expected interfaces**

<span id="page-41-4"></span>**8.6.1 Mandatory Interfaces**

tionality of the module.

**[SWS\_WEth\_00119]** d

The Wireless Ethernet Driver does not provide any callback functions.

*Description* Support for indirect transmissions (extended frame timing constraints) and mechanisms for

CtrlModeIndication when the controller mode changed.

In this chapter, all external interfaces required from other modules are listed.

*API Function Header File Description*

This chapter defines all external interfaces, which are required to fulfill the core func-

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

EthIf\_CtrlModeIndication EthIf.h Called asynchronously when mode has been read

EthIf\_GetVersionInfo EthIf.h Returns the version information of this module 5

42 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

functions.

channel selection when using multiple channels. Used for polling state changes. Calls EthIf\_

issues reception indications in polling mode.

polling mode. It checks also for transceiver state

4

EthIf\_MainFunctionRx SchM\_EthIf.h The function checks for new received frames and

EthIf\_MainFunctionTx SchM\_EthIf.h The function issues transmission confirmations in

EthIf\_RxIndication EthIf.h Handles a received frame received by the indexed

This chapter defines all external interfaces, which are required to fulfill an optional

43 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

Det\_ReportError Det.h Service to report development errors.

EthIf\_TxConfirmation EthIf.h Confirms frame transmission by the indexed

changes.

controller

controller

*API Function Header File Description*

*API Function Header File Description*

The Wireless Ethernet Driver does not use configurable interfaces.

c*()*

c*()*

<span id="page-42-0"></span>**8.6.2 Optional Interfaces**

functionality of the module.

<span id="page-42-1"></span>**8.6.3 Configurable interfaces**

**[SWS\_WEth\_00120]** d

The Wireless Ethernet Driver will interact with Ethernet Interface in the same way as

44 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

the Ethernet Driver, see sequence diagrams in [\[9,](#page-8-10) SWS Ethernet Interface].

<span id="page-43-0"></span>**9 Sequence diagrams**

<span id="page-44-0"></span>**10 Configuration specification**

**SWS Item [ECUC\_WEth\_00037]**

**Container Name Multiplicity Scope / Dependency**

**Module Name** WEth

**Post-Build Variant Support** true

<span id="page-44-4"></span>**10.3 WEthConfigSet**

**Parent Container** [WEth](#page-44-6)

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_WEth\_00015] Container Name** WEthConfigSet

ule.

<span id="page-44-2"></span>**10.1.1 Variants**

<span id="page-44-3"></span>**10.2 WEth**

**Included Containers**

Chapter 10.1 specifies the structure (containers) and the parameters of the WEth mod-

**[SWS\_WEth\_00040]** dThe Wireless Ethernet Driver module shall reject configurations

Chapter 10.2 specifies additionally published information of the WEth module.

with partition mappings, which are not supported by the implementation.c*()*

**Description** Configuration of the WEth (Wireless Ethernet Driver) module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[WEthConfigSet](#page-44-5) 1 This container contains the configuration parameters and sub

[WEthGeneral](#page-50-1) 1 General configuration of Wireless Ethernet Driver module.

**Description** This container contains the configuration parameters and sub containers of the

45 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

<span id="page-44-5"></span>AUTOSAR WEth module.

[WEthCtrlConfig](#page-45-1) 1..\* Configuration of the individual controller

**Container Name Multiplicity Scope / Dependency**

<span id="page-44-6"></span>containers of the AUTOSAR WEth module.

<span id="page-44-1"></span>**10.1 Containers and configuration parameters**

The following chapters summarize all configuration parameters.

EcucIntegerParamDef

EcucIntegerParamDef

WEthCtrlPhyAddress: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 maxLength = 17 minLength = 17

WETH\_E\_ACCESS: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

min = 0

min = 0 max = 255

<span id="page-45-0"></span>**10.4 WEthCtrlConfig**

WEthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthConfigSet: EcucParamConfContainerDef

+container

+subContainer

WEth: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

> WEthCtrlId: EcucIntegerParamDef

> EcucIntegerParamDef

WEthTxBufTotal: EcucIntegerParamDef

WEthDemEventParameterRefs: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer +reference

WEthCtrlEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-45-1"></span>**Figure 10.1: WEthCtrlConfig**

46 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

symbolicNameValue = true WEthCtrlRxBufLenByte:

+parameter

max = 1522 WEthRxBufTotal:

+destination

+parameter

+parameter

max = 1522 WEthCtrlTxBufLenByte:

min = 0 max = 255

+parameter

+parameter

+parameter

+reference

**SWS Item [ECUC\_WEth\_00006] Container Name** WEthCtrlConfig **Parent Container** [WEthConfigSet](#page-44-5)

**Configuration Parameters**

**Description** Configuration of the individual controller

min = 0

min = 0 max = 255

**SWS Item [ECUC\_WEth\_00007]**

**Description** Specifies the instance ID of the configured controller.

byte order.

**Description** Limits the maximum receive buffer length (frame length) in bytes.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Specifies the unique 48-bit physical address (MAC address) of the controller in network

Regular Expression: [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

47 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

**Pre-compile time** X All Variants

**Parameter Name** WEthCtrlId **Parent Container** [WEthCtrlConfig](#page-45-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** – **Length** 17-17 **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 1522 **Default value** – **Post-Build Variant Value** true

**SWS Item [ECUC\_WEth\_00008] Parameter Name** WEthCtrlRxBufLenByte **Parent Container** [WEthCtrlConfig](#page-45-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**SWS Item [ECUC\_WEth\_00020] Parameter Name** WEthCtrlPhyAddress **Parent Container** [WEthCtrlConfig](#page-45-1)

**Type** EcucStringParamDef

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

48 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

**Description** Limits the maximum transmit buffer length (frame length) in bytes.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 1522 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_WEth\_00014] Parameter Name** WEthTxBufTotal **Parent Container** [WEthCtrlConfig](#page-45-1)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_WEth\_00013] Parameter Name** WEthRxBufTotal **Parent Container** [WEthCtrlConfig](#page-45-1)

**Type** EcucIntegerParamDef

**Description** Configures the number of receive buffers.

**Description** Configures the number of transmit buffers.

**SWS Item [ECUC\_WEth\_00009] Parameter Name** WEthCtrlTxBufLenByte **Parent Container** [WEthCtrlConfig](#page-45-1)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_WEth\_00039] Parameter Name** WEthCtrlEcucPartitionRef

**Type** Reference to EcucPartition

**Description** Maps the Wireless Ethernet controller to zero or one ECUC partitions. The ECUC

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[WEthDemEventParameterRefs](#page-48-1) 0..1 Container for the references to DemEventParameter elements

**Description** Container for the references to DemEventParameter elements which shall be invoked

**Description** Reference to the DemEventParameter which shall be issued when the error "Controller

5

49 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

vendor-specific error references.

access failed" has occured.

**Type** Symbolic name reference to DemEventParameter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

driver is mapped to.

**Container Name Multiplicity Scope / Dependency**

<span id="page-48-0"></span>**10.5 WEthDemEventParameterRefs**

**Container Name** WEthDemEventParameterRefs

**SWS Item [ECUC\_WEth\_00016]**

**SWS Item [ECUC\_WEth\_00017] Parameter Name** WETH\_E\_ACCESS

**Parent Container** [WEthDemEventParameterRefs](#page-48-1)

**Parent Container** [WEthCtrlConfig](#page-45-1)

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true

partition referenced is a subset of the ECUC partitions where the Wireless Ethernet

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

<span id="page-48-1"></span>can be extended by vendor-specific error references.

using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Parent Container** [WEthCtrlConfig](#page-45-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

4

50 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

WEthDevErrorDetect: EcucBooleanParamDef defaultValue = false

WEthIndex: EcucIntegerParamDef

WEthGetWEtherStatsApi: EcucBooleanParamDef

min = 0 max = 255

min = 0 max = INF

+parameter

+parameter

+parameter

+reference

**Description** General configuration of Wireless Ethernet Driver module.

**SWS Item [ECUC\_WEth\_00001]**

**SWS Item [ECUC\_WEth\_00003] Parameter Name** WEthDevErrorDetect **Parent Container** [WEthGeneral](#page-50-1)

**Container Name** WEthGeneral **Parent Container** [WEth](#page-44-6)

**Configuration Parameters**

+parameter

+parameter

+parameter

WEthVersionInfoApi: EcucBooleanParamDef defaultValue = false

WEthEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-50-1"></span>**Figure 10.2: WEthGeneral**

5

51 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

WEthUpdatePhysAddrFilter: EcucBooleanParamDef defaultValue = false

WEthMainFunctionPeriod: EcucFloatParamDef

<span id="page-50-0"></span>**10.6 WEthGeneral**

WEth: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthGeneral: EcucParamConfContainerDef

+container

AUTOSAR CP R22-11

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

4

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF.

**Link time** –

**Post-build time** –

**Description** Enables / Disables WEth\_GetWEtherStats\_32 and WEth\_GetWEtherStats\_64 API.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies the period of main function WEth\_MainFunction in seconds. Wireless

5

52 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Pre-compile time** X All Variants

Ethernet driver does not require this information but the BSW scheduler.

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [WEthGeneral](#page-50-1)

**Scope / Dependency** scope: local

**Parameter Name** WEthIndex **Parent Container** [WEthGeneral](#page-50-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [WEthGeneral](#page-50-1)

**Multiplicity** 1

**SWS Item [ECUC\_WEth\_00022] Parameter Name** WEthMainFunctionPeriod

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_WEth\_00036] Parameter Name** WEthGetWEtherStatsApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_WEth\_00018]**

**Type** EcucIntegerParamDef

have the Id 0.

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Maps the Wireless Ethernet driver to zero or multiple ECUC partitions to make the

independent instance in each of the partitions.

**Link time** –

**Post-build time** –

5

53 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Enables/Disables optional API WEth\_UpdatePhysAddrFilter.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

modules API available in this partition. The Wireless Ethernet driver will operate as an

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [WEthGeneral](#page-50-1)

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_WEth\_00019] Parameter Name** WEthUpdatePhysAddrFilter

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_WEth\_00004] Parameter Name** WEthVersionInfoApi **Parent Container** [WEthGeneral](#page-50-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_WEth\_00038] Parameter Name** WEthEcucPartitionRef **Parent Container** [WEthGeneral](#page-50-1)

**Type** Reference to EcucPartition

**Description** Enables / Disables version info API.

**Value Configuration Class**

4

**[SWS\_WEth\_CONSTR\_00241]** dThe module will operate as an independent instance in each of the partitions, means the called API will only target the partition it is called

**[SWS\_WEth\_CONSTR\_00242]** dIf WEthEcucPartitionRef references one or more ECUC partitions, WEthCtrlEcucPartitionRef shall have a multiplicity of one and ref-

54 of 54 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

**Link time** – **Post-build time** –

**Scope / Dependency** scope: ECU

erence one of these ECUC partitions as well.c*()*

**No Included Containers**

in.c*()*