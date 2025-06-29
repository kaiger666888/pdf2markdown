**Document Title** Requirements on Data

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

**Part of Standard Release** R22-11

2022-11-24 R22-11

**Document Identification No** 1068

Distribution Service

**Document Change History**

1 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-0) 8

[3.1 Acronyms](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Abbreviations](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.1 Global data space](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.1 General](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [\[FO\\_RS\\_Dds\\_00001\] DDS Compliance](#page-9-2) . . . . . . . . . . . . . . . 10 [\[FO\\_RS\\_Dds\\_00002\] DDS standard serialization rules](#page-10-0) . . . . . . . 11 [\[FO\\_RS\\_Dds\\_00004\] DDS payload serialization rules](#page-10-1) . . . . . . . 11 [\[FO\\_RS\\_Dds\\_00005\] DDS Quality of Service](#page-10-2) . . . . . . . . . . . . 11

[\[FO\\_RS\\_Dds\\_CONSTR\\_00006\] The DDS AUTOSAR components](#page-11-0)

[4.3 Non-Functional Requirements](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . 15

[5 Requirements Tracing](#page-15-0) 16

[6 References](#page-16-0) 17

[A Appendix](#page-17-0) 18

3 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

[\[FO\\_RS\\_Dds\\_00007\] Type Definition](#page-11-1) . . . . . . . . . . . . . . . . . 12 [\[FO\\_RS\\_Dds\\_00008\] Customization](#page-11-2) . . . . . . . . . . . . . . . . . 12 [4.2.2 Security](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [\[FO\\_RS\\_Dds\\_00009\] Security mechanism](#page-12-1) . . . . . . . . . . . . . 13 [4.2.3 Safety](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [\[FO\\_RS\\_Dds\\_00010\] Safety mechanism](#page-12-3) . . . . . . . . . . . . . . 13 [4.2.4 DDS-DCPS Configuration](#page-13-0) . . . . . . . . . . . . . . . . . . . . 14 [\[FO\\_RS\\_Dds\\_00015\] Publish](#page-13-1) . . . . . . . . . . . . . . . . . . . . . 14 [\[FO\\_RS\\_Dds\\_00016\] Subscribe](#page-13-2) . . . . . . . . . . . . . . . . . . . 14 [4.2.5 Requirements for unidirectional DDS communication](#page-13-3) . . . . 14 [\[FO\\_RS\\_Dds\\_00017\] Transport protocol](#page-13-4) . . . . . . . . . . . . . . . 14 [4.2.6 Requirements for DDSI-RTPS](#page-14-0) . . . . . . . . . . . . . . . . . 15 [\[FO\\_RS\\_Dds\\_00019\] RTPS message encapsulation](#page-14-1) . . . . . . . . 15 [\[FO\\_RS\\_Dds\\_00020\] RTPS message decapsulation](#page-14-2) . . . . . . . . 15

[receive unserialized data](#page-11-0) . . . . . . . . . . . . . . . . 12

[2.1 Document Conventions](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Requirements Guideline](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2.1 Requirements quality](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . 6 [2.2.2 Requirements identification](#page-5-2) . . . . . . . . . . . . . . . . . . . 6 [2.2.3 Requirements status](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

This document specifies the requirements of the **Data Distribution Service (DDS)** [\[1\]](#page-16-1),

DDS is a middleware protocol and API standard for data-centric connectivity standardized by the Object Management Group (OMG), so every requirement would be directly

4 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

<span id="page-3-0"></span>**1 Scope of Document**

derived from the OMG standard.

A detailed list can be found on [4.2](#page-9-0)

which shall be supported by AUTOSAR CP and AP.

<span id="page-4-0"></span>**2 Conventions to be used**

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

5 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

<span id="page-4-1"></span>**2.1 Document Conventions**

([\[2\]](#page-16-2)).

Traceability ([\[2\]](#page-16-2)).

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

• **General:** [ [4.2.1\]](#page-9-1) Different kind of requirements related to the DDS OMG standard

• **Security:** [ [4.2.2\]](#page-12-0) Requirements required to guarantee some degrees of Security.

• **Safety:** [ [4.2.3\]](#page-12-2) Requirements required to guarantee some degrees of Safety

• **DDS-DCPS Configuration:** [ [4.2.4\]](#page-13-0). Requirements stating the complaince with

• **Requirements for unidirectional DDS communication:** [ [4.2.5\]](#page-13-3). Requirement

• **DDSI-RTPS:** [ [4.2.6\]](#page-14-0). Requirements stating the compliance with OMG DDSI-

At current stage, all the requirements are in DRAFT status, till the document will be

6 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

option (except, of course, for the feature the option provides.)

of their functionality. The groups detailed in the next chapters are:

and to the introduction on AUTOSAR CP and AP architectures.

the Data-Centric Publisher/Subscriber communication paradigm.

<span id="page-5-0"></span>**2.2 Requirements Guideline**

according ISO-26262 [\[3\]](#page-16-3).

RTPS protocol [\[4\]](#page-16-4)

<span id="page-5-1"></span>**2.2.1 Requirements quality**

<span id="page-5-3"></span>**2.2.3 Requirements status**

accepted and incorporated

<span id="page-5-2"></span>**2.2.2 Requirements identification**

No content

No content

related to the used DDS transport protocol.

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

For acronyms and abbreviations refer to [\[5,](#page-16-5) AUTOSAR glossary].

7 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

<span id="page-6-1"></span>**3.1 Acronyms**

<span id="page-6-2"></span>**3.2 Abbreviations**

None

<span id="page-7-0"></span>**4 Requirements Specification**

<span id="page-7-1"></span>**4.1 Functional Overview**

datasharing across DDS domains.

<span id="page-7-2"></span>**4.1.1 Global data space**

structures, each identified by a topic and a type.

fication.

architecture.

This chapter describes all requirements driving the work to define the RS DDS Speci-

The **Data Distribution Service (DDS)** [\[1\]](#page-16-1) is a middleware protocol and API standard from the Object Management Group (OMG). It integrates the components of a system together, providing low-latency data connectivity,extreme reliability, and a scalable

The DDS Middleware is a software layer that abstracts the Application from the details of the operating system, network transport, and low-level data formats. Low-level details like data wire format, discovery, connections, reliability, protocols, transport se-

DDS provides QoS-controlled data sharing. Applications communicate by publishing and subscribing to Topics identified by their Topic name. Subscriptions can specify time and content filters and get only a subset of the data being published on the Topic. Different DDS Domains are completely independent from each other. There is no

DDS is uniquely data centric. Data centricity ensures that all messages include the contextual information an application needs to understand the data it receives. The essence of data centricity is that DDS knows what data it stores and controls how to share that data. Programmers using traditional message-centric middleware must write code that sends messages. Programmers using data-centric middleware write code that specifies how and when to share data and then directly share data values. Rather than managing all this complexity in the application (user) code, DDS directly

DDS relies on a Data model that is independent from the platform used. This model defines the global data space and specifies how Publishers and Subscribers refer to portions of this space. The data-model can be as simple as a set of unrelated data-

The topic provides an identifier that uniquely identifies some data items within the global data space. The type provides structural information needed to tell the middleware how to manipulate the data. The use of typed interfaces implies the need for a generation tool to translate type descriptions into appropriate interfaces and implementations that fill the gap between the typed interfaces and the generic middleware.

8 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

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

9 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

to its own QoS, or the QoS attached to the corresponding data-writer.

receive and dispatch data of different specified types.

diverse entities may be grouped in QoS profiles.

QoS control the behavior on the subscriber's side.

and the subscribers attached to the same domain may interact.

received data of a specific type.

off all the requirements.

ent data types.

**Figure 4.1: The DDS logical view**

DDS is a **Data-Centric Publish Subscribe** [\[4\]](#page-16-4) protocol. This protocol defines the functionality used by an application to publish and subscribe to the values of data

• The publishing applications to identify the data objects they intend to publish, and then provide values for these objects (they use some Publishers/DataWriters

• The subscribing applications to identify which data objects they are interested in, and then access their data values (they use some Subscribers/DataReaders defined in the same DomainParticipants of the Publishers of which they want to

• The applications to define topics, to attach type information to the topics, to create publisher and subscriber entities, to attach QoS policies to all these entities and,

> The DDS components of AUTOSAR shall comply with the DDS Minimum Profile defined in [\[1\]](#page-16-1), the DDS Wire Interoperability protocol (DDSI-RTPS) defined in [\[4\]](#page-16-4), and the DDS-XTYPES Minimal Programming Interface and

Network Interoperability Profiles defined in [\[6\]](#page-16-6).

5

10 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

*Rationale:* Interoperability with other nodes implementing DDS

objects. It allows:

<span id="page-9-1"></span>**4.2.1 General**

*Description:*

defined in some DomainParticipant).

receive the data on the various topics).

<span id="page-9-2"></span>**[FO\_RS\_Dds\_00001]**{DRAFT} **DDS Compliance** d

<span id="page-9-0"></span>**4.2 Functional Requirements**

in summary, to make all these entities operate.

4

AP/CP communication compatibility)

*Description:* Data packets to be sent to the network shall be compliant with the DDS Interoperability Wire Protocol (DDSI-RTPS) defined in [\[4\]](#page-16-4)

based on ROS2)

<span id="page-10-0"></span>**[FO\_RS\_Dds\_00002]**{DRAFT} **DDS standard serialization rules** d

*Rationale:* Interoperability with other nodes implementing DDS

based on ROS2)

OMG DDS Interoperability Wire Protocol [\[4\]](#page-16-4)

*Description:* The serialization of the payload shall be done according to the DDS standard

OMG Extensible and Dynamic Topic Types for DDS [\[6\]](#page-16-6)

*Description:* The DDS components of AUTOSAR shall support DDS QoS policies

5

11 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

<span id="page-10-1"></span>**[FO\_RS\_Dds\_00004]**{DRAFT} **DDS payload serialization rules** d

serialization rules defined in [\[6\]](#page-16-6) *Rationale:* Interoperability with other nodes implementing DDS

based on ROS2)

<span id="page-10-2"></span>**[FO\_RS\_Dds\_00005]**{DRAFT} **DDS Quality of Service** d

*Rationale:* Leverage QoS policy features

DDS [\[6\]](#page-16-6)

• Intercommunications between different kinds of architectures (e.g:

OMG Data Distribution Service protocol specification [\[1\]](#page-16-1) OMG DDS

• Intercommunications between different kinds of architectures

• Intercommunications between different kinds of architectures

• Intercommunicate with simulators or ADAS systems based on DDS (e.g.

• Intercommunicate with simulators or ADAS systems based on DDS (e.g.

• Intercommunicate with simulators or ADAS systems based on DDS (e.g.

Interoperability Wire Protocol [\[4\]](#page-16-4) OMG Extensible and Dynamic Topic Types for

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00280\)](#page-15-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-15-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-15-1)*

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

4

OMG Data Distribution Service protocol specification [\[1\]](#page-16-1)

<span id="page-11-0"></span>**[FO\_RS\_Dds\_CONSTR\_00006]**{DRAFT} **The DDS AUTOSAR components receive**

OMG Data Distribution Service protocol specification [\[1\]](#page-16-1)

OMG Extensible and Dynamic Topic Types for DDS [\[6\]](#page-16-6)

*Rationale:* Interoperate with other DDS-based systems, adapting to their data architecture

5

12 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

*Description:* DDS shall allow customization of the DDS entities within the ECU.

In order to better integrate data-centric capabilities of DDS, the DDS components of AUTOSAR shall receive and produce data in unserialized

To exploit all DDS functionalities, the DDS components shall work with untransformed data. The DDS middleware shall be aware of application data

The DDS middleware shall define an unequivocal mapping of AUTOSAR and DDS types relevant in DDS communication, for each supported AUTOSAR

Application Software Components will deal exclusively with AUTOSAR APIs and type system, thus an internal mapping supporting data format consistency

• Receive data at different rates • Time-sensitive Network Support

• Custom presentation order

• Support on Safety

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c*[\(RS\\_Main\\_00280\)](#page-15-1)*

**unserialized data** d

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-15-1)*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-15-1)*

*Dependencies:* –

format.

type it receives.

<span id="page-11-1"></span>**[FO\_RS\_Dds\_00007]**{DRAFT} **Type Definition** d

platform.

is in order.

<span id="page-11-2"></span>**[FO\_RS\_Dds\_00008]**{DRAFT} **Customization** d

and specific QoS policy.

4

The DDS middleware shall suppport and implement the DDSI-RTPS wire protocol extensions of DDS Security [\[7\]](#page-16-7) in order to guarantee data integrity and

mechanisms, without breaking DDS and DDSI-RTPS specification compliance

*Use Case:* –

–

c*[\(RS\\_Main\\_00280,](#page-15-1) [RS\\_Main\\_00080\)](#page-15-2)*

c*[\(RS\\_Main\\_00510,](#page-15-3) [RS\\_Main\\_00514\)](#page-15-4)*

<span id="page-12-1"></span>**[FO\_RS\_Dds\_00009]**{DRAFT} **Security mechanism** d

data authentication.

<span id="page-12-3"></span>**[FO\_RS\_Dds\_00010]**{DRAFT} **Safety mechanism** d

ISO 26262 [\[3\]](#page-16-3)

c*[\(RS\\_Main\\_00010,](#page-15-5) [RS\\_Main\\_00030\)](#page-15-6)*

*Rationale:* Because external and hybrid communication will be provided, the

*Use Case:* • Secure interoperability with other platforms in the vehicle

*Description:* The DDS middleware shall support ISO26262-compliant E2E [\[8\]](#page-16-8) safety

13 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

*Rationale:* Because external and hybrid communication will be provided, the communication must incorporate safety mechanisms

*Use Case:* • Safe interoperability with other platforms in the vehicle

communication must be secured

OMG DDS Security Specification [\[7\]](#page-16-7)

*Supporting Material:*

<span id="page-12-0"></span>**4.2.2 Security**

*Description:*

*Supporting Material:*

<span id="page-12-2"></span>**4.2.3 Safety**

*Dependencies:* –

*Supporting Material:*

*Dependencies:* –

<span id="page-13-0"></span>**4.2.4 DDS-DCPS Configuration**

*Rationale:* Send data

*Use Case:* Send typed data

*Rationale:* Receive typed data

*Use Case:* Receive specific data type

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-15-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-15-1)*

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

<span id="page-13-1"></span>**[FO\_RS\_Dds\_00015]**{DRAFT} **Publish** d

<span id="page-13-2"></span>**[FO\_RS\_Dds\_00016]**{DRAFT} **Subscribe** d

*Description:* The DDS AUTOSAR component shall permit to publish data on specific topics

OMG Data Distribution Service protocol specification [\[1\]](#page-16-1)

*Description:* The DDS AUTOSAR component shall permit to subscribe to specific topics

OMG Data Distribution Service protocol specification [\[1\]](#page-16-1)

*Description:* The AUTOSAR DDS component shall support different transport protocols

• DDS over UDP for time critical communications.

• Shared-memory for intra-ecu communications.

14 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

• DDS over TCP for time-uncritical communication of large data.

*Rationale:* The AUTOSAR DDS component is unaware of the transport protocol.

DDS Interoperability Wire Protocol ([\[4\]](#page-16-4), chapter 9)

<span id="page-13-3"></span>**4.2.5 Requirements for unidirectional DDS communication**

<span id="page-13-4"></span>**[FO\_RS\_Dds\_00017]**{DRAFT} **Transport protocol** d

underneath.

c*[\(RS\\_Main\\_00230,](#page-15-7) [RS\\_Main\\_00280\)](#page-15-1)*

<span id="page-14-0"></span>**4.2.6 Requirements for DDSI-RTPS**

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-15-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-15-1)*

*Supporting Material:*

None.

*Supporting Material:*

messages

messages

<span id="page-14-3"></span>**4.3 Non-Functional Requirements**

*Use Case:* DDS intercommunication

–

*Use Case:* DDS intercommunication

–

<span id="page-14-1"></span>**[FO\_RS\_Dds\_00019]**{DRAFT} **RTPS message encapsulation** d

<span id="page-14-2"></span>**[FO\_RS\_Dds\_00020]**{DRAFT} **RTPS message decapsulation** d

*Rationale:* DDS intercommunicate by using RTPS messages

*Rationale:* DDS intercommunicate by using RTPS messages

*Description:* The DDS components of AUTOSAR shall encapsulate data into RTPS

*Description:* The DDS components of AUTOSAR shall decapsulate data from RTPS

15 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

[\[FO\\_RS\\_Dds\\_00001\]](#page-9-2) [\[FO\\_RS\\_Dds\\_00002\]](#page-10-0) [\[FO\\_RS\\_Dds\\_00004\]](#page-10-1) [\[FO\\_RS\\_Dds\\_00005\]](#page-10-2) [\[FO\\_RS\\_Dds\\_00007\]](#page-11-1) [\[FO\\_RS\\_Dds\\_00008\]](#page-11-2) [\[FO\\_RS\\_Dds\\_00015\]](#page-13-1) [\[FO\\_RS\\_Dds\\_00016\]](#page-13-2) [\[FO\\_RS\\_Dds\\_00017\]](#page-13-4) [\[FO\\_RS\\_Dds\\_00019\]](#page-14-1)

[\[FO\\_RS\\_Dds\\_00020\]](#page-14-2)

[\[FO\\_RS\\_Dds\\_CONSTR\\_00006\]](#page-11-0)

<span id="page-15-0"></span>**5 Requirements Tracing**

<span id="page-15-7"></span><span id="page-15-1"></span>**[RS\_Main\_00280]** Standardized Automotive

**Requirement Description Satisfied by**

Communication Protocols

<span id="page-15-6"></span><span id="page-15-5"></span><span id="page-15-2"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[FO\\_RS\\_Dds\\_00010\]](#page-12-3) **[RS\_Main\_00030]** Safety Related Process Support [\[FO\\_RS\\_Dds\\_00010\]](#page-12-3) **[RS\_Main\_00080]** Formal Description Language [\[FO\\_RS\\_Dds\\_00008\]](#page-11-2) **[RS\_Main\_00230]** Network Technology Support [\[FO\\_RS\\_Dds\\_00017\]](#page-13-4)

<span id="page-15-4"></span><span id="page-15-3"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[FO\\_RS\\_Dds\\_00009\]](#page-12-1) **[RS\_Main\_00514]** System Security Support [\[FO\\_RS\\_Dds\\_00009\]](#page-12-1)

of these.

The following table references the features specified in [\[9\]](#page-16-9) and links to the fulfillments

**Table 5.1: RequirementsTracing**

16 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

<span id="page-16-0"></span>**6 References**

<span id="page-16-1"></span>[1] Data Distribution Service (DDS), Version 1.4

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-16-4"></span>[4] DDS Interoperability Wire Protocol, Version 2.2 <http://www.omg.org/spec/DDSI-RTPS/2.2>

<https://www.omg.org/spec/DDS-XTypes/1.2>

<https://www.omg.org/spec/DDS-SECURITY/1.1>

<span id="page-16-3"></span>[3] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

<span id="page-16-6"></span>[6] Extensible and Dynamic Topic Types for DDS, Version 1.2

<span id="page-16-8"></span>[8] Specification of SW-C End-to-End Communication Protection Library

17 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

<http://www.omg.org/spec/DDS/1.4>

<span id="page-16-2"></span>[2] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-16-7"></span>[7] DDS Security, Version 1.1

AUTOSAR\_SWS\_E2ELibrary

AUTOSAR\_RS\_Features

<span id="page-16-9"></span>[9] Requirements on AUTOSAR Features

<http://www.iso.org>

<span id="page-16-5"></span>[5] Glossary

18 of 18 Document ID 1068: AUTOSAR\_RS\_DataDistributionService

<span id="page-17-0"></span>**A Appendix**

None.