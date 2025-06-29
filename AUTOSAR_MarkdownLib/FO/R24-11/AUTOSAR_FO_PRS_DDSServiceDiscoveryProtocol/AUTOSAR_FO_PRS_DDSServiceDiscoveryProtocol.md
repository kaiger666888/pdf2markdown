**Document Title** Specification of DDS Service

**Document Change History**

1 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1111

2024-11-27 R24-11

Discovery Protocol

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and overview](#page-4-0) 5

[2 Use Cases](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Protocol Requirements](#page-8-0) 9

[5 Definition of terms and acronyms](#page-10-0) 11

[6 Protocol Specification](#page-11-0) 12

[7 Configuration parameters](#page-24-0) 25

[8 Protocol usage and guidelines](#page-25-0) 26

[A Appendix](#page-26-0) 27

[B Change history of AUTOSAR traceable items](#page-27-0) 28

3 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

[7.1 Service Discovery](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Requirements Traceability](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Acronyms and abbreviations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.2 Definition of terms](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[6.1 Introduction](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [6.2 Message format](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.3 Message types](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.4 Services / Commands](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.5 Sequences \(lower layer\)](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.6 Error messages](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.7 Service Discovery via Domain Participant USER\\_DATA QoS policy](#page-13-0) . . . 14 [6.7.1 Service Instance Advertising](#page-13-1) . . . . . . . . . . . . . . . . . . . 14 [6.7.2 Service Instance Discovery](#page-15-0) . . . . . . . . . . . . . . . . . . . . 16 [6.8 Service Discovery via Topic](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [6.8.1 Service Instance Advertising](#page-19-1) . . . . . . . . . . . . . . . . . . . 20 [6.8.2 Service Instance Discovery](#page-22-0) . . . . . . . . . . . . . . . . . . . . 23

[1.1 Protocol purpose and objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Applicability of the protocol](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Constraints and assumptions](#page-4-3) . . . . . . . . . . . . . . . . . . . 5 [1.2.2 Limitations](#page-4-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.3 Dependencies](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.1 Dependencies to other protocol layers](#page-5-1) . . . . . . . . . . . . . . 6 [1.3.2 Dependencies to other standards and norms](#page-5-2) . . . . . . . . . . 6 [1.3.3 Dependencies to the Application Layer](#page-5-3) . . . . . . . . . . . . . 6

**Contents**

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-27-1)

4 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

[lease R24-11](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [B.1.1 Added Specification Items in R24-11](#page-27-2) . . . . . . . . . . . . . . . 28 [B.1.2 Changed Specification Items in R24-11](#page-28-0) . . . . . . . . . . . . . 29 [B.1.3 Deleted Specification Items in R24-11](#page-28-1) . . . . . . . . . . . . . . 29

<span id="page-4-0"></span>**1 Introduction and overview**

<span id="page-4-1"></span>**1.1 Protocol purpose and objectives**

to advertise and discover Service Instances.

<span id="page-4-2"></span>**1.2 Applicability of the protocol**

• The AUTOSAR Classic Platform

• The AUTOSAR Adaptive Platform

<span id="page-4-3"></span>**1.2.1 Constraints and assumptions**

<span id="page-4-4"></span>**1.2.2 Limitations**

Not applicable.

description formats, QoS policies and APIs

stances by Applications.

discover Service Instances.

This protocol specification details the OMG <sup>R</sup> DDS <sup>R</sup> data types, QoS policies, sequences and semantics of the AUTOSAR Protocol for Service Discovery over DDS.

AUTOSAR platforms employ, among others, the Service-Oriented Architecture (SOA) communications paradigm. In SOA systems, Service Interfaces cohesively grouping Elements of various kinds are provided, required or both as Service In-

In this context, OMG <sup>R</sup> DDS <sup>R</sup> , as enabled by the Classic Platform Dds Basic Software Module and the Adaptive Platform DDS Network Binding, can be used to advertise and

This protocol defines how the OMG <sup>R</sup> DDS <sup>R</sup> middleware standard can be employed

This protocol applies to DDS Service Instance advertisement and discovery in:

• Non-AUTOSAR platforms targeting AUTOSAR interoperability

The following constraints and assumptions apply to the present document:

Service Interface advertisement and discovery processes

• The OMG <sup>R</sup> DDS <sup>R</sup> family of standards already define wire protocols, data type

• Conversely, in this document "protocols" are described in terms of OMG <sup>R</sup> DDS <sup>R</sup> API interactions, QoS policies configuration and data type definitions involved in

5 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

<span id="page-5-0"></span>**1.3 Dependencies**

DDS <sup>R</sup> protocol standards:

files defined in [\[2\]](#page-7-4)

files defined in [\[2\]](#page-7-4)

and profiles:

Not applicable.

<span id="page-5-1"></span>**1.3.1 Dependencies to other protocol layers**

<span id="page-5-2"></span>**1.3.2 Dependencies to other standards and norms**

• DDS Minimum Profile defined in [\[3\]](#page-7-5)

<span id="page-5-3"></span>**1.3.3 Dependencies to the Application Layer**

The protocols described in this document rely, indirectly, upon the following OMG <sup>R</sup>

• DDS-XTYPES Minimal Programming Interface and Network Interoperability Pro-

The protocols described in this document target the following OMG <sup>R</sup> DDS <sup>R</sup> standards

• DDS-XTYPES Minimal Programming Interface and Network Interoperability Pro-

6 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

• DDS Wire Interoperability protocol (DDSI-RTPS) defined in [\[1\]](#page-7-3)

• DDS Wire Interoperability protocol (DDSI-RTPS) defined in [\[1\]](#page-7-3)

An Application offers, and publishes samples of, an Instance of a Service Interface to other Applications in

An Application attempts discovery of an Instance of a Service Interface, possibly offered by other Applications

An Application binds against a discovered Instance of a Service Interface, offered by other Applications in the

A developer wants to design his applications without knowing who will receive the data or who is sending the desired data. Dynamic Service Discovery enables dynamic creation of communication paths during

<span id="page-6-0"></span>**2 Use Cases**

**UC\_001** Provide a

**UC\_002** Require a

**UC\_003** Consume a

**UC\_004** Flexible com-

*ID Name Description*

the network.

in the network.

network.

run-time.

7 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

Service

Servive

Service

munication paths

<span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-3"></span>[1] DDS Interoperability Wire Protocol, Version 2.2 <http://www.omg.org/spec/DDSI-RTPS/2.2>

<https://www.omg.org/spec/DDS-XTypes/1.2>

<span id="page-7-5"></span>[3] Data Distribution Service (DDS), Version 1.4

<http://www.omg.org/spec/DDS/1.4>

<https://www.omg.org/spec/IDL/4.2>

<span id="page-7-2"></span>**3.2 Related specification**

Not applicable.

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-7-4"></span>[2] Extensible and Dynamic Topic Types for DDS, Version 1.2

<span id="page-7-6"></span>[4] ISO/IEC C++ 2003 Language DDS PSM, Version 1.0 <https://www.omg.org/spec/DDS-PSM-Cxx/1.0>

8 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

<span id="page-7-7"></span>[5] Interface Definition Language (IDL), Version 4.2

[\[FO\\_PRS\\_DDSSD\\_00102\]](#page-14-0) [\[FO\\_PRS\\_DDSSD\\_00103\]](#page-15-1) [\[FO\\_PRS\\_DDSSD\\_00105\]](#page-15-2) [\[FO\\_PRS\\_DDSSD\\_00106\]](#page-16-0) [\[FO\\_PRS\\_DDSSD\\_00108\]](#page-17-0) [\[FO\\_PRS\\_DDSSD\\_00109\]](#page-17-1) [\[FO\\_PRS\\_DDSSD\\_00111\]](#page-18-0) [\[FO\\_PRS\\_DDSSD\\_00201\]](#page-19-2) [\[FO\\_PRS\\_DDSSD\\_00202\]](#page-20-0) [\[FO\\_PRS\\_DDSSD\\_00203\]](#page-21-0) [\[FO\\_PRS\\_DDSSD\\_00205\]](#page-22-1) [\[FO\\_PRS\\_DDSSD\\_00206\]](#page-22-2) [\[FO\\_PRS\\_DDSSD\\_00208\]](#page-23-0)

[\[FO\\_PRS\\_DDSSD\\_00102\]](#page-14-0) [\[FO\\_PRS\\_DDSSD\\_00103\]](#page-15-1) [\[FO\\_PRS\\_DDSSD\\_00105\]](#page-15-2) [\[FO\\_PRS\\_DDSSD\\_00106\]](#page-16-0) [\[FO\\_PRS\\_DDSSD\\_00108\]](#page-17-0) [\[FO\\_PRS\\_DDSSD\\_00109\]](#page-17-1) [\[FO\\_PRS\\_DDSSD\\_00111\]](#page-18-0) [\[FO\\_PRS\\_DDSSD\\_00202\]](#page-20-0) [\[FO\\_PRS\\_DDSSD\\_00205\]](#page-22-1)

[\[FO\\_PRS\\_DDSSD\\_00103\]](#page-15-1) [\[FO\\_PRS\\_DDSSD\\_00105\]](#page-15-2) [\[FO\\_PRS\\_DDSSD\\_00106\]](#page-16-0) [\[FO\\_PRS\\_DDSSD\\_00108\]](#page-17-0) [\[FO\\_PRS\\_DDSSD\\_00109\]](#page-17-1) [\[FO\\_PRS\\_DDSSD\\_00111\]](#page-18-0) [\[FO\\_PRS\\_DDSSD\\_00201\]](#page-19-2) [\[FO\\_PRS\\_DDSSD\\_00202\]](#page-20-0) [\[FO\\_PRS\\_DDSSD\\_00203\]](#page-21-0) [\[FO\\_PRS\\_DDSSD\\_00205\]](#page-22-1) [\[FO\\_PRS\\_DDSSD\\_00206\]](#page-22-2) [\[FO\\_PRS\\_DDSSD\\_00208\]](#page-23-0)

[\[FO\\_PRS\\_DDSSD\\_00202\]](#page-20-0)

Implementation of this protocol requires an OMG <sup>R</sup> DDS <sup>R</sup> middleware implementation

• DDS-XTYPES Minimal Programming Interface and Network Interoperability Pro-

• DDS Wire Interoperability protocol (DDSI-RTPS) defined in [\[1\]](#page-7-3)

<span id="page-8-0"></span>**4 Protocol Requirements**

• DDS Minimum Profile defined in [\[3\]](#page-7-5)

<span id="page-8-1"></span>**4.1 Requirements Traceability**

**Requirement Description Satisfied by**

<span id="page-8-2"></span>**[FO\_RS\_Dds\_00001]** DDS Compliance [\[FO\\_PRS\\_DDSSD\\_00101\]](#page-13-2)

<span id="page-8-3"></span>**[FO\_RS\_Dds\_00005]** DDS Quality of Service [\[FO\\_PRS\\_DDSSD\\_00101\]](#page-13-2)

<span id="page-8-6"></span><span id="page-8-4"></span>**[FO\_RS\_Dds\_00007]** Type Definition [\[FO\\_PRS\\_DDSSD\\_00202\]](#page-20-0) **[FO\_RS\_Dds\_00008]** Customization [\[FO\\_PRS\\_DDSSD\\_00102\]](#page-14-0)

<span id="page-8-5"></span>**[FO\_RS\_Dds\_00015]** Publish [\[FO\\_PRS\\_DDSSD\\_00201\]](#page-19-2)

5

9 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

files defined in [\[2\]](#page-7-4)

supporting:

4

**Table 4.1: Requirements Tracing**

10 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

**Requirement Description Satisfied by**

<span id="page-9-0"></span>**[FO\_RS\_Dds\_00016]** Subscribe [\[FO\\_PRS\\_DDSSD\\_00201\]](#page-19-2)

<span id="page-10-0"></span>**5 Definition of terms and acronyms**

<span id="page-10-1"></span>**5.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

QoS Quality of Service

XTYPES eXtensible Types

**Terms: Description:**

<span id="page-10-2"></span>**5.2 Definition of terms**

OMG Object Management Group

RTPS Real-Time Publish-Subscribe

DDSI Data Distribution Service Interoperability

Entity The base class for all other DDS Entities.

other.

<span id="page-10-7"></span>subscribed. Publisher Provides the actual dissemination of publications.

**Table 5.1: Acronyms and abbreviations used in the scope of this Document**

<span id="page-10-3"></span>DomainParticipant Represents the participation of the application on a communication plane that

<span id="page-10-5"></span>DataWriter Provides the application functionality to set the value of the data to be published

**Table 5.2: Definition of terms in the scope of this Document**

11 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

<span id="page-10-4"></span>Topic Reprepsents the most basic description of the data to be published and

<span id="page-10-8"></span>under a given Topic. Subscriber Provides the actual reception of the data resulting from its subscriptions. DataReader Provides the application with (1) functionality to declare the data it wishes to

<span id="page-10-9"></span><span id="page-10-6"></span>attached Subscriber. QoS Profile Grouping of QoS Policy values applicable to one or more DDS Entities.

isolates applications running on the same set of physical computers from each

receive (i.e., make a subscription) and (2) to access the data received by the

In AUTOSAR, two distinct Service Discovery Protocols are configured by [<DDSSer-](#page-24-2)

• The [DomainParticipant](#page-10-3) QoS -based discovery protocol that leverages the USER\_DATA QoS policy of DDS DomainParticipant Entities, assigning a purpose-specific format string to it as described in [6.7](#page-13-0) below. This approach is fast and nimble, since no additional DDS Entities beyond Domain Participants

• The [Topic](#page-10-4) -based discovery protocol that employs a purpose-specific [Topic](#page-10-4) of a well-defined type to distribute Service Instance announcements in a publish-subscribe, instance-based fashion, as descriped in [6.8](#page-19-0) below. This protocol, although more resource-demanding (DDS Entities down to a single [DataWriter](#page-10-5) need to be created for advertising, same for a [DataReader](#page-10-6) in discovery), enhances interoperability and enables advanced DDS features such as

In the scope of these protocols three distinct Resource Identification Mechanisms are configured by [<DDSServiceInstanceResourceIdentifierType>](#page-24-3), defining how Service Interfaces and their individual Instances (the "Resources") are uniquely

• The Partition -based mechanism, where DDS [Publisher](#page-10-7) and [Subscriber](#page-10-8) Entity PARTITION QoS policy is leveraged to isolate each Service Instance and their consumers into a uniquely named DDS Partition. De-facto choice in:

• The [Topic](#page-10-4) Prefix -based mechanism, where unique Service Instance Identifiers are included in all the DDS [Topic](#page-10-4) names conforming the Service In-

• The Instance -based mechanism, where in-band (i.e. included in AUTOSAR DDS Data Types) unique Service Instance Identifier Fields are used to uniquely

12 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

**–** [DomainParticipant](#page-10-3) QoS -based discovery protocol.

[viceInstanceDiscoveryType>](#page-24-2), and specified in the following sections:

need to be created to exercise discovery of Service Instances.

<span id="page-11-0"></span>**6 Protocol Specification**

persistence, routing and durability.

But also available in:

terface. Available in:

instantiated and addressable with a particular DDS Domain:

**–** [Topic](#page-10-4) -based discovery protocol.

**–** [Topic](#page-10-4) -based discovery protocol.

**–** [Topic](#page-10-4) -based discovery protocol.

identify different Service Instances. Available in:

<span id="page-11-1"></span>**6.1 Introduction**

<span id="page-12-0"></span>**6.2 Message format**

<span id="page-12-1"></span>**6.3 Message types**

Not applicable.

<span id="page-12-2"></span>**6.4 Services / Commands**

<span id="page-12-3"></span>**6.5 Sequences (lower layer)**

<span id="page-12-4"></span>**6.6 Error messages**

Message format is defined by the OMG <sup>R</sup> DDSI-RTPS standard ([\[1\]](#page-7-3)).

Message types are defined by the OMG <sup>R</sup> DDSI-RTPS standard ([\[1\]](#page-7-3)).

Sequences are defined by the OMG <sup>R</sup> DDS <sup>R</sup> standard ([\[3\]](#page-7-5)).

Error messages are defined by the OMG <sup>R</sup> DDSI-RTPS standard ([\[1\]](#page-7-3)).

13 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

<span id="page-13-0"></span>**6.7 Service Discovery via Domain Participant USER\_DATA QoS**

To advertise a Service Instance, the following operations have to be performed:

DDS [DomainParticipant](#page-10-3)'s USER\_DATA QoS policy.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00005](#page-8-3)

Entity found shall be assigned to the Service Instance[1](#page-13-3)

and assigned to the Service Instance.

shall contain the following partition name:

Where:

[file](#page-10-9).

face.

ara.com://services/<svcId>\_<svcInId>

• [\[FO\\_PRS\\_DDSSD\\_00101\]](#page-13-2) Assigning a DDS [DomainParticipant](#page-10-3) Entity to a

• [\[FO\\_PRS\\_DDSSD\\_00102\]](#page-14-0) Adding the Service Interface Identifier, Service Instance Identifier, and Service Interface Contract Versions to the

<span id="page-13-2"></span>**[FO\_PRS\_DDSSD\_00101] Assigning a DDS [DomainParticipant](#page-10-3) Entity to a**

dOne or more Service Instances enter a particular DDS Domain, as configured by [<DDSServiceInstanceDomainID>](#page-24-4), through DDS [DomainParticipant](#page-10-3) Entities. Different Service Instances in the same address space and DDS Domain may share the same DDS [DomainParticipant](#page-10-3) Entity, as long as they use the same

Before creating a new DDS [DomainParticipant](#page-10-3) Entity, existing DDS [DomainPar](#page-10-3)[ticipant](#page-10-3) Entities in the current process that match the configuration criteria specified above shall be looked up. If the search is successful, the DDS [DomainParticipant](#page-10-3)

[DomainParticipant](#page-10-3) Entity shall be created according to the desired configuration

Once a suitable DDS [DomainParticipant](#page-10-3) Entity has either been created for, or assigned to, the Service Instance, one DDS [Publisher](#page-10-7) Entity and one DDS [Subscriber](#page-10-8) Entity to enclose all DDS [DataWriter](#page-10-5) and [DataReader](#page-10-6) Entities associated with the Service Instance shall be created. If the Partition-based Resource Identification Mechanism is employed (see this chapter's Introduction above), the PAR-TITION QoS of both the newly created DDS [Publisher](#page-10-7) and [Subscriber](#page-10-8) Entities

**<svcId>** is the value of [<DDSServiceInterfaceID>](#page-24-6) for the Service Inter-

<span id="page-13-3"></span><sup>1</sup>These rules ensure the creation of only one DomainParticipant for a given Domain and [QoS Pro-](#page-10-9)

14 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

DDS [QoS Profile](#page-10-9), as configured by [<DDSServiceInstanceQosProfile>](#page-24-5).

**policy**

**Service Instance**

*Status:* DRAFT

<span id="page-13-1"></span>**6.7.1 Service Instance Advertising**

Service Instance.

AUTOSAR FO R24-11

; otherwise, a new DDS

**<svcInId>** is the stringified value of [<DDSServiceInstanceID>](#page-24-7) for the Service

DDS [Publisher](#page-10-7) and [Subscriber](#page-10-8) Entities may be reused across differnet elements of Discovery and Service Instances; therefore, they shall not be removed until the

<span id="page-14-0"></span>**[FO\_PRS\_DDSSD\_00102] Adding Service Interface Identifier, Service Instance Identifier, and Service Interface Contract Versions to the DDS Do-**

dService advertisement shall configure the USER\_DATA QoS Policy of the DDS [DomainParticipant](#page-10-3) Entity associated with the Service Instance to propagate Service Interface Identifiers, Service Instance Identifiers, and Service Interface Contract Versions, using the native DDS discovery mechanisms

The USER\_DATA QoS Policy inserts a user-defined value into the DDS [DomainPar](#page-10-3)[ticipant](#page-10-3) Entity's Participant Announcement messages. This information shall be used by proxies and native DDS applications to identify a DDS [DomainPartici](#page-10-3)[pant](#page-10-3) as an "AUTOSAR DDS DomainParticipant" that hosts one or more Service

Service Interface Identifiers, Service Instance Identifiers, and Service Interface Contract Versions shall be encoded in the USER\_DATA QoS Policy in

ara.com://services/<svcId>\_<svcInId>-<svcMajVersion>.<svcMinVersion>

**<svcId>** is the value of [<DDSServiceInterfaceID>](#page-24-6) for the Service Inter-

**<svcInId>** is the stringified value of [<DDSServiceInstanceID>](#page-24-7) for the Service

**<svcMajVersion>** is the stringified value of [<DDSInterfaceMajorVersion>](#page-24-8) for

**<svcMinVersion>** is the stringified value of [<DDSInterfaceMinorVersion>](#page-24-9) for

Because a DDS [DomainParticipant](#page-10-3) Entity may host one or more Service Instances (as noted in [\[FO\\_PRS\\_DDSSD\\_00101\]](#page-13-2) above), the syntax specified above allows appending one or more <svcId>\_<svcInId>-<svcMajVersion>.

15 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

[&<svcId>\_<svcInId>-<svcMajVersion>.<svcMinVersion>]\*

<svcMinVersion> tuples to the USER\_DATA QoS Policy value:

enclosing DDS [DomainParticipant](#page-10-3) Entity being prepared for release.c

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00005,](#page-8-3) [FO\\_RS\\_Dds\\_00008](#page-8-4)

Instance.

**mainParticipant's USER\_DATA QoS Policy**

string format according to the following pattern:

*Status:* DRAFT

defined in [\[1\]](#page-7-3).

Instances.

Where:

face.

Instance.

the Service Interface.

the Service Interface.

• If USER\_DATA QoS policy value is empty, it shall be set to "ara.com://services/<svcId>\_<svcInId>-<svcMajVersion>.<svcMinVersion>".

• Otherwise, if USER\_DATA QoS value is not empty, the Service Interface, Instance Identifiers and Contract Versions shall be appended to the current value preceded by an ampersand symbol (i.e., "&<svcId>\_<svcInId>-<svcMa-

<span id="page-15-1"></span>**[FO\_PRS\_DDSSD\_00103] Stoping advertisement of a Service Instance**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00005,](#page-8-3) [FO\\_RS\\_Dds\\_00008](#page-8-4)

Entities specifically set up for the Service Instance Partition.

dWhen instructed to stop advertising a Service Instance, the following operations

• Remove the appropriate Service Interface, Service Instance Identifiers and Service Contract Versions from the USER\_DATA QoS Policy of the DDS [DomainParticipant](#page-10-3) Entity hosting Service Instance being no longer ad-

• Release the Service Instance -specific DDS [Publisher](#page-10-7) and [Subscriber](#page-10-8)

When instructed to discover Service Instances, the following operations have to

• [\[FO\\_PRS\\_DDSSD\\_00105\]](#page-15-2) Finding a DDS [DomainParticipant](#page-10-3) Entity suitable

• [\[FO\\_PRS\\_DDSSD\\_00106\]](#page-16-0) Discovering remote Service Instances in DDS

<span id="page-15-2"></span>**[FO\_PRS\_DDSSD\_00105] Finding a DDS [DomainParticipant](#page-10-3) Entity suitable for**

dA DDS [DomainParticipant](#page-10-3) Entity capable of discovering and communicating with other DDS [DomainParticipant](#page-10-3) Entities shall be assigned for Service Instance

16 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00005,](#page-8-3) [FO\\_RS\\_Dds\\_00008](#page-8-4)

jVersion>.<svcMinVersion>").

*Status:* DRAFT

<span id="page-15-0"></span>**6.7.2 Service Instance Discovery**

for performing client-side operations.

[DomainParticipant](#page-10-3) Entities.

**performing client-side operations** *Status:* DRAFT

shall be performed:

vertised.

be performed:

Discovery:

c

c

• If an existing DDS [DomainParticipant](#page-10-3) Entity exists in the same address space matching configured DDS Domain ID ([<DDSServiceInstanceDo](#page-24-4)[mainID>](#page-24-4)) and QoS profile ([<DDSServiceInstanceQosProfile>](#page-24-5)), it may be

• A new DDS [DomainParticipant](#page-10-3) Entity shall be created otherwise.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00005,](#page-8-3) [FO\\_RS\\_Dds\\_00008](#page-8-4)

assigned to Service Instances (see [\[FO\\_PRS\\_DDSSD\\_00105\]](#page-15-2)).

Please refer to [\[FO\\_PRS\\_DDSSD\\_00101\]](#page-13-2) for additional details on creating/assigning

<span id="page-16-0"></span>**[FO\_PRS\_DDSSD\_00106] Discovering remote Service Instances in DDS [Do-](#page-10-3)**

dDDS [DomainParticipant](#page-10-3) Entities created or assigned in the context of Service Instance Discovery are responsible for discovering remote [DomainParticipant](#page-10-3)s

To retrieve the list of discovered Service Instances, the list of remote DDS [Do](#page-10-3)[mainParticipant](#page-10-3) Entities a local DDS [DomainParticipant](#page-10-3) Entity has discovered so far shall be iterated. This shall be done by calling read() on the DDS [DomainPar](#page-10-3)[ticipant](#page-10-3) Entity's built-in DDS [DataReader](#page-10-6) Entity for the DCPSParticipant Topic. DCPSParticipant is a standard DDS Topic defined in [\[1\]](#page-7-3) that DDS [DomainPar](#page-10-3)[ticipant](#page-10-3) Entities use to inform other DDS [DomainParticipant](#page-10-3) Entities of their

Among other things, DCPSParticipant Topics propagate the DDS [DomainPartic](#page-10-3)[ipant](#page-10-3) Entity's USER\_DATA QoS policy value, providing all the necessary information to identify remote AUTOSAR DDS [DomainParticipant](#page-10-3) Entities and the Service

The content of the USER\_DATA QoS policy value of each remote DDS [Do](#page-10-3)[mainParticipant](#page-10-3) Entity shall be parsed according to the patterns described in [\[FO\\_PRS\\_DDSSD\\_00102\]](#page-14-0), looking for Service Instance entries matching desired Service Interface Identifier, Service Instance Identifier and Service Interface

When instructed to start a continuous Service Instance search, the following op-

• [\[FO\\_PRS\\_DDSSD\\_00105\]](#page-15-2) Finding a DDS [DomainParticipant](#page-10-3) Entity suitable

• [\[FO\\_PRS\\_DDSSD\\_00108\]](#page-17-0) Defining a DDS Built-in [DomainParticipant](#page-10-3)

• [\[FO\\_PRS\\_DDSSD\\_00109\]](#page-17-1) Binding a DDS BuiltinParticipantListener to

17 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

reused.

DDS [DomainParticipant](#page-10-3) Entity.c

**[mainParticipant](#page-10-3) Entities** *Status:* DRAFT

presence in the network.

Instances they contain.

Contract Version criteria.c

erations have to be performed:

[Topic](#page-10-4) Listener.

for performing client-side operations.

a DDS [DomainParticipant](#page-10-3) Entity.

<span id="page-17-0"></span>**[FO\_PRS\_DDSSD\_00108] Defining a DDS BuiltinParticipantListener**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00005,](#page-8-3) [FO\\_RS\\_Dds\\_00008](#page-8-4)

dAn DDS Built-in [DomainParticipant](#page-10-3) [Topic](#page-10-4) Listener to handle notifications whenever a remote DDS [DomainParticipant](#page-10-3) Entity is discovered shall be defined. This DDS Built-in [DomainParticipant](#page-10-3) [Topic](#page-10-4) Listener implementation shall derive from the standard DataReaderListener class [\[3\]](#page-7-5), specifying that the data type of the samples to be handled is ParticipantBuiltinTopicData—the data type associated with the built-in DDS [DataReader](#page-10-6) for samples of DCPSParticipant

The DDS Built-in [DomainParticipant](#page-10-3) [Topic](#page-10-4) Listener shall implement the follow-

[Participant](#page-10-3) Entity according to [\[FO\\_PRS\\_DDSSD\\_00106\]](#page-16-0).

<span id="page-17-1"></span>**[FO\_PRS\_DDSSD\_00109] Binding a BuiltinParticipantListener to a DDS [Domain-](#page-10-3)**

dTo bind a DDS Built-in [DomainParticipant](#page-10-3) [Topic](#page-10-4) Listener to a DDS [Do](#page-10-3)[mainParticipant](#page-10-3) Entity, a new DDS Built-in [DomainParticipant](#page-10-3) [Topic](#page-10-4) Listener object (see [\[FO\\_PRS\\_DDSSD\\_00108\]](#page-17-0)) shall be created. Then the newly created DDS Built-in [DomainParticipant](#page-10-3) [Topic](#page-10-4) Listener shall be bound to the DDS [DomainParticipant](#page-10-3) using set\_listener() with StatusMask =

The DDS Built-in [DomainParticipant](#page-10-3) [Topic](#page-10-4) Listener shall be unbound when the enclosing DDS [DomainParticipant](#page-10-3) Entity is destroyed accorting to

<span id="page-17-2"></span><sup>2</sup>Note that the syntax of set\_listener() and StatusMask is described in terms of the DDS Platform-Independent Model specified in [\[3\]](#page-7-5). Different Platform-Specific Mappings, such as the DDS-

18 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

.

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00005,](#page-8-3) [FO\\_RS\\_Dds\\_00008](#page-8-4)

DATA\_AVAILABLE\_STATUS|DDS\_DATA\_AVAILABLE\_STATUS[2](#page-17-2)

CPP-PSM specified in [\[4\]](#page-7-6), map these concepts into more language-friendly constructs.

**–** A new Service Instance is discovered in a DDS [DomainParticipant](#page-10-3)

**–** A known Service Instance ceases to be contained by a DDS [Domain-](#page-10-3)

**–** A DDS [DomainParticipant](#page-10-3) Entity assigned to a Service Instance ceases to exist (i.e., the instance state is either NOT\_ALIVE\_DISPOSED or

*Status:* DRAFT

• on\_data\_available(), to notify when:

• on\_liveliness\_changed(), to notify when:

NOT\_ALIVE\_NO\_WRITERS).

Entity according to [\[FO\\_PRS\\_DDSSD\\_00106\]](#page-16-0).

Topic [\[1\]](#page-7-3).

c

**[Participant](#page-10-3) Entity**

*Status:* DRAFT

[\[FO\\_PRS\\_DDSSD\\_00111\]](#page-18-0).c

ing callbacks:

When instructed to stop asynchronous Service Instance discovery, the following

• [\[FO\\_PRS\\_DDSSD\\_00111\]](#page-18-0) Unbinding a DDS Built-in [DomainParticipant](#page-10-3)

<span id="page-18-0"></span>**[FO\_PRS\_DDSSD\_00111] Unbinding a BuiltinParticipantListener from a DDS**

dWhen instructed to unbind a DDS Built-in [DomainParticipant](#page-10-3) [Topic](#page-10-4) Listener from a DDS [DomainParticipant](#page-10-3) Entity, set\_listener() to disable the DDS Built-in [DomainParticipant](#page-10-3) [Topic](#page-10-4) Listener shall be called with StatusMask = STATUS\_MASK\_NONE, then the DDS Built-in [DomainParticipant](#page-10-3) [Topic](#page-10-4) Lis-

19 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00005,](#page-8-3) [FO\\_RS\\_Dds\\_00008](#page-8-4)

[Topic](#page-10-4) Listener from a DDS [DomainParticipant](#page-10-3) Entity.

operations have to be performed:

**[DomainParticipant](#page-10-3) Entity** *Status:* DRAFT

tener object shall be released.c

<span id="page-19-0"></span>**6.8 Service Discovery via Topic**

To advertise a Service Instance, the following operations have to be performed:

• [\[FO\\_PRS\\_DDSSD\\_00201\]](#page-19-2) Assigning a DDS [DomainParticipant](#page-10-3) Entity to a

• [\[FO\\_PRS\\_DDSSD\\_00202\]](#page-20-0) Publishing the Service Interface Identifier, Service Instance Identifier, Service Interface Contract Versions and Resource Identifier Type over the ara.com://services/discovery DDS

<span id="page-19-2"></span>**[FO\_PRS\_DDSSD\_00201] Assigning a DDS [DomainParticipant](#page-10-3) Entity to a**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008,](#page-8-4) [FO\\_RS\\_Dds\\_00015,](#page-8-5) [FO\\_-](#page-9-0)

dOne or more Service Instances enter a particular DDS Domain, as configured by [<DDSServiceInstanceDomainID>](#page-24-4), through DDS [DomainParticipant](#page-10-3) Entities. Different Service Instances in the same address space and DDS Domain may share the same DDS [DomainParticipant](#page-10-3) Entity, as long as they use the same

Before creating a new DDS [DomainParticipant](#page-10-3) Entity, existing DDS [DomainPar](#page-10-3)[ticipant](#page-10-3) Entities in the current process that match the configuration criteria specified above shall be looked up. If the search is successful, the DDS [DomainParticipant](#page-10-3)

[DomainParticipant](#page-10-3) Entity shall be created according to the desired configuration

Once a suitable DDS [DomainParticipant](#page-10-3) Entity has either been created for, or assigned to, the Service Instance, one DDS [Publisher](#page-10-7) Entity and one DDS [Subscriber](#page-10-8) Entity to enclose all DDS [DataWriter](#page-10-5) and [DataReader](#page-10-6) Entities associated with the Service Instance shall be created. If the Partition-based Resource Identification Mechanism is employed (see this chapter's Introduction above), the PAR-TITION QoS of both the newly created DDS [Publisher](#page-10-7) and [Subscriber](#page-10-8) Entities

**<svcId>** is the value of [<DDSServiceInterfaceID>](#page-24-6) for the Service Inter-

<span id="page-19-3"></span><sup>3</sup>These rules ensure the creation of only one DomainParticipant for a given Domain and [QoS Pro-](#page-10-9)

20 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

DDS [QoS Profile](#page-10-9), as configured by [<DDSServiceInstanceQosProfile>](#page-24-5).

[RS\\_Dds\\_00016](#page-9-0)

Entity found shall be assigned to the Service Instance[3](#page-19-3)

and assigned to the Service Instance.

shall contain the following partition name:

Where:

[file](#page-10-9).

face.

ara.com://services/<svcId>\_<svcInId>

<span id="page-19-1"></span>**6.8.1 Service Instance Advertising**

Service Instance.

Topic.

**Service Instance**

*Status:* DRAFT

AUTOSAR FO R24-11

; otherwise, a new DDS

**<svcInId>** is the stringified value of [<DDSServiceInstanceID>](#page-24-7) for the Service

DDS [Publisher](#page-10-7) and [Subscriber](#page-10-8) Entities may be reused across different elements of Discovery and Service Instances; therefore, they shall not be removed until the

<span id="page-20-0"></span>**[FO\_PRS\_DDSSD\_00202] Advertising Service Interface Identifier, Service Instance Identifier, and ServiceInterface Contract Versions and Resource Iden-**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00005,](#page-8-3) [FO\\_RS\\_Dds\\_00007,](#page-8-6) [FO\\_-](#page-8-4)

dService advertisement shall configure DDS [Topic](#page-10-4), [Publisher](#page-10-7) and [DataWriter](#page-10-5) objects supporting the publication of announcement messages over the following topic:

enclosing DDS [DomainParticipant](#page-10-3) Entity is being prepared for release.c

[RS\\_Dds\\_00008,](#page-8-4) [FO\\_RS\\_Dds\\_00015](#page-8-5)

whose type is ServiceAnnouncementMessage and is defined as follows[4](#page-20-1)

<sup>20</sup> ServiceInstanceResourceIdentifierType identifier\_type;

<span id="page-20-1"></span><sup>4</sup>DDS types are often defined in OMG IDL [\[5\]](#page-7-7), which provides a standard language-independent format to represent data types and interfaces. Even though we use IDL throughout the specification to define data types, the use of IDL to is not mandated (i.e., a compliant implementation could choose to hand-craft these types, run code generation from an equivalent XML syntax, or run vendor-specific

21 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

**tifier Type over the ara.com://services/discovery DDS Topic**

Instance.

*Status:* DRAFT

<sup>1</sup> module dds { <sup>2</sup> module ara { <sup>3</sup> module com {

<sup>11</sup> struct ServiceVersion {

<sup>12</sup> uint32 major\_version; <sup>13</sup> uint32 minor\_version;

<sup>16</sup> struct ServiceAnnouncementMessage { <sup>17</sup> @key string<256> interface\_id;

mechanisms to generate the actual data types).

<sup>18</sup> @key uint16 instance\_id; <sup>19</sup> ServiceVersion version;

4

<sup>9</sup> }; 10

<sup>14</sup> }; 15

<sup>21</sup> }; 22

<sup>23</sup> }; // module com <sup>24</sup> }; // module ara <sup>25</sup> }; // module dds

Where:

ara.com://services/discovery

 enum ServiceInstanceResourceIdentifierType { SERVICE\_INSTANCE\_RESOURCE\_PARTITION, SERVICE\_INSTANCE\_RESOURCE\_TOPIC\_PREFIX, SERVICE\_INSTANCE\_RESOURCE\_INSTANCE\_ID

AUTOSAR FO R24-11

:

**interface\_id** is the value of [<DDSServiceInterfaceID>](#page-24-6) for the Service In-

**instance\_id** is the value of [<DDSServiceInstanceID>](#page-24-7) for the Service In-

**version.major\_version** is the value of [<DDSInterfaceMajorVersion>](#page-24-8) for the

**version.minor\_version** is the value of [<DDSInterfaceMinorVersion>](#page-24-9) for the

**identifier\_type** is the value of [<DDSServiceInstanceResourceIdenti-](#page-24-3)

In order to guarantee reception of ServiceAnnouncementMessage samples by all Service Interface consumers, including those joining after the Service Instance has been advertised, the following DDS [DataWriter](#page-10-5) QoS policies shall be

Once the ara.com://services/discovery topic DDS [DataWriter](#page-10-5) is properly

1. Instantiate a ServiceAnnouncementMessage sample, update it with the proper values uniquely identifying the Service Instance, and use it to register via register\_instance() a unique instance (keyed by interface\_id

2. Use the Instance Handle returned by the previous step to publish the sample via

3. Keep a copy the sample and the Instance Handle for use upon Service In-

<span id="page-21-0"></span>**[FO\_PRS\_DDSSD\_00203] Stopping advertisement of a Service Instance**

dWhen instructed to stop advertising a Service Instance, the following operations

22 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

• Call dispose() using the sample and the Instance Handle kept during Service

terface.

stance.

[fierType>](#page-24-3).

Service Interface.

Service Interface.

set for the ara.com://services/discovery topic:

• HISTORY set to KEEP\_LAST with DEPTH set to 1

set up and ready to use, the offering Service Instance shall:

stance tear down (see [\[FO\\_PRS\\_DDSSD\\_00203\]](#page-21-0))

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-8-4)

Instance announcement (see [\[FO\\_PRS\\_DDSSD\\_00202\]](#page-20-0))

• DURABILITY set to TRANSIENT\_LOCAL

• RELIABILITY set to RELIABLE

and instance\_id)

*Status:* DRAFT

write()

shall be performed:

c

c

When instructed to find remote Service Instances, the following operations have

• [\[FO\\_PRS\\_DDSSD\\_00205\]](#page-22-1) Finding a DDS [DomainParticipant](#page-10-3) Entity suitable

• [\[FO\\_PRS\\_DDSSD\\_00206\]](#page-22-2) Discovering remote Service Instances in DDS

<span id="page-22-1"></span>**[FO\_PRS\_DDSSD\_00205] Finding a DDS [DomainParticipant](#page-10-3) Entity suitable for**

dA DDS [DomainParticipant](#page-10-3) Entity capable of discovering and communicating with other DDS [DomainParticipant](#page-10-3) Entities shall be assigned for Service Instance

• If an existing DDS [DomainParticipant](#page-10-3) Entity exists in the same address space matching configured DDS Domain ID ([<DDSServiceInstanceDo](#page-24-4)[mainID>](#page-24-4)) and QoS profile ([<DDSServiceInstanceQosProfile>](#page-24-5)), it may be

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00005,](#page-8-3) [FO\\_RS\\_Dds\\_00008](#page-8-4)

• A new DDS [DomainParticipant](#page-10-3) Entity shall be created otherwise.

Please refer to [\[FO\\_PRS\\_DDSSD\\_00201\]](#page-19-2) for additional details on creating/assigning

<span id="page-22-2"></span>**[FO\_PRS\_DDSSD\_00206] Discovering remote Service Instances through the**

dDDS [DomainParticipant](#page-10-3), [Subscriber](#page-10-8) and [DataReader](#page-10-6) Entities created or assigned in the context of Service Instance Discoverty are responsible for discovering remote DDS [DomainParticipant](#page-10-3)s assigned to Service Instances (see

To retrieve a list of available Service Instances, inbound ServiceAnnouncementMessage samples from the ara.com://services/discovery topic shall be received and processed. This shall be done by calling read() on the DDS [DataReader](#page-10-6) Entity matching the DDS [Topic](#page-10-4) and QoS policies defined by

The content of the ServiceAnnouncementMessage samples shall be parsed according to the patterns described in [\[FO\\_PRS\\_DDSSD\\_00202\]](#page-20-0), looking for Service Instance entries matching desired Service Interface Identifier, Service In-

23 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

<span id="page-22-0"></span>**6.8.2 Service Instance Discovery**

for performing client-side operations.

[DomainParticipant](#page-10-3) Entities.

**performing client-side operations** *Status:* DRAFT

DDS [DomainParticipant](#page-10-3) Entity.c

**ara.com://services/discovery topic**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-8-4)

stance Identifier and Service Interface Contract Version criteria.c

*Status:* DRAFT

[\[FO\\_PRS\\_DDSSD\\_00205\]](#page-22-1)).

[\[FO\\_PRS\\_DDSSD\\_00202\]](#page-20-0).

to be performed:

Discovery:

reused.

When instructed to start a continuous Service Instance search, the following op-

• [\[FO\\_PRS\\_DDSSD\\_00205\]](#page-22-1) Finding a DDS [DomainParticipant](#page-10-3) Entity suitable

• [\[FO\\_PRS\\_DDSSD\\_00206\]](#page-22-2) Creating DDS [Topic](#page-10-4) Entity and monitoring, via DDS asynchronous operation features such as Listeners and WaitSets, the ara.com:

<span id="page-23-0"></span>**[FO\_PRS\_DDSSD\_00208] Stopping asyncrhonous discovery of e Service In-**

dWhen instructed to stop asynchronous Service Instance discovery, monitoring the arrival of ServiceAnnouncementMessage samples through the ara.com:

24 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

erations have to be performed:

*Status:* DRAFT

for performing client-side operations.

//services/discovery topic.

//services/discovery topic shall stop.c

**stances in DDS [DomainParticipant](#page-10-3) Entities**

*Upstream requirements:* [FO\\_RS\\_Dds\\_00001,](#page-8-2) [FO\\_RS\\_Dds\\_00008](#page-8-4)

DdsServiceInterfaceDe-

ment.serviceInterfaceId

DdsProvidedServiceInstance.serviceInstanceId

DdsRequiredServiceIn-

DdsProvidedServiceInstance.domainId and DdsRequiredServiceInstance.domainId

DdsRequiredServiceInstance.qosProfile

DdsProvidedServiceInstance.discoveryType and DdsRequiredServiceInstance.discoveryType

DdsProvidedServiceIn-

stance.resourceIdentifierType

ServiceInterface.majorVersion

ServiceInterface.minorVersion

stance.requiredServiceInstanceId

ploy-

and

<span id="page-24-0"></span>**7 Configuration parameters**

<span id="page-24-7"></span><DDSServiceInstanceID> ID of the DDS Service

<span id="page-24-1"></span>**7.1 Service Discovery**

<DDSServiceInterfaceID>

<span id="page-24-4"></span><DDSServiceInstanceDo-

<span id="page-24-8"></span><DDSInterfaceMajorVer-

<span id="page-24-9"></span><DDSInterfaceMinorVer-

<span id="page-24-5"></span><DDSServiceInstance-

<span id="page-24-3"></span><DDSServiceInstanceRessourceIdentifierType>

mainID>

sion>

sion>

QosProfile>

<span id="page-24-2"></span><DDSServiceInstanceDiscoveryType>

This chapter lists all parameters the DDS Service Discovery protocol uses.

<span id="page-24-6"></span>**DDS Protocol Parameter Description AP Config CP Config**

ID of the DDS Service

ID of the DDS Domain where a DDS Service Instance

Major Version of the DDS Service Interface

Minor Version of the DDS Service Interface

QoS Profile for all Methods and Field Methods within a specific DDS Service

Discovery mechanism for DDS Service Instance

Resource Identification scheme for DDS Service Instance

**Table 7.1: Mapping Table - DDS Protocol Parameters**

25 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

Interface

Instance

operates

Instance

AUTOSAR FO R24-11

-

-

-

-

-

-

-

-

<span id="page-25-0"></span>**8 Protocol usage and guidelines**

26 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

This section is intentionally left empty.

27 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

<span id="page-26-0"></span>**A Appendix**

This section is intentionally left empty.

<span id="page-27-0"></span>**B Change history of AUTOSAR traceable items**

Participant's USER\_DATA QoS Policy

Defining a DDS BuiltinParticipantListener

client-side operations

client-side operations

discovery topic

Entities

Entity

Stoping advertisement of a Service Instance

links in the document.

**TOSAR Release R24-11**

**Number Heading**

[\[FO\\_PRS\\_DDSSD\\_-](#page-13-2)

[\[FO\\_PRS\\_DDSSD\\_-](#page-14-0)

[\[FO\\_PRS\\_DDSSD\\_-](#page-15-1)

[\[FO\\_PRS\\_DDSSD\\_-](#page-15-2)

[\[FO\\_PRS\\_DDSSD\\_-](#page-16-0)

[\[FO\\_PRS\\_DDSSD\\_-](#page-17-0)

[\[FO\\_PRS\\_DDSSD\\_-](#page-17-1)

[\[FO\\_PRS\\_DDSSD\\_-](#page-18-0)

[\[FO\\_PRS\\_DDSSD\\_-](#page-19-2)

[\[FO\\_PRS\\_DDSSD\\_-](#page-20-0)

[\[FO\\_PRS\\_DDSSD\\_-](#page-21-0)

[\[FO\\_PRS\\_DDSSD\\_-](#page-22-1)

[\[FO\\_PRS\\_DDSSD\\_-](#page-22-2)

[00101\]](#page-13-2)

[00102\]](#page-14-0)

[00103\]](#page-15-1)

[00105\]](#page-15-2)

[00106\]](#page-16-0)

[00108\]](#page-17-0)

[00109\]](#page-17-1)

[00111\]](#page-18-0)

[00201\]](#page-19-2)

[00202\]](#page-20-0)

[00203\]](#page-21-0)

[00205\]](#page-22-1)

[00206\]](#page-22-2)

<span id="page-27-2"></span>**B.1.1 Added Specification Items in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-27-1"></span>**B.1 Traceable item history of this document according to AU-**

Assigning a DDS [DomainParticipant](#page-10-3) Entity to a Service Instance

Adding Service Interface Identifier, Service Instance Identifier, and Service Interface Contract Versions to the DDS Domain

Finding a DDS [DomainParticipant](#page-10-3) Entity suitable for performing

Discovering remote Service Instances in DDS [DomainParticipant](#page-10-3)

Binding a BuiltinParticipantListener to a DDS [DomainParticipant](#page-10-3) Entity

Unbinding a BuiltinParticipantListener from a DDS [DomainParticipant](#page-10-3)

Assigning a DDS [DomainParticipant](#page-10-3) Entity to a Service Instance

Advertising Service Interface Identifier, Service Instance Identifier, and ServiceInterface Contract Versions and Resource Identifier

Finding a DDS [DomainParticipant](#page-10-3) Entity suitable for performing

Discovering remote Service Instances through the ara.com://services/

Type over the ara.com://services/discovery DDS Topic

Stopping advertisement of a Service Instance

5

28 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

4

**Table B.1: Added Specification Items in R24-11**

29 of 29 Document ID 1111: AUTOSAR\_FO\_PRS\_DDSServiceDiscoveryProtocol

[DomainParticipant](#page-10-3) Entities

Stopping asyncrhonous discovery of e Service Instances in DDS

**Number Heading**

<span id="page-28-0"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-28-1"></span>**B.1.3 Deleted Specification Items in R24-11**

[\[FO\\_PRS\\_DDSSD\\_-](#page-23-0)

[00208\]](#page-23-0)

none

none