**Document Title** Requirements on Data

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1068

2023-11-23 R23-11

2022-11-24 R22-11

Distribution Service

• Editorial changes

• Initial release

**Document Change History**

1 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-8-0) 9

[3.1 Acronyms](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2 Abbreviations](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Functional Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.1 Global data space](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Functional Requirements](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.1 General](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [\[FO\\_RS\\_Dds\\_00001\] DDS Compliance](#page-10-2) . . . . . . . . . . . . . . . . 11 [\[FO\\_RS\\_Dds\\_00002\] DDS standard serialization rules](#page-11-0) . . . . . . . . 12 [\[FO\\_RS\\_Dds\\_00004\] DDS payload serialization rules](#page-11-1) . . . . . . . . 12 [\[FO\\_RS\\_Dds\\_00005\] DDS Quality of Service](#page-12-0) . . . . . . . . . . . . . 13

[\[FO\\_RS\\_Dds\\_00006\] The DDS AUTOSAR components receive](#page-12-1)

[4.3 Non-Functional Requirements](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . 16

[5 Requirements Tracing](#page-16-0) 17

[6 References](#page-17-0) 18

[A Appendix](#page-18-0) 19

3 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

[\[FO\\_RS\\_Dds\\_00007\] Type Definition](#page-12-2) . . . . . . . . . . . . . . . . . . 13 [\[FO\\_RS\\_Dds\\_00008\] Customization](#page-13-0) . . . . . . . . . . . . . . . . . . 14 [4.2.2 Security](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [\[FO\\_RS\\_Dds\\_00009\] Security mechanism](#page-13-2) . . . . . . . . . . . . . . 14 [4.2.3 Safety](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [\[FO\\_RS\\_Dds\\_00010\] Safety mechanism](#page-13-4) . . . . . . . . . . . . . . . 14 [4.2.4 DDS-DCPS Configuration](#page-14-0) . . . . . . . . . . . . . . . . . . . . . 15 [\[FO\\_RS\\_Dds\\_00015\] Publish](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . 15 [\[FO\\_RS\\_Dds\\_00016\] Subscribe](#page-14-2) . . . . . . . . . . . . . . . . . . . . 15 [4.2.5 Requirements for unidirectional DDS communication](#page-14-3) . . . . . 15 [\[FO\\_RS\\_Dds\\_00017\] Transport protocol](#page-14-4) . . . . . . . . . . . . . . . . 15 [4.2.6 Requirements for DDSI-RTPS](#page-15-0) . . . . . . . . . . . . . . . . . . 16 [\[FO\\_RS\\_Dds\\_00019\] RTPS message encapsulation](#page-15-1) . . . . . . . . . 16 [\[FO\\_RS\\_Dds\\_00020\] RTPS message decapsulation](#page-15-2) . . . . . . . . . 16

[unserialized data](#page-12-1) . . . . . . . . . . . . . . . . . . . . . 13

[2.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Requirements Guideline](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2.1 Requirements quality](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2.2 Requirements identification](#page-6-2) . . . . . . . . . . . . . . . . . . . . 7 [2.2.3 Requirements status](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[B Change history of AUTOSAR traceable items](#page-19-0) 20

[lease R22-11](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [B.1.1 Added Requirements in R22-11](#page-19-2) . . . . . . . . . . . . . . . . . 20 [B.1.2 Changed Requirements in R22-11](#page-19-3) . . . . . . . . . . . . . . . . 20 [B.1.3 Deleted Requirements in R22-11](#page-19-4) . . . . . . . . . . . . . . . . . 20

[lease R23-11](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [B.2.1 Added Requirements in R23-11](#page-20-1) . . . . . . . . . . . . . . . . . 21 [B.2.2 Changed Requirements in R23-11](#page-20-2) . . . . . . . . . . . . . . . . 21 [B.2.3 Deleted Requirements in R23-11](#page-20-3) . . . . . . . . . . . . . . . . . 21

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-19-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-20-0)

4 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

This document specifies the requirements of the **Data Distribution Service (DDS)** [\[1\]](#page-17-1),

DDS is a middleware protocol and API standard for data-centric connectivity standardized by the Object Management Group (OMG), so every requirement would be directly

5 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

<span id="page-4-0"></span>**1 Scope of Document**

derived from the OMG standard.

A detailed list can be found on [4.2](#page-10-0)

which shall be supported by AUTOSAR CP and AP.

<span id="page-5-0"></span>**2 Conventions to be used**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

In requirements, the following specific semantics shall be used (based on the Internet

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

• **SHALL:** This word means that the definition is an absolute requirement of the

• **SHALL NOT:** This phrase means that the definition is an absolute prohibition of

• **MUST:** This word means that the definition is an absolute requirement of the

• **MUST NOT:** This phrase means that the definition is an absolute prohibition of

• **SHOULD:** This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• **SHOULD NOT:** This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• **MAY:** This word, or the adjective OPTIONAL, means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be

6 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

<span id="page-5-1"></span>**2.1 Document Conventions**

([\[2\]](#page-17-2)).

Traceability ([\[2\]](#page-17-2)).

Engineering Task Force IETF).

specification.

the specification.

different course.

this label.

document are to be interpreted as:

specification due to legal issues.

the specification due to legal constraints.

prepared to interoperate with another implementation, which does not include the

The functional requirements defined in this document have been grouped on the basis

• **General:** [ [4.2.1\]](#page-10-1) Different kind of requirements related to the DDS OMG standard

• **Security:** [ [4.2.2\]](#page-13-1) Requirements required to guarantee some degrees of Security.

• **Safety:** [ [4.2.3\]](#page-13-3) Requirements required to guarantee some degrees of Safety

• **DDS-DCPS Configuration:** [ [4.2.4\]](#page-14-0). Requirements stating the complaince with

• **Requirements for unidirectional DDS communication:** [ [4.2.5\]](#page-14-3). Requirement

• **DDSI-RTPS:** [ [4.2.6\]](#page-15-0). Requirements stating the compliance with OMG DDSI-

At current stage, all the requirements are in DRAFT status, till the document will be

7 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

option (except, of course, for the feature the option provides.)

of their functionality. The groups detailed in the next chapters are:

and to the introduction on AUTOSAR CP and AP architectures.

the Data-Centric Publisher/Subscriber communication paradigm.

<span id="page-6-0"></span>**2.2 Requirements Guideline**

according ISO-26262 [\[3\]](#page-17-3).

RTPS protocol [\[4\]](#page-17-4)

<span id="page-6-1"></span>**2.2.1 Requirements quality**

<span id="page-6-3"></span>**2.2.3 Requirements status**

accepted and incorporated

<span id="page-6-2"></span>**2.2.2 Requirements identification**

No content

No content

related to the used DDS transport protocol.

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

For acronyms and abbreviations refer to [\[5,](#page-17-5) AUTOSAR glossary].

8 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

<span id="page-7-1"></span>**3.1 Acronyms**

<span id="page-7-2"></span>**3.2 Abbreviations**

None

<span id="page-8-0"></span>**4 Requirements Specification**

<span id="page-8-1"></span>**4.1 Functional Overview**

datasharing across DDS domains.

<span id="page-8-2"></span>**4.1.1 Global data space**

structures, each identified by a topic and a type.

fication.

architecture.

This chapter describes all requirements driving the work to define the RS DDS Speci-

The **Data Distribution Service (DDS)** [\[1\]](#page-17-1) is a middleware protocol and API standard from the Object Management Group (OMG). It integrates the components of a system together, providing low-latency data connectivity,extreme reliability, and a scalable

The DDS Middleware is a software layer that abstracts the Application from the details of the operating system, network transport, and low-level data formats. Low-level details like data wire format, discovery, connections, reliability, protocols, transport se-

DDS provides QoS-controlled data sharing. Applications communicate by publishing and subscribing to Topics identified by their Topic name. Subscriptions can specify time and content filters and get only a subset of the data being published on the Topic. Different DDS Domains are completely independent from each other. There is no

DDS is uniquely data centric. Data centricity ensures that all messages include the contextual information an application needs to understand the data it receives. The essence of data centricity is that DDS knows what data it stores and controls how to share that data. Programmers using traditional message-centric middleware must write code that sends messages. Programmers using data-centric middleware write code that specifies how and when to share data and then directly share data values. Rather than managing all this complexity in the application (user) code, DDS directly

DDS relies on a Data model that is independent from the platform used. This model defines the global data space and specifies how Publishers and Subscribers refer to portions of this space. The data-model can be as simple as a set of unrelated data-

The topic provides an identifier that uniquely identifies some data items within the global data space. The type provides structural information needed to tell the middleware how to manipulate the data. The use of typed interfaces implies the need for a generation tool to translate type descriptions into appropriate interfaces and implementations that fill the gap between the typed interfaces and the generic middleware.

9 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

lection; QoS, security, etc. are managed by the middleware.

implements controlled, managed, secure data sharing for the user.

Following definitions maybe useful to better understand the meaning and the context

**Entity:** The basic object of DDS, almost all the others are specializations of this one.

**Publisher:** This object is responsible for data distribution. It may publish data of differ-

**DataWriter:** The application must use the DataWriter to communicate to a Publisher the existence and value of data-objects of a given type. When data-object values have been communicated to the Publisher through the appropriate data-writer, it is the Publisher's responsibility to perform the distribution (the Publisher will do this according

**Subscriber:** The Subscriber is responsible for receiving published data and making it available (according to the Subscriber's QoS) to the receiving application. It may

**DataReader:** The Subscriber uses a DataReader to provide to the application the

**Domain:** A domain is a distributed concept that links all the applications able to communicate with each other. It represents a communication plane: only the publishers

**Quality of Services (QoS):** QoS (Quality of Service) is a general concept that is used to specify the behavior of an entity. QoS is comprised of individual QoS policies (objects of type deriving from QosPolicy). Specific values for one or more QoS policies affecting

**Topic:** A topic corresponds to a single data type. Topic objects conceptually fit between publications and subscriptions. Publications must be known in such a way that subscriptions can refer to them unambiguously. A Topic is meant to fulfill that purpose: it associates a name (unique in the domain), a data-type, and QoS related to the data itself. In addition to the topic QoS, the QoS of the DataWriter associated with that Topic and the QoS of the Publisher associated to the DataWriter control the behavior on the publisher's side, while the corresponding Topic, DataReader, and Subscriber

10 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

to its own QoS, or the QoS attached to the corresponding data-writer.

receive and dispatch data of different specified types.

diverse entities may be grouped in QoS profiles.

QoS control the behavior on the subscriber's side.

and the subscribers attached to the same domain may interact.

received data of a specific type.

off all the requirements.

ent data types.

**Figure 4.1: The DDS logical view**

DDS is a **Data-Centric Publish Subscribe** [\[4\]](#page-17-4) protocol. This protocol defines the functionality used by an application to publish and subscribe to the values of data

• The publishing applications to identify the data objects they intend to publish, and then provide values for these objects (they use some Publishers/DataWriters

• The subscribing applications to identify which data objects they are interested in, and then access their data values (they use some Subscribers/DataReaders defined in the same DomainParticipants of the Publishers of which they want to

• The applications to define topics, to attach type information to the topics, to create publisher and subscriber entities, to attach QoS policies to all these entities and,

> The DDS components of AUTOSAR shall comply with the DDS Minimum Profile defined in [\[1\]](#page-17-1), the DDS Wire Interoperability protocol (DDSI-RTPS) defined in [\[4\]](#page-17-4), and the DDS-XTYPES Minimal Programming Interface and

Network Interoperability Profiles defined in [\[6\]](#page-17-6).

5

11 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

*Rationale:* Interoperability with other nodes implementing DDS

objects. It allows:

<span id="page-10-1"></span>**4.2.1 General**

*Description:*

defined in some DomainParticipant).

receive the data on the various topics).

<span id="page-10-2"></span>**[FO\_RS\_Dds\_00001]**{DRAFT} **DDS Compliance** d

<span id="page-10-0"></span>**4.2 Functional Requirements**

in summary, to make all these entities operate.

4

communication compatibility)

<span id="page-11-0"></span>**[FO\_RS\_Dds\_00002]**{DRAFT} **DDS standard serialization rules** d

*Rationale:* Interoperability with other nodes implementing DDS

based on ROS2)

*Description:* Data packets to be sent to the network shall be compliant with the DDS Interoperability Wire Protocol (DDSI-RTPS) defined in [\[4\]](#page-17-4)

OMG DDS Interoperability Wire Protocol [\[4\]](#page-17-4)

<span id="page-11-1"></span>**[FO\_RS\_Dds\_00004]**{DRAFT} **DDS payload serialization rules** d

serialization rules defined in [\[6\]](#page-17-6) *Rationale:* Interoperability with other nodes implementing DDS

based on ROS2)

based on ROS2)

DDS [\[6\]](#page-17-6)

• Intercommunications between different kinds of architectures (e.g: AP/CP

• Intercommunicate with simulators or ADAS systems based on DDS (e.g.

Interoperability Wire Protocol [\[4\]](#page-17-4) OMG Extensible and Dynamic Topic Types for

OMG Data Distribution Service protocol specification [\[1\]](#page-17-1) OMG DDS

• Intercommunications between different kinds of architectures

*Description:* The serialization of the payload shall be done according to the DDS standard

OMG Extensible and Dynamic Topic Types for DDS [\[6\]](#page-17-6)

12 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

• Intercommunications between different kinds of architectures

• Intercommunicate with simulators or ADAS systems based on DDS (e.g.

• Intercommunicate with simulators or ADAS systems based on DDS (e.g.

*Dependencies:* –

*AppliesTo:* FO, CP

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00280\)](#page-16-1)*

*Dependencies:* –

*AppliesTo:* FO, CP

c*[\(RS\\_Main\\_00280\)](#page-16-1)*

*Dependencies:* –

*AppliesTo:* FO, CP

c*[\(RS\\_Main\\_00280\)](#page-16-1)*

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

<span id="page-12-0"></span>**[FO\_RS\_Dds\_00005]**{DRAFT} **DDS Quality of Service** d

• Support on Safety

• Receive data at different rates • Time-sensitive Network Support

• Custom presentation order

*Rationale:* Leverage QoS policy features

format.

type it receives.

<span id="page-12-2"></span>**[FO\_RS\_Dds\_00007]**{DRAFT} **Type Definition** d

platform.

is in order.

*Dependencies:* –

*AppliesTo:* FO, CP

c*[\(RS\\_Main\\_00280\)](#page-16-1)*

*Use Case:*

*Supporting Material:*

**ized data** d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-16-1)*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-16-1)*

*AppliesTo:* FO, CP

*AppliesTo:* FO, CP

*Description:* The DDS components of AUTOSAR shall support DDS QoS policies

OMG Data Distribution Service protocol specification [\[1\]](#page-17-1)

<span id="page-12-1"></span>**[FO\_RS\_Dds\_00006]**{DRAFT} **The DDS AUTOSAR components receive unserial-**

OMG Data Distribution Service protocol specification [\[1\]](#page-17-1)

OMG Extensible and Dynamic Topic Types for DDS [\[6\]](#page-17-6)

13 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

In order to better integrate data-centric capabilities of DDS, the DDS components of AUTOSAR shall receive and produce data in unserialized

To exploit all DDS functionalities, the DDS components shall work with untransformed data. The DDS middleware shall be aware of application data

The DDS middleware shall define an unequivocal mapping of AUTOSAR and DDS types relevant in DDS communication, for each supported AUTOSAR

Application Software Components will deal exclusively with AUTOSAR APIs and type system, thus an internal mapping supporting data format consistency

<span id="page-13-0"></span>**[FO\_RS\_Dds\_00008]**{DRAFT} **Customization** d

*Dependencies:* – *Use Case:* –

*AppliesTo:* FO, CP

–

c*[\(RS\\_Main\\_00280,](#page-16-1) [RS\\_Main\\_00080\)](#page-16-2)*

*Supporting Material:*

<span id="page-13-1"></span>**4.2.2 Security**

*Description:*

*Supporting Material:*

<span id="page-13-3"></span>**4.2.3 Safety**

*Dependencies:* –

*AppliesTo:* FO, CP

c*[\(RS\\_Main\\_00010,](#page-16-5) [RS\\_Main\\_00030\)](#page-16-6)*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* FO, CP

c*[\(RS\\_Main\\_00510,](#page-16-3) [RS\\_Main\\_00514\)](#page-16-4)*

and specific QoS policy.

<span id="page-13-2"></span>**[FO\_RS\_Dds\_00009]**{DRAFT} **Security mechanism** d

data authentication.

<span id="page-13-4"></span>**[FO\_RS\_Dds\_00010]**{DRAFT} **Safety mechanism** d

ISO 26262 [\[3\]](#page-17-3)

*Description:* DDS shall allow customization of the DDS entities within the ECU.

*Rationale:* Because external and hybrid communication will be provided, the

*Description:* The DDS middleware shall support ISO26262-compliant E2E [\[8\]](#page-17-8) safety

14 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

*Rationale:* Because external and hybrid communication will be provided, the communication must incorporate safety mechanisms

*Use Case:* • Safe interoperability with other platforms in the vehicle

mechanisms, without breaking DDS and DDSI-RTPS specification compliance

communication must be secured

*Use Case:* • Secure interoperability with other platforms in the vehicle

OMG DDS Security Specification [\[7\]](#page-17-7)

*Rationale:* Interoperate with other DDS-based systems, adapting to their data architecture

The DDS middleware shall suppport and implement the DDSI-RTPS wire protocol extensions of DDS Security [\[7\]](#page-17-7) in order to guarantee data integrity and

<span id="page-14-0"></span>**4.2.4 DDS-DCPS Configuration**

*Rationale:* Send data

*AppliesTo:* FO, CP

*Use Case:* Send typed data

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-16-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-16-1)*

*Dependencies:* –

*AppliesTo:* FO, CP

c*[\(RS\\_Main\\_00230,](#page-16-7) [RS\\_Main\\_00280\)](#page-16-1)*

*Use Case:*

*Supporting Material:*

*AppliesTo:* FO, CP

*Supporting Material:*

*Supporting Material:*

<span id="page-14-1"></span>**[FO\_RS\_Dds\_00015]**{DRAFT} **Publish** d

<span id="page-14-2"></span>**[FO\_RS\_Dds\_00016]**{DRAFT} **Subscribe** d

*Rationale:* Receive typed data

*Use Case:* Receive specific data type

*Description:* The DDS AUTOSAR component shall permit to publish data on specific topics

OMG Data Distribution Service protocol specification [\[1\]](#page-17-1)

*Description:* The DDS AUTOSAR component shall permit to subscribe to specific topics

OMG Data Distribution Service protocol specification [\[1\]](#page-17-1)

*Description:* The AUTOSAR DDS component shall support different transport protocols

*Rationale:* The AUTOSAR DDS component is unaware of the transport protocol.

• DDS over UDP for time critical communications.

• Shared-memory for intra-ecu communications.

DDS Interoperability Wire Protocol ([\[4\]](#page-17-4), chapter 9)

• DDS over TCP for time-uncritical communication of large data.

15 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

<span id="page-14-3"></span>**4.2.5 Requirements for unidirectional DDS communication**

<span id="page-14-4"></span>**[FO\_RS\_Dds\_00017]**{DRAFT} **Transport protocol** d

underneath.

<span id="page-15-0"></span>**4.2.6 Requirements for DDSI-RTPS**

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-16-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-16-1)*

*AppliesTo:* FO, CP

*Supporting Material:*

None.

*AppliesTo:* FO, CP

*Supporting Material:*

messages

messages

<span id="page-15-3"></span>**4.3 Non-Functional Requirements**

*Use Case:* DDS intercommunication

–

*Use Case:* DDS intercommunication

–

<span id="page-15-1"></span>**[FO\_RS\_Dds\_00019]**{DRAFT} **RTPS message encapsulation** d

<span id="page-15-2"></span>**[FO\_RS\_Dds\_00020]**{DRAFT} **RTPS message decapsulation** d

*Rationale:* DDS intercommunicate by using RTPS messages

*Rationale:* DDS intercommunicate by using RTPS messages

*Description:* The DDS components of AUTOSAR shall encapsulate data into RTPS

*Description:* The DDS components of AUTOSAR shall decapsulate data from RTPS

16 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

[\[FO\\_RS\\_Dds\\_00001\]](#page-10-2) [\[FO\\_RS\\_Dds\\_00002\]](#page-11-0) [\[FO\\_RS\\_Dds\\_00004\]](#page-11-1) [\[FO\\_RS\\_Dds\\_00005\]](#page-12-0) [\[FO\\_RS\\_Dds\\_00006\]](#page-12-1) [\[FO\\_RS\\_Dds\\_00007\]](#page-12-2) [\[FO\\_RS\\_Dds\\_00008\]](#page-13-0) [\[FO\\_RS\\_Dds\\_00015\]](#page-14-1) [\[FO\\_RS\\_Dds\\_00016\]](#page-14-2) [\[FO\\_RS\\_Dds\\_00017\]](#page-14-4) [\[FO\\_RS\\_Dds\\_00019\]](#page-15-1) [\[FO\\_RS\\_Dds\\_00020\]](#page-15-2)

<span id="page-16-0"></span>**5 Requirements Tracing**

<span id="page-16-7"></span><span id="page-16-1"></span>**[RS\_Main\_00280]** Standardized Automotive

**Requirement Description Satisfied by**

Communication Protocols

<span id="page-16-6"></span><span id="page-16-5"></span><span id="page-16-2"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[FO\\_RS\\_Dds\\_00010\]](#page-13-4) **[RS\_Main\_00030]** Safety Related Process Support [\[FO\\_RS\\_Dds\\_00010\]](#page-13-4) **[RS\_Main\_00080]** Formal Description Language [\[FO\\_RS\\_Dds\\_00008\]](#page-13-0) **[RS\_Main\_00230]** Network Technology Support [\[FO\\_RS\\_Dds\\_00017\]](#page-14-4)

<span id="page-16-4"></span><span id="page-16-3"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[FO\\_RS\\_Dds\\_00009\]](#page-13-2) **[RS\_Main\_00514]** System Security Support [\[FO\\_RS\\_Dds\\_00009\]](#page-13-2)

of these.

The following table references the features specified in [\[9\]](#page-17-9) and links to the fulfillments

**Table 5.1: RequirementsTracing**

17 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

<span id="page-17-0"></span>**6 References**

<span id="page-17-1"></span>[1] Data Distribution Service (DDS), Version 1.4

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-17-4"></span>[4] DDS Interoperability Wire Protocol, Version 2.2 <http://www.omg.org/spec/DDSI-RTPS/2.2>

<https://www.omg.org/spec/DDS-XTypes/1.2>

<https://www.omg.org/spec/DDS-SECURITY/1.1>

<span id="page-17-3"></span>[3] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

<span id="page-17-6"></span>[6] Extensible and Dynamic Topic Types for DDS, Version 1.2

<span id="page-17-8"></span>[8] Specification of SW-C End-to-End Communication Protection Library

18 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

<http://www.omg.org/spec/DDS/1.4>

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_E2ELibrary

<span id="page-17-9"></span>[9] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-17-7"></span>[7] DDS Security, Version 1.1

<span id="page-17-2"></span>[2] Standardization Template

<https://www.iso.org>

<span id="page-17-5"></span>[5] Glossary

19 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

<span id="page-18-0"></span>**A Appendix**

No content

<span id="page-19-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**TOSAR Release R22-11**

<span id="page-19-2"></span>**B.1.1 Added Requirements in R22-11**

[\[FO\\_RS\\_Dds\\_00001\]](#page-10-2) DDS Compliance

[\[FO\\_RS\\_Dds\\_00007\]](#page-12-2) Type Definition [\[FO\\_RS\\_Dds\\_00008\]](#page-13-0) Customization

[\[FO\\_RS\\_Dds\\_00015\]](#page-14-1) Publish [\[FO\\_RS\\_Dds\\_00016\]](#page-14-2) Subscribe

[FO\_RS\_Dds\_-

none

none

[\[FO\\_RS\\_Dds\\_00005\]](#page-12-0) DDS Quality of Service

[\[FO\\_RS\\_Dds\\_00009\]](#page-13-2) Security mechanism [\[FO\\_RS\\_Dds\\_00010\]](#page-13-4) Safety mechanism

[\[FO\\_RS\\_Dds\\_00017\]](#page-14-4) Transport protocol

[\[FO\\_RS\\_Dds\\_00019\]](#page-15-1) RTPS message encapsulation [\[FO\\_RS\\_Dds\\_00020\]](#page-15-2) RTPS message decapsulation

<span id="page-19-3"></span>**B.1.2 Changed Requirements in R22-11**

<span id="page-19-4"></span>**B.1.3 Deleted Requirements in R22-11**

CONSTR\_00006] The DDS AUTOSAR components receive unserialized data

**Table B.1: Added Requirements in R22-11**

20 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

[\[FO\\_RS\\_Dds\\_00002\]](#page-11-0) DDS standard serialization rules [\[FO\\_RS\\_Dds\\_00004\]](#page-11-1) DDS payload serialization rules

**Number Heading**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-19-1"></span>**B.1 Traceable item history of this document according to AU-**

<span id="page-20-0"></span>**B.2 Traceable item history of this document according to AU-**

**Table B.2: Added Requirements in R23-11**

21 of 21 Document ID 1068: AUTOSAR\_FO\_RS\_DataDistributionService

[\[FO\\_RS\\_Dds\\_00006\]](#page-12-1) The DDS AUTOSAR components receive unserialized data

**TOSAR Release R23-11**

<span id="page-20-1"></span>**B.2.1 Added Requirements in R23-11**

[\[FO\\_RS\\_Dds\\_00001\]](#page-10-2) DDS Compliance

[\[FO\\_RS\\_Dds\\_00007\]](#page-12-2) Type Definition [\[FO\\_RS\\_Dds\\_00008\]](#page-13-0) Customization

[\[FO\\_RS\\_Dds\\_00015\]](#page-14-1) Publish [\[FO\\_RS\\_Dds\\_00016\]](#page-14-2) Subscribe

none

none

[\[FO\\_RS\\_Dds\\_00009\]](#page-13-2) Security mechanism [\[FO\\_RS\\_Dds\\_00010\]](#page-13-4) Safety mechanism

[\[FO\\_RS\\_Dds\\_00017\]](#page-14-4) Transport protocol

[\[FO\\_RS\\_Dds\\_00019\]](#page-15-1) RTPS message encapsulation [\[FO\\_RS\\_Dds\\_00020\]](#page-15-2) RTPS message decapsulation

<span id="page-20-2"></span>**B.2.2 Changed Requirements in R23-11**

<span id="page-20-3"></span>**B.2.3 Deleted Requirements in R23-11**

[\[FO\\_RS\\_Dds\\_00005\]](#page-12-0) DDS Quality of Service

[\[FO\\_RS\\_Dds\\_00002\]](#page-11-0) DDS standard serialization rules [\[FO\\_RS\\_Dds\\_00004\]](#page-11-1) DDS payload serialization rules

**Number Heading**