• Improved explanations of protocol

• Corrections in frame size calculation

• Increased consistency between overview and detailed tables

Detection System Protocol

**Document Title** Specification of Intrusion

**Document Change History**

1 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

fields

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

**Document Identification No** 981

Protocol

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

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

[2.1 UC\\_0001 "Propagation of Qualified Security Events to the IdsR"](#page-6-1) . . . . 7

[3.1 Requirements Traceability](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Acronyms](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Abbreviations](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 IDS Message Format](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 IDS Protocol Overview](#page-11-0) . . . . . . . . . . . . . . . . . . . . . 12 [5.1.2 Endianess - Byte Order](#page-12-0) . . . . . . . . . . . . . . . . . . . . . 13 [5.1.3 Independence of communication interface](#page-12-1) . . . . . . . . . . 13 [5.1.4 IDS Event Frame](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.4.1 Protocol Version and Header](#page-13-0) . . . . . . . . . . . . . 14

> [5.1.4.1.1 Protocol Version](#page-13-1) . . . . . . . . . . . . . . . . . 14 [5.1.4.1.2 Protocol Header](#page-13-2) . . . . . . . . . . . . . . . . . 14

> [5.1.4.2.1 IdsM Instance ID](#page-14-1) . . . . . . . . . . . . . . . . . 15 [5.1.4.2.2 Sensor Instance ID](#page-14-2) . . . . . . . . . . . . . . . 15

> [5.1.5.1.1 Nanoseconds](#page-18-1) . . . . . . . . . . . . . . . . . . 19 [5.1.5.1.2 Seconds](#page-18-2) . . . . . . . . . . . . . . . . . . . . . 19

[5.1.4.2 IdsM Instance ID and Sensor Instance ID](#page-14-0) . . . . . . 15

[5.1.4.3 Event Definition ID](#page-15-0) . . . . . . . . . . . . . . . . . . . 16 [5.1.4.4 Count](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.1.4.5 Reserved](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.1.5 Timestamp](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.1.5.1 Timestamp AUTOSAR](#page-18-0) . . . . . . . . . . . . . . . . . 19

[5.1.5.2 Timestamp OEM](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [5.1.6 Context Data](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.1.6.1 Context Data - Size Long](#page-20-1) . . . . . . . . . . . . . . . 21 [5.1.6.2 Context Data - Size Short](#page-21-0) . . . . . . . . . . . . . . . 22 [5.1.7 Context Data Length Encoding](#page-21-1) . . . . . . . . . . . . . . . . . 22

3 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

[1.1 Protocol purpose and objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Applicability of the protocol](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Constraints and assumptions](#page-4-3) . . . . . . . . . . . . . . . . . . 5 [1.2.2 Limitations](#page-4-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.3 Dependencies](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.1 Dependencies to other protocol layers](#page-5-1) . . . . . . . . . . . . . 6 [1.3.2 Dependencies to other standards and norms](#page-5-2) . . . . . . . . . 6 [1.3.3 Dependencies to the Application Layer](#page-5-3) . . . . . . . . . . . . 6

**Table of Contents**

Protocol

[5.1.8 Signature](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.1.8.1 Signature Length](#page-22-1) . . . . . . . . . . . . . . . . . . . . 23 [5.1.8.2 Signature Data](#page-23-0) . . . . . . . . . . . . . . . . . . . . . 24 [5.1.9 IDS Message Separation](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [5.1.9.1 IDS Message Separation Header](#page-25-0) . . . . . . . . . . . 26 [5.1.9.2 IDS Message Separation Header ID](#page-25-1) . . . . . . . . . 26 [5.1.9.3 IDS Message Separation Header Length](#page-25-2) . . . . . . . 26 [5.1.10 PDU Type](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [5.1.11 Example of IDS Messages](#page-26-1) . . . . . . . . . . . . . . . . . . . 27 [5.1.11.1 Example IDS Message with Maximum Size](#page-26-2) . . . . . 27 [5.1.11.2 Example IDS Message with minimum size](#page-27-0) . . . . . . 28

[5.2 Message types](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [5.3 Services / Commands](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [5.4 Sequences \(lower layer\)](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [5.5 Error messages](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[6 Configuration parameters](#page-29-0) 30

[7 Protocol usage and guidelines](#page-30-0) 31

4 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

Protocol

<span id="page-4-0"></span>**1 Introduction and overview**

<span id="page-4-1"></span>**1.1 Protocol purpose and objectives**

<span id="page-4-2"></span>**1.2 Applicability of the protocol**

<span id="page-4-3"></span>**1.2.1 Constraints and assumptions**

limit for a complete individual **[QSEv](#page-8-3)** to 16 kByte.

<span id="page-4-4"></span>**1.2.2 Limitations**

This Protocol Requirements Specification defines the format, message sequences and

The document RS IntrusionDetectionSystem [\[1\]](#page-31-0) describes the elements of a distributed Intrusion Detection System (**[IDS](#page-9-1)**). Please see [\[1\]](#page-31-0) for an overview of the **[IDS](#page-9-1)** elements.

The **[PRS IDS](#page-8-2)** contributes to the **[IDS](#page-9-1)** by providing the protocol for the transmission of qualified security events (**[QSEv](#page-8-3)**) from an Intrusion Detection System Manager (**[IdsM](#page-9-2)**)

As described in [\[1\]](#page-31-0) **[QSEv](#page-8-3)** can be persisted locally on the **[ECU](#page-8-4)** where the security event was qualified. Alternatively a **[QSEv](#page-8-3)** can be send to the **[IdsR](#page-9-3)**. The **[IDS protocol](#page-8-5)**

The **[IDS protocol](#page-8-5)** supports a push-interface for **[QSEv](#page-8-3)**. The **[IdsM](#page-9-2)** instances push **[QSEv](#page-8-3)** which are configured accordingly to the **[IdsR](#page-9-3)**. A pull interface is not covered by this protocol. It could be realized by storing the QSEv locally in a appropriate component and then accessing the locally stored **[QSEv](#page-8-3)** via regular diagnostic interfaces.

There are no specific assumptions and constraints for using the **[IDS protocol](#page-8-5)**. It was designed to work for all bus system. The software stack must be able to send and

There is no limit defined for the context data size. The recommendation is to set the

5 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

receive **[I-PDUs](#page-9-4)**. The IdsM does not support the reception of QSEvs.

covers the sending of the **[QSEv](#page-8-3)** from the **[IdsM](#page-9-2)** instance to the **[IdsR](#page-9-3)** instance.

semantics of the AUTOSAR Protocol Intrusion Detection System (**[IDS](#page-9-1)**).

instance to an Intrusion Detection System Reporter (**[IdsR](#page-9-3)**) instance.

Protocol

<span id="page-5-0"></span>**1.3 Dependencies**

via the **[IDS protocol](#page-8-5)** .

if required for the **[SOC](#page-9-5)**.

<span id="page-5-1"></span>**1.3.1 Dependencies to other protocol layers**

<span id="page-5-2"></span>**1.3.2 Dependencies to other standards and norms**

<span id="page-5-3"></span>**1.3.3 Dependencies to the Application Layer**

components can issue security events by using **[API](#page-9-6)** of **[IdsM](#page-9-2)**.

**[IdsM](#page-9-2)** instances on the **[Classic Platform](#page-8-6)** use the **[PDU Router](#page-8-7)** to transmit **[QSEv](#page-8-3)**

The elements of the **[IDS protocol](#page-8-5)** can be mapped to the syslog format by the **[IdsR](#page-9-3)**

The **[IDS protocol](#page-8-5)** has no dependencies to the application layer. Application layer

6 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

Protocol

The AUTOSAR IDS architecture and functionality is described in [\[1\]](#page-31-0). Therefore this

instances to IdsR instance **Table 2.1: Usecases for IDS protocols**

<span id="page-6-1"></span>**2.1 UC\_0001 "Propagation of Qualified Security Events to the**

The main use case for the **[IDS protocol](#page-8-5)** is the propagation of Qualified Security Events **[QSEv](#page-8-3)** to the **[IdsR](#page-9-3)** in a way that is independent from the kind of **[ECU](#page-8-4)** or the used communication mechanism. **[IdsM](#page-9-2)** instances can be allocated to all nodes of the vehicle architecture that are security relevant. This decision is typically based on a security analysis of the vehicle E/E architecture. As a result an **[IdsM](#page-9-2)** instance can be connected to the **[IdsR](#page-9-3)** indirectly via a number of different bus systems as illustrated in

<span id="page-6-2"></span>**Figure 2.1: Use case for IDS protocol**

7 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

Transmission of qualified security events from IdsM

chapter is a brief summary of the use case for the protocol.

*ID Name Description*

of QSEv

**0001** Transmission

<span id="page-6-0"></span>**2 Use Cases**

**IdsR"**

[Figure](#page-6-2) [2.1.](#page-6-2)

Protocol

[\[PRS\\_Ids\\_00001\]](#page-10-4)

<span id="page-7-0"></span>**3 Protocol Requirements**

<span id="page-7-1"></span>**3.1 Requirements Traceability**

ification [\[1\]](#page-31-0) and links to the fulfillment of these.

<span id="page-7-2"></span>**[RS\_Ids\_00510]** The IdsM shall allow to transmit

QSEv to the IdsR

**Requirement Description Satisfied by**

<span id="page-7-5"></span>**[RS\_Ids\_00503]** Timestamp Sources [\[PRS\\_Ids\\_00404\]](#page-17-2)

<span id="page-7-6"></span>**[RS\_Ids\_00820]** IdsM Security Events [\[PRS\\_Ids\\_00720\]](#page-28-1)

The following tables reference the requirements specified in the IDS requirement spec-

<span id="page-7-3"></span>**[RS\_Ids\_00502]** Event Timestamps [\[PRS\\_Ids\\_00400\]](#page-10-2) [\[PRS\\_Ids\\_00401\]](#page-17-1)

<span id="page-7-4"></span>**[RS\_Ids\_00505]** Authenticity of QSEvs [\[PRS\\_Ids\\_00600\]](#page-10-3) [\[PRS\\_Ids\\_00601\]](#page-22-2)

8 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

Protocol

<span id="page-8-0"></span>**4 Definition of Terms and Acronyms**

<span id="page-8-10"></span>Adaptive Platform AUTOSAR Adaptive Platform

<span id="page-8-6"></span>Classic Platform AUTOSAR Classic Platform

the SEvs.

<span id="page-8-17"></span>Event Buffer Buffer to temporarily store the reported SEv.

<span id="page-8-16"></span><span id="page-8-14"></span>FlexRay An automotive network communication protocol. General Purpose I-Pdu General Purpose Interaction Layer Protocol Data Unit.

IDS.

tion.

IDS protocol.

<span id="page-8-11"></span>BSW Standardized AUTOSAR Software modules, which provides ba-

Context Data Relevant information to a SEv. It is optional data that provides a

<span id="page-8-18"></span>Context Data Buffer Buffer with variable sizes to fit to the needs of the context data of

<span id="page-8-4"></span>ECU Electronic Control Unit which provides functionalities in electronic

<span id="page-8-9"></span>Event Frame Main frame of IDS protocol which includes the basic information like the Security Event ID. Filter Chain A set of consecutive filters which is applied to security events.

Intrusion Detection System An Intrusion Detection System is a security control which detects and processes security events.

reported by security sensors.

I-PDU Multiplexer An AUTOSAR Basic Software module which specifies the proto-

<span id="page-8-15"></span><span id="page-8-7"></span>LIN Local Interconnect Network: serial communication bus to connect sensors and actuators. Protocol Data Unit Router An AUTOSAR component responsible for routing of messages

<span id="page-8-3"></span>Qualified Security Event (QSEv) Security events which pass their filter chain are regarded as

<span id="page-8-19"></span>Security Extract The Security Extract specifies which security events are handled

<span id="page-8-8"></span>Security Events Onboard security events are reported by BSW, CDD, SWC or

9 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

sic functionalities usually required in electronic control unit.

defined by the sensor and unknown to the IdsM module.

system of a car, e.g. brake system or window lifter.

The output are Qualified Security Events.

curity Events received from IdsM instances.

broader understanding of the security event (e.g. the corrupted data). The content and encoding of the context data is externally

The IDS protocol specifies the message format which is used by

The Intrusion Detection System Manager handles security events

The Intrusion Detection System Reporter handles Qualified Se-

col to multiplex multiple Pdus with one Protocol Control informa-

The specification document which describes all elements of the

Qualified Security Events and are sent to the configured sink.

independent from underlying communication network.

by IdsM instances and their configuration parameters.

other software components or applications to the IdsM.

Message which is send by the IdsM with the IDS protocol.

An automotive network communication protocol.

**Acronym Description:**

<span id="page-8-1"></span>**4.1 Acronyms**

ble Data-Rate

<span id="page-8-13"></span>Controller Area Network/Controller Area Network with Flexi-

<span id="page-8-5"></span>Intrusion Detection System pro-

<span id="page-8-12"></span>Intrusion Detection System

Intrusion Detection System

Intrusion Detection System Re-

<span id="page-8-2"></span>Protocol Requirement Specification Intrusion Detection System

tocol

Message

Manager

porter

Protocol

**Acronym Description:**

**Abbreviation Description:**

BSW Basic Software

<span id="page-9-10"></span>ID Identifier

ms Miliseconds

<span id="page-9-6"></span>AP AUTOSAR Adaptive Platform API Application Programming Interface

CAN FD Controller Area Network with Flexible Data-Rate

CAN Controller Area Network

CDD Complex Device Driver CP AUTOSAR Classic Platform ECU Electronic Control Unit

<span id="page-9-1"></span>IDS Intrusion Detection System

<span id="page-9-3"></span>LIN Local Interconnect Network

PDU Protocol Data Unit Router

QSEv Qualified Security Event

Sem Security Event Memory

SOC Security Operation Center SWC Software Component

<span id="page-9-12"></span>SecXT Security Extract SEv Security Event

<span id="page-9-4"></span><span id="page-9-2"></span>I-PDU Interaction Layer Protocol Data Unit IdsM Intrusion Detection System Manager IdsR Intrusion Detection System Reporter

<span id="page-9-11"></span><span id="page-9-7"></span>N-PDU Network Layer Protocol Data Unit OEM Original Equipment Manufacturer

<span id="page-9-9"></span>SIEM Security Incident and Event Management SOME/IP Scalable service-Oriented MiddlewarE over IP

Security Incident and Event

<span id="page-9-0"></span>**4.2 Abbreviations**

<span id="page-9-8"></span>Management

Security Event Memory A user defined diagnostic event memory which is independent

Security Sensors BSW, CDD, SWC or other software components or applications

<span id="page-9-5"></span>Security Operation Centre Security Operation Center is the Backend of the IDS in which

Socket Adapter Socket Adaptor is a Basic Software module of AUTOSAR which

level and socket based TCP/IP

**Table 4.1: Acronyms**

PRS IDS Protocol Requirement Specification Intrusion Detection System

**Table 4.2: Abbreviations**

10 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

data can be processed and analysed.

cidents to detect a threat. Sensor Reporting identity that informs the IdsM module about SEvs. It

from the primary diagnostic event memory.

which report security events to the IdsM.

Technology concept to collect, correlate and analyze security in-

can be a BSW module, a proprietary CDD or a SWC Application.

creates interface between Pdu-Based communication on service

Protocol

<span id="page-10-0"></span>**5 Protocol specification**

<span id="page-10-1"></span>**5.1 IDS Message Format**

c*()*

data.c*()*

**[QSEv](#page-8-3)**.

The IDS protocol is shown in [Figure](#page-10-5) [5.1.](#page-10-5)

<span id="page-10-4"></span>**[PRS\_Ids\_00001]** dThe main purpose of the **[IDS protocol](#page-8-5)** is the transmission of qualified security events (**[QSEv](#page-8-3)**) from an Intrusion Detection System Manager (**[IdsM](#page-9-2)**) instance to an Intrusion Detection System Reporter (**[IdsR](#page-9-3)**) instance.c*[\(RS\\_Ids\\_00510\)](#page-7-2)*

**Event Frame Timestamp Context Data Frame Signature Frame**

<span id="page-10-5"></span>**Figure 5.1: IDS Message including Signature**

**[PRS\_Ids\_00002]** dThe **[IDS protocol](#page-8-5)** consists of the standard Event Frame and up to three optional fields. It provides several options to send only minimal data of

Beside the extension with a timestamp or context data, there is also the option to secure the data transport by adding a signature to every **[QSEv](#page-8-3)**. The list below shows

All options can be configured or switched off independent from each other, so a subset

1. **[PRS\_Ids\_00003]** dStandard Qualified Security Event **[QSEv](#page-8-3)** without further

<span id="page-10-2"></span>2. **[PRS\_Ids\_00400]** dQualified Security Event **[QSEv](#page-8-3)** with *Timestamp*: If more precise timestamp is required in addition to the one provided for example by **[IdsR](#page-9-3)**.

This option must be set by corresponding configuration bit in the protocol header.c

This option must be set by corresponding configuration bit in the protocol header.c

This option must be set by corresponding configuration bit in the protocol header.c

11 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

<span id="page-10-3"></span>4. **[PRS\_Ids\_00600]** dQualified Security Event **[QSEv](#page-8-3)** with *Signature*: If more secure communication of security events is required a signature can be added to every

3. **[PRS\_Ids\_00500]** dQualified Security Event **[QSEv](#page-8-3)** with *Context Data*: The context data includes sensor specific information which are only forwarded to the

sink. **[IdsM](#page-9-2)** do not have knowledge on content or structure of this data.

Qualified Security Event **[QSEv](#page-8-3)** or to extend this data with more details.

The sensor or the **[IdsM](#page-9-2)** can add timestamp to every **[QSEv](#page-8-3)**.

examples of configurations and explains the options.

*[\(RS\\_Ids\\_00502\)](#page-7-3)* (refer to [5.1.5](#page-17-0) *Timestamp*)

*[\(RS\\_Ids\\_00505\)](#page-7-4)* (refer to [5.1.8](#page-22-0) *Signature*)

or combination of all options is possible.

*()* (refer to [5.1.6](#page-20-0) *Context Data*)

Protocol

1…(2^31)-1

In figure [Figure](#page-11-1) [5.2](#page-11-1) you can find an overview on all elements of the **[IDS protocol](#page-8-5)**.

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

12 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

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

**[PRS\_Ids\_00004]** dThe **[IDS protocol](#page-8-5)** uses big endianess as byte order also known as Motorola format. This is equal to the network byte order, e.g. used by ethernet. In the tables and descriptions of this section, the byte numbers increase in the same

**[PRS\_Ids\_00005]** dThe **[IDS protocol](#page-8-5)** is independent from the used hardware and the underlying communication interface (e.g. CAN, Ethernet, FlexRay). It is optimised to fit to standard CAN bus communication with the minimum required information on

<span id="page-12-3"></span>Event frame size: 8 Bytes

**Figure 5.3: IDS Event Frame**

**[PRS\_Ids\_00006]** dThe **[IDS](#page-9-1) [Event Frame](#page-8-9)** consists of 8 Byte as detailed above.c*()*

13 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

**Event Id**

**Event Definition ID**

**7 msb lsb 0 7 msb lsb 0**

**Event Frame Timestamp Context Data Frame Signature Frame**

**Event Frame T**

sequence as the bytes are transmitted in the **[IDS](#page-9-1)** message, starting from 0.

The bit numbers decrease, the **m**ost **s**ignificant **b**it (msb) of a byte being bit 7

The first byte is the **M**ost **S**ignifcant **B**yte (MSB), usually Byte 0

**[security event](#page-8-8)**. Also ethernet communication is applicable.c*()*

[Figure](#page-12-3) [5.3](#page-12-3) shows the **[Event Frame](#page-8-9)** of **[IDS protocol](#page-8-5)**.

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

**Protocol Header**

Timestamp

Signature

<span id="page-13-0"></span>**5.1.4.1 Protocol Version and Header**

<span id="page-13-1"></span>**5.1.4.1.1 Protocol Version**

• Bit[7..4] : 0-15

<span id="page-13-2"></span>**5.1.4.1.2 Protocol Header**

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

14 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

served

**Protocol Version** Re-

**[PRS\_Ids\_00008]** dThe version information of the IDS protocol:

Protocol

Context Data

**[PRS\_Ids\_00010]** dOnly if Timestamp, Context Data or Signature is available, the cor-

**[PRS\_Ids\_00011]** dReserved Bits should be preset with value 0. On receiver side

**[PRS\_Ids\_00012]** d[Table](#page-14-3) [5.2](#page-14-3) shows the combined element IdsM and Sensor Instance

**Byte 1 Byte 2**

**Table 5.2: IdsM Instance ID, Sensor Instance ID**

**[PRS\_Ids\_00013]** dUnique identifier of the **[IdsM](#page-9-2)** instance which sends the **[security](#page-8-8)**

Usually there is one **[IdsM](#page-9-2)** instance in one **[ECU](#page-8-4)**. In case of complex **[ECU](#page-8-4)** with Classic and Adaptive components, e.g. Multi Controller or Multi Partition devices it is possible that there are multiple **[IdsM](#page-9-2)**. One **[IdsM](#page-9-2)** in **[Classic Platform](#page-8-6)** and one **[IdsM](#page-9-2)** in **[Adaptive Platform](#page-8-10)**. In such a constellation both **[IdsM](#page-9-2)** must be configured with

**[PRS\_Ids\_00014]** dIdentifier to differentiate between multiple instances of same kind

e.g. Multiple CanDrv in one **[ECU](#page-8-4)** can issue "same" **[security event](#page-8-8)**. To differentiate

In case there is only one instance of the sensor in the configuration, the value of the

15 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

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

Context Data or Signature will never be transmitted with Length=0.c*()*

Note:

ID.c*()*

<span id="page-14-3"></span>**Bit 7**

**[event](#page-8-8)**.

**Bit 6**

**Bit 5**

<span id="page-14-1"></span>**5.1.4.2.1 IdsM Instance ID**

IdsM Instance ID range: 0-1023.

different IDS Instance ID. Formula for calculation:

of sensor module.

Note:

<span id="page-14-2"></span>**5.1.4.2.2 Sensor Instance ID**

Sensor Instance ID range: 0-63

these the Sensor Instance ID is used.

Sensor Instance ID shall be, by default, set to 0.

**Bit 4**

**Bit 3**

**Bit 2**

**Bit 1**

responding Protocol Header Bit is set to 1.

<span id="page-14-0"></span>**5.1.4.2 IdsM Instance ID and Sensor Instance ID**

those bits should be ignored.c*()*

Protocol

The Sensor Instance ID shall be set at configuration of the corresponding **[Basic](#page-8-11)**

**Byte 3 Byte 4** Event Definition ID **Table 5.3: Event Definition ID**

**[PRS\_Ids\_00015]** dThe Event Definition ID is a unique identifier of a **[security](#page-8-8)**

**[PRS\_Ids\_00016]** dIf a sensor generates multiple **[security events](#page-8-8)** of same kind it

**Byte 5 Byte 6** Count **Table 5.4: Count**

**[PRS\_Ids\_00018]** dThe count represents the number of **[IdsM](#page-9-2) [API](#page-9-6)** calls which result in the current **[Qualified Security Event](#page-8-3)**. When an event is created, its count is initialized to 1. However, filters like Event Aggregation may combine several events into a single one. The count of this event is set to the sum of the counts of all aggregated events. If the **[security event](#page-8-8)** is send by a smart sensor which already filters and preset the count value, this preset is just added to the count of **[IdsM](#page-9-2)**. So the final count

16 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

is the sum of the count of the sensor and the result of **[IdsM](#page-9-2)** processing.c*()*

**[PRS\_Ids\_00017]** dThe range for the Event Definition ID is split into three scopes:

1. AUTOSAR internal IDs: 0-0x7FFF (max. 32768 security events)

2. Customer specific IDs: 0x8000-0xFFFE (max. 32767 security events)

**[Software module](#page-8-11)**.

Formula for calculation:

<span id="page-15-0"></span>**5.1.4.3 Event Definition ID**

is called Event instance.c*()*

3. Invalid ID: 0xFFFF

<span id="page-15-3"></span>[Table](#page-15-3) [5.4](#page-15-3) shows the IDS element Count.

<span id="page-15-1"></span>**5.1.4.4 Count**

c*()*

Sensor Instance ID (6 Bits) = (BYTE2 & 0x3F)c*()*

<span id="page-15-2"></span>The Event Definition ID is shown in [Table](#page-15-2) [5.3.](#page-15-2)

**[event](#page-8-8)**. It describes the kind of a **[security event](#page-8-8)**.c*()*

Protocol

<span id="page-16-0"></span>**5.1.4.5 Reserved**

for future use.c*()*

Note:

<span id="page-16-1"></span>The Reserved byte is shown in [Table](#page-16-1) [5.5.](#page-16-1)

those bytes should be ignored.c*()*

**Byte 7** Reserved **Table 5.5: Reserved**

**[PRS\_Ids\_00019]** dThe Byte[7] of the **[Event Frame](#page-8-9)** of **[IDS protocol](#page-8-5)** is reserved

**[PRS\_Ids\_00020]** dReserved Bytes should be preset with value 0. On receiver side

17 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

Protocol

**Event Frame Timestamp Context Data Frame Signature Frame**

<span id="page-17-0"></span>**5.1.5 Timestamp**

**7 msb lsb 0**

Details on timestamp are shown in [Figure](#page-17-3) [5.4.](#page-17-3)

Bit 7 Bit 6 Bit 5 Bit .. **Source Nanoseconds**

with 64 Bits in total to fit into a single CAN frame.c*()*

• Bit[7]: Timestamp source

• Bit[6]: reserved

c*[\(RS\\_Ids\\_00503\)](#page-7-5)*

**Reserved**

tion.c*[\(RS\\_Ids\\_00502\)](#page-7-3)*

(first occurence).c*()*

**[Protocol](#page-8-5)**.

Byte 0 Byte 1 Byte 2 Byte 3 Byte 4 Byte 5 Byte 6 Byte 7

<span id="page-17-3"></span>Timestamp frame

**Figure 5.4: Timestamp**

<span id="page-17-1"></span>**[PRS\_Ids\_00401]** dThe **[IDS Protocol](#page-8-5)** provides Timestamp as a configurable op-

**[PRS\_Ids\_00402]** dIt is logged when **[security event](#page-8-8)** was detected the first time

**[PRS\_Ids\_00403]** dResolution in ms is required. The Timestamp shall be encoded

<span id="page-17-2"></span>**[PRS\_Ids\_00404]** dDifferent sources for Timestamp can be configured in the **[IDS](#page-8-5)**

18 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

0: AUTOSAR Standard CP: StbM - AP: ara::tsync

1: Auxiliary / OEM Specific timestamp

Bit 0

**Timestamp**

Protocol

**Timestamp**

**Table 5.6: Timestamp Source and Nanoseconds**

**Timestamp Byte 4 Byte 5 Byte 6 Byte 7** Seconds **Table 5.7: Timestamp Seconds**

**[PRS\_Ids\_00405]** dFor the **[IDS Protocol](#page-8-5)** AUTOSAR time format combines the

**[PRS\_Ids\_00406]** dFor nanoseconds only 30 Bits are required to encode 0..999 999

AUTOSAR Time Synchronisation Protocol (e.g. stbm in **[CP](#page-8-6)**) uses 32 Bits for nanoseconds. The truncation of nanoseconds for **[IDS Protocol](#page-8-5)** does not limit the resolution

**[PRS\_Ids\_00407]** dSeconds are encoded with 32 Bits which result in approximately

For details please refer to Time Synchronisation Protocol SWS-TimeSynchronisation

19 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

timestamps for nanoseconds with 30 Bits and seconds with 32 Bits.c*()*

Nanoseconds

<span id="page-18-0"></span>**5.1.5.1 Timestamp AUTOSAR**

Reserved

<span id="page-18-1"></span>**5.1.5.1.1 Nanoseconds**

999 ns = 10-9 seconds.c*()*

of the timestamp.

<span id="page-18-2"></span>**5.1.5.1.2 Seconds**

127 years resolution.c*()*

Note:

Note:

[\[2\]](#page-31-1)

Source

**Byte 0**

**Bit 7 Bit 6 Bit 5 .. 0**

Protocol

AUTOSAR FO R21-11

**Byte 1 Byte 2 Byte 3**

**Timestamp**

**Table 5.8: OEM Timestamp format**

**[PRS\_Ids\_00408]** d**[OEM](#page-9-7)** time source offers the option to use other time protocol. The length is limited to 63 Bits. An interface to **[OEM](#page-9-7)** application is required. Accuracy is

20 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

OEM Timestamp

<span id="page-19-0"></span>**5.1.5.2 Timestamp OEM**

Source

defined by **[OEM](#page-9-7)**.c*()*

**Byte 0**

**Bit 7 Bit 6 .. 0**

Protocol

AUTOSAR FO R21-11

**Byte 1 Byte 2 Byte 3**

Byte 4 Byte .. Byte .. Byte n

**Context Data**

**Event Frame Timestamp Context Data Frame Signature Frame**

**[PRS\_Ids\_00501]** dThe **[IDS protocol](#page-8-5)** provides an optional feature to enrich the standard security event transfered in the **[Event Frame](#page-8-9)** with more detailed information. Therefore context data can be added. It is a binary blob attached by the **[sensor](#page-9-8)**. These data includes specific detailed information about the security event which can be used by the **[SOC](#page-9-5)** for improved analysis of the security incident, e.g. a malformed

**[IdsM](#page-9-2)** has no knowledge of the content or structure of these data. Only the issuing

<span id="page-20-2"></span>Context Data frame

**Figure 5.5: Context Data Size Long**

**[PRS\_Ids\_00502]** dThe "Context Data Size Long" includes a 4 Bytes length field. Up

21 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

<span id="page-20-0"></span>**5.1.6 Context Data**

message detected by a communication sensor.

**[sensor](#page-9-8)** and the **[Backend](#page-9-5)** or **[SOC](#page-9-5)** knows it.c*()*

Byte 0 Byte 1 Byte 2 Byte 3

to 2<sup>31</sup>-1 context data bytes can be transmitted.c*()*

**Context Data Length**

<span id="page-20-1"></span>**5.1.6.1 Context Data - Size Long**

**7 msb lsb 0**

There are two variants of context data with different sizes:

[Figure](#page-20-2) [5.5](#page-20-2) shows the "Context Data Size Long" with 4 Bytes length field.

Protocol

Byte .. Byte .. Byte .. Byte n

<span id="page-21-0"></span>**5.1.6.2 Context Data - Size Short**

**Context Data Length**

> Length Format

**7 msb lsb 0**

Byte 0 Byte 1 Byte 2 Byte 3

length field for max. 127 Bytes context data.c*()*

<span id="page-21-1"></span>**5.1.7 Context Data Length Encoding**

• Context Data Byte[0] Bit[7]

1..(2<sup>31</sup>-1) Bytes

coded in 7 Bits (1 Byte) or 31 Bits (4 Bytes).c*()*

Bytes

In [Figure](#page-21-2) [5.6](#page-21-2) the alternative version "Context Data Size Short" is shown.

<span id="page-21-2"></span>Context Data frame

**Figure 5.6: Context Data Size Short**

**[PRS\_Ids\_00503]** dThe "Context Data Size Short" is the alternative version with 1 Byte

<span id="page-21-3"></span>**Context Data Byte 0 Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 5.9: Context Data**

Most Significant Bit (msb) of first byte Context Data (MSB) signals if the length is en-

22 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

**[PRS\_Ids\_00504]** dIn [Table](#page-21-3) [5.9](#page-21-3) the encoding of the Context Data Length is shown.

Context Data Length

0: 7 Bits length information encoded in Context Data Byte[0] Bit[0..6]: 1-127

1: 31 Bits Length Information encoded in Context Data Byte[0..3] Bit[0..30]:

**Context Data**

**Event Frame Timestamp Context Data Frame Signature Frame**

Protocol

<span id="page-22-2"></span>**[PRS\_Ids\_00601]** dThe **[IDS protocol](#page-8-5)** provides an optional feature to make the transmission of **[QSEv](#page-8-3)** more secure. A digital signature can be added to the **[IDS mes](#page-8-12)[sage](#page-8-12)**. It can be used to ensure authenticity as well as to prove integrity of signed messages from the **[IdsM](#page-9-2)** via all communication systems until reaching the **[Backend](#page-9-5)**

<span id="page-22-3"></span>Signature frame

**Figure 5.7: Signature**

23 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

Signature Length Byte[0..1]: Signature Length 1..65535

Byte 0 Byte 1 Byte 2 Byte 3 Byte 4 Byte .. Byte .. Byte n

**Event Frame Timestamp Context Data Frame Signature Frame**

<span id="page-22-0"></span>**5.1.8 Signature**

<span id="page-22-1"></span>**5.1.8.1 Signature Length**

**[PRS\_Ids\_00602]** d

c*()*

or **[SOC](#page-9-5)** (End2End-Security).c*[\(RS\\_Ids\\_00505\)](#page-7-4)*

[Figure](#page-22-3) [5.7](#page-22-3) shows the signature option of the **[IDS protocol](#page-8-5)**.

**Signature Length Signature Data**

• Signature Length is encoded in 2 Bytes:

Protocol

<span id="page-23-1"></span>**Signature Byte 2 Byte 3 Byte 4 Byte 5 Byte 5 Byte .. Byte .. Byte n** Signature Data **Table 5.10: Signature**

The cryptographic value of the Signature of **[security event](#page-8-8)** is calculated with the

24 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

The **[IDS protocol](#page-8-5)** does not prescribe any specific algorithm nor the format.c*()* (also refer to [5.1.4](#page-12-2) Event Frame, [5.1.5](#page-17-0) Timestamp and [5.1.6](#page-20-0) Context Data.)

[Table](#page-23-1) [5.10](#page-23-1) shows the signature data. **[PRS\_Ids\_00603]** d

• Signature Data Byte[2..65537]: Signature data

Event Frame + optional Timestamp + optional Context Data. Which kind of cryptoalgorithm is used, depends on the system.

<span id="page-23-0"></span>**5.1.8.2 Signature Data**

serialized data of:

Protocol

**[PRS\_Ids\_00800]** dOn ethernet the IDS Message Separation Header is mandatory. It is used to address **[IDS messages](#page-8-12)** unambiguously. In addition to the transmission of a single **[IDS message](#page-8-12)** via ethernet, multiple **[IDS messages](#page-8-12)** can be collected and sent

**[PRS\_Ids\_00801]** dAn unique ethernet port address should be used for **[IDS](#page-9-1)** commu-

**[PRS\_Ids\_00802]** d**[SOME/IP](#page-9-9)** and **[IDS](#page-9-1)** messages should not be mixed on same port

The **[IdsR](#page-9-3)** typically is connected via Ethernet. But as already mentioned also other automotive communication buses and protocols are supported. Regarding message

• **[CAN FD](#page-8-13)**: The I-Pdu-Multiplexer [\[3\]](#page-31-2) supports collecting of multiple **[IDS mes-](#page-8-12)**

• **[FlexRay](#page-8-14)**: The PDU Packing feature supports collecting of multiple **[IDS](#page-8-12)**

• **[CAN](#page-8-13)** (Standard): is transferred without IDS Message Separation Header.

25 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

For more details please refer to SWS FlexRay Interface [\[4\]](#page-31-3).

• **[LIN](#page-8-15)**: is transferred without IDS Message Separation Header.

**[sages](#page-8-12)** within one message. Because of the size restrictions on **[CAN](#page-8-13)** the I-Pdu-Multiplexer typically uses short header or no header option. Therefore the IDS Message Separation Header is normally not used on **[CAN](#page-8-13)** buses.

**[messages](#page-8-12)** within one message. It does not use separation headers but

as they can't be distinguished properly by the receiver.c*()*

separation header the following should be considered:

update bits to identify available parts.

<span id="page-24-0"></span>**5.1.9 IDS Message Separation**

within a single ethernet frame.c*()*

nication.c*()*

Note:

Protocol

Byte 4 Byte 5 Byte 6 Byte 7

<span id="page-25-0"></span>**5.1.9.1 IDS Message Separation Header**

Byte 0 Byte 1 Byte 2 Byte 3

<span id="page-25-1"></span>**5.1.9.2 IDS Message Separation Header ID**

of the Socket Adapter and I-PDU Multiplexer.

<span id="page-25-2"></span>**5.1.9.3 IDS Message Separation Header Length**

an arbitrary number, preferable 0.c*()*

Bytes). It is encoded in 4 bytes.

The possible range is:

**[PRS\_Ids\_00803]** d

endian byte order.c*()*

Note:

[Figure](#page-25-3) [5.8](#page-25-3) shows the IDS Message Separation Header.

**IDS Message**

**Separation Header IDS Message**

<span id="page-25-3"></span>IDS Message Separation Header frame size: 8 Bytes

**Figure 5.8: IDS Message Separation Header**

The IDS Message Separation Header consists of a 4 byte **[ID](#page-9-10)** field for unique identification at the receiver and a 4 byte length field specifying the data length. Both in big

**[PRS\_Ids\_00804]** dThe IDS Message Separation Header ID is encoded in 4 byte. It is

In AUTOSAR **[CP](#page-8-6)** the IDS Message Separation Header ID shall be set at configuration

**[PRS\_Ids\_00805]** dThe IDS Message Separation Header Length is calculated by adding IDS Message length and static IDS Message Separation Header Length (8

26 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

For details please refer to SWS-Socket Adaptor [\[5\]](#page-31-4) and SWS-IPDUMultiplexer [\[3\]](#page-31-2).

**Message ID Message Length**

Protocol

Message Length Byte[0..3]: 16.. 2.147.549.212 Bytes.c*()*

The maximum length depends on the configured options.

Header is used the totale size message is 2.147.549.212 Bytes.

figured.

Note:

Note:

AUTOSAR platforms:

<span id="page-26-0"></span>**5.1.10 PDU Type**

Event Frame: 8 Bytes Timestamp: 8 Bytes

Signature: 65535 Bytes

Signature Length Encoding: 2 Bytes

<span id="page-26-1"></span>**5.1.11 Example of IDS Messages**

The minimum length is 16 Bytes: IDS Message Separation Header (8 Bytes) plus minimal **[IDS message](#page-8-12)** which is the **[Event Frame](#page-8-9)** (8 Bytes) without any options con-

In case all options are configured with maximum size and the IDS Message Separation

• **[CP](#page-8-6)**: The IDS Message Separation Header corresponds to the **[N-PDU](#page-9-11)** mechanism which is supported by SocketAdaptor/I-PDU-Multiplexer [\[5\]](#page-31-4) / [\[3\]](#page-31-2).

• **[AP](#page-8-10)**: The IDS Message Separation Header must be generated by **[IdsM](#page-9-2)**.

In the **[CP](#page-8-6) [IDS protocol](#page-8-5)** uses **[GeneralPurposeIPdu](#page-8-16)** (Interaction Layer Protocol

Data Unit) of type **[IDS](#page-9-1)** for transmission of Qualified Security Event **[QSEv](#page-8-3)**.

**[PRS\_Ids\_00900]** dAll options of IDS protocol configured with maximum size:

IDS Message = 8 + 8 + 2.147.483.647 + 4 + 65535 + 2 = 2.147.549.204 Bytes

27 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

For details refer to System Template [\[6\]](#page-31-5), Chapter Communication.

<span id="page-26-2"></span>**5.1.11.1 Example IDS Message with Maximum Size**

• Option Timestamp AUTOSAR is configured.

• Option Context Data Size Long is configured.

Context Data Size Long: 2<sup>31</sup>-1 Bytes = 2.147.483.647 Bytes

• Option Signature is configured.

Context Data Size Long Length Encoding: 4 Bytes

For details please refer to [5.1.11.1](#page-26-2) Example IDS Message with Maximum Size.

Please also refer to [5.1.11.2](#page-27-0) Example IDS Message with Minimum Size.

Protocol

For CAN Bus:

For Ethernet:

Header:

4 Bytes = 2<sup>32</sup> = 4.294.967.296

Event Frame: 8 Bytes IDS Message = 8 Bytesc*()*

<span id="page-27-1"></span>**5.2 Message types**

Currently not used for **[IDS Protocol](#page-8-5)**.

Currently not used for **[IDS Protocol](#page-8-5)**.

<span id="page-27-3"></span>**5.4 Sequences (lower layer)**

Currently not used for **[IDS Protocol](#page-8-5)**.

<span id="page-27-2"></span>**5.3 Services / Commands**

standard automotive bus system!c*()*

Maximum message size with CAN TP = 2<sup>32</sup> -1 = 4.294.967.295

IDS Message Separation Header must be added with 8 Bytes:

Maximum Size which can be encoded with 4 Bytes for IDS Message Separation

This ensures that IDS messages with maximum size can be transfered via the

28 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

**[PRS\_Ids\_00901]** dNo option of IDS protocol is configured - minimal size:

Maximum IDS Message with IDS Separation Header: 8 Bytes + 2.147.549.204 Bytes = 2.147.549.212 Bytes

<span id="page-27-0"></span>**5.1.11.2 Example IDS Message with minimum size**

Protocol

<span id="page-28-0"></span>**5.5 Error messages**

process the event.

c*[\(RS\\_Ids\\_00820\)](#page-7-6)*

Note:

**[IDS protocol](#page-8-5)** do not send specific error messages.

available to store the context data.

refer to Security Extract Template [\[7\]](#page-31-6).

<span id="page-28-1"></span>**[PRS\_Ids\_00720]** dIn case of internal errors of the IdsM specific **[Qualified Security Events](#page-8-3)** are send to the configured sinks:

1. Security Event Buffer overflow: There are no more **[event buffers](#page-8-17)** available to

2. Context Data Buffer overflow: There are no more **[context data buffers](#page-8-18)**

The IDs for these events are derived from **[Security Extract](#page-8-19)** (**[SecXT](#page-9-12)**). For details

29 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

3. Traffic Limitation overflow: The current traffic exceeds a configured limit.

Protocol

<span id="page-29-0"></span>**6 Configuration parameters**

30 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

Currently not used for **[IDS Protocol](#page-8-5)**.

Protocol

<span id="page-30-0"></span>**7 Protocol usage and guidelines**

31 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

Currently not used for **[IDS Protocol](#page-8-5)**.

Protocol

**References**

<span id="page-31-0"></span>[1] Requirements on Intrusion Detection System AUTOSAR\_RS\_IntrusionDetectionSystem

AUTOSAR\_SWS\_TimeSynchronization

<span id="page-31-1"></span>[2] Specification of Time Synchronization

<span id="page-31-2"></span>[3] Specification of I-PDU Multiplexer AUTOSAR\_SWS\_IPDUMultiplexer

<span id="page-31-3"></span>[4] Specification of FlexRay Interface

<span id="page-31-4"></span>[5] Specification of Socket Adaptor

<span id="page-31-5"></span>[6] System Template

<span id="page-31-6"></span>[7] Security Extract Template

AUTOSAR\_SWS\_FlexRayInterface

AUTOSAR\_SWS\_SocketAdaptor

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_TPS\_SecurityExtractTemplate

32 of 32 Document ID 981: AUTOSAR\_PRS\_IntrusionDetectionSystem

Protocol