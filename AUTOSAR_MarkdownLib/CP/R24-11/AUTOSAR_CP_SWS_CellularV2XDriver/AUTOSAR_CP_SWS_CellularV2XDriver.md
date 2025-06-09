**Document Title** Specification of Cellular

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1030

Vehicle-2-X Driver

**Document Change History**

1 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

• No content changes

• No content changes

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-11-0) 12

[8 API specification](#page-18-0) 19

3 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

[8.1 Imported types](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2 Type definitions](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.1 CV2x\\_ConfigType](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.2 CV2x\\_StateType](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2.3 CV2x\\_BufCV2xPC5RxParamIdType](#page-19-1) . . . . . . . . . . . . . . . 20 [8.2.4 CV2x\\_BufCV2xPC5TxParamIdType](#page-20-0) . . . . . . . . . . . . . . . 21 [8.2.5 CV2x\\_GetChanTxParamIdType](#page-21-0) . . . . . . . . . . . . . . . . . 22 [8.3 Function definitions](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.3.1 CV2x\\_Init](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.3.2 CV2x\\_GetVersionInfo](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.3 CV2x\\_SetControllerMode](#page-23-1) . . . . . . . . . . . . . . . . . . . . . 24 [8.3.4 CV2x\\_GetControllerMode](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26 [8.3.5 CV2x\\_ProvideTxBuffer](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.6 CV2x\\_Transmit](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.7 CV2x\\_TxConfirmation](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32

[7.1 Cellular V2X BSW stack](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.1 Indexing scheme](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.2 General requirements](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.3 Per-packet-base parameters](#page-12-1) . . . . . . . . . . . . . . . . . . . 13 [7.1.4 Key/Value parameter mapping](#page-13-0) . . . . . . . . . . . . . . . . . . 14 [7.2 Error Classification](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2.1 Development Errors](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2.2 Runtime Errors](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.3 Production Errors](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.4 Extended Production Errors](#page-16-2) . . . . . . . . . . . . . . . . . . . . 17

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Driver Services](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[8.3.8 CV2x\\_Receive](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.9 CV2x\\_GetBufCV2xPC5RxParams](#page-34-0) . . . . . . . . . . . . . . . . 35 [8.3.10 CV2x\\_GetBufCV2xPC5TxParams](#page-35-0) . . . . . . . . . . . . . . . . 36 [8.3.11 CV2x\\_SetBufCV2xPC5TxParams](#page-37-0) . . . . . . . . . . . . . . . . 38 [8.3.12 CV2x\\_GetChanCV2xPC5TxParams](#page-38-0) . . . . . . . . . . . . . . . 39 [8.4 Callback notifications](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.5 Scheduled functions](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.5.1 CV2x\\_MainFunction](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.6 Expected interfaces](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.6.1 Mandatory interfaces](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . 42 [8.6.2 Optional interfaces](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.6.3 Configurable interfaces](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . 43

[9 Sequence diagrams](#page-43-0) 44

[10 Configuration specification](#page-44-0) 45

[A Not applicable requirements](#page-55-0) 56

[B Change history of AUTOSAR traceable items](#page-56-0) 57

4 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

[lease R23-11](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [B.1.1 Added Specification Items in R24-11](#page-56-2) . . . . . . . . . . . . . . . 57 [B.1.2 Changed Specification Items in R24-11](#page-56-3) . . . . . . . . . . . . . 57 [B.1.3 Deleted Specification Items in R24-11](#page-56-4) . . . . . . . . . . . . . . 57 [B.1.4 Added Constraints in R24-11](#page-56-5) . . . . . . . . . . . . . . . . . . . 57 [B.1.5 Changed Constraints in R24-11](#page-56-6) . . . . . . . . . . . . . . . . . 57 [B.1.6 Deleted Constraints in R24-11](#page-56-7) . . . . . . . . . . . . . . . . . . 57 [B.1.7 Added Specification Items in R23-11](#page-57-0) . . . . . . . . . . . . . . . 58 [B.1.8 Changed Specification Items in R23-11](#page-57-1) . . . . . . . . . . . . . 58 [B.1.9 Deleted Specification Items in R23-11](#page-57-2) . . . . . . . . . . . . . . 58 [B.1.10 Added Constraints in R23-11](#page-57-3) . . . . . . . . . . . . . . . . . . . 58 [B.1.11 Changed Constraints in R23-11](#page-57-4) . . . . . . . . . . . . . . . . . 58 [B.1.12 Deleted Constraints in R23-11](#page-57-5) . . . . . . . . . . . . . . . . . . 58

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-56-1)

[10.1 Containers and configuration parameters](#page-44-1) . . . . . . . . . . . . . . . . . . 45 [10.1.1 Variant](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.1.2 CV2x](#page-44-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.1.3 CV2xGeneral](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [10.1.4 CV2xConfigSet](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.1.5 CV2xCtrlConfig](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.1.6 CV2xDemEventParameterRefs](#page-53-0) . . . . . . . . . . . . . . . . . . 54

<span id="page-4-0"></span>**1 Introduction and functional overview**

This indicates the main task of the Cellular V2X driver,which is:

AUTOSAR Basic Software module Cellular V2X Driver.

V2X controller is off-chip type (external).

parameter of the Ethernet Interface.

controller.

drivers.

Note:

This specification describes the functionality, API and the configuration for the

In the AUTOSAR Layered Software Architecture, the Cellular V2X driver belongs to the Microcontroller Abstraction Layer if the Cellular V2X controller is on-Chip type (internal), while the Cellular V2X driver belongs to Hardware Abstraction layer if the cellular

Provide to the upper layer (Ethernet Interface for example) a hardware independent interface comprising multiple equal controllers. This interface shall be uniform for all controllers. Thus, the upper layer (Ethernet Interface for example) may access the underlying bus system in a uniform manner. The interface provides functionality for initialization, configuration and data transmission and facilities to manage/observe the lifecycle of the hardware. The configuration of the Cellular V2X Driver however is bus specific, since it takes into account the specific features of the wireless communication

A single Cellular V2X driver module supports only one type of Cellular V2X hardware. The Cellular V2X driver's prefix requires a unique namespace. The Ethernet Interface can access different controller types using different Cellular V2X drivers using this prefix. The decision which driver to use to access a particular controller is a configuration

Figure 1 depicts an example of the lower part of the Cellular V2X stack. One Ethernet Interface can access several Cellular V2X hardware units, using several Cellular V2X

**Figure 1.1: Example of the lower part of Cellular V2X Stack**

5 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

1. Typically, Cellular V2X hardware includes both Cellular V2X RF transceiver and Cellular V2X Controller. There is no separated Cellular V2X transceiver/controller in the market, and cellular V2X transceiver is not controlled directly by ECU, therefore transceiver driver for Cellular V2X is not needed. In order to keep the naming consistent in AUTOSAR, "controller" is also used in this document to present the

2. The Cellular V2X driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Cellular V2X driver can be carried out largely

The bases for this document are the Chinese LTE-V2X based standards [\[1\]](#page-7-3) [\[2\]](#page-7-4). It is

6 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

without detailed knowledge of the Cellular V2X driver software.

assumed that the reader is familiar with these standards.

Cellular V2X hardware.

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

CV2x Cellular Vehicle-2-X Driver

DSMP Dedicated Short Message Protocol

**Abbreviation / Acronym: Description:** CBR Channel Busy Ratio

IP Internet protocol

V2X Vehicle to Everything

PPPP ProSe Per-Packet Priority

driver module that are not included in the [\[3,](#page-7-5) AUTOSAR glossary].

CCSA China Communications Standards Association

LTE-V2X Long Term Evolution based Vehicle to Everything

NTCAS National Technical Committee of Auto Standardization

PC5 The reference point between the UEs (User equipment) used for

7 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

rect Communication for V2X Service

control and user plane for ProSe (Proximity-based Services) Di-

The glossary below includes acronyms and abbreviations relevant to the Cellular V2X

<span id="page-7-0"></span>**3 Related documentation**

communication

<span id="page-7-5"></span>[3] Glossary

<http://www.ccsa.org.cn/>

AUTOSAR\_FO\_TR\_Glossary

<span id="page-7-7"></span>[5] Specification of Ethernet Driver

<span id="page-7-2"></span>**3.2 Related specification**

also valid for Cellular V2X Driver.

<span id="page-7-8"></span>[6] Specification of Ethernet Interface

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_EthernetDriver

required specification for Cellular V2X Driver.

AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-7-6"></span>[4] General Specification of Basic Software Modules

ular communication <http://www.ccsa.org.cn/>

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-7-3"></span>[1] YD/T 3707-2020: Technical requirements of network layer of LTE-based vehicular

<span id="page-7-4"></span>[2] YD/T 3756-2020: Technical requirement of vehicle terminal for LTE-based vehic-

AUTOSAR provides a General Specification on Basic Software modules [\[4\]](#page-7-6), which is

Thus, the specification SWS BSW General [\[4\]](#page-7-6) shall be considered as additional and

8 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-8-0"></span>**4 Constraints and assumptions**

be extended in future release of AUTOSAR standard.

broadcast based packet transport services in R22-11.

• Cellular V2X Driver supports LTE-V2X PC5 only as defined by NTCAS and CCSA [\[1\]](#page-7-3) [\[2\]](#page-7-4). Other cellular based wireless communication (e.g. LTE Uu interface) can

• CV2x module support non-IP (i.e. DSMP) transmission only and mainly focus on

• It is not possible to transmit data, which exceeds the available buffer size of the

• Common parameters for access layer in cellular V2X hardware is usually preconfigured, thus common parameter setting(i.e. Transmit power, Center Frequency)

• The Microcontroller Abstraction Layer Multi-Core Distribution Concept is implemented as "draft" in this software specification. Refer to chapter [10](#page-44-0) for more

9 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-8-1"></span>**4.1 Limitations**

used controller.

information.

is not supported in this release.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

This specification is applicable to all car domains.

<span id="page-9-0"></span>**5 Dependencies to other modules**

Modules that use Cellular V2X Driver module:

services of other MCAL drivers (e.g. SPI, DIO).c

reported by a corresponding "confirm" callback.c

• Ethernet Interface (EthIf)

<span id="page-9-1"></span>**5.1 Driver Services**

**[CP\_SWS\_CV2x\_00001]**

any service of other drivers.c

izing the Wireless Ethernet driver.

**[CP\_SWS\_CV2x\_00003]**

*Status:* DRAFT

**[CP\_SWS\_CV2x\_00002]**

*Status:* DRAFT

*Status:* DRAFT

This chapter lists the modules interacting with the Cellular V2X Driver module.

dIf the Cellular V2X controller is on-chip, the Cellular V2X Driver module shall not use

dIf an off-chip Cellular V2X controller is used, the Wireless Ethernet driver shall use

Note: In this case, the Cellular V2X Driver is not any more part of the Microcontroller Abstraction Layer but put part of the ECU abstraction layer. Therefore, it is theoretically

**Implementation hint:** If the Cellular V2X driver uses services of other MCAL drivers (e.g. SPI, DIO), it must be ensured that these drivers are up and running before initial-

dAll the Cellular V2X Driver interfaces shall be implemented in a non-blocking manner. In cases where the action can be performed immediately and automically, the confirmation is reported in the request function's return code. Alternatively, the initiation of an action is performed by a call to a "request" function and the result of the action is

10 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

allowed to use any Microcontroller Abstraction layer driver it needs.

[\[CP\\_SWS\\_CV2x\\_00015\]](#page-13-1) [\[CP\\_SWS\\_CV2x\\_00017\]](#page-13-2) [\[CP\\_SWS\\_CV2x\\_00019\]](#page-13-3) [\[CP\\_SWS\\_CV2x\\_00021\]](#page-13-4) [\[CP\\_SWS\\_CV2x\\_00023\]](#page-13-5) [\[CP\\_SWS\\_CV2x\\_00024\]](#page-14-0) [\[CP\\_SWS\\_CV2x\\_00025\]](#page-14-1) [\[CP\\_SWS\\_CV2x\\_00026\]](#page-14-2) [\[CP\\_SWS\\_CV2x\\_00027\]](#page-15-2) [\[CP\\_SWS\\_CV2x\\_00031\]](#page-15-3)

[\[CP\\_SWS\\_CV2x\\_01064\]](#page-34-1) [\[CP\\_SWS\\_CV2x\\_01070\]](#page-36-0)

<span id="page-10-0"></span>**6 Requirements Tracing**

<span id="page-10-2"></span>**[SRS\_BSW\_00487]** Errors for module initialization shall

<span id="page-10-1"></span>**[CP\_SRS\_CnV2X\_-**

**00301]**

**Requirement Description Satisfied by**

follow a naming rule

The Access layer of Chinese V2X Communication shall be compliant to CCSA specification of Air Interface for LTE-based Vehicular Communication

**Table 6.1: Requirements Tracing**

11 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-11-0"></span>**7 Functional specification**

<span id="page-11-1"></span>**7.1 Cellular V2X BSW stack**

as describe in the Ethernet driver [\[5\]](#page-7-7).

<span id="page-11-2"></span>**7.1.1 Indexing scheme**

**[CP\_SWS\_CV2x\_00010]**

ware abstraction layer.c

APIs defined in chapter 8.3.

**[CP\_SWS\_CV2x\_00011]**

**[CP\_SWS\_CV2x\_00028]**

*Status:* DRAFT

API functions.c

*Status:* DRAFT

tively.c

*Status:* DRAFT

the argument.

The Cellular V2X driver provides communications by accessing the Cellular V2X radio and enables Chinese V2X service. On transmission, the driver writes the packet into an appropriate buffer inside the Cellular V2X driver, on packet reception the Cellular V2X driver calls the receive packet callback function with the packet content passed in

As part of the AUTOSAR Layered Software Architecture, the Cellular V2X BSW modules also form a layered software stack. To implement V2X services, the Ethernet Interface (EthIf) module can access one or several controllers using the Cellular V2X Driver layer, which can be made up of one or several Cellular V2X driver modules.

Users of the Cellular V2X driver identify controller resources using an indexing scheme

dThe Cellular V2X Driver is using a zero-based index to abstract the access for hard-

Note: The index CV2xCtrlId within configuration corresponds to the augment CtrlId in

dA buffer index (BufId) identifies a Cellular V2X buffer processed by Cellular V2X Driver

dEach controller's buffers are identified by buffer indexes 0 to (n-1) where n is the number of buffers processed by the corresponding controller, and it can be configured by CV2xCtrlRxBufTotal and CV2xCtrlTxBufTotal for receiving and transmitting respec-

12 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

**[CP\_SWS\_CV2x\_00029]**

**[CP\_SWS\_CV2x\_00030]**

<span id="page-12-0"></span>**7.1.2 General requirements**

**[CP\_SWS\_CV2x\_00012]**

**[CP\_SWS\_CV2x\_00013]**

ConfirmationFunction).c

**[CP\_SWS\_CV2x\_00014]**

from the Interrupt routine.c

<span id="page-12-1"></span>**7.1.3 Per-packet-base parameters**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

possible.c

dBuffer indexes are valid within a tuple <CtrlId, BufId> only.c

which are calling interfaces of the Cellular V2X Driver module.

dA BufId uniquely identifies the buffer used for a Cellular V2X Driver.c

This chapter lists requirements that shall be fulfilled by Cellular V2X Driver module implementations. The Cellular V2X Driver module environment comprises all modules

dThe Cellular V2X Driver shall ensure that the base addresses of all reception and transmission buffers fulfill the memory alignment requirements for all AUTOSAR data types of the respective platform such that efficient DMA and Memcopy operations are

dThe Cellular V2X Driver shall call EthIf\_TxConfirmation to indicate a successful transmission from the Interrupt routine (if the notification has been enabled through EthIfTx-

dThe Cellular V2X Driver shall call EthIf\_RxIndication to indicate a successful reception

For the Cellular V2X Driver it is important to be able to configure the transmission and

13 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

the reception parameters for a destined radio of the Cellular V2X.

*Status:* DRAFT

*Status:* DRAFT

<span id="page-13-1"></span>**[CP\_SWS\_CV2x\_00015]**

<span id="page-13-2"></span>**[CP\_SWS\_CV2x\_00017]**

<span id="page-13-3"></span>**[CP\_SWS\_CV2x\_00019]**

<span id="page-13-4"></span>**[CP\_SWS\_CV2x\_00021]**

<span id="page-13-5"></span>**[CP\_SWS\_CV2x\_00023]**

[\[1\]](#page-7-3) to uint32 or uint8 type.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

packet.c

packet.c

packet.c

module.c

*Status:* DRAFT

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00301](#page-10-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00301](#page-10-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00301](#page-10-1)

<span id="page-13-0"></span>**7.1.4 Key/Value parameter mapping**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00301](#page-10-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00301](#page-10-1)

dThe Cellular V2X Driver shall provide an API CV2x\_GetBufCV2xPC5RxParams that provide a sequence of buffer-based reception parameters related to a received

dThe Cellular V2X Driver shall provide an API CV2x\_GetBufCV2xPC5TxParams that provide a sequence of buffer-based transmission parameters related to a transmitted

dThe Cellular V2X Driver shall provide an API CV2x\_SetBufCV2xPC5TxParams that sets a sequence of buffer-based transmission parameters related to a transmitted

dFor unique reference to transmission and reception parameters of a sent or received Cellular V2X packet respectively, unique enumeration values shall be used within this

dAPI CV2x\_GetBufCV2xPC5RxParams using the type CV2x\_BufCV2xPC5RxParamIdType shall convert the following parameters defined in

14 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-14-0"></span>**[CP\_SWS\_CV2x\_00024]**

<span id="page-14-1"></span>**[CP\_SWS\_CV2x\_00025]**

<span id="page-14-2"></span>**[CP\_SWS\_CV2x\_00026]**

*Status:* DRAFT

*Status:* DRAFT

fined in [\[1\]](#page-7-3) to uint32 or uint8 type.c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00301](#page-10-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00301](#page-10-1)

d

c

d

c

*Status:* DRAFT

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00301](#page-10-1)

*ParamId ParamValue Type*

dAPI CV2x\_GetBufCV2xPC5TxParams and API CV2x\_SetBufCV2xPC5TxParams using the CV2x\_BufCV2xPC5TxParamIdType shall convert the following parameters de-

*ParamId ParamValue Type*

15 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

CV2X\_BUFCV2XPC5TXPID\_PDCP\_SDU\_TYPE uint8 CV2X\_BUFCV2XPC5TXPID\_SRC\_LAYER2\_ID uint32 CV2X\_BUFCV2XPC5TXPID\_DST\_LAYER2\_ID uint32 CV2X\_BUFCV2XPC5TXPID\_PPPP uint8 CV2X\_BUFCV2XPC5TXPID\_CBR uint8 CV2X\_BUFCV2XPC5TXPID\_TRAFFIC\_PERIOD uint32 CV2X\_BUFCV2XPC5TXPID\_SRC\_IP\_ADDR uint32 CV2X\_BUFCV2XPC5TXPID\_TRANSACTION\_ID\_32 uint32

CV2X\_BUFCV2XPC5RXPID\_SRC\_LAYER2\_ID uint32 CV2X\_BUFCV2XPC5RXPID\_DST\_LAYER2\_ID uint32 CV2X\_BUFCV2XPC5RXPID\_PPPP uint8 CV2X\_BUFCV2XPC5RXPID\_CBR uint8 CV2X\_BUFCV2XPC5RXPID\_MAX\_DATA\_RATE uint32 CV2X\_BUFCV2XPC5RXPID\_TRANSACTION\_ID\_32 uint32

<span id="page-15-2"></span>**[CP\_SWS\_CV2x\_00027]**

<span id="page-15-3"></span>**[CP\_SWS\_CV2x\_00031]**

d

c

*Status:* DRAFT

<span id="page-15-0"></span>**7.2 Error Classification**

<span id="page-15-1"></span>**7.2.1 Development Errors**

*Status:* DRAFT

Invalid controller index **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

CV2x module was not initialized

Invalid pointer in parameter list

d

*Status:* DRAFT

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00301](#page-10-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00301](#page-10-1)

convert the following parameters defined in [\[1\]](#page-7-3) to uint32 type.c

dAPI CV2x\_GetChanTxParamIdType using the CV2x\_GetChanTxParamIdType shall

*ParamId ParamValue Type*

This chapter lists and classifies all errors that can be detected within this software module. Each error is classified according to relevance (development / production)

CV2X\_GETCHRXPID\_CBR uint32 CV2X\_GETCHRXPID\_TP uint32 CV2X\_GETCHRXPID\_SYNC\_TYPE uint32 CV2X\_GETCHRXPID\_SYNC\_STATUS uint32

and related error code. For development errors, a value is defined.

**[SWS\_CV2x\_00126] Definiton of development errors in module CV2x**

*Type of error Related error code Error value*

5

16 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

CV2X\_E\_INV\_CTRL\_IDX 0x01

CV2X\_E\_UNINIT 0x02

CV2X\_E\_PARAM\_POINTER 0x03

CV2X\_E\_INV\_PARAM 0x04

CV2X\_E\_INV\_MODE 0x05

4 *Type of error Related error code Error value*

There are no extended production errors. Extended production errors are handled as events of the Diagnostic Event Manager. The event IDs are defined in the following tables, while the actual values are assigned externally by the configuration of the Diag-

Fail When access to the Cellular V2X controller fails,

production error with event status

error with event status

5

17 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

Pass When access to the Cellular V2X controller

the module shall report the extended production

DEM\_EVENT\_STATUS\_PREFAILED to DEM.

succeeds, the module shall report the extended

DEM\_EVENT\_STATUS\_PREPASSED to DEM.

nostic Event Manager, and are included in the module via Dem.h.

*Short Description:* Cellular V2X controller access failure

*Long Description:* Monitors the access the Cellular V2X controller

Invalid parameter **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-16-0"></span>**7.2.2 Runtime Errors**

There are no runtime errors.

<span id="page-16-1"></span>**7.2.3 Production Errors**

**[CP\_SWS\_CV2x\_00502]**

*Status:* DRAFT

*Detection Criteria:*

d

There are no production errors.

<span id="page-16-2"></span>**7.2.4 Extended Production Errors**

*Error Name:* CV2X\_E\_ACCESS

Invalid mode

c

4

18 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

None

*Secondary Parameters:*

c

*Time Required:* None *Monitor Frequency:* None

<span id="page-18-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type*

Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-18-5"></span>**[CP\_SWS\_CV2x\_01001] Definition of imported datatypes of module CV2x** d

ComStack\_Types.h BufReq\_ReturnType ComStackTypes.h TimeStampQualType (draft) ComStackTypes.h TimeStampType (draft)

ComStackTypes.h TimeTupleType (draft)

Rte\_Dem\_Type.h Dem\_EventStatusType Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_FrameType Eth\_GeneralTypes.h Eth\_ModeType

Eth\_GeneralTypes.h Eth\_RxStatusType

Std\_Types.h Std\_VersionInfoType

**[CP\_SWS\_CV2x\_01002] Definition of datatype CV2x\_ConfigType**

*Description* Implementation specific structure of the post build configuration

19 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-18-4"></span>**Tags:** atp.Status=draft

<span id="page-18-1"></span>**8.1 Imported types**

<span id="page-18-2"></span>**8.2 Type definitions**

<span id="page-18-3"></span>**8.2.1 CV2x\_ConfigType**

*Kind* Structure

*Available via* CV2x.h

*Name* CV2x\_ConfigType (draft)

*Status:* DRAFT

Comtype

Eth

c

d

c

<span id="page-19-2"></span>0x00 Source Layer 2 ID of Ceulluar V2X packet

0x01 Destination Layer 2 ID of Cellular V2X packet

0x05 Unique id of a frame that has been received

0x02 ProSe per-packet priority

0x03 Channel busy rate

0x04 Max data rate

<span id="page-19-0"></span>**8.2.2 CV2x\_StateType**

*Name* CV2x\_StateType (draft)

*Available via* CV2x\_GeneralTypes.h

*Kind* Enumeration

*Status:* DRAFT

d

c

**Type**

*Range*

d

c

*Status:* DRAFT

*Kind* Enumeration

**[CP\_SWS\_CV2x\_01003] Definition of datatype CV2x\_StateType**

*Range* CV2X\_STATE\_UNINIT 0x00 Driver is not yet configured

*Description* Wireless parameters for a packet that has been received.

**Tags:** atp.Status=draft

<span id="page-19-1"></span>**8.2.3 CV2x\_BufCV2xPC5RxParamIdType**

*Name* CV2x\_BufCV2xPC5RxParamIdType (draft)

BUFCV2XPC5RXPID\_ SRC\_LAYER2\_ID

BUFCV2XPC5RXPID\_ DST\_LAYER2\_ID

BUFCV2XPC5RXPID\_

BUFCV2XPC5RXPID\_ MAX\_DATA\_RATE

BUFCV2XPC5RXPID\_ TRANSACTION\_ID\_32

**Tags:** atp.Status=draft

*Description* Wireless parameters for a packet that has been received.

BUFCV2XPC5RXPID\_CBR

CV2X\_

CV2X\_

CV2X\_

PPPP

CV2X\_

CV2X\_

CV2X\_

*Available via* CV2x\_GeneralTypes.h

CV2X\_STATE\_INIT 0x01 Driver is configured

**[CP\_SWS\_CV2x\_01004] Definition of datatype CV2x\_BufCV2xPC5RxParamId**

20 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-20-1"></span>0x00 Network layer protocol type.

0x03 ProSe per-packet priority

0x04 Packet Delay Budget

0x06 Soruce IP address

0x07 Unique id of a frame to be transmitted

0x05 Traffic Period

21 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

0x01 Source Layer 2 ID of Ceulluar V2X packet

0x02 Destination Layer 2 ID of Cellular V2X packet

<span id="page-20-0"></span>**8.2.4 CV2x\_BufCV2xPC5TxParamIdType**

*Name* CV2x\_BufCV2xPC5TxParamIdType (draft)

BUFCV2XPC5TXPID\_ PDCP\_SDU\_TYPE

BUFCV2XPC5TXPID\_ SRC\_LAYER2\_ID

BUFCV2XPC5TXPID\_

BUFCV2XPC5TXPID\_ TRAFFIC\_PERIOD

BUFCV2XPC5TXPID\_ SRC\_IP\_ADDR

BUFCV2XPC5TXPID\_ TRANSACTION\_ID\_16

**Tags:** atp.Status=draft

*Description* Wireless parameters for a packet that has to be transmitted.

BUFCV2XPC5TXPID\_PDB

BUFCV2XPC5TXPID\_DST\_

CV2X\_

CV2X\_

CV2X\_

CV2X\_

PPPP

CV2X\_

CV2X\_

CV2X\_

CV2X\_

*Available via* CV2x\_GeneralTypes.h

LAYER2\_ID

**Type**

*Range*

d

c

*Status:* DRAFT

*Kind* Enumeration

**[CP\_SWS\_CV2x\_01009] Definition of datatype CV2x\_BufCV2xPC5TxParamId**

<span id="page-21-0"></span>**8.2.5 CV2x\_GetChanTxParamIdType**

*Name* CV2x\_GetChanTxParamIdType (draft)

CV2X\_GETCHTXPID\_ SYNC\_TYPE

CV2X\_GETCHTXPID\_ SYNC\_STATUS

*Description* Wireless Channel parameters acquire for receive side. **Tags:** atp.Status=draft

**[CP\_SWS\_CV2x\_01010] Definition of API function CV2x\_Init**

[const CV2x\\_ConfigType\\*](#page-18-4) CfgPtr

*Parameters (in)* CfgPtr Points to the implementation specific structure

22 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

*Status:* DRAFT

*Kind* Enumeration

*Available via* CV2x\_GeneralTypes.h

<span id="page-21-1"></span>**8.3 Function definitions**

*Service Name* CV2x\_Init (draft) *Syntax* void CV2x\_Init (

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CV2x.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Description* Initialize the Cellular V2X driver

**Tags:** atp.Status=draft

<span id="page-21-2"></span>**8.3.1 CV2x\_Init**

*Status:* DRAFT

d

c

d

c

*Range*

**[CP\_SWS\_CV2x\_01005] Definition of datatype CV2x\_GetChanTxParamIdType**

CV2X\_GETCHTXPID\_CBR 0x00 Channel Busy Ratio CV2X\_GETCHTXPID\_TP 0x01 Transmit Power

<span id="page-21-3"></span>0x02 Source of Synchornizaiton

0x03 Status of Sychonization

dThe function CV2x\_Init shall store the access address to the configuration structure

dThe function CV2x\_Init shall for initialize all configured Cellular V2X controllers in the

dThe function CV2x\_Init shall set the state of the component to CV2X\_STATE\_INIT

dThe function CV2x\_Init shall check the access to the Cellular V2X controller. If the check fails, the function CV2x\_Init shall raise the production error CV2X\_E\_ACCESSc

23 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

• Configure all controller configuration parameters (e.g. frame length, ...)

• Configure all transmit / receive resources (e.g. buffer initialization)

**[CP\_SWS\_CV2x\_01011]**

**[CP\_SWS\_CV2x\_01012]**

• Disable all controller

**[CP\_SWS\_CV2x\_01013]**

**[CP\_SWS\_CV2x\_01014]**

*Status:* DRAFT

*Status:* DRAFT

CV2xConfigSet for subsequent API calls.c

current CV2xConfigSet, operations can include:

• Clear pending Cellular V2X interrupts

when all initialization operations complete.c

• Delete all pending transmit and receive requests

*Status:* DRAFT

*Status:* DRAFT

c

<span id="page-23-0"></span>**8.3.2 CV2x\_GetVersionInfo**

*Service Name* CV2x\_GetVersionInfo (draft) *Syntax* void CV2x\_GetVersionInfo (

)

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

*Status:* DRAFT

*Service ID [hex]* 0x02

*Return value* None

*Available via* CV2x.h

**[CP\_SWS\_CV2x\_01017]**

<span id="page-23-1"></span>**8.3.3 CV2x\_SetControllerMode**

*Service Name* CV2x\_SetControllerMode (draft)

)

*Syntax* Std\_ReturnType CV2x\_SetControllerMode ( uint8 CtrlId,

Eth\_ModeType CtrlMode

*Status:* DRAFT

*Status:* DRAFT

*Service ID [hex]* 0x03

*Sync/Async* Asynchronous

d

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

d

c

**[CP\_SWS\_CV2x\_01016] Definition of API function CV2x\_GetVersionInfo**

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

dIf development error detection is enabled: the function CV2x\_GetVersionInfo shall check the parameter VersionInfoPtr for being valid. If the check fails, the function CV2x\_GetVersionInfo shall raise the development error CV2X\_E\_PARAM\_POINTER.c

**[CP\_SWS\_CV2x\_01018] Definition of API function CV2x\_SetControllerMode**

5

24 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

4

*Parameters (in)* CtrlId Index of the controller within the context of the Cellular V2X Driver

*Return value* Std\_ReturnType E\_OK: success E\_NOT\_OK: controller mode could not be changed

dThe function CV2x\_SetControllerMode shall put the controller in the specified mode

• Upon mode ETH\_MODE\_DOWN the driver shall: Disable the Cellular V2X controller;Reset all transmit and receive buffers (i.e. ignore all pending transmission

• Upon mode ETH\_MODE\_ACTIVE, the driver shall: Enable all transmit and re-

dIf development error detection is enabled: the function CV2x\_SetControllerMode shall check that the service CV2x\_Init was previously called. If the check fails, the function CV2x\_SetControllerMode shall raise the development error CV2X\_E\_UNINIT other-

dIf development error detection is enabled: the function CV2x\_SetControllerMode shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_SetControllerMode shall raise the development error CV2X\_E\_INV\_CTRL\_IDX

25 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

CtrlMode ETH\_MODE\_DOWN: disable the controller ETH\_MODE\_ ACTIVE: enable the controller

*Reentrancy* Non Reentrant

*Description* Enables / disables the indexed controller.

**Tags:** atp.Status=draft

ceive buffers;Enable the Cellular V2X controller

wise (if DET is disabled) return E\_NOT\_OK.c

otherwise (if DET is disabled) return E\_NOT\_OK.c

*Parameters (inout)* None *Parameters (out)* None

*Available via* CV2x.h

**[CP\_SWS\_CV2x\_01019]**

**[CP\_SWS\_CV2x\_01020]**

**[CP\_SWS\_CV2x\_01021]**

*Status:* DRAFT

*Status:* DRAFT

given in the parameter 'CtrlMode':

and reception requests)

*Status:* DRAFT

c

c

dIf development error detection is enabled: the function CV2x\_SetControllerMode shall check that the service CV2x\_Init was previously called. If the check fails, the function CV2x\_SetControllerMode shall raise the development error CV2X\_E\_UNINIT other-

dThe function CV2x\_SetControllerMode requires CV2x\_Init being called first.c

**[CP\_SWS\_CV2x\_01024] Definition of API function CV2x\_GetControllerMode**

*Parameters (in)* CtrlId Index of the controller within the context of the Cellular V2X Driver

*Return value* Std\_ReturnType E\_OK: success E\_NOT\_OK: controller mode could not be changed

ACTIVE: enable the controller

*Parameters (out)* CtrlModePtr ETH\_MODE\_DOWN: disable the controller ETH\_MODE\_

dThe function CV2x\_GetControllerMode shall read the current controller mode.c

26 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

**[CP\_SWS\_CV2x\_01022]**

**[CP\_SWS\_CV2x\_01023]**

<span id="page-25-0"></span>**8.3.4 CV2x\_GetControllerMode**

*Service Name* CV2x\_GetControllerMode (draft)

)

*Description* Obtains the state of the indexed controller.

**Tags:** atp.Status=draft

*Syntax* Std\_ReturnType CV2x\_GetControllerMode ( uint8 CtrlId,

Eth\_ModeType\* CtrlModePtr

wise (if DET is disabled) return E\_NOT\_OK.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* CV2x.h

**[CP\_SWS\_CV2x\_01025]**

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

dIf development error detection is enabled: the function CV2x\_GetControllerMode shall check that the service Cv2x\_Init was previously called. If the check fails, the function CV2x\_GetControllerMode shall raise the development error CV2X\_E\_UNINIT other-

dIf development error detection is enabled: the function CV2x\_GetControllerMode shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_GetControllerMode shall raise the development error CV2X\_E\_INV\_CTRL\_IDX

dIf development error detection is enabled: the function CV2x\_GetControllerMode shall check the parameter CtrlModePtr for being valid. If the check fails, the function CV2x\_GetControllerMode shall raise the development error

CV2X\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.c

dThe function CV2x\_GetControllerMode requires CV2x\_Init being called first.c

**[CP\_SWS\_CV2x\_01030] Definition of API function CV2x\_ProvideTxBuffer**

5

27 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

**[CP\_SWS\_CV2x\_01026]**

**[CP\_SWS\_CV2x\_01027]**

**[CP\_SWS\_CV2x\_01028]**

**[CP\_SWS\_CV2x\_01029]**

<span id="page-26-0"></span>**8.3.5 CV2x\_ProvideTxBuffer**

*Service Name* CV2x\_ProvideTxBuffer (draft)

)

*Syntax* BufReq\_ReturnType CV2x\_ProvideTxBuffer ( uint8 CtrlId, uint8 Priority,

> uint8\*\* BufPtr, uint16\* LenBytePtr

Eth\_BufIdxType\* BufIdPtr,

wise (if DET is disabled) return E\_NOT\_OK.c

otherwise (if DET is disabled) return E\_NOT\_OK.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Service ID [hex]* 0x05

d

BUFREQ\_E\_BUSY: all buffers in use BUFREQ\_E\_OVFL: requested

4

*Parameters (in)* CtrlId ndex of the controller within the context of the Cellular V2X Driver

queues

requests

buffer too large

*Parameters (inout)* LenBytePtr In: desired length in bytes, out: granted length in bytes

BufPtr Pointer to the granted buffer *Return value* BufReq\_ReturnType BUFREQ\_OK: success BUFREQ\_E\_NOT\_OK: default error detected

dThe function CV2x\_ProvideTxBuffer shall provide a transmit buffer resource.c

dThe Cellular V2X Driver shall lock the buffer until it receives a subsequent call of CV2x\_Transmit service with the buffer index returned in the BufIdxPtr parameter.c

dAll locked transmit buffers shall be released if the controller is disabled via

dIf a buffer requested with Cv2x\_ProvideTxBuffer that is larger than the available buffer length, the buffer shall not be locked but return the available length and

dIf all available buffers are in use the component shall return BUFREQ\_E\_BUSY.c

28 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

*Description* Provides access to a transmit buffer of the specified controller

**Tags:** atp.Status=draft

Priority Priority value used for selection of different wireless transmit

BufIdPtr Index to the granted buffer resource. To be used for subsequent

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* CV2x.h

**[CP\_SWS\_CV2x\_01031]**

**[CP\_SWS\_CV2x\_01100]**

**[CP\_SWS\_CV2x\_01032]**

CV2x\_SetControllerMode.c

**[CP\_SWS\_CV2x\_01033]**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

BUFREQ\_E\_OVFL.c

**[CP\_SWS\_CV2x\_01034]**

*Parameters (out)*

c

dIf development error detection is enabled: the function CV2x\_ProvideTxBuffer shall check that the service CV2x\_Init was previously called. If the check fails, the function CV2x\_ProvideTxBuffer shall raise the development error CV2X\_E\_UNINIT and return

dIf development error detection is enabled: the function CV2x\_ProvideTxBuffer shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_ProvideTxBuffer shall raise the development error CV2X\_E\_INV\_CTRL\_IDX

dIf development error detection is enabled: the function CV2x\_ProvideTxBuffer shall check the parameter BufIdxPtr for being valid. If the check fails, the function CV2x\_ProvideTxBuffer shall raise the development error CV2X\_E\_PARAM\_POINTER

dIf development error detection is enabled: the function CV2x\_ProvideTxBuffer shall check the parameter BufPtr for being valid. If the check fails, the function CV2x\_ProvideTxBuffer shall raise the development error CV2X\_E\_PARAM\_POINTER

dIf development error detection is enabled: the function CV2x\_ProvideTxBuffer shall check the parameter LenBytePtr for being valid. If the check fails, the function CV2x\_ProvideTxBuffer shall raise the development error CV2X\_E\_PARAM\_POINTER

dThe function CV2x\_ProvideTxBuffer requires requires CV2x\_Init being called first..c

29 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

**[CP\_SWS\_CV2x\_01035]**

BUFREQ\_E\_NOT\_OK.c

**[CP\_SWS\_CV2x\_01036]**

**[CP\_SWS\_CV2x\_01037]**

**[CP\_SWS\_CV2x\_01038]**

**[CP\_SWS\_CV2x\_01039]**

**[CP\_SWS\_CV2x\_01040]**

and return BUFREQ\_E\_NOT\_OK.c

and return BUFREQ\_E\_NOT\_OK.c

and return BUFREQ\_E\_NOT\_OK.c

and return BUFREQ\_E\_NOT\_OK.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

CtrlId Index of the controller within the context of the Cellular V2X Driver

<span id="page-29-0"></span>**8.3.6 CV2x\_Transmit**

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* CV2x.h

**[CP\_SWS\_CV2x\_01042]**

CV2x\_ProvideTxBuffer.c

**[CP\_SWS\_CV2x\_01043]**

CV2x\_SetControllerMode.c

*Status:* DRAFT

*Status:* DRAFT

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CV2x\_Transmit (draft)

*Syntax* Std\_ReturnType CV2x\_Transmit (

)

uint8 CtrlId,

uint16 LenByte

*Description* Triggers transmission of a previously filled transmit buffer **Tags:** atp.Status=draft

Eth\_BufIdxType BufId, boolean TxConfirmation,

BufId Index of the buffer resource TxConfirmation Activates transmission confirmation

*Return value* Std\_ReturnType E\_OK: success E\_NOT\_OK: transmission failed

LenByte Data length in byte (Adaptation Frame length)

dThe function CV2x\_Transmit shall trigger the transmission of a previously filled transmit buffer. After transmission, the driver needs to release the allocated buffer. It is up to the implementation when the actual buffer release shall occur, e.g. within the context of the CV2x\_TxConfirmation, the CV2x\_MainFunction, or during the next

dAll pending transmit buffers shall be released if the controller is disabled via

30 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

*Status:* DRAFT

d

c

**[CP\_SWS\_CV2x\_01041] Definition of API function CV2x\_Transmit**

dIf development error detection is enabled: the function CV2x\_Transmit shall check that the service CV2x\_Init was previously called. If the check fails, the function CV2x\_Transmit shall raise the development error CV2X\_E\_UNINIT otherwise (if DET

dIf development error detection is enabled: the function CV2x\_Transmit shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_Transmit shall raise the development error CV2X\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled)

dIf development error detection is enabled: the function CV2x\_Transmit shall check the parameter BufIdx for being valid. If the check fails, the function CV2x\_Transmit shall raise the development error CV2X\_E\_INV\_PARAM otherwise (if DET is disabled)

dIf development error detection is enabled: the function CV2x\_Transmit shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the function CV2x\_Transmit shall raise the development error CV2X\_E\_INV\_MODE otherwise (if

dThe function CV2x\_Transmit requires requires CV2x\_ProvideTxBuffer being called

31 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

**[CP\_SWS\_CV2x\_01044]**

**[CP\_SWS\_CV2x\_01045]**

is disabled) return E\_NOT\_OK.c

*Status:* DRAFT

*Status:* DRAFT

return E\_NOT\_OK.c

*Status:* DRAFT

return E\_NOT\_OK.c

*Status:* DRAFT

*Status:* DRAFT

first.c

**[CP\_SWS\_CV2x\_01047]**

**[CP\_SWS\_CV2x\_01048]**

DET is disabled) return E\_NOT\_OK.c

**[CP\_SWS\_CV2x\_01046]**

<span id="page-31-0"></span>**8.3.7 CV2x\_TxConfirmation**

*Service Name* CV2x\_TxConfirmation (draft) *Syntax* void CV2x\_TxConfirmation (

)

*Description* Triggers transmission confirmation

previous call of CV2x\_Transmit service.c

uint8 CtrlId

**Tags:** atp.Status=draft

*Status:* DRAFT

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CV2x.h

**[CP\_SWS\_CV2x\_01050]**

**[CP\_SWS\_CV2x\_01051]**

**[CP\_SWS\_CV2x\_01052]**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

**[CP\_SWS\_CV2x\_01049] Definition of API function CV2x\_TxConfirmation**

*Parameters (in)* CtrlId Index of the controller within the context of the Cellular V2X Driver

dThe function CV2x\_TxConfirmation shall check all filled transmit buffers for successful transmission. The function CV2x\_TxConfirmation issues transmit confirmation for each transmitted frame using the callback function EthIf\_TxConfirmation if requested by the

dIf transmission confirmation was enabled by a previous call to CV2x\_Transmit func-

dIf development error detection is enabled: the function CV2x\_TxConfirmation shall check that the service CV2x\_Init was previously called. If the check fails, the function

32 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

tion, the function CV2x\_TxConfirmation shall release the buffer resource.c

CV2x\_TxConfirmation shall raise the development error CV2X\_E\_UNINIT.c

dIf development error detection is enabled: the function CV2x\_TxConfirmation shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_TxConfirmation shall raise the development error CV2X\_E\_INV\_CTRL\_IDX.c

dIf development error detection is enabled: the function CV2x\_TxConfirmation shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the function CV2x\_TxConfirmation shall raise the development error

dThe function CV2x\_TxConfirmation requires requires CV2x\_Init being called first.c

**[CP\_SWS\_CV2x\_01056] Definition of API function CV2x\_Receive**

Eth\_RxStatusType\* RxStatusPtr

*Parameters (in)* CtrlId Index of the controller within the context of the Cellular V2X Driver

*Parameters (out)* RxStatusPtr Indicates whether a frame has been received and if so, whether

33 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

more frames are available or frames got lost.

uint8 CtrlId,

**Tags:** atp.Status=draft

**[CP\_SWS\_CV2x\_01053]**

**[CP\_SWS\_CV2x\_01054]**

CV2X\_E\_INV\_MODE.c

**[CP\_SWS\_CV2x\_01055]**

<span id="page-32-0"></span>**8.3.8 CV2x\_Receive**

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Return value* None

*Available via* CV2x.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CV2x\_Receive (draft) *Syntax* void CV2x\_Receive (

)

*Description* Triggers frame reception

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

d

c

dThe function CV2x\_Receive shall read the next frame from the receive buffers.c

dThe function CV2x\_Receive passes the received frame to the Ethernet interface using the callback function EthIf\_RxIndication and indicates if there are more frames in the

dIf development error detection is enabled: the function CV2x\_Receive shall check that the service CV2x\_Init was previously called. If the check fails, the function

dIf development error detection is enabled: the function CV2x\_Receive shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_Receive shall

dIf development error detection is enabled: the function CV2x\_Receive shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the function

dThe received broadcast frames shall be indicated to the Ethernet Interface by the

34 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

CV2x\_Receive shall raise the development error CV2X\_E\_INV\_MODE.c

dThe function CV2x\_Receive requires CV2x\_Init being called first.c

CV2x\_Receive shall raise the development error CV2X\_E\_UNINIT.c

raise the development error CV2X\_E\_INV\_CTRL\_IDX.c

**[CP\_SWS\_CV2x\_01057]**

**[CP\_SWS\_CV2x\_01101]**

**[CP\_SWS\_CV2x\_01058]**

**[CP\_SWS\_CV2x\_01059]**

**[CP\_SWS\_CV2x\_01060]**

**[CP\_SWS\_CV2x\_01061]**

**[CP\_SWS\_CV2x\_01062]**

callback function EthIf\_RxIndication.c

*Status:* DRAFT

*Status:* DRAFT

receive buffers.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

<span id="page-34-0"></span>**8.3.9 CV2x\_GetBufCV2xPC5RxParams**

*Service Name* CV2x\_GetBufCV2xPC5RxParams (draft)

)

*Syntax* Std\_ReturnType CV2x\_GetBufCV2xPC5RxParams ( uint8 CtrlId,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the parameters requested

**Tags:** atp.Status=draft

**Params**

d

c

*Status:* DRAFT

*Service ID [hex]* 0x09

*Parameters (inout)* None

*Available via* CV2x.h

<span id="page-34-1"></span>**[CP\_SWS\_CV2x\_01064]**

**[CP\_SWS\_CV2x\_01065]**

*Status:* DRAFT

E\_NOT\_OK.c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00487](#page-10-2)

development error CV2X\_E\_UNINIT.c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**[CP\_SWS\_CV2x\_01063] Definition of API function CV2x\_GetBufCV2xPC5Rx**

[const CV2x\\_BufCV2xPC5RxParamIdType\\*](#page-19-2) RxParamIds,

RxParamIds IDs of the Parameter that are requested

NumParams Number of Parameters are requested

dIf development error detection is enabled: the function CV2x\_GetBufCV2xPC5RxParams shall check that CV2x\_Init was previously called. If the check fails, the function CV2x\_GetBufCV2xPC5RxParams shall raise the

dIf development error detection is enabled: the function CV2x\_GetBufCV2xPC5RxParams shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_GetBufCV2xPC5RxParams shall raise the development error CV2X\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return

35 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

*Return value* Std\_ReturnType E\_OK: Success E\_NOT\_OK: failed reading parameters *Description* Read out values related to a received packet. For example, this could be CBR to one single packet.This API is valid only within the context of CV2x\_Receive

CtrlId Index of the controller within the context of the Cellular V2X Driver

dIf development error detection is enabled: the function CV2x\_GetBufCV2xPC5RxParams shall check the parameter RxParamIds for being valid. If the check fails, the function CV2x\_GetBufCV2xPC5RxParams shall raise

dIf development error detection is enabled: the function CV2x\_GetBufCV2xPC5RxParams shall check the parameter ParamValues for being valid. If the check fails, the function CV2x\_GetBufCV2xPC5RxParams shall

**[CP\_SWS\_CV2x\_01069] Definition of API function CV2x\_GetBufCV2xPC5Tx**

[const CV2x\\_BufCV2xPC5TxParamIdType\\*](#page-20-1) TxParamIds,

TxParamIds IDs of the Parameter that are requested

NumParams Number of Parameters are requested

36 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

*Return value* Std\_ReturnType E\_OK: Success E\_NOT\_OK: failed reading parameters *Description* Read out values related to the receive direction for a transmitted packet. For example, this

CtrlId Index of the controller within the context of the Cellular V2X Driver

could be transaction ID to one single packet. This API is valid only within the context of CV2x\_

**[CP\_SWS\_CV2x\_01066]**

**[CP\_SWS\_CV2x\_01067]**

the development error CV2X\_E\_PARAM\_POINTER.c

raise the development error CV2X\_E\_PARAM\_POINTER.c

<span id="page-35-0"></span>**8.3.10 CV2x\_GetBufCV2xPC5TxParams**

*Service Name* CV2x\_GetBufCV2xPC5TxParams (draft)

)

*Syntax* Std\_ReturnType CV2x\_GetBufCV2xPC5TxParams ( uint8 CtrlId,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the parameters requested

TxConfirmation **Tags:** atp.Status=draft

*Status:* DRAFT

*Status:* DRAFT

**Params**

d

c

*Status:* DRAFT

*Service ID [hex]* 0x0A *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* CV2x.h

*Parameters (in)*

<span id="page-36-0"></span>**[CP\_SWS\_CV2x\_01070]**

**[CP\_SWS\_CV2x\_01071]**

**[CP\_SWS\_CV2x\_01072]**

**[CP\_SWS\_CV2x\_01073]**

*Status:* DRAFT

E\_NOT\_OK.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00487](#page-10-2)

shall raise the development error CV2X\_E\_UNINIT.c

the development error CV2X\_E\_PARAM\_POINTER.c

raise the development error CV2X\_E\_PARAM\_POINTER.c

dIf development error detection is enabled: the function CV2x\_GetBufCV2xPC5TxParams shall check that the service CV2x\_Init was previously called. If the check fails, the function CV2x\_GetBufCV2xPC5TxParams

dIf development error detection is enabled: the function CV2x\_GetBufCV2xPC5TxParams shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_GetBufCV2xPC5TxParams shall raise the development error CV2X\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return

dIf development error detection is enabled: the function CV2x\_GetBufCV2xPC5TxParams shall check the parameter TxParamIds for being valid. If the check fails, the function CV2x\_GetBufCV2xPC5TxParams shall raise

dIf development error detection is enabled: the function CV2x\_GetBufCV2xPC5TxParams shall check the parameter ParamValues for being valid. If the check fails, the function CV2x\_GetBufCV2xPC5TxParams shall

37 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-37-0"></span>**8.3.11 CV2x\_SetBufCV2xPC5TxParams**

*Service Name* CV2x\_SetBufCV2xPC5TxParams (draft)

)

*Service ID [hex]* 0x0B *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* CV2x.h

**[CP\_SWS\_CV2x\_01075]**

**[CP\_SWS\_CV2x\_01076]**

*Status:* DRAFT

*Status:* DRAFT

E\_NOT\_OK.c

*Parameters (in)*

*Syntax* Std\_ReturnType CV2x\_SetBufCV2xPC5TxParams ( uint8 CtrlId,

Eth\_BufIdxType BufId,

uint32\* ParamValues, uint8 NumParams

**Params**

d

c

*Status:* DRAFT

**[CP\_SWS\_CV2x\_01074] Definition of API function CV2x\_SetBufCV2xPC5Tx**

[const CV2x\\_BufCV2xPC5TxParamIdType\\*](#page-20-1) TxParamIds,

TxParamIds IDs of the Parameter that are requested

NumParams Number of Parameters are requested

*Description* Set values related to the transmit direction for a specific buffer (packet to be sent). For example,

dIf development error detection is enabled: the function CV2x\_SetBufCV2xPC5TxParams shall check that the service CV2x\_Init was previously called. If the check fails, the function CV2x\_SetBufCV2xPC5TxParams

dIf development error detection is enabled: the function CV2x\_SetBufCV2xPC5TxParams shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_SetBufCV2xPC5TxParams shall raise the development error CV2X\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return

38 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

BufId Index of the buffer resource

*Return value* Std\_ReturnType E\_OK: Success E\_NOT\_OK: failed reading parameters

this can be PPPP belonging to one single packet.

**Tags:** atp.Status=draft

shall raise the development error CV2X\_E\_UNINITc

CtrlId Index of the controller within the context of the Cellular V2X Driver

ParamValues Values of the Parameters that are provided to the transmit radio

dIf development error detection is enabled: the function CV2x\_SetBufCV2xPC5TxParams shall check the parameter BufId for being valid. If the check fails, the function CV2x\_SetBufCV2xPC5TxParams shall raise the development error CV2X\_E\_INV\_PARAM otherwise (if DET is disabled) return

dIf development error detection is enabled: the function CV2x\_SetBufCV2xPC5TxParams shall check the parameter TxParamIds for being valid. If the check fails, the function CV2x\_SetBufCV2xPC5TxParams shall raise

dIf development error detection is enabled: the function CV2x\_SetBufCV2xPC5TxParams shall check the parameter ParamValues for being valid. If the check fails, the function CV2x\_SetBufCV2xPC5TxParams shall raise

**[CP\_SWS\_CV2x\_01080] Definition of API function CV2x\_GetChanCV2xPC5Tx**

[const CV2x\\_GetChanTxParamIdType\\*](#page-21-3) ParamIds,

5

39 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

**[CP\_SWS\_CV2x\_01077]**

**[CP\_SWS\_CV2x\_01078]**

**[CP\_SWS\_CV2x\_01079]**

the development error CV2X\_E\_PARAM\_POINTER.c

the development error CV2X\_E\_PARAM\_POINTER.c

<span id="page-38-0"></span>**8.3.12 CV2x\_GetChanCV2xPC5TxParams**

*Service Name* CV2x\_GetChanCV2xPC5TxParams (draft)

)

*Service ID [hex]* 0x0C *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CV2x\_GetChanCV2xPC5TxParams ( uint8 CtrlId, uint8 ChannelId,

> uint32\* ParamValues, uint8 NumParams

*Status:* DRAFT

E\_NOT\_OK.c

*Status:* DRAFT

*Status:* DRAFT

**Params**

d

*Status:* DRAFT

4

*Parameters (in)*

c

*Parameters (inout)* None

*Available via* CV2x.h

**[CP\_SWS\_CV2x\_01081]**

**[CP\_SWS\_CV2x\_01082]**

**[CP\_SWS\_CV2x\_01083]**

**[CP\_SWS\_CV2x\_01084]**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

E\_NOT\_OK.c

*Status:* DRAFT

ChannelId Index of Transceiver's Radio Channel ParamIds IDs of the Parameters to read

dThe function CV2x\_GetChanCV2xPC5TxParams shall use the type mapping form

dIf development error detection is enabled: the function CV2x\_GetChanCV2xPC5TxParams shall check that the service CV2x\_Init was previously called. If the check fails, the function CV2x\_GetChanCV2xPC5TxParams

dIf development error detection is enabled: the function CV2x\_GetChanCV2xPC5TxParams shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_GetChanCV2xPC5TxParams shall raise the development error CV2X\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return

dIf development error detection is enabled: the function CV2x\_GetChanCV2xPC5TxParams shall check the parameter ChannelId for being valid. If the check fails, the function CV2x\_GetChanCV2xPC5TxParams shall raise

40 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

NumParams Number of parameters to read

*Return value* Std\_ReturnType E\_OK: Success E\_NOT\_OK: failed reading parameters *Description* Read values related to the receive direction of the channel. For example, this could be a

*Parameters (out)* ParamValues Value of the requested Parameters

SWS\_CV2x\_00027 for the ParamIds and ParamValues parmeters.c

shall raise the development error CV2X\_E\_UNINIT .c

the development error CV2X\_E\_PARAM\_POINTER.c

Channel Busy Ratio (CBR) **Tags:** atp.Status=draft

CtrlId Index of the controller within the context of the Cellular V2X Driver (Transceiver Id)

dIf development error detection is enabled: the function CV2x\_GetChanCV2xPC5TxParams shall check the parameter ParamIds for being valid. If the check fails, the function CV2x\_GetChanCV2xPC5TxParams shall raise

dIf development error detection is enabled: the function CV2x\_GetChanCV2xPC5TxParams shall check the parameter ParamsValues for being valid. If the check fails, the function CV2x\_GetChanCV2xPC5TxParams shall

**[CP\_SWS\_CV2x\_02001] Definition of scheduled function CV2x\_MainFunction**

*Description* Support for indirect transmissions (extended frame timing constraints). Used for polling state

41 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

changes. Calls EthIf\_CtrlModeIndication when the controller mode changed.

**[CP\_SWS\_CV2x\_01085]**

**[CP\_SWS\_CV2x\_01086]**

<span id="page-40-0"></span>**8.4 Callback notifications**

<span id="page-40-1"></span>**8.5 Scheduled functions**

*Service Name* CV2x\_MainFunction (draft) *Syntax* void CV2x\_MainFunction ( void )

**Tags:** atp.Status=draft

<span id="page-40-2"></span>**8.5.1 CV2x\_MainFunction**

*Service ID [hex]* 0x10

*Available via* SchM\_CV2x.h

*Status:* DRAFT

d

c

the development error CV2X\_E\_PARAM\_POINTER.c

raise the development error CV2X\_E\_PARAM\_POINTER.c

The Cellular V2X Driver does not provide any callback functions.

*Status:* DRAFT

*Status:* DRAFT

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

out. Triggered by previous <EthDrv>\_SetController Mode call. Can directly be called within the trigger

received by the indexed controller

dThe function CV2x\_MainFunction is used for polling state changes.

dThe function CV2x\_MainFunction is used for hardware / software implementation spe-

This chapter defines all external interfaces, which are required to fulfill the core func-

**[CP\_SWS\_CV2x\_02004] Definition of mandatory interfaces required by module**

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

EthIf\_CtrlModeIndication EthIf.h Called asynchronously when mode has been read

EthIf\_RxIndication EthIf.h Receive indication of an Ethernet frame which was

dThe Cellular V2X Driver shall ignore the input Parameter FrameType and PhysAddr in the function EthIf\_RxIndication, as FrameType is not used in Cellular V2X communication and PhysAddr is obtained by the function EthIf\_GetBufCV2xPC5RxParams.c

42 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

EthIf\_TxConfirmation EthIf.h Confirms frame transmission by the indexed

functions.

controller

*API Function Header File Description*

EthIf\_CtrlModeIndication shall be called when the controller mode changed.c

**[CP\_SWS\_CV2x\_02002]**

**[CP\_SWS\_CV2x\_02003]**

cific execution of cyclic tasks.c

<span id="page-41-0"></span>**8.6 Expected interfaces**

<span id="page-41-1"></span>**8.6.1 Mandatory interfaces**

tionality of the module.

**[CP\_SWS\_CV2x\_02005]**

*Status:* DRAFT

**CV2x** d

c

*Status:* DRAFT

*Status:* DRAFT

This chapter defines all external interfaces, which are required to fulfill an optional

**[CP\_SWS\_CV2x\_02009] Definition of optional interfaces requested by module**

43 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

The Cellular V2X Driver does not use configurable interfaces.

<span id="page-42-0"></span>**8.6.2 Optional interfaces**

functionality of the module.

<span id="page-42-1"></span>**8.6.3 Configurable interfaces**

**CV2x** d

c

The Cellular V2X Driver will interact with Ethernet Interface in the same way as the

44 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-43-0"></span>**9 Sequence diagrams**

Ethernet Driver, see sequence diagrams in [\[6\]](#page-7-8).

<span id="page-44-0"></span>**10 Configuration specification**

which are not supported by the implementation.c

module.

**[CP\_SWS\_CV2x\_03001]**

**[CP\_SWS\_CV2x\_03002]**

build time configuration.c

*Status:* DRAFT

<span id="page-44-2"></span>**10.1.1 Variant**

*Status:* DRAFT

<span id="page-44-3"></span>**10.1.2 CV2x**

*Status:* DRAFT

<span id="page-44-4"></span>**Module Name** CV2x

**Post-Build Variant Support** true

d

Chapter [10.1](#page-44-1) specifies the structure (containers) and the parameters of the CV2x

dThe Cellular V2X Driver module shall reject configurations with partition mappings,

dThe Cellular V2X Driver module shall support pre-compile time, link time and post-

Chapter 10.2 specifies additionally published information of the CV2x module.

<span id="page-44-1"></span>**10.1 Containers and configuration parameters**

**[ECUC\_CV2x\_00001] Definition of EcucModuleDef CV2x**

**Description** Configuration of the CV2x module (Cellular V2X Driver).

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

45 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

The following chapters summarize all configuration parameters.

containers of the AUTOSAR CV2x module.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Included Containers**

<span id="page-45-0"></span>**10.1.3 CV2xGeneral**

**Container Name** CV2xGeneral **Parent Container** [CV2x](#page-44-4)

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

**Container Name Multiplicity Scope / Dependency**

**Description** General Configuration of Cellular V2X Driver

<span id="page-45-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[CV2xDevErrorDetect](#page-46-0) 1 [\[ECUC\\_CV2x\\_00004\]](#page-46-1) [CV2xIndex](#page-46-2) 1 [\[ECUC\\_CV2x\\_00005\]](#page-46-3) [CV2xMainFunctionPeriod](#page-47-0) 1 [\[ECUC\\_CV2x\\_00006\]](#page-47-1) [CV2xVersionInfoApi](#page-47-2) 1 [\[ECUC\\_CV2x\\_00007\]](#page-47-3) [CV2xEcucPartitionRef](#page-48-1) 0..\* [\[ECUC\\_CV2x\\_00008\]](#page-48-2)

46 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

[CV2xConfigSet](#page-49-1) 1 This container contains the configuration parameters and sub

**[ECUC\_CV2x\_00002] Definition of EcucParamConfContainerDef CV2xGeneral**

[CV2xGeneral](#page-45-1) 1 General Configuration of Cellular V2X Driver

<span id="page-46-1"></span>**[ECUC\_CV2x\_00004] Definition of EcucBooleanParamDef CV2xDevErrorDetect**

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF. - true:

**Link time** –

**Post-build time** –

**Description** Specifies the InstanceId of this module instance. If only one instance ispresent, it shall

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

47 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-46-3"></span>**[ECUC\_CV2x\_00005] Definition of EcucIntegerParamDef CV2xIndex**

<span id="page-46-2"></span>have the Id 0.

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

<span id="page-46-0"></span>detection and notification is enabled. - false: detection and notification is disabled.

*Status:* DRAFT

**Parameter Name** CV2xDevErrorDetect **Parent Container** [CV2xGeneral](#page-45-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CV2xIndex **Parent Container** [CV2xGeneral](#page-45-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

d

c

d

c

<span id="page-47-1"></span>**[ECUC\_CV2x\_00006] Definition of EcucFloatParamDef CV2xMainFunctionPeriod**

**Description** Specifies the period of main function CV2x\_MainFunction in seconds. Cellular V2X

**Link time** –

**Post-build time** –

<span id="page-47-3"></span>**[ECUC\_CV2x\_00007] Definition of EcucBooleanParamDef CV2xVersionInfoApi**

**Tags:** atp.Status=draft

<span id="page-47-0"></span>driver does not require this information but the BSW scheduler.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

48 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

*Status:* DRAFT

**Parameter Name** CV2xMainFunctionPeriod

**Parent Container** [CV2xGeneral](#page-45-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CV2xVersionInfoApi **Parent Container** [CV2xGeneral](#page-45-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Enables / Disables version info API.

<span id="page-47-2"></span>**Tags:** atp.Status=draft

d

c

d

c

<span id="page-48-2"></span>**[ECUC\_CV2x\_00008] Definition of EcucReferenceDef CV2xEcucPartitionRef**

**Description** Maps the Cellular V2X driver to zero or multiple ECUC partitions to make the modules

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

instance in each of the partitions.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

dThe module will operate as an independent instance in each of the partitions, means

dIf CV2xEcucPartitionRef references one or more ECUC partitions, CV2xCtrlEcucPartitionRef shall have a multiplicity of one and reference one of

**[ECUC\_CV2x\_00003] Definition of EcucParamConfContainerDef CV2xConfigSet**

49 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

**Tags:** atp.Status=draft

<span id="page-48-1"></span>API available in this partition. The Cellular V2X driver will operate as an independent

*Status:* DRAFT

**Parameter Name** CV2xEcucPartitionRef **Parent Container** [CV2xGeneral](#page-45-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**[CP\_SWS\_CV2x\_CONSTR\_00241]**

**[CP\_SWS\_CV2x\_CONSTR\_00242]**

these ECUC partitions as well.c

<span id="page-48-0"></span>**10.1.4 CV2xConfigSet**

the called API will only target the partition it is called in.c

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

d

d

c

**Container Name** CV2xConfigSet

**Description** This container contains the configuration parameters and sub containers of the

**Tags:** atp.Status=draft

**[ECUC\_CV2x\_00009] Definition of EcucParamConfContainerDef CV2xCtrlConfig**

<span id="page-49-1"></span>AUTOSAR CV2x module. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

[CV2xCtrlConfig](#page-49-2) 1 Configuration of individual controller

**Parent Container** [CV2x](#page-44-4)

**Configuration Parameters**

**No Included Parameters**

<span id="page-49-0"></span>**10.1.5 CV2xCtrlConfig**

**Container Name** CV2xCtrlConfig **Parent Container** [CV2xConfigSet](#page-49-1)

**Description** Configuration of individual controller

<span id="page-49-2"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[CV2xCtrlId](#page-50-0) 1 [\[ECUC\\_CV2x\\_00010\]](#page-50-1) [CV2xCtrlRxBufLenByte](#page-50-2) 1 [\[ECUC\\_CV2x\\_00011\]](#page-50-3) [CV2xCtrlRxBufTotal](#page-51-0) 1 [\[ECUC\\_CV2x\\_00013\]](#page-51-1) [CV2xCtrlTxBufLenByte](#page-51-2) 1 [\[ECUC\\_CV2x\\_00012\]](#page-51-3) [CV2xCtrlTxBufTotal](#page-52-0) 1 [\[ECUC\\_CV2x\\_00014\]](#page-52-1) [CV2xCtrlEcucPartitionRef](#page-52-2) 0..1 [\[ECUC\\_CV2x\\_00015\]](#page-52-3)

[CV2xDemEventParameterRefs](#page-53-1) 0..1 Container for the references to DemEventParameter elements

50 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

**Tags:** atp.Status=draft

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Included Containers**

c

d

<span id="page-50-1"></span>**[ECUC\_CV2x\_00010] Definition of EcucIntegerParamDef CV2xCtrlId**

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Limits the maximum receive buffer length (frame length) in bytes. **Tags:** atp.Status=draft

<span id="page-50-3"></span>**[ECUC\_CV2x\_00011] Definition of EcucIntegerParamDef CV2xCtrlRxBufLenByte**

<span id="page-50-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

51 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-50-0"></span>**Pre-compile time** X All Variants

**Description** Specifies the instance ID of the configured controller. **Tags:** atp.Status=draft

c

d

c

d

c

*Status:* DRAFT

**Parameter Name** CV2xCtrlId **Parent Container** [CV2xCtrlConfig](#page-49-2)

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** CV2xCtrlRxBufLenByte **Parent Container** [CV2xCtrlConfig](#page-49-2)

**Type** EcucIntegerParamDef

**Range** 0 .. 131071

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

<span id="page-51-1"></span>**[ECUC\_CV2x\_00013] Definition of EcucIntegerParamDef CV2xCtrlRxBufTotal**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-51-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

52 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-51-3"></span>**[ECUC\_CV2x\_00012] Definition of EcucIntegerParamDef CV2xCtrlTxBufLenByte**

**Description** Limits the maximum transmit buffer length (frame length) in bytes. **Tags:** atp.Status=draft

*Status:* DRAFT

**Parameter Name** CV2xCtrlRxBufTotal **Parent Container** [CV2xCtrlConfig](#page-49-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CV2xCtrlTxBufLenByte **Parent Container** [CV2xCtrlConfig](#page-49-2)

**Type** EcucIntegerParamDef

**Range** 0 .. 131071

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Description** Configures the number of receive buffers.

<span id="page-51-0"></span>**Tags:** atp.Status=draft

d

c

d

c

<span id="page-52-1"></span>**[ECUC\_CV2x\_00014] Definition of EcucIntegerParamDef CV2xCtrlTxBufTotal**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-52-2"></span>referenced is a subset of the ECUC partitions where the Cellular V2X driver is mapped

<span id="page-52-3"></span>**[ECUC\_CV2x\_00015] Definition of EcucReferenceDef CV2xCtrlEcucPartitionRef**

**Description** Maps the Cellular V2X controller to zero or one ECUC partitions. The ECUC partition

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

53 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

*Status:* DRAFT

**Parameter Name** CV2xCtrlTxBufTotal **Parent Container** [CV2xCtrlConfig](#page-49-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CV2xCtrlEcucPartitionRef

**Type** Reference to EcucPartition

to.

**Tags:** atp.Status=draft

**Parent Container** [CV2xCtrlConfig](#page-49-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Configures the number of transmit buffers.

<span id="page-52-0"></span>**Tags:** atp.Status=draft

d

c

d

c

<span id="page-53-0"></span>**10.1.6 CV2xDemEventParameterRefs**

**Container Name** CV2xDemEventParameterRefs

**Parent Container** [CV2xCtrlConfig](#page-49-2)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** CV2X\_E\_ACCESS

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Parent Container** [CV2xDemEventParameterRefs](#page-53-1)

c

d

**ParameterRefs** *Status:* DRAFT

d

**[ECUC\_CV2x\_00016] Definition of EcucParamConfContainerDef CV2xDemEvent**

**Description** Container for the references to DemEventParameter elements which shall be invoked

vendor-specific error references.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[CV2X\\_E\\_ACCESS](#page-53-2) 0..1 [\[ECUC\\_CV2x\\_00017\]](#page-53-3)

<span id="page-53-3"></span>**[ECUC\_CV2x\_00017] Definition of EcucReferenceDef CV2X\_E\_ACCESS**

<span id="page-53-2"></span>access failed" has occured. **Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

54 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

**Type** Symbolic name reference to DemEventParameter

**Description** Reference to the DemEventParameter which shall be issued when the error "Controller

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-53-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

55 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

**Scope / Dependency** scope: local

c

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-55-0"></span>**A Not applicable requirements**

56 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

None

<span id="page-56-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

**AUTOSAR Release R23-11**

<span id="page-56-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-56-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-56-4"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-56-5"></span>**B.1.4 Added Constraints in R24-11**

<span id="page-56-6"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-56-7"></span>**B.1.6 Deleted Constraints in R24-11**

**Number Heading**

[\[CP\\_SWS\\_CV2x\\_-](#page-18-5)

[01001\]](#page-18-5)

none

none

none

none

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-56-1"></span>**B.1 Traceable item history of this document according to**

Definition of imported datatypes of module CV2x

**Table B.1: Changed Specification Items in R24-11**

57 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-57-0"></span>**B.1.7 Added Specification Items in R23-11**

<span id="page-57-1"></span>**B.1.8 Changed Specification Items in R23-11**

<span id="page-57-2"></span>**B.1.9 Deleted Specification Items in R23-11**

<span id="page-57-3"></span>**B.1.10 Added Constraints in R23-11**

<span id="page-57-4"></span>**B.1.11 Changed Constraints in R23-11**

<span id="page-57-5"></span>**B.1.12 Deleted Constraints in R23-11**

58 of 58 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

none

none

none

none

none

none