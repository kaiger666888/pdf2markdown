Layer Protocol Specification

• No content changes

(editorial)

• Initial release

• Re-Format FO\_PRS\_V2xRAL\_00007

• List non-applicable requirements from

SRS V2x Communication

<span id="page-0-0"></span>**Document Title** Vehicle-2-X Remote Access

**Document Change History**

1 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1033

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

Specification

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Specification

[1 Introduction and overview](#page-4-0) 5

[2 Use Cases](#page-6-0) 7

[3 Related documentation](#page-8-0) 9

[4 Protocol Requirements](#page-9-0) 10

[5 Definition of terms and acronyms](#page-10-0) 11

[6 Protocol specification](#page-12-0) 13

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Requirements Traceability](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Acronyms and abbreviations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.2 Definition of terms](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[6.1 Message format](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.1.1 Control Header](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.1.1.1 Common part](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [6.1.1.2 Radio Transmission Part for ITS-G5](#page-14-0) . . . . . . . . . . 15 [6.1.1.3 Radio Transmission Part for LTE-PC5](#page-16-0) . . . . . . . . . 17

[6.2 Message types](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [6.3 Services / Commands](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [6.4 Sequences \(lower layer\)](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [6.5 Error messages](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [6.6 Backward compatibility](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[7 Configuration parameters](#page-19-0) 20

[8 Protocol usage and guidelines](#page-20-0) 21

[A History of Specification Items](#page-21-0) 22

3 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

[2.1 Communication setup](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Use case definition](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.3 UC\\_0001 "Radio network based on ITS-G5"](#page-7-1) . . . . . . . . . . . . . . . . 8 [2.4 UC\\_0002 "Radio network based on LTE-PC5"](#page-7-2) . . . . . . . . . . . . . . . 8

[1.1 Protocol purpose and objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Applicability of the protocol](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Constraints and assumptions](#page-4-3) . . . . . . . . . . . . . . . . . . . 5 [1.2.2 Limitations](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Dependencies](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.1 Dependencies to other protocol layers](#page-5-2) . . . . . . . . . . . . . . 6 [1.3.2 Dependencies to other standards and norms](#page-5-3) . . . . . . . . . . 6 [1.3.3 Dependencies to the Application Layer](#page-5-4) . . . . . . . . . . . . . 6

**Contents**

Specification

[A.1 Specification Item History of this document compared to AUTOSAR](#page-21-1)

[A.2 Specification Item History of this document compared to AUTOSAR](#page-21-5)

[B Not Applicable Requirements](#page-23-0) 24

4 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

[R23-11.](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [A.1.1 Added Specification Items in R24-11](#page-21-2) . . . . . . . . . . . . . . . 22 [A.1.2 Changed Specification Items in R24-11](#page-21-3) . . . . . . . . . . . . . 22 [A.1.3 Deleted Specification Items in R24-11](#page-21-4) . . . . . . . . . . . . . . 22

[R22-11.](#page-21-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [A.2.1 Added Specification Items in R23-11](#page-21-6) . . . . . . . . . . . . . . . 22 [A.2.2 Changed Specification Items in R23-11](#page-21-7) . . . . . . . . . . . . . 22 [A.2.3 Deleted Specification Items in R23-11](#page-22-0) . . . . . . . . . . . . . . 23

Specification

<span id="page-4-0"></span>**1 Introduction and overview**

<span id="page-4-1"></span>**1.1 Protocol purpose and objectives**

[stack](#page-11-2) and the Remote Access Layer.

in the context of [V2X](#page-10-5).

<span id="page-4-2"></span>**1.2 Applicability of the protocol**

<span id="page-4-3"></span>**1.2.1 Constraints and assumptions**

This protocol specification enables to exchange of format, message sequences and

The protocol allows to exchange information between a node that runs the [V2x stack](#page-11-2) with a node that runs the Remote Access Layer via a communication bus. This allows to separate the Access Layer for radio transmission from the [V2x stack](#page-11-2). As a result, lightweight devices with standardized interfaces for a smart antenna can be built that communicate with a more powerful node that runs the region-specific [V2x stack](#page-11-2).

The Access Layer is used to perform the radio transmission and reception according to the specification of the wireless communication network. The protocol specification supports the radio transmission technologies, [LTE-PC5](#page-10-3) (specified in [\[1\]](#page-8-3)) and [ITS-](#page-10-4) [-G5](#page-10-4) ([\[2\]](#page-8-4)). It defines the format of the messages that are exchanged between the [V2x](#page-11-2)

The [V2xRAL](#page-10-2) protocol is explicitly designed to exchange the playoad and control data between the [V2x stack](#page-11-2) and the Remote Access Layer within the car domain. The payload corresponds to the actual data sent or received over the radio network whereas the control data contains information collected during the reception or required for the transmission of messages. This protocol specification is applicable in the car domain

The protocol specification references system requirements from [\[3\]](#page-8-5). This is a temporary solution. Further, the system requirements will be tranferred to AUTOSAR Foundation level. This will be done in the next step to introduce V2x to the Adaptive Platform.

Within this protocol specification, it is assumed that the data communication between the [V2x stack](#page-11-2) and the V2x Access Layer will happen over Ethernet, but any other communication technology can be used. The [V2xRAL](#page-10-2) does not specify further details for communication over Ethernet such as VLAN, TCP or UDP, Ports, EtherType or other media dependent details. Security considerations for the communication channel are also not in the scope. It is assumed that any security protocol such as MACsec, IPsec

5 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

or TLS could be used, since the [V2xRAL](#page-10-2) is located on top of these layers.

semantics of the AUTOSAR Protocol **[V2XRemoteAccessLayer](#page-11-1) ([V2xRAL](#page-10-2))**.

Specification

The protocol does not prevent a duplication of [V2x message](#page-11-3)s. Thus, if the [V2XRemoteAccessLayer](#page-11-1) receives for any reason a [V2x message](#page-11-3) twice from the radio network, it will also forward this frame twice on the network. Therefore, a sequence counter or transaction ID or any other means to identify a previously received

The [V2xRAL](#page-10-2) is specified for the car domain and is dedicated to be used with the [V2x stack](#page-11-2) as specified in AUTOSAR. It might be that the usage of the [V2xRAL](#page-10-2) does not provide sufficient parameters. But the protocol should be flexible enough to be

The [V2xRAL](#page-10-2) protocol is a lightweight protocol to provide a minimum set of control data besides the payload to perform radio network communication and does not depend on any other protocols. Due to the minimum set of data it can be exchanged within a raw Ethernet frame, but can also be placed on top of a protocol such as TCP/IP. Usage of TCP/IP may be required if protocols like IPsec or TLS need to be used for security

The V2x radio network transmission and reception is defined in standards such as SAE, IEEE and Chinese Telecommunication Industry Standard (YD/T). Details are specified by regional groups for the application in the V2x context, such as ETSI or Chinese

The protocol has no dependency to the application. Meaning that there is no need and

6 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

GB/T. References to theses specifications can be found in section [3.1.](#page-8-1)

or transmitted frame via this protocol is not observed or detected.

<span id="page-5-0"></span>**1.2.2 Limitations**

<span id="page-5-1"></span>**1.3 Dependencies**

reason.

extended even beyond this specification.

<span id="page-5-2"></span>**1.3.1 Dependencies to other protocol layers**

<span id="page-5-3"></span>**1.3.2 Dependencies to other standards and norms**

<span id="page-5-4"></span>**1.3.3 Dependencies to the Application Layer**

possibility to influence the protocol through the application.

Specification

This chapter describes the conditions where the protocol specification can be applied. It first introduces a typical communication setup with devices using the [V2xRAL](#page-10-2). After-

The [V2xRAL](#page-10-2) is used to perform the communication between a node that runs the [V2x](#page-11-2) [stack](#page-11-2), the V2x-stack node, and another node that runs the V2x Access Layer, the V2x Access Layer node. Typically, the communication channel between the two nodes is

**Figure 2.1: Possible application domain for a [V2x stack](#page-11-2) and a [V2xRAL](#page-10-2)**

The [V2x stack](#page-11-2) node generates the V2x messages such as [CAM](#page-10-7), [DENM](#page-10-8) or [BSM](#page-10-9) and wants to distribute them over a radio network. Since the [V2x stack](#page-11-2) node does not have the capability to run the access layer on the same device, it sends the message as the payload to the V2x Access Layer node. Since the payload itself does not contain sufficient information for a radio transmission, additional control information need to be added. The specific data sent as control information depend on the radio technology [\(](#page-10-3) [LTE-PC5](#page-10-3) or [ITS-G5](#page-10-4)) and its related specification. Thus, the [V2x stack](#page-11-2) node will add the transmission control information required for the radio technology that is used and send the control information and the payload to the V2x Remote Access Layer node. This node retrieves the payload and the control information and starts sending the data over the radio network accoding to the relevant specification for this radio technology.

In the opposite direction, if the V2x Access Layer node receives a message from the radio network, it sends the received payload to the [V2x stack](#page-11-2). Further data that are

7 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

an ethernet channel, but different technologies like [IPC](#page-10-6) can also be used.

wards, the different use cases for the protocol will be described.

<span id="page-6-0"></span>**2 Use Cases**

<span id="page-6-1"></span>**2.1 Communication setup**

Specification

collected from the radio network device will be added to the control information, e.g.

**UC\_0001** [ITS-G5](#page-10-4) Radio network is based on ITS-G5 (IEEE 802.11.p)

The protocol is used if ITS stations are communicating according to the standard defined according to [\[4\]](#page-8-6). This specification is applied for ITS-stations in [\[5\]](#page-8-7) and [\[6\]](#page-8-8). Especially the [V2x stack](#page-11-2) for Europe is using this technology and AUTOSAR has specifications supporting [ITS-G5](#page-10-4) (see [\[7\]](#page-8-9)), the application of this protocol is applicable. It supports an architecture where the access layer with the antenna can be separated

This protocol is applicable if a [V2x stack](#page-11-2) and the access layer shall be separated, due to the vehicle architecture. It is applicable if radio network technology according to [\[1\]](#page-8-3) is used, but the access layer and the [V2x stack](#page-11-2) do not reside in the same device. AUTOSAR already has specifications applying this specification (see [\[8\]](#page-8-10)), but others

8 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

**UC\_0002** [LTE-PC5](#page-10-3) Radio network is based on LTE-PC5.

<span id="page-7-1"></span>**2.3 UC\_0001 "Radio network based on ITS-G5"**

<span id="page-7-2"></span>**2.4 UC\_0002 "Radio network based on LTE-PC5"**

may follow in the future that use the same wireless transportation.

the average signal strength of the radio transmission.

*ID Name Description*

from the actual processing of the [V2x stack](#page-11-2).

<span id="page-7-0"></span>**2.2 Use case definition**

Specification

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-5"></span>[3] Requirements on Vehicle-2-X Communication AUTOSAR\_CP\_RS\_V2XCommunication

<span id="page-8-9"></span>[7] Specification of Vehicle-2-X Geo Networking AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-8-10"></span>[8] Specification of Chinese Vehicle-2-X Network AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-8-11"></span>[9] General Specification of Basic Software Modules

munications; Sub-part 1: Media-Independent Functionality

General], which is also valid for the [V2XRemoteAccessLayer](#page-11-1).

communication

Set Dictionary

band

<span id="page-8-2"></span>**3.2 Related specification**

quired specification for [V2xRAL](#page-10-2).

<http://www.ccsa.org.cn/>

(IEEE STD 802.11p-2010).

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-3"></span>[1] YD/T 3707-2020: Technical requirements of network layer of LTE-based vehicular

<span id="page-8-4"></span>[2] EN 302 663 V1.2.1: Intelligent Transport Systems (ITS); Access layer specification

<span id="page-8-6"></span>[4] IEEE Part 11: Wireless LAN Medium Access Control (MAC) and Physical Layer (PHY) Specification. Amendment 6: Wireless Access in Vehicular Environments

<span id="page-8-7"></span>[5] SAE J2735\_201603: Dedicated Short Range Communications (DSRC) Message

<span id="page-8-8"></span>[6] EN 302 571 V2.1.1: Intelligent Transport Systems (ITS); Radio communications equipment operating in the 5 855 MHz to 5 925 MHz frequency band; Harmonized EN covering the essential requirements of article 3.2 of the R&TTE Directive

<span id="page-8-12"></span>[10] EN 302 636-4-1 V1.3.1: Vehicular Communication; Geonetworking; Part 4 Geographical addressing and forwarding for point-to-point and point-to-multipoint com-

<span id="page-8-13"></span>[11] TS 102 724 V1.1.1: Intelligent Transport Systems (ITS); Harmonized Channel Specifications for Intelligent Transport Systems operating in the 5 GHz frequency

AUTOSAR provides a General Specification on Basic Software modules [\[9,](#page-8-11) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

for Intelligent Transport Systems operating in the 5 GHz frequency band

Specification

[\[FO\\_PRS\\_V2xRAL\\_00007\]](#page-14-1)

[\[FO\\_PRS\\_V2xRAL\\_00008\]](#page-14-2)

[\[FO\\_PRS\\_V2xRAL\\_00006\]](#page-14-3)

[\[FO\\_PRS\\_V2xRAL\\_00008\]](#page-14-2)

[\[FO\\_PRS\\_V2xRAL\\_00002\]](#page-13-1) [\[FO\\_PRS\\_V2xRAL\\_00003\]](#page-13-2)

[\[FO\\_PRS\\_V2xRAL\\_00004\]](#page-13-3) [\[FO\\_PRS\\_V2xRAL\\_00005\]](#page-13-4) [\[FO\\_PRS\\_V2xRAL\\_00010\]](#page-13-5)

[\[FO\\_PRS\\_V2xRAL\\_00001\]](#page-12-3) [\[FO\\_PRS\\_V2xRAL\\_00009\]](#page-12-4)

<span id="page-9-0"></span>**4 Protocol Requirements**

<span id="page-9-1"></span>**4.1 Requirements Traceability**

ping to the requirements of this protocol specification.

be ITS-G5 compliant

Channel Specifications

Remote Access Layer

<span id="page-9-6"></span>**[SRS\_V2X\_00232]** The V2X system shall cooperate with

control

<span id="page-9-5"></span>**[SRS\_V2X\_00391]** The V2X system's access layer shall

<span id="page-9-8"></span>**[SRS\_V2X\_00451]** The V2X system's access layer shall

<span id="page-9-7"></span>**[SRS\_V2X\_00245]** The V2X system shall support

<span id="page-9-4"></span>**[SRS\_V2X\_25001]** The V2X stack shall support a

<span id="page-9-3"></span>**[SRS\_V2X\_25002]** The protocol between the Remote

networks.

<span id="page-9-2"></span>**[SRS\_V2X\_25003]** The Remote Access Layer and the

**Requirement Description Satisfied by**

tolling zone stations in vicinity

per-packet transmission power

be compliant to the ETSI Harmonized

Access Layer and the V2X stack shall be backward compatible and support different technologies for radio

V2X stack shall exchange control and payload information to accomplish radio network communication.

**Table 4.1: Requirements Tracing**

10 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

The following table references the system requirements specified in [\[3\]](#page-8-5) and the map-

Specification

<span id="page-10-0"></span>**5 Definition of terms and acronyms**

3GPP The 3rd Generation Partnership Project provides environment to produce the

5GAA The 5G Automotive Association is a global, cross-industry organisation to

<span id="page-10-16"></span>L2ID Layer 2 ID (equivalent to a "Message Authentication Code" for Ethernet).

<span id="page-10-5"></span>V2X Either vehicle to vehicle (V2V), or vehicle to infrastructure (V2I) and/or

<span id="page-10-4"></span>ITS-G5 Radio communication technology based on IEEE 802.11p

LTE-Uu Cellular communication controlled by a base station.

for Vehicle-Backend communication.

<span id="page-10-3"></span>LTE-PC5 Sidelink communication through cellular modems (direct communication between

**Table 5.1: Acronyms and abbreviations used in the scope of this Document**

11 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

cellular modems without intervention of a base station).

C-V2X Cellular V2X. Communication through a cellular modem.

<span id="page-10-8"></span>DENM Decentralized Environmental Notification Message.

Reports and Specifications that define 3GPP technologies.

infrastructure to vehicle (I2V). This terminology is used for Ad-Hoc networks, not

develop future mobility and transportation services.

<span id="page-10-1"></span>**5.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-10-9"></span>BSM Basic Safety Message.

<span id="page-10-12"></span>CBR Channel Busy Ratio.

<span id="page-10-14"></span><span id="page-10-13"></span>MAC Medium Access Control. MDR Maximum Data Rate. PHY Physical Layer.

<span id="page-10-15"></span>PPPP ProSe Per Packet Priority.

<span id="page-10-6"></span><span id="page-10-2"></span>V2xRAL V2x Remote Access Layer IPC Inter Process Communication.

<span id="page-10-10"></span>TLV Tag, Length and Value.

<span id="page-10-7"></span>CAM Cooperative Awareness Message.

<span id="page-10-11"></span>DCC Decentralized Congestion Control.

Specification

communication between a vehicle and other road users such as cars, trucks, infrastructures (e.g. traffic light, speed limit), etc. Regions such as China, America or Europe have their own specification. Therefore, there exist several

(RSU). The message follows the standard for V2X communication. It is typically encoded in ASN.1 PER coding format. A V2x message is also transmitted by the

communicate to Off-Board units through LTE-PC5 or ITS-G5. The Remote Access Layer includes the wireless PHY and MAC towards the antenna. This includes channel selection, modulation, congestion control, queuing, priority, QoS, etc. Necessary information to accomplish these tasks need to be provided from an upper layer or a remote-control unit, such as MAC addresses, Unicast, Broadcast, GeoNetwork addresses, Priority, Queue, DSMP control. These data are located in the Radio Transmission part of the control header. This data is required for a proper processing of the V2x-message according to the (regional) standard and its media communication. The payload is the data that contains the V2x-message as provided by the network layer. It typically does not contain

[V2x stack](#page-11-2) implementations. Each one is region-specific.

control information for the media communication.

**Table 5.2: Definition of terms in the scope of this Document**

12 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

<span id="page-11-0"></span>**5.2 Definition of terms**

**Terms: Description:**

<span id="page-11-2"></span>V2x Stack The [V2x stack](#page-11-2) implements the regional specific requirements for the

<span id="page-11-3"></span>V2x Message A V2x message is a message received from another vehicle or Roadside Unit

<span id="page-11-1"></span>[V2x stack](#page-11-2) from time to time. V2x Remote Access Layer The V2x Remote Access Layer ([V2xRAL](#page-10-2)) is a logical unit that is able to

Specification

<span id="page-12-0"></span>**6 Protocol specification**

The message format of the Remote Access Layer protocol is shown in [Figure](#page-12-5) [6.1.](#page-12-5) The message does not rely on any data that has been sent previously with one exception:

Due to restrictions of the payload for [V2x message](#page-11-3)s the [V2xRAL](#page-10-2) message including

<span id="page-12-5"></span>**Figure 6.1: The general layout of the message that is sent and received by the [V2xRAL](#page-10-2)**

dThe [V2xRAL](#page-10-2) message is divided into two parts. The first part shall contain control data used by the wireless transport service. The second part shall contain the payload

dAll data in the control header shall be sent in big endian format (high byte first).c

13 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

the value for the pseudonym has to be stored to detect a pseudonym change.

The protocol does not require any acknowledgement or segmentation.

the additional control header will fit into a single ethernet frame.

<span id="page-12-1"></span>**6.1 Message format**

<span id="page-12-2"></span>**6.1.1 Control Header**

<span id="page-12-3"></span>**[FO\_PRS\_V2xRAL\_00001]**

<span id="page-12-4"></span>**[FO\_PRS\_V2xRAL\_00009]**

*Upstream requirements:* [SRS\\_V2X\\_25003](#page-9-2)

*Upstream requirements:* [SRS\\_V2X\\_25003](#page-9-2)

that is used for communication between ITS stations.c

Specification

<span id="page-13-0"></span>**6.1.1.1 Common part**

<span id="page-13-5"></span>**[FO\_PRS\_V2xRAL\_00010]**

<span id="page-13-1"></span>**[FO\_PRS\_V2xRAL\_00002]**

values 0 and 1 are reserved.c

<span id="page-13-2"></span>**[FO\_PRS\_V2xRAL\_00003]**

<span id="page-13-3"></span>**[FO\_PRS\_V2xRAL\_00004]**

<span id="page-13-4"></span>**[FO\_PRS\_V2xRAL\_00005]**

Frame Type.c

*Upstream requirements:* [SRS\\_V2X\\_25002](#page-9-3)

*Upstream requirements:* [SRS\\_V2X\\_25001](#page-9-4)

*Upstream requirements:* [SRS\\_V2X\\_25001](#page-9-4)

*Upstream requirements:* [SRS\\_V2X\\_25002](#page-9-3)

*Upstream requirements:* [SRS\\_V2X\\_25002](#page-9-3)

Tag-IDs (up to 256) are exhausting.

has fixed size that is specified in this protocol definition.c

dThe first byte of the [V2xRAL](#page-10-2) message shall contain a one byte version information that specifies the version of this protocol specification. The first byte shall always contain

dThe second byte of the [V2xRAL](#page-10-2) message shall contain the total **Control Header Length**. The length information includes the length byte and the version byte. This limits the control header length to 255 bytes. The minimum value of the length byte is 2, because the length and the version byte is mandatory and always present. The

dThe byte that follows the Control Header Length shall be the **Frame Type Identifier**

dAfter the Frame Type Identifier a number of data pairs follow. Each pair shall consist of a Tag Identifier and a Value. The Tag Identifier denotes the type of data and the Value represents the control information for this Tag Id. The Value for a specific Tag ID

*Info*: A length value is not provided (e.g. as [TLV](#page-10-10)) to spare the space in the header.

dThe Tag IDs shall define a group of numbers that belong to a specific Frame Type. Tag IDs that are used for a specific Frame Type should not be used for another another

*Info:* Making Tag-IDs unique to the Frame Type would reduce the risk that a Tag ID for one Frame Type is mis-used by another. But this is considered as a recommendation, not a binding requirement. Deviations are possible if in the future the limited number of

14 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

and specifies the radio communication network that the frame belongs to.c

the value 0x01. The values 0x00 and 0x02..0xFF are reserved for future use.c

Specification

the use of ITS-G5 radio network.

the use of LTE-PC5 radio network.

*Name Frame Type*

— **0x00,**

<span id="page-14-3"></span>**[FO\_PRS\_V2xRAL\_00006]**

<span id="page-14-1"></span>**[FO\_PRS\_V2xRAL\_00007]**

<span id="page-14-2"></span>**[FO\_PRS\_V2xRAL\_00008]**

[stack](#page-11-2).c

*ID*

**0x03..0x7F, 0x90..0xFF**

<span id="page-14-0"></span>**6.1.1.2 Radio Transmission Part for ITS-G5**

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-9-5)

*Upstream requirements:* [SRS\\_V2X\\_00232](#page-9-6)

*Number of Bytes*

— **0x80..0x8F** 1 Byte Customer specific.

[ITS-G5](#page-10-4) **0x01** 1 Byte This [V2xRAL](#page-10-2) message is dedicated for

[LTE-PC5](#page-10-3) **0x02** 1 Byte This [V2xRAL](#page-10-2) message is dedicated for

1 Byte Reserved.

**Table 6.1: Definition of the Frame Type ID**

dOne of the radio communication protocols that need to be supported for the [V2x](#page-11-2) [stack](#page-11-2) in AUTOSAR is [ITS-G5](#page-10-4) for connection-less transport services in the ITS adhoc network as specified in [\[4\]](#page-8-6). This is currently the standard communication specified by the ETSI and used by [\[7\]](#page-8-9). Further protocols may follow, but the support of this technology is essential to support the aforementioned specification defined in AUTOSAR.c

dThe control header of the [V2xRAL](#page-10-2) contains information about the tolling zone.c

dThe control header of the [V2xRAL](#page-10-2) contains information about [DCC](#page-10-11) (see Tag-ID in table below) when sending a packet from the [V2x stack](#page-11-2) to the V2x Remote Access Layer and the [CBR](#page-10-12) when sending a packet from the V2x Remote Access Layer to the [V2x](#page-11-2)

15 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

*Info:* The tolling zone information is defined as a Tag-ID in [Table](#page-0-0) [6.2.](#page-0-0)

*Upstream requirements:* [SRS\\_V2X\\_00245,](#page-9-7) [SRS\\_V2X\\_00451](#page-9-8)

*Description*

Specification

interspace in milliseconds

interval in steps of 10 ms.

Valid values are: **0** = ITS G5A CCH;

**1** = ITS G5A SCH1;

**2** = ITS G5A SCH2;

**3** = ITS G5B SCH3;

**4** = ITS G5B SCH4.

used. Range (0..5), 0x06..0xFF=reserved.

area of a tolling zone.

of the frame.

**0** = Vehicle not in tolling zone,

Values 0x02..0xFF are reserved.

address. Default value if the tag is

omitted: FF.FF.FF.FF.FF.FF (indicates a broadcast).

0(=0%) to 100(=100%). 101..255=reserved.

**1** = vehicle in tolling zone.

V2x message shall be sent to.

Values 0x05..0xFF are reserved.

(well-known by the Access Layer for ITS-G5). One increment represents 10 ms. This allows a range of 0..2550 ms for the packet

*Dir\* Description*

**0x10** 1 Byte Tx Packet interval for transmission

**0x12** 1 Byte Tx Specifies which Tx queue shall be

**0x13** 1 Byte Tx Specifies if the vehicle is in the

Src MAC **0x14** 6 Byte Tx Specifies the source [MAC](#page-10-13) address

CBR **0x16** 1 Byte Rx Channel busy ratio in the range of

**Table 6.2: Definition of TAG IDs and values for [ITS-G5](#page-10-4)**

16 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

— — Reserved.

Dest MAC **0x15** 6 Byte Tx Specifies the destination [MAC](#page-10-13)

Channel ID **0x11** 1 Byte Tx Specifies the channel where the

*Name TAG ID No. of*

Packet Interval

Tx Queue

— **0x00..0x0F,**

\*Dir: Direction of the frame:

**0x17..0xFF**

ID

Tolling zone

*Bytes*

Specification

**Tx** stands for transmission by the ITS station and denotes the communication from the

**Rx** stands for reception by the ITS station and denotes the communication from the

The payload of the [V2xRAL](#page-10-2) message contains the data that is generated by the V2x Geo Networking protocol. It consists of the lower layer header, including the MAC- and LLC-Header and the GeoNetworking Header with optional security, followed by the BTP packet, including the BTP header and the optional payload of the V2x message

More information on protocol items of the ITS-G5 protocol fields can be found here:

[MDR](#page-10-14) **0x30** 3 Byte Rx Maximum data rate in bps (bits per

[CBR](#page-10-12) **0x31** 1 Byte Rx Channel busy ratio in the range of

5

17 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

**0x32** 1 Byte Tx Traffic period (see [\[8\]](#page-8-10)).

*Dir\* Description*

seconds) (see [\[8\]](#page-8-10)). Value is in the

1585201..16777215: reserved.

range of 0..1585200.

0(=0%) to 100(=100%). 101..255=reserved.

**0** = Traffic Period: 20ms;

**1** = Traffic Period: 50ms;

**2** = Traffic Period: 100ms;

**3** = Traffic Period: 200ms;

**4** = Traffic Period: 300ms;

**5** = Traffic Period: 400ms;

**6** = Traffic Period: 500ms;

**7** = Traffic Period: 600ms;

**8** = Traffic Period: 700ms;

**9** = Traffic Period: 800ms;

5

[V2x stack](#page-11-2) to the Remote Access Layer.

Remote Access Layer to the [V2x stack](#page-11-2).

<span id="page-16-0"></span>**6.1.1.3 Radio Transmission Part for LTE-PC5**

*Bytes*

*Name TAG ID No. of*

**Message Payload**

(see [\[10\]](#page-8-12)).

[\[11\]](#page-8-13).

Traffic Period Specification

4

**10** = Traffic Period: 900ms;

**11** = Traffic Period: 1000ms.

the range of 1..8. 1=highest

and 9..255 are reserved.

[\[8\]](#page-8-10)).

Values 0x0c..0xFF are reserved.

priority, 8=lowest priority. Values 0

frame (equiv. to Src-MAC, see [\[8\]](#page-8-10)).

the frame (equiv. to Dst-MAC, see

4

[PPPP](#page-10-15) **0x33** 1 Byte Rx/Tx [PPPP](#page-10-15): ProSe per Packet Priority in

Src [L2ID](#page-10-16) **0x34** 3 Byte Rx/Tx Specifies the source [L2ID](#page-10-16) of the

Dest [L2ID](#page-10-16) **0x35** 3 Byte Rx/Tx Specifies the destination [L2ID](#page-10-16) of

**Table 6.3: Definition of TAG IDs and values for [LTE-PC5](#page-10-3)**

**Tx** stands for transmission by the ITS station and denotes the communication from the

**Rx** stands for reception by the ITS station and denotes the communication from the

The payload of the Access Layer message for [LTE-PC5](#page-10-3) is the content that is used for the radio transportation. This is in general the input/output to/from the Network Layer

More information on protocol items of LTE-PC5 protocol fields can be found here: [\[1\]](#page-8-3).

The [V2xRAL](#page-10-2) protocol does not distinguish any message types. Typically, the Control Header comes along with the payload of the V2x message since the control header is pretty small (approx. 20-25 bytes). Combining both, the control and the payload information into the same frame ensures, that the remote access layer always has the adequate control data for the payload. This prevents that the wireless frame is sent with unwanted control data. Considering this, a [V2xRAL](#page-10-2) message without control header is not usable in the context of this protocol. A control header can be sent without payload information but this is rarely applicable. A typical use case is the pseudonym change,

18 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

— — Reserved.

— **0x00..0x2F,**

\*Dir: Direction of the frame:

**Message Payload**

<span id="page-17-0"></span>**6.2 Message types**

(see [\[1\]](#page-8-3)).

**0x36..0xFF**

[V2x stack](#page-11-2) to the Remote Access Layer.

Remote Access Layer to the [V2x stack](#page-11-2).

Specification

where the [V2x stack](#page-11-2) can send a new pseudonym immediately to the V2x Remote

There are no services defined for the [V2XRemoteAccessLayer](#page-11-1) protocol. The main use case is the exchange of the payload of [V2x message](#page-11-3)s and its control data be-

One operational service is the change of the pseudonym. In this case, the [V2x stack](#page-11-2) sends a command to the [V2XRemoteAccessLayer](#page-11-1) to change the pseudonym. This information can be triggered by the [V2x stack](#page-11-2) and can be transmitted with or without

The [V2XRemoteAccessLayer](#page-11-1) protocol is stateless. Therefore, no sequences are

The layout of the control header supports backward compatibility. This is achieved by the control header length field at the very beginning of the control header. Thus, if the protocol layer parses the tag IDs it can process all known tag IDs. If a a new and unknown tag ID is found, all further tags cannot be processed since the length of the

As a consequence, if the protocol will be extended by new tags and the new tag information is not essential for previous versions of the protocol, the new tags need to be added at the end of the tag fields (not in the middle or at the beginning). For any breaking change of the protocol it is recommended to change the frame type or even

19 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

The [V2XRemoteAccessLayer](#page-11-1) does not use any error messages.

Access Layer when commanded.

<span id="page-18-0"></span>**6.3 Services / Commands**

<span id="page-18-1"></span>**6.4 Sequences (lower layer)**

<span id="page-18-3"></span>**6.6 Backward compatibility**

[V2x message](#page-11-3) payload.

specified within this protocol.

<span id="page-18-2"></span>**6.5 Error messages**

tag is unknown.

the protocol version.

tween the network layer and the access layer.

Specification

<span id="page-19-0"></span>**7 Configuration parameters**

There are no configuration items for the [V2XRemoteAccessLayer](#page-11-1) protocol.

20 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

Specification

<span id="page-20-0"></span>**8 Protocol usage and guidelines**

There are no additional guidelines available for this protocol.

21 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

Specification

<span id="page-21-0"></span>**A History of Specification Items**

appear as hyperlinks in the document.

**TOSAR R23-11.**

**TOSAR R22-11.**

**Number Heading**

[\[FO\\_PRS\\_V2xRAL\\_-](#page-23-1)

none

none

none

[NA\]](#page-23-1)

none

<span id="page-21-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-21-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-21-4"></span>**A.1.3 Deleted Specification Items in R24-11**

<span id="page-21-6"></span>**A.2.1 Added Specification Items in R23-11**

<span id="page-21-7"></span>**A.2.2 Changed Specification Items in R23-11**

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-21-1"></span>**A.1 Specification Item History of this document compared to AU-**

<span id="page-21-5"></span>**A.2 Specification Item History of this document compared to AU-**

**Table A.1: Added Specification Items in R23-11**

22 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

Specification

<span id="page-22-0"></span>**A.2.3 Deleted Specification Items in R23-11**

23 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

none

Specification

<span id="page-23-0"></span>**B Not Applicable Requirements**

SRS\_V2X\_26010 dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_V2X\_00010, SRS\_V2X\_00160, SRS\_V2X\_00163, SRS\_V2X\_-

24 of 24 Document ID 1033: AUTOSAR\_FO\_PRS\_V2XRemoteAccessLayer

00164, SRS\_V2X\_00406, SRS\_V2X\_00407, SRS\_V2X\_00174, SRS\_- V2X\_00412, SRS\_V2X\_00413, SRS\_V2X\_00184, SRS\_V2X\_00161, SRS\_V2X\_10101, SRS\_V2X\_00190, SRS\_V2X\_00207, SRS\_V2X\_- 00193, SRS\_V2X\_00214, SRS\_V2X\_00531, SRS\_V2X\_00631, SRS\_- V2X\_00279, SRS\_V2X\_00280, SRS\_V2X\_00711, SRS\_V2X\_00291, SRS\_V2X\_00741, SRS\_V2X\_00301, SRS\_V2X\_00318, SRS\_V2X\_- 10001, SRS\_V2X\_10002, SRS\_V2X\_10003, SRS\_V2X\_10004, SRS\_- V2X\_00242, SRS\_V2X\_00259, SRS\_V2X\_00693, SRS\_V2X\_00176, SRS\_V2X\_00405, SRS\_V2X\_00189, SRS\_V2X\_00322, SRS\_V2X\_- 00323, SRS\_V2X\_00511, SRS\_V2X\_26001, SRS\_V2X\_26002, SRS\_- V2X\_26003, SRS\_V2X\_26004, SRS\_V2X\_26005, SRS\_V2X\_26006,

<span id="page-23-1"></span>**[FO\_PRS\_V2xRAL\_NA]**

Specification