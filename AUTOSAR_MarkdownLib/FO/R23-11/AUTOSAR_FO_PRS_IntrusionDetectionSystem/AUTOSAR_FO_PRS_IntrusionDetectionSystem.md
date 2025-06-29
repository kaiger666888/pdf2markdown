Detection System Protocol

• Correct Message Header Length

• Increased consistency between overview and detailed tables

• Corrections in frame size calculation

• Improved explanations of protocol fields

• No content changes

• Initial release

**Document Title** Specification of Intrusion

**Document Change History**

1 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 981

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

Protocol

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Protocol

[1 Introduction and overview](#page-4-0) 5

[2 Use Cases](#page-6-0) 7

[3 Protocol Requirements](#page-7-0) 8

[4 Definition of Terms and Acronyms](#page-8-0) 9

[5 Protocol specification](#page-10-0) 11

[2.1 UC\\_0001 "Forward QSEv to ECU with SOC connection"](#page-6-1) . . . . . . . . . 7

[3.1 Requirements Traceability](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Acronyms and Abbreviation](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 IDS Message Format](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 IDS Protocol Overview](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.2 Endianess - Byte Order](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.3 Independence of communication interface](#page-12-1) . . . . . . . . . . . 13 [5.1.4 IDS Event Frame](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.4.1 Protocol Version and Header](#page-14-0) . . . . . . . . . . . . . . 15

> [5.1.4.1.1 Protocol Version](#page-14-1) . . . . . . . . . . . . . . . . . . 15 [5.1.4.1.2 Protocol Header](#page-14-2) . . . . . . . . . . . . . . . . . . 15

> [5.1.4.2.1 IdsM Instance ID](#page-15-1) . . . . . . . . . . . . . . . . . . 16 [5.1.4.2.2 Sensor Instance ID](#page-15-2) . . . . . . . . . . . . . . . . 16

> [5.1.5.1.1 Nanoseconds](#page-20-1) . . . . . . . . . . . . . . . . . . . 21 [5.1.5.1.2 Seconds](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . 21

[5.1.4.2 IdsM Instance ID and Sensor Instance ID](#page-15-0) . . . . . . . 16

[5.1.4.3 Event Definition ID](#page-16-0) . . . . . . . . . . . . . . . . . . . . 17 [5.1.4.4 Count](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.1.4.5 Reserved](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.1.5 Timestamp](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.1.5.1 Timestamp AUTOSAR](#page-20-0) . . . . . . . . . . . . . . . . . . 21

[5.1.5.2 Timestamp OEM](#page-21-0) . . . . . . . . . . . . . . . . . . . . . 22 [5.1.6 Context Data](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.1.6.1 Context Data - Size Long](#page-22-1) . . . . . . . . . . . . . . . . 23 [5.1.6.2 Context Data - Size Short](#page-23-0) . . . . . . . . . . . . . . . . 24 [5.1.7 Context Data Length Encoding](#page-23-1) . . . . . . . . . . . . . . . . . . 24 [5.1.8 Signature](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

3 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

[1.1 Protocol purpose and objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Applicability of the protocol](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Constraints and assumptions](#page-4-3) . . . . . . . . . . . . . . . . . . . 5 [1.2.2 Limitations](#page-4-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.3 Dependencies](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.1 Dependencies to other protocol layers](#page-5-1) . . . . . . . . . . . . . . 6 [1.3.2 Dependencies to other standards and norms](#page-5-2) . . . . . . . . . . 6 [1.3.3 Dependencies to the Application Layer](#page-5-3) . . . . . . . . . . . . . 6

**Contents**

Protocol

[5.1.8.1 Signature Length](#page-24-1) . . . . . . . . . . . . . . . . . . . . . 25 [5.1.8.2 Signature Data](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . 26 [5.1.9 IDS Message Separation](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27 [5.1.9.1 IDS Message Separation Header](#page-27-0) . . . . . . . . . . . . 28 [5.1.9.2 IDS Message Separation Header ID](#page-27-1) . . . . . . . . . . 28 [5.1.9.3 IDS Message Separation Header Length](#page-27-2) . . . . . . . . 28 [5.1.10 PDU Type](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [5.1.11 Example of IDS Messages](#page-28-1) . . . . . . . . . . . . . . . . . . . . 29 [5.1.11.1 Example IDS Message with Maximum Size](#page-28-2) . . . . . . 29 [5.1.11.2 Example IDS Message with minimum size](#page-29-0) . . . . . . . 30

[5.2 Message types](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [5.3 Services / Commands](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [5.4 Sequences \(lower layer\)](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [5.5 Error messages](#page-29-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[6 Configuration parameters](#page-30-0) 31

[7 Protocol usage and guidelines](#page-31-0) 32

[A Change history of AUTOSAR traceable items](#page-32-0) 33

4 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

[lease R23-11](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [A.1.1 Added Specification Items in R23-11](#page-32-2) . . . . . . . . . . . . . . . 33 [A.1.2 Changed Specification Items in R23-11](#page-32-3) . . . . . . . . . . . . . 33 [A.1.3 Deleted Specification Items in R23-11](#page-32-4) . . . . . . . . . . . . . . 33

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-32-1)

Protocol

<span id="page-4-0"></span>**1 Introduction and overview**

<span id="page-4-1"></span>**1.1 Protocol purpose and objectives**

<span id="page-4-2"></span>**1.2 Applicability of the protocol**

<span id="page-4-3"></span>**1.2.1 Constraints and assumptions**

limit for a complete individual **[QSEv](#page-9-1)** to 16 kByte.

<span id="page-4-4"></span>**1.2.2 Limitations**

This Protocol Requirements Specification defines the format, message sequences and

The document RS IntrusionDetectionSystem [\[1\]](#page-33-0) describes the elements of a distributed Intrusion Detection System (**[IDS](#page-8-2)**). Please see [\[1\]](#page-33-0) for an overview of the **[IDS](#page-8-2)** elements.

The **[PRS IDS](#page-9-0)** contributes to the **[IDS](#page-8-2)** by providing the protocol for the transmission of qualified security events (**[QSEv](#page-9-1)**) from an Intrusion Detection System Manager (**[IdsM](#page-8-3)**)

As described in [\[1\]](#page-33-0) **[QSEv](#page-9-1)** can be persisted locally on the **[ECU](#page-8-5)** where the security event was qualified. Alternatively a **[QSEv](#page-9-1)** can be send to the **[IdsR](#page-8-4)**. The **[IDS protocol](#page-8-6)**

The **[IDS protocol](#page-8-6)** supports a push-interface for **[QSEv](#page-9-1)**. The **[IdsM](#page-8-3)** instances push **[QSEv](#page-9-1)** which are configured accordingly to the **[IdsR](#page-8-4)**. A pull interface is not covered by this protocol. It could be realized by storing the QSEv locally in a appropriate component and then accessing the locally stored **[QSEv](#page-9-1)** via regular diagnostic interfaces.

There are no specific assumptions and constraints for using the **[IDS protocol](#page-8-6)**. It was designed to work for all bus system. The software stack must be able to send and

There is no limit defined for the context data size. The recommendation is to set the

5 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

receive **[I-PDUs](#page-8-7)**. The IdsM does not support the reception of QSEvs.

covers the sending of the **[QSEv](#page-9-1)** from the **[IdsM](#page-8-3)** instance to the **[IdsR](#page-8-4)** instance.

semantics of the AUTOSAR Protocol Intrusion Detection System (**[IDS](#page-8-2)**).

instance to an Intrusion Detection System Reporter (**[IdsR](#page-8-4)**) instance.

Protocol

<span id="page-5-0"></span>**1.3 Dependencies**

the used network.

if required for the **[SOC](#page-9-4)**.

<span id="page-5-1"></span>**1.3.1 Dependencies to other protocol layers**

<span id="page-5-2"></span>**1.3.2 Dependencies to other standards and norms**

<span id="page-5-3"></span>**1.3.3 Dependencies to the Application Layer**

components can issue security events by using **[API](#page-8-9)** of **[IdsM](#page-8-3)**.

**[IdsM](#page-8-3)** has dependencies to other protocol layers like **[TCP](#page-9-2)**, **[UDP](#page-9-3)** or **[CAN](#page-8-8)** depending on

The elements of the **[IDS protocol](#page-8-6)** can be mapped to the syslog format by the **[IdsR](#page-8-4)**

The **[IDS protocol](#page-8-6)** has no dependencies to the application layer. Application layer

6 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

Protocol

The AUTOSAR IDS architecture and functionality is described in [\[1\]](#page-33-0). Therefore this

instances to IdsR instance **Table 2.1: Usecases for IDS protocols**

<span id="page-6-1"></span>**2.1 UC\_0001 "Forward QSEv to ECU with SOC connection"**

The main use case for the **[IDS protocol](#page-8-6)** is the propagation of Qualified Security Events **[QSEv](#page-9-1)** to the **[IdsR](#page-8-4)** in a way that is independent from the kind of **[ECU](#page-8-5)** or the used communication mechanism. **[IdsM](#page-8-3)** instances can be allocated to all nodes of the vehicle architecture that are security relevant. This decision is typically based on a security analysis of the vehicle E/E architecture. As a result an **[IdsM](#page-8-3)** instance can be connected to the **[IdsR](#page-8-4)** indirectly via a number of different bus systems as illustrated in

<span id="page-6-2"></span>**Figure 2.1: Use case for IDS protocol**

7 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

Transmission of qualified security events from IdsM

chapter is a brief summary of the use case for the protocol.

*ID Name Description*

[Figure](#page-6-2) [2.1,](#page-6-2) which shows an example of **[AP](#page-8-10)** and **[CP](#page-8-11)**.

of QSEv

**0001** Transmission

<span id="page-6-0"></span>**2 Use Cases**

Protocol

<span id="page-7-0"></span>**3 Protocol Requirements**

<span id="page-7-1"></span>**3.1 Requirements Traceability**

ification [\[1\]](#page-33-0) and links to the fulfillment of these.

<span id="page-7-2"></span>**[RS\_Ids\_00510]** The IdsM shall allow to transmit

QSEv to the IdsR

**Requirement Description Satisfied by**

<span id="page-7-5"></span>**[RS\_Ids\_00503]** Timestamp Sources [\[PRS\\_Ids\\_00404\]](#page-19-2)

<span id="page-7-3"></span>**[RS\_Ids\_00502]** Event Timestamps [\[PRS\\_Ids\\_00400\]](#page-10-2) [\[PRS\\_Ids\\_00401\]](#page-19-1)

<span id="page-7-4"></span>**[RS\_Ids\_00505]** Authenticity of QSEvs [\[PRS\\_Ids\\_00600\]](#page-10-3) [\[PRS\\_Ids\\_00601\]](#page-24-2)

The following tables reference the requirements specified in the IDS requirement spec-

**Table 3.1: RequirementsTracing**

8 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

[\[PRS\\_Ids\\_00001\]](#page-10-4)

Protocol

<span id="page-8-0"></span>**4 Definition of Terms and Acronyms**

<span id="page-8-10"></span><span id="page-8-9"></span>AP AUTOSAR Adaptive Platform API Application Programming Interface

CDD Complex Device Driver

<span id="page-8-11"></span>CP AUTOSAR Classic Platform

<span id="page-8-19"></span>ID Identifier

<span id="page-8-13"></span>ms Miliseconds

<span id="page-8-16"></span>protocol. CAN FD Controller Area Network with Flexible Data-Rate

module.

the SEvs.

Event Buffer Buffer to temporarily store the reported SEv.

<span id="page-8-21"></span><span id="page-8-17"></span>FlexRay An automotive network communication protocol. General Purpose I-Pdu General Purpose Interaction Layer Protocol Data Unit.

<span id="page-8-7"></span>I-PDU Interaction Layer Protocol Data Unit

<span id="page-8-20"></span><span id="page-8-14"></span>N-PDU Network Layer Protocol Data Unit OEM Original Equipment Manufacturer

tion.

BSW Standardized AUTOSAR Software modules, which provides ba-

<span id="page-8-8"></span>CAN Controller Area Network, an automotive network communication

Context Data Relevant information to a Security Event (SEv). It is optional data

Context Data Buffer Buffer with variable sizes to fit to the needs of the context data of

<span id="page-8-5"></span>ECU Electronic Control Unit which provides functionalities in electronic

<span id="page-8-12"></span>Event Frame Main frame of IDS protocol which includes the basic information like the Security Event ID. Filter Chain A set of consecutive filters which is applied to security events.

<span id="page-8-2"></span>IDS Intrusion Detection System is a security control which detects and processes security events.

I-PDU Multiplexer An AUTOSAR Basic Software module which specifies the proto-

<span id="page-8-15"></span><span id="page-8-3"></span>IdsM Intrusion Detection System Manager handles security events reported by security sensors. IDS Message Message which is send by the IdsM with the IDS protocol. IdsR Intrusion Detection System Reporter handles Qualified Security

<span id="page-8-18"></span><span id="page-8-6"></span><span id="page-8-4"></span>IDS protocol Intrusion Detection System protocol specifies the message format which is used by IDS. LIN Local Interconnect Network: serial communication bus to connect sensors and actuators.

PDU Router Protocol Data Unit Router is an AUTOSAR component respon-

9 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

munication network.

Events received from IdsM instances.

system of a car, e.g. brake system or window lifter.

The output are Qualified Security Events.

sic functionalities usually required in electronic control unit.

that provides a broader understanding of the security event (e.g. the corrupted data). The content and encoding of the context data is externally defined by the sensor and unknown to the IdsM

col to multiplex multiple Pdus with one Protocol Control informa-

sible for routing of messages independent from underlying com-

<span id="page-8-1"></span>**4.1 Acronyms and Abbreviation**

**Acronym / Abbreviation Description:**

Protocol

specification document which describes all elements of the IDS

which is independent from the primary diagnostic event memory.

collect, correlate and analyze security incidents to detect a threat.

can be a BSW module, a proprietary CDD or a SWC Application.

creates interface between Pdu-Based communication on service

ified Security Events and are sent to the configured sink.

by IdsM instances and their configuration parameters.

ware components or applications to the IdsM.

which report security events to the IdsM.

**Acronym / Abbreviation Description:**

SWC Software Component

<span id="page-9-3"></span><span id="page-9-2"></span>TCP Transmission Control Protocol UDP User Datagram Protocol

<span id="page-9-0"></span>PRS IDS Protocol Requirement Specification Intrusion Detection System

<span id="page-9-1"></span>QSEv Security events which pass the filter chain are regarded as Qual-

SecXT The Security Extract specifies which security events are handled

<span id="page-9-5"></span>SEv Security Event are reported by BSW, CDD, SWC or other soft-

Sem Security Event Memory, a user defined diagnostic event memory

Security Sensors BSW, CDD, SWC or other software components or applications

SIEM Security Incident and Event Management, Technology concept to

<span id="page-9-6"></span>Sensor Reporting identity that informs the IdsM module about SEvs. It

<span id="page-9-4"></span>SOC Security Operation Center is the backend of the IDS in which data can be processed and analysed. SoAd Socket Adaptor is a Basic Software module of AUTOSAR which

<span id="page-9-7"></span>level and socket based TCP/IP SOME/IP Scalable service-Oriented MiddlewarE over Internet Protocol

**Table 4.1: Acronyms and Abbreviation**

10 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

protocol.

Protocol

<span id="page-10-0"></span>**5 Protocol specification**

<span id="page-10-1"></span>**5.1 IDS Message Format**

c*()*

data.c*()*

**[QSEv](#page-9-1)**.

The IDS protocol is shown in [Figure](#page-10-5) [5.1.](#page-10-5)

<span id="page-10-4"></span>**[PRS\_Ids\_00001]** dThe main purpose of the **[IDS protocol](#page-8-6)** is the transmission of qualified security events (**[QSEv](#page-9-1)**) from an Intrusion Detection System Manager (**[IdsM](#page-8-3)**) instance to an Intrusion Detection System Reporter (**[IdsR](#page-8-4)**) instance.c*[\(RS\\_Ids\\_00510\)](#page-7-2)*

**Event Frame Timestamp Context Data Frame Signature Frame**

<span id="page-10-5"></span>**Figure 5.1: IDS Message including Signature**

**[PRS\_Ids\_00002]** dThe **[IDS protocol](#page-8-6)** consists of the standard Event Frame and up to three optional fields. It provides several options to send only minimal data of

Beside the extension with a timestamp or context data, there is also the option to secure the data transport by adding a signature to every **[QSEv](#page-9-1)**. The list below shows

All options can be configured or switched off independent from each other, so a subset

1. **[PRS\_Ids\_00003]** dStandard Qualified Security Event **[QSEv](#page-9-1)** without further

<span id="page-10-2"></span>2. **[PRS\_Ids\_00400]** dQualified Security Event **[QSEv](#page-9-1)** with *Timestamp*: If more precise timestamp is required in addition to the one provided for example by **[IdsR](#page-8-4)**.

This option must be set by corresponding configuration bit in the protocol header.c

This option must be set by corresponding configuration bit in the protocol header.c

This option must be set by corresponding configuration bit in the protocol header.c

11 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

<span id="page-10-3"></span>4. **[PRS\_Ids\_00600]** dQualified Security Event **[QSEv](#page-9-1)** with *Signature*: If more secure communication of security events is required a signature can be added to every

3. **[PRS\_Ids\_00500]** dQualified Security Event **[QSEv](#page-9-1)** with *Context Data*: The context data includes sensor specific information which are only forwarded to the

sink. **[IdsM](#page-8-3)** do not have knowledge on content or structure of this data.

Qualified Security Event **[QSEv](#page-9-1)** or to extend this data with more details.

The sensor or the **[IdsM](#page-8-3)** can add timestamp to every **[QSEv](#page-9-1)**.

examples of configurations and explains the options.

*[\(RS\\_Ids\\_00502\)](#page-7-3)* (refer to [5.1.5](#page-19-0) *Timestamp*)

*[\(RS\\_Ids\\_00505\)](#page-7-4)* (refer to [5.1.8](#page-24-0) *Signature*)

or combination of all options is possible.

*()* (refer to [5.1.6](#page-22-0) *Context Data*)

Protocol

1…(2^31)-1

In figure [Figure](#page-11-1) [5.2](#page-11-1) you can find an overview on all elements of the **[IDS protocol](#page-8-6)**.

10 Bit Unique identifier of the sending IdsMinstance 0-1023

6 Bit Identifier to differ between multiple instances of modules

**Count** 16 Bit Number of IdsM calls which result in the current event after processing the configured filter, e.g. *EventAggregation*

**Timestamp** 8 Bytes Timestamp / Tickstamp when event was detected: (optional)

**Signature** Signature for authentification of security event: (optional) Signature calculated with

**Context Data** 1…(2^31) -1 Binary blob attached by the sensor: (optional)

Range of AUTOSAR internal IDs: 0…0x7FFF Range of Customer specific IDs: 0x8000…0xFFFF

Bit[0]: 0 - No Context Data included, 1 - Context Data included Bit[1]: 0 - No Timestamp included, 1 - Timestamp included Bit[2]: 0 - No Signature included, 1 - Signature included

Byte[0] Bit[7]=0: AUTOSAR Standard, Byte[0] Bit[6]: reserved

Length information of Context Data. Only available if Context Data exists. (option)

Byte[0] Bit[7]=1: OEM Specific / Custom Timestamp Resolution in ms. Maybe not necessary for every event type. If not set, field is filled by IdsR. If not authentic time, . IdsR might recalculate the time and insert a new value

Most Significant Bit of first byte Context Data signals if Context Data Length is encoded in 7 Bit or 31 Bit:

Byte[0] Bit[0..6] - Valid values: 1..127 Bytes

**Figure 5.2: Intrusion Detection System Protocol Overview**

12 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

Context Data Byte[0] Bit[7]=0: Length is encoded in 7 Bits -

Context Data Byte[0] Bit[7]=1: Length is encoded in 31 Bits -

Byte[0] Bit[0..6], Byte[1..3] Bit[0..7] - Valid values: 1..(2^31) - 1 Bytes

<span id="page-11-1"></span>Eventframe + Optional Timestamp + Optional Context Data Signature Byte[2..n]: Signature Data - configurable via MetaModel

2 Bytes Length information of Signature. Only available if Signature exists. (optional) Signature Byte[0..1]: Signature Length 1..65535 Bytes

<span id="page-11-0"></span>**5.1.1 IDS Protocol Overview**

**Protocol Version**

**Protocol Header**

**IdsM Instance Id**

**Module Instance Id**

**Context Data Length**

**Signature Length**

**FieldName Length Description of the data**

4 Bit The version of the IdsM protocol

4 Bit IdsM protocol header information:

Bit[3]: reserved

**Event Id** 16 Bit Unique identifier of a Security Event:

**Reserve** 8 Bit Reserved for future use

1 or 4 Bytes

Bytes

1..65535 Bytes

Protocol

**[PRS\_Ids\_00004]** dThe **[IDS protocol](#page-8-6)** uses big endianess as byte order also known as Motorola format. This is equal to the network byte order, e.g. used by ethernet. In the tables and descriptions of this section, the byte numbers increase in the same

**[PRS\_Ids\_00005]** dThe **[IDS protocol](#page-8-6)** is independent from the used hardware and the underlying communication interface (e.g. CAN, Ethernet, FlexRay). It is optimised to fit to standard CAN bus communication with the minimum required information on

<span id="page-12-3"></span>Event frame size: 8 Bytes

**Figure 5.3: IDS Event Frame**

**[PRS\_Ids\_00006]** dThe **[IDS](#page-8-2) [Event Frame](#page-8-12)** consists of 8 Byte as detailed above.c*()*

13 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

**Event Id**

**Event Definition ID**

**7 msb lsb 0 7 msb lsb 0**

**Event Frame Timestamp Context Data Frame Signature Frame**

**Event Frame T**

sequence as the bytes are transmitted in the **[IDS](#page-8-2)** message, starting from 0.

The bit numbers decrease, the **m**ost **s**ignificant **b**it (msb) of a byte being bit 7

The first byte is the **M**ost **S**ignifcant **B**yte (MSB), usually Byte 0

**[security event](#page-9-5)**. Also ethernet communication is applicable.c*()*

[Figure](#page-12-3) [5.3](#page-12-3) shows the **[Event Frame](#page-8-12)** of **[IDS protocol](#page-8-6)**.

**Module Instance Id**

**Sensor Instance ID**

**5 msb lsb 0**

Byte 0 Byte 1 Byte 2 Byte 3

**IdsM Instance Id**

**IdsM Instance ID**

**7 msb lsb 0 … lsb 6**

the last byte is the **L**east **S**ignificant **B**yte (LSB).

<span id="page-12-1"></span>**5.1.3 Independence of communication interface**

and the **l**east **s**ignificant **b**it (lsb) 0.c*()*

<span id="page-12-2"></span>**5.1.4 IDS Event Frame**

**Protocol Version**

**Protocol Version**

Note:

**Protocol Header**

**Protocol Header**

**7 msb lsb 4 3 msb lsb 0**

<span id="page-12-0"></span>**5.1.2 Endianess - Byte Order**

Protocol

**Reserve**

**Reserved**

Byte 4 Byte 5 Byte 6 Byte 7

**Count**

**Count**

**7 msb lsb 0 7 msb lsb 0**

**7 msb lsb 0**

<span id="page-13-0"></span>**[PRS\_Ids\_00021]** dTimestamp, Context Data Frame and Signature Frame are op-

14 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

tional.c*()*

Protocol

**Protocol Header**

Timestamp

Signature

<span id="page-14-0"></span>**5.1.4.1 Protocol Version and Header**

<span id="page-14-1"></span>**5.1.4.1.1 Protocol Version**

• Bit[7..4] : 0-15

<span id="page-14-2"></span>**5.1.4.1.2 Protocol Header**

ProtocolVersion = (BYTE0 & 0xF0) >> 4

switch specific functionalities on or off:

• Bit[0]: Context Data included

0: No Context Data included

1: Context Data included

0: No Timestamp included

1: Timestamp included

0: No Signature included

1: Signature included

ProtocolHeader = (BYTE0 & 0x0F)c*()*

• Bit[3]: reserved

Formula for calculation:

• Bit[2]: Signature included

• Bit[1]: Timestamp included

Formula for calculation:

**Byte 0 Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 5.1: Layout of Protocol Version and Header**

The used version number for this specification of the IDS protocol shall be 1.c*()*

**[PRS\_Ids\_00009]** dIDS protocol header information, includes configuration bits to

15 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

served

**Protocol Version** Re-

**[PRS\_Ids\_00008]** dThe version information of the IDS protocol:

Protocol

Context Data

**[PRS\_Ids\_00010]** dOnly if Timestamp, Context Data or Signature is available, the cor-

**[PRS\_Ids\_00011]** dReserved Bits should be preset with value 0. On receiver side

**Byte 1 Byte 2**

<span id="page-15-3"></span>**[PRS\_Ids\_00013]** dUnique identifier of the **[IdsM](#page-8-3)** instance which sends the **[security](#page-9-5)**

Usually there is one **[IdsM](#page-8-3)** instance in one **[ECU](#page-8-5)**. In case of complex **[ECU](#page-8-5)** with Multi-Cores or Multi-Processor devices it is possible that there are multiple **[IdsM](#page-8-3)**. In such

**[PRS\_Ids\_00014]** dIdentifier to differentiate between multiple instances of same kind

e.g. Multiple CanDrv in one **[ECU](#page-8-5)** can issue "same" **[security event](#page-9-5)**. To differentiate

In case there is only one instance of the sensor in the configuration, the value of the

16 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

constellation all **[IdsM](#page-8-3)** must be configured with different IDS Instance ID.

IdsM Instance ID (10 Bits) = ((BYTE2 & 0xC0) >> 6) |((BYTE1 << 2))c*()*

**Bit 7**

**Bit 6**

IDS Instance ID Sensor Instance ID

**Bit 5**

**Bit 4**

**Bit 3**

**Bit 2**

**Bit 1**

**Bit 0**

**Bit 0**

The table shows the combined element IdsM and Sensor Instance ID

Context Data or Signature will never be transmitted with Length=0.c*()*

Note:

**Bit 7**

c*()*

**[event](#page-9-5)**.

responding Protocol Header Bit is set to 1.

<span id="page-15-0"></span>**5.1.4.2 IdsM Instance ID and Sensor Instance ID**

**Bit 3**

**Bit 2**

**Table 5.2: IdsM Instance ID, Sensor Instance ID**

**Bit 1**

those bits should be ignored.c*()*

**[PRS\_Ids\_00012]** d

**Bit 6**

**Bit 5**

<span id="page-15-1"></span>**5.1.4.2.1 IdsM Instance ID**

IdsM Instance ID range: 0-1023.

<span id="page-15-2"></span>**5.1.4.2.2 Sensor Instance ID**

Sensor Instance ID range: 0-63

these the Sensor Instance ID is used.

Sensor Instance ID shall be, by default, set to 0.

Formula for calculation:

of sensor module.

**Bit 4**

Protocol

The Sensor Instance ID shall be set at configuration of the corresponding instance.

**Byte 3 Byte 4** Event Definition ID **Table 5.3: Event Definition ID**

**[PRS\_Ids\_00015]** dThe Event Definition ID is a unique identifier of a **[security](#page-9-5)**

**[PRS\_Ids\_00016]** dIf a sensor generates multiple **[security events](#page-9-5)** of same kind it

**Byte 5 Byte 6** Count **Table 5.4: Count**

**[PRS\_Ids\_00018]** dThe count represents the number of **[IdsM](#page-8-3) [API](#page-8-9)** calls which result in the current **[Qualified Security Event](#page-9-1)**. When an event is created, its count is initialized to 1. However, filters like Event Aggregation may combine several events into a single one. The count of this event is set to the sum of the counts of all aggregated events. If the **[security event](#page-9-5)** is send by a smart sensor which already filters and

17 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

**[PRS\_Ids\_00017]** dThe range for the Event Definition ID is split into three scopes:

1. AUTOSAR internal IDs: 0-0x7FFF (max. 32768 security events)

2. Customer specific IDs: 0x8000-0xFFFE (max. 32767 security events)

Note:

Formula for calculation:

<span id="page-16-0"></span>**5.1.4.3 Event Definition ID**

is called Event instance.c*()*

3. Invalid ID: 0xFFFF

<span id="page-16-3"></span>[Table](#page-16-3) [5.4](#page-16-3) shows the IDS element Count.

<span id="page-16-1"></span>**5.1.4.4 Count**

c*()*

Sensor Instance ID (6 Bits) = (BYTE2 & 0x3F)c*()*

<span id="page-16-2"></span>The Event Definition ID is shown in [Table](#page-16-2) [5.3.](#page-16-2)

**[event](#page-9-5)**. It describes the kind of a **[security event](#page-9-5)**.c*()*

Protocol

preset the count value, this preset is just added to the count of **[IdsM](#page-8-3)**. So the final count

18 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

is the sum of the count of the sensor and the result of **[IdsM](#page-8-3)** processing.c*()*

Protocol

<span id="page-18-0"></span>**5.1.4.5 Reserved**

for future use.c*()*

those bytes should be ignored.c*()*

Note:

<span id="page-18-1"></span>The Reserved byte is shown in [Table](#page-18-1) [5.5.](#page-18-1)

**Byte 7** Reserved **Table 5.5: Reserved**

**[PRS\_Ids\_00019]** dThe Byte[7] of the **[Event Frame](#page-8-12)** of **[IDS protocol](#page-8-6)** is reserved

**[PRS\_Ids\_00020]** dReserved Bytes should be preset with value 0. On receiver side

19 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

Protocol

**Event Frame Timestamp Context Data Frame Signature Frame**

<span id="page-19-0"></span>**5.1.5 Timestamp**

**7 msb lsb 0**

Details on timestamp are shown in [Figure](#page-19-3) [5.4.](#page-19-3)

Bit 7 Bit 6 Bit 5 Bit .. **Source Nanoseconds**

64 Bits in total to fit into a single CAN frame.c*()*

• Bit[7]: Timestamp source

• Bit[6]: reserved

c*[\(RS\\_Ids\\_00503\)](#page-7-5)*

**Reserved**

tion.c*[\(RS\\_Ids\\_00502\)](#page-7-3)*

(first occurence).c*()*

**[Protocol](#page-8-6)**.

Byte 0 Byte 1 Byte 2 Byte 3 Byte 4 Byte 5 Byte 6 Byte 7

<span id="page-19-3"></span>Timestamp frame

**Figure 5.4: Timestamp**

<span id="page-19-1"></span>**[PRS\_Ids\_00401]** dThe **[IDS Protocol](#page-8-6)** provides Timestamp as a configurable op-

**[PRS\_Ids\_00402]** dIt is logged when **[security event](#page-9-5)** was detected the first time

**[PRS\_Ids\_00403]** dResolution in [ms](#page-8-13) is required. The Timestamp shall be encoded with

<span id="page-19-2"></span>**[PRS\_Ids\_00404]** dDifferent sources for Timestamp can be configured in the **[IDS](#page-8-6)**

20 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

0: AUTOSAR Standard CP: StbM - AP: ara::tsync

1: Auxiliary / OEM Specific timestamp

Bit 0

**Timestamp**

Protocol

**Timestamp**

**Table 5.6: Timestamp Source and Nanoseconds**

**Timestamp Byte 4 Byte 5 Byte 6 Byte 7** Seconds **Table 5.7: Timestamp Seconds**

**[PRS\_Ids\_00405]** dFor the **[IDS Protocol](#page-8-6)** AUTOSAR time format combines the

**[PRS\_Ids\_00406]** dFor nanoseconds only 30 Bits are required to encode 0..999 999

AUTOSAR Time Synchronisation Protocol (e.g. stbm in **[CP](#page-8-11)**) uses 32 Bits for nanoseconds. The truncation of nanoseconds for **[IDS Protocol](#page-8-6)** does not limit the resolution

**[PRS\_Ids\_00407]** dSeconds are encoded with 32 Bits which result in approximately

For details please refer to Time Synchronisation Protocol SWS-TimeSynchronisation

21 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

timestamps for nanoseconds with 30 Bits and seconds with 32 Bits.c*()*

Nanoseconds

<span id="page-20-0"></span>**5.1.5.1 Timestamp AUTOSAR**

Reserved

<span id="page-20-1"></span>**5.1.5.1.1 Nanoseconds**

999 ns = 10-9 seconds.c*()*

of the timestamp.

<span id="page-20-2"></span>**5.1.5.1.2 Seconds**

127 years resolution.c*()*

Note:

Note:

[\[2\]](#page-33-1)

Source

**Byte 0**

**Bit 7 Bit 6 Bit 5 .. 0**

Protocol

AUTOSAR FO R23-11

**Byte 1 Byte 2 Byte 3**

**Timestamp**

**Table 5.8: OEM Timestamp format**

**[PRS\_Ids\_00408]** d**[OEM](#page-8-14)** time source offers the option to use other time protocol. The length is limited to 63 Bits. An interface to **[OEM](#page-8-14)** application is required. Accuracy is

22 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

OEM Timestamp

<span id="page-21-0"></span>**5.1.5.2 Timestamp OEM**

Source

defined by **[OEM](#page-8-14)**.c*()*

**Byte 0**

**Bit 7 Bit 6 .. 0**

Protocol

AUTOSAR FO R23-11

**Byte 1 Byte 2 Byte 3**

Byte 4 Byte .. Byte .. Byte n

**Context Data**

**Event Frame Timestamp Context Data Frame Signature Frame**

**[PRS\_Ids\_00501]** dThe **[IDS protocol](#page-8-6)** provides an optional feature to enrich the standard security event transfered in the **[Event Frame](#page-8-12)** with more detailed information. Therefore context data can be added. It is a binary blob attached by the **[sensor](#page-9-6)**. These data includes specific detailed information about the security event which can be used by the **[SOC](#page-9-4)** for improved analysis of the security incident, e.g. a malformed

**[IdsM](#page-8-3)** has no knowledge of the content or structure of these data. Only the issuing

<span id="page-22-2"></span>Context Data frame

**Figure 5.5: Context Data Size Long**

**[PRS\_Ids\_00502]** dThe "Context Data Size Long" includes a 4 Bytes length field. Up

23 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

<span id="page-22-0"></span>**5.1.6 Context Data**

message detected by a communication sensor.

**[sensor](#page-9-6)** and the **[Backend](#page-9-4)** or **[SOC](#page-9-4)** knows it.c*()*

Byte 0 Byte 1 Byte 2 Byte 3

to 2<sup>31</sup>-1 context data bytes can be transmitted.c*()*

**Context Data Length**

<span id="page-22-1"></span>**5.1.6.1 Context Data - Size Long**

**7 msb lsb 0**

There are two variants of context data with different sizes:

[Figure](#page-22-2) [5.5](#page-22-2) shows the "Context Data Size Long" with 4 Bytes length field.

Protocol

Byte .. Byte .. Byte .. Byte n

Context Data frame

**Figure 5.6: Context Data Size Short**

**[PRS\_Ids\_00503]** dThe "Context Data Size Short" is the alternative version with 1 Byte

**Context Data Byte 0 Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 5.9: Context Data Length Encoding**

<span id="page-23-2"></span>**[PRS\_Ids\_00505]** dMost Significant Bit (msb) of first byte Context Data (MSB) signals

0: 7 Bits length information encoded in Context Data Byte[0] Bit[0..6]: 1-127 Bytes 1: 31 Bits Length Information encoded in Context Data Byte[0..3] Bit[0..30]: 1..(2<sup>31</sup>-1)

24 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

if the length is encoded in 7 Bits (1 Byte) or 31 Bits (4 Bytes).

Length Format=Context Data Byte[0] Bit[7]:

Context Data Length

**Context Data**

**Event Frame Timestamp Context Data Frame Signature Frame**

<span id="page-23-0"></span>**5.1.6.2 Context Data - Size Short**

**Context Data Length**

**7 msb lsb 0**

Byte 0 Byte 1 Byte 2 Byte 3

length field for max. 127 Bytes context data.c*()*

<span id="page-23-1"></span>**5.1.7 Context Data Length Encoding**

**[PRS\_Ids\_00504]** d

Length Format

c*()*

Bytesc*()*

Protocol

<span id="page-24-2"></span>**[PRS\_Ids\_00601]** dThe **[IDS protocol](#page-8-6)** provides an optional feature to make the transmission of **[QSEv](#page-9-1)** more secure. A digital signature can be added to the **[IDS mes](#page-8-15)[sage](#page-8-15)**. It can be used to ensure authenticity as well as to prove integrity of signed messages from the **[IdsM](#page-8-3)** via all communication systems until reaching the **[Backend](#page-9-4)**

<span id="page-24-3"></span>Signature frame

**Figure 5.7: Signature**

25 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

Signature Length Byte[0..1]: Signature Length 1..65535

Byte 0 Byte 1 Byte 2 Byte 3 Byte 4 Byte .. Byte .. Byte n

**Event Frame Timestamp Context Data Frame Signature Frame**

<span id="page-24-0"></span>**5.1.8 Signature**

<span id="page-24-1"></span>**5.1.8.1 Signature Length**

**[PRS\_Ids\_00602]** d

c*()*

or **[SOC](#page-9-4)** (End2End-Security).c*[\(RS\\_Ids\\_00505\)](#page-7-4)*

[Figure](#page-24-3) [5.7](#page-24-3) shows the signature option of the **[IDS protocol](#page-8-6)**.

**Signature Length Signature Data**

• Signature Length is encoded in 2 Bytes:

Protocol

<span id="page-25-1"></span>**Signature Byte 2 Byte 3 Byte 4 Byte 5 Byte 5 Byte .. Byte .. Byte n** Signature Data **Table 5.10: Signature**

The cryptographic value of the Signature of **[security event](#page-9-5)** is calculated with the

26 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

The **[IDS protocol](#page-8-6)** does not prescribe any specific algorithm nor the format.c*()* (also refer to [5.1.4](#page-12-2) Event Frame, [5.1.5](#page-19-0) Timestamp and [5.1.6](#page-22-0) Context Data.)

<span id="page-25-2"></span>**[PRS\_Ids\_00603]** dSignature Data Byte[2..65537]: Signature data

Event Frame + optional Timestamp + optional Context Data. Which kind of cryptoalgorithm is used, depends on the system.

<span id="page-25-0"></span>**5.1.8.2 Signature Data**

serialized data of:

[Table](#page-25-1) [5.10](#page-25-1) shows the signature data.

Protocol

**[PRS\_Ids\_00800]** dOn ethernet the IDS Message Separation Header is mandatory. It is used to address **[IDS messages](#page-8-15)** unambiguously. In addition to the transmission of a single **[IDS message](#page-8-15)** via ethernet, multiple **[IDS messages](#page-8-15)** can be collected and sent

**[PRS\_Ids\_00801]** dAn unique ethernet port address should be used for **[IDS](#page-8-2)** commu-

**[PRS\_Ids\_00802]** d**[SOME/IP](#page-9-7)** and **[IDS](#page-8-2)** messages should not be mixed on same port

The **[IdsR](#page-8-4)** typically is connected via Ethernet. But as already mentioned also other automotive communication buses and protocols are supported. Regarding message

• **[CAN FD](#page-8-16)**: The I-Pdu-Multiplexer [\[3\]](#page-33-2) supports collecting of multiple **[IDS mes-](#page-8-15)**

• **[FlexRay](#page-8-17)**: The PDU Packing feature supports collecting of multiple **[IDS](#page-8-15)**

• **[CAN](#page-8-8)** (Standard): **[IDS frame](#page-8-15)** is transferred without IDS Message Separation

• **[LIN](#page-8-18)**: **[IDS frame](#page-8-15)** is transferred without IDS Message Separation Header.

27 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

For more details please refer to SWS FlexRay Interface [\[4\]](#page-33-3).

**[sages](#page-8-15)** within one message. Because of the size restrictions on **[CAN](#page-8-8)** the I-Pdu-Multiplexer typically uses short header or no header option. Therefore the IDS Message Separation Header is normally not used on **[CAN](#page-8-8)** buses.

**[messages](#page-8-15)** within one message. It does not use separation headers but

as they can't be distinguished properly by the receiver.c*()*

separation header the following should be considered:

update bits to identify available parts.

<span id="page-26-0"></span>**5.1.9 IDS Message Separation**

within a single ethernet frame.c*()*

Header.

nication.c*()*

Note:

Protocol

Byte 4 Byte 5 Byte 6 Byte 7

<span id="page-27-0"></span>**5.1.9.1 IDS Message Separation Header**

Byte 0 Byte 1 Byte 2 Byte 3

<span id="page-27-1"></span>**5.1.9.2 IDS Message Separation Header ID**

of the Socket Adapter and I-PDU Multiplexer.

Message length. It is encoded in 4 bytes.

The possible range is:

<span id="page-27-2"></span>**5.1.9.3 IDS Message Separation Header Length**

Message Length Byte[0..3]: 8.. 2.147.549.212 Bytes.c*()*

an arbitrary number, preferable 0.c*()*

**[PRS\_Ids\_00803]** d

endian byte order.c*()*

Note:

[Figure](#page-27-3) [5.8](#page-27-3) shows the IDS Message Separation Header.

**IDS Message**

**Separation Header IDS Message**

<span id="page-27-3"></span>IDS Message Separation Header frame size: 8 Bytes

**Figure 5.8: IDS Message Separation Header**

The IDS Message Separation Header consists of a 4 byte **[ID](#page-8-19)** field for unique identification at the receiver and a 4 byte length field specifying the data length. Both in big

**[PRS\_Ids\_00804]** dThe IDS Message Separation Header ID is encoded in 4 byte. It is

In AUTOSAR **[CP](#page-8-11)** the IDS Message Separation Header ID shall be set at configuration

<span id="page-27-4"></span>**[PRS\_Ids\_00805]** dThe IDS Message Separation Header Length is equal to the IDS

28 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

For details please refer to SWS-Socket Adaptor [\[5\]](#page-33-4) and SWS-IPDUMultiplexer [\[3\]](#page-33-2).

**Message ID Message Length**

Protocol

The minimum length is 8 Bytes and is equal to the minimal **[IDS message](#page-8-15)** which is the

In case all options are configured with maximum size and the IDS Message Separation

• **[CP](#page-8-11)**: The IDS Message Separation Header corresponds to the **[N-PDU](#page-8-20)** mechanism which is supported by SocketAdaptor/I-PDU-Multiplexer [\[5\]](#page-33-4) / [\[3\]](#page-33-2).

• **[AP](#page-8-10)**: The IDS Message Separation Header must be generated by **[IdsM](#page-8-3)**.

In the **[CP](#page-8-11) [IDS protocol](#page-8-6)** uses **[GeneralPurposeIPdu](#page-8-21)** (Interaction Layer Protocol

Data Unit) of type **[IDS](#page-8-2)** for transmission of Qualified Security Event **[QSEv](#page-9-1)**.

**[PRS\_Ids\_00900]** dAll options of IDS protocol configured with maximum size:

IDS Message = 8 + 8 + 2.147.483.647 + 4 + 65535 + 2 = 2.147.549.204 Bytes

29 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

For details refer to System Template [\[6\]](#page-33-5), Chapter Communication.

<span id="page-28-2"></span>**5.1.11.1 Example IDS Message with Maximum Size**

• Option Timestamp AUTOSAR is configured.

• Option Context Data Size Long is configured.

Context Data Size Long: 2<sup>31</sup>-1 Bytes = 2.147.483.647 Bytes

• Option Signature is configured.

Context Data Size Long Length Encoding: 4 Bytes

For details please refer to [5.1.11.1](#page-28-2) Example IDS Message with Maximum Size.

Please also refer to [5.1.11.2](#page-29-0) Example IDS Message with Minimum Size.

**[Event Frame](#page-8-12)** (8 Bytes) without any options configured.

The maximum length depends on the configured options.

Note:

Note:

AUTOSAR platforms:

<span id="page-28-0"></span>**5.1.10 PDU Type**

Event Frame: 8 Bytes Timestamp: 8 Bytes

Signature: 65535 Bytes

Signature Length Encoding: 2 Bytes

<span id="page-28-1"></span>**5.1.11 Example of IDS Messages**

Header is used the totale size message is 2.147.549.212 Bytes.

Protocol

For CAN Bus:

For Ethernet:

Header:

4 Bytes = 2<sup>32</sup> = 4.294.967.296

Event Frame: 8 Bytes IDS Message = 8 Bytesc*()*

<span id="page-29-1"></span>**5.2 Message types**

Currently not used for **[IDS Protocol](#page-8-6)**.

Currently not used for **[IDS Protocol](#page-8-6)**.

<span id="page-29-3"></span>**5.4 Sequences (lower layer)**

Currently not used for **[IDS Protocol](#page-8-6)**.

**[IDS Protocol](#page-8-6)** does not send specific error messages.

30 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

<span id="page-29-4"></span>**5.5 Error messages**

<span id="page-29-2"></span>**5.3 Services / Commands**

standard automotive bus system!c*()*

Maximum message size with CAN TP = 2<sup>32</sup> -1 = 4.294.967.295

IDS Message Separation Header must be added with 8 Bytes:

Maximum Size which can be encoded with 4 Bytes for IDS Message Separation

This ensures that IDS messages with maximum size can be transfered via the

**[PRS\_Ids\_00901]** dNo option of IDS protocol is configured - minimal size:

Maximum IDS Message with IDS Separation Header: 8 Bytes + 2.147.549.204 Bytes = 2.147.549.212 Bytes

<span id="page-29-0"></span>**5.1.11.2 Example IDS Message with minimum size**

Protocol

<span id="page-30-0"></span>**6 Configuration parameters**

31 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

Currently not used for **[IDS Protocol](#page-8-6)**.

Protocol

<span id="page-31-0"></span>**7 Protocol usage and guidelines**

32 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

Currently not used for **[IDS Protocol](#page-8-6)**.

Protocol

<span id="page-32-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

**TOSAR Release R23-11**

**Number Heading**

**Number Heading**

**Number Heading**

[\[PRS\\_Ids\\_00021\]](#page-13-0) [\[PRS\\_Ids\\_00505\]](#page-23-2)

[\[PRS\\_Ids\\_00013\]](#page-15-3) [\[PRS\\_Ids\\_00603\]](#page-25-2) [\[PRS\\_Ids\\_00805\]](#page-27-4)

[PRS\_Ids\_00720]

<span id="page-32-2"></span>**A.1.1 Added Specification Items in R23-11**

<span id="page-32-3"></span>**A.1.2 Changed Specification Items in R23-11**

<span id="page-32-4"></span>**A.1.3 Deleted Specification Items in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-32-1"></span>**A.1 Traceable item history of this document according to AU-**

**Table A.1: Added Specification Items in R23-11**

**Table A.2: Changed Specification Items in R23-11**

**Table A.3: Deleted Specification Items in R23-11**

33 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

Protocol

**References**

<span id="page-33-0"></span>[1] Requirements on Intrusion Detection System

<span id="page-33-1"></span>[2] Specification of Time Synchronization

<span id="page-33-2"></span>[3] Specification of I-PDU Multiplexer

<span id="page-33-3"></span>[4] Specification of FlexRay Interface

<span id="page-33-4"></span>[5] Specification of Socket Adaptor

<span id="page-33-5"></span>[6] System Template

AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

AUTOSAR\_AP\_SWS\_TimeSynchronization

AUTOSAR\_CP\_SWS\_IPDUMultiplexer

AUTOSAR\_CP\_SWS\_FlexRayInterface

AUTOSAR\_CP\_SWS\_SocketAdaptor

AUTOSAR\_CP\_TPS\_SystemTemplate

34 of 34 Document ID 981: AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

Protocol