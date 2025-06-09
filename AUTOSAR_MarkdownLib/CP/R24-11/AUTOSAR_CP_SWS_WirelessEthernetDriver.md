• Alignment of configuration to multicore

• Removal of mask in address filter

• Removal of Tx confirmation and

• WEthCtrlId no anymore manually

• Figures are now at the begin of a

• Fixed text alignment of some artifacts.

• Fixed some incorrect trace references.

• Relaxed requirements on base address

• References to the Ethernet Driver substituted by their content.

• Support of L-SDU router

transaction ID

• No content changes.

and memory alignment.

configured

chapter.

**Document Title** Specification of Wireless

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

**Document Identification No** 798

Ethernet Driver

**Document Change History**

5

1 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

partition

• Operation for DCC Access queue

• Changed Document Status from Final to

• Basic Software Multicore Distribution

• Partition handling released.

4

2 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

modified.

published.

(DRAFT).

• editorial changes

• Initial Release.

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-14-0) 15

[8 API specification](#page-28-0) 29

4 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

[8.1 Imported types](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2 Type definitions](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.1 WEth\\_ConfigType](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.2 WEth\\_BufWRxParamIdType](#page-31-0) . . . . . . . . . . . . . . . . . . . 32 [8.2.3 WEth\\_BufWTxParamIdType](#page-31-1) . . . . . . . . . . . . . . . . . . . 32 [8.3 Function definitions](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[7.1 Wireless Ethernet BSW stack](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.1 Indexing scheme](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.2 Transceiver configuration](#page-15-0) . . . . . . . . . . . . . . . . . . . . . 16 [7.1.3 General Requirements](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.3.1 Reception](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.3.2 Transmission](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . 17

> [7.1.3.2.1 Indirect data provision](#page-16-1) . . . . . . . . . . . . . . . 17 [7.1.3.2.2 Direct data provision](#page-17-0) . . . . . . . . . . . . . . . . 18

[7.1.3.3 Transmission confirmation](#page-21-0) . . . . . . . . . . . . . . . . 22 [7.1.3.4 Transmission buffer handling](#page-21-1) . . . . . . . . . . . . . . 22 [7.1.4 Controller on-packet-base parameters](#page-22-0) . . . . . . . . . . . . . . 23 [7.1.5 Key/Value Parameter Mapping](#page-23-0) . . . . . . . . . . . . . . . . . . 24 [7.1.6 V2X Specific Controller Requirements](#page-24-0) . . . . . . . . . . . . . . 25 [7.2 Error Classification](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.1 Development Errors](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.2 Runtime Errors](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.3 Production Errors](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.4 Extended Production Errors](#page-26-2) . . . . . . . . . . . . . . . . . . . . 27 [7.3 Security Events](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 Driver Services](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[8.3.1 WEth\\_Init](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.2 WEth\\_SetControllerMode](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34 [8.3.3 WEth\\_GetControllerMode](#page-34-0) . . . . . . . . . . . . . . . . . . . . . 35 [8.3.4 WEth\\_GetPhysAddr](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.5 WEth\\_SetPhysAddr](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.3.6 WEth\\_UpdatePhysAddrFilter](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [8.3.7 WEth\\_ProvideTxBuffer](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . 40 [8.3.8 WEth\\_Transmit](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.3.9 WEth\\_TxConfirmation](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . 44 [8.3.10 WEth\\_Receive](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.3.11 WEth\\_ImmediateTransmit](#page-45-0) . . . . . . . . . . . . . . . . . . . . . 46 [8.3.12 WEth\\_GetWEtherStats32](#page-46-0) . . . . . . . . . . . . . . . . . . . . . 47 [8.3.13 WEth\\_GetWEtherStats64](#page-47-0) . . . . . . . . . . . . . . . . . . . . . 48 [8.3.14 WEth\\_WriteTrcvRegs](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . 49 [8.3.15 WEth\\_ReadTrcvRegs](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . 51 [8.3.16 WEth\\_GetBufWRxParams](#page-51-0) . . . . . . . . . . . . . . . . . . . . 52 [8.3.17 WEth\\_GetBufWTxParams](#page-52-0) . . . . . . . . . . . . . . . . . . . . 53 [8.3.18 WEth\\_SetBufWTxParams](#page-53-0) . . . . . . . . . . . . . . . . . . . . . 54 [8.3.19 WEth\\_GetVersionInfo](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [8.3.20 WEth\\_TriggerPriorityQueueTransmit](#page-55-0) . . . . . . . . . . . . . . . 56 [8.4 Callback notifications](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.5 Scheduled functions](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.5.1 WEth\\_MainFunction](#page-55-3) . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.6 Expected interfaces](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.6.1 Mandatory Interfaces](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . 57 [8.6.2 Optional Interfaces](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.6.3 Configurable interfaces](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . 58

[9 Sequence diagrams](#page-58-0) 59

[10 Configuration specification](#page-59-0) 60

[A Change history of AUTOSAR traceable items](#page-73-0) 74

5 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

[lease R24-11](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [A.1.1 Added Specification Items in R24-11](#page-73-2) . . . . . . . . . . . . . . . 74 [A.1.2 Changed Specification Items in R24-11](#page-74-0) . . . . . . . . . . . . . 75 [A.1.3 Deleted Specification Items in R24-11](#page-74-1) . . . . . . . . . . . . . . 75 [A.1.4 Added Constraints in R24-11](#page-75-0) . . . . . . . . . . . . . . . . . . . 76 [A.1.5 Changed Constraints in R24-11](#page-75-1) . . . . . . . . . . . . . . . . . 76

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-73-1)

[10.1 Containers and configuration parameters](#page-59-1) . . . . . . . . . . . . . . . . . . 60 [10.1.1 Variants](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.2 WEth](#page-59-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.3 WEthConfigSet](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [10.4 WEthCtrlConfig](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [10.5 WEthDemEventParameterRefs](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67 [10.6 WEthGeneral](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69

[A.1.6 Deleted Constraints in R24-11](#page-75-2) . . . . . . . . . . . . . . . . . . 76

[lease R23-11](#page-75-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [A.2.1 Added Specification Items in R23-11](#page-75-4) . . . . . . . . . . . . . . . 76 [A.2.2 Changed Specification Items in R23-11](#page-76-0) . . . . . . . . . . . . . 77 [A.2.3 Deleted Specification Items in R23-11](#page-76-1) . . . . . . . . . . . . . . 77 [A.2.4 Added Constraints in R23-11](#page-76-2) . . . . . . . . . . . . . . . . . . . 77 [A.2.5 Changed Constraints in R23-11](#page-76-3) . . . . . . . . . . . . . . . . . 77 [A.2.6 Deleted Constraints in R23-11](#page-76-4) . . . . . . . . . . . . . . . . . . 77

[lease R22-11](#page-76-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [A.3.1 Added Constraints in R22-11](#page-76-6) . . . . . . . . . . . . . . . . . . . 77 [A.3.2 Changed Constraints in R22-11](#page-77-0) . . . . . . . . . . . . . . . . . 78 [A.3.3 Deleted Constraints in R22-11](#page-77-1) . . . . . . . . . . . . . . . . . . 78

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-75-3)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-76-5)

6 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

<span id="page-6-0"></span>**1 Introduction and functional overview**

This indicates the main task of the Wireless Ethernet driver:

Basic Software module Wireless Ethernet driver.

configuration parameter of the Ethernet Interface.

Drivers.

controller.

This specification specifies the functionality, API and the configuration of the AUTOSAR

In the AUTOSAR Layered Software Architecture, the Wireless Ethernet driver belongs to the Microcontroller Abstraction Layer, or more precisely, to the Communication

Provide to the upper layer (Ethernet Interface) a hardware independent interface comprising multiple equal controllers. This interface shall be uniform for all controllers. Thus, the upper layer (Ethernet Interface) may access the underlying bus system in a uniform manner. The interface provides functionality for initialization, configuration and data transmission. The configuration of the Wireless Ethernet Driver however is bus specific, since it takes into account the specific features of the communication

A single Wireless Ethernet driver module supports only one type of controller hardware. The Wireless Ethernet driver's prefix requires a unique namespace. The Ethernet Interface can access different controller types using different Wireless Ethernet drivers using this prefix. The decision which driver to use to access a particular controller is a

Figure [1.1](#page-6-1) depicts the lower part of the Wireless Ethernet stack. One Ethernet Interface can access several radios using several Wireless Ethernet Transceiver drivers. Each

<span id="page-6-1"></span>**Figure 1.1: Wireless Ethernet stack module overview**

7 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

radio may support multiple contexts i.e. multiple radio channel configurations.

Note: The Wireless Ethernet driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Wireless Ethernet driver can be carried out largely

8 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

without detailed knowledge of the Wireless Ethernet driver software.

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

that are not included in the AUTOSAR glossary [\[1\]](#page-9-3).

FCS Frame Check Sequence

ISR Interrupt Service Routine MCG Module Configuration Generator

EthIf Ethernet Interface (AUTOSAR BSW module) Eth Ethernet Driver (AUTOSAR BSW module)

WEth Wireless Ethernet Driver (AUTOSAR BSW module) WEthTrcv Wireless Ethernet Transceiver (AUTOSAR BSW module)

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the WEth module

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

9 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-9-4"></span>[2] IEC: The Basic Model, IEC Norm

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-9-5"></span>[4] Specification of ECU State Manager

<span id="page-9-9"></span>[8] Specification of Default Error Tracer

<span id="page-9-10"></span>[9] Specification of Ethernet Interface

<span id="page-9-2"></span>**3.2 Related specification**

<span id="page-9-6"></span>[5] Specification of Ethernet Driver

[3] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-9-7"></span>[6] Requirements on Vehicle-2-X Communication AUTOSAR\_CP\_RS\_V2XCommunication

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_EthernetInterface

General], which is also valid for SWS\_WirelessEthernetDriver.

quired specification for SWS\_WirelessEthernetDriver.

<span id="page-9-3"></span>[1] Glossary

band

<span id="page-9-11"></span>[10] IEEE 802.11-2012

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-8"></span>[7] TS 102 724 V1.1.1: Intelligent Transport Systems (ITS); Harmonized Channel Specifications for Intelligent Transport Systems operating in the 5 GHz frequency

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-9-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

<span id="page-10-0"></span>**4 Constraints and assumptions**

releases of the AUTOSAR standard.

<span id="page-10-2"></span>**4.2 Applicability to car domains**

BSW Modules (using a meshed network).

• It is not possible to transmit data which exceeds the available buffer size of the

• AUTOSAR supports currently only wireless communication using IEEE 802.11p. Other 802.11 standards (e.g. for infrastructure networks and integration with

• The V2X modules follow the guidance regarding the Day-1 scenarios defined by the Basic System Standards Profile from Car-2-Car-Communication-Consortium.

• AUTOSAR R20-11 only focuses on the European version of car-to-car communication as defined by ETSI. Extension to other regions are planned for future

• The Microcontroller Abstraction Layer Multi-Core Distribution Concept is implemented as "draft" in this software specification. Refer to chapter 10 for more

The Wireless Ethernet Driver is intended to be used for wireless access of customer hardware (Access Point) and for wireless access of Vehicle-2-X (V2X) applications /

11 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

TCP/IP) can be extended in future releases of the AUTOSAR standard.

<span id="page-10-1"></span>**4.1 Limitations**

used controller.

information.

<span id="page-11-0"></span>**5 Dependencies to other modules**

Modules that use Wireless Ethernet Driver module:

• Wireless Ethernet Transceiver (WEthTrcv)

Modules used by the Wireless Ethernet Driver module:

an existing communication driver such as SPI.

ernet Driver module shall not use any service of other drivers.c

is partly specified in the [\[4,](#page-9-5) ECU State Manager].

**[SWS\_WEth\_10003]** dIf an off-chip Wireless Ethernet controller is used[1](#page-11-2)

Ethernet driver shall use services of other MCAL drivers (e.g. SPI).c

result of the action is reported by a corresponding 'confirm' callback.c

• Ethernet Interface (EthIf)

<span id="page-11-1"></span>**5.1 Driver Services**

<span id="page-11-2"></span>1

it needs

This chapter lists the modules interacting with the Wireless Ethernet Driver module.

• Typically, the wireless radio hardware is an external device that is accessed by

**[SWS\_WEth\_10001]** dIf the Wireless Ethernet controller is on-chip, the Wireless Eth-

Implementation hint: If the Wireless Ethernet driver uses services of other MCAL drivers (e.g. SPI), it must be ensured that these drivers are up and running before initializing the Wireless Ethernet driver. The sequence of initialization of different drivers

**[SWS\_WEth\_10004]** dAll the Wireless Ethernet driver interfaces shall be implemented in a non-blocking manner. In cases where the action can be performed immediately and atomically, the confirmation is reported in the request function's return code. Alternatively, the initiation of an action is performed by a call to a 'request' function and the

In this case the Wireless Ethernet driver is not any more part of the µC abstraction layer but put part of the ECU abstraction layer. Therefore it is (theoretically) allowed to use any µC abstraction layer driver

12 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

AUTOSAR CP R24-11

, the Wireless

<span id="page-12-0"></span>**6 Requirements Tracing**

[\[5,](#page-9-6) SWS Ethernet Driver].

CC Basic System Profile

<span id="page-12-9"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-12-2"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

<span id="page-12-11"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-12-8"></span>**[SRS\_BSW\_00359]** Callback Function Return Types for AUTOSAR BSW

<span id="page-12-1"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-12-12"></span>**[SRS\_Eth\_00173]** Ethernet Driver transmission

<span id="page-12-13"></span>**[SRS\_BSW\_00487]** Errors for module initialization shall

<span id="page-12-7"></span>**[SRS\_Eth\_00189]** Wireless Ethernet Driver hardware

<span id="page-12-6"></span>**[SRS\_Eth\_00190]** Wireless Ethernet Driver transmission

<span id="page-12-3"></span>**[SRS\_Eth\_00191]** Wireless Ethernet Driver transmission

<span id="page-12-5"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-12-4"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

context or not

development errors.

detecting an error

follow a naming rule

supported data transfer

**Requirement Description Satisfied by**

parameters for validity

Modules shall check passed API

<span id="page-12-10"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_WEth\\_00016\]](#page-25-3)

specified if it is called from interrupt

Modules shall allow the enabling/ disabling of detection and reporting of

configuration and conditions for

instances of BSW modules shall be

requests with direct data provision

requests with direct data provision

requests with indirect data provision

5

13 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

Requirement IDs within this document have an encoding to state where each require-

• SWS items starting with a leading 0 (SWS\_WEth\_0xxxx) are inherited from the

• SWS items starting with a leading 1 (SWS\_WEth\_1xxxx) are module specific and

• SWS items starting with a leading 2 (SWS\_WEth\_2xxxx) are inherited from C2C-

[\[SWS\\_WEth\\_00008\]](#page-25-2)

[\[SWS\\_WEth\\_00244\]](#page-15-3)

[\[SWS\\_WEth\\_00173\]](#page-26-3)

[\[SWS\\_WEth\\_00243\]](#page-21-4)

[\[SWS\\_WEth\\_00003\]](#page-14-3)

[\[SWS\\_WEth\\_91001\]](#page-45-1)

[\[SWS\\_WEth\\_00317\]](#page-20-0)

[\[SWS\\_WEth\\_00310\]](#page-16-2) [\[SWS\\_WEth\\_00313\]](#page-17-1) [\[SWS\\_WEth\\_00314\]](#page-18-0) [\[SWS\\_WEth\\_00315\]](#page-18-1) [\[SWS\\_WEth\\_00316\]](#page-19-0) [\[SWS\\_WEth\\_00317\]](#page-20-0)

[\[SWS\\_WEth\\_00310\]](#page-16-2) [\[SWS\\_WEth\\_00313\]](#page-17-1) [\[SWS\\_WEth\\_00314\]](#page-18-0) [\[SWS\\_WEth\\_00315\]](#page-18-1) [\[SWS\\_WEth\\_00316\]](#page-19-0) [\[SWS\\_WEth\\_00317\]](#page-20-0)

[\[SWS\\_WEth\\_10039\]](#page-51-1) [\[SWS\\_WEth\\_10046\]](#page-52-1)

[\[SWS\\_WEth\\_00256\]](#page-21-5) [\[SWS\\_WEth\\_00313\]](#page-17-1) [\[SWS\\_WEth\\_00314\]](#page-18-0) [\[SWS\\_WEth\\_00315\]](#page-18-1)

[\[SWS\\_WEth\\_00256\]](#page-21-5) [\[SWS\\_WEth\\_00280\]](#page-40-0) [\[SWS\\_WEth\\_00281\]](#page-42-0) [\[SWS\\_WEth\\_00310\]](#page-16-2)

[\[SWS\\_WEth\\_CONSTR\\_00312\]](#page-21-3)

[\[SWS\\_WEth\\_CONSTR\\_00312\]](#page-21-3)

[\[SWS\\_WEth\\_00316\]](#page-19-0) [\[SWS\\_WEth\\_CONSTR\\_00311\]](#page-21-2)

[\[SWS\\_WEth\\_00318\]](#page-39-1) [\[SWS\\_WEth\\_CONSTR\\_00311\]](#page-21-2)

[\[SWS\\_WEth\\_CONSTR\\_00311\]](#page-21-2) [\[SWS\\_WEth\\_CONSTR\\_00312\]](#page-21-3)

[\[SWS\\_WEth\\_CONSTR\\_00311\]](#page-21-2) [\[SWS\\_WEth\\_CONSTR\\_00312\]](#page-21-3)

Note:

ment has its origin:

not inherited.

4

[\[SWS\\_WEth\\_20235\]](#page-24-1)

[\[SWS\\_WEth\\_10073\]](#page-24-2)

[\[SWS\\_WEth\\_00004\]](#page-14-4)

[\[SWS\\_WEth\\_20242\]](#page-24-3)

[\[SWS\\_WEth\\_10051\]](#page-53-1)

[\[SWS\\_WEth\\_10068\]](#page-23-5)

[\[SWS\\_WEth\\_10069\]](#page-24-4)

[\[SWS\\_WEth\\_10013\]](#page-31-2) [\[SWS\\_WEth\\_10037\]](#page-22-1)

[\[SWS\\_WEth\\_10005\]](#page-22-2) [\[SWS\\_WEth\\_10006\]](#page-22-3) [\[SWS\\_WEth\\_10009\]](#page-15-4) [\[SWS\\_WEth\\_10038\]](#page-22-4) [\[SWS\\_WEth\\_10045\]](#page-22-5) [\[SWS\\_WEth\\_10052\]](#page-22-6) [\[SWS\\_WEth\\_10064\]](#page-23-1) [\[SWS\\_WEth\\_10065\]](#page-23-2) [\[SWS\\_WEth\\_10066\]](#page-23-3) [\[SWS\\_WEth\\_10067\]](#page-23-4)

[\[SWS\\_WEth\\_10007\]](#page-15-5) [\[SWS\\_WEth\\_10008\]](#page-15-6)

**Requirement Description Satisfied by**

applications to deactivate transmission of CAMs

transmission in such a way, that no outdated CAM will be transmitted

be compliant to the ETSI Harmonized

**Table 6.1: Requirements Tracing**

14 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

per-packet transmission power

be ITS-G5 compliant

Channel Specifications

system shall follow additional guidance given by C2C-CC

<span id="page-13-4"></span>**[SRS\_V2X\_00010]** The implementation of the V2X

<span id="page-13-6"></span>**[SRS\_V2X\_00176]** The V2X system shall change

<span id="page-13-0"></span>**[SRS\_V2X\_00214]** The V2X system shall allow

requirements

pseudonyms

<span id="page-13-5"></span>**[SRS\_V2X\_00242]** The V2Xsystem shall manage CAM

control

<span id="page-13-2"></span>**[SRS\_V2X\_00391]** The V2X system's access layer shall

<span id="page-13-1"></span>**[SRS\_V2X\_00451]** The V2X system's access layer shall

<span id="page-13-3"></span>**[SRS\_V2X\_00245]** The V2X system shall support

<span id="page-14-0"></span>**7 Functional specification**

<span id="page-14-1"></span>**7.1 Wireless Ethernet BSW stack**

scheme as described in the [\[5,](#page-9-6) Ethernet Driver].

*Upstream requirements:* [SRS\\_BSW\\_00413](#page-12-1)

*Upstream requirements:* [SRS\\_V2X\\_00214](#page-13-0)

the buffer used for a Wireless Ethernet Driver.c

parameter CtrlId used in the API.c

ter.

mance.

<span id="page-14-2"></span>**7.1.1 Indexing scheme**

<span id="page-14-3"></span>**[SWS\_WEth\_00003]**

<span id="page-14-4"></span>**[SWS\_WEth\_00004]**

The Wireless Ethernet driver provides communications access to the radio for wireless communications. On transmission the driver writes the packet into an appropriate buffer inside the Wireless Ethernet driver, on packet reception the Wireless Ethernet driver calls the receive packet callback function with the packet contents as a parame-

As part of the AUTOSAR Layered Software Architecture (see Figure [1.1\)](#page-6-1), the Wireless Ethernet BSW modules also form a layered software stack. The Ethernet Interface (EthIf) module accesses several controllers using the Wireless Ethernet Driver layer,

The Wireless Ethernet Driver supports Multi Core distribution for improved perfor-

Users of the Wireless Ethernet Driver identify controller resources using an indexing

dThe Wireless Ethernet Driver is using a zero-based index to abstract the access for upper software layers. The parameter WEth\_CtrlId within configuration corresponds to

dA buffer index (BufId) indentifies a Wireless Ethernet buffer processed by Wireless Ethernet Driver API functions. Each controller's buffers are identified by buffer indexes 0 to (n-1) where n is the number of buffers processed by the corresponding controller. Buffer indexes are valid within a tuple <CtrlId, BufId> only. A BufId uniquely identifies

15 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

which can be made up of several Wireless Ethernet Driver modules.

<span id="page-15-0"></span>**7.1.2 Transceiver configuration**

*Upstream requirements:* [SRS\\_V2X\\_00451](#page-13-1)

*Upstream requirements:* [SRS\\_V2X\\_00451](#page-13-1)

dThe Wireless Ethernet Driver shall provide an API that enables the Wireless Ethernet Transceiver to set the general radio specific parameters via an API WEth\_WriteTrcv

dThe Wireless Ethernet Driver shall provide an API that enables the Wireless Ethernet Transceiver to get the general radio specific parameters via an API WEth\_ReadTrcv

This chapter lists requirements that shall be fulfilled by Wireless Ethernet Driver module

The Wireless Ethernet Driver module environment comprises all modules which are

dFor reception the Wireless Ethernet Controller shall enable hardware capabilities to

dWireless Ethernet Driver shall call EthIf\_RxIndication to indicate a successful recep-

16 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

calling interfaces of the Wireless Ethernet Driver module.

discard frames with incorrect Frame Check Sequence (FCS).c

<span id="page-15-5"></span>**[SWS\_WEth\_10007]**

Regs to the transceiver.c

Regs from the transceiver.c

<span id="page-15-1"></span>**7.1.3 General Requirements**

<span id="page-15-6"></span>**[SWS\_WEth\_10008]**

implementations.

<span id="page-15-2"></span>**7.1.3.1 Reception**

<span id="page-15-4"></span>**[SWS\_WEth\_10009]**

<span id="page-15-3"></span>**[SWS\_WEth\_00244]**

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-13-2)

*Upstream requirements:* [SRS\\_BSW\\_00333](#page-12-2)

tion from the Interrupt routine.c

The Wireless Ethernet driver provides two approaches to handle transmission re-

Transmission request with indirect data provision: splits the request for available transmission buffer resources and the transmission request in two API calls. The upper layer has to request an available transmission buffer at the corresponding Ethernet controller. If the Ethernet driver is able to provide a transmission buffer, then the requester (upper layer) can update this transmission buffer with data. A second call from the upper layer would request to transmit the transmission buffer via an wireless

1. An upper layer call [WEth\\_ProvideTxBuffer](#page-39-2) to request one transmission buffer at the Ethernet driver according the given priority. After return, the upper layer

2. An upper layer call [WEth\\_Transmit](#page-41-1) to request the Wireless Ethernet driver to

<span id="page-16-2"></span>**[SWS\_WEth\_00310] Precondition checks for transmission request with indirect**

dIf [WEth\\_ProvideTxBuffer](#page-39-2) has been called and the given [CtrlIdx](#page-39-3) has a transmission buffer configured, then the Wireless Ethernet driver shall perform the following

1. If the given [Priority](#page-39-4) matches the configured priority of a tranmission buffer at the given [CtrlIdx](#page-39-3), then skip the subsequential precondition check and proceed. Otherwise report a runtime [WETH\\_E\\_UNKNOWN\\_EGRESS\\_PRIORITY](#page-26-4) and

2. If the Ethernet frame could be enqueued in a transmission buffer at the given [CtrlIdx](#page-39-3) where no priority is configured (i.e. enqueue the Ethernet frame in the default transmission buffer (see [\[SWS\\_WEth\\_CONSTR\\_00311\]](#page-21-2)), then proceed.

3. If one matching transmission buffer at given [CtrlIdx](#page-39-3) is available, then proceed. Otherwise report a runtime error [WETH\\_E\\_EGRESS\\_QUEUE\\_OCCUPIED](#page-26-5) and re-

If the precondition checks passed successfully, then proceed with evaluation of the

17 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

*Upstream requirements:* [SRS\\_Eth\\_00191,](#page-12-3) [SRS\\_BSW\\_00350,](#page-12-4) [SRS\\_BSW\\_00386](#page-12-5)

precondition checks in the following order, otherwise return with E\_NOT\_OK:

copies data to the provided transmission buffer

transmit the content of this transmission buffer

<span id="page-16-0"></span>**7.1.3.2 Transmission**

<span id="page-16-1"></span>**7.1.3.2.1 Indirect data provision**

communication connection:

*Status:* DRAFT

Otherwise return with E\_NOT\_OK.

turn with E\_NOT\_OK.

**data provision**

procceed.

Ethernet frame.c

quests.

Further specification for transmission with indirect data provision can be found in

Transmission request with direct data provision: Performs the data and transmission request in one API call. The upper layer call [WEth\\_ImmediateTransmit](#page-45-2) provides a list of headers as single linked list and the payload with payload length. All headers of the single linked list together with the payload form an entire Ethernet frame. Each element of the list contains a pointer to data, data length and a pointer to the next element. The Ethernet driver has to traverse from the head to the last element (tail) and copy data of each header to an egress queue element. After the last element has been reached, the payload is added to the egress queue element. If the data transfer is finished, the entire Ethernet frame resides in one transmission buffer. The Wireless Ethernet driver triggers a transmission of the Ethernet frame to convey the data via an

<span id="page-17-1"></span>**[SWS\_WEth\_00313] Precondition checks for transmission request with direct**

dIf [WEth\\_ImmediateTransmit](#page-45-2) has been called and the given [CtrlIdx](#page-45-3) has a transmission buffer configured, then the Ethernet driver shall perform the following precon-

1. If the Ethernet frame, which is requested to be transmitted, matches the configured priority of the transmission buffer at the given [CtrlIdx](#page-45-3), then skip the next precondition check and proceed. Otherwise report runtime error [WETH\\_E\\_UN-](#page-26-4)

2. If the Ethernet frame could be enqueued in a transmission buffer at the given [CtrlIdx](#page-45-3) where no priority is configured (i.e. try to enqueue the Ethernet frame in a default transmission queue (see [\[SWS\\_WEth\\_CONSTR\\_00311\]](#page-21-2))), then pro-

3. If on transmission buffer is available, then proceed. Otherwise report an runtime error error code [WETH\\_E\\_EGRESS\\_QUEUE\\_OCCUPIED](#page-26-5) and return with E\_NOT\_-

If all precondition checks passed successfully, then proceed with the evaluation of the

18 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

*Upstream requirements:* [SRS\\_Eth\\_00190,](#page-12-6) [SRS\\_BSW\\_00350,](#page-12-4) [SRS\\_BSW\\_00386](#page-12-5)

[8.3.7](#page-39-0) ["WEth\\_ProvideTxBuffer"](#page-39-0) and [8.3.8](#page-41-0) ["WEth\\_Transmit"](#page-41-0).

<span id="page-17-0"></span>**7.1.3.2.2 Direct data provision**

Wireless Ethernet network connection.

*Status:* DRAFT

dition checks in the following order:

[KNOWN\\_EGRESS\\_PRIORITY](#page-26-4) and procceed.

ceed. Otherwise return with E\_NOT\_OK.

**data provision**

OK

Ethernet frame.c

<span id="page-18-0"></span>**[SWS\_WEth\_00314] Evaluation of an Ethernet frame given with [WEth\\_Immedi-](#page-45-2)**

dIf [WEth\\_ImmediateTransmit](#page-45-2) has been called, a transmission buffer is reserved and the Wireless Ethernet driver is requested to evaluate the given Ethernet frame parts (according to [\[SWS\\_WEth\\_00313\]](#page-17-1)), then the Wireless Ethernet driver shall evaluate the given single linked list given with [HeaderListPtr](#page-45-4) and the payload [Pay](#page-45-5)[loadPtr](#page-45-5) and payload length [PayloadLength](#page-45-6) by considering the following steps:

1. Traverse the single linked list given with [HeaderListPtr](#page-45-4) by starting with the first element [HeaderListPtr](#page-45-4) and continue with next element of the single linked list given with NextListElemPtr until an element of the single linked list is reached where NextListElemPtr is set to NULL\_PTR. Perform the following action at

• Store the the given data location (DataPtr) and the given data length (

2. calculate the overall length by considering accumulated DataLength of all single linked list elements and the length of payload given with [PayloadLength](#page-45-6)

If the calculated Ethernet frame length is larger then the available egress queue element, then abort the evaluation and return with E\_NOT\_OK, or if [WEthDevErrorDe](#page-69-0)[tect](#page-69-0) is set to TRUE, WEth driver shall call Det\_ReportError with the error code [WETH\\_E\\_EXCEED\\_EGRESS\\_QUEUE\\_ELEMENT](#page-25-4). Otherwise proceed with construction of

<span id="page-18-1"></span>**[SWS\_WEth\_00315] Construction of an Ethernet frame given with [WEth\\_Imme](#page-45-2)[diateTransmit](#page-45-2) transmit request and [WEthCtrlEnableEgressHardwareSup-](#page-63-0)**

dIf [WEth\\_ImmediateTransmit](#page-45-2) has been called, a transmission buffer is reserved, the Wireless Ethernet driver is requested to construct the Ethernet frame (according to [\[SWS\\_WEth\\_00314\]](#page-18-0)) and [WEthCtrlEnableEgressHardwareSupportedData-](#page-63-0)[Transfer](#page-63-0) is set to FALSE, then the Ethernet driver shall consider the following con-

• iterate over the stored list of header pointers (see [\[SWS\\_WEth\\_00314\]](#page-18-0)) and per-

19 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

**–** Copy data from the given data location (DataPtr) with respect to the given data length (DataLength) to the next available position in reserved transmission buffer element in consecutive order without gaps and continue

*Upstream requirements:* [SRS\\_Eth\\_00190,](#page-12-6) [SRS\\_BSW\\_00350,](#page-12-4) [SRS\\_BSW\\_00386](#page-12-5)

*Upstream requirements:* [SRS\\_Eth\\_00190,](#page-12-6) [SRS\\_BSW\\_00350,](#page-12-4) [SRS\\_BSW\\_00386](#page-12-5)

**[ateTransmit](#page-45-2) transmit request** *Status:* DRAFT

each element of the single linked list:

• accumulate the DataLength)

DataLength)

**[portedDataTransfer](#page-63-0) is set to FALSE**

form for each header the following step:

*Status:* DRAFT

the Ethernet frame.c

struction steps:

• copy payload data from the given location [PayloadPtr](#page-45-5) with respect to the given length ([PayloadLength](#page-45-6)) to the next available position in the transmission buffer

• store the given [TxHandleId](#page-45-7) with the used transmission buffer index and the

<span id="page-19-0"></span>**[SWS\_WEth\_00316] Construction of an Ethernet frame given with [WEth\\_Imme](#page-45-2)[diateTransmit](#page-45-2) transmit request and [WEthCtrlEnableEgressHardwareSup-](#page-63-0)**

dIf [WEth\\_ImmediateTransmit](#page-45-2) has been called, a transmission buffer is reserved, the Wireless Ethernet driver is requested to construct the Ethernet frame (according to [\[SWS\\_WEth\\_00314\]](#page-18-0)) and [WEthCtrlEnableEgressHardwareSupportedData-](#page-63-0)[Transfer](#page-63-0) is set to TRUE, then the Wireless Ethernet driver shall consider the following

• iterate over the stored list of header pointers (see [\[SWS\\_WEth\\_00314\]](#page-18-0))and per-

**–** if the given header length (DataLength) of a list element exceeds the configured [WEthCtrEgressHardwareSupportedDataTransfer-](#page-62-0)[Threshold](#page-62-0), then the Ethernet driver shall prepare a hardware supported transfer with respect to the given header length (DataLength) and header location (DataPtr), trigger the data transfer and reserve space according the given DataLength in the reserved transmission buffer element, store the data transfer session handle (by considering given [TxHandleId](#page-45-7), [Ctr](#page-45-3)[lIdx](#page-45-3) and transmission buffer index) and continue at next available position

**–** if the given length (DataLength) is equal or smaller than the configured [WEthCtrEgressHardwareSupportedDataTransferThreshold](#page-62-0), then the Ethernet driver shall copy data from the given header location (DataPtr) with respect to the given header length (DataLength) to the next available position in reserved transmission buffer element in consecutive or-

**–** if the given payload length ([PayloadLength](#page-45-6)) of a list element exceeds the configured [WEthCtrEgressHardwareSupportedDataTransfer-](#page-62-0)[Threshold](#page-62-0), then the Wireless Ethernet driver shall prepare a hardware supported transfer with respect to the given payload length ([Pay](#page-45-6)[loadLength](#page-45-6)) and payload location ([PayloadPtr](#page-45-5)), trigger the data transfer

20 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

• trigger a transmission for content of this transmission buffer

*Upstream requirements:* [SRS\\_Eth\\_00190,](#page-12-6) [SRS\\_BSW\\_00350,](#page-12-4) [SRS\\_BSW\\_00386](#page-12-5)

in consecutive order without gaps

**[portedDataTransfer](#page-63-0) is set to TRUE**

der and continue

form for each header to the following steps:

+ DataLength + 1 of the transmission buffer

• check the payload length given with ([PayloadLength](#page-45-6))

*Status:* DRAFT

construction steps:

given [CtrlIdx](#page-45-3)

c

and reserve space according the given [PayloadLength](#page-45-6)in the transmission buffer, store the data transfer session handle (by considering given [TxHan-](#page-45-7)

**–** if the given payload length ([PayloadLength](#page-45-6)) is equal or smaller than the configured [WEthCtrEgressHardwareSupportedDataTransfer-](#page-62-0)[Threshold](#page-62-0), then the Ethernet driver shall copy the payload from the given payload location ([PayloadPtr](#page-45-5)) with respect to the given payload length [\(](#page-45-6) [PayloadLength](#page-45-6)) to the next available position in reserved transmission

• store the given [TxHandleId](#page-45-7) with the used transmission buffer index and the

Note: The mapping of [TxHandleId](#page-45-7) with the used transmission buffer index and the given [CtrlIdx](#page-45-3) are used to identify the provided [TxHandleId](#page-45-7), which is needed if confirmation of the transmission has to be indicated via [WEth\\_TxConfirmation](#page-43-1).

All sessions for hardware supported data transfer which relate to the same transmission buffer need to be confirmed by hardware. Therefore the Ethernet driver needs to supervise the state of triggered hardware supported data transfer in relation to the affected [TxHandleId](#page-45-7), [CtrlIdx](#page-45-3) and transmission buffer index. After all data transfers which relate to the same transmission buffer have been finalized, the transmission for

<span id="page-20-0"></span>**[SWS\_WEth\_00317] Handling if a hardware supported data transfer for a specific**

dIf [WEth\\_ImmediateTransmit](#page-45-2) has been called, [WEthCtrlEnableEgressHard](#page-63-0)[wareSupportedDataTransfer](#page-63-0) is set to TRUE and all data transfer sessions have confirmed successful transfer for a specific transmission buffer, then the Wireless Eth-

• remove all data transfer session handles which are associated with this transmis-

Please note: Mapping of the transmission buffer index and the given [CtrlIdx](#page-45-3) to [TxHandleId](#page-45-7) is needed for asynchronous check in the EthIf\_MainFunctionTx or

21 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

*Upstream requirements:* [SRS\\_Eth\\_00189,](#page-12-7) [SRS\\_BSW\\_00350,](#page-12-4) [SRS\\_BSW\\_00386](#page-12-5)

• trigger a transmission of the content of this transmission buffer0311

[dleId](#page-45-7), [CtrlIdx](#page-45-3) and transmission buffer index)

buffer element in consecutive order

given [CtrlIdx](#page-45-3)

this transmission buffer can be triggered.

**transmission request has been finalized**

ernet driver shall perform the following actions:

*Status:* DRAFT

sion buffer

within an interrupt.

c

c

<span id="page-21-0"></span>**7.1.3.3 Transmission confirmation**

*Upstream requirements:* [SRS\\_BSW\\_00359](#page-12-8)

to E\_NOT\_OK if the transmission failed.c

<span id="page-21-1"></span>**7.1.3.4 Transmission buffer handling**

**shall be handled with lowest priority**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00190,](#page-12-6) [SRS\\_Eth\\_00191](#page-12-3)

[00386](#page-12-5)

[00386](#page-12-5)

*Status:* DRAFT

**per [WEthCtrlConfig](#page-62-1)**

figured.c

.c

*Status:* DRAFT

dWireless Ethernet Driver shall call EthIf\_TxConfirmation to indicate a successful

<span id="page-21-5"></span>**[SWS\_WEth\_00256] Call of EthIf\_TxConfirmation with result set to E\_NOT\_OK**

dWireless Ethernet SW Driver shall call EthIf\_TxConfirmation with Result set

<span id="page-21-2"></span>**[SWS\_WEth\_CONSTR\_00311] At most one Transmission buffer with no priority**

*Upstream requirements:* [SRS\\_Eth\\_00190,](#page-12-6) [SRS\\_Eth\\_00191,](#page-12-3) [SRS\\_BSW\\_00350,](#page-12-4) [SRS\\_BSW\\_-](#page-12-5)

dAn [WEthCtrlConfig](#page-62-1) shall have at most one transmission buffer with no priority con-

Note: A transmission buffer at the same Ethernet controller for wireless communication with no priority configured, could be used as default transmission buffer where all Ethernet frames are added which could not be sorted in other transmission buffers.

<span id="page-21-3"></span>**[SWS\_WEth\_CONSTR\_00312] A transmission buffer with no priority configured**

*Upstream requirements:* [SRS\\_Eth\\_00190,](#page-12-6) [SRS\\_Eth\\_00191,](#page-12-3) [SRS\\_BSW\\_00350,](#page-12-4) [SRS\\_BSW\\_-](#page-12-5)

dA transmission buffer with no priority configured, shall be handled with lowest priority

22 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

transmission from the Interrupt routine (if the notification has been enabled).c

<span id="page-21-4"></span>**[SWS\_WEth\_00243]**

<span id="page-22-0"></span>**7.1.4 Controller on-packet-base parameters**

for 802.11p meshed networks).

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-13-2)

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-13-2)

*Upstream requirements:* [SRS\\_V2X\\_00245](#page-13-3)

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-13-2)

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-13-2)

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-13-2)

a list of buffer based transmission parameters.c

provide a list of buffer based reception parameters.c

provide a list of buffer based transmission parameters.c

IdType of the access layer properties of a received packet.c

IdType of the access layer properties for a packet to be sent.c

ParamIdType of the access layer properties of a received packet.c

<span id="page-22-2"></span>**[SWS\_WEth\_10005]**

<span id="page-22-4"></span>**[SWS\_WEth\_10038]**

<span id="page-22-1"></span>**[SWS\_WEth\_10037]**

<span id="page-22-5"></span>**[SWS\_WEth\_10045]**

<span id="page-22-3"></span>**[SWS\_WEth\_10006]**

<span id="page-22-6"></span>**[SWS\_WEth\_10052]**

For the Wireless Ethernet Driver it is important to be able to configure the transmission and the reception parameters for a destined radio of the Wireless Ethernet Transceiver. This is not only needed as general configuration for the radio (e.g. for access points), it is also necessary to be able to configure the parameters on a per-packet-base (e.g.

dThe Wireless Ethernet Driver shall provide an API WEth\_GetBufWRxParams that can

dThe API WEth\_GetBufWRxParams shall read properties of type WEth\_BufWRx

dThe Wireless Ethernet Driver shall provide an API WEth\_GetBufWTxParams that can

dThe API WEth\_GetBufWTxParams shall read properties of type WEth\_BufWTxParam

dThe Wireless Ethernet Driver shall provide an API WEth\_SetBufWTxParams that sets

dThe API WEth\_SetBufWTxParams shall set properties of type WEth\_BufWTxParam

23 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

<span id="page-23-0"></span>**7.1.5 Key/Value Parameter Mapping**

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-13-2)

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-13-2)

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-13-2)

table above for the type mapping.

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-13-2)

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-13-2)

ParamId ParamValue Type

WETH\_BUFWTXPID\_POWER uint8 WETH\_BUFWTXPID\_CHANNEL\_ID uint16 WETH\_BUFWTXPID\_QUEUE\_ID uint8

for the list of corresponding values.c

<span id="page-23-4"></span>**[SWS\_WEth\_10067]**

<span id="page-23-5"></span>**[SWS\_WEth\_10068]**

ParamId ParamValue Type

WETH\_BUFWRXPID\_RSSI uint8 WETH\_BUFWRXPID\_CHANNEL\_ID uint16 WETH\_BUFWRXPID\_FREQ uint16 WETH\_BUFWRXPID\_ANTENNA\_ID uint8

for the list of corresponding values.c

dFor unique reference to transmission and reception parameters of a sent or received

dFunctions using the type WEth\_BufWRxParamIdType shall use a list of uint32 values

Functions using the type WEth\_BufWRxParamIdType shall use the corresponding values of the

dFunctions using the type WEth\_BufWTxParamIdType shall use a list of uint32 values

5

24 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

WEth packet, unique enumeration IDs shall be used within this module.c

<span id="page-23-1"></span>**[SWS\_WEth\_10064]**

<span id="page-23-2"></span>**[SWS\_WEth\_10065]**

<span id="page-23-3"></span>**[SWS\_WEth\_10066]**

d

c

d

4

Functions using the WEth\_BufWTxParamIdType shall use the corresponding values of the table

dThe following requirements are only valid for WEth Controllers used within the [\[6,](#page-9-7) V2X

dThe WEth module shall support at least the following DCC-Profiles defined inside [\[7\]](#page-9-8):

dThe WEth module shall discard a message with the DCC-Profile ID DP2 in the DCC\_ Access queues if a new message with the DCC-Profile ID DP2 arrives in the DCC\_

dThe Wireless Ethernet Driver shall flush the transmit queues during a pseudonym change (call of WEth\_SetPhysAddr), to avoid transmitting packets with an old

25 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

• DP3: used for other low priority messages with TC > 2

ParamId ParamValue Type

WETH\_BUFWTXPID\_ANTENNA\_ID uint8

<span id="page-24-0"></span>**7.1.6 V2X Specific Controller Requirements**

*Upstream requirements:* [SRS\\_V2X\\_00451](#page-13-1)

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-13-4)

*Upstream requirements:* [SRS\\_V2X\\_00242](#page-13-5)

*Upstream requirements:* [SRS\\_V2X\\_00176](#page-13-6)

above for the type mapping.

<span id="page-24-4"></span>**[SWS\_WEth\_10069]**

Communication Stack].c

DP0, DP1, DP2 and DP3.

• DP0, used for TC = 0

• DP1: used for TC = 1

• DP2: used for TC = 2

<span id="page-24-1"></span>**[SWS\_WEth\_20235]**

<span id="page-24-3"></span>**[SWS\_WEth\_20242]**

Access queues.c

pseudonym.c

<span id="page-24-2"></span>**[SWS\_WEth\_10073]**

c

c

Section "Error Handling" of the document "General Specification of Basic Software Modules" [\[3\]](#page-9-4) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

dIn case development error detection is enabled for the Wireless Ethernet Driver module: The Wireless Ethernet Driver module WEth shall check API parameters for validity

In case development error detection is enabled for the Wireless Ethernet Driver module: The Wireless Ethernet Driver module shall check API parameters for validity and

*Type of error Related error code Error value* Invalid controller index WETH\_E\_INV\_CTRL\_ID 0x01 WEth module was not initialized WETH\_E\_UNINIT 0x02 Invalid pointer in parameter list WETH\_E\_PARAM\_POINTER 0x03

<span id="page-25-4"></span>ELEMENT

26 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

WETH\_E\_EXCEED\_EGRESS\_QUEUE\_

<span id="page-25-3"></span>**[SWS\_WEth\_00016] Definiton of development errors in module WEth**

<span id="page-25-0"></span>**7.2 Error Classification**

the respective subsections below.

<span id="page-25-1"></span>**7.2.1 Development Errors**

d

c

buffer) size

report detected errors to the DET.

The size of the Ethernet frame exceed the available egress queue element (transmission

*Upstream requirements:* [SRS\\_BSW\\_00327](#page-12-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-9)

and report detected errors to the DET [\[8\]](#page-9-9).c

BSW modules.

<span id="page-25-2"></span>**[SWS\_WEth\_00008]**

AUTOSAR CP R24-11

0x04

WETH\_E\_UNKNOWN\_EGRESS\_PRIORITY 0x01

<span id="page-26-5"></span>WETH\_E\_EGRESS\_QUEUE\_OCCUPIED 0x02

<span id="page-26-0"></span>**7.2.2 Runtime Errors**

No egress queue (transmission buffer) for

<span id="page-26-1"></span>**7.2.3 Production Errors**

the module via Dem.h.

<span id="page-26-3"></span>**[SWS\_WEth\_00173]**

There are no production errors.

<span id="page-26-2"></span>**7.2.4 Extended Production Errors**

*Upstream requirements:* [SRS\\_BSW\\_00339](#page-12-11)

Error Name: WETH\_E\_ACCESS

Short Description: Wireless Ethernet Controller Access Failure.

All egress queue elements (transmission buffers)

*Status:* DRAFT

requested priority available

are occupied

d

c

d

<span id="page-26-6"></span>**[SWS\_WEth\_91000] Definiton of runtime errors in module WEth**

*Type of error Related error code Error value*

Extended production errors are handled as events of the Diagnostic Event Manager. The event IDs are defined in the following tables, while the actual values are assigned externally by the configuration of the Diagnostic Event Manager, and are included in

Long Description: Monitors the access to the Wireless Ethernet Controller in the context of the

Detection Criteria: Fail When polling for state changes of the

5

27 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

WEth\_MainFunction..

<span id="page-26-4"></span>AUTOSAR CP R24-11

Wireless Ethernet Controller fails the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

to DEM.

Pass When polling for state changes of the

to DEM.

4

28 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

<span id="page-27-0"></span>**7.3 Security Events**

The module does not report security events.

c

AUTOSAR CP R24-11

Wireless Ethernet Controller succeeds the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED

WEth\_Types

EthIf\_GetVersionInfo

«mandatory»

«realize»

«mandatory»

«mandatory»

«mandatory»

«optional»

«mandatory»

«mandatory»

EthIf\_MainFunctionRx

EthIf\_MainFunctionTx

EthIf\_CtrlModeIndication

EthIf\_RxIndication

EthIf\_TxConfirmation

Det\_ReportError

«module» WEth

«realize» «mandatory»

WEth\_TriggerPriorityQueueTransmit Dem\_SetEventStatus

**Figure 8.1: Module dependencies of the WEth module**

29 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

<span id="page-28-0"></span>**8 API specification**

WEth\_GetWEtherStats32

WEth\_ProvideTxBuffer

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

WEth\_GetWEtherStats64

WEth\_WriteTrcvRegs

WEth\_ReadTrcvRegs

WEth\_SetBufWTxParams

WEth\_Init

WEth\_SetControllerMode

WEth\_GetControllerMode

WEth\_GetPhysAddr

WEth\_Transmit

WEth\_TxConfirmation

WEth\_Receive

WEth\_GetBufWRxParams

WEth\_MainFunction

WEth\_UpdatePhysAddrFilter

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

WEth\_SetPhysAddr

WEth\_GetBufWTxParams

WEth\_GetVersionInfo

«derived\_generic\_interface» WEth\_ImmediateTransmit

<span id="page-29-0"></span>**8.1 Imported types**

Comtype

Eth

c

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-29-1"></span>**[SWS\_WEth\_00026] Definition of imported datatypes of module WEth** d

ComStack\_Types.h BufReq\_ReturnType ComStack\_Types.h ListElemStructType (draft) ComStackTypes.h TimeStampQualType (draft) ComStackTypes.h TimeStampType (draft)

ComStackTypes.h TimeTupleType (draft)

Rte\_Dem\_Type.h Dem\_EventStatusType Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_FilterActionType Eth\_GeneralTypes.h Eth\_FrameType Eth\_GeneralTypes.h Eth\_ModeType

Eth\_GeneralTypes.h Eth\_RxStatusType

Std\_Types.h Std\_VersionInfoType

30 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

«enumeration» WEth\_Types::WEth\_BufWRxParamIdType literals

> «structure» WEth\_Types:: WEth\_ConfigType

 WETH\_BUFWRXPID\_RSSI = 0x00 WETH\_BUFWRXPID\_CHANNEL\_ID = 0x01 WETH\_BUFWRXPID\_FREQ = 0x02 WETH\_BUFWRXPID\_ANTENNA\_ID = 0x04

**Figure 8.2: Shared typedefs of the WEth component**

<span id="page-30-2"></span>5

31 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

**[SWS\_WEth\_10011] Definition of datatype WEth\_ConfigType** d

*Description* Implementation specific structure of the post build configuration

<span id="page-30-0"></span>**8.2 Type definitions**

+ 0x0000004..0xFFFFFFF: uint32

 WETH\_BUFWTXPID\_POWER = 0x00 WETH\_BUFWTXPID\_CHANNEL\_ID = 0x01 WETH\_BUFWTXPID\_QUEUE\_ID = 0x02 WETH\_BUFWTXPID\_ANTENNA\_ID = 0x04

> «enumeration» WEthTrcv\_Types:: WEthTrcv\_GetChanRxParamIdType literals WETHTRCV\_GETCHRXPID\_CBR = 0x00 WETHTRCV\_GETCHRXPID\_CIT = 0x01

<span id="page-30-1"></span>**8.2.1 WEth\_ConfigType**

*Kind* Structure

*Name* WEth\_ConfigType

«enumeration» WEthTrcv\_Types::WEthTrcv\_SetChanRxParamIdType literals WETHTRCV\_SETCHRXPID\_BITRATE = 0x00 WETHTRCV\_SETCHRXPID\_BANDWIDTH = 0x01 WETHTRCV\_SETCHRXPID\_FREQ = 0x02 WETHTRCV\_SETCHRXPID\_CSPWRTRESH = 0x03 WETHTRCV\_SETCHRXPID\_RADIO\_MODE = 0x04 WETHTRCV\_SETCHRXPID\_ANTENNA = 0x05

«enumeration» WEth\_Types::WEth\_BufWTxParamIdType literals

«range»

«type» WEthTrcv\_Types:: WEthTrcv\_BandwidthType + WETHTRCV\_BW\_10MHz: uint32 = 0x01 + WETHTRCV\_BW\_20MHz: uint32 = 0x02 + WETHTRCV\_BW\_40MHz: uint32 = 0x03 + WETHTRCV\_BW\_5MHz: uint32 = 0x00

uint32

«dependentType» «dependentType»

AUTOSAR CP R24-11

uint16

«type» WEthTrcv\_Types:: WEthTrcv\_TxPwrLvlType

«range» + 0..399: uint16 + 400..65535: uint16

«dependentType»

«enumeration» WEthTrcv\_Types::WEthTrcv\_SetChanTxParamIdType literals

 WETHTRCV\_SETCHTXPID\_BITRATE = 0x00 WETHTRCV\_SETCHTXPID\_BANDWIDTH = 0x01 WETHTRCV\_SETCHTXPID\_TXPOWER = 0x02 WETHTRCV\_SETCHTXPID\_DCC\_CBR = 0x03 WETHTRCV\_SETCHTXPID\_TXQSEL = 0x04 WETHTRCV\_SETCHTXPID\_TXQCFG\_AIFSN = 0x05 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMIN = 0x06 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMAX = 0x07 WETHTRCV\_SETCHTXPID\_TXQCFG\_TXOP = 0x08 WETHTRCV\_SETCHTXPID\_RADIO\_MODE = 0x09 WETHTRCV\_SETCHTXPID\_ANTENNA = 0x0A WETHTRCV\_SETCHTXPID\_PACKET\_INTERVAL = 0x0C WETHTRCV\_SETCHTXPID\_DCC\_STATE = 0x0D

<span id="page-31-3"></span>0x01 Parameter Id for Channel Id. Channel Id

0x02 Frequency on the channel with that the packet has been received

Annex E.

0x04 Index of the used antenna

<span id="page-31-4"></span>0x00 Parameter Id for transmit power

Annex E.

0x04 Index of the used antenna

0x01 Parameter Id for Channel Id. Channel Id

0x02 Queue index for ECDA / DCC queues

values are specified within IEEE 802.11-2012

values are specified within IEEE 802.11-2012

4

<span id="page-31-5"></span>**[SWS\_WEth\_10012] Definition of datatype WEth\_BufWRxParamIdType** d

<span id="page-31-2"></span>**[SWS\_WEth\_10013] Definition of datatype WEth\_BufWTxParamIdType**

WETH\_BUFWRXPID\_RSSI 0x00 Parameter Id for RSSI value

*Available via* WEth.h

<span id="page-31-0"></span>**8.2.2 WEth\_BufWRxParamIdType**

*Name* WEth\_BufWRxParamIdType

FREQ

*Available via* WEth\_GeneralTypes.h

<span id="page-31-1"></span>**8.2.3 WEth\_BufWTxParamIdType**

*Upstream requirements:* [SRS\\_V2X\\_00245](#page-13-3)

*Name* WEth\_BufWTxParamIdType

POWER

QUEUE\_ID

*Available via* WEth\_GeneralTypes.h

WETH\_BUFWTXPID\_

WETH\_BUFWTXPID\_ CHANNEL\_ID

WETH\_BUFWTXPID\_

WETH\_BUFWTXPID\_ ANTENNA\_ID

*Description* Wireless radio parameters for a packet that has to be transmitted.

32 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

*Kind* Enumeration

WETH\_BUFWRXPID\_ CHANNEL\_ID

WETH\_BUFWRXPID\_

WETH\_BUFWRXPID\_ ANTENNA\_ID

*Description* Wireless radio parameters for a packet that has been received.

*Kind* Enumeration

c

*Range*

c

d

c

*Range*

<span id="page-32-0"></span>**8.3 Function definitions**

*Service Name* WEth\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* WEth.h

for subsequent API calls.c

• Disable all controller

frame filter, ...)

trollers in the current WEthConfigSet:

c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void WEth\_Init (

)

*Description* Initializes the Wireless Ethernet Driver

• Clear pending Wireless Ethernet interrupts

• delete all pending transmit and receive requests

WETH\_STATE\_UNINIT to WETH\_STATE\_INIT.c

<span id="page-32-1"></span>**8.3.1 WEth\_Init**

This is a list of functions provided for upper layer modules.

**[SWS\_WEth\_00027] Definition of API function WEth\_Init** d

[const WEth\\_ConfigType\\*](#page-30-2) CfgPtr

*Parameters (in)* CfgPtr Points to the implementation specific structure

**[SWS\_WEth\_00028]** dThe function shall store the access to the configuration structure

**[SWS\_WEth\_00034]** dThe function shall for all configured Wireless Ethernet con-

• Configure all controller configuration parameters (e.g. interrupts, frame length,

**[SWS\_WEth\_00029]** dThe function shall change the state of the component from

33 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

• Configure all transmit / receive resources (e.g. buffer initialization)

**[SWS\_WEth\_00039]** dThe function shall check the access to the Wirless Ethernet controller. If the check fails, the function shall raise the production error WETH\_E\_

**[SWS\_WEth\_10002]** dThe function WEth\_Init shall initialize all on-chip hardware re-

**[SWS\_WEth\_00031]** dCaveat: The API has to be called during initialization.c

<span id="page-33-2"></span>**[SWS\_WEth\_00041] Definition of API function WEth\_SetControllerMode** d

Driver

• Put the controller in the specified mode given in the parameter 'CtrlMode'

34 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

**–** Upon mode ETH\_MODE\_DOWN the driver shall:

∗ Disable the Wireless Ethernet controller

∗ Enable all transmit and receive buffers

sion and reception requests)

**–** Upon mode ETH\_MODE\_ACTIVE:

CtrlIdx Index of the controller within the context of the Wireless Ethernet

E\_NOT\_OK: controller mode could not be changed

CtrlMode ETH\_MODE\_DOWN: disable the controller ETH\_MODE\_ ACTIVE: enable the controller

∗ Reset all transmit and receive buffers (i.e. ignore all pending transmis-

sources that are used by the Wireless Ethernet controller.c

*Syntax* Std\_ReturnType WEth\_SetControllerMode ( uint8 CtrlIdx, Eth\_ModeType CtrlMode

*Return value* Std\_ReturnType E\_OK: success

*Description* Enables / disables the indexed controller

**[SWS\_WEth\_00042]** dThe function shall:

<span id="page-33-0"></span>**8.3.2 WEth\_SetControllerMode**

*Service Name* WEth\_SetControllerMode

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEth.h

*Parameters (in)*

c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-33-1"></span>)

ACCESS.c

∗ Enable the Wireless Ethernet controller

shall raise the development error WETH\_E\_UNINIT.c

the development error WETH\_E\_INV\_CTRL\_IDX.c

ACCESS and return E\_NOT\_OK.c

<span id="page-34-0"></span>**8.3.3 WEth\_GetControllerMode**

*Service Name* WEth\_GetControllerMode

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* WEth.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType WEth\_GetControllerMode ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the state of the indexed controller

Eth\_ModeType\* CtrlModePtr

(WEth\_Init).c

**[SWS\_WEth\_00043]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00044]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00168]** dThe function shall check the access to the Wireless Ethernet controller. If the check fails, the function shall raise the production error WETH\_E\_

**[SWS\_WEth\_00045]** dCaveat: The function requires previous controller initialization

<span id="page-34-1"></span>**[SWS\_WEth\_00046] Definition of API function WEth\_GetControllerMode** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Wireless Ethernet Driver

*Parameters (out)* CtrlModePtr ETH\_MODE\_DOWN: the controller is disabled ETH\_MODE\_

**[SWS\_WEth\_00047]** dThe function shall read the current controller mode.c

35 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

ACTIVE: the controller is enabled

E\_NOT\_OK: controller mode could not be obtained

c

**[SWS\_WEth\_00048]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00049]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00050]** dIf development error detection is enabled: the function shall check the parameter CtrlModePtr for being valid. If the check fails, the function shall

**[SWS\_WEth\_00051]** dCaveat: The function requires previous controller initialization

*Parameters (in)* CtrlIdx Index of the controller within the context of the Wireless Ethernet Driver

*Parameters (out)* PhysAddrPtr Physical source address (MAC address) in network byte order.

**[SWS\_WEth\_00053]** dThe function shall read the source address used by the indexed

**[SWS\_WEth\_00054]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

36 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

*Description* Obtains the physical source address used by the indexed controller

<span id="page-35-1"></span>**[SWS\_WEth\_00052] Definition of API function WEth\_GetPhysAddr** d

shall raise the development error WETH\_E\_UNINIT.c

the development error WETH\_E\_INV\_CTRL\_IDX.c

(WEth\_Init).c

<span id="page-35-0"></span>**8.3.4 WEth\_GetPhysAddr**

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* WEth.h

c

controller.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* WEth\_GetPhysAddr

*Syntax* void WEth\_GetPhysAddr (

)

*Return value* void None

shall raise the development error WETH\_E\_UNINIT.c

uint8 CtrlIdx, uint8\* PhysAddrPtr

raise the development error WETH\_E\_PARAM\_POINTER.c

**[SWS\_WEth\_00055]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00056]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function shall

**[SWS\_WEth\_00057]** dCaveat: The function requires previous controller initialization

Driver

**[SWS\_WEth\_00139]** dThe function shall update the source address used by the in-

**[SWS\_WEth\_00140]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

37 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

CtrlIdx Index of the controller within the context of the Wireless Ethernet

PhysAddrPtr Pointer to memory containing the physical source address (MAC address) in network byte order.

<span id="page-36-1"></span>**[SWS\_WEth\_00151] Definition of API function WEth\_SetPhysAddr** d

const uint8\* PhysAddrPtr

the development error WETH\_E\_INV\_CTRL\_IDX.c

(WEth\_Init).c

<span id="page-36-0"></span>**8.3.5 WEth\_SetPhysAddr**

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* WEth.h

dexed controller.c

*Parameters (in)*

c

*Sync/Async* Synchronous

*Service Name* WEth\_SetPhysAddr

*Syntax* void WEth\_SetPhysAddr (

)

uint8 CtrlIdx,

*Reentrancy* Non Reentrant for the same CtrlId, reentrant for different

*Description* Sets the physical source address used by the indexed controller

shall raise the development error WETH\_E\_UNINIT.c

raise the development error WETH\_E\_PARAM\_POINTER.c

**[SWS\_WEth\_00141]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00142]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function shall

**[SWS\_WEth\_00143]** dCaveat: The function requires previous controller initialization

<span id="page-37-1"></span>**[SWS\_WEth\_00152] Definition of API function WEth\_UpdatePhysAddrFilter** d

filter.

*Description* Update the physical source address to/from the indexed context filter. If the Wireless Ethernet Controller is not capable to do the filtering, the software has to do this.

**[SWS\_WEth\_00150]** dThe function shall update the physical address receive filter of

**[SWS\_WEth\_00245]** dThe Wireless Ethernet driver module will receive a frame when the destination Address match the PhyAddrPtr passed here. (e.g matching can be

38 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

CtrlIdx Index of the context within the Wireless Ethernet Driver PhysAddrPtr Pointer to memory containing the physical destination address

Action Add or remove the address from the Wireless Ethernet controllers

E\_NOT\_OK: filter could not be changed

(MAC address) in network byte order. This is the multicast destination address of the layer 2 Ethernet packet.

the development error WETH\_E\_INV\_CTRL\_IDX.c

<span id="page-37-0"></span>**8.3.6 WEth\_UpdatePhysAddrFilter**

*Service Name* WEth\_UpdatePhysAddrFilter

)

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEth.h

the indexed controller.c

done via hash table or simple pattern matching)c

*Parameters (in)*

c

*Sync/Async* Synchronous

(WEth\_Init).c

raise the development error WETH\_E\_PARAM\_POINTER.c

*Syntax* Std\_ReturnType WEth\_UpdatePhysAddrFilter ( uint8 CtrlIdx,

*Reentrancy* Non Reentrant for the same CtrlId, reentrant for different

const uint8\* PhysAddrPtr, Eth\_FilterActionType Action

*Return value* Std\_ReturnType E\_OK: filter was successfully changed

Note: Underlying HW mechanism can be used if available. Otherwise the Ethernet

**[SWS\_WEth\_00246]** dIf the matching is positive, the upper layer shall be notified by

**[SWS\_WEth\_00164]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00165]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00166]** dIf development error detection is enabled the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function shall

**[SWS\_WEth\_00167]** dCaveat: The function requires previous controller initialization

**[SWS\_WEth\_00144]** dIf the physical source address (MAC address) is set to

**[SWS\_WEth\_00146]** dIf this API is used and the hardware does not support filtering,

**[SWS\_WEth\_00147]** dIf the physical source address (MAC address) is set to 00:00:00: 00:00:00, this shall reduce the filter to the controllers unique unicast MAC address and

39 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

driver needs to do this by software.

If the matching is negative, the frame shall be discarded.c

shall raise the development error WETH\_E\_UNINIT.c

the development error WETH\_E\_INV\_CTRL\_IDX.c

raise the development error WETH\_E\_PARAM\_POINTER.c

FF:FF:FF: FF:FF:FF, this shall completely open the filter.c

promiscuous mode shall be enabled during initialization.c

end promiscuous mode if it was turned on.c

calling RxIndication() callback.

(Eth\_Init).c

<span id="page-39-0"></span>**8.3.7 WEth\_ProvideTxBuffer**

*Service ID [hex]* 0x09

*Available via* WEth.h

*Status:* DRAFT

[ateTransmit](#page-45-2)

*Upstream requirements:* [SRS\\_Eth\\_00191](#page-12-3)

The value range for the buffer index shall be:

• 0x00 01 00 00 ... 0xFF FF FF FF: valid

*Parameters (out)*

c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* WEth\_ProvideTxBuffer

)

<span id="page-39-6"></span>**[SWS\_WEth\_00077] Definition of API function WEth\_ProvideTxBuffer** d

*Parameters (in)* CtrlIdx Index of the context within the Wireless Ethernet Driver

*Parameters (inout)* LenBytePtr In: desired length in bytes, out: granted length in bytes

BufPtr Pointer to the granted buffer

queues

requests

**[SWS\_WEth\_00078]** dThe function shall provide a transmit buffer resource. The Wireless Ethernet Driver shall lock the buffer until it receives a subsequent call of WEth\_

dThe returned buffer index value of type Eth\_BufIdxType shall be greater than 2<sup>16</sup>-1.

• 0x00 00 00 00 ... 0x00 00 FF FF: reserved for [TxHandleId](#page-45-7) of [WEth\\_Immedi-](#page-45-2)

Note: Constraining the buffer index is needed, since [TxHandleId](#page-45-7) of [WEth\\_Immedi](#page-45-2)[ateTransmit](#page-45-2) used for direct data provision (used as PDU-ID) and [BufIdxPtr](#page-39-5) of

40 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

Transmit service with the buffer index returned in the BufIdxPtr parameter.c

<span id="page-39-4"></span><span id="page-39-3"></span>Priority Priority value used for selection of different wireless transmit

<span id="page-39-5"></span>BufIdxPtr Index to the granted buffer resource. To be used for subsequent

BUFREQ\_E\_NOT\_OK: default error detected BUFREQ\_E\_BUSY: all buffers in use BUFREQ\_E\_OVFL: requested buffer too large

<span id="page-39-2"></span>Eth\_BufIdxType\* BufIdxPtr,

*Syntax* BufReq\_ReturnType WEth\_ProvideTxBuffer ( uint8 CtrlIdx, uint8 Priority,

> uint8\*\* BufPtr, uint16\* LenBytePtr

*Return value* BufReq\_ReturnType BUFREQ\_OK: success

*Description* Provides access to a transmit buffer of the specified controller

<span id="page-39-1"></span>**[SWS\_WEth\_00318] Value range of the returned buffer index**

[WEth\\_ProvideTxBuffer](#page-39-2) used for indirect data provision could overlap. EthIf need an unambiguous id (non-overlapping value range) that corresponds to a transmission request, to idenfy the affected tranmssion request for transmission confirmation via

dAll locked transmit buffers shall be released if the controller is disabled via WEth\_Set

<span id="page-40-0"></span>**[SWS\_WEth\_00280] Release all locked transmission buffer of an Ethernet con-**

dAll locked transmit buffers shall be released if the Rx/Tx communication of the indexed

**[SWS\_WEth\_00079]** dIf a buffer requested with WEth\_ProvideTxBuffer that is larger than the available buffer length, the buffer shall not be locked but return the available

**[SWS\_WEth\_00080]** dIf all available buffers are in use the component shall return

**[SWS\_WEth\_00081]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00082]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00083]** dIf development error detection is enabled: the function shall check the parameter BufIdxPtr for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00084]** dIf development error detection is enabled: the function shall check the parameter BufPtr for being valid. If the check fails, the function shall raise

41 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

EthIf\_TxConfirmation.

*Use instead:* [SWS\\_WEth\\_00280](#page-40-0)

**troller for wireless communication** *Status:* DRAFT

length and BUFREQ\_E\_OVFL.c

BUFREQ\_E\_BUSY.c

*Replaces:* [SWS\\_WEth\\_00137](#page-40-1) *Upstream requirements:* [SRS\\_Eth\\_00191](#page-12-3)

controller is disabled via WEth\_SetControllerMode.c

shall raise the development error WETH\_E\_UNINIT.c

the development error WETH\_E\_INV\_CTRL\_IDX.c

the development error WETH\_E\_PARAM\_POINTER.c

the development error WETH\_E\_PARAM\_POINTER.c

<span id="page-40-1"></span>**[SWS\_WEth\_00137]** *Status:* OBSOLETE

ControllerMode.c

**[SWS\_WEth\_00085]** dIf development error detection is enabled: the function shall check the parameter LenBytePtr for being valid. If the check fails, the function shall

**[SWS\_WEth\_00086]** dCaveat: The function requires previous controller initialization

CtrlIdx Index of the context within the Wireless Ethernet Driver

LenByte Data length in byte (802.11 Header + Body, not including FCS)

PhysAddrPtr Physical target address (MAC address) in network byte order

E\_NOT\_OK: transmission failed

raise the development error WETH\_E\_PARAM\_POINTER.c

<span id="page-41-2"></span>**[SWS\_WEth\_00087] Definition of API function WEth\_Transmit** d

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

BufIdx Index of the buffer resource FrameType Ethernet frame type

TxConfirmation Activates transmission confirmation

**[SWS\_WEth\_00088]** dThe function shall build the Ethernet header with the given physical target address (MAC address) and trigger the transmission of a previously filled

After transmission, the driver needs to release the allocated buffer. It is up to the implementation when the actual buffer release shall occur, e.g. within the context of the [WEth\\_TxConfirmation](#page-43-1), the [WEth\\_MainFunction](#page-55-4), or during the next [WEth\\_-](#page-39-2)

42 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

(WEth\_Init).c

<span id="page-41-0"></span>**8.3.8 WEth\_Transmit**

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEth.h

transmit buffer.c

[ProvideTxBuffer](#page-39-2).

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* WEth\_Transmit

*Syntax* Std\_ReturnType WEth\_Transmit (

*Return value* Std\_ReturnType E\_OK: success

*Description* Triggers transmission of a previously filled transmit buffer

)

<span id="page-41-1"></span>uint8 CtrlIdx,

uint16 LenByte,

dAll pending transmit buffers shall be released if the controller is disabled via WEth\_

<span id="page-42-0"></span>**[SWS\_WEth\_00281] Release all locked transmission buffer of an Ethernet con-**

dAll pending transmit buffers shall be released if the Rx/Tx communication of the in-

**[SWS\_WEth\_00090]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00091]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00092]** dIf development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00093]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function shall

**[SWS\_WEth\_00129]** dIf development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails,

**[SWS\_WEth\_00094]** dCaveat: The function requires previous buffer request (WEth\_

43 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

dexed controller is disabled via [WEth\\_SetControllerMode](#page-33-1).c

shall raise the development error WETH\_E\_UNINIT.c

the development error WETH\_E\_INV\_CTRL\_IDX.c

the development error WETH\_E\_INV\_PARAM.c

raise the development error WETH\_E\_PARAM\_POINTER.c

the function shall raise the development error WETH\_E\_INV\_MODE.c

<span id="page-42-1"></span>**[SWS\_WEth\_00138]** *Status:* OBSOLETE

SetControllerMode.c

ProvideTxBuffer).c

*Use instead:* [SWS\\_WEth\\_00281](#page-42-0)

**troller for wireless communication** *Status:* DRAFT

*Replaces:* [SWS\\_WEth\\_00138](#page-42-1) *Upstream requirements:* [SRS\\_Eth\\_00191](#page-12-3)

<span id="page-43-0"></span>**8.3.9 WEth\_TxConfirmation**

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* WEth.h

WEth\_Transmit service.c

c

Init).c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* WEth\_TxConfirmation

*Syntax* void WEth\_TxConfirmation (

*Description* Triggers frame transmission confirmation

shall raise the development error WETH\_E\_UNINIT.c

the development error WETH\_E\_INV\_CTRL\_IDX.c

)

<span id="page-43-1"></span>uint8 CtrlIdx

<span id="page-43-2"></span>**[SWS\_WEth\_00100] Definition of API function WEth\_TxConfirmation** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Wireless Ethernet Driver

<span id="page-43-3"></span>**[SWS\_WEth\_00101]** dThe function shall check all filled transmit buffers for successful transmission. The function issues transmit confirmation for each transmitted frame using the callback function EthIf\_TxConfirmation if requested by the previous call of

**[SWS\_WEth\_00102]** dIf transmission confirmation was enabled by a previous call to

**[SWS\_WEth\_00103]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00104]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00134]** dIf development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails,

**[SWS\_WEth\_00105]** dCaveat: The function requires previous initialization (WEth\_

44 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

WEth\_Transmit function the function shall release the buffer resource.c

the function shall raise the development error WETH\_E\_INV\_MODE.c

**[SWS\_WEth\_10063]** dThe module must ensure that within the interrupt/polling context of this function call, transmission parameters of the wireless channel for the current

buffer could be retrieved by the function WEth\_GetBufWTxParams.c

<span id="page-44-1"></span>**[SWS\_WEth\_00095] Definition of API function WEth\_Receive** d

Eth\_RxStatusType\* RxStatusPtr

*Parameters (in)* CtrlIdx Index of the context within the Wireless Ethernet Driver

*Parameters (out)* RxStatusPtr Indicates whether a frame has been received and if so, whether

**[SWS\_WEth\_00096]** dThe function shall read the next frame from the receive buffers. The function passes the received frame to the Ethernet interface using the callback function WEthIf\_RxIndication and indicates if there are more frames in the receive

**[SWS\_WEth\_00097]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00098]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00132]** dIf development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails,

45 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

the function shall raise the development error WETH\_E\_INV\_MODE.c

more frames are available or frames got lost.

uint8 CtrlIdx,

<span id="page-44-0"></span>**8.3.10 WEth\_Receive**

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Available via* WEth.h

c

buffers.c

*Service Name* WEth\_Receive

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void WEth\_Receive (

)

*Return value* void – *Description* Triggers frame reception.

shall raise the development error WETH\_E\_UNINIT.c

the development error WETH\_E\_INV\_CTRL\_IDX.c

**[SWS\_WEth\_00153]** dWhen calling the callback function WEthIf\_RxIndication broad-

**[SWS\_WEth\_00099]** dCaveat: The function requires previous controller initialization

**[SWS\_WEth\_10061]** dThe module must ensure that within the interrupt/polling context of this function call, reception parameters of the wireless channel for the current buffer

<span id="page-45-1"></span>**[SWS\_WEth\_91001] Definition of API function WEth\_ImmediateTransmit**

cast frames shall be indicated to the Ethernet Interface (see [\[9\]](#page-9-10)).c

could be retrieved by the function WEth\_GetBufWRxParams.c

<span id="page-45-0"></span>**8.3.11 WEth\_ImmediateTransmit**

*Upstream requirements:* [SRS\\_Eth\\_00173](#page-12-12)

*Service Name* WEth\_ImmediateTransmit (draft)

)

*Syntax* Std\_ReturnType WEth\_ImmediateTransmit ( uint8 CtrlIdx,

uint8 Priority,

*Reentrancy* Reentrant for different Tx handle ids and Ctrl indexes

**Tags:** atp.Status=draft

uint8\* PayloadPtr, uint16 PayloadLength

<span id="page-45-2"></span>Eth\_BufIdxType TxHandleId,

ListElemStructType\* HeaderListPtr,

Priority Ethernet frame VLAN-priority

*Description* Request transmission of an Ethernet frame, where each upper layer a header part as element

46 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

<span id="page-45-6"></span>PayloadLength Length of the payload

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

<span id="page-45-3"></span>CtrlIdx Index of the controller within the context of the Driver

<span id="page-45-5"></span>PayloadPtr Pointer to the payload of the Ethernet frame

<span id="page-45-7"></span>TxHandleId Unique transmit handle id provided by the Ethernet Interface, to

E\_NOT\_OK:Transmit request has been rejected.

<span id="page-45-4"></span>HeaderListPtr Pointer to first Ethernet frame header of a single linked list.

of a single linked list. All headers together with the payload form an entire Ethernet frame

identify the transmission request per physical Ethernet controller

*Status:* DRAFT

*Service ID [hex]* 0x26

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c

*Parameters (in)*

*Sync/Async* Synchronous

(WEth\_Init).c

d

E\_NOT\_OK: drop counter could not be obtained

shall denote an invalid value, e.g. if this counter is not available: 1. dot11STAStatistics TransmittedFragmentCount 2. dot11STAStatisticsGroupTransmittedFrameCount 3.

dot11STAStatisticsFailedCount 4. dot11STAStatisticsRetryCount 5. dot11STAStatisticsMultiple RetryCount 6. dot11STAStatisticsFrameDuplicateCount 7. dot11STAStatisticsRTSSuccess Count 8. dot11STAStatisticsRTSFailureCount 9. dot11STAStatisticsACKFailureCount 10. dot11STAStatisticsQosTransmittedFragmentCount 11. dot11STAStatisticsQosFailedCount 12. dot11STAStatisticsQosRetryCount 13. dot11STAStatisticsQosMultipleRetryCount 14.

dot11STAStatisticsQosFrameDuplicateCount 15. dot11STAStatisticsQosRTSSuccessCount 16. dot11STAStatisticsQosRTSFailureCount 17. dot11STAStatisticsQosACKFailureCount 18. dot11STAStatisticsQosReceivedFragmentCount 19. dot11STAStatisticsQosTransmittedFrame Count 20. dot11STAStatisticsQosDiscardedFrameCount 21. dot11STAStatisticsQosMPDUs ReceivedCount 22. dot11STAStatisticsQosRetriesReceivedCount 23. dot11STAStatistics ReceivedFragmentCount 24. dot11STAStatisticsGroupReceivedFrameCount 25. dot11STAStatisticsFCSErrorCount 26. dot11STAStatisticsTransmittedFrameCount 27. dot11STAStatisticsRSNAStatsCMACICVErrors 28. dot11STAStatisticsRSNAStats CMACReplays 29. dot11STAStatisticsRSNAStatsRobustMgmtCCMPReplays 30.

dot11STAStatisticsRSNAStatsTKIPICVErrors 31. dot11STAStatisticsRSNAStatsTKIPReplays 32. dot11STAStatisticsRSNAStatsCCMPDecryptErrors 33. dot11STAStatisticsRSNAStats CCMPReplays 34. dot11STAStatisticsTransmittedAMSDUCount 35. dot11STAStatisticsFailed AMSDUCount 36. dot11STAStatisticsRetryAMSDUCount 37. dot11STAStatisticsMultipleRetry AMSDUCount 38. dot11STAStatisticsAMSDUAckFailureCount 39. dot11STAStatisticsReceived AMSDUCount 40. dot11STAStatisticsTransmittedAMPDUCount 41. dot11STAStatistics TransmittedMPDUsInAMPDUCount 42. dot11STAStatisticsAMPDUReceivedCount 43. dot11STAStatisticsMPDUInReceivedAMPDUCount 44. dot11STAStatisticsAMPDUDelimiter CRCErrorCount 45. dot11STAStatisticsImplicitBARFailureCount 46. dot11STAStatisticsExplicit BARFailureCount 47. dot11STAStatisticsChannelWidthSwitchCount 48. dot11STAStatistics TwentyMHzFrameTransmittedCount 49. dot11STAStatisticsFortyMHzFrameTransmittedCount 50. dot11STAStatisticsTwentyMHzFrameReceivedCount 51. dot11STAStatisticsFortyMHz FrameReceivedCount 52. dot11STAStatisticsPSMPUTTGrantDuration 53. dot11STAStatistics

PSMPUTTUsedDuration 54. dot11STAStatisticsGrantedRDGUsedCount 55.

STBCCTSSuccessCount 63. dot11STAStatisticsSTBCCTSFailureCount 64.

Note: Only Counter32 values from the list Dot11STAStatisticsReportEntry in 802.11-

47 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

dot11STAStatisticsGrantedRDGUnusedCount 56. dot11STAStatisticsTransmittedFramesIn GrantedRDGCount 57. dot11STAStatisticsDualCTSSuccessCount 58. dot11STAStatisticsDual CTSFailureCount 59. dot11STAStatisticsRTSLSIGSuccessCount 60. dot11STAStatistics RTSLSIGFailureCount 61. dot11STAStatisticsBeamformingFrameCount 62. dot11STAStatistics

dot11STAStatisticsnonSTBCCTSSuccessCount 65. dot11STAStatisticsnonSTBCCTSFailure

<span id="page-46-0"></span>**8.3.12 WEth\_GetWEtherStats32**

*Service Name* WEth\_GetWEtherStats32

*Service ID [hex]* 0x15

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType WEth\_GetWEtherStats32 ( uint8 CtrlIdx, uint32\* WEtherStats

*Return value* Std\_ReturnType E\_OK: success

Count

*Available via* WEth.h

2012 (C.3) are supported.

c

<span id="page-46-1"></span>**[SWS\_WEth\_10070] Definition of API function WEth\_GetWEtherStats32** d

*Parameters (in)* CtrlIdx Index of the context within the Wireless Ethernet driver

*Description* Returns the following list according to IEEE 802.11-2012, where the maximal possible value

*Parameters (out)* WEtherStats List of values according to IEEE 802.11-2012

**[SWS\_WEth\_00234]** dThe function shall read a list of values from the indexed con-

**[SWS\_WEth\_00235]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00236]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00237]** dIf development error detection is enabled: the function shall check the parameter RxStats for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00238]** dThe function WEth\_GetWEthertStats32 shall be pre compile time configurable On/Off by the configuration parameter: WEthGetWEtherStatsApi.c

<span id="page-47-1"></span>**[SWS\_WEth\_10024] Definition of API function WEth\_GetWEtherStats64** d

*Parameters (in)* CtrlIdx Index of the context within the Wireless Ethernet driver

*Description* Returns the following list according to IEEE 802.11-2012, where the maximal possible value

48 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

E\_NOT\_OK: drop counter could not be obtained

shall denote an invalid value, e.g. if this counter is not available: 1. dot11STAStatistics TransmittedOctetsInAMSDUCount 2. dot11STAStatisticsReceivedOctetsInAMSDUCount 3. dot11STAStatisticsTransmittedOctetsInAMPDUCount 4. dot11STAStatisticsReceivedOctetsIn

AMPDUCount 5. dot11STAStatisticsTransmittedOctetsInGrantedRDGCount

*Parameters (out)* WEtherStats List of values according to IEEE 802.11-2012

troller according to [\[10\]](#page-9-11).c

shall raise the development error WETH\_E\_UNINIT.c

the development error WETH\_E\_INV\_CTRL\_IDX.c

the development error WETH\_E\_PARAM\_POINTER.c

*Syntax* Std\_ReturnType WEth\_GetWEtherStats64 ( uint8 CtrlIdx, uint64\* WEtherStats

*Return value* Std\_ReturnType E\_OK: success

<span id="page-47-0"></span>**8.3.13 WEth\_GetWEtherStats64**

*Service Name* WEth\_GetWEtherStats64

*Service ID [hex]* 0xe0

*Parameters (inout)* None

*Available via* WEth.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

Note: Only Counter64 values from the list Dot11STAStatisticsReportEntry in 802.11-

**[SWS\_WEth\_10026]** dThe function shall read a list of values from the indexed con-

**[SWS\_WEth\_10235]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_10236]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_10237]** dIf development error detection is enabled: the function shall check the parameter RxStats for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_10027]** dThe function WEth\_GetWEthertStats64 shall be pre compile time configurable On/Off by the configuration parameter: WEthGetWEtherStatsApi.c

CtrlIdx Index of the controller within the context of the Ethernet Driver

TrcvIdx Index of the transceiver on the destined bus RadioIdx Index of the Transceiver's Radio Module RegIds List of Index of the transceiver registers RegVals Value to be written into the indexed register

NumRegs Number of Registers/Values 5

49 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

<span id="page-48-1"></span>**[SWS\_WEth\_10028] Definition of API function WEth\_WriteTrcvRegs** d

2012 (C.3) are supported.

troller according to [\[10\]](#page-9-11).c

<span id="page-48-0"></span>**8.3.14 WEth\_WriteTrcvRegs**

*Service ID [hex]* 0x30

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* WEth\_WriteTrcvRegs

)

shall raise the development error WETH\_E\_UNINIT.c

the development error WETH\_E\_INV\_CTRL\_IDX.c

the development error WETH\_E\_PARAM\_POINTER.c

*Syntax* Std\_ReturnType WEth\_WriteTrcvRegs ( uint8 CtrlIdx, uint8 TrcvIdx, uint8 RadioIdx, const uint32\* RegIds, const uint32\* RegVals,

uint8 NumRegs

4

**[SWS\_WEth\_00059]** dThe function shall write the specified parameters in the transceivers registers for the indexed radio through a controller specific bus interface

**[SWS\_WEth\_00060]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00061]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00063]** dCaveat: The function requires previous controller initialization

**[SWS\_WEth\_10030]** dIf development error detection is enabled: the function shall check the parameter RegIds for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_10031]** dIf development error detection is enabled: the function shall check the parameter RegVals for being valid. If the check fails, the function shall raise

50 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

*Description* Configures a transceivers registers or triggers a function offered by the receiver

E\_NOT\_OK: Service denied

*Return value* Std\_ReturnType E\_OK: Service accepted

shall raise the development error WETH\_E\_UNINIT.c

the development error WETH\_E\_INV\_CTRL\_IDX.c

the development error WETH\_E\_PARAM\_POINTER.c

the development error WETH\_E\_PARAM\_POINTER.c

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEth.h

of the indexed controller.c

(WEth\_Init).c

c

<span id="page-50-0"></span>**8.3.15 WEth\_ReadTrcvRegs**

*Service ID [hex]* 0x31

*Parameters (inout)* None

*Available via* WEth.h

*Parameters (in)*

c

(WEth\_Init).c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* WEth\_ReadTrcvRegs

)

*Description* Reads a transceiver register

through the MII of the indexed controller.c

shall raise the development error WETH\_E\_UNINIT.c

the development error WETH\_E\_INV\_CTRL\_IDX.c

raise the development error WETH\_E\_PARAM\_POINTER.c

*Syntax* Std\_ReturnType WEth\_ReadTrcvRegs ( uint8 CtrlIdx, uint8 TrcvIdx, uint8 RadioIdx, const uint32\* RegIds, uint32\* RegValsPtr, uint8 NumRegs

<span id="page-50-1"></span>**[SWS\_WEth\_10032] Definition of API function WEth\_ReadTrcvRegs** d

CtrlIdx Index of the controller within the context of the Ethernet Driver

E\_NOT\_OK: Service denied

TrcvIdx Index of the transceiver on the destined bus RadioIdx Index of the Transceiver's Radio Module RegIds Array of Index of the transceiver registers

NumRegs Number of Registers/Values

**[SWS\_WEth\_00065]** dThe function shall read the specified transceiver register

**[SWS\_WEth\_00066]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

**[SWS\_WEth\_00067]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_00068]** dIf development error detection is enabled: the function shall check the parameter RegValPtr for being valid. If the check fails, the function shall

**[SWS\_WEth\_00070]** dCaveat: The function requires previous controller initialization

51 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

*Parameters (out)* RegValsPtr Value to be written into the indexed register

*Return value* Std\_ReturnType E\_OK: Service accepted

**[SWS\_WEth\_10034]** dIf development error detection is enabled: the function shall check the parameter RegIds for being valid. If the check fails, the function shall raise

**[SWS\_WEth\_10035]** dIf development error detection is enabled: the function shall check the parameter RegVals for being valid. If the check fails, the function shall raise

<span id="page-51-2"></span>**[SWS\_WEth\_10062] Definition of API function WEth\_GetBufWRxParams** d

[const WEth\\_BufWRxParamIdType\\*](#page-31-3) RxParamIds,

CtrlIdx Index of the Ethernet controller

*Description* Read out values related to the receive direction for a received packet. For example, this could

dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the develop-

**[SWS\_WEth\_10040]** dIf development error detection is enabled: the function shall check the parameter CtrlId for being valid. If the check fails, the function shall raise the

52 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

RxParamIds IDs of the Parameter that are requested

NumParams Number of Parameters that are requested

E\_NOT\_OK: failed reading parameters

be RSSI or Channel belonging to one single packet.This API is valid only within the context of

the development error WETH\_E\_PARAM\_POINTER.c

the development error WETH\_E\_PARAM\_POINTER.c

*Syntax* Std\_ReturnType WEth\_GetBufWRxParams ( uint8 CtrlIdx,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the Parameters requested

*Return value* Std\_ReturnType E\_OK: success

WEth\_Receive

*Upstream requirements:* [SRS\\_BSW\\_00487](#page-12-13)

development error WETH\_E\_INV\_CTRL\_ID.c

<span id="page-51-0"></span>**8.3.16 WEth\_GetBufWRxParams**

*Service Name* WEth\_GetBufWRxParams

)

*Service ID [hex]* 0x34

*Parameters (inout)* None

*Available via* WEth.h

ment error WETH\_E\_UNINIT.c

<span id="page-51-1"></span>**[SWS\_WEth\_10039]**

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**[SWS\_WEth\_10041]** dIf development error detection is enabled: the function shall check the parameter RxParamIds for being valid. If the check fails, the function shall

**[SWS\_WEth\_10042]** dIf development error detection is enabled: the function shall check the parameter ParamValues for being valid. If the check fails, the function shall

<span id="page-52-2"></span>**[SWS\_WEth\_10044] Definition of API function WEth\_GetBufWTxParams** d

[const WEth\\_BufWTxParamIdType\\*](#page-31-4) TxParamIds,

CtrlIdx Index of the Ethernet controller

TxParamIds IDs of the Parameter that are requested

*Description* Read out values related to the transmit direction for a transmitted packet. This API is valid only

dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the develop-

**[SWS\_WEth\_10047]** dIf development error detection is enabled: the function shall check the parameter CtrlId for being valid. If the check fails, the function shall raise the

53 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

NumParams Number of Parameters that are requested

E\_NOT\_OK: failed reading parameters

raise the development error WETH\_E\_PARAM\_POINTER.c

raise the development error WETH\_E\_PARAM\_POINTER.c

*Syntax* Std\_ReturnType WEth\_GetBufWTxParams ( uint8 CtrlIdx,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the Parameters requested

within the context of WEth\_TxConfirmation.

*Return value* Std\_ReturnType E\_OK: success

<span id="page-52-0"></span>**8.3.17 WEth\_GetBufWTxParams**

*Service Name* WEth\_GetBufWTxParams

)

*Service ID [hex]* 0x35

*Parameters (inout)* None

*Available via* WEth.h

ment error WETH\_E\_UNINIT.c

*Upstream requirements:* [SRS\\_BSW\\_00487](#page-12-13)

development error WETH\_E\_INV\_CTRL\_ID.c

<span id="page-52-1"></span>**[SWS\_WEth\_10046]**

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**[SWS\_WEth\_10048]** dIf development error detection is enabled: the function shall check the parameter TxParamIds for being valid. If the check fails, the function shall

**[SWS\_WEth\_10049]** dIf development error detection is enabled: the function shall check the parameter ParamValues for being valid. If the check fails, the function shall

<span id="page-53-1"></span>**[SWS\_WEth\_10051] Definition of API function WEth\_SetBufWTxParams**

[const WEth\\_BufWTxParamIdType\\*](#page-31-4) TxParamIds,

CtrlIdx Index of the Ethernet controller BufIdx Index of the buffer resource

*Description* Set values related to the transmit direction for a specific buffer (packet to be sent). For example,

**[SWS\_WEth\_10053]** dIf development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function

54 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

shall raise the development error WETH \_E\_NOT\_INITIALIZED.c

TxParamIds IDs of the Parameter that are provided to the transmit radio ParamValues Values of the Parameters that are provided to the transmit radio

NumParams Number of Parameters that are provided to the transmit radio

E\_NOT\_OK: failed setting parameter

this can be the desired transmit power or the channel belonging to one single packet.

raise the development error WETH\_E\_PARAM\_POINTER.c

raise the development error WETH\_E\_PARAM\_POINTER.c

*Syntax* Std\_ReturnType WEth\_SetBufWTxParams ( uint8 CtrlIdx,

uint8 NumParams

*Return value* Std\_ReturnType E\_OK: success

Eth\_BufIdxType BufIdx,

const uint32\* ParamValues,

<span id="page-53-0"></span>**8.3.18 WEth\_SetBufWTxParams**

*Upstream requirements:* [SRS\\_V2X\\_00245](#page-13-3)

*Service Name* WEth\_SetBufWTxParams

)

*Service ID [hex]* 0x36

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEth.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

**[SWS\_WEth\_10054]** dIf development error detection is enabled: the function shall check the parameter CtrlId for being valid. If the check fails, the function shall raise the

**[SWS\_WEth\_10055]** dIf development error detection is enabled: the function shall check the parameter BufId for being valid. If the check fails, the function shall raise the

**[SWS\_WEth\_10056]** dIf development error detection is enabled: the function shall check the parameter TxParamIds for being valid. If the check fails, the function shall

**[SWS\_WEth\_10057]** dIf development error detection is enabled: the function shall check the parameter ParamValues for being valid. If the check fails, the function shall

**[SWS\_WEth\_00106] Definition of API function WEth\_GetVersionInfo** d

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

**[SWS\_WEth\_00136]** dIf development error detection is enabled: the function shall check the parameter VersionInfoPtr for being valid. If the check fails, the function shall

55 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

development error WETH\_E\_INV\_CTRL\_ID.c

development error WETH\_E\_INV\_PARAM.c

<span id="page-54-0"></span>**8.3.19 WEth\_GetVersionInfo**

*Service ID [hex]* 0x0d

*Return value* None

*Available via* WEth.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* WEth\_GetVersionInfo

*Syntax* void WEth\_GetVersionInfo (

*Description* Returns the version information of this module

raise the development error WETH\_E\_PARAM\_POINTER.c

)

raise the development error WETH\_E\_PARAM\_POINTER.c

raise the development error WETH\_E\_PARAM\_POINTER.c

<span id="page-55-0"></span>**8.3.20 WEth\_TriggerPriorityQueueTransmit**

*Service Name* WEth\_TriggerPriorityQueueTransmit

)

*Service ID [hex]* 0x37

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEth.h

<span id="page-55-1"></span>**8.4 Callback notifications**

<span id="page-55-2"></span>**8.5 Scheduled functions**

*Service Name* WEth\_MainFunction

*Syntax* void WEth\_MainFunction ( void )

<span id="page-55-3"></span>**8.5.1 WEth\_MainFunction**

*Service ID [hex]* 0x0a

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType WEth\_TriggerPriorityQueueTransmit (

uint8 CtrlIdx, uint8 PriorityQueue, uint8 MaxTxPower

*Return value* Std\_ReturnType E\_OK: success

queue.

**mit** d

<span id="page-55-5"></span>**[SWS\_WEth\_10071] Definition of API function WEth\_TriggerPriorityQueueTrans-**

PriorityQueue Index of the Priority Queue

*Description* Triggers transmission of a previously filled transmit buffer that is waiting in a software priority

The Wireless Ethernet Driver does not provide any callback functions.

**[SWS\_WEth\_00171] Definition of scheduled function WEth\_MainFunction** d

<span id="page-55-4"></span>5

56 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

CtrlIdx Index of the context within the Wireless Ethernet Driver

E\_NOT\_OK: transmission failed

MaxTxPower Limit the Power of the packet in the Priority Queue

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

out. Triggered by previous <EthDrv>\_SetController Mode call. Can directly be called within the trigger

issues reception indications in polling mode.

received by the indexed controller

polling mode. It checks also for transceiver state

4 *Description* Support for indirect transmissions (extended frame timing constraints) and mechanisms for

CtrlModeIndication when the controller mode changed.

In this chapter, all external interfaces required from other modules are listed.

*API Function Header File Description*

This chapter defines all external interfaces, which are required to fulfill the core func-

<span id="page-56-2"></span>**[SWS\_WEth\_00119] Definition of mandatory interfaces required by module WEth**

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

EthIf\_CtrlModeIndication EthIf.h Called asynchronously when mode has been read

EthIf\_GetVersionInfo EthIf.h Returns the version information of this module EthIf\_MainFunctionRx SchM\_EthIf.h The function checks for new received frames and

EthIf\_MainFunctionTx SchM\_EthIf.h The function issues transmission confirmations in

EthIf\_RxIndication EthIf.h Receive indication of an Ethernet frame which was

57 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

EthIf\_TxConfirmation EthIf.h Confirms frame transmission by the indexed

functions.

changes.

controller

*Available via* SchM\_WEth.h

<span id="page-56-0"></span>**8.6 Expected interfaces**

<span id="page-56-1"></span>**8.6.1 Mandatory Interfaces**

tionality of the module.

c

d

c

channel selection when using multiple channels. Used for polling state changes. Calls EthIf\_

This chapter defines all external interfaces, which are required to fulfill an optional

**[SWS\_WEth\_00120] Definition of optional interfaces requested by module WEth**

58 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

The Wireless Ethernet Driver does not use configurable interfaces.

<span id="page-57-0"></span>**8.6.2 Optional Interfaces**

functionality of the module.

<span id="page-57-1"></span>**8.6.3 Configurable interfaces**

d

c

The Wireless Ethernet Driver will interact with Ethernet Interface in the same way as

59 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

the Ethernet Driver, see sequence diagrams in [\[9,](#page-9-10) SWS Ethernet Interface].

<span id="page-58-0"></span>**9 Sequence diagrams**

<span id="page-59-0"></span>**10 Configuration specification**

ule.

<span id="page-59-2"></span>**10.1.1 Variants**

No content.

<span id="page-59-3"></span>**10.2 WEth**

**Included Containers**

c

**Module Name** WEth

**Post-Build Variant Support** true

Chapter 10.1 specifies the structure (containers) and the parameters of the WEth mod-

**[SWS\_WEth\_00040]** dThe Wireless Ethernet Driver module shall reject configurations

Chapter 10.2 specifies additionally published information of the WEth module.

<span id="page-59-1"></span>**10.1 Containers and configuration parameters**

The following chapters summarize all configuration parameters.

**[ECUC\_WEth\_00037] Definition of EcucModuleDef WEth** d

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the WEth (Wireless Ethernet Driver) module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[WEthConfigSet](#page-60-1) 1 This container contains the configuration parameters and sub

60 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

[WEthGeneral](#page-68-1) 1 General configuration of Wireless Ethernet Driver module.

<span id="page-59-4"></span>containers of the AUTOSAR WEth module.

with partition mappings, which are not supported by the implementation.c

**[ECUC\_WEth\_00015] Definition of EcucParamConfContainerDef WEthConfigSet**

61 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-60-1"></span>AUTOSAR WEth module.

[WEthCtrlConfig](#page-62-1) 1..\* Configuration of the individual controller

**Container Name Multiplicity Scope / Dependency**

<span id="page-60-0"></span>**10.3 WEthConfigSet**

**Container Name** WEthConfigSet

**Parent Container** [WEth](#page-59-4)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

d

c

EcucIntegerParamDef

WETH\_E\_ACCESS: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthCtrlPhyAddress: EcucStringParamDef regularExpression = ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

min = 0

min = 0 max = 255

lowerMultiplicity = 0 upperMultiplicity = 1 maxLength = 17 minLength = 17

<span id="page-61-0"></span>**10.4 WEthCtrlConfig**

WEthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthConfigSet: EcucParamConfContainerDef

+container

+subContainer

d

WEth: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

> WEthCtrlIdx: EcucIntegerParamDef

> EcucIntegerParamDef

WEthTxBufTotal: EcucIntegerParamDef

WEthDemEventParameterRefs: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

WEthCtrlEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

min = 0 max = 65535 defaultValue = 0

WEthCtrlEnableEgressHardwareSupportedDataTransfer: EcucBooleanParamDef

WEthCtrEgressHardwareSupportedDataTransferThreshold: EcucIntegerParamDef

**Figure 10.1: WEthCtrlConfig**

<span id="page-61-1"></span>**[ECUC\_WEth\_00006] Definition of EcucParamConfContainerDef WEthCtrlConfig**

62 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

symbolicNameValue = true WEthCtrlRxBufLenByte:

+parameter

max = 1522 WEthRxBufTotal: EcucIntegerParamDef

+parameter

+reference

+destination

max = 1522 WEthCtrlTxBufLenByte:

+parameter

min = 0 max = 255 withAuto = true

min = 0

+parameter

+parameter

+parameter

+subContainer

+parameter

+parameter

+reference

min = 0 max = 255

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

<span id="page-62-0"></span>can be extended by vendor-specific error references.

<span id="page-62-1"></span>**Container Name** WEthCtrlConfig **Parent Container** [WEthConfigSet](#page-60-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

*Status:* DRAFT

c

d

**Description** Configuration of the individual controller

**Container Name Multiplicity Scope / Dependency**

**wareSupportedDataTransferThreshold**

**Parent Container** [WEthCtrlConfig](#page-62-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 65535

**Parameter Name Multiplicity ECUC ID**

[WEthCtrEgressHardwareSupportedDataTransferThreshold](#page-62-0) 1 [\[ECUC\\_WEth\\_00041\]](#page-62-2) [WEthCtrlEnableEgressHardwareSupportedDataTransfer](#page-63-0) 1 [\[ECUC\\_WEth\\_00040\]](#page-63-1) [WEthCtrlIdx](#page-63-2) 1 [\[ECUC\\_WEth\\_00007\]](#page-63-3) [WEthCtrlPhyAddress](#page-64-0) 0..1 [\[ECUC\\_WEth\\_00020\]](#page-64-1) [WEthCtrlRxBufLenByte](#page-64-2) 1 [\[ECUC\\_WEth\\_00008\]](#page-64-3) [WEthCtrlTxBufLenByte](#page-65-0) 1 [\[ECUC\\_WEth\\_00009\]](#page-65-1) [WEthRxBufTotal](#page-65-2) 1 [\[ECUC\\_WEth\\_00013\]](#page-65-3) [WEthTxBufTotal](#page-65-4) 1 [\[ECUC\\_WEth\\_00014\]](#page-65-5) [WEthCtrlEcucPartitionRef](#page-66-1) 0..1 [\[ECUC\\_WEth\\_00039\]](#page-66-2)

[WEthDemEventParameterRefs](#page-66-3) 0..1 Container for the references to DemEventParameter elements

<span id="page-62-2"></span>**[ECUC\_WEth\_00041] Definition of EcucIntegerParamDef WEthCtrEgressHard-**

**Description** WEthCtrEgressHardwareSupportedDataTransferThreshold define a threshold in bytes,

5

63 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

supported instruction (e.g. DMA) or via CPU copying process.

the corresponding egress queue (e.g. via DMA instruction).

if data, which is requested to be transmitted, shall be transferred with an hardware

If given data length for transmission exceeds the configured threshold, then the WEth driver shall initiate a hardware supported data transfer from the given source address(es) to the used egress queue entry (e.g. via DMA instruction). Otherwise the WEth driver shall perform a CPU driven copy of data to the used egress queue entry to

**Parameter Name** WEthCtrEgressHardwareSupportedDataTransferThreshold

**Tags:** atp.Status=draft

4

<span id="page-63-1"></span>**[ECUC\_WEth\_00040] Definition of EcucBooleanParamDef WEthCtrlEnable**

**Description** WEth driver shall use hardware supported data transfer form the upper layers to the corresponding egress queue (e.g. via DMA instruction) true: hardware supported data transfer is enabled false: hardware supported data transfer is disabled

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-63-2"></span>**Post-build time** –

<span id="page-63-3"></span>**[ECUC\_WEth\_00007] Definition of EcucIntegerParamDef WEthCtrlIdx** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

64 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

**Description** Specifies the instance ID of the configured controller.

**Link time** –

**Post-build time** –

**Parameter Name** WEthCtrlEnableEgressHardwareSupportedDataTransfer

<span id="page-63-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**EgressHardwareSupportedDataTransfer**

**Parent Container** [WEthCtrlConfig](#page-62-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** WEthCtrlIdx **Parent Container** [WEthCtrlConfig](#page-62-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

*Status:* DRAFT

c

d

c

4

<span id="page-64-1"></span>**[ECUC\_WEth\_00020] Definition of EcucStringParamDef WEthCtrlPhyAddress** d

**Description** Specifies the unique 48-bit physical address (MAC address) of the controller in network

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-64-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-64-3"></span>**[ECUC\_WEth\_00008] Definition of EcucIntegerParamDef WEthCtrlRxBufLenByte**

65 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

**Description** Limits the maximum receive buffer length (frame length) in bytes.

withAuto = true

<span id="page-64-0"></span>byte order.

**Scope / Dependency** scope: ECU

**Parameter Name** WEthCtrlPhyAddress **Parent Container** [WEthCtrlConfig](#page-62-1)

**Type** EcucStringParamDef

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Multiplicity** 0..1

**Default value** – **Length** 17-17

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 1522 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** WEthCtrlRxBufLenByte **Parent Container** [WEthCtrlConfig](#page-62-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

d

c

<span id="page-65-1"></span>**[ECUC\_WEth\_00009] Definition of EcucIntegerParamDef WEthCtrlTxBufLenByte**

<span id="page-65-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-65-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-65-4"></span>**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Description** Limits the maximum transmit buffer length (frame length) in bytes.

<span id="page-65-3"></span>**[ECUC\_WEth\_00013] Definition of EcucIntegerParamDef WEthRxBufTotal** d

<span id="page-65-5"></span>**[ECUC\_WEth\_00014] Definition of EcucIntegerParamDef WEthTxBufTotal** d

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

66 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

d

c

c

**Parameter Name** WEthCtrlTxBufLenByte **Parent Container** [WEthCtrlConfig](#page-62-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 1522 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** WEthRxBufTotal **Parent Container** [WEthCtrlConfig](#page-62-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** WEthTxBufTotal **Parent Container** [WEthCtrlConfig](#page-62-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Description** Configures the number of receive buffers.

**Description** Configures the number of transmit buffers.

4

<span id="page-66-2"></span>**[ECUC\_WEth\_00039] Definition of EcucReferenceDef WEthCtrlEcucPartitionRef**

**Description** Maps the Wireless Ethernet controller to zero or one ECUC partitions. The ECUC

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_WEth\_00016] Definition of EcucParamConfContainerDef WEthDemEvent**

**Description** Container for the references to DemEventParameter elements which shall be invoked

67 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

vendor-specific error references.

[WETH\\_E\\_ACCESS](#page-67-0) 0..1 [\[ECUC\\_WEth\\_00017\]](#page-67-1)

**Parameter Name Multiplicity ECUC ID**

<span id="page-66-3"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

driver is mapped to.

**Scope / Dependency** scope: local

**Parameter Name** WEthCtrlEcucPartitionRef

**Type** Reference to EcucPartition

<span id="page-66-0"></span>**10.5 WEthDemEventParameterRefs**

**Container Name** WEthDemEventParameterRefs

**Parent Container** [WEthCtrlConfig](#page-62-1)

**Parent Container** [WEthCtrlConfig](#page-62-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**ParameterRefs** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

**Post-build time** X VARIANT-POST-BUILD

<span id="page-66-1"></span>partition referenced is a subset of the ECUC partitions where the Wireless Ethernet

<span id="page-67-1"></span>**[ECUC\_WEth\_00017] Definition of EcucReferenceDef WETH\_E\_ACCESS** d

<span id="page-67-0"></span>access failed" has occured.

**Type** Symbolic name reference to DemEventParameter

**Description** Reference to the DemEventParameter which shall be issued when the error "Controller

68 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** WETH\_E\_ACCESS

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [WEthDemEventParameterRefs](#page-66-3)

c

c

WEthDevErrorDetect: EcucBooleanParamDef defaultValue = false

WEthIndex: EcucIntegerParamDef

WEthGetWEtherStatsApi: EcucBooleanParamDef

WEthMainFunctionPeriod: EcucFloatParamDef

min = 0 max = 255

min = 0 max = INF

+parameter

+parameter

+parameter

+reference

**Description** General configuration of Wireless Ethernet Driver module.

**Container Name** WEthGeneral **Parent Container** [WEth](#page-59-4)

**Configuration Parameters**

+parameter

+parameter

+parameter

WEthVersionInfoApi: EcucBooleanParamDef defaultValue = false

WEthEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-68-1"></span>**Figure 10.2: WEthGeneral**

**[ECUC\_WEth\_00001] Definition of EcucParamConfContainerDef WEthGeneral** d

69 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

WEthUpdatePhysAddrFilter: EcucBooleanParamDef defaultValue = false

<span id="page-68-0"></span>**10.6 WEthGeneral**

WEth: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthGeneral: EcucParamConfContainerDef

+container

AUTOSAR CP R24-11

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

**Included Parameters**

**No Included Containers**

**Parameter Name** WEthDevErrorDetect **Parent Container** [WEthGeneral](#page-68-1)

**Type** EcucBooleanParamDef

**Parameter Name** WEthGetWEtherStatsApi

**Type** EcucBooleanParamDef

**Parent Container** [WEthGeneral](#page-68-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

d

c

**Api** d

**Parameter Name Multiplicity ECUC ID**

[WEthDevErrorDetect](#page-69-0) 1 [\[ECUC\\_WEth\\_00003\]](#page-69-1) [WEthGetWEtherStatsApi](#page-69-2) 1 [\[ECUC\\_WEth\\_00036\]](#page-69-3) [WEthIndex](#page-70-0) 1 [\[ECUC\\_WEth\\_00018\]](#page-70-1) [WEthMainFunctionPeriod](#page-70-2) 1 [\[ECUC\\_WEth\\_00022\]](#page-70-3) [WEthUpdatePhysAddrFilter](#page-71-0) 1 [\[ECUC\\_WEth\\_00019\]](#page-71-1) [WEthVersionInfoApi](#page-71-2) 1 [\[ECUC\\_WEth\\_00004\]](#page-71-3) [WEthEcucPartitionRef](#page-71-4) 0..\* [\[ECUC\\_WEth\\_00038\]](#page-71-5)

<span id="page-69-1"></span>**[ECUC\_WEth\_00003] Definition of EcucBooleanParamDef WEthDevErrorDetect**

<span id="page-69-0"></span>**Pre-compile time** X All Variants

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF. • true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-69-3"></span>**[ECUC\_WEth\_00036] Definition of EcucBooleanParamDef WEthGetWEtherStats**

**Description** Enables / Disables WEth\_GetWEtherStats\_32 and WEth\_GetWEtherStats\_64 API.

**Link time** –

**Post-build time** –

5

70 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

<span id="page-69-2"></span>**Pre-compile time** X All Variants

4

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Link time** –

**Post-build time** –

<span id="page-70-3"></span>**[ECUC\_WEth\_00022] Definition of EcucFloatParamDef WEthMainFunctionPeriod**

<span id="page-70-2"></span>Ethernet driver does not require this information but the BSW scheduler.

**Pre-compile time** X All Variants

**Description** Specifies the period of main function WEth\_MainFunction in seconds. Wireless

**Link time** –

**Post-build time** –

71 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

**Pre-compile time** X All Variants

<span id="page-70-1"></span>**[ECUC\_WEth\_00018] Definition of EcucIntegerParamDef WEthIndex** d

<span id="page-70-0"></span>have the Id 0.

**Scope / Dependency** scope: local

**Parameter Name** WEthIndex **Parent Container** [WEthGeneral](#page-68-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** WEthMainFunctionPeriod

**Parent Container** [WEthGeneral](#page-68-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

d

c

<span id="page-71-1"></span>**[ECUC\_WEth\_00019] Definition of EcucBooleanParamDef WEthUpdatePhysAddr**

<span id="page-71-0"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-71-2"></span>**Post-build time** –

<span id="page-71-3"></span>**[ECUC\_WEth\_00004] Definition of EcucBooleanParamDef WEthVersionInfoApi** d

**Pre-compile time** X All Variants

**Link time** –

<span id="page-71-4"></span>**Post-build time** –

<span id="page-71-5"></span>**[ECUC\_WEth\_00038] Definition of EcucReferenceDef WEthEcucPartitionRef** d

**Description** Maps the Wireless Ethernet driver to zero or multiple ECUC partitions to make the modules API available in this partition.

**Link time** –

**Post-build time** –

5

72 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Enables/Disables optional API WEth\_UpdatePhysAddrFilter.

**Filter** d

c

c

**Parameter Name** WEthUpdatePhysAddrFilter

**Type** EcucBooleanParamDef

**Parent Container** [WEthGeneral](#page-68-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** WEthVersionInfoApi **Parent Container** [WEthGeneral](#page-68-1)

**Type** EcucBooleanParamDef

**Parameter Name** WEthEcucPartitionRef **Parent Container** [WEthGeneral](#page-68-1)

**Type** Reference to EcucPartition

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Description** Enables / Disables version info API.

4

**[SWS\_WEth\_CONSTR\_00242]** dIf WEthEcucPartitionRef references one or more ECUC partitions, WEthCtrlEcucPartitionRef shall have a multiplicity of one and ref-

73 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

**Link time** – **Post-build time** –

**Scope / Dependency** scope: ECU

erence one of these ECUC partitions as well.c

c

<span id="page-73-0"></span>**A Change history of AUTOSAR traceable items**

SupportedDataTransfer

[\[SWS\\_WEth\\_00256\]](#page-21-5) Call of EthIf\_TxConfirmation with result set to E\_NOT\_OK

[\[SWS\\_WEth\\_00310\]](#page-16-2) Precondition checks for transmission request with indirect data provision [\[SWS\\_WEth\\_00313\]](#page-17-1) Precondition checks for transmission request with direct data provision

**Table A.1: Added Specification Items in R24-11**

74 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

TransferThreshold

communication

communication

transmit request

FALSE

TRUE

transmit request and

transmit request and

[\[SWS\\_WEth\\_00318\]](#page-39-1) Value range of the returned buffer index [\[SWS\\_WEth\\_91000\]](#page-26-6) Definiton of runtime errors in module WEth

request has been finalized

[\[SWS\\_WEth\\_91001\]](#page-45-1) Definition of API function WEth\_ImmediateTransmit

**TOSAR Release R24-11**

**Number Heading**

[\[ECUC\\_WEth\\_00040\]](#page-63-1)

[\[ECUC\\_WEth\\_00041\]](#page-62-2)

[\[SWS\\_WEth\\_00280\]](#page-40-0)

[\[SWS\\_WEth\\_00281\]](#page-42-0)

[\[SWS\\_WEth\\_00314\]](#page-18-0)

[\[SWS\\_WEth\\_00315\]](#page-18-1)

[\[SWS\\_WEth\\_00316\]](#page-19-0)

[\[SWS\\_WEth\\_00317\]](#page-20-0)

<span id="page-73-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-73-1"></span>**A.1 Traceable item history of this document according to AU-**

Definition of EcucBooleanParamDef WEthCtrlEnableEgressHardware

Definition of EcucIntegerParamDef WEthCtrEgressHardwareSupportedData

Release all locked transmission buffer of an Ethernet controller for wireless

Release all locked transmission buffer of an Ethernet controller for wireless

Evaluation of an Ethernet frame given with [WEth\\_ImmediateTransmit](#page-45-2)

Construction of an Ethernet frame given with [WEth\\_ImmediateTransmit](#page-45-2)

[WEthCtrlEnableEgressHardwareSupportedDataTransfer](#page-63-0) is set to

Construction of an Ethernet frame given with [WEth\\_ImmediateTransmit](#page-45-2)

[WEthCtrlEnableEgressHardwareSupportedDataTransfer](#page-63-0) is set to

Handling if a hardware supported data transfer for a specific transmission

<span id="page-74-0"></span>**A.1.2 Changed Specification Items in R24-11**

[\[ECUC\\_WEth\\_00006\]](#page-61-1) Definition of EcucParamConfContainerDef WEthCtrlConfig

[\[ECUC\\_WEth\\_00038\]](#page-71-5) Definition of EcucReferenceDef WEthEcucPartitionRef

[\[ECUC\\_WEth\\_00007\]](#page-63-3) Definition of EcucIntegerParamDef WEthCtrlIdx

[\[SWS\\_WEth\\_00016\]](#page-25-3) Definiton of development errors in module WEth [\[SWS\\_WEth\\_00026\]](#page-29-1) Definition of imported datatypes of module WEth [\[SWS\\_WEth\\_00041\]](#page-33-2) Definition of API function WEth\_SetControllerMode [\[SWS\\_WEth\\_00046\]](#page-34-1) Definition of API function WEth\_GetControllerMode

[\[SWS\\_WEth\\_00052\]](#page-35-1) Definition of API function WEth\_GetPhysAddr [\[SWS\\_WEth\\_00077\]](#page-39-6) Definition of API function WEth\_ProvideTxBuffer

[\[SWS\\_WEth\\_00100\]](#page-43-2) Definition of API function WEth\_TxConfirmation

[\[SWS\\_WEth\\_00151\]](#page-36-1) Definition of API function WEth\_SetPhysAddr

<span id="page-74-1"></span>**A.1.3 Deleted Specification Items in R24-11**

[\[SWS\\_WEth\\_00152\]](#page-37-1) Definition of API function WEth\_UpdatePhysAddrFilter [\[SWS\\_WEth\\_10024\]](#page-47-1) Definition of API function WEth\_GetWEtherStats64 [\[SWS\\_WEth\\_10028\]](#page-48-1) Definition of API function WEth\_WriteTrcvRegs [\[SWS\\_WEth\\_10032\]](#page-50-1) Definition of API function WEth\_ReadTrcvRegs [\[SWS\\_WEth\\_10044\]](#page-52-2) Definition of API function WEth\_GetBufWTxParams [\[SWS\\_WEth\\_10051\]](#page-53-1) Definition of API function WEth\_SetBufWTxParams [\[SWS\\_WEth\\_10062\]](#page-51-2) Definition of API function WEth\_GetBufWRxParams [\[SWS\\_WEth\\_10070\]](#page-46-1) Definition of API function WEth\_GetWEtherStats32

[\[SWS\\_WEth\\_10071\]](#page-55-5) Definition of API function WEth\_TriggerPriorityQueueTransmit

**Table A.2: Changed Specification Items in R24-11**

75 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

[\[SWS\\_WEth\\_00087\]](#page-41-2) Definition of API function WEth\_Transmit [\[SWS\\_WEth\\_00095\]](#page-44-1) Definition of API function WEth\_Receive

**Number Heading**

[\[SWS\\_WEth\\_00101\]](#page-43-3) [\[SWS\\_WEth\\_00137\]](#page-40-1) [\[SWS\\_WEth\\_00138\]](#page-42-1)

none

At most one Transmission buffer with no priority per [WEthCtrlConfig](#page-62-1)

**Table A.3: Added Constraints in R24-11**

**Table A.4: Deleted Constraints in R24-11**

<span id="page-75-3"></span>**A.2 Traceable item history of this document according to AU-**

76 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

A transmission buffer with no priority configured shall be handled with lowest priority

<span id="page-75-0"></span>**A.1.4 Added Constraints in R24-11**

<span id="page-75-1"></span>**A.1.5 Changed Constraints in R24-11**

<span id="page-75-2"></span>**A.1.6 Deleted Constraints in R24-11**

**TOSAR Release R23-11**

<span id="page-75-4"></span>**A.2.1 Added Specification Items in R23-11**

**Number Heading**

[SWS\_WEth\_- CONSTR\_- 00241]

**Number Heading**

[\[SWS\\_WEth\\_-](#page-21-2) [CONSTR\\_-](#page-21-2) [00311\]](#page-21-2)

[\[SWS\\_WEth\\_-](#page-21-3) [CONSTR\\_-](#page-21-3) [00312\]](#page-21-3)

none

none

<span id="page-76-0"></span>**A.2.2 Changed Specification Items in R23-11**

<span id="page-76-1"></span>**A.2.3 Deleted Specification Items in R23-11**

<span id="page-76-2"></span>**A.2.4 Added Constraints in R23-11**

<span id="page-76-3"></span>**A.2.5 Changed Constraints in R23-11**

<span id="page-76-4"></span>**A.2.6 Deleted Constraints in R23-11**

**TOSAR Release R22-11**

<span id="page-76-6"></span>**A.3.1 Added Constraints in R22-11**

[\[SWS\\_WEth\\_00026\]](#page-29-1) Definition of imported datatypes of module WEth [\[SWS\\_WEth\\_00119\]](#page-56-2) Definition of mandatory interfaces in module WEth [\[SWS\\_WEth\\_10012\]](#page-31-5) Definition of datatype WEth\_BufWRxParamIdType [\[SWS\\_WEth\\_10013\]](#page-31-2) Definition of datatype WEth\_BufWTxParamIdType [\[SWS\\_WEth\\_10044\]](#page-52-2) Definition of API function WEth\_GetBufWTxParams

**Table A.5: Changed Specification Items in R23-11**

<span id="page-76-5"></span>**A.3 Traceable item history of this document according to AU-**

77 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

**Number Heading**

[\[SWS\\_WEth\\_10066\]](#page-23-3) [\[SWS\\_WEth\\_10068\]](#page-23-5)

none

none

none

none

none

<span id="page-77-0"></span>**A.3.2 Changed Constraints in R22-11**

<span id="page-77-1"></span>**A.3.3 Deleted Constraints in R22-11**

78 of 78 Document ID 798: AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

none

none