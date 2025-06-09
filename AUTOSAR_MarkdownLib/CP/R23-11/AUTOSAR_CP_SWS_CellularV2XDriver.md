**Document Title** Specification of Cellular

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1030

Vehicle-2-X Driver

**Document Change History**

1 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

• No content changes

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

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

[8 API specification](#page-16-0) 17

3 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

[8.1 Imported types](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.2 Type definitions](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.2.1 CV2x\\_ConfigType](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.2.2 CV2x\\_StateType](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.2.3 CV2x\\_BufCV2xPC5RxParamIdType](#page-17-1) . . . . . . . . . . . . . . . 18 [8.2.4 CV2x\\_BufCV2xPC5TxParamIdType](#page-18-0) . . . . . . . . . . . . . . . 19 [8.2.5 CV2x\\_GetChanTxParamIdType](#page-18-1) . . . . . . . . . . . . . . . . . 19 [8.3 Function definitions](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3.1 CV2x\\_Init](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3.2 CV2x\\_GetVersionInfo](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . 21 [8.3.3 CV2x\\_SetControllerMode](#page-20-1) . . . . . . . . . . . . . . . . . . . . . 21 [8.3.4 CV2x\\_GetControllerMode](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [8.3.5 CV2x\\_ProvideTxBuffer](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.6 CV2x\\_Transmit](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[7.1 Cellular V2X BSW stack](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.1 Indexing scheme](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.2 General requirements](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.3 Per-packet-base parameters](#page-12-0) . . . . . . . . . . . . . . . . . . . 13 [7.1.4 Key/Value parameter mapping](#page-12-1) . . . . . . . . . . . . . . . . . . 13 [7.2 Error Classification](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.1 Development Errors](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.2 Runtime Errors](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.3 Transient Faults](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.4 Production Errors](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.5 Extended Production Errors](#page-14-5) . . . . . . . . . . . . . . . . . . . . 15

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Driver Services](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[8.3.7 CV2x\\_TxConfirmation](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.8 CV2x\\_Receive](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.9 CV2x\\_GetBufCV2xPC5RxParams](#page-28-0) . . . . . . . . . . . . . . . . 29 [8.3.10 CV2x\\_GetBufCV2xPC5TxParams](#page-29-0) . . . . . . . . . . . . . . . . 30 [8.3.11 CV2x\\_SetBufCV2xPC5TxParams](#page-30-0) . . . . . . . . . . . . . . . . 31 [8.3.12 CV2x\\_GetChanCV2xPC5TxParams](#page-31-0) . . . . . . . . . . . . . . . 32 [8.4 Callback notifications](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.5 Scheduled functions](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.5.1 CV2x\\_MainFunction](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6 Expected interfaces](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.6.1 Mandatory interfaces](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . 34 [8.6.2 Optional interfaces](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.6.3 Configurable interfaces](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . 34

[9 Sequence diagrams](#page-34-0) 35

[10 Configuration specification](#page-35-0) 36

[A Not applicable requirements](#page-42-0) 43

[B Change history of AUTOSAR traceable items](#page-43-0) 44

4 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

[lease R23-11](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [B.1.1 Added Specification Items in R23-11](#page-43-2) . . . . . . . . . . . . . . . 44 [B.1.2 Changed Specification Items in R23-11](#page-43-3) . . . . . . . . . . . . . 44 [B.1.3 Deleted Specification Items in R23-11](#page-43-4) . . . . . . . . . . . . . . 44 [B.1.4 Added Constraints in R23-11](#page-43-5) . . . . . . . . . . . . . . . . . . . 44 [B.1.5 Changed Constraints in R23-11](#page-43-6) . . . . . . . . . . . . . . . . . 44 [B.1.6 Deleted Constraints in R23-11](#page-43-7) . . . . . . . . . . . . . . . . . . 44

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-43-1)

[10.1 Containers and configuration parameters](#page-35-1) . . . . . . . . . . . . . . . . . . 36 [10.1.1 Variant](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [10.1.2 CV2x](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [10.1.3 CV2xGeneral](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [10.1.4 CV2xConfigSet](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [10.1.5 CV2xCtrlConfig](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [10.1.6 CV2xDemEventParameterRefs](#page-41-0) . . . . . . . . . . . . . . . . . . 42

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

5 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

1. Typically, Cellular V2X hardware includes both Cellular V2X RF transceiver and Cellular V2X Controller. There is no separated Cellular V2X transceiver/controller in the market, and cellular V2X transceiver is not controlled directly by ECU, therefore transceiver driver for Cellular V2X is not needed. In order to keep the naming consistent in AUTOSAR, "controller" is also used in this document to present the

2. The Cellular V2X driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Cellular V2X driver can be carried out largely

The bases for this document are the Chinese LTE-V2X based standards [\[1\]](#page-7-3) [\[2\]](#page-7-4). It is

6 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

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

7 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

rect Communication for V2X Service

control and user plane for ProSe (Proximity-based Services) Di-

The glossary below includes acronyms and abbreviations relevant to the Cellular V2X

<span id="page-7-0"></span>**3 Related documentation**

communication

lar communication <http://www.ccsa.org.cn/>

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

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-7-3"></span>[1] YD/T 3707-2020:Technical requirements of network layer of LTE-based vehicular

<span id="page-7-4"></span>[2] YD/T 3756-2020:Technical requirement of vehicle terminal for LTE-based vehicu-

AUTOSAR provides a General Specification on Basic Software modules [\[4\]](#page-7-6), which is

Thus, the specification SWS BSW General [\[4\]](#page-7-6) shall be considered as additional and

8 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-8-0"></span>**4 Constraints and assumptions**

be extended in future release of AUTOSAR standard.

broadcast based packet transport services in R22-11.

• Cellular V2X Driver supports LTE-V2X PC5 only as defined by NTCAS and CCSA [\[1\]](#page-7-3) [\[2\]](#page-7-4). Other cellular based wireless communication (e.g. LTE Uu interface) can

• CV2x module support non-IP (i.e. DSMP) transmission only and mainly focus on

• It is not possible to transmit data, which exceeds the available buffer size of the

• Common parameters for access layer in cellular V2X hardware is usually preconfigured, thus common parameter setting(i.e. Transmit power, Center Frequency)

• The Microcontroller Abstraction Layer Multi-Core Distribution Concept is implemented as "draft" in this software specification. Refer to chapter [10](#page-35-0) for more

9 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-8-1"></span>**4.1 Limitations**

used controller.

information.

is not supported in this release.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

This specification is applicable to all car domains.

<span id="page-9-0"></span>**5 Dependencies to other modules**

Modules that use Cellular V2X Driver module:

• Ethernet Interface (EthIf)

izing the Wireless Ethernet driver.

*()*

<span id="page-9-1"></span>**5.1 Driver Services**

This chapter lists the modules interacting with the Cellular V2X Driver module.

**[CP\_SWS\_CV2x\_00001]**{DRAFT} dIf the Cellular V2X controller is on-chip, the Cellu-

**[CP\_SWS\_CV2x\_00002]**{DRAFT} dIf an off-chip Cellular V2X controller is used, the Wireless Ethernet driver shall use services of other MCAL drivers (e.g. SPI, DIO).c*()*

Note: In this case, the Cellular V2X Driver is not any more part of the Microcontroller Abstraction Layer but put part of the ECU abstraction layer. Therefore, it is theoretically

**Implementation hint:** If the Cellular V2X driver uses services of other MCAL drivers (e.g. SPI, DIO), it must be ensured that these drivers are up and running before initial-

**[CP\_SWS\_CV2x\_00003]**{DRAFT} dAll the Cellular V2X Driver interfaces shall be implemented in a non-blocking manner. In cases where the action can be performed immediately and automically, the confirmation is reported in the request function's return code. Alternatively, the initiation of an action is performed by a call to a "request" function and the result of the action is reported by a corresponding "confirm" callback.c

10 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

lar V2X Driver module shall not use any service of other drivers.c*()*

allowed to use any Microcontroller Abstraction layer driver it needs.

[\[CP\\_SWS\\_CV2x\\_00015\]](#page-12-2) [\[CP\\_SWS\\_CV2x\\_00017\]](#page-12-3) [\[CP\\_SWS\\_CV2x\\_00019\]](#page-12-4) [\[CP\\_SWS\\_CV2x\\_00021\]](#page-12-5) [\[CP\\_SWS\\_CV2x\\_00023\]](#page-12-6) [\[CP\\_SWS\\_CV2x\\_00024\]](#page-13-0) [\[CP\\_SWS\\_CV2x\\_00025\]](#page-13-1) [\[CP\\_SWS\\_CV2x\\_00026\]](#page-13-2) [\[CP\\_SWS\\_CV2x\\_00027\]](#page-13-3) [\[CP\\_SWS\\_CV2x\\_00031\]](#page-13-4)

[\[CP\\_SWS\\_CV2x\\_01064\]](#page-28-1) [\[CP\\_SWS\\_CV2x\\_01070\]](#page-29-1)

<span id="page-10-0"></span>**6 Requirements Tracing**

<span id="page-10-2"></span>**[SRS\_BSW\_00487]** Errors for module initialization shall

<span id="page-10-1"></span>**[CP\_SRS\_CnV2X\_-**

**00301]**

**Requirement Description Satisfied by**

follow a naming rule

The Access layer of Chinese V2X Communication shall be compliant to CCSA specification of Air Interface for LTE-based Vehicular Communication

**Table 6.1: RequirementsTracing**

11 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-11-0"></span>**7 Functional specification**

<span id="page-11-1"></span>**7.1 Cellular V2X BSW stack**

as describe in the Ethernet driver [\[5\]](#page-7-7).

receiving and transmitting respectively.c*()*

dex to abstract the access for hardware abstraction layer.c*()*

buffer processed by Cellular V2X Driver API functions.c*()*

which are calling interfaces of the Cellular V2X Driver module.

<span id="page-11-2"></span>**7.1.1 Indexing scheme**

APIs defined in chapter 8.3.

fId> only.c*()*

Cellular V2X Driver.c*()*

<span id="page-11-3"></span>**7.1.2 General requirements**

the argument.

The Cellular V2X driver provides communications by accessing the Cellular V2X radio and enables Chinese V2X service. On transmission, the driver writes the packet into an appropriate buffer inside the Cellular V2X driver, on packet reception the Cellular V2X driver calls the receive packet callback function with the packet content passed in

As part of the AUTOSAR Layered Software Architecture, the Cellular V2X BSW modules also form a layered software stack. To implement V2X services, the Ethernet Interface (EthIf) module can access one or several controllers using the Cellular V2X Driver layer, which can be made up of one or several Cellular V2X driver modules.

Users of the Cellular V2X driver identify controller resources using an indexing scheme

**[CP\_SWS\_CV2x\_00010]**{DRAFT} dThe Cellular V2X Driver is using a zero-based in-

Note: The index CV2xCtrlId within configuration corresponds to the augment CtrlId in

**[CP\_SWS\_CV2x\_00011]**{DRAFT} dA buffer index (BufId) identifies a Cellular V2X

**[CP\_SWS\_CV2x\_00028]**{DRAFT} dEach controller's buffers are identified by buffer indexes 0 to (n-1) where n is the number of buffers processed by the corresponding controller, and it can be configured by CV2xCtrlRxBufTotal and CV2xCtrlTxBufTotal for

**[CP\_SWS\_CV2x\_00029]**{DRAFT} dBuffer indexes are valid within a tuple <CtrlId, Bu-

**[CP\_SWS\_CV2x\_00030]**{DRAFT} dA BufId uniquely identifies the buffer used for a

This chapter lists requirements that shall be fulfilled by Cellular V2X Driver module implementations. The Cellular V2X Driver module environment comprises all modules

12 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

**[CP\_SWS\_CV2x\_00012]**{DRAFT} dThe Cellular V2X Driver shall ensure that the base addresses of all reception and transmission buffers fulfill the memory alignment requirements for all AUTOSAR data types of the respective platform such that efficient

**[CP\_SWS\_CV2x\_00013]**{DRAFT} dThe Cellular V2X Driver shall call EthIf\_TxConfirmation to indicate a successful transmission from the Interrupt routine (if the notification has been enabled through EthIfTxConfirmationFunction).c*()*

**[CP\_SWS\_CV2x\_00014]**{DRAFT} dThe Cellular V2X Driver shall call EthIf\_RxIndication to indicate a successful reception from the Interrupt routine.c

For the Cellular V2X Driver it is important to be able to configure the transmission and

<span id="page-12-2"></span>**[CP\_SWS\_CV2x\_00015]**{DRAFT} dThe Cellular V2X Driver shall provide an API CV2x\_GetBufCV2xPC5RxParams that provide a sequence of buffer-based reception

<span id="page-12-3"></span>**[CP\_SWS\_CV2x\_00017]**{DRAFT} dThe Cellular V2X Driver shall provide an API CV2x\_GetBufCV2xPC5TxParams that provide a sequence of buffer-based transmis-

<span id="page-12-4"></span>**[CP\_SWS\_CV2x\_00019]**{DRAFT} dThe Cellular V2X Driver shall provide an API CV2x\_SetBufCV2xPC5TxParams that sets a sequence of buffer-based transmission

<span id="page-12-5"></span>**[CP\_SWS\_CV2x\_00021]**{DRAFT} dFor unique reference to transmission and reception parameters of a sent or received Cellular V2X packet respectively, unique enumer-

<span id="page-12-6"></span>**[CP\_SWS\_CV2x\_00023]**{DRAFT} dAPI CV2x\_GetBufCV2xPC5RxParams using the type CV2x\_BufCV2xPC5RxParamIdType shall convert the following parameters de-

13 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

the reception parameters for a destined radio of the Cellular V2X.

parameters related to a received packet.c*[\(CP\\_SRS\\_CnV2X\\_00301\)](#page-10-1)*

sion parameters related to a transmitted packet.c*[\(CP\\_SRS\\_CnV2X\\_00301\)](#page-10-1)*

parameters related to a transmitted packet.c*[\(CP\\_SRS\\_CnV2X\\_00301\)](#page-10-1)*

ation values shall be used within this module.c*[\(CP\\_SRS\\_CnV2X\\_00301\)](#page-10-1)*

fined in [\[1\]](#page-7-3) to uint32 or uint8 type.c*[\(CP\\_SRS\\_CnV2X\\_00301\)](#page-10-1)*

DMA and Memcopy operations are possible.c*()*

<span id="page-12-0"></span>**7.1.3 Per-packet-base parameters**

<span id="page-12-1"></span>**7.1.4 Key/Value parameter mapping**

*()*

<span id="page-13-0"></span>**[CP\_SWS\_CV2x\_00024]**{DRAFT} d

c*[\(CP\\_SRS\\_CnV2X\\_00301\)](#page-10-1)*

c*[\(CP\\_SRS\\_CnV2X\\_00301\)](#page-10-1)*

c*[\(CP\\_SRS\\_CnV2X\\_00301\)](#page-10-1)*

to uint32 type.c*[\(CP\\_SRS\\_CnV2X\\_00301\)](#page-10-1)*

<span id="page-13-4"></span>**[CP\_SWS\_CV2x\_00031]**{DRAFT} d

<span id="page-13-2"></span>**[CP\_SWS\_CV2x\_00026]**{DRAFT} d

*[CnV2X\\_00301\)](#page-10-1)*

*ParamId ParamValue Type*

<span id="page-13-1"></span>**[CP\_SWS\_CV2x\_00025]**{DRAFT} dAPI CV2x\_GetBufCV2xPC5TxParams and API CV2x\_SetBufCV2xPC5TxParams using the CV2x\_BufCV2xPC5TxParamIdType shall convert the following parameters defined in [\[1\]](#page-7-3) to uint32 or uint8 type.c*[\(CP\\_SRS\\_-](#page-10-1)*

*ParamId ParamValue Type*

<span id="page-13-3"></span>**[CP\_SWS\_CV2x\_00027]**{DRAFT} dAPI CV2x\_GetChanTxParamIdType using the CV2x\_GetChanTxParamIdType shall convert the following parameters defined in [\[1\]](#page-7-3)

14 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

*ParamId ParamValue Type*

CV2X\_GETCHRXPID\_CBR uint32 CV2X\_GETCHRXPID\_TP uint32 CV2X\_GETCHRXPID\_SYNC\_TYPE uint32 CV2X\_GETCHRXPID\_SYNC\_STATUS uint32

CV2X\_BUFCV2XPC5TXPID\_PDCP\_SDU\_TYPE uint8 CV2X\_BUFCV2XPC5TXPID\_SRC\_LAYER2\_ID uint32 CV2X\_BUFCV2XPC5TXPID\_DST\_LAYER2\_ID uint32 CV2X\_BUFCV2XPC5TXPID\_PPPP uint8 CV2X\_BUFCV2XPC5TXPID\_CBR uint8 CV2X\_BUFCV2XPC5TXPID\_TRAFFIC\_PERIOD uint32 CV2X\_BUFCV2XPC5TXPID\_SRC\_IP\_ADDR uint32 CV2X\_BUFCV2XPC5TXPID\_TRANSACTION\_ID\_32 uint32

CV2X\_BUFCV2XPC5RXPID\_SRC\_LAYER2\_ID uint32 CV2X\_BUFCV2XPC5RXPID\_DST\_LAYER2\_ID uint32 CV2X\_BUFCV2XPC5RXPID\_PPPP uint8 CV2X\_BUFCV2XPC5RXPID\_CBR uint8 CV2X\_BUFCV2XPC5RXPID\_MAX\_DATA\_RATE uint32 CV2X\_BUFCV2XPC5RXPID\_TRANSACTION\_ID\_32 uint32

CV2X\_E\_INV\_CTRL\_IDX 0x01

CV2X\_E\_UNINIT 0x02

CV2X\_E\_PARAM\_POINTER 0x03

CV2X\_E\_INV\_PARAM 0x04

CV2X\_E\_INV\_MODE 0x05

This chapter lists and classifies all errors that can be detected within this software module. Each error is classified according to relevance (development / production)

**[SWS\_CV2x\_00126]**{DRAFT} **Definiton of development errors in module CV2x** d

*Type of error Related error code Error value*

There are no extended production errors. Extended production errors are handled as events of the Diagnostic Event Manager. The event IDs are defined in the following

15 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

and related error code. For development errors, a value is defined.

<span id="page-14-0"></span>**7.2 Error Classification**

<span id="page-14-1"></span>**7.2.1 Development Errors**

Invalid controller index **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Invalid parameter **Tags:** atp.Status=draft

Invalid mode

c*()*

CV2x module was not initialized

Invalid pointer in parameter list

<span id="page-14-2"></span>**7.2.2 Runtime Errors**

<span id="page-14-3"></span>**7.2.3 Transient Faults**

There are no runtime errors.

There are no runtime errors.

<span id="page-14-4"></span>**7.2.4 Production Errors**

There are no runtime errors.

<span id="page-14-5"></span>**7.2.5 Extended Production Errors**

Fail When access to the Cellular V2X controller fails,

production error with event status

error with event status

Pass When access to the Cellular V2X controller

the module shall report the extended production

DEM\_EVENT\_STATUS\_PREFAILED to DEM.

succeeds, the module shall report the extended

DEM\_EVENT\_STATUS\_PREPASSED to DEM.

tables, while the actual values are assigned externally by the configuration of the Diag-

16 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

nostic Event Manager, and are included in the module via Dem.h.

*Short Description:* Cellular V2X controller access failure

None

*Long Description:* Monitors the access the Cellular V2X controller

**[CP\_SWS\_CV2x\_00502]**{DRAFT} d

*Time Required:* None *Monitor Frequency:* None

*Detection Criteria:*

*Secondary Parameters:*

c*()*

*Error Name:* CV2X\_E\_ACCESS

<span id="page-16-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type*

Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

**[CP\_SWS\_CV2x\_01001] Definition of imported datatypes of module CV2x** d

ComStack\_Types.h BufReq\_ReturnType ComStackTypes.h TimeStampQualType (draft) ComStackTypes.h TimeStampType (draft)

ComStackTypes.h TimeTupleType (draft)

Rte\_Dem\_Type.h Dem\_EventStatusType Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_FrameType Eth\_GeneralTypes.h Eth\_ModeType

Eth\_GeneralTypes.h Eth\_RxStatusType

Std\_Types.h Std\_VersionInfoType

**[CP\_SWS\_CV2x\_01002]**{DRAFT} **Definition of datatype CV2x\_ConfigType** d

17 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

*Description* Implementation specific structure of the post build configuration

<span id="page-16-4"></span>**Tags:** atp.Status=draft

<span id="page-16-1"></span>**8.1 Imported types**

<span id="page-16-2"></span>**8.2 Type definitions**

<span id="page-16-3"></span>**8.2.1 CV2x\_ConfigType**

*Kind* Structure

*Available via* CV2x.h

*Name* CV2x\_ConfigType (draft)

ComStack\_Types

Eth

c*()*

c*()*

<span id="page-17-2"></span>0x00 Source Layer 2 ID of Ceulluar V2X packet

0x01 Destination Layer 2 ID of Cellular V2X packet

0x05 Unique id of a frame that has been received

0x02 ProSe per-packet priority

0x03 Channel busy rate

0x04 Max data rate

<span id="page-17-0"></span>**8.2.2 CV2x\_StateType**

*Name* CV2x\_StateType (draft)

*Available via* CV2x\_GeneralTypes.h

*Kind* Enumeration

c*()*

**ParamIdType** d

*Range*

c*()*

*Kind* Enumeration

**[CP\_SWS\_CV2x\_01003]**{DRAFT} **Definition of datatype CV2x\_StateType** d

CV2X\_STATE\_INIT 0x01 Driver is configured

**[CP\_SWS\_CV2x\_01004]**{DRAFT} **Definition of datatype CV2x\_BufCV2xPC5Rx**

18 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

*Range* CV2X\_STATE\_UNINIT 0x00 Driver is not yet configured

*Description* Wireless parameters for a packet that has been received.

**Tags:** atp.Status=draft

<span id="page-17-1"></span>**8.2.3 CV2x\_BufCV2xPC5RxParamIdType**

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

<span id="page-18-2"></span>0x00 Network layer protocol type.

0x03 ProSe per-packet priority

0x04 Packet Delay Budget

0x06 Soruce IP address

0x07 Unique id of a frame to be transmitted

<span id="page-18-3"></span>0x02 Source of Synchornizaiton

0x03 Status of Sychonization

0x05 Traffic Period

0x01 Source Layer 2 ID of Ceulluar V2X packet

0x02 Destination Layer 2 ID of Cellular V2X packet

<span id="page-18-0"></span>**8.2.4 CV2x\_BufCV2xPC5TxParamIdType**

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

<span id="page-18-1"></span>**8.2.5 CV2x\_GetChanTxParamIdType**

*Kind* Enumeration

*Name* CV2x\_GetChanTxParamIdType (draft)

CV2X\_GETCHTXPID\_ SYNC\_TYPE

CV2X\_GETCHTXPID\_ SYNC\_STATUS

LAYER2\_ID

**ParamIdType** d

*Range*

c*()*

**IdType** d

*Range*

*Kind* Enumeration

**[CP\_SWS\_CV2x\_01009]**{DRAFT} **Definition of datatype CV2x\_BufCV2xPC5Tx**

**[CP\_SWS\_CV2x\_01005]**{DRAFT} **Definition of datatype CV2x\_GetChanTxParam**

CV2X\_GETCHTXPID\_CBR 0x00 Channel Busy Ratio CV2X\_GETCHTXPID\_TP 0x01 Transmit Power

5

19 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

4

**[CP\_SWS\_CV2x\_01010]**{DRAFT} **Definition of API function CV2x\_Init** d

[const CV2x\\_ConfigType\\*](#page-16-4) CfgPtr

*Parameters (in)* CfgPtr Points to the implementation specific structure

**[CP\_SWS\_CV2x\_01011]**{DRAFT} dThe function CV2x\_Init shall store the access ad-

**[CP\_SWS\_CV2x\_01012]**{DRAFT} dThe function CV2x\_Init shall for initialize all configured Cellular V2X controllers in the current CV2xConfigSet, operations can include:

**[CP\_SWS\_CV2x\_01013]**{DRAFT} dThe function CV2x\_Init shall set the state of the

20 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

component to CV2X\_STATE\_INIT when all initialization operations complete.c*()*

dress to the configuration structure CV2xConfigSet for subsequent API calls.c*()*

• Configure all controller configuration parameters (e.g. frame length, ...)

• Configure all transmit / receive resources (e.g. buffer initialization)

*Description* Wireless Channel parameters acquire for receive side. **Tags:** atp.Status=draft

*Available via* CV2x\_GeneralTypes.h

<span id="page-19-0"></span>**8.3 Function definitions**

*Service Name* CV2x\_Init (draft) *Syntax* void CV2x\_Init (

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CV2x.h

• Disable all controller

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Description* Initialize the Cellular V2X driver

• Clear pending Cellular V2X interrupts

• Delete all pending transmit and receive requests

**Tags:** atp.Status=draft

<span id="page-19-1"></span>**8.3.1 CV2x\_Init**

c*()*

c*()*

c*()*

**[CP\_SWS\_CV2x\_01014]**{DRAFT} dThe function CV2x\_Init shall check the access to the Cellular V2X controller. If the check fails, the function CV2x\_Init shall raise the

**[CP\_SWS\_CV2x\_01016]**{DRAFT} **Definition of API function CV2x\_GetVersionInfo**

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

**[CP\_SWS\_CV2x\_01017]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetVersionInfo shall check the parameter VersionInfoPtr for being valid. If the check fails, the function CV2x\_GetVersionInfo shall raise the development error

**[CP\_SWS\_CV2x\_01018]**{DRAFT} **Definition of API function CV2x\_SetController**

*Parameters (in)* CtrlId Index of the controller within the context of the Cellular V2X Driver 5

21 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

Std\_VersionInfoType\* VersionInfoPtr

production error CV2X\_E\_ACCESSc*()*

*Service Name* CV2x\_GetVersionInfo (draft) *Syntax* void CV2x\_GetVersionInfo (

)

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

<span id="page-20-0"></span>**8.3.2 CV2x\_GetVersionInfo**

*Service ID [hex]* 0x02

*Return value* None

*Available via* CV2x.h

CV2X\_E\_PARAM\_POINTER.c*()*

<span id="page-20-1"></span>**8.3.3 CV2x\_SetControllerMode**

*Service ID [hex]* 0x03

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* CV2x\_SetControllerMode (draft)

)

*Syntax* Std\_ReturnType CV2x\_SetControllerMode ( uint8 CtrlId,

Eth\_ModeType CtrlMode

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

d

c*()*

**Mode** d

4

*Return value* Std\_ReturnType E\_OK: success E\_NOT\_OK: controller mode could not be changed

**[CP\_SWS\_CV2x\_01019]**{DRAFT} dThe function CV2x\_SetControllerMode shall put

• Upon mode ETH\_MODE\_DOWN the driver shall: Disable the Cellular V2X controller;Reset all transmit and receive buffers (i.e. ignore all pending transmission

• Upon mode ETH\_MODE\_ACTIVE, the driver shall: Enable all transmit and re-

**[CP\_SWS\_CV2x\_01020]**{DRAFT} dIf development error detection is enabled: the function CV2x\_SetControllerMode shall check that the service CV2x\_Init was previously called. If the check fails, the function CV2x\_SetControllerMode shall raise the development error CV2X\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.c

**[CP\_SWS\_CV2x\_01021]**{DRAFT} dIf development error detection is enabled: the function CV2x\_SetControllerMode shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_SetControllerMode shall raise the development error

**[CP\_SWS\_CV2x\_01022]**{DRAFT} dIf development error detection is enabled: the function CV2x\_SetControllerMode shall check that the service CV2x\_Init was previously called. If the check fails, the function CV2x\_SetControllerMode shall raise the development error CV2X\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.c

**[CP\_SWS\_CV2x\_01023]**{DRAFT} dThe function CV2x\_SetControllerMode requires

22 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

CV2X\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.c*()*

the controller in the specified mode given in the parameter 'CtrlMode':

*Parameters (inout)* None *Parameters (out)* None

*Available via* CV2x.h

and reception requests)

CV2x\_Init being called first.c*()*

c*()*

c*()*

*()*

*()*

*Description* Enables / disables the indexed controller.

**Tags:** atp.Status=draft

ceive buffers;Enable the Cellular V2X controller

CtrlMode ETH\_MODE\_DOWN: disable the controller ETH\_MODE\_ ACTIVE: enable the controller

**[CP\_SWS\_CV2x\_01024]**{DRAFT} **Definition of API function CV2x\_GetController**

*Parameters (in)* CtrlId Index of the controller within the context of the Cellular V2X Driver

*Return value* Std\_ReturnType E\_OK: success E\_NOT\_OK: controller mode could not be changed

**[CP\_SWS\_CV2x\_01025]**{DRAFT} dThe function CV2x\_GetControllerMode shall read

**[CP\_SWS\_CV2x\_01026]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetControllerMode shall check that the service Cv2x\_Init was previously called. If the check fails, the function CV2x\_GetControllerMode shall raise the development error CV2X\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.c

**[CP\_SWS\_CV2x\_01027]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetControllerMode shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_GetControllerMode shall raise the development error CV2X\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.c*()*

**[CP\_SWS\_CV2x\_01028]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetControllerMode shall check the parameter CtrlModePtr for being valid. If the check fails, the function CV2x\_GetControllerMode shall raise the development error CV2X\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

**[CP\_SWS\_CV2x\_01029]**{DRAFT} dThe function CV2x\_GetControllerMode requires

23 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

ACTIVE: enable the controller

*Parameters (out)* CtrlModePtr ETH\_MODE\_DOWN: disable the controller ETH\_MODE\_

<span id="page-22-0"></span>**8.3.4 CV2x\_GetControllerMode**

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* CV2x.h

the current controller mode.c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CV2x\_GetControllerMode (draft)

)

*Description* Obtains the state of the indexed controller.

**Tags:** atp.Status=draft

*Syntax* Std\_ReturnType CV2x\_GetControllerMode ( uint8 CtrlId,

Eth\_ModeType\* CtrlModePtr

**Mode** d

c*()*

*()*

E\_NOT\_OK.c*()*

CV2x\_Init being called first.c*()*

**[CP\_SWS\_CV2x\_01030]**{DRAFT} **Definition of API function CV2x\_ProvideTx**

*Parameters (in)* CtrlId ndex of the controller within the context of the Cellular V2X Driver

queues

requests

**[CP\_SWS\_CV2x\_01031]**{DRAFT} dThe function CV2x\_ProvideTxBuffer shall provide

**[CP\_SWS\_CV2x\_01100]**{DRAFT} dThe Cellular V2X Driver shall lock the buffer until it receives a subsequent call of CV2x\_Transmit service with the buffer index returned

**[CP\_SWS\_CV2x\_01032]**{DRAFT} dAll locked transmit buffers shall be released if the

**[CP\_SWS\_CV2x\_01033]**{DRAFT} dIf a buffer requested with Cv2x\_ProvideTxBuffer that is larger than the available buffer length, the buffer shall not be locked but return

**[CP\_SWS\_CV2x\_01034]**{DRAFT} dIf all available buffers are in use the component

**[CP\_SWS\_CV2x\_01035]**{DRAFT} dIf development error detection is enabled: the function CV2x\_ProvideTxBuffer shall check that the service CV2x\_Init was previously called. If the check fails, the function CV2x\_ProvideTxBuffer shall raise the develop-

24 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

ment error CV2X\_E\_UNINIT and return BUFREQ\_E\_NOT\_OK.c*()*

buffer too large

*Parameters (inout)* LenBytePtr In: desired length in bytes, out: granted length in bytes

BufPtr Pointer to the granted buffer *Return value* BufReq\_ReturnType BUFREQ\_OK: success BUFREQ\_E\_NOT\_OK: default error detected

Priority Priority value used for selection of different wireless transmit

BufIdPtr Index to the granted buffer resource. To be used for subsequent

BUFREQ\_E\_BUSY: all buffers in use BUFREQ\_E\_OVFL: requested

<span id="page-23-0"></span>**8.3.5 CV2x\_ProvideTxBuffer**

*Service ID [hex]* 0x05

*Available via* CV2x.h

a transmit buffer resource.c*()*

in the BufIdxPtr parameter.c*()*

shall return BUFREQ\_E\_BUSY.c*()*

*Parameters (out)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CV2x\_ProvideTxBuffer (draft)

)

*Syntax* BufReq\_ReturnType CV2x\_ProvideTxBuffer ( uint8 CtrlId, uint8 Priority,

> uint8\*\* BufPtr, uint16\* LenBytePtr

*Description* Provides access to a transmit buffer of the specified controller

**Tags:** atp.Status=draft

controller is disabled via CV2x\_SetControllerMode.c*()*

the available length and BUFREQ\_E\_OVFL.c*()*

Eth\_BufIdxType\* BufIdPtr,

**Buffer** d

**[CP\_SWS\_CV2x\_01036]**{DRAFT} dIf development error detection is enabled: the function CV2x\_ProvideTxBuffer shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_ProvideTxBuffer shall raise the development error

**[CP\_SWS\_CV2x\_01037]**{DRAFT} dIf development error detection is enabled: the function CV2x\_ProvideTxBuffer shall check the parameter BufIdxPtr for being valid. If the check fails, the function CV2x\_ProvideTxBuffer shall raise the development error

**[CP\_SWS\_CV2x\_01038]**{DRAFT} dIf development error detection is enabled: the function CV2x\_ProvideTxBuffer shall check the parameter BufPtr for being valid. If the check fails, the function CV2x\_ProvideTxBuffer shall raise the development error

**[CP\_SWS\_CV2x\_01039]**{DRAFT} dIf development error detection is enabled: the function CV2x\_ProvideTxBuffer shall check the parameter LenBytePtr for being valid. If the check fails, the function CV2x\_ProvideTxBuffer shall raise the development error

**[CP\_SWS\_CV2x\_01040]**{DRAFT} dThe function CV2x\_ProvideTxBuffer requires re-

**[CP\_SWS\_CV2x\_01041]**{DRAFT} **Definition of API function CV2x\_Transmit** d

BufId Index of the buffer resource TxConfirmation Activates transmission confirmation

*Return value* Std\_ReturnType E\_OK: success E\_NOT\_OK: transmission failed

LenByte Data length in byte (Adaptation Frame length)

25 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

CtrlId Index of the controller within the context of the Cellular V2X Driver

CV2X\_E\_INV\_CTRL\_IDX and return BUFREQ\_E\_NOT\_OK.c*()*

CV2X\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK.c*()*

CV2X\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK.c*()*

CV2X\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK.c*()*

quires CV2x\_Init being called first..c*()*

*Service Name* CV2x\_Transmit (draft)

*Syntax* Std\_ReturnType CV2x\_Transmit (

)

uint8 CtrlId,

uint16 LenByte

*Description* Triggers transmission of a previously filled transmit buffer **Tags:** atp.Status=draft

Eth\_BufIdxType BufId, boolean TxConfirmation,

<span id="page-24-0"></span>**8.3.6 CV2x\_Transmit**

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* CV2x.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**[CP\_SWS\_CV2x\_01042]**{DRAFT} dThe function CV2x\_Transmit shall trigger the transmission of a previously filled transmit buffer. After transmission, the driver needs to release the allocated buffer. It is up to the implementation when the actual buffer release shall occur, e.g. within the context of the CV2x\_TxConfirmation, the

**[CP\_SWS\_CV2x\_01043]**{DRAFT} dAll pending transmit buffers shall be released if the

**[CP\_SWS\_CV2x\_01044]**{DRAFT} dIf development error detection is enabled: the function CV2x\_Transmit shall check that the service CV2x\_Init was previously called. If the check fails, the function CV2x\_Transmit shall raise the development error

**[CP\_SWS\_CV2x\_01045]**{DRAFT} dIf development error detection is enabled: the function CV2x\_Transmit shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_Transmit shall raise the development error

**[CP\_SWS\_CV2x\_01046]**{DRAFT} dIf development error detection is enabled: the function CV2x\_Transmit shall check the parameter BufIdx for being valid. If the check fails, the function CV2x\_Transmit shall raise the development error

**[CP\_SWS\_CV2x\_01047]**{DRAFT} dIf development error detection is enabled: the function CV2x\_Transmit shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the function CV2x\_Transmit shall raise the development error CV2X\_E\_INV\_MODE otherwise (if DET is disabled) return

**[CP\_SWS\_CV2x\_01048]**{DRAFT} dThe function CV2x\_Transmit requires requires

**[CP\_SWS\_CV2x\_01049]**{DRAFT} **Definition of API function CV2x\_TxConfirmation**

*Parameters (in)* CtrlId Index of the controller within the context of the Cellular V2X Driver

5

26 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

CV2X\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.c*()*

CV2X\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.c*()*

CV2x\_MainFunction, or during the next CV2x\_ProvideTxBuffer.c*()*

CV2X\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.c*()*

controller is disabled via CV2x\_SetControllerMode.c*()*

E\_NOT\_OK.c*()*

d

CV2x\_ProvideTxBuffer being called first.c*()*

*Service Name* CV2x\_TxConfirmation (draft) *Syntax* void CV2x\_TxConfirmation (

)

uint8 CtrlId

<span id="page-25-0"></span>**8.3.7 CV2x\_TxConfirmation**

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

**[CP\_SWS\_CV2x\_01050]**{DRAFT} dThe function CV2x\_TxConfirmation shall check all filled transmit buffers for successful transmission. The function CV2x\_TxConfirmation issues transmit confirmation for each transmitted frame using the callback function EthIf\_TxConfirmation if requested by the previous call of CV2x\_Transmit service.c*()*

**[CP\_SWS\_CV2x\_01051]**{DRAFT} dIf transmission confirmation was enabled by a previous call to CV2x\_Transmit function, the function CV2x\_TxConfirmation shall release

**[CP\_SWS\_CV2x\_01052]**{DRAFT} dIf development error detection is enabled: the function CV2x\_TxConfirmation shall check that the service CV2x\_Init was previously called. If the check fails, the function CV2x\_TxConfirmation shall raise the development

**[CP\_SWS\_CV2x\_01053]**{DRAFT} dIf development error detection is enabled: the function CV2x\_TxConfirmation shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_TxConfirmation shall raise the development error

**[CP\_SWS\_CV2x\_01054]**{DRAFT} dIf development error detection is enabled: the function CV2x\_TxConfirmation shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the function CV2x\_TxConfirmation shall

**[CP\_SWS\_CV2x\_01055]**{DRAFT} dThe function CV2x\_TxConfirmation requires re-

**[CP\_SWS\_CV2x\_01056]**{DRAFT} **Definition of API function CV2x\_Receive** d

5

27 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

Eth\_RxStatusType\* RxStatusPtr

*Parameters (out)* None *Return value* None

*Available via* CV2x.h

the buffer resource.c*()*

error CV2X\_E\_UNINIT.c*()*

CV2X\_E\_INV\_CTRL\_IDX.c*()*

quires CV2x\_Init being called first.c*()*

*Service Name* CV2x\_Receive (draft) *Syntax* void CV2x\_Receive (

)

<span id="page-26-0"></span>**8.3.8 CV2x\_Receive**

*Service ID [hex]* 0x08

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

raise the development error CV2X\_E\_INV\_MODE.c*()*

uint8 CtrlId,

c*()*

*Description* Triggers transmission confirmation

**Tags:** atp.Status=draft

more frames are available or frames got lost.

4 *Parameters (in)* CtrlId Index of the controller within the context of the Cellular V2X Driver

*Parameters (out)* RxStatusPtr Indicates whether a frame has been received and if so, whether

**[CP\_SWS\_CV2x\_01057]**{DRAFT} dThe function CV2x\_Receive shall read the next

**[CP\_SWS\_CV2x\_01101]**{DRAFT} dThe function CV2x\_Receive passes the received frame to the Ethernet interface using the callback function EthIf\_RxIndication and indi-

**[CP\_SWS\_CV2x\_01058]**{DRAFT} dIf development error detection is enabled: the function CV2x\_Receive shall check that the service CV2x\_Init was previously called. If the check fails, the function CV2x\_Receive shall raise the development error

**[CP\_SWS\_CV2x\_01059]**{DRAFT} dIf development error detection is enabled: the function CV2x\_Receive shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_Receive shall raise the development error

**[CP\_SWS\_CV2x\_01060]**{DRAFT} dIf development error detection is enabled: the function CV2x\_Receive shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the function CV2x\_Receive shall raise the

**[CP\_SWS\_CV2x\_01061]**{DRAFT} dThe received broadcast frames shall be indicated

**[CP\_SWS\_CV2x\_01062]**{DRAFT} dThe function CV2x\_Receive requires CV2x\_Init

28 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

to the Ethernet Interface by the callback function EthIf\_RxIndication.c*()*

*Parameters (inout)* None

*Return value* None

*Available via* CV2x.h

CV2X\_E\_UNINIT.c*()*

being called first.c*()*

CV2X\_E\_INV\_CTRL\_IDX.c*()*

development error CV2X\_E\_INV\_MODE.c*()*

frame from the receive buffers.c*()*

c*()*

*Description* Triggers frame reception

**Tags:** atp.Status=draft

cates if there are more frames in the receive buffers.c*()*

<span id="page-28-0"></span>**8.3.9 CV2x\_GetBufCV2xPC5RxParams**

)

*Service Name* CV2x\_GetBufCV2xPC5RxParams (draft)

*Syntax* Std\_ReturnType CV2x\_GetBufCV2xPC5RxParams ( uint8 CtrlId,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the parameters requested

**Tags:** atp.Status=draft

development error CV2X\_E\_UNINIT.c*[\(SRS\\_BSW\\_00487\)](#page-10-2)*

the development error CV2X\_E\_PARAM\_POINTER.c*()*

the development error CV2X\_E\_PARAM\_POINTER.c*()*

**PC5RxParams** d

*Parameters (in)*

c*()*

E\_NOT\_OK.c*()*

*Service ID [hex]* 0x09

*Parameters (inout)* None

*Available via* CV2x.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**[CP\_SWS\_CV2x\_01063]**{DRAFT} **Definition of API function CV2x\_GetBufCV2x**

[const CV2x\\_BufCV2xPC5RxParamIdType\\*](#page-17-2) RxParamIds,

RxParamIds IDs of the Parameter that are requested

NumParams Number of Parameters are requested

<span id="page-28-1"></span>**[CP\_SWS\_CV2x\_01064]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetBufCV2xPC5RxParams shall check that CV2x\_Init was previously called. If the check fails, the function CV2x\_GetBufCV2xPC5RxParams shall raise the

**[CP\_SWS\_CV2x\_01065]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetBufCV2xPC5RxParams shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_GetBufCV2xPC5RxParams shall raise the development error CV2X\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return

**[CP\_SWS\_CV2x\_01066]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetBufCV2xPC5RxParams shall check the parameter RxParamIds for being valid. If the check fails, the function CV2x\_GetBufCV2xPC5RxParams shall raise

**[CP\_SWS\_CV2x\_01067]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetBufCV2xPC5RxParams shall check the parameter ParamValues for being valid. If the check fails, the function CV2x\_GetBufCV2xPC5RxParams shall raise

29 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

*Return value* Std\_ReturnType E\_OK: Success E\_NOT\_OK: failed reading parameters *Description* Read out values related to a received packet. For example, this could be CBR to one single packet.This API is valid only within the context of CV2x\_Receive

CtrlId Index of the controller within the context of the Cellular V2X Driver

<span id="page-29-0"></span>**8.3.10 CV2x\_GetBufCV2xPC5TxParams**

)

*Service Name* CV2x\_GetBufCV2xPC5TxParams (draft)

*Syntax* Std\_ReturnType CV2x\_GetBufCV2xPC5TxParams ( uint8 CtrlId,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the parameters requested

raise the development error CV2X\_E\_UNINIT.c*[\(SRS\\_BSW\\_00487\)](#page-10-2)*

TxConfirmation **Tags:** atp.Status=draft

the development error CV2X\_E\_PARAM\_POINTER.c*()*

the development error CV2X\_E\_PARAM\_POINTER.c*()*

**PC5TxParams** d

*Parameters (in)*

c*()*

E\_NOT\_OK.c*()*

*Service ID [hex]* 0x0A *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* CV2x.h

**[CP\_SWS\_CV2x\_01069]**{DRAFT} **Definition of API function CV2x\_GetBufCV2x**

[const CV2x\\_BufCV2xPC5TxParamIdType\\*](#page-18-2) TxParamIds,

TxParamIds IDs of the Parameter that are requested

NumParams Number of Parameters are requested

<span id="page-29-1"></span>**[CP\_SWS\_CV2x\_01070]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetBufCV2xPC5TxParams shall check that the service CV2x\_Init was previously called. If the check fails, the function CV2x\_GetBufCV2xPC5TxParams shall

**[CP\_SWS\_CV2x\_01071]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetBufCV2xPC5TxParams shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_GetBufCV2xPC5TxParams shall raise the development error CV2X\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return

**[CP\_SWS\_CV2x\_01072]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetBufCV2xPC5TxParams shall check the parameter TxParamIds for being valid. If the check fails, the function CV2x\_GetBufCV2xPC5TxParams shall raise

**[CP\_SWS\_CV2x\_01073]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetBufCV2xPC5TxParams shall check the parameter ParamValues for being valid. If the check fails, the function CV2x\_GetBufCV2xPC5TxParams shall raise

30 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

*Return value* Std\_ReturnType E\_OK: Success E\_NOT\_OK: failed reading parameters *Description* Read out values related to the receive direction for a transmitted packet. For example, this

CtrlId Index of the controller within the context of the Cellular V2X Driver

could be transaction ID to one single packet. This API is valid only within the context of CV2x\_

<span id="page-30-0"></span>**8.3.11 CV2x\_SetBufCV2xPC5TxParams**

)

*Service Name* CV2x\_SetBufCV2xPC5TxParams (draft)

*Syntax* Std\_ReturnType CV2x\_SetBufCV2xPC5TxParams ( uint8 CtrlId,

Eth\_BufIdxType BufId,

uint32\* ParamValues, uint8 NumParams

**PC5TxParams** d

*Parameters (in)*

c*()*

E\_NOT\_OK.c*()*

E\_NOT\_OK.c*()*

*Service ID [hex]* 0x0B *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* CV2x.h

**[CP\_SWS\_CV2x\_01074]**{DRAFT} **Definition of API function CV2x\_SetBufCV2x**

[const CV2x\\_BufCV2xPC5TxParamIdType\\*](#page-18-2) TxParamIds,

TxParamIds IDs of the Parameter that are requested

NumParams Number of Parameters are requested

*Description* Set values related to the transmit direction for a specific buffer (packet to be sent). For example,

**[CP\_SWS\_CV2x\_01075]**{DRAFT} dIf development error detection is enabled: the function CV2x\_SetBufCV2xPC5TxParams shall check that the service CV2x\_Init was previously called. If the check fails, the function CV2x\_SetBufCV2xPC5TxParams shall

**[CP\_SWS\_CV2x\_01076]**{DRAFT} dIf development error detection is enabled: the function CV2x\_SetBufCV2xPC5TxParams shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_SetBufCV2xPC5TxParams shall raise the development error CV2X\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return

**[CP\_SWS\_CV2x\_01077]**{DRAFT} dIf development error detection is enabled: the function CV2x\_SetBufCV2xPC5TxParams shall check the parameter BufId for being valid. If the check fails, the function CV2x\_SetBufCV2xPC5TxParams shall raise the development error CV2X\_E\_INV\_PARAM otherwise (if DET is disabled) return

**[CP\_SWS\_CV2x\_01078]**{DRAFT} dIf development error detection is enabled: the function CV2x\_SetBufCV2xPC5TxParams shall check the parameter TxParamIds for being valid. If the check fails, the function CV2x\_SetBufCV2xPC5TxParams shall raise

31 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

BufId Index of the buffer resource

*Return value* Std\_ReturnType E\_OK: Success E\_NOT\_OK: failed reading parameters

this can be PPPP belonging to one single packet.

**Tags:** atp.Status=draft

raise the development error CV2X\_E\_UNINITc*()*

the development error CV2X\_E\_PARAM\_POINTER.c*()*

CtrlId Index of the controller within the context of the Cellular V2X Driver

ParamValues Values of the Parameters that are provided to the transmit radio

**[CP\_SWS\_CV2x\_01079]**{DRAFT} dIf development error detection is enabled: the function CV2x\_SetBufCV2xPC5TxParams shall check the parameter ParamValues for being valid. If the check fails, the function CV2x\_SetBufCV2xPC5TxParams shall raise

**[CP\_SWS\_CV2x\_01080]**{DRAFT} **Definition of API function CV2x\_GetChanCV2x**

[const CV2x\\_GetChanTxParamIdType\\*](#page-18-3) ParamIds,

ChannelId Index of Transceiver's Radio Channel ParamIds IDs of the Parameters to read

**[CP\_SWS\_CV2x\_01081]**{DRAFT} dThe function CV2x\_GetChanCV2xPC5TxParams shall use the type mapping form SWS\_CV2x\_00027 for the ParamIds and ParamVal-

**[CP\_SWS\_CV2x\_01082]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetChanCV2xPC5TxParams shall check that the service CV2x\_Init was previously called. If the check fails, the function CV2x\_GetChanCV2xPC5TxParams shall raise the development error

**[CP\_SWS\_CV2x\_01083]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetChanCV2xPC5TxParams shall check the parameter CtrlId for being valid. If the check fails, the function CV2x\_GetChanCV2xPC5TxParams shall raise

32 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

NumParams Number of parameters to read

*Return value* Std\_ReturnType E\_OK: Success E\_NOT\_OK: failed reading parameters *Description* Read values related to the receive direction of the channel. For example, this could be a

CtrlId Index of the controller within the context of the Cellular V2X Driver (Transceiver Id)

the development error CV2X\_E\_PARAM\_POINTER.c*()*

<span id="page-31-0"></span>**8.3.12 CV2x\_GetChanCV2xPC5TxParams**

*Service Name* CV2x\_GetChanCV2xPC5TxParams (draft)

)

*Syntax* Std\_ReturnType CV2x\_GetChanCV2xPC5TxParams ( uint8 CtrlId, uint8 ChannelId,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Value of the requested Parameters

Channel Busy Ratio (CBR) **Tags:** atp.Status=draft

**PC5TxParams** d

*Parameters (in)*

c*()*

*Service ID [hex]* 0x0C *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* CV2x.h

ues parmeters.c*()*

CV2X\_E\_UNINIT .c*()*

the development error CV2X\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return

**[CP\_SWS\_CV2x\_01084]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetChanCV2xPC5TxParams shall check the parameter ChannelId for being valid. If the check fails, the function CV2x\_GetChanCV2xPC5TxParams shall

**[CP\_SWS\_CV2x\_01085]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetChanCV2xPC5TxParams shall check the parameter ParamIds for being valid. If the check fails, the function CV2x\_GetChanCV2xPC5TxParams shall

**[CP\_SWS\_CV2x\_01086]**{DRAFT} dIf development error detection is enabled: the function CV2x\_GetChanCV2xPC5TxParams shall check the parameter ParamsValues for being valid. If the check fails, the function CV2x\_GetChanCV2xPC5TxParams shall

**[CP\_SWS\_CV2x\_02001]**{DRAFT} **Definition of scheduled function CV2x\_Main**

*Description* Support for indirect transmissions (extended frame timing constraints). Used for polling state

**[CP\_SWS\_CV2x\_02002]**{DRAFT} dThe function CV2x\_MainFunction is used for polling state changes. EthIf\_CtrlModeIndication shall be called when the controller

**[CP\_SWS\_CV2x\_02003]**{DRAFT} dThe function CV2x\_MainFunction is used for hard-

33 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

ware / software implementation specific execution of cyclic tasks.c*()*

changes. Calls EthIf\_CtrlModeIndication when the controller mode changed.

raise the development error CV2X\_E\_PARAM\_POINTER.c*()*

raise the development error CV2X\_E\_PARAM\_POINTER.c*()*

raise the development error CV2X\_E\_PARAM\_POINTER.c*()*

The Cellular V2X Driver does not provide any callback functions.

<span id="page-32-0"></span>**8.4 Callback notifications**

<span id="page-32-1"></span>**8.5 Scheduled functions**

*Service Name* CV2x\_MainFunction (draft) *Syntax* void CV2x\_MainFunction ( void )

**Tags:** atp.Status=draft

<span id="page-32-2"></span>**8.5.1 CV2x\_MainFunction**

*Service ID [hex]* 0x10

mode changed.c*()*

*Available via* SchM\_CV2x.h

**Function** d

c*()*

E\_NOT\_OK.c*()*

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

out. Triggered by previous <EthDrv>\_SetController Mode call. Can directly be called within the trigger

received by the indexed controller

This chapter defines all external interfaces, which are required to fulfill the core func-

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

EthIf\_CtrlModeIndication EthIf.h Called asynchronously when mode has been read

EthIf\_RxIndication EthIf.h Receive indication of an Ethernet frame which was

**[CP\_SWS\_CV2x\_02005]**{DRAFT} dThe Cellular V2X Driver shall ignore the input Parameter FrameType and PhysAddr in the function EthIf\_RxIndication, as FrameType is not used in Cellular V2X communication and PhysAddr is obtained by the function

This chapter defines all external interfaces, which are required to fulfill an optional

34 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

**[CP\_SWS\_CV2x\_02009] Definition of optional interfaces in module CV2x** d

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

The Cellular V2X Driver does not use configurable interfaces.

EthIf\_TxConfirmation EthIf.h Confirms frame transmission by the indexed

functions.

controller

**[CP\_SWS\_CV2x\_02004] Definition of mandatory interfaces in module CV2x** d

*API Function Header File Description*

<span id="page-33-0"></span>**8.6 Expected interfaces**

<span id="page-33-1"></span>**8.6.1 Mandatory interfaces**

EthIf\_GetBufCV2xPC5RxParams.c*()*

<span id="page-33-2"></span>**8.6.2 Optional interfaces**

functionality of the module.

<span id="page-33-3"></span>**8.6.3 Configurable interfaces**

tionality of the module.

c*()*

c*()*

The Cellular V2X Driver will interact with Ethernet Interface in the same way as the

35 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-34-0"></span>**9 Sequence diagrams**

Ethernet Driver, see sequence diagrams in [\[6\]](#page-7-8).

<span id="page-35-0"></span>**10 Configuration specification**

module.

*()*

<span id="page-35-2"></span>**10.1.1 Variant**

<span id="page-35-3"></span>**10.1.2 CV2x**

**Included Containers**

Chapter [10.1](#page-35-1) specifies the structure (containers) and the parameters of the CV2x

**[CP\_SWS\_CV2x\_03001]**{DRAFT} dThe Cellular V2X Driver module shall reject configurations with partition mappings, which are not supported by the implementation.c

**[CP\_SWS\_CV2x\_03002]**{DRAFT} dThe Cellular V2X Driver module shall support pre-

Chapter 10.2 specifies additionally published information of the CV2x module.

<span id="page-35-1"></span>**10.1 Containers and configuration parameters**

compile time, link time and post-build time configuration.c*()*

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the CV2x module (Cellular V2X Driver).

[CV2xGeneral](#page-36-1) 1 General Configuration of Cellular V2X Driver

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[CV2xConfigSet](#page-38-2) 1 This container contains the configuration parameters and sub

36 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-35-4"></span>containers of the AUTOSAR CV2x module.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**SWS Item [ECUC\_CV2x\_00001]**

**Module Name** CV2x

**Post-Build Variant Support** true

The following chapters summarize all configuration parameters.

<span id="page-36-0"></span>**10.1.3 CV2xGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CV2xIndex **Parent Container** [CV2xGeneral](#page-36-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CV2xGeneral](#page-36-1)

**Multiplicity** 1

**SWS Item [ECUC\_CV2x\_00006] Parameter Name** CV2xMainFunctionPeriod

**Type** EcucFloatParamDef

**SWS Item [ECUC\_CV2x\_00002]**

**SWS Item [ECUC\_CV2x\_00004] Parameter Name** CV2xDevErrorDetect **Parent Container** [CV2xGeneral](#page-36-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CV2x\_00005]**

**Type** EcucIntegerParamDef

**Description** General Configuration of Cellular V2X Driver

<span id="page-36-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

have the Id 0.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF. - true:

**Link time** –

**Post-build time** –

**Description** Specifies the InstanceId of this module instance. If only one instance ispresent, it shall

**Pre-compile time** X All Variants

driver does not require this information but the BSW scheduler.

**Link time** –

**Post-build time** –

**Description** Specifies the period of main function CV2x\_MainFunction in seconds. Cellular V2X

5

37 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

**Pre-compile time** X All Variants

detection and notification is enabled. - false: detection and notification is disabled.

**Container Name** CV2xGeneral **Parent Container** [CV2x](#page-35-4)

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

instance in each of the partitions.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[CP\_SWS\_CV2x\_CONSTR\_00241]**{DRAFT} dThe module will operate as an independent instance in each of the partitions, means the called API will only target the partition

38 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

**Tags:** atp.Status=draft

**Description** Maps the Cellular V2X driver to zero or multiple ECUC partitions to make the modules

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

API available in this partition. The Cellular V2X driver will operate as an independent

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

it is called in.c*()*

**SWS Item [ECUC\_CV2x\_00007] Parameter Name** CV2xVersionInfoApi **Parent Container** [CV2xGeneral](#page-36-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CV2x\_00008] Parameter Name** CV2xEcucPartitionRef **Parent Container** [CV2xGeneral](#page-36-1)

**Type** Reference to EcucPartition

**Description** Enables / Disables version info API.

**Tags:** atp.Status=draft

**Value Configuration Class**

**[CP\_SWS\_CV2x\_CONSTR\_00242]**{DRAFT} dIf CV2xEcucPartitionRef references one or more ECUC partitions, CV2xCtrlEcucPartitionRef shall have a multiplicity of

**Description** This container contains the configuration parameters and sub containers of the

**Tags:** atp.Status=draft

<span id="page-38-2"></span>AUTOSAR CV2x module. **Tags:** atp.Status=draft

[CV2xCtrlConfig](#page-38-3) 1 Configuration of individual controller

<span id="page-38-3"></span>**Tags:** atp.Status=draft

**Description** Specifies the instance ID of the configured controller. **Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

39 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

**Pre-compile time** X All Variants

one and reference one of these ECUC partitions as well.c*()*

**Container Name Multiplicity Scope / Dependency**

<span id="page-38-0"></span>**10.1.4 CV2xConfigSet**

**Configuration Parameters**

<span id="page-38-1"></span>**10.1.5 CV2xCtrlConfig**

**Configuration Parameters**

**Included Containers**

**Parent Container** [CV2x](#page-35-4)

**SWS Item [ECUC\_CV2x\_00003] Container Name** CV2xConfigSet

**SWS Item [ECUC\_CV2x\_00009] Container Name** CV2xCtrlConfig **Parent Container** [CV2xConfigSet](#page-38-2)

**SWS Item [ECUC\_CV2x\_00010]**

**Parameter Name** CV2xCtrlId **Parent Container** [CV2xCtrlConfig](#page-38-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Description** Configuration of individual controller

**SWS Item [ECUC\_CV2x\_00011] Parameter Name** CV2xCtrlRxBufLenByte **Parent Container** [CV2xCtrlConfig](#page-38-3)

**Type** EcucIntegerParamDef

**Range** 0 .. 131071

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CV2x\_00013] Parameter Name** CV2xCtrlRxBufTotal **Parent Container** [CV2xCtrlConfig](#page-38-3)

**Type** EcucIntegerParamDef

**Description** Configures the number of receive buffers.

**Tags:** atp.Status=draft

**Description** Limits the maximum transmit buffer length (frame length) in bytes. **Tags:** atp.Status=draft

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_CV2x\_00012] Parameter Name** CV2xCtrlTxBufLenByte **Parent Container** [CV2xCtrlConfig](#page-38-3)

**Type** EcucIntegerParamDef

**Range** 0 .. 131071

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Limits the maximum receive buffer length (frame length) in bytes. **Tags:** atp.Status=draft

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

40 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

**SWS Item [ECUC\_CV2x\_00014] Parameter Name** CV2xCtrlTxBufTotal **Parent Container** [CV2xCtrlConfig](#page-38-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CV2xCtrlConfig](#page-38-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_CV2x\_00015] Parameter Name** CV2xCtrlEcucPartitionRef

**Type** Reference to EcucPartition

to.

**Container Name Multiplicity Scope / Dependency**

**Tags:** atp.Status=draft

**Description** Configures the number of transmit buffers.

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

referenced is a subset of the ECUC partitions where the Cellular V2X driver is mapped

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

**Description** Maps the Cellular V2X controller to zero or one ECUC partitions. The ECUC partition

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[CV2xDemEventParameterRefs](#page-41-1) 0..1 Container for the references to DemEventParameter elements

41 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

<span id="page-41-0"></span>**10.1.6 CV2xDemEventParameterRefs**

**SWS Item [ECUC\_CV2x\_00016]**

**SWS Item [ECUC\_CV2x\_00017] Parameter Name** CV2X\_E\_ACCESS

**Parent Container** [CV2xDemEventParameterRefs](#page-41-1)

**Parent Container** [CV2xCtrlConfig](#page-38-3)

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** CV2xDemEventParameterRefs

**Description** Container for the references to DemEventParameter elements which shall be invoked

**Description** Reference to the DemEventParameter which shall be issued when the error "Controller

42 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

vendor-specific error references.

**Tags:** atp.Status=draft

access failed" has occured. **Tags:** atp.Status=draft

**Type** Symbolic name reference to DemEventParameter

<span id="page-41-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-42-0"></span>**A Not applicable requirements**

43 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver

None

<span id="page-43-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

none

none

none

none

none

**AUTOSAR Release R23-11**

<span id="page-43-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-43-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-43-4"></span>**B.1.3 Deleted Specification Items in R23-11**

<span id="page-43-5"></span>**B.1.4 Added Constraints in R23-11**

<span id="page-43-6"></span>**B.1.5 Changed Constraints in R23-11**

<span id="page-43-7"></span>**B.1.6 Deleted Constraints in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-43-1"></span>**B.1 Traceable item history of this document according to**

44 of 44 Document ID 1030: AUTOSAR\_CP\_SWS\_CellularV2XDriver